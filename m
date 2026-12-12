Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797041683;
	b=PNI8mBQ4usUgNl2Hg4GEUjlDkIqOoag4wGxcJJOEsi2mf5dQ73/tOIwQilZrGGmDjfvM
	 ZBrbXrl3sR9L4K3LGhkoy5AuEMY3+1pcEJ2ugLDgaj2PFdLr5syFq3aFZV7c+00+dMieA
	 xxGePFYCbilVgTnWvr9rHSPM9JNjTA7qQ6Fw98yqFlthrpWZthDix95hIn0VVphFCI0WW
	 2qkR62vXGcMh6d8x5+33MVQS+NM3d2qsaAPya6BSBg3/Aj23HB6GhnPMr6vtHdtS1DYNr
	 2um6tT6aafGaf0XwnzKDRZGceqHdynFqUtuYYtTxP7q3GVeQaVe1pzB6mMJE7cB0mxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797041683;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=R39tysHQl99FonPwu4tmCCjP9r5cBp0ZKqs7l4ZlmtI=;
	b=PIQjTvnb/+odeud0USBSzwpuaS/aCy0phZKQJIsmy6oKFQbrRVrmAL/BkKsgcVWJTcVS
	 YnrKQdDNqRFNQI31puGG5AgoREeP+0teKXPM49J8qVvAGEwj4+BsZD2ir91l0zsEKuZGd
	 JbuBA2e4lkiQWpHZdHVRGxwVpHRgJcrm5r3Dlc41rP73Ux0ccRSl5jLNz6BOfVpaqXST0
	 8QlYP2lEDidE3TeaDohfOWbn7n0CNtaXS9la25Qi0GEuw1TnxV8VKZlg2ZQrZ5B2OrnVV
	 /ru8VmtWclWn0ro6xV7ROU+8IljLob8Zs2fdizTSypeKZSxIJG1bG8tekBintF+DEgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=QTZW611g;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 329FC606A31D;
	Sat, 12 Dec 2026 02:14:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 329FC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=QTZW611g
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=R3
	9tysHQl99FonPwu4tmCCjP9r5cBp0ZKqs7l4ZlmtI=; b=QTZW611gLlFmop9y9s
	lJe4PhQgjgzI2sx2Pl/cno9CZomuXB3Dx1ks98/vSVi1k2XvVEAXbAPKKbKM3HRm
	fuZ1C9LoRElmEuIj7oF+DcdLTmt0taKZdZu/s3a57PjFhTx09jXdiBeypmyljE1s
	/xORVSQIwqqGDhZr41l4nKn/A=
Received: from WIN-TOG0NDEIICD.localdomain (unknown [])
	by gzsmtp3 (Coremail) with SMTP id PigvCgC33z79rRxr6FjULQ--.8048S3;
	Sat, 12 Dec 2026 10:14:22 +0800 (CST)
From: Shirong Zhao <shxzhaosr@163.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Shuah Khan <shuah@kernel.org>,
	Valentina Manea <valentina.manea.m@gmail.com>,
	Hongren Zheng <i@zenithal.me>
Cc: linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 1/2] usbip: vhci: fix use-after-free on early completion
Date: Sat, 12 Dec 2026 10:14:19 +0800
Message-ID: <20261212021421.35-2-shxzhaosr@163.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261212021421.35-1-shxzhaosr@163.com>
References: <20261212021421.35-1-shxzhaosr@163.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:PigvCgC33z79rRxr6FjULQ--.8048S3
X-Coremail-Antispam: 1Uf129KBjvJXoWxKFW8Ww18CF47Aw1fCr4rZrb_yoW3CrW3pF
	WrJayayF4UAFsIqr4DG3yDAw1ftwsYg3yfKFy7Kw4YkrW2y39xuFyIyryY9rW5GrWDuFs3
	trWDt3y5CF4UX3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07j3nYrUUUUU=
X-CM-SenderInfo: hvk06xhdrv2qqrwthudrp/xtbC7R+Mymscrf+BxQAA3V

vhci_tx_loop() moves a request from priv_tx to priv_rx before it has
transmitted the CMD_SUBMIT PDU.  A remote peer can therefore send a
RET_SUBMIT for that seqnum while the tx thread is still using the
vhci_priv.  The rx thread finds the request in priv_rx, frees it, and
vhci_send_cmd_submit() then dereferences the freed request.

The request must also not be handed back before tx is done with it:
vhci_recv_ret_submit() gives the URB back to the USB core, whose
completion handler can free the transfer buffer that the tx thread is
still sending.

Record when tx is done with the request and whether the request was
successfully sent.  If a completion arrives while tx is still using
the request, wait in the rx thread until tx finishes instead of
treating a fast but legitimate response as a protocol error.  The
cleanup path can run only after the tx thread has stopped, so it keeps
picking up requests regardless of their state.

