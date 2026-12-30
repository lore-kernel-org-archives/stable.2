Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798614390;
	b=e9as7krVFy6CUZeMbLyPmy+U8TZFQbYHOG0/D3H168O7cn14QUwHAtCRcsz46UpQdIw8
	 uAsJL2r//dZVczOCNR/Locj22ziXEoqDORYD4HG9wrtTzonjCu82FN1QySoMmZFHumGo7
	 V6Ca521RkUnytv4iFNko4V6tbsqH6YsFJL7Ojcis5e3lPB4QmZ2gLlB0YSkCHrKjdOooc
	 YkXloKwCpc1pfcXow8uk3wAvJxV7sWhKDFTqh/7MjAPW7wIDSByHYibWB+Qg1ZnggGt3t
	 my/KQ/ExniP06RsGA4MfoMNNCwIn7YDPXvQpFkSYUCDdB57e98NfJQnoJFZA5+8pWhQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798614390;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=I7lwoM0pPDetCNKLQxqeHbOoaiQCz3Jj5JrJM/ixpFg=;
	b=1QFHQtmdTQFDeK5f+WMVQog+p4honEVWRLlnI/h1Hkha04ee/o/G4dXkCMnQ/Gr5hBsO
	 Dj/FHwvCMwLhkais8LybFtgvWF95SrNzTqYDkFsogfQiavdpxDHmXA4tDrm5be9DLuhun
	 i+JDe6WzMvuF/rI/LrUnWK80dSv61lUkS9kMUIW5LIabeeKSGzNIrRdW1zAN6L5P4Zocs
	 deHn118p1FETTx7IoAz2U3R/9IdCEyUEufZJgmoe/6aPVVBYfHX6KijSyskQ7wQ4xjtcd
	 60u87Vv68Z2vd/pm9r1155ZeqMNm7AXdtL5SvBJIPOXs1bKZkHGtk6ooqIwz0wqVeKw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eqwY8Ocq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2A1A606A31F;
	Wed, 30 Dec 2026 07:06:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eqwY8Ocq
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798614390;
	b=CIbgUYfa0QpJLOgxJihidxhKVaG8gzrNTUzbqhF06EAhTrqSDGeIZ3h2B0SR6m1Oqtbr
	 8YeCvi+7mUOzL+p+2cmaEjA1QTseNS5xxPter+G0JD3eucxGMb2Y0TJJ9ak6yKI06dffh
	 rTgEFGtyHcuAqR6TeoVk68PeQrXLC32NPAqaqaveieAVy5l+A8rdwUNYJ+IrQVEkzbl2q
	 4Hf1TePfNGm16ClVo56BqtDX4wkyWz7jZbE87kx0khyCTvIagQhnGhTjhhf/8QDasGlw8
	 XHulf0L+PJnv5m7jQOLXZPg1JbDHDtU2GDRweq2K0Gm2D0CMNJ/SvSRzahlwFUa2zXA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798614390;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=I7lwoM0pPDetCNKLQxqeHbOoaiQCz3Jj5JrJM/ixpFg=;
	b=n/fZ9meEeUHrg6XC9IEVNYlRCAspLxXYvN4755uICcqOxzuyaHTnNrVsoYlM7h57Nt8G
	 y7u4ftTxmEFF/LCRw3iSwAKEaZ8td7v2eU5VHqBE4WvjBnJrHAyc60p1MQTm+irdGFSdg
	 N3xqkecBixGr1L7AIBWKquEks5G84ELMhVsdY6kGArKa3znSL6IfvMyGUYnLDp46fXQ6l
	 lPmo690Y2vEN9+tXqOditF8Ui1tx9aEjzUHLtEmbxyvqjAi/L6Y0nuA/bcvXXAs0krOBA
	 CzlnrcJBYgzL3Ior5YOqgIA7U8oE6ZE921M2yWWWJTVCd70vJ1bqB75v238aODothwg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D73A91F000D9;
	Wed, 30 Dec 2026 07:06:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798614390;
	bh=I7lwoM0pPDetCNKLQxqeHbOoaiQCz3Jj5JrJM/ixpFg=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=eqwY8OcqODQ+pCED/9XwerKi8Y2IUFgwE5WOwu0YV7YNc79JzSYiQb4b0fl+XYw81
	 Fpu1DVuLkGGQHYmgFl4/pDgyzR11R+0YwBeuoA94hAXwZq3o1OnzSCK1W7K7lYJSun
	 whJwB92G+w0KixqkKWwv8NPDkmI2usGuqrEsdhhZfAprxzVTRp8J1Vgac0Kc2xO18M
	 7PlFvxC0EkeoJP6FAPNCH7JiKMAb3k4KL6RdAWzleZEIMYY1zbkHTYgI+OeRPFNAfC
	 daanICpeRpUB6krr0eeyOyRpJ6Q7qV+qZxihQJnzaGvyD9i0IDb2UXShJEtLB+YtzA
	 vRMELU2Y6ZC/A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3E2AF58A1D;
	Wed, 30 Dec 2026 07:06:29 +0000 (UTC)
From: Anh Nguyen Hoang via B4 Relay <devnull+anhnh.4work.gmail.com@kernel.org>
Date: Wed, 30 Dec 2026 14:06:29 +0700
Subject: [PATCH] usb: cdnsp: Fix mixed up num_sgs and num_mapped_sgs
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261230-kbug-l1231-v1-1-ae19bb1be64b@gmail.com>
X-B4-Tracking: v=1; b=H4sIAHStNGsC/yXMQQ5AMBCF4avIrDVpS2hcRSyKKYOUtCoScXfF7
 n2L91/g0RF6qJILHB7kabURIk2gG7UdkFEfDZLLQsiMs7kNA1viFCxXmpteS1WUCPGwOTR0frG
 6+e1DO2G3vwW47wc1M79hbgAAAA==
