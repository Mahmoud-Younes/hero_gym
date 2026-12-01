"use strict";
Object.defineProperty(exports, "__esModule", { value: true });
exports.scheduledExpiryReminder = exports.computeExpiry = void 0;
const admin = require("firebase-admin");
const functions = require("firebase-functions/v1");
const THRESHOLD_DAYS = 7;
exports.computeExpiry = functions.firestore
    .document('subscriptions/{subscriptionId}')
    .onWrite(async (change, context) => {
    const after = change.after.data();
    if (!after)
        return;
    const endDate = after.endDate ? new Date(after.endDate) : null;
    if (!endDate)
        return;
    const now = admin.firestore.Timestamp.now().toDate();
    const days = Math.ceil((endDate.getTime() - now.getTime()) / 86_400_000);
    if (after.daysRemaining !== days) {
        await change.after.ref.update({ daysRemaining: days, asOf: now });
    }
});
exports.scheduledExpiryReminder = functions.pubsub
    .schedule('0 9 * * *')
    .timeZone('Africa/Cairo')
    .onRun(async () => {
    const db = admin.firestore();
    const snapshot = await db
        .collection('subscriptions')
        .where('daysRemaining', '<=', THRESHOLD_DAYS)
        .where('daysRemaining', '>=', 0)
        .get();
    const now = admin.firestore.Timestamp.now();
    const batch = db.batch();
    snapshot.forEach((doc) => {
        const logRef = db.collection('notifications_log').doc();
        batch.set(logRef, {
            trigger: 'expiry_threshold',
            allocationNumber: doc.data().allocationNumber ?? '',
            tokenState: 'unknown',
            sendResult: 'pending',
            delivery: 'pending',
            createdAt: now,
        });
    });
    await batch.commit();
});
//# sourceMappingURL=expiry.js.map