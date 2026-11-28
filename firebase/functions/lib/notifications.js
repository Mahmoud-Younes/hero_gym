"use strict";
Object.defineProperty(exports, "__esModule", { value: true });
exports.onActionCreated = void 0;
const admin = require("firebase-admin");
const functions = require("firebase-functions/v1");
exports.onActionCreated = functions.firestore
    .document('actions/{actionId}')
    .onCreate(async (snapshot) => {
    const data = snapshot.data();
    const db = admin.firestore();
    await db.collection('notifications_log').add({
        trigger: 'action_submitted',
        allocationNumber: '',
        tokenState: 'unknown',
        sendResult: 'pending',
        delivery: 'pending',
        memberId: data.memberId ?? '',
        createdAt: admin.firestore.Timestamp.now(),
    });
});
//# sourceMappingURL=notifications.js.map