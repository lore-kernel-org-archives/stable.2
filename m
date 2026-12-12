Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797056999;
	b=GRv5pTd6Up1NtUg5fcIl+LutCgn4MtdFjOVaJcoEjM9fGqpWUzI72DUcjb9PkzxXsJiV
	 iQd/Gkzq4dbptRQ+hBZgDbgBtfuuBXjSCWfo8qKSX2mAJg52cvYUwWCTVkw7u1tjH7JY3
	 zOy0xOBfKUuG6LrLFrFVXAHWiR8xH3DM1n5k+XraCJXEEE80l6ijktmX7Lto3OZTXWVga
	 N2m4lACCUGvrpEEs3gl521EAP7hsF4m84a5BeIqCaZglnpqY3BhOKR0omyNxzc9FPLgxI
	 DXHWKy5rs1DpTxBkv7HhDq56k0bz8BTXDLLOIJEFGFQbabs3o58pamOdEgiEq5FtNZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797056999;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=AfT6nx+OSQxu5fPvZZJcLVRqzNVb5sK9Q2Kzyh/1nio=;
	b=a6U1SUcEdinpox0VFJa3x3S67YSresy1LEi/UECGG+FBw4DuaAYnA4YlmkUu+++O62e6
	 o9ntrZERS8ssu/V5K1LldXj+0wqNAmmI5QWGfPSd002n2vaVRQ/ihYW2NVG7oZCjO8h52
	 NPg/603FIQZAGWrDUWfo4tEmU0SvvZD/jZACS3pRO9trpac1AZpbT0fWfOQvyvE+cCE57
	 f/HT3mwkH8kDdWJtzCa+C64CGmPj6DOvbOcwl983Rk26YMomndo6JU9JGFT+yLxl9Uzwk
	 iAv/diyFDGjxL8BNBrl1+/8V5C3uu+8St7zPHKXWhwJCsKrADsSMHREdhdjbxJiFTDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="lcdhFN/2";
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2657C606A31D;
	Sat, 12 Dec 2026 06:29:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2657C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=lcdhFN/2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=Af
	T6nx+OSQxu5fPvZZJcLVRqzNVb5sK9Q2Kzyh/1nio=; b=lcdhFN/2szAxyctWXe
	CpGUMisSyax9uDqDNA6Km1GTYFvWho7f/VpYvzj6186qkrknESon4gzAnnfP4zM0
	kVan8KWLxzpQLfjjl1dVaIKA/rhKB+BTSNutJoM2tcLd+NvS70SXT/pMp3o99eEd
	KDK/HnVaKyFIpGb4em90RL1Lk=
Received: from WIN-TOG0NDEIICD.localdomain (unknown [])
	by gzga-smtp-mtada-g1-1 (Coremail) with SMTP id _____wDHr7_K6Rxr4X+YNg--.9968S4;
	Sat, 12 Dec 2026 14:29:36 +0800 (CST)
From: Shirong Zhao <shxzhaosr@163.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Shuah Khan <shuah@kernel.org>,
	Valentina Manea <valentina.manea.m@gmail.com>,
	Hongren Zheng <i@zenithal.me>
Cc: linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 2/3] usbip: vhci: give back unsent URBs locally on unlink
Date: Sat, 12 Dec 2026 14:29:29 +0800
Message-ID: <20261212062930.36-3-shxzhaosr@163.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261212062930.36-1-shxzhaosr@163.com>
References: <20261212062930.36-1-shxzhaosr@163.com>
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
X-CM-TRANSID:_____wDHr7_K6Rxr4X+YNg--.9968S4
X-Coremail-Antispam: 1Uf129KBjvJXoW3JF4UGF48uFW7JF4xKryrXrb_yoWfKr18pF
	WrGayayF4jvFZIqr4UKF4vywnavw4jg345KrZrJayUJ3y2v3y5GF1IkrWYvFZ5JrWDCrZ3
	trWqq39xCF4UX3JanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jl38nUUUUU=
X-CM-SenderInfo: hvk06xhdrv2qqrwthudrp/xtbC7RCQzmsc6dDF+QAA3R

