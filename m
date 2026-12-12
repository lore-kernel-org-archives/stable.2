Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797064302;
	b=1kwKQBHgEsVoM8lqxx0qNlzmvBWvwWPOmlvj535nOGq5A7JL6hBJZwArmZkk6wDp5H9A
	 iu33yVXvR2FABbXe/65W04Salf8yz1Nssn3g7hgx8r1iYVe9Um8dmYlmQmRi9iS140rM7
	 9bEgAtrF3nhmvRzrfDuOnOedrvPDq/3gcaCtonMPGbgBcVH/gHr1t8k937i81kte5A79r
	 wt9vnAuRi2dxBvq94sFnsWQtSmFqnwRYjk6u/RACBVPV3yf2cCGTWqwt7uOFAU5zl3ind
	 NsS9twPOdrV3ch78O+20I/D138JtTlJoFr2o+JlVozNeb+m7NNsKDc7qvIeBcqVWnIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797064302;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=XbdLTPTYSVfmh5NB4BT+utBmmlOFLnRGjQHkJXjAbzE=;
	b=Lq0asLB+QhFz/Hw2TgGtQQPc0vgvxDaT3Q1XiJqc+fVqqe8PCd76/HpDAdmPzcyUtC2D
	 e2iBsjH+qvOXmE02iSrwHXyEsPAOgvdxBl3ZMVU9ByMNsi9IqvJTLWoxkcESu1HqBv20S
	 COt8vuGxCEger8IrcszQkuA2+HBtGpQtTk54Iz/c/XcW4zpdV9QwdwHFB5tAY1oFlH5Wm
	 oK+ryctWEUnGnnqlhtq/VYsYdW6ORpeduD1aqev7JJy/vYjj/wtcrK18YrZb0NZjguHwI
	 i0X0I4x69qrQWVIH6txyq1pw0JPq3aAHgmXGvi5MPq/lfA1UnkL6WxbMWaSVISyt4iQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=eeoClog4;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85964606A31A;
	Sat, 12 Dec 2026 08:31:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85964606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=eeoClog4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=Xb
	dLTPTYSVfmh5NB4BT+utBmmlOFLnRGjQHkJXjAbzE=; b=eeoClog4TnOAwtwA+G
	pFKygIsO/5a1KFr3fml3UDGCy+Pq587Rv8Lph51HukoCxTdXhu6RL/Riu9nvT/ag
	i41xszQ10Y9w1eapz28IMaA8EDdFQfkcbR1xaIcQrvMojz5eprU46mJveBxbn4Qy
	J0aaG1ga8+H7CoHOPXD0x6IAY=
Received: from WIN-TOG0NDEIICD.localdomain (unknown [])
	by gzga-smtp-mtada-g0-0 (Coremail) with SMTP id _____wD3H1hBBh1rxyhvPA--.41742S5;
	Sat, 12 Dec 2026 16:31:02 +0800 (CST)
From: Shirong Zhao <shxzhaosr@163.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Shuah Khan <shuah@kernel.org>,
	Valentina Manea <valentina.manea.m@gmail.com>,
	Hongren Zheng <i@zenithal.me>
Cc: linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3 3/3] usbip: vhci: give back unsent URBs locally on unlink
Date: Sat, 12 Dec 2026 16:30:56 +0800
Message-ID: <20261212083057.24-4-shxzhaosr@163.com>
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
X-CM-TRANSID:_____wD3H1hBBh1rxyhvPA--.41742S5
X-Coremail-Antispam: 1Uf129KBjvJXoW3JF4UGF48tr1DZr45Gry7GFg_yoWxGryDpF
	WrJFWayFWFyrZaqr4UKF4vywnYvw1jg3s8Jr97Ja47Xw42934agF1SkrWjvFs5Jr1DCrZ5
	trWDX39xCF4UZ3JanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jKT5LUUUUU=
X-CM-SenderInfo: hvk06xhdrv2qqrwthudrp/xtbC7ga08msdBkbU9gAA36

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

Use the request state added by the previous patch.  If the target of
an unlink has not been sent and never will be, give the URB back in
vhci_urb_dequeue(), as is already done once the connection is down,
instead of queueing a CMD_UNLINK.  vhci_tx finishes the CMD_SUBMIT in
progress before it sends any CMD_UNLINK, so the peer now always sees a
CMD_UNLINK after the CMD_SUBMIT it refers to.

While at it, read urb->hcpriv under vdev->priv_lock.  vhci_rx frees the
vhci_priv and clears urb->hcpriv holding only priv_lock, so
vhci_urb_dequeue() could dereference a vhci_priv that has just been
freed.  Look vdev up by port number, as vhci_urb_enqueue() does.

Fixes: 04679b3489e0 ("Staging: USB/IP: add client driver")
Cc: stable@vger.kernel.org
Signed-off-by: Shirong Zhao <shxzhaosr@163.com>
---
v3:
 - Moved after the early-completion fix; local give-back logic is
   unchanged.  This avoids the intermediate UAF reported by Sashiko.
---
 drivers/usb/usbip/vhci_hcd.c | 107 ++++++++++++++++++-----------------
 1 file changed, 55 insertions(+), 52 deletions(-)

diff --git a/drivers/usb/usbip/vhci_hcd.c b/drivers/usb/usbip/vhci_hcd.c
index b792be2..b4f2b16 100644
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
-- 
2.53.0

