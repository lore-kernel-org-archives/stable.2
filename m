Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797340872;
	b=4QnnXYwoU15FyqVqXPQdiZRc07idWStO4Oy/BK0ALE7rrUpvaf5U59J0ROSDqEoGjH43
	 LmQxPGEogerC9F/Yd0sOuc/Soq38/6aBwT2MzlojF0jIf7splGllqw1pHNJPCnPJx/xtn
	 5vlmeh4TwqCkM5cpNkmvciZaSWGw5I6bb/w/tJMxQX1KCXSDz/wgKZ5ArI6T5jvMIEwHh
	 Mbu3EzaW3l6bOldV9+CVgnEwbrFPGSVQEWNGBJoY60Jjaujr9ki/B4auYt3CYcmhYG/w7
	 YxACnl18R9ya6GrV0EO91xEK7zaMnA3xJJzf7s9eNL67Ol7MAyr+Pp3PYtLfWlE9WPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797340872;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=amyFEFj6DUGcV7ZNz7KFGyn86TnWEnNTIJwAmRtoKa4=;
	b=x+cyKhGFiziZSWIuIAe9jbRGjt5J/Dk+SkRWm+8DX2F0Gz5fvVVXBREg/0Bi1lCZbCdU
	 FTfrccoqzhlTf2LZnZk4aLvv33vleCWRgRzmPX99+KvC3fylY2q/RCV9aDztpaeF8bklC
	 +3YllWMofA6Gjj44CKkWTla3cYZPT9TlwF1yMjiRa3t2ljj0GbGm7Ao+qSICQ+d+TeFMf
	 mMKN2sfG55Ti8nfKow3qc/WWEQLLtnR6CFDWOmyUKBoxfanLfzB74sYt5cg/OvyRikbDF
	 UjJYbZvVcsqOiI5m9bzyajiDb+FKOeG7jQ/Da+w0V2DVHJ5MTxxEtfxl3Bwgn8XERHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=yZvZql+h;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB906606A329
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 13:21:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=yZvZql+h
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D10BA1F01568;
	Tue, 15 Dec 2026 13:21:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797340872;
	bh=amyFEFj6DUGcV7ZNz7KFGyn86TnWEnNTIJwAmRtoKa4=;
	h=Subject:To:Cc:From:Date;
	b=yZvZql+hDoJIrazva+eNjtuENekN+RR92cw1nilV7v7HL0PucencXpJkUDOxVZ41Z
	 olWF6LyKC8+3teTUKQZRBtSdvgUhDNHkF4Rvx0fY/p44c9kbV3grMwcWC1VRUH9w3B
	 5oB7oMfD54I9yZDUqTCTKqwoKpogP8Fod+dpQX48=
Subject: FAILED: patch "[PATCH] Bluetooth: RFCOMM: Fix slab-use-after-free in" failed to apply to 6.6-stable tree
To: leicheng.dev@gmail.com,luiz.von.dentz@intel.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 15 Dec 2026 14:10:23 +0100
Message-ID: <2026121523-epilepsy-uniformed-c131@gregkh>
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


The patch below does not apply to the 6.6-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.6.y
git checkout FETCH_HEAD
git cherry-pick -x cc0b0a62cbdec439eb67fd94dd6e7e2c061c62eb
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121523-epilepsy-uniformed-c131@gregkh' --subject-prefix 'PATCH 6.6.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From cc0b0a62cbdec439eb67fd94dd6e7e2c061c62eb Mon Sep 17 00:00:00 2001
From: Leicheng Xie <leicheng.dev@gmail.com>
Date: Sun, 22 Nov 2026 17:33:29 +0800
Subject: [PATCH] Bluetooth: RFCOMM: Fix slab-use-after-free in
 rfcomm_dev_add()

__rfcomm_dev_add() inserts the newly allocated struct rfcomm_dev into
rfcomm_dev_list and releases rfcomm_dev_lock while holding only the
initial tty_port reference. Back in rfcomm_dev_add(), the device is
registered with tty_port_register_device() and further initialized
(dev->tty_dev assignment, reparenting, drvdata, sysfs attributes, and
reading dev->id).

When RFCOMM_RELEASE_ONHUP is set, a concurrent task can open and close
the RFCOMM TTY device as soon as it becomes visible on rfcomm_dev_list.
rfcomm_tty_install() takes over the initial reference by setting
RFCOMM_TTY_OWNED, and rfcomm_tty_cleanup() drops it to zero, freeing
dev via rfcomm_dev_destruct() while rfcomm_dev_add() is still running:

  BUG: KASAN: slab-use-after-free in rfcomm_dev_add
  Write of size 8 at addr ffff88800e85b3e0 by task rfcomm_uaf_poc/179

Hold an extra tty_port reference in __rfcomm_dev_add() before dropping
rfcomm_dev_lock, and release it at the end of rfcomm_dev_add() after
caching dev->id. On the tty_port_register_device() failure path, use
test_and_set_bit(RFCOMM_TTY_OWNED, &dev->status) before dropping the
initial reference to match __rfcomm_release_dev() and prevent a leak or
double-put if a concurrent open took ownership.

Fixes: 5b899241874d ("Bluetooth: Release RFCOMM port when the last user closes the TTY")
Reported-by: syzbot+11542ff1d167fdffa1fc@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=11542ff1d167fdffa1fc
Cc: stable@vger.kernel.org
Signed-off-by: Leicheng Xie <leicheng.dev@gmail.com>
Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>

diff --git a/net/bluetooth/rfcomm/tty.c b/net/bluetooth/rfcomm/tty.c
index 198c7dd1a95b..3a61c45b5b51 100644
--- a/net/bluetooth/rfcomm/tty.c
+++ b/net/bluetooth/rfcomm/tty.c
@@ -303,6 +303,9 @@ static struct rfcomm_dev *__rfcomm_dev_add(struct rfcomm_dev_req *req,
 	   holds reference to this module. */
 	__module_get(THIS_MODULE);
 
+	/* Hold an extra reference for rfcomm_dev_add() until setup completes */
+	tty_port_get(&dev->port);
+
 	mutex_unlock(&rfcomm_dev_lock);
 	return dev;
 
@@ -316,6 +319,7 @@ static int rfcomm_dev_add(struct rfcomm_dev_req *req, struct rfcomm_dlc *dlc)
 {
 	struct rfcomm_dev *dev;
 	struct device *tty;
+	int id;
 
 	BT_DBG("id %d channel %d", req->dev_id, req->channel);
 
@@ -328,6 +332,8 @@ static int rfcomm_dev_add(struct rfcomm_dev_req *req, struct rfcomm_dlc *dlc)
 	tty = tty_port_register_device(&dev->port, rfcomm_tty_driver,
 			dev->id, NULL);
 	if (IS_ERR(tty)) {
+		if (!test_and_set_bit(RFCOMM_TTY_OWNED, &dev->status))
+			tty_port_put(&dev->port);
 		tty_port_put(&dev->port);
 		return PTR_ERR(tty);
 	}
@@ -342,7 +348,10 @@ static int rfcomm_dev_add(struct rfcomm_dev_req *req, struct rfcomm_dlc *dlc)
 	if (device_create_file(dev->tty_dev, &dev_attr_channel) < 0)
 		BT_ERR("Failed to create channel attribute");
 
-	return dev->id;
+	id = dev->id;
+	tty_port_put(&dev->port);
+
+	return id;
 }
 
 /* ---- Send buffer ---- */