vhci_tx_loop() sends all queued CMD_SUBMITs before the queued
CMD_UNLINKs, but a URB that is submitted after the submit pass and
unlinked right away gets its CMD_UNLINK on the wire first.  The peer
finds no such request and answers RET_UNLINK.  Depending on how far
vhci_tx got with the CMD_SUBMIT when that answer arrives:

 - still queued on priv_tx: vhci_recv_ret_unlink() does not find it
   and frees the vhci_unlink.  urb->unlinked is already set, so if the
   connection goes down before the request completes, nothing gives
   the URB back and usb_kill_urb() in usb_hcd_flush_endpoint() waits
   forever.
 - being sent: vhci_rx frees the vhci_priv under vhci_tx.
 - sent: the URB is given back with the RET_UNLINK status, and the
   real RET_SUBMIT that follows is treated as a protocol error that
   drops the connection.

Record per request whether its CMD_SUBMIT is queued, being sent, sent,
or failed to send.  If the target of an unlink has not been sent and
never will be, give the URB back in vhci_urb_dequeue(), as is already
done once the connection is down, instead of queueing a CMD_UNLINK.
vhci_tx finishes the CMD_SUBMIT in progress before it sends any
CMD_UNLINK, so the peer now always sees a CMD_UNLINK after the
CMD_SUBMIT it refers to.

While at it, read urb->hcpriv under vdev->priv_lock.  vhci_rx frees the
vhci_priv and clears urb->hcpriv holding only priv_lock, so
vhci_urb_dequeue() could dereference a vhci_priv that has just been
freed.  Look vdev up by port number, as vhci_urb_enqueue() does.

Fixes: 04679b3489e0 ("Staging: USB/IP: add client driver")
Cc: stable@vger.kernel.org
Signed-off-by: Shirong Zhao <shxzhaosr@163.com>
---
v2:
 - New patch.  It addresses the Sashiko findings on v1 where a
   RET_UNLINK dropped the vhci_unlink of a still pending URB and
   usb_kill_urb() hung on disconnect, by making that state
   unreachable rather than handling it on receive.
---
 drivers/usb/usbip/vhci.h     |  14 +++++
 drivers/usb/usbip/vhci_hcd.c | 107 ++++++++++++++++++-----------------
 drivers/usb/usbip/vhci_tx.c  |  21 +++++++
 3 files changed, 90 insertions(+), 52 deletions(-)

diff --git a/drivers/usb/usbip/vhci.h b/drivers/usb/usbip/vhci.h
index 5659dce..f71711b 100644
--- a/drivers/usb/usbip/vhci.h
+++ b/drivers/usb/usbip/vhci.h
@@ -48,6 +48,17 @@ struct vhci_device {
 	wait_queue_head_t waitq_tx;
 };
 
