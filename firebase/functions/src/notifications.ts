import * as admin from 'firebase-admin';
import * as functions from 'firebase-functions/v1';

export const onActionCreated = functions.firestore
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
