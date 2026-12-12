Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797056999;
	b=eYC2K1s8UrtcFcNN/MMMWfe2ntxuSizc37PCvFB4Ehweh8SuDpW75HblnOnfYffNqOPw
	 d6N8g4zqm223vAMkbeWFllge14SP2Ia1cA/7POCMwnz7b0swCp4GedSrQDY0zbR2dH1PI
	 EKTUgLtNjlB+Jpayc8Tdajhbp83Qcd6Oi0KGdJvkqBSquyOXitNba2S0V2+i6IkmMxs/Z
	 AH7uGDD9mfnvl/uQhe8K4ZO/ezNKxc1SGM9z4Cy9wVjZKArwvR80/hUO2ogTvzZgk3QE6
	 /TKVZKx3Zps8NDbwZZNZytvSAopC4O/9oGhg4dfqCbo7Mp+t3y1frWc+C8j1YzLk+Zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797056999;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=GouHk502Dxy0t++uGuW+3xnLfacNJ94nsyzi/Y+7r5U=;
	b=Eta9baVI3Bho9+I3JHm93Icnn5Fc7XBNWvWn44p0UEiInx0tiAG5qILKw6zCgcsXI1Us
	 VjkhVEGyTmnFgnclzz2BAY7ciDWixlix58BCYI5kH3p/CDFhn9tL2bDQmBrLrn3WtTOQT
	 T9KXUfdQuRtqpQ2gIBVBRzJbyLESomFl9120GWgmHD/4NsF49XHVzhU3fOEjk6+cq9sCk
	 42LK2Pluz2zilM3agrFtv0mJ4VLkhKKNe0wd1StRVzVaVlN0d/DApxa2VXARSDL/t62mV
	 DCBMsStYRFzSXO60L6BNJ59m/oD/ZuSzYOkvSCaY7cyWFe8wnRoNk0Z+7JaKBr0EBpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="Vc/ZFuKu";
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 264CB606A31A;
	Sat, 12 Dec 2026 06:29:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 264CB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Vc/ZFuKu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=Go
	uHk502Dxy0t++uGuW+3xnLfacNJ94nsyzi/Y+7r5U=; b=Vc/ZFuKudjxiM86QFv
	gC28avXDxLwAbJQk1Xru5QZeFWi1Ks0b1jt9MKaPLJNxPr20KTZriEbSuj968mD8
	zaUzkaiynspe34DnLihnXQ2BT9kA8JlAmWwKUexVj6ZBU+6YCvk0zQOefA334Fie
	UL5NcKuLLpvw1NPbddxZVqAjg=
Received: from WIN-TOG0NDEIICD.localdomain (unknown [])
	by gzga-smtp-mtada-g1-1 (Coremail) with SMTP id _____wDHr7_K6Rxr4X+YNg--.9968S5;
	Sat, 12 Dec 2026 14:29:36 +0800 (CST)
From: Shirong Zhao <shxzhaosr@163.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Shuah Khan <shuah@kernel.org>,
	Valentina Manea <valentina.manea.m@gmail.com>,
	Hongren Zheng <i@zenithal.me>
Cc: linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 3/3] usbip: vhci: fix use-after-free on early completion
Date: Sat, 12 Dec 2026 14:29:30 +0800
Message-ID: <20261212062930.36-4-shxzhaosr@163.com>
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
X-CM-TRANSID:_____wDHr7_K6Rxr4X+YNg--.9968S5
X-Coremail-Antispam: 1Uf129KBjvJXoW3AFyUGr48CF4kArWktFy7Wrg_yoW3Kw4kpF
	WrJa4ayF4UAFsFqrsrGFWjy3WFywsIg398KFZrJw4jk3y2y3sxCF1IyryY9rZ7JrW8uFs3
	tr4Dt39xCF4UXw7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jtmiiUUUUU=
X-CM-SenderInfo: hvk06xhdrv2qqrwthudrp/xtbC7RGQzmsc6dHGLgAA3F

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

RET_UNLINK looks up its target the same way and has the same problem.

Use the request state added by the previous patch.

On RET_SUBMIT, if vhci_tx is still sending the request, wait for it to
finish.  A compliant peer can only hit the window between
kernel_sendmsg() returning and the state update, so the wait is
bounded.  An answer to a request that is still being sent after that,
or that failed to send, is a protocol violation: drop the connection
and leave the request to be given back by the shutdown path.

On RET_UNLINK no wait is needed: after the previous patch a compliant
peer can only answer once the target CMD_SUBMIT has been sent.  The
target-not-sent branch is a defensive check; the state machine should
make it unreachable.  If it ever triggers, put the vhci_unlink back on
unlink_rx so that vhci_device_unlink_cleanup() gives the URB back, and
drop the connection.

Reported-by: syzbot+549021d06a2b557303bd@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=549021d06a2b557303bd
Fixes: 04679b3489e0 ("Staging: USB/IP: add client driver")
Cc: stable@vger.kernel.org
Signed-off-by: Shirong Zhao <shxzhaosr@163.com>
---
v2:
 - Rebased on the request state introduced by 2/3.
 - Bound the RET_SUBMIT wait so a peer blocking vhci_tx in
   kernel_sendmsg() cannot stall vhci_rx (Sashiko).
 - RET_UNLINK no longer waits.  A RET_UNLINK for an unsent target keeps
   the vhci_unlink for shutdown cleanup instead of dropping it
   (Sashiko).  This branch is defensive; the state machine should make
   it unreachable.
 - Leave pickup_urb_and_free_priv() and the cleanup path unchanged.
---
 drivers/usb/usbip/vhci.h     |  3 ++
 drivers/usb/usbip/vhci_hcd.c |  1 +
 drivers/usb/usbip/vhci_rx.c  | 95 +++++++++++++++++++++++++++++++++---
 drivers/usb/usbip/vhci_tx.c  |  2 +
 4 files changed, 95 insertions(+), 6 deletions(-)

diff --git a/drivers/usb/usbip/vhci.h b/drivers/usb/usbip/vhci.h
index f71711b..dd8523e 100644
--- a/drivers/usb/usbip/vhci.h
+++ b/drivers/usb/usbip/vhci.h
@@ -46,6 +46,9 @@ struct vhci_device {
 
 	/* vhci_tx thread sleeps for this queue */
 	wait_queue_head_t waitq_tx;
+
+	/* vhci_rx waits here for vhci_tx to finish sending a CMD_SUBMIT */
+	wait_queue_head_t waitq_rx;
 };
 
 /*
diff --git a/drivers/usb/usbip/vhci_hcd.c b/drivers/usb/usbip/vhci_hcd.c
index 1421070..b4f2b16 100644
--- a/drivers/usb/usbip/vhci_hcd.c
+++ b/drivers/usb/usbip/vhci_hcd.c
@@ -1145,6 +1145,7 @@ static void vhci_device_init(struct vhci_device *vdev)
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
index f5171f7..a699b4f 100644
--- a/drivers/usb/usbip/vhci_tx.c
+++ b/drivers/usb/usbip/vhci_tx.c
@@ -63,6 +63,8 @@ static void vhci_tx_done(struct vhci_device *vdev, struct vhci_priv *priv,
 	spin_lock_irqsave(&vdev->priv_lock, flags);
 	priv->state = state;
 	spin_unlock_irqrestore(&vdev->priv_lock, flags);
+
+	wake_up(&vdev->waitq_rx);
 }
 
 static int vhci_send_cmd_submit(struct vhci_device *vdev)
-- 
2.53.0