+/*
+ * Where a request is in its transmission.  vhci_priv is allocated zeroed,
+ * so a new request starts as VHCI_PRIV_QUEUED.
+ */
+enum vhci_priv_state {
+	VHCI_PRIV_QUEUED = 0,	/* on priv_tx, CMD_SUBMIT not sent yet */
+	VHCI_PRIV_SENDING,	/* on priv_rx, vhci_tx is sending CMD_SUBMIT */
+	VHCI_PRIV_SENT,		/* on priv_rx, CMD_SUBMIT fully sent */
+	VHCI_PRIV_TX_FAILED,	/* on priv_rx, sending CMD_SUBMIT failed */
+};
+
 /* urb->hcpriv, use container_of() */
 struct vhci_priv {
 	unsigned long seqnum;
@@ -55,6 +66,9 @@ struct vhci_priv {
 
 	struct vhci_device *vdev;
 	struct urb *urb;
+
+	/* protected by vdev->priv_lock */
+	enum vhci_priv_state state;
 };
 
 struct vhci_unlink {
diff --git a/drivers/usb/usbip/vhci_hcd.c b/drivers/usb/usbip/vhci_hcd.c
index 39e8faf..1421070 100644
--- a/drivers/usb/usbip/vhci_hcd.c
+++ b/drivers/usb/usbip/vhci_hcd.c
@@ -896,87 +896,90 @@ static int vhci_urb_dequeue(struct usb_hcd *hcd, struct urb *urb, int status)
 {
 	struct vhci_hcd *vhci_hcd = hcd_to_vhci_hcd(hcd);
 	struct vhci *vhci = vhci_hcd->vhci;
-	struct vhci_priv *priv;
+	struct vhci_unlink *unlink;
 	struct vhci_device *vdev;
+	struct vhci_priv *priv;
 	unsigned long flags;
+	int ret;
+
+	/*
+	 * vhci_rx frees the vhci_priv and clears urb->hcpriv under
+	 * vdev->priv_lock only, so find vdev by port number and read
+	 * urb->hcpriv under that lock.
+	 */
+	vdev = &vhci_hcd->vdev[urb->dev->portnum - 1];
 
 	spin_lock_irqsave(&vhci->lock, flags);
+	spin_lock(&vdev->priv_lock);
 
 	priv = urb->hcpriv;
 	if (!priv) {
 		/* URB was never linked! or will be soon given back by
 		 * vhci_rx. */
-		spin_unlock_irqrestore(&vhci->lock, flags);
-		return -EIDRM;
-	}
-
-	{
-		int ret = 0;
-
-		ret = usb_hcd_check_unlink_urb(hcd, urb, status);
-		if (ret) {
-			spin_unlock_irqrestore(&vhci->lock, flags);
-			return ret;
-		}
+		ret = -EIDRM;
+		goto out_unlock;
 	}
 
-	 /* send unlink request here? */
-	vdev = priv->vdev;
+	ret = usb_hcd_check_unlink_urb(hcd, urb, status);
+	if (ret)
+		goto out_unlock;
 
-	if (!vdev->ud.tcp_socket) {
-		/* tcp connection is closed */
-		spin_lock(&vdev->priv_lock);
+	if (!vdev->ud.tcp_socket || priv->state == VHCI_PRIV_QUEUED ||
+	    priv->state == VHCI_PRIV_TX_FAILED) {
+		/*
+		 * The peer has not received this CMD_SUBMIT and never will,
+		 * and vhci_tx is not using the request: give the URB back
+		 * here.  Queueing a CMD_UNLINK instead could put it on the
+		 * wire ahead of the CMD_SUBMIT it refers to.
+		 */
+		if (!vdev->ud.tcp_socket)
+			pr_info("device %p seems to be disconnected\n", vdev);
 
 		list_del(&priv->list);
 		kfree(priv);
 		urb->hcpriv = NULL;
+		/* as vhci_recv_ret_submit() does */
+		if (urb->num_sgs)
+			urb->transfer_flags &= ~URB_DMA_MAP_SG;
 
 		spin_unlock(&vdev->priv_lock);
-
-		/*
-		 * If tcp connection is alive, we have sent CMD_UNLINK.
-		 * vhci_rx will receive RET_UNLINK and give back the URB.
-		 * Otherwise, we give back it here.
-		 */
 		usb_hcd_unlink_urb_from_ep(hcd, urb);
-
 		spin_unlock_irqrestore(&vhci->lock, flags);
-		usb_hcd_giveback_urb(hcd, urb, urb->status);
-		spin_lock_irqsave(&vhci->lock, flags);
 
-	} else {
-		/* tcp connection is alive */
-		struct vhci_unlink *unlink;
-
-		spin_lock(&vdev->priv_lock);
-
-		/* setup CMD_UNLINK pdu */
-		unlink = kzalloc_obj(struct vhci_unlink, GFP_ATOMIC);
-		if (!unlink) {
-			spin_unlock(&vdev->priv_lock);
-			spin_unlock_irqrestore(&vhci->lock, flags);
-			usbip_event_add(&vdev->ud, VDEV_EVENT_ERROR_MALLOC);
-			return -ENOMEM;
-		}
+		usb_hcd_giveback_urb(hcd, urb, urb->status);
+		return 0;
+	}
 
-		unlink->seqnum = atomic_inc_return(&vhci_hcd->seqnum);
-		if (unlink->seqnum == 0xffff)
-			dev_info(hcd_dev(hcd), "seqnum max\n");
+	/*
+	 * CMD_SUBMIT is being or has been sent.  vhci_tx finishes the
+	 * current CMD_SUBMIT before it sends any CMD_UNLINK, so the peer
+	 * sees the two in order.  vhci_rx gives the URB back on RET_SUBMIT
+	 * or RET_UNLINK.
+	 */
+	unlink = kzalloc_obj(struct vhci_unlink, GFP_ATOMIC);
+	if (!unlink) {
+		spin_unlock(&vdev->priv_lock);
+		spin_unlock_irqrestore(&vhci->lock, flags);
+		usbip_event_add(&vdev->ud, VDEV_EVENT_ERROR_MALLOC);
+		return -ENOMEM;
+	}
 
-		unlink->unlink_seqnum = priv->seqnum;
+	unlink->seqnum = atomic_inc_return(&vhci_hcd->seqnum);
+	if (unlink->seqnum == 0xffff)
+		dev_info(hcd_dev(hcd), "seqnum max\n");
 
-		/* send cmd_unlink and try to cancel the pending URB in the
-		 * peer */
-		list_add_tail(&unlink->list, &vdev->unlink_tx);
-		wake_up(&vdev->waitq_tx);
+	unlink->unlink_seqnum = priv->seqnum;
 
-		spin_unlock(&vdev->priv_lock);
-	}
+	/* send cmd_unlink and try to cancel the pending URB in the peer */
+	list_add_tail(&unlink->list, &vdev->unlink_tx);
+	wake_up(&vdev->waitq_tx);
 
+out_unlock:
+	spin_unlock(&vdev->priv_lock);
 	spin_unlock_irqrestore(&vhci->lock, flags);
 
 	usbip_dbg_vhci_hc("leave\n");
-	return 0;
+	return ret;
 }
 
 static void vhci_cleanup_unlink_list(struct vhci_device *vdev,
diff --git a/drivers/usb/usbip/vhci_tx.c b/drivers/usb/usbip/vhci_tx.c
index c4a9418..f5171f7 100644
--- a/drivers/usb/usbip/vhci_tx.c
+++ b/drivers/usb/usbip/vhci_tx.c
@@ -40,6 +40,7 @@ static struct vhci_priv *dequeue_from_priv_tx(struct vhci_device *vdev)
 
 	list_for_each_entry_safe(priv, tmp, &vdev->priv_tx, list) {
 		list_move_tail(&priv->list, &vdev->priv_rx);
+		priv->state = VHCI_PRIV_SENDING;
 		spin_unlock_irqrestore(&vdev->priv_lock, flags);
 		return priv;
 	}
@@ -49,6 +50,21 @@ static struct vhci_priv *dequeue_from_priv_tx(struct vhci_device *vdev)
 	return NULL;
 }
 
+/*
+ * vhci_tx does not touch @priv or its URB after this, so vhci_rx may now
+ * free @priv and give the URB back.  @state is either VHCI_PRIV_SENT or
+ * VHCI_PRIV_TX_FAILED.
+ */
+static void vhci_tx_done(struct vhci_device *vdev, struct vhci_priv *priv,
+			 enum vhci_priv_state state)
+{
+	unsigned long flags;
+
+	spin_lock_irqsave(&vdev->priv_lock, flags);
+	priv->state = state;
+	spin_unlock_irqrestore(&vdev->priv_lock, flags);
+}
+
 static int vhci_send_cmd_submit(struct vhci_device *vdev)
 {
 	struct usbip_iso_packet_descriptor *iso_buffer = NULL;
@@ -84,6 +100,7 @@ static int vhci_send_cmd_submit(struct vhci_device *vdev)
 
 		iov = kzalloc_objs(*iov, iovnum);
 		if (!iov) {
+			vhci_tx_done(vdev, priv, VHCI_PRIV_TX_FAILED);
 			usbip_event_add(&vdev->ud, SDEV_EVENT_ERROR_MALLOC);
 			return -ENOMEM;
 		}
@@ -125,6 +142,7 @@ static int vhci_send_cmd_submit(struct vhci_device *vdev)
 
 			iso_buffer = usbip_alloc_iso_desc_pdu(urb, &len);
 			if (!iso_buffer) {
+				vhci_tx_done(vdev, priv, VHCI_PRIV_TX_FAILED);
 				usbip_event_add(&vdev->ud,
 						SDEV_EVENT_ERROR_MALLOC);
 				goto err_iso_buffer;
@@ -141,11 +159,14 @@ static int vhci_send_cmd_submit(struct vhci_device *vdev)
 		if (ret != txsize) {
 			pr_err("sendmsg failed!, ret=%d for %zd\n", ret,
 			       txsize);
+			vhci_tx_done(vdev, priv, VHCI_PRIV_TX_FAILED);
 			usbip_event_add(&vdev->ud, VDEV_EVENT_ERROR_TCP);
 			err = -EPIPE;
 			goto err_tx;
 		}
 
+		vhci_tx_done(vdev, priv, VHCI_PRIV_SENT);
+
 		kfree(iov);
 		/* This is only for isochronous case */
 		kfree(iso_buffer);
-- 
2.53.0

