"use strict";
Object.defineProperty(exports, "__esModule", { value: true });
exports.onActionReviewed = exports.onActionCreated = void 0;
const admin = require("firebase-admin");
const functions = require("firebase-functions/v1");
const db = admin.firestore();
/// تسجيل حدث عند إنشاء إجراء جديد (بدون إرسال للعضو).
exports.onActionCreated = functions.firestore
    .document('actions/{actionId}')
    .onCreate(async (snapshot) => {
    const data = snapshot.data();
    await db.collection('notifications_log').add({
        trigger: 'action_submitted',
        allocationNumber: '',
        tokenState: 'unknown',
        sendResult: 'none',
        delivery: 'none',
        title: '',
        body: '',
        target: 'action_created',
        isSeen: true,
        memberId: data.memberId ?? '',
        createdAt: admin.firestore.Timestamp.now(),
    });
});
/// رد موجّه للعضو صاحب الإجراء بعد مراجعة الإدارة.
/// لا يوجد بث عام: الرسالة تذهب لتوكن الجهاز المحفوظ للمستخدم فقط.
exports.onActionReviewed = functions.firestore
    .document('actions/{actionId}')
    .onWrite(async (change, context) => {
    const after = change.after.data();
    const before = change.before.data();
    if (!after)
        return;
    if (before?.status === after.status)
        return;
    const status = after.status;
    if (status !== 'مقبول' && status !== 'مرفوض')
        return;
    const approved = status === 'مقبول';
    const title = approved ? 'تمت الموافقة على طلبك' : 'تم رفض طلبك';
    const body = approved
        ? 'راجع الإدارة طلبك ووافقت عليه. افتح التطبيق للتفاصيل.'
        : 'راجع الإدارة طلبك ورفضته. السبب مكتوب في شاشة الاشتراك.';
    const now = admin.firestore.Timestamp.now();
    const memberId = after.memberId;
    let authUid = '';
    if (memberId) {
        const member = await db.collection('members').doc(memberId).get();
        authUid = member.data()?.authUid ?? '';
    }
    const base = {
        trigger: 'action_reviewed',
        allocationNumber: '',
        title,
        body,
        target: 'action_reviewed',
        actionId: context.params.actionId,
        authUid,
        memberId: memberId ?? '',
        isSeen: false,
        createdAt: now,
        openedAt: null,
    };
    if (!authUid) {
        await db.collection('notifications_log').add({
            ...base,
            tokenState: 'missing',
            sendResult: 'skipped',
            delivery: 'none',
        });
        return;
    }
    const tokenDoc = await db.collection('fcm_tokens').doc(authUid).get();
    const token = tokenDoc.data()?.token;
    if (!token) {
        await db.collection('notifications_log').add({
            ...base,
            tokenState: 'missing',
            sendResult: 'skipped',
            delivery: 'none',
        });
        return;
    }
    try {
        await admin.messaging().send({
            token,
            notification: { title, body },
            data: {
                target: 'action_reviewed',
                actionId: context.params.actionId,
                memberId: memberId ?? '',
            },
        });
        await db.collection('notifications_log').add({
            ...base,
            tokenState: 'registered',
            sendResult: 'sent',
            delivery: 'sent',
        });
    }
    catch (error) {
        console.error('FCM send failed', error);
        await db.collection('notifications_log').add({
            ...base,
            tokenState: 'registered',
            sendResult: 'failed',
            delivery: 'none',
        });
    }
});
//# sourceMappingURL=notifications.js.map