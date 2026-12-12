Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797064281;
	b=OPGOpDayHSeWKM492p2BTOTDgrF7636pY8pqLJ315Q9veRFiJh8zkgGz1VubakZIS+HK
	 pLXGGRVlQjWmW0WHwi1ZTytTTwKse14nN+0e81/AfnMXBtoVz/MJwTc0ZesWq17W0XVyZ
	 R/HHV1h48BzYx1OhFML48713p7C/xkIiiTKWkOViBix7q16wlgbCIKDB0pWzvuBXS3Ppm
	 Gp+u8iBw08y5m5JGOs8XnpgL980rrKSNZjhl9MYlnypzLQB2G73P7b9Aii2bkGNtSImDV
	 e5tM+kQnQFj0sKvk8yhsCPDJZ/+OOpBYDXDeOTY8A0pqEZuv1qgeGkKkYCP0+72LaeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797064281;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=k51HO902Oyip6hwiqVarI9ZIjVvhcYAsMF4MGLKS0G8=;
	b=af2bDyEF4547AmZcamwsyzlb1jLGXr3HfHxGUzBxjxbcmKHaL0AdzC1b3rOu+9N+w274
	 fVrIB8gSA1IW9XLbbMvNH2YbdbPibPeri9FFKvJXDifrDes+s8SZma0ZdpWNn86E88knD
	 /vJQN6h/xwhWBVY/68UoRlowQ0f1NBmkfq6gBQ2/Z8pIMPJscE2NTtWa8j105ke2/fbqf
	 63rsD2tsV6yLdt0BslFqavglo9IvFugaN8NCN8lbfn/S6s2EdlAA/oFkRuaTRYmca9oaO
	 cPAUcdNGf4OS8z+IVbgy+5/rSmn7c4I02XDS6ELoR2NCwMXO74955a7LuPHd5CLtgXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=gmV6zxGU;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 504AE606A31A;
	Sat, 12 Dec 2026 08:31:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 504AE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=gmV6zxGU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=k5
	1HO902Oyip6hwiqVarI9ZIjVvhcYAsMF4MGLKS0G8=; b=gmV6zxGU4CfjGNLs6U
	DTuWKOWVgKxpsrAn5UcDL4/WbUPe7QWOs+KQRBwxi6FFtQ7yKNgGxTPZbPKCp417
	rTf0gMva0fluIA69W3DMlhCWySI29Cv8TaURJGHgy64JH78Zh6WnOa3QzG1tsDhO
	LNqCSgNm/oGQayqR0NUg38ZPI=
Received: from WIN-TOG0NDEIICD.localdomain (unknown [])
	by gzga-smtp-mtada-g0-0 (Coremail) with SMTP id _____wD3H1hBBh1rxyhvPA--.41742S4;
	Sat, 12 Dec 2026 16:31:00 +0800 (CST)
From: Shirong Zhao <shxzhaosr@163.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Shuah Khan <shuah@kernel.org>,
	Valentina Manea <valentina.manea.m@gmail.com>,
	Hongren Zheng <i@zenithal.me>
Cc: linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3 2/3] usbip: vhci: fix use-after-free on early completion
Date: Sat, 12 Dec 2026 16:30:55 +0800
Message-ID: <20261212083057.24-3-shxzhaosr@163.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261212083057.24-1-shxzhaosr@163.com>
References: <20261212083057.24-1-shxzhaosr@163.com>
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
X-CM-TRANSID:_____wD3H1hBBh1rxyhvPA--.41742S4
X-Coremail-Antispam: 1Uf129KBjvJXoW3KFW5Kr15CF15Wr18Zry7Wrg_yoWDtw17pF
	Z5Ga4ayF4UtF4aqr47CF4qywnavw4Sq343KFZrt3yjk3y2y345CF1xA3yYvrWxJrWUCan3
	tFWqy39xCF4UXw7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jliihUUUUU=
X-CM-SenderInfo: hvk06xhdrv2qqrwthudrp/xtbC7gW08msdBkXU4wAA3v

vhci_send_cmd_submit() moves a request from priv_tx to priv_rx before
it transmits the CMD_SUBMIT PDU.  A peer that does not wait for the
PDU can send RET_SUBMIT for that seqnum while vhci_tx is still
building or sending it.  vhci_rx then finds the request on priv_rx,
frees the vhci_priv and gives the URB back; vhci_tx goes on to
dereference the freed vhci_priv and the URB, and may send from a
transfer buffer that the completion handler has already freed.

  BUG: KASAN: slab-use-after-free in vhci_send_cmd_submit
  Read of size 8 at addr ... by task vhci_tx
  ...
  Freed by task ...:
    pickup_urb_and_free_priv
    vhci_recv_ret_submit
    vhci_rx_loop

Track the request state (QUEUED, SENDING, SENT, TX_FAILED) in
struct vhci_priv.  vhci_tx marks SENDING before the send and SENT or
TX_FAILED afterwards.

On RET_SUBMIT, if vhci_tx is still sending the request, wait for it to
finish.  A compliant peer can only hit the window between
kernel_sendmsg() returning and the state update, so the wait is
bounded.  An answer to a request that is still being sent after that,
or that failed to send, is a protocol violation: drop the connection
and leave the request to be given back by the shutdown path.

On RET_UNLINK no wait is needed: after the previous state transition a
compliant peer can only answer once the target CMD_SUBMIT has been
sent.  The target-not-sent branch is a defensive check; if it ever
triggers, keep the vhci_unlink for shutdown cleanup and drop the
connection.

RET_UNLINK looks up its target the same way and has the same problem;
this patch also prevents that lookup from freeing a request that is
still being sent.

Reported-by: syzbot+549021d06a2b557303bd@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=549021d06a2b557303bd
Fixes: 04679b3489e0 ("Staging: USB/IP: add client driver")
Cc: stable@vger.kernel.org
Signed-off-by: Shirong Zhao <shxzhaosr@163.com>
---
v3:
 - Fold the request state and the rx wait into this patch so that the
   intermediate series cannot free priv before vhci_tx_done() writes
   state (Sashiko).  The final code is unchanged.
 - The RET_UNLINK target-not-SENT branch is explicitly defensive.
---
 drivers/usb/usbip/vhci.h     | 17 +++++++
 drivers/usb/usbip/vhci_hcd.c |  1 +
 drivers/usb/usbip/vhci_rx.c  | 95 +++++++++++++++++++++++++++++++++---
 drivers/usb/usbip/vhci_tx.c  | 23 +++++++++
 4 files changed, 130 insertions(+), 6 deletions(-)

diff --git a/drivers/usb/usbip/vhci.h b/drivers/usb/usbip/vhci.h
index 5659dce..dd8523e 100644
--- a/drivers/usb/usbip/vhci.h
+++ b/drivers/usb/usbip/vhci.h
@@ -46,6 +46,20 @@ struct vhci_device {
 
 	/* vhci_tx thread sleeps for this queue */
 	wait_queue_head_t waitq_tx;
+
+	/* vhci_rx waits here for vhci_tx to finish sending a CMD_SUBMIT */
+	wait_queue_head_t waitq_rx;
+};
+
+/*
+ * Where a request is in its transmission.  vhci_priv is allocated zeroed,
+ * so a new request starts as VHCI_PRIV_QUEUED.
+ */
+enum vhci_priv_state {
+	VHCI_PRIV_QUEUED = 0,	/* on priv_tx, CMD_SUBMIT not sent yet */
+	VHCI_PRIV_SENDING,	/* on priv_rx, vhci_tx is sending CMD_SUBMIT */
+	VHCI_PRIV_SENT,		/* on priv_rx, CMD_SUBMIT fully sent */
+	VHCI_PRIV_TX_FAILED,	/* on priv_rx, sending CMD_SUBMIT failed */
 };
 
 /* urb->hcpriv, use container_of() */
