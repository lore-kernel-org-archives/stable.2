Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796747347;
	b=1qaFfPJaNYYtsBIwu+ItaMEktVH1Vpq3gAG2/n5E1KDloB8V3kSNWPrQ/HP1WN0OjeTO
	 Q9e4yfFsmKQIk3NnBCuj1JkJBri/haof2P1HbUynRxLUh7I0WA9UKQo3mkaLQKVm/GjmF
	 Bx12jygOr82wOH+lDWFbAqhZVsD6rYZTZnm4GOsJF3jsrL6gkhVKLX1kWdONKfiwNx64f
	 z4mNvxIejb8422M3xEEFzQyX3gdQS1AFFRVTiXMY59m1RKXF1Lg+YdmCcH/1mLqLt7Pw5
	 5aUFwW3h+CS9WnhU1YI7vcX4VLV5gwW+J/DiuBYrLICbDF72fzHWAbzlRzcyV1cdNyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796747347;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=06r2N7O2X9MrecWLWP1c/ubLOv1HGBFQdDX2Mw177x4=;
	b=Y+9pZDC4ZX3xdTTWOuMXt1HgMyVseSAfrim0mtvlC3vcwdav0ldgLZNXXLTD0OZcxhih
	 lqToprb65QTSsupux/SiqXb7wsn9r74VjrL4wGgb7kgJWe6ET1SPgrqdyzPkfFsj3y++Z
	 Asj9d6XgCkj/RvVMkGzxC7k+wXi9GrQZQcWLouDmaEaHbh/VMx9J3PIQU3J4RvLdE7G5I
	 1ed45iO52bRNrabfBiigdK7++PloKFjkv/eRUBJcwiHy9aBiAgr0bYJA3ZpQnSs5vuNMw
	 ZQSMhumrGYm1U+NJzc/33VUF3/SZp/KdsnIgxK+8rz0p91N1I/HWsNLMTSuxvHFwFeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XxDCSER1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0769A606A31D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 16:29:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XxDCSER1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1BA5A1F0092B;
	Tue,  8 Dec 2026 16:29:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796747346;
	bh=06r2N7O2X9MrecWLWP1c/ubLOv1HGBFQdDX2Mw177x4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XxDCSER1JQuqJsAbhzQKUY4+3GSg4dXUUXF8GsLYCeit7l4XhH5FAU05ZZSPU90ig
	 VjEmPUsbF8NoxuCaKml0lUZ7hJqnGurDXoI7Hwy+5gstRKrzYYsjw2j2GfQM2/AjKL
	 OFXI0CAC3Lyo0gJaJQ4XtTeDhECHDViI9ggjN0wT5UK8Fl1Uhrlx8pr12fOTZnwjyI
	 54PPLUVH6pAkVdzFaiBfSMz2Ic3VPeE6kXBDv7e6w3FXn7qyzv6dkfEjHi4/3LSUeX
	 s1BF/wj7l0duJqgDp39nMn1Y0bdw9tBIeSSt3A+Sb6DU+uryGeHk8CIvcASJ3+j6OC
	 ZwIWhV9wOqiAw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Guixin Liu <kanie@linux.alibaba.com>,
	Christoph Hellwig <hch@lst.de>,
	Nilay Shroff <nilay@linux.ibm.com>,
	Keith Busch <kbusch@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y] nvmet: bound zone append to BIO_MAX_VECS segments
Date: Tue,  8 Dec 2026 11:29:04 -0500
Message-ID: <20261208162839.2809090-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120754-unnerve-wise-f4e7@gregkh>
References: <2026120754-unnerve-wise-f4e7@gregkh>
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
[ sashal: Placed the segment-count check immediately after transfer-length validation because bio_add_zone_append_page() already enforces the byte limit. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/nvme/target/zns.c | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/drivers/nvme/target/zns.c b/drivers/nvme/target/zns.c
index 0dad8102d45a8..51faff45ded50 100644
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
 	if (!req->sg_cnt) {
 		nvmet_req_complete(req, 0);
 		return;
-- 
2.53.0

