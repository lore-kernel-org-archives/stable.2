Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.22.67.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796261093;
	b=F+RQSFyiPTHZOVSuLdnk2UD+rwwQFq8RFjF2An6M2AtjLspaZTIY2sBEKCnthsnn+MnW
	 Bn/W4TeSV2m+PyL3Um9c3s0+nYzmGo5QipWqTipV12jBsP33w7Xhtr0eNMM0xMvQ72Hm/
	 zTzna3DHr0RxoFTd54wFlT50nucbmtDKXmL9S9wJB3ikUwcXT+bUNore7InA1GfrYrWaN
	 W5jhH1Jqa1hICYceRZuM+9u385/tnRBX2kCPvcr1fbLry1xJh6L4ZIpPJ3W++5WGO9c/M
	 ArzGS4doCgDasBm3T6iTVgC4TyO/8CAIcYQ6T9DGqNOVqoPS7uFu2JDdEztE5iu23kQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796261093;
	h=DMARC-Filter:DKIM-Signature:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:
	 X-RM-TRANSID:X-RM-TagInfo:X-RM-SPAM-FLAG:Received:X-RM-TRANSID:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/DQGDNlp+EhW4A/TA+F5/lR0e4sktyl+f8yN0wksleg=;
	b=O9gjpasx88w3WrWz4iS/Hhp4EOb8Pa8b5QLhlSjebeaTBZBEJKY6/dZAHQy9D+nDWvoR
	 zYItgKSzEfSJqDdl3mxRCHoT93i/uO4voq+Ff7Qk3XDpn/vuKGDyKz3Op0XeBYLfdthmr
	 ns3WIMhX2yj0DJ5iv3Agkm3Tyl697FAfH9CDwy7Rj78LDN9bwLaOXmGEZffTAcS9MofT7
	 x7Gvs2YKpL5dnrQMbr1rj+RVBJB1EXCehgECRXNO6nkBvWAX/2os5re0P4paE2IWDR5jb
	 HbsPL9xioqNrPjdvPhFnqsnsz9r6Q8uY3zuYKCqE2+0MnvVaH2jtSZIVHqq7ZlJ5UPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cmss.chinamobile.com;
	spf=pass smtp.mailfrom=cmss.chinamobile.com;
	dkim=pass header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=nmkjxEbp;
	arc=none smtp.remote-ip=111.22.67.139
Received: from cmccmta6.chinamobile.com (cmccmta6.chinamobile.com [111.22.67.139])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AE193606A32D;
	Thu,  3 Dec 2026 01:24:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE193606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cmss.chinamobile.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=nmkjxEbp
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=nmkjxEbpyBaLRyK1b2Il9p34st6jVABE3/AfqAjvEyJl01iqmqJx3+aNCAJHmCEtFbNVfjMgWi61a
	 EiKtKONtzbljX+YYRu+v3T1fa7sFNO3WUPXe4/7D8l8vCMm+yN/aiu7JxGJAsKp9p8sNmf+ykeNd15
	 4U+zmSdlHDZ1RI2s=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app05-12005 (RichMail) with SMTP id 2ee56b10c4e0d39-90fef;
	Thu, 03 Dec 2026 09:24:48 +0800 (CST)
X-RM-TRANSID:2ee56b10c4e0d39-90fef
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG:00000000
Received:from desktop-c950f82eaac8410e-20260515094303939 (unknown[10.55.1.71])
	by rmsmtp-syy-appsvr05-12005 (RichMail) with SMTP id 2ee56b10c4dd88d-5780c;
	Thu, 03 Dec 2026 09:24:48 +0800 (CST)
X-RM-TRANSID:2ee56b10c4dd88d-5780c
From: Mingbing Zhai <zhaimingbing@cmss.chinamobile.com>
To: kraxel@redhat.com
Cc: mst@redhat.com,
	jasowangio@gmail.com,
	eperezma@redhat.com,
	xuanzhuo@linux.alibaba.com,
	virtualization@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Mingbing Zhai <zhaimingbing@cmss.chinamobile.com>