@@ -55,6 +69,9 @@ struct vhci_priv {
 
 	struct vhci_device *vdev;
 	struct urb *urb;
+
+	/* protected by vdev->priv_lock */
+	enum vhci_priv_state state;
 };
 
 struct vhci_unlink {
diff --git a/drivers/usb/usbip/vhci_hcd.c b/drivers/usb/usbip/vhci_hcd.c
index 39e8faf..b792be2 100644
--- a/drivers/usb/usbip/vhci_hcd.c
+++ b/drivers/usb/usbip/vhci_hcd.c
@@ -1142,6 +1142,7 @@ static void vhci_device_init(struct vhci_device *vdev)
 	spin_lock_init(&vdev->priv_lock);
 
 	init_waitqueue_head(&vdev->waitq_tx);
+	init_waitqueue_head(&vdev->waitq_rx);
 
 	vdev->ud.eh_ops.shutdown = vhci_shutdown_connection;
 	vdev->ud.eh_ops.reset = vhci_device_reset;
diff --git a/drivers/usb/usbip/vhci_rx.c b/drivers/usb/usbip/vhci_rx.c
index 741107a..ce093f2 100644
--- a/drivers/usb/usbip/vhci_rx.c
+++ b/drivers/usb/usbip/vhci_rx.c
@@ -52,6 +52,69 @@ struct urb *pickup_urb_and_free_priv(struct vhci_device *vdev, __u32 seqnum)
 	return urb;
 }
 
