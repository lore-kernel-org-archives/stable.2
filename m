Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796655315;
	b=y76giow+Y6o/13NHMuafSTS154bUL3xoQbYAlmB+oY6wNarpNX0YS+Zh1j8bgooMEPtE
	 zLZk8HXBF255ulfuGW12UMVtw42t97+j2diUHfk28RkCtsLrArdKQ+VIZ9WXadrz26EJu
	 /APqabC4QgEbs/5QtbzMWSxdCl/zpvlZgAYO5RWTkzIXzDXIEeUrtfVBRsMm0cNLNyKcJ
	 XagQ1Dp4XA6ecpPr9Krs3EFu29eS90bpQ6QCrCNpfFljsovVDQhzYML2cYoTIbZwTnQ6s
	 xyoaneYF3pT94BLy29Smf9JzNaO5zm8Q2tbBU6HdMIiRer3JhFsd1gNnqk/99f+KcQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796655315;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=EO5kGpdl89P5pA+B0W+ab4ob5qcTZS+fblX2DcLfojI=;
	b=xFg6QMHrjbYl8eYmzNc86NxNGR2RrQx9P84XMf05yEqDMRTmzYPEt8KHzRBDULMbliqS
	 rvDfNuph6Mw4KlT5BXRhi4u1t5y1/UJzgdsNRJVL8lyAtVzYgSutspAnsrN/+NfUa1G+P
	 3cerBrXnH5i1uQ53/6geYJ2Hj240J/4XPG/FHYUzai51CPwRN7I/7/KgN51DTFddmoRn5
	 70+J23avzkbNj6QduO6lXcTyDR/bdVI8ZyYCyieltgNeL4gZ1cVS6klknRaLktmeB7pl9
	 aKSsppRXlCBsiZVNrQcFSoRMwjc7xvGXLqIH8yodSke+tL4i8m1ta4Vw4UhECwT8pjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jPysXwsz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F85C606A33E;
	Mon,  7 Dec 2026 14:55:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jPysXwsz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3555F1F00A15;
	Mon,  7 Dec 2026 14:55:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796655314;
	bh=EO5kGpdl89P5pA+B0W+ab4ob5qcTZS+fblX2DcLfojI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jPysXwszyr54vjB4X4sYgyBUFC+mx1h/SLEvLq7Q8M3tYre/jocKOQHfPpeZ0rutR
	 1aOckm7G2YU3mLqY5OZv7GKiRcEIFpfOSGvkOgIMk/tlDGk338JIzNgcVqv5IPMGC9
	 jhfIGRxX6fKdUDc25DCeHdRTzhgBWJkcZWOuxygmXaNKabRIHtflxlZvPQ/Jgq4HgI
	 B+HSx5P4rvHlDRCqYi+40o3mzI4fHpc4u3wFgKx+B/h9IdsjvFkRqaVHFphDzQzaGz
	 gbFyMeZAUY9xscGZiW2fkEjmjQDJLBPl0ITHspr4OywssvuRDpKi38iMFa7qh6SBwD
	 JS97lPwEamMmA==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Christoph Hellwig <hch@lst.de>,
	Sagi Grimberg <sagi@grimberg.me>,
	Chaitanya Kulkarni <kch@nvidia.com>,
	Keith Busch <kbusch@kernel.org>,
	Damien Le Moal <dlemoal@kernel.org>,
	linux-nvme@lists.infradead.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 08/10] nvmet-zns: Release bio before completing zone append request
Date: Mon,  7 Dec 2026 14:53:28 +0000
Message-ID: <20261207145416.3697979-9-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
In-Reply-To: <20261207145416.3697979-1-lee@kernel.org>
References: <20261207145416.3697979-1-lee@kernel.org>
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

nvmet_bdev_zone_append_bio_done() calls nvmet_req_complete() before
nvmet_req_bio_put().  The transport can free or reuse req and its
embedded inline_bio as soon as nvmet_req_complete() runs, causing a
use-after-free in nvmet_req_bio_put().

Save bio->bi_status and call nvmet_req_bio_put() before
nvmet_req_complete(), matching nvmet_bio_done().

Fixes: aaf2e048af27 ("nvmet: add ZBD over ZNS backend support")
Closes: https://sashiko.dev/#/bug/linux-26aa255a-7ec1-4018-9aa1-cc5794fc39c0
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/nvme/target/zns.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/nvme/target/zns.c b/drivers/nvme/target/zns.c
index 92f5c1435582..8a06113dc289 100644
--- a/drivers/nvme/target/zns.c
+++ b/drivers/nvme/target/zns.c
@@ -541,14 +541,15 @@ void nvmet_bdev_execute_zone_mgmt_send(struct nvmet_req *req)
 static void nvmet_bdev_zone_append_bio_done(struct bio *bio)
 {
 	struct nvmet_req *req = bio->bi_private;
+	blk_status_t blk_status = bio->bi_status;
 
-	if (bio->bi_status == BLK_STS_OK) {
+	if (blk_status == BLK_STS_OK) {
 		req->cqe->result.u64 =
 			nvmet_sect_to_lba(req->ns, bio->bi_iter.bi_sector);
 	}
 
-	nvmet_req_complete(req, blk_to_nvme_status(req, bio->bi_status));
 	nvmet_req_bio_put(req, bio);
+	nvmet_req_complete(req, blk_to_nvme_status(req, blk_status));
 }
 
 void nvmet_bdev_execute_zone_append(struct nvmet_req *req)
-- 
2.56.1.915.g69d5ec7298-goog

