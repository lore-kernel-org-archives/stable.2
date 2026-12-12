Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797041683;
	b=3OuBKTuv+dhCCHl2WfAD62NxAGLLfzkfRfCog182mZjcBVOGurgbJH57AyKYubSiHRfP
	 kQ8QJVpcnb/tD6OeQnOf821dGtg+aaAi5aa7H2Uywz2gSmDn3PUEkytjE113nTDpCeKP2
	 UAuNOwyKpDSbf76npybo+2oK3H1/Fup7vh+d37OdWjq9j+uEmE73ga14wrzzMGVfXYSjC
	 b02UpnCPAN8ydc0EhFOBVw8aD7iXsL5hU3aZ8+fX3A7swz4soKoB1ZbO+HAoH/Ihi4TIV
	 YajghznPeNq449IUPpKcZcJZe4nQIOcGFMatsBQb9pfS49HCrooT7AXPCfgTyaQIhmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797041683;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=knd/5lHEM59KH8z4cu0ZVBtUJreRCnKPUDeGnFXWrdI=;
	b=Hx4YXAPf6kYfdMG+xbm8Gey17lUG+T8wq6SpNAFlTmPYXtyzY/F88RrLGnIHg0RlgLmY
	 KrdIzWkZ4FLAPx5eZ4SZ9qEal3Hb9dOUvZbFPcdO+fFC+LBuegwxzaOoVCZNvNWtHfniW
	 UgveDwPKg0sGr6/gs5++CZXSOetb7mXVeS67Hp2Aij8TY3f9ETIG8NhRMv/sybRDULiRB
	 hyqbSIz+MnYQdkXHyhiTKOrenpf2x1fFgDTRDjpq0S2OWTLgA+WeYnOIDnol72oh3vAPP
	 iCAF3enCgbA0BhsbqfzuogIxw7USgAzShBa0yjhYGjKXycrRkXWoFUA0rdLdMPQ6XZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=VaSDEtab;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6164606A325;
	Sat, 12 Dec 2026 02:14:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6164606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=VaSDEtab
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=kn
	d/5lHEM59KH8z4cu0ZVBtUJreRCnKPUDeGnFXWrdI=; b=VaSDEtabX/UMdSX4VR
	WDQGDxPKxC1RuMDlCU66jKz97VdkOEaNtqKFW/6ju/qai1l2t5Vvxaj/vEdSrcpu
	dS+dcAw93my3xl1oEzUSI9uSZ1hYtp+EWLQLyHwgCdM+PL4MxjbXsHRw0xMvypHg
	wLdTJmd1T8+zjkAg/4sB9Uyr8=
Received: from WIN-TOG0NDEIICD.localdomain (unknown [])
	by gzsmtp3 (Coremail) with SMTP id PigvCgC33z79rRxr6FjULQ--.8048S4;
	Sat, 12 Dec 2026 10:14:24 +0800 (CST)
From: Shirong Zhao <shxzhaosr@163.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Shuah Khan <shuah@kernel.org>,
	Valentina Manea <valentina.manea.m@gmail.com>,
	Hongren Zheng <i@zenithal.me>
Cc: linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 2/2] usbip: vhci: copy unlink request fields before sending
Date: Sat, 12 Dec 2026 10:14:20 +0800
Message-ID: <20261212021421.35-3-shxzhaosr@163.com>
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
X-CM-TRANSID:PigvCgC33z79rRxr6FjULQ--.8048S4
X-Coremail-Antispam: 1Uf129KBjvJXoWxAr4xXr1kKw1xGr1rAF45GFg_yoW5Wry7pF
	W3Ga43Xr4SvrsFgrWUJF4UZa45XF45Xa45Jr9xJw1DKr129w47tFy0vF12vr98JF9xZFyx
	Wr47t398CF48XaUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jmv38UUUUU=
