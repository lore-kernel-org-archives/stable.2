Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797341970;
	b=G1ZLzEBxe5co24RAzb1lVGq6/+0RHF9avxSj74C2MSOx8agppZfMRJh009u/so8tL8QR
	 asORobDHcustwkBKrhilKFgM2EUGbGmg/YSSjpeuSLIi9ry4qC4V9vhIzviXA4U+hGMv9
	 dKD2eFgdNrdc7RkOOeZzZJmtRV3fdoOCht/gM4BJfwJk1gI+QB4OW0swnetLfhmwjruXE
	 g8HCdSH7g26vy2wIjFgDx6ovNc5OqHJS2jXpm/5l/pBEuuhuSdGt4yNI/VBEvTwi2CiWJ
	 O1zjO1aFPL/T5hmwfRdgJ2iNFZEJlnwpZ4pyK6WjmtWyiR/lMfnOi/xatRXC4TPAmfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797341970;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=U0RC40IDzkfHI03qwlmHvtPRpbIzr6rMFWXyZIjwaC8=;
	b=ZNZNuoM8bd0HC5HFtDDVkLFfPW9CB+WCRlox+JPXMvp2lnZ5CFAc2G/pIAGxywJrvtBU
	 kA+j4EA/1PH4OjcQRbXwTKULjlL0JID/RyyfGTtHhxSkEBz/8vYn7j/Y/4FXdmnyi2o8J
	 yByrIN8wiZMCZhnjDr6noBhDvn5JDesbWYBeiI08IfYzp65oMqhfaRyv0bV5zkxJUd0HM
	 swSzaF8yJWD7fgQ4UnWP5H02b3y9fm40bIwsiWD2KhGa5WE+oUmeuOHFI1OEgo/X5gbg4
	 EnKCpWpP8ycYH9Srh5AbyvbZa7BxxszEFqnCs0Q0gBWUKsixRw1q6RLxLciEbeqxpxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VpXze6Wr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FDAC606A31F
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 13:39:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VpXze6Wr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 718081F00936;
	Tue, 15 Dec 2026 13:39:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797341970;
	bh=U0RC40IDzkfHI03qwlmHvtPRpbIzr6rMFWXyZIjwaC8=;
	h=Subject:To:Cc:From:Date;
	b=VpXze6Wr0wR0NiKNao2Fg6A+0eRuenqw9d9kaZYzApT87GtaEuZYfPplKlrcM8vgU
	 L/YUwFGu2pFyUvil3uutmLmDjHTKjHpDkdVaYVpg7FbM8q++X1wD60sePePP02SLa8
	 GHRVHtgmaCY4fBLq3x2ZGobFdPua3ISIbZ+TX3Gw=
Subject: FAILED: patch "[PATCH] Bluetooth: MGMT: Retain the selected legacy advertising" failed to apply to 6.1-stable tree
To: enderaoelyther@gmail.com,luiz.von.dentz@intel.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 15 Dec 2026 14:32:39 +0100
Message-ID: <2026121539-retaliate-triage-2ce2@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=ANSI_X3.4-1968
Content-Transfer-Encoding: 8bit


The patch below does not apply to the 6.1-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.1.y
git checkout FETCH_HEAD
git cherry-pick -x 5052141b19fe0ab2863a12a0dcffac9aac6c8006
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121539-retaliate-triage-2ce2@gregkh' --subject-prefix 'PATCH 6.1.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 5052141b19fe0ab2863a12a0dcffac9aac6c8006 Mon Sep 17 00:00:00 2001
From: Zhao Li <enderaoelyther@gmail.com>
Date: Thu, 19 Nov 2026 19:23:59 +0800
Subject: [PATCH] Bluetooth: MGMT: Retain the selected legacy advertising
 schedule ID

Updating the currently advertised legacy instance can schedule that same
instance again instead of the next selected instance. Add Advertising
stores the selected ID in the original request after mgmt_pending_new() has
copied it, so the queued callback still reads the requested ID. Add
Extended Advertising Data never passes the selected ID to its callback.

Pass the selected ID to both callbacks in the pending command's user
data, and keep the request ID for the replies and completion cleanup.
Extended advertising controllers do not rotate instances in software, so
keep scheduling the requested instance there, as both callbacks do now,
without cancelling the rotation timeout or looking up the next one.

