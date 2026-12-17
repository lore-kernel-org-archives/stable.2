Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797520104;
	b=UvJPuriC053I4yFXpHs+nOAtFl1T1mZWqlCaL2qKvt4DgGYKZjRUNxUANdbCEhONEGQc
	 8VBW/deiD+b0RuRFgkJzC2YpniVyiOjSaeZW+1cDN/KPW6J237NpqrrGryVAK3sK6I0/Q
	 Qh2QBNwOik3COW96L9Niw/kwT9wiT9F+CKIdAJ636KoLzRqi/2XigyrdsOavmKCJsa3lB
	 oczPcnh/DS7zVLWuCh8YjDk+S9g2ja+sHnB7cXiTQH4DBW2/kmf4+DiD/nFdZ548ZhEMv
	 G5AirKVY5w6J3Q118Gi6pYodEXfgyrOAT1rvQjoTzCJo8kAwON2Y7jL6gXTZHD+VVog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797520104;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=/h0N0cS0whzrtlTI9bOdG2OQXiFKBo5FYyl8WMUOfY4=;
	b=r43jyM7dGyQFBzGuVgv5L8vv0G2jI7VWTs45oG3PQKAnjNHpYF+LDG2Ii+1f8/Aptd/U
	 VK1QB4f5DuX5LRzbJj6KecCdwub8yN1nEPQe+4WfQd1UB1lavfjywE7UpNL8C6iKJtVGW
	 y/lkxO0jOgQFTZBda9jckbsZRLZOCfGksJIWxBl9bQcir68dNzbGcH9lyzUGgiZLMc/X8
	 TYt8CmISO4+RxrXTM1vkbX7jlcBCif1Ot2X7QNLiwA73jpL8XFibj8nGA1Fj4ppUhFeDH
	 1X8GtNrCT9tfvZMCviTsFgBizwY4oi9KeDm1/LaUNgdbK++LEFvCYxkft045ujs/Mjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aSdRErB9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB143606A31D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 15:08:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aSdRErB9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 025A61F00936;
	Thu, 17 Dec 2026 15:08:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797520104;
	bh=/h0N0cS0whzrtlTI9bOdG2OQXiFKBo5FYyl8WMUOfY4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=aSdRErB98yvKHqmIcTp8tri0vLoPSIMc5ipvJgjhMDD40anz4Px5sFuTFzeYOAmtH
	 zBvYMlAjHjH8NivNu5Fh+de6qhsDPsBW0A7uXhhW442ZIvl6LsbFaLj5zqUIrZwiA3
	 RdtEzpo0ti15qBMgLRHnBi5vT2YMRBthAOxt5ng0PU8Bzo7frMtVrCn8DfG3HZWGWi
	 OCFGCffyG6VEb0L4iDuHcB7dygOw/lN4F2+Wcibo+BpIL56nSBnmcpecLHgE5saQDM
	 221Xn24olJ0eHu8Atq4BsfAX/GMtVmhXffvWgzde867jhL+w7Trl6P4RYaYTbO9lKc
	 eCHZK/NMY3d3A==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Ankit Gupta <ankit6791@gmail.com>,
	Chaitanya Kulkarni <kch@nvidia.com>,
	Keith Busch <kbusch@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y] nvme: limit Write Zeroes to 65536 logical blocks
Date: Thu, 17 Dec 2026 10:08:22 -0500
Message-ID: <20261217150748.3049278-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121657-map-shorts-0af7@gregkh>
References: <2026121657-map-shorts-0af7@gregkh>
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

From: Ankit Gupta <ankit6791@gmail.com>

[ Upstream commit 49a768272ae1445714efc6ab2b23f9de1398d61e ]

With nvme-tcp connected to nvmet-tcp at default settings, the target
reports MDTS 0 and WZSL 0. A 33 MiB Write Zeroes request on a
512-byte-LBA namespace then completes successfully after zeroing only
the first 1 MiB.

The native Write Zeroes command encodes the number of logical blocks
in a zero-based 16-bit field. The namespace queue can advertise a
larger limit, either through the MDTS fallback or through WZSL. In
that case the host truncates the count when building the command and
reports success after zeroing only part of the requested range.

Cap the native Write Zeroes limit at the number of logical blocks the
command can encode. Convert that limit to sectors for each namespace
and retain any smaller controller limit. The DSM deallocation quirk
continues to use its own limit.

Fixes: b94e8cd2e6a9 ("nvme: fix Write Zeroes limitations")
Cc: stable@vger.kernel.org
Signed-off-by: Ankit Gupta <ankit6791@gmail.com>
Reviewed-by: Chaitanya Kulkarni <kch@nvidia.com>
Signed-off-by: Keith Busch <kbusch@kernel.org>
[ sashal: Inlined the calculation in nvme_update_disk_info() using the existing blk_queue_max_write_zeroes_sectors() API. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/nvme/host/core.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/drivers/nvme/host/core.c b/drivers/nvme/host/core.c
index d1358c8bb02e2..47aa6efe81ce8 100644
--- a/drivers/nvme/host/core.c
+++ b/drivers/nvme/host/core.c
@@ -1878,6 +1878,7 @@ static void nvme_update_disk_info(struct gendisk *disk,
 		struct nvme_ns *ns, struct nvme_id_ns *id)
 {
 	sector_t capacity = nvme_lba_to_sect(ns, le64_to_cpu(id->nsze));
+	u32 max_zeroes_sectors = ns->ctrl->max_zeroes_sectors;
 	u32 bs = 1U << ns->lba_shift;
 	u32 atomic_bs, phys_bs, io_opt = 0;
 
@@ -1941,8 +1942,15 @@ static void nvme_update_disk_info(struct gendisk *disk,
 	set_capacity_and_notify(disk, capacity);
 
 	nvme_config_discard(disk, ns);
-	blk_queue_max_write_zeroes_sectors(disk->queue,
-					   ns->ctrl->max_zeroes_sectors);
+	if (!(ns->ctrl->quirks & NVME_QUIRK_DEALLOCATE_ZEROES)) {
+		const size_t nlb_bytes =
+			sizeof_field(struct nvme_write_zeroes_cmd, length);
+		const u64 max_lbas = BIT_ULL(BYTES_TO_BITS(nlb_bytes));
+
+		max_zeroes_sectors = min_t(sector_t, max_zeroes_sectors,
+					   nvme_lba_to_sect(ns, max_lbas));
+	}
+	blk_queue_max_write_zeroes_sectors(disk->queue, max_zeroes_sectors);
 }
 
 static bool nvme_ns_is_readonly(struct nvme_ns *ns, struct nvme_ns_info *info)
-- 
2.53.0

