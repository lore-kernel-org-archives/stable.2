Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796745929;
	b=obCI5Jzzdd9eReojbOXSVUQHyZux+azqrBhaNOZzdRl3zjml4q3EwaDB6N0ogId/+6mU
	 pV8Hc+Sc1WMZl6424YA6sQ9RGOejkFk3bnQMHsP0vXTf96Qr6v/Q4I5ohCmGtmyqb3aSc
	 z9tjDeSiAVsYN2NrgzmgR79SZwEhAM9Q2cQWUTIZTnlDyvjT4s7ti0/4/2f+9vnL0/CSr
	 luroocEXf7auXIgX9B7Rp/L0JGgIyuDyrnKrd+f5vUDjyUYRbj/Z2Vh0MWIWm4kfMvJS2
	 3aGwO7haFOqP2v0LwKFeDyq6/XU4BvGTaIwgbjb99KYphOwTZR5tuCWUhUDs24/KYzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796745929;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=nGJAjPQ/tXWNsRNjWng6Rj0YvzcIBVBX7zf3kT4EN5w=;
	b=aD62FsYjsz4w7QP37nnDT+ClSAfRR+Qmak3jugfsyw/jV9sz78iRkhUFUbxkot70ngZ0
	 DrABUamlBkUm3Ri/atWzFbv5DLkhezaAMjCgq7001HL7xVw3sEZrrJnIwfqddX8HSjujB
	 iXwukDWp7IHOjZAq5NwfvFh5jOajOdSwHPT3aPC20cgvkdWsnXVck9WXdxCacbIEjn9a3
	 UHrGISP8JGw8NwCzugAHkF9jH1SE0T34+rxBzILr1bpMsbV9nGEd49W1ElOPFM7WEBY3X
	 hZCWBdRcxVrUP/6+2OjVOe2vdSjmOBLHSY1pdYSqVG4TuoaTysGvvu00VD/ENnDBs8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bE0mQhtX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35B2E606A31D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 16:05:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bE0mQhtX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4C5701F00A06;
	Tue,  8 Dec 2026 16:05:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796745929;
	bh=nGJAjPQ/tXWNsRNjWng6Rj0YvzcIBVBX7zf3kT4EN5w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bE0mQhtXTOTN5nysQc78Q0yhCLyIDN2lrGEefkH7/sfP4A4kVSxYvA1QKXOqHcz29
	 +X9S9gVHGGb4khtnd7Up/eoIGmMHPvn0IgTo97AViKbZ4hjt2Pp43V4WOXDrSKWIum
	 lm1EvQLFhjHN6Gp6IbVb3IxH1q0WQ4y8Bqd8ckI4YPehrnnuyrxlwLdgCvpPU3EykB
	 kwalYkXNwjDVdtJaOs14Qr8LmeaMgolEW9o4eiT/mko4JNDFRzxf8IV/cANUgypjk+
	 9tosblA36yWhjFBE0RArhOpGtv1W0/L4RYdQ6v82R3xwL5dU5Tzv/fKpyFyYnVLNYy
	 hbfh1RWNSFXPg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Guixin Liu <kanie@linux.alibaba.com>,
	Christoph Hellwig <hch@lst.de>,
	Nilay Shroff <nilay@linux.ibm.com>,
	Keith Busch <kbusch@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y 2/2] nvmet: bound zone append to BIO_MAX_VECS segments
Date: Tue,  8 Dec 2026 11:05:26 -0500
Message-ID: <20261208160452.2729426-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208160452.2729426-1-sashal@kernel.org>
References: <2026120753-clay-twiddle-5e6d@gregkh>
 <20261208160452.2729426-1-sashal@kernel.org>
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
index 90eb3337c9c4a..079cf6dc8cb70 100644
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
 
@@ -562,6 +567,12 @@ void nvmet_bdev_execute_zone_append(struct nvmet_req *req)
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