+/*
+ * A compliant peer answers a CMD_SUBMIT only after it has received all of
+ * it, so a RET_SUBMIT can only race the short window between the end of
+ * kernel_sendmsg() and vhci_tx_done().  An answer that comes earlier is a
+ * protocol violation; do not let it stall vhci_rx for longer than this.
+ */
+#define VHCI_RX_TX_WAIT_MS	1000
+
+/* caller must hold vdev->priv_lock */
+static struct vhci_priv *vhci_find_priv_rx(struct vhci_device *vdev,
+					   __u32 seqnum)
+{
+	struct vhci_priv *priv;
+
+	list_for_each_entry(priv, &vdev->priv_rx, list)
+		if (priv->seqnum == seqnum)
+			return priv;
+
+	return NULL;
+}
+
+static bool vhci_priv_sending(struct vhci_device *vdev, __u32 seqnum)
+{
+	struct vhci_priv *priv;
+	unsigned long flags;
+	bool sending;
+
+	spin_lock_irqsave(&vdev->priv_lock, flags);
+	priv = vhci_find_priv_rx(vdev, seqnum);
+	sending = priv && priv->state == VHCI_PRIV_SENDING;
+	spin_unlock_irqrestore(&vdev->priv_lock, flags);
+
+	return sending;
+}
+
+/*
+ * Pick up the URB a RET_SUBMIT refers to, but only once its CMD_SUBMIT has
+ * been fully sent: until then vhci_tx is still using the request and the
+ * transfer buffer.  If the request exists but was not sent, return NULL
+ * and set *unsent; the request is then left for connection shutdown.
+ */
+static struct urb *vhci_pickup_sent_urb(struct vhci_device *vdev,
+					__u32 seqnum, bool *unsent)
+{
+	struct vhci_priv *priv;
+	struct urb *urb = NULL;
+	unsigned long flags;
+
+	wait_event_interruptible_timeout(vdev->waitq_rx,
+					 !vhci_priv_sending(vdev, seqnum) ||
+					 kthread_should_stop(),
+					 msecs_to_jiffies(VHCI_RX_TX_WAIT_MS));
+
+	spin_lock_irqsave(&vdev->priv_lock, flags);
+	priv = vhci_find_priv_rx(vdev, seqnum);
+	*unsent = priv && priv->state != VHCI_PRIV_SENT;
+	if (priv && !*unsent)
+		urb = pickup_urb_and_free_priv(vdev, seqnum);
+	spin_unlock_irqrestore(&vdev->priv_lock, flags);
+
+	return urb;
+}
+
 static void vhci_recv_ret_submit(struct vhci_device *vdev,
 				 struct usbip_header *pdu)
 {
@@ -60,15 +123,18 @@ static void vhci_recv_ret_submit(struct vhci_device *vdev,
 	struct usbip_device *ud = &vdev->ud;
 	struct urb *urb;
 	unsigned long flags;
+	bool unsent;
 
-	spin_lock_irqsave(&vdev->priv_lock, flags);
-	urb = pickup_urb_and_free_priv(vdev, pdu->base.seqnum);
-	spin_unlock_irqrestore(&vdev->priv_lock, flags);
+	urb = vhci_pickup_sent_urb(vdev, pdu->base.seqnum, &unsent);
 
 	if (!urb) {
-		pr_err("cannot find a urb of seqnum %u max seqnum %u\n",
-			pdu->base.seqnum,
-			atomic_read(&vhci_hcd->seqnum));
+		if (unsent)
+			pr_err("RET_SUBMIT for seqnum %u before its CMD_SUBMIT was sent\n",
+			       pdu->base.seqnum);
+		else
+			pr_err("cannot find a urb of seqnum %u max seqnum %u\n",
+			       pdu->base.seqnum,
+			       atomic_read(&vhci_hcd->seqnum));
 		usbip_event_add(ud, VDEV_EVENT_ERROR_TCP);
 		return;
 	}
@@ -141,6 +207,7 @@ static void vhci_recv_ret_unlink(struct vhci_device *vdev,
 	struct vhci_hcd *vhci_hcd = vdev_to_vhci_hcd(vdev);
 	struct vhci *vhci = vhci_hcd->vhci;
 	struct vhci_unlink *unlink;
+	struct vhci_priv *priv;
 	struct urb *urb;
 	unsigned long flags;
 
@@ -154,6 +221,22 @@ static void vhci_recv_ret_unlink(struct vhci_device *vdev,
 	}
 
 	spin_lock_irqsave(&vdev->priv_lock, flags);
+	/*
+	 * Defensive check.  vhci_urb_dequeue() queues CMD_UNLINK only once
+	 * vhci_tx has started the target CMD_SUBMIT, and vhci_tx finishes that
+	 * CMD_SUBMIT before it sends CMD_UNLINK, so a compliant peer can only
+	 * answer when the target is VHCI_PRIV_SENT.  If this ever triggers,
+	 * treat it as a protocol error and keep the unlink for cleanup.
+	 */
+	priv = vhci_find_priv_rx(vdev, unlink->unlink_seqnum);
+	if (priv && priv->state != VHCI_PRIV_SENT) {
+		list_add_tail(&unlink->list, &vdev->unlink_rx);
+		spin_unlock_irqrestore(&vdev->priv_lock, flags);
+		pr_err("RET_UNLINK %u before its target CMD_SUBMIT was sent\n",
+		       pdu->base.seqnum);
+		usbip_event_add(&vdev->ud, VDEV_EVENT_ERROR_TCP);
+		return;
+	}
 	urb = pickup_urb_and_free_priv(vdev, unlink->unlink_seqnum);
 	spin_unlock_irqrestore(&vdev->priv_lock, flags);
 
diff --git a/drivers/usb/usbip/vhci_tx.c b/drivers/usb/usbip/vhci_tx.c
index c4a9418..a699b4f 100644
--- a/drivers/usb/usbip/vhci_tx.c
+++ b/drivers/usb/usbip/vhci_tx.c
@@ -40,6 +40,7 @@ static struct vhci_priv *dequeue_from_priv_tx(struct vhci_device *vdev)
 
 	list_for_each_entry_safe(priv, tmp, &vdev->priv_tx, list) {
 		list_move_tail(&priv->list, &vdev->priv_rx);
+		priv->state = VHCI_PRIV_SENDING;
 		spin_unlock_irqrestore(&vdev->priv_lock, flags);
 		return priv;
 	}
@@ -49,6 +50,23 @@ static struct vhci_priv *dequeue_from_priv_tx(struct vhci_device *vdev)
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
+
+	wake_up(&vdev->waitq_rx);
+}
+
 static int vhci_send_cmd_submit(struct vhci_device *vdev)
 {
 	struct usbip_iso_packet_descriptor *iso_buffer = NULL;
@@ -84,6 +102,7 @@ static int vhci_send_cmd_submit(struct vhci_device *vdev)
 
 		iov = kzalloc_objs(*iov, iovnum);
 		if (!iov) {
+			vhci_tx_done(vdev, priv, VHCI_PRIV_TX_FAILED);
 			usbip_event_add(&vdev->ud, SDEV_EVENT_ERROR_MALLOC);
 			return -ENOMEM;
 		}
@@ -125,6 +144,7 @@ static int vhci_send_cmd_submit(struct vhci_device *vdev)
 
 			iso_buffer = usbip_alloc_iso_desc_pdu(urb, &len);
 			if (!iso_buffer) {
+				vhci_tx_done(vdev, priv, VHCI_PRIV_TX_FAILED);
 				usbip_event_add(&vdev->ud,
 						SDEV_EVENT_ERROR_MALLOC);
 				goto err_iso_buffer;
@@ -141,11 +161,14 @@ static int vhci_send_cmd_submit(struct vhci_device *vdev)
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