X-Change-ID: 20261230-kbug-l1231-48a0fda2867e
To: Pawel Laszczak <pawell@cadence.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Peter Chen <peter.chen@kernel.org>, Roger Quadros <rogerq@kernel.org>, 
 linux-usb@vger.kernel.org, stable@vger.kernel.org, 
 Anh Nguyen Hoang <anhnh.4work@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798614388; l=3306;
 i=anhnh.4work@gmail.com; s=20261210; h=from:subject:message-id;
 bh=P+m3JOnYzN91Rd80cFUDfxpFGeHQMfwoj6NBhLE7Hto=;
 b=+He/pKwOamr88uwYlwS5j0fOJVVaLZDzSaqxpPzN/DErdJG7PuiVv81+PuPfdQPqbmlnl/YeH
 VQ00163ykIBB2agSlqNStjFhbSmOH/C0sqFTX9LHz0qRR99D316l4G/
X-Developer-Key: i=anhnh.4work@gmail.com; a=ed25519;
 pk=qep3A1lIz9kbrRbJzMKJBUqwrN9O7QoQUSno6aVko3g=
X-Endpoint-Received: by B4 Relay for anhnh.4work@gmail.com/20261210 with
 auth_id=1820
X-Original-From: Anh Nguyen Hoang <anhnh.4work@gmail.com>
Reply-To: anhnh.4work@gmail.com
Content-Transfer-Encoding: 7bit

From: Anh Nguyen Hoang <anhnh.4work@gmail.com>

The queue functions walk the DMA addresses of an sg request for num_sgs
entries. When the IOMMU merges entries, they step past the last mapped
one, run off the end of the list and dereference a NULL pointer.
cdnsp_align_td() has the opposite problem: it copies from the CPU side
of the list with num_mapped_sgs, stops early and sends stale bounce
buffer data to the host.

Use num_mapped_sgs for the DMA side and num_sgs for the copy.

Found by a static analysis tool.

Fixes: 3d82904559f4 ("usb: cdnsp: cdns3 Add main part of Cadence USBSSP DRD Driver")
Fixes: 82b0417e4bfc ("usb: cdnsp: : add scatter gather support for ISOC endpoint")
Cc: stable@vger.kernel.org
Signed-off-by: Anh Nguyen Hoang <anhnh.4work@gmail.com>
---
Reproduced in an x86_64 QEMU VM with KASAN behind the emulated Intel
IOMMU, using test code as the controller and no Cadence hardware. Merged
lists gave stale bounce data on an IN request and a null-ptr-deref in
cdnsp_queue_bulk_tx() and cdnsp_queue_isoc_tx(). All three pass now.

This patch was drafted with AI assistance (Claude, claude-opus-5-6).

Testing:
- Compile-tested on x86_64 (allmodconfig, W=1):
  drivers/usb/cdns3/cdnsp-ring.o; no new warnings.
- checkpatch.pl --strict: no errors or warnings.
---
 drivers/usb/cdns3/cdnsp-ring.c | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/drivers/usb/cdns3/cdnsp-ring.c b/drivers/usb/cdns3/cdnsp-ring.c
index 715658c981ff..f6fac5aee8fd 100644
--- a/drivers/usb/cdns3/cdnsp-ring.c
+++ b/drivers/usb/cdns3/cdnsp-ring.c
@@ -1732,7 +1732,7 @@ static unsigned int count_sg_trbs_needed(struct cdnsp_request *preq)
 
 	full_len = preq->request.length;
 
-	for_each_sg(preq->request.sg, sg, preq->request.num_sgs, i) {
+	for_each_sg(preq->request.sg, sg, preq->request.num_mapped_sgs, i) {
 		len = sg_dma_len(sg);
 		num_trbs += cdnsp_count_trbs(sg_dma_address(sg), len);
 		len = min(len, full_len);
@@ -1834,7 +1834,7 @@ static int cdnsp_align_td(struct cdnsp_device *pdev,
 	/* Create a max max_pkt sized bounce buffer pointed to by last trb. */
 	if (preq->direction) {
 		sg_pcopy_to_buffer(preq->request.sg,
-				   preq->request.num_mapped_sgs,
+				   preq->request.num_sgs,
 				   seg->bounce_buf, new_buff_len, enqd_len);
 		seg->bounce_dma = dma_map_single(dev, seg->bounce_buf,
 						 max_pkt, DMA_TO_DEVICE);
@@ -1887,8 +1887,8 @@ int cdnsp_queue_bulk_tx(struct cdnsp_device *pdev, struct cdnsp_request *preq)
 
 	full_len = preq->request.length;
 
-	if (preq->request.num_sgs) {
-		num_sgs = preq->request.num_sgs;
+	if (preq->request.num_mapped_sgs) {
+		num_sgs = preq->request.num_mapped_sgs;
 		sg = preq->request.sg;
 		addr = (u64)sg_dma_address(sg);
 		block_len = sg_dma_len(sg);
@@ -2242,8 +2242,8 @@ int cdnsp_queue_isoc_tx(struct cdnsp_device *pdev,
 
 	td_len = preq->request.length;
 
-	if (preq->request.num_sgs) {
-		num_sgs = preq->request.num_sgs;
+	if (preq->request.num_mapped_sgs) {
+		num_sgs = preq->request.num_mapped_sgs;
 		sg = preq->request.sg;
 		addr = (u64)sg_dma_address(sg);
 		block_len = sg_dma_len(sg);

---
base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
change-id: 20261230-kbug-l1231-48a0fda2867e

Best regards,
--  
Anh Nguyen Hoang <anhnh.4work@gmail.com>


