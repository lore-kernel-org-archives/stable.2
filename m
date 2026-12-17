Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797519662;
	b=Os12WOW1TDPhA+HpJb/87D23LjSRK2l1/9BN6/H7LtsT8Z79VkEmsCwl8kUqi7bZLlKY
	 GF+R2iUkGHWAeGufxyLt2qR7geJIaFs77AMhbiQv9SjQQrWctUOUa1f4IuVS11ca7erpa
	 XLkpTxIiiLW0WFwhKSMVqhFdvfriqlRtZ6U8JK3cqJ+GMpfr9xUcoehdD/Yv5+b/Zz7qg
	 uTWZw64X27zbl6Am6ggUpXSVi14wEuJYVbo25NiNebpebZI3c0bHZlbSP7BP4H+mXkhJC
	 cYwCAfwgZPAoA6PY/nQMR1QZU1est566v5DoeUXpNiDVjN6boyZExOoqhqU0W1aDFLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797519662;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=zh80pCRDHtS1XZGKhZkTc31zhSMvbFX+ZUQ5UIciKkY=;
	b=YhTBwM7Xcy6iEuuzw0sCtAH1QrcvLfGHOv/fh57hLM/R14tq2P0/E5lZz1s2BENQRXDF
	 FeYYHi/IilyKlOXqwKLo66vg6SzicbTqx3ScdXPk1tgFJbk3sPzCx+6/ZlhJUb6w7xV8A
	 DllGGvZV+vGVN+V5/+RK1tawOTgjubcJJ90E1B59cJkptAqHoI6VIzcou2UIEldlIVT45
	 Z3jYaLaH6c3oqTe8MAuUrfRNp+6yoSe65Sj1iAADVES6X5DBRR3hHe2+4vBYCooEWa3os
	 40rE+IgaL/tzhJYaoRoQNH3FfE2hjI4OeHZSLno2m9iMjVhXHL/fT/Li18Xa+Jz0UwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AcCpAz+n;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFE96606A31D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 15:01:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AcCpAz+n
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CA5EB1F01564;
	Thu, 17 Dec 2026 15:01:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797519661;
	bh=zh80pCRDHtS1XZGKhZkTc31zhSMvbFX+ZUQ5UIciKkY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=AcCpAz+ngNJceRed4Uulwt3xQ5R2MIim8wLsjAL5QDcJvdVCpEdiT0Zqb7fLQiM6B
	 OHckb+aRbvDHezCRZdIyHSQJJ1p/0+jIlHIdOPj/LhSB+vrLT/r4x10dYF2VQ0K7Fm
	 bh7NdtFIgNlvniytD8OqLoMKic7MnTpuud2qyybFvNsPe/3JJodc9dhaORS4+W37Fs
	 ofv6OPhDfK7WCi5OHnEV5bll/aDfNTB1xbTpfnclx1oezAGpd5BEbjnFX4LWV1HByY
	 K5CuQYTpjTZ5FQ8MWX65NDl+apX+N8rTyTVFBCqkiI4lmmkt34bYWYBDmjLmSJ1bJW
	 qSXGKpiY+OQgw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Ankit Gupta <ankit6791@gmail.com>,
	Chaitanya Kulkarni <kch@nvidia.com>,
	Keith Busch <kbusch@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y] nvme: limit Write Zeroes to 65536 logical blocks
Date: Thu, 17 Dec 2026 10:00:59 -0500
Message-ID: <20261217150022.3023911-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121656-wieldable-monopoly-0334@gregkh>
References: <2026121656-wieldable-monopoly-0334@gregkh>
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
[ sashal: used ns->ctrl directly instead of a local ctrl pointer in nvme_update_disk_info(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/nvme/host/core.c | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/drivers/nvme/host/core.c b/drivers/nvme/host/core.c
index 77b01aee10967..a5aa2664872e4 100644
--- a/drivers/nvme/host/core.c
+++ b/drivers/nvme/host/core.c
@@ -2089,10 +2089,17 @@ static bool nvme_update_disk_info(struct nvme_ns *ns, struct nvme_id_ns *id,
 	lim->io_min = phys_bs;
 	lim->io_opt = io_opt;
 	if ((ns->ctrl->quirks & NVME_QUIRK_DEALLOCATE_ZEROES) &&
-	    (ns->ctrl->oncs & NVME_CTRL_ONCS_DSM))
+	    (ns->ctrl->oncs & NVME_CTRL_ONCS_DSM)) {
 		lim->max_write_zeroes_sectors = UINT_MAX;
-	else
-		lim->max_write_zeroes_sectors = ns->ctrl->max_zeroes_sectors;
+	} else {
+		const size_t nlb_bytes =
+			sizeof_field(struct nvme_write_zeroes_cmd, length);
+		const u64 max_lbas = BIT_ULL(BYTES_TO_BITS(nlb_bytes));
+
+		lim->max_write_zeroes_sectors =
+			min_t(sector_t, ns->ctrl->max_zeroes_sectors,
+			      nvme_lba_to_sect(head, max_lbas));
+	}
 	nvme_config_discard(ns, lim);
 	return valid;
 }
-- 
2.53.0