Found by code review.

Fixes: cba6b758711c ("Bluetooth: hci_sync: Make use of hci_cmd_sync_queue set 2")
Cc: stable@vger.kernel.org # needs adjustments for <= 6.5
Signed-off-by: Zhao Li <enderaoelyther@gmail.com>
Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>

diff --git a/net/bluetooth/mgmt.c b/net/bluetooth/mgmt.c
index f35af20f135f..f5f32860782d 100644
--- a/net/bluetooth/mgmt.c
+++ b/net/bluetooth/mgmt.c
@@ -9278,9 +9278,9 @@ static void add_advertising_complete(struct hci_dev *hdev, void *data, int err)
 static int add_advertising_sync(struct hci_dev *hdev, void *data)
 {
 	struct mgmt_pending_cmd *cmd = data;
-	struct mgmt_cp_add_advertising *cp = cmd->param;
+	u8 instance = PTR_UINT(cmd->user_data);
 
-	return hci_schedule_adv_instance_sync(hdev, cp->instance, true);
+	return hci_schedule_adv_instance_sync(hdev, instance, true);
 }
 
 static int add_advertising(struct sock *sk, struct hci_dev *hdev,
@@ -9364,7 +9364,9 @@ static int add_advertising(struct sock *sk, struct hci_dev *hdev,
 	if (hdev->adv_instance_cnt > prev_instance_cnt)
 		mgmt_advertising_added(sk, hdev, cp->instance);
 
-	if (hdev->cur_adv_instance == cp->instance) {
+	if (ext_adv_capable(hdev)) {
+		schedule_instance = cp->instance;
+	} else if (hdev->cur_adv_instance == cp->instance) {
 		/* If the currently advertised instance is being changed then
 		 * cancel the current advertising and schedule the next
 		 * instance. If there is only one instance then the overridden
@@ -9411,7 +9413,7 @@ static int add_advertising(struct sock *sk, struct hci_dev *hdev,
 		goto unlock;
 	}
 
-	cp->instance = schedule_instance;
+	cmd->user_data = UINT_PTR(schedule_instance);
 
 	err = hci_cmd_sync_queue(hdev, add_advertising_sync, cmd,
 				 add_advertising_complete);
@@ -9640,6 +9642,7 @@ static int add_ext_adv_data_sync(struct hci_dev *hdev, void *data)
 {
 	struct mgmt_pending_cmd *cmd = data;
 	struct mgmt_cp_add_ext_adv_data *cp = cmd->param;
+	u8 instance = PTR_UINT(cmd->user_data);
 	int err;
 
 	if (ext_adv_capable(hdev)) {
@@ -9654,7 +9657,7 @@ static int add_ext_adv_data_sync(struct hci_dev *hdev, void *data)
 		return hci_enable_ext_advertising_sync(hdev, cp->instance);
 	}
 
-	return hci_schedule_adv_instance_sync(hdev, cp->instance, true);
+	return hci_schedule_adv_instance_sync(hdev, instance, true);
 }
 
 static int add_ext_adv_data(struct sock *sk, struct hci_dev *hdev, void *data,
@@ -9716,7 +9719,9 @@ static int add_ext_adv_data(struct sock *sk, struct hci_dev *hdev, void *data,
 				  cp->data + cp->adv_data_len);
 
 	/* If using software rotation, determine next instance to use */
-	if (hdev->cur_adv_instance == cp->instance) {
+	if (ext_adv_capable(hdev)) {
+		schedule_instance = cp->instance;
+	} else if (hdev->cur_adv_instance == cp->instance) {
 		/* If the currently advertised instance is being changed
 		 * then cancel the current advertising and schedule the
 		 * next instance. If there is only one instance then the
@@ -9758,6 +9763,8 @@ static int add_ext_adv_data(struct sock *sk, struct hci_dev *hdev, void *data,
 		goto clear_new_instance;
 	}
 
+	cmd->user_data = UINT_PTR(schedule_instance);
+
 	err = hci_cmd_sync_queue(hdev, add_ext_adv_data_sync, cmd,
 				 add_ext_adv_data_complete);
 	if (err < 0) {

