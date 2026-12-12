Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797064281;
	b=gcvu5WY5PjlLq50Nd5fjY4eCl9VGXGiivHXDmVEDr4flfmMl4DZouvnP+2zr5rgK/y2e
	 e3H6K/R/5+s2yzfk3GUvYva6gtzmgSf2cJ4pggG9tal7hlys481PMrm5834G7KVuYIS00
	 NOolLOFT0Y597CMN4L74mLE98Z6oyqOrbc5xCN8xwFMpfvs/8TyV6z4102xTV/EGu1T4I
	 loAjO+68n0VGJCx8Ris9es3BB13nhVwCjI+IkiCznWpuVpegPYumzePVfA/HmzGJt6g3x
	 USApxG5uNueyZ+ExtrUNWElT9mGLYmXhioa08sAelFJLxkbOcN92sR/cWs/ejOl1tvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797064281;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=nK/XrLguE4t3j1z0Y+4fmMdSEfwDl2kohxYiU7A79C8=;
	b=JF5YZsPvjjYogfM+tOAO/84peRvWs+h8jK+RdKQ0DB9KJfQj9/7TBXa/L475vmLpD8kA
	 VFGzLs5ENOWT9U7AP0qI2p5Uwe4a3TG62NsS7x67J9OW90PEOq3OrFjtb9qz32s1rwaop
	 fuky0Nd4hTETbCaiPMxcLhrK9hHio9kX7iXeXjvnp78M5+R5iLyfK8v0Yr+I7LlZOYcZ7
	 VuRu8ChZgt+d4FF97uyGmIOMxYAlyXfC9YBzhCtj20rmKiDejpctr4fqMIFFPxTmsqAzN
	 HiilIJY0MM+9bm23Fq/ax0JaHGSLvwMgM/NFj2vrZVlwZU+g1E5ruf6e5WZIh5oil9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=BZrzFJik;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52559606A325;
	Sat, 12 Dec 2026 08:31:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52559606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=BZrzFJik
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=nK
	/XrLguE4t3j1z0Y+4fmMdSEfwDl2kohxYiU7A79C8=; b=BZrzFJikpVZjT+atqE
	daoyYQvn+SzqIbOhQeTBXf6k200qiQkBR4aW4jwD0cA+Ru+0e/xDRMReTwp2APpC
	iAuENvC4tpUsl6tseYxxm4852s05fPrmbDPqvZbUmkj4BScn06Wcun51tGXb7fh9
	oMgh0i8tOuQbyRuDAcwaOuY7s=
Received: from WIN-TOG0NDEIICD.localdomain (unknown [])
	by gzga-smtp-mtada-g0-0 (Coremail) with SMTP id _____wD3H1hBBh1rxyhvPA--.41742S3;
	Sat, 12 Dec 2026 16:31:00 +0800 (CST)
From: Shirong Zhao <shxzhaosr@163.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Shuah Khan <shuah@kernel.org>,
	Valentina Manea <valentina.manea.m@gmail.com>,
	Hongren Zheng <i@zenithal.me>
Cc: linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3 1/3] usbip: vhci: copy unlink request fields before sending
Date: Sat, 12 Dec 2026 16:30:54 +0800
Message-ID: <20261212083057.24-2-shxzhaosr@163.com>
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
X-CM-TRANSID:_____wD3H1hBBh1rxyhvPA--.41742S3
X-Coremail-Antispam: 1Uf129KBjvJXoWxAr4xXr1kKw1xGr1rAF45GFg_yoW5Ar1DpF
	W5GFy3Jr4SvrnFgr4UJF4UZa4YqF45Xa45Jr9xJw1DKr129w47JFy0vF1jvr95Jr98ZFyI
	gr47t398CF4kXaUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jfkucUUUUU=
X-CM-SenderInfo: hvk06xhdrv2qqrwthudrp/xtbC7QS08msdBkTVfgAA3w

dequeue_from_unlink_tx() moves an unlink request to unlink_rx before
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
v3:
 - No code changes; reordered the series to keep the request-state
   transition bisect-safe.
---
 drivers/usb/usbip/vhci_tx.c | 20 ++++++++++++--------
 1 file changed, 12 insertions(+), 8 deletions(-)

diff --git a/drivers/usb/usbip/vhci_tx.c b/drivers/usb/usbip/vhci_tx.c
index 32e6fab..c4a9418 100644
--- a/drivers/usb/usbip/vhci_tx.c
+++ b/drivers/usb/usbip/vhci_tx.c
@@ -166,7 +166,9 @@ err_iso_buffer:
 	return err;
 }
 
-static struct vhci_unlink *dequeue_from_unlink_tx(struct vhci_device *vdev)
+static bool dequeue_from_unlink_tx(struct vhci_device *vdev,
+				   unsigned long *seqnum,
+				   unsigned long *unlink_seqnum)
 {
 	struct vhci_unlink *unlink, *tmp;
 	unsigned long flags;
@@ -175,25 +177,27 @@ static struct vhci_unlink *dequeue_from_unlink_tx(struct vhci_device *vdev)
 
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
 
@@ -201,14 +205,14 @@ static int vhci_send_cmd_unlink(struct vhci_device *vdev)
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