X-CM-SenderInfo: hvk06xhdrv2qqrwthudrp/xtbC7QCNy2scrgCB5AAA3X

dequeue_from_unlink_tx() moves a unlink request to unlink_rx before
the tx thread builds the CMD_UNLINK PDU.  A malicious peer can send
RET_UNLINK for that seqnum at any point, allowing the rx thread to
find and free the vhci_unlink while the tx thread still reads
unlink->seqnum and unlink->unlink_seqnum.

Copy the two fields while holding vdev->priv_lock and stop
dereferencing the unlink request after it has been queued for the
receive path.

Fixes: 04679b3489e0 ("Staging: USB/IP: add client driver")
Cc: stable@vger.kernel.org
Signed-off-by: Shirong Zhao <shxzhaosr@163.com>
---
 drivers/usb/usbip/vhci_tx.c | 20 ++++++++++++--------
 1 file changed, 12 insertions(+), 8 deletions(-)

diff --git a/drivers/usb/usbip/vhci_tx.c b/drivers/usb/usbip/vhci_tx.c
index 26439c6..3136038 100644
--- a/drivers/usb/usbip/vhci_tx.c
+++ b/drivers/usb/usbip/vhci_tx.c
@@ -184,7 +184,9 @@ err_iso_buffer:
 	return err;
 }
 
-static struct vhci_unlink *dequeue_from_unlink_tx(struct vhci_device *vdev)
+static bool dequeue_from_unlink_tx(struct vhci_device *vdev,
+				   unsigned long *seqnum,
+				   unsigned long *unlink_seqnum)
 {
 	struct vhci_unlink *unlink, *tmp;
 	unsigned long flags;
@@ -193,25 +195,27 @@ static struct vhci_unlink *dequeue_from_unlink_tx(struct vhci_device *vdev)
 
 	list_for_each_entry_safe(unlink, tmp, &vdev->unlink_tx, list) {
 		list_move_tail(&unlink->list, &vdev->unlink_rx);
+		*seqnum = unlink->seqnum;
+		*unlink_seqnum = unlink->unlink_seqnum;
 		spin_unlock_irqrestore(&vdev->priv_lock, flags);
-		return unlink;
+		return true;
 	}
 
 	spin_unlock_irqrestore(&vdev->priv_lock, flags);
 
-	return NULL;
+	return false;
 }
 
 static int vhci_send_cmd_unlink(struct vhci_device *vdev)
 {
-	struct vhci_unlink *unlink = NULL;
+	unsigned long seqnum, unlink_seqnum;
 
 	struct msghdr msg;
 	struct kvec iov;
 	size_t txsize;
 	size_t total_size = 0;
 
-	while ((unlink = dequeue_from_unlink_tx(vdev)) != NULL) {
+	while (dequeue_from_unlink_tx(vdev, &seqnum, &unlink_seqnum)) {
 		int ret;
 		struct usbip_header pdu_header;
 
@@ -219,14 +223,14 @@ static int vhci_send_cmd_unlink(struct vhci_device *vdev)
 		memset(&msg, 0, sizeof(msg));
 		memset(&iov, 0, sizeof(iov));
 
-		usbip_dbg_vhci_tx("setup cmd unlink, %lu\n", unlink->seqnum);
+		usbip_dbg_vhci_tx("setup cmd unlink, %lu\n", seqnum);
 
 		/* 1. setup usbip_header */
 		pdu_header.base.command = USBIP_CMD_UNLINK;
-		pdu_header.base.seqnum  = unlink->seqnum;
+		pdu_header.base.seqnum  = seqnum;
 		pdu_header.base.devid	= vdev->devid;
 		pdu_header.base.ep	= 0;
-		pdu_header.u.cmd_unlink.seqnum = unlink->unlink_seqnum;
+		pdu_header.u.cmd_unlink.seqnum = unlink_seqnum;
 
 		usbip_header_correct_endian(&pdu_header, 1);
 
-- 
2.53.0

