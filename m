Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796746657;
	b=vM8CgeFuth8mVWTCBjOyHs/N/qClD1s123wpdmLQSMFM5JBdW+2JXQUoijoB/+7SxojD
	 8wQlgTZ69qkcKZ/nXQNiBYpSOGH6WbNmvT5FeVJ60f+drAZ0SGwWnEvodxnjxR0NRoyb2
	 TVlmF526i2ggmA4+rFi5YIu+K1J3fyJoD0Vd+BuKffxjwU+O32zPgwUWVWNlGA1V60aOE
	 zZl0gUpKs6dq+xIa/grXCQOy4wZYuE8+2weJaZxxcVKBPDs0g6wdzbTs9+9EqhBmUbN3V
	 Tn9HoUtB9rovElt82wUv6hOobVNij4JLIFN3Eoj2SKTUQabcirNl0M3/QDTgPaJ71Cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796746657;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=dneG0z1KyL7a7XtHpg9z4DUy8B3+tUHKT9B7UXGcHZo=;
	b=uB1mah8T0hDmc4uW76rsRbGiPLQlJmp4IRlszJEsbS4AKguUGLzY4bHNPmkkk+hkaoMS
	 FCYlftFrSRl1deHKJVXTF/RvF8KG8QFPUhl6WjsGhTQm0+1qS5NmFp/cf8bZtfKaw/Q26
	 Lpv42FoNA5Rfc/krCwbozB9Nl4dPMGIN+jG/XTvfSxjI32n7XysHF6779lSmtLtRVfRcB
	 wWrTxvNBlV6tma5dgC2WlhOuPo5T4yu3edoH9tfXECxKfyqLabsT8Sw8EqfnRQ34xFWVU
	 lfpxCsGg6wqnsfsriSRX199kf/ND9ctUFl4KKtIqc7Uq46r/IRDq2xCPPVh3+YGLvMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l+UlpqVB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9455606A330
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 16:17:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l+UlpqVB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B0D6C1F0092B;
	Tue,  8 Dec 2026 16:17:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796746657;
	bh=dneG0z1KyL7a7XtHpg9z4DUy8B3+tUHKT9B7UXGcHZo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=l+UlpqVBWVyPHRyQ73WNZU5kvxtev+/1Cdlo24QRTxCuufWhEECAP7hOIJ4gRnh7T
	 2H3hLlv+wEPwRSH+tAmnSnjH+m2iay0Vj2+cYBNgiPoFGcjCu/67mVSrQvASsvjAfM
	 QIDrjj4Uw/L+lVvO26pqXnSmfl1wHQzu5Dp2xO2iajVc3oSEYwu+5Fs/f0S6Z9QdjW
	 79JSRK3ZLjBwvMNOq4UggpYPlyaUqGPcskIzLsRIC+tTaBz/QNWe7lUxdPwBbwVvtg
	 GjA3xoatDxeWNWhhHzZkTb1fgRIJ4/Fft1sBpNBoUp5sDZ8203ko6nYqKrRfsy5Vb7
	 MScIA3PMDJo5A==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Guixin Liu <kanie@linux.alibaba.com>,
	Christoph Hellwig <hch@lst.de>,
	Nilay Shroff <nilay@linux.ibm.com>,
	Keith Busch <kbusch@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y 2/2] nvmet: bound zone append to BIO_MAX_VECS segments
Date: Tue,  8 Dec 2026 11:17:34 -0500
Message-ID: <20261208161659.2782908-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208161659.2782908-1-sashal@kernel.org>
References: <2026120754-deviator-growing-f23f@gregkh>
 <20261208161659.2782908-1-sashal@kernel.org>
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

From: Guixin Liu <kanie@linux.alibaba.com>

[ Upstream commit 7c1b4ba4988fb8c2f28a8d3ddc92686f25c24225 ]

nvmet_bdev_execute_zone_append() builds a single bio with req->sg_cnt
entries. A fabric host can submit a zone append whose data length
exceeds BIO_MAX_VECS pages, and bio_alloc() then hits the BUG() in
biovec_slab(), killing the target. Unlike the read/write path, zone
append cannot be split into multiple bios.

The ZASL advertised to the host is derived from the backend device
limit without accounting for this, so even a host that respects the
advertised limit can trigger the BUG.

Cap the advertised ZASL at BIO_MAX_VECS pages, mirroring the passthru
mdts cap, and reject commands with more segments than a single bio
can hold with Invalid Field.

Fixes: aaf2e048af27 ("nvmet: add ZBD over ZNS backend support")
Cc: stable@vger.kernel.org
Signed-off-by: Guixin Liu <kanie@linux.alibaba.com>
Reviewed-by: Christoph Hellwig <hch@lst.de>
Reviewed-by: Nilay Shroff <nilay@linux.ibm.com>
Signed-off-by: Keith Busch <kbusch@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/nvme/target/zns.c | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/drivers/nvme/target/zns.c b/drivers/nvme/target/zns.c
index f25f53c5e6de9..3fe475b5e8f76 100644
--- a/drivers/nvme/target/zns.c
+++ b/drivers/nvme/target/zns.c
@@ -34,7 +34,12 @@ static int validate_conv_zones_cb(struct blk_zone *z,
 
 bool nvmet_bdev_zns_enable(struct nvmet_ns *ns)
 {
-	u8 zasl = nvmet_zasl(bdev_max_zone_append_sectors(ns->bdev));
+	/*
+	 * Zone append is submitted as a single bio, so limit the ZASL
+	 * based on BIO_MAX_VECS as well.
+	 */
+	u8 zasl = nvmet_zasl(min_t(u32, bdev_max_zone_append_sectors(ns->bdev),
+				   BIO_MAX_VECS << PAGE_SECTORS_SHIFT));
 	struct gendisk *bd_disk = ns->bdev->bd_disk;
 	int ret;
 
@@ -567,6 +572,12 @@ void nvmet_bdev_execute_zone_append(struct nvmet_req *req)
 	if (!nvmet_check_transfer_len(req, nvmet_rw_data_len(req)))
 		return;
 
+	if (req->sg_cnt > BIO_MAX_VECS) {
+		req->error_loc = offsetof(struct nvme_rw_command, length);
+		status = NVME_SC_INVALID_FIELD | NVME_STATUS_DNR;
+		goto out;
+	}
+
 	if (data_len >
 	    bdev_max_zone_append_sectors(req->ns->bdev) << SECTOR_SHIFT) {
 		req->error_loc = offsetof(struct nvme_rw_command, length);
-- 
2.53.0

