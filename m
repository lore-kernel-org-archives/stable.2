Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797057001;
	b=gZvVb7R+cm0HroJqPF2OKkQRf8UfYyaUkx2vVYO0pNhWoik6OfJsL0EWpPR9zmWWEpIZ
	 jC8iGJxtgU8FtbPKOXzgxB1SstqEKBmxskku5M0E+hswv9tuLQUdZd0pP1eOyiW7JqBwf
	 qjB48DXqfaGJX7ZZxtoBV/GKJLP4ZNqxkHQGhtzvfOafeIRchQxHGekvT7k2cUrKuOnrv
	 9wUMS0EBr5Y1YxULTWhPUxqrlew6WiKGpEU4iQGr2kAVKDZ5FX88v6M2JgyrHc5lTJR+c
	 JBm/6mU+Ls/TV9EEQxgihGtTjqpO7wgyfTw7UjtcUpbd3CYskLxb1alkkcZRyByfHrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797057001;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=k77yr046fguHDMRYUWFH7tcksPdJob8Je138PDhWmP8=;
	b=OyGJnbEWMLRl9Cy0J7kZLAnLBX8V07wtAF+mxSXgTGJCHLmv4zPVC24ocpREb8MJdKzU
	 wuT7gQDFiHSCWa19BNEqKIbrjawVca9Du7SwCbxt5CbklIr+w9hzyc5WMavIHe5c3KYny
	 KhviZAkzAolU5bxZSk9/+KysXob+4DVmOCPEUjL/80VqSfxViGJ3WySfATMQEmeqVmfc2
	 WX+2YZpzFMFkgbZHOBUv9hAWYLMtiRTzn80sClBmylDU0kV8ds20eCZKMz8fvq2myuOTB
	 DDIvZMvunqDW6fqm7/qswL7q6Af+XBG+ya3WBlw6uCJHZ/6SHpfqs8y8t3nyYwz5IPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=B68mxHWP;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7428F606A325;
	Sat, 12 Dec 2026 06:29:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7428F606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=B68mxHWP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=k7
	7yr046fguHDMRYUWFH7tcksPdJob8Je138PDhWmP8=; b=B68mxHWP2l679e/zw8
	5Jp78RCpepPcSK55Fk+R+ef4uc3xSfcb39RDwweMI3i/bRgmkV+HiHzrvNW9MEYI
	FQNgfLWwivJTKAEKrfGkKStUOxgB+CUAd0OA3m+GNfa8pe77iwy7LOJUQ4H+NJgw
	aZHcoCpEl+Nn/I8g91bwqkn4Q=
Received: from WIN-TOG0NDEIICD.localdomain (unknown [])
	by gzga-smtp-mtada-g1-1 (Coremail) with SMTP id _____wDHr7_K6Rxr4X+YNg--.9968S3;
	Sat, 12 Dec 2026 14:29:35 +0800 (CST)
From: Shirong Zhao <shxzhaosr@163.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Shuah Khan <shuah@kernel.org>,
	Valentina Manea <valentina.manea.m@gmail.com>,
	Hongren Zheng <i@zenithal.me>
Cc: linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 1/3] usbip: vhci: copy unlink request fields before sending
Date: Sat, 12 Dec 2026 14:29:28 +0800
Message-ID: <20261212062930.36-2-shxzhaosr@163.com>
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
X-CM-TRANSID:_____wDHr7_K6Rxr4X+YNg--.9968S3
X-Coremail-Antispam: 1Uf129KBjvJXoWxAr4xXr1kKw1xGr1rAF45GFg_yoW5Ar13pF
	W5JFy3Xr4SvrnFgr4UJa1UZ3W5JF45Xa45Jr9xJw1kKr129w47tFy0vFyjvr98Jr9xZFyx
	Wr47t398CF48JaUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jTE_NUUUUU=
X-CM-SenderInfo: hvk06xhdrv2qqrwthudrp/xtbC7g+PzWsc6c-IGgAA3g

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
v2:
 - Moved to the front of the series; it does not depend on the other
   patches.  No code changes.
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