Subject: [PATCH] virtio_input: clear the virtqueue pointers on freeze
Date: Thu,  3 Dec 2026 09:24:45 +0800
Message-ID: <20261203012445.1202-1-zhaimingbing@cmss.chinamobile.com>
X-Mailer: git-send-email 2.53.0.windows.1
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

virtinput_freeze() tears down the virtqueues with del_vqs() but
leaves vi->evt and vi->sts pointing at the freed memory.  If the
resume then fails (virtio_find_vqs() in virtinput_restore() fails),
the driver stays bound and the next freeze or remove uses the freed
queues in virtqueue_detach_unused_buf() and calls del_vqs() a second
time -- on virtio-mmio that also frees the same IRQs again.

Factor the detach and del_vqs() into virtinput_del_vqs(), clear the
pointers after the queues are gone, and make it a no-op once they
are.  This mirrors the hwrng (0f7bf47f5a0c) and vsock (2a24ba1694f1)
fixes for a failed restore.

Fixes: 271c865161c5 ("Add virtio-input driver.")
Fixes: 528d92bfc093 ("virtio_input: Improve freeze handling")
Cc: stable@vger.kernel.org
Signed-off-by: Mingbing Zhai <zhaimingbing@cmss.chinamobile.com>
---
 drivers/virtio/virtio_input.c | 29 +++++++++++++++++++++--------
 1 file changed, 21 insertions(+), 8 deletions(-)

diff --git a/drivers/virtio/virtio_input.c b/drivers/virtio/virtio_input.c
index e3bd0b9616f94..9cb1cd51f77bb 100644
--- a/drivers/virtio/virtio_input.c
+++ b/drivers/virtio/virtio_input.c
@@ -344,10 +344,27 @@ static int virtinput_probe(struct virtio_device *vdev)
 	return err;
 }
 
-static void virtinput_remove(struct virtio_device *vdev)
+static void virtinput_del_vqs(struct virtio_device *vdev)
 {
 	struct virtio_input *vi = vdev->priv;
 	void *buf;
+
+	/*
+	 * After a failed restore the virtqueues are gone while the driver
+	 * stays bound, so a later freeze or remove must not touch them.
+	 */
+	if (!vi->sts)
+		return;
+
+	while ((buf = virtqueue_detach_unused_buf(vi->sts)) != NULL)
+		kfree(buf);
+	vdev->config->del_vqs(vdev);
+	vi->evt = vi->sts = NULL;
+}
+
+static void virtinput_remove(struct virtio_device *vdev)
+{
+	struct virtio_input *vi = vdev->priv;
 	unsigned long flags;
 
 	spin_lock_irqsave(&vi->lock, flags);
@@ -357,9 +374,8 @@ static void virtinput_remove(struct virtio_device *vdev)
 	/* Callbacks use vi->idev. */
 	virtio_reset_device(vdev);
 	input_unregister_device(vi->idev);
-	while ((buf = virtqueue_detach_unused_buf(vi->sts)) != NULL)
-		kfree(buf);
-	vdev->config->del_vqs(vdev);
+
+	virtinput_del_vqs(vdev);
 	kfree(vi);
 }
 
@@ -368,16 +384,13 @@ static int virtinput_freeze(struct virtio_device *vdev)
 {
 	struct virtio_input *vi = vdev->priv;
 	unsigned long flags;
-	void *buf;
 
 	spin_lock_irqsave(&vi->lock, flags);
 	vi->ready = false;
 	spin_unlock_irqrestore(&vi->lock, flags);
 
 	virtio_reset_device(vdev);
-	while ((buf = virtqueue_detach_unused_buf(vi->sts)) != NULL)
-		kfree(buf);
-	vdev->config->del_vqs(vdev);
+	virtinput_del_vqs(vdev);
 	return 0;
 }
 
-- 
2.43.0