Reported-by: syzbot+549021d06a2b557303bd@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=549021d06a2b557303bd
Fixes: 04679b3489e0 ("Staging: USB/IP: add client driver")
Cc: stable@vger.kernel.org
Signed-off-by: Shirong Zhao <shxzhaosr@163.com>
---
 drivers/usb/usbip/vhci.h     |  9 +++++-
 drivers/usb/usbip/vhci_hcd.c |  5 ++-
 drivers/usb/usbip/vhci_rx.c  | 60 +++++++++++++++++++++++++++++++-----
 drivers/usb/usbip/vhci_tx.c  | 18 +++++++++++
 4 files changed, 83 insertions(+), 9 deletions(-)

diff --git a/drivers/usb/usbip/vhci.h b/drivers/usb/usbip/vhci.h
index 5659dce..d23683b 100644
--- a/drivers/usb/usbip/vhci.h
+++ b/drivers/usb/usbip/vhci.h
@@ -46,6 +46,9 @@ struct vhci_device {
 
 	/* vhci_tx thread sleeps for this queue */
 	wait_queue_head_t waitq_tx;
+
+	/* vhci_rx waits here until tx is done with a request */
+	wait_queue_head_t waitq_rx;
 };
 
 /* urb->hcpriv, use container_of() */
@@ -55,6 +58,9 @@ struct vhci_priv {
 
 	struct vhci_device *vdev;
 	struct urb *urb;
+
+	bool tx_done;
+	bool sent;
 };
 
 struct vhci_unlink {
@@ -130,7 +136,8 @@ int vhci_init_attr_group(void);
 void vhci_finish_attr_group(void);
 
 /* vhci_rx.c */
-struct urb *pickup_urb_and_free_priv(struct vhci_device *vdev, __u32 seqnum);
+struct urb *pickup_urb_and_free_priv(struct vhci_device *vdev, __u32 seqnum,
+				     bool need_sent, bool *busy);
 int vhci_rx_loop(void *data);
 
 /* vhci_tx.c */
diff --git a/drivers/usb/usbip/vhci_hcd.c b/drivers/usb/usbip/vhci_hcd.c
index 39e8faf..e049c5e 100644
--- a/drivers/usb/usbip/vhci_hcd.c
+++ b/drivers/usb/usbip/vhci_hcd.c
@@ -994,7 +994,9 @@ static void vhci_cleanup_unlink_list(struct vhci_device *vdev,
 	list_for_each_entry_safe(unlink, tmp, unlink_list, list) {
 		struct urb *urb;
 
-		urb = pickup_urb_and_free_priv(vdev, unlink->unlink_seqnum);
+		urb = pickup_urb_and_free_priv(vdev,
+					       unlink->unlink_seqnum,
+					       false, NULL);
 		if (!urb) {
 			list_del(&unlink->list);
 			kfree(unlink);
@@ -1142,6 +1144,7 @@ static void vhci_device_init(struct vhci_device *vdev)
 	spin_lock_init(&vdev->priv_lock);
 
 	init_waitqueue_head(&vdev->waitq_tx);
+	init_waitqueue_head(&vdev->waitq_rx);
 
 	vdev->ud.eh_ops.shutdown = vhci_shutdown_connection;
 	vdev->ud.eh_ops.reset = vhci_device_reset;
diff --git a/drivers/usb/usbip/vhci_rx.c b/drivers/usb/usbip/vhci_rx.c
index 741107a..3301f68 100644
--- a/drivers/usb/usbip/vhci_rx.c
+++ b/drivers/usb/usbip/vhci_rx.c
@@ -10,15 +10,27 @@
 #include "vhci.h"
 
 /* get URB from transmitted urb queue. caller must hold vdev->priv_lock */
-struct urb *pickup_urb_and_free_priv(struct vhci_device *vdev, __u32 seqnum)
+struct urb *pickup_urb_and_free_priv(struct vhci_device *vdev, __u32 seqnum,
+				     bool need_sent, bool *busy)
 {
 	struct vhci_priv *priv, *tmp;
 	struct urb *urb = NULL;
 	int status;
 
+	lockdep_assert_held(&vdev->priv_lock);
+	if (busy)
+		*busy = false;
+
 	list_for_each_entry_safe(priv, tmp, &vdev->priv_rx, list) {
 		if (priv->seqnum != seqnum)
 			continue;
+		if (need_sent && !priv->tx_done) {
+			if (busy)
+				*busy = true;
+			return NULL;
+		}
+		if (need_sent && !priv->sent)
+			continue;
 
 		urb = priv->urb;
 		status = urb->status;
@@ -52,6 +64,44 @@ struct urb *pickup_urb_and_free_priv(struct vhci_device *vdev, __u32 seqnum)
 	return urb;
 }
 
+static bool vhci_priv_tx_busy(struct vhci_device *vdev, __u32 seqnum)
+{
+	struct vhci_priv *priv;
+	unsigned long flags;
+	bool busy = false;
+
+	spin_lock_irqsave(&vdev->priv_lock, flags);
+	list_for_each_entry(priv, &vdev->priv_rx, list) {
+		if (priv->seqnum == seqnum) {
+			busy = !priv->tx_done;
+			break;
+		}
+	}
+	spin_unlock_irqrestore(&vdev->priv_lock, flags);
+	return busy;
+}
+
+static struct urb *vhci_wait_and_pickup_urb(struct vhci_device *vdev,
+					    __u32 seqnum)
+{
+	for (;;) {
+		unsigned long flags;
+		bool busy = false;
+		struct urb *urb;
+
+		spin_lock_irqsave(&vdev->priv_lock, flags);
+		urb = pickup_urb_and_free_priv(vdev, seqnum, true, &busy);
+		spin_unlock_irqrestore(&vdev->priv_lock, flags);
+		if (urb || !busy)
+			return urb;
+		if (kthread_should_stop())
+			return NULL;
+		wait_event_interruptible(vdev->waitq_rx,
+					 !vhci_priv_tx_busy(vdev, seqnum) ||
+					 kthread_should_stop());
+	}
+}
+
 static void vhci_recv_ret_submit(struct vhci_device *vdev,
 				 struct usbip_header *pdu)
 {
@@ -61,9 +111,7 @@ static void vhci_recv_ret_submit(struct vhci_device *vdev,
 	struct urb *urb;
 	unsigned long flags;
 
-	spin_lock_irqsave(&vdev->priv_lock, flags);
-	urb = pickup_urb_and_free_priv(vdev, pdu->base.seqnum);
-	spin_unlock_irqrestore(&vdev->priv_lock, flags);
+	urb = vhci_wait_and_pickup_urb(vdev, pdu->base.seqnum);
 
 	if (!urb) {
 		pr_err("cannot find a urb of seqnum %u max seqnum %u\n",
@@ -153,9 +201,7 @@ static void vhci_recv_ret_unlink(struct vhci_device *vdev,
 		return;
 	}
 
-	spin_lock_irqsave(&vdev->priv_lock, flags);
-	urb = pickup_urb_and_free_priv(vdev, unlink->unlink_seqnum);
-	spin_unlock_irqrestore(&vdev->priv_lock, flags);
+	urb = vhci_wait_and_pickup_urb(vdev, unlink->unlink_seqnum);
 
 	if (!urb) {
 		/*
diff --git a/drivers/usb/usbip/vhci_tx.c b/drivers/usb/usbip/vhci_tx.c
index 32e6fab..26439c6 100644
--- a/drivers/usb/usbip/vhci_tx.c
+++ b/drivers/usb/usbip/vhci_tx.c
@@ -49,6 +49,19 @@ static struct vhci_priv *dequeue_from_priv_tx(struct vhci_device *vdev)
 	return NULL;
 }
 
+static void vhci_tx_complete(struct vhci_device *vdev, struct vhci_priv *priv,
+			     bool sent)
+{
+	unsigned long flags;
+
+	spin_lock_irqsave(&vdev->priv_lock, flags);
+	priv->sent = sent;
+	priv->tx_done = true;
+	spin_unlock_irqrestore(&vdev->priv_lock, flags);
+
+	wake_up_all(&vdev->waitq_rx);
+}
+
 static int vhci_send_cmd_submit(struct vhci_device *vdev)
 {
 	struct usbip_iso_packet_descriptor *iso_buffer = NULL;
@@ -84,6 +97,7 @@ static int vhci_send_cmd_submit(struct vhci_device *vdev)
 
 		iov = kzalloc_objs(*iov, iovnum);
 		if (!iov) {
+			vhci_tx_complete(vdev, priv, false);
 			usbip_event_add(&vdev->ud, SDEV_EVENT_ERROR_MALLOC);
 			return -ENOMEM;
 		}
@@ -125,6 +139,7 @@ static int vhci_send_cmd_submit(struct vhci_device *vdev)
 
 			iso_buffer = usbip_alloc_iso_desc_pdu(urb, &len);
 			if (!iso_buffer) {
+				vhci_tx_complete(vdev, priv, false);
 				usbip_event_add(&vdev->ud,
 						SDEV_EVENT_ERROR_MALLOC);
 				goto err_iso_buffer;
@@ -141,11 +156,14 @@ static int vhci_send_cmd_submit(struct vhci_device *vdev)
 		if (ret != txsize) {
 			pr_err("sendmsg failed!, ret=%d for %zd\n", ret,
 			       txsize);
+			vhci_tx_complete(vdev, priv, false);
 			usbip_event_add(&vdev->ud, VDEV_EVENT_ERROR_TCP);
 			err = -EPIPE;
 			goto err_tx;
 		}
 
+		vhci_tx_complete(vdev, priv, true);
+
 		kfree(iov);
 		/* This is only for isochronous case */
 		kfree(iso_buffer);
-- 
2.53.0

