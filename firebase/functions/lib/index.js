"use strict";
Object.defineProperty(exports, "__esModule", { value: true });
exports.onActionReviewed = exports.onActionCreated = exports.scheduledExpiryReminder = exports.computeExpiry = void 0;
const admin = require("firebase-admin");
admin.initializeApp();
var expiry_1 = require("./expiry");
Object.defineProperty(exports, "computeExpiry", { enumerable: true, get: function () { return expiry_1.computeExpiry; } });
Object.defineProperty(exports, "scheduledExpiryReminder", { enumerable: true, get: function () { return expiry_1.scheduledExpiryReminder; } });
var notifications_1 = require("./notifications");
Object.defineProperty(exports, "onActionCreated", { enumerable: true, get: function () { return notifications_1.onActionCreated; } });
Object.defineProperty(exports, "onActionReviewed", { enumerable: true, get: function () { return notifications_1.onActionReviewed; } });
//# sourceMappingURL=index.js.map