Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797520495;
	b=y+ot+gQeqASzrONzOFYo24eCrqecGsdJA5i03eBO0Gi9RgPSo1gHoMvZZKuT4+YovH3S
	 K2DiMn0R1fTe+AiuWw55XgYbOfoJxe9fz1Mme1/Ztk/MTzD5qudYGIDtJQoHxfg21azAL
	 ZSIBBEI4SoVOataCYX3S3dl6woLrGyFom/UL9sdGGKhzwVaJ5guHaBkYOj0Pj3pCZPAb0
	 NWL6LfFpMmuc3jC4X9GUYjYYw4DVNWduwG3oiT6ocFXYkfcL9rVjmfGmPXiwmbFAyJ9Hj
	 Qw5iSQZmXNU+UZxLIAHlIzduTuD8YtAJ27Zb8YN2xNdLeXmzN1bBX6yjRlwxtc2hqpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797520495;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Vqxfb1PX1dkA6fjXwiMk6zZPq4LBU9HZAH6Cud8q3/4=;
	b=M4YY6vv+8QEKqGTlmU0j+0OXKsjaXylLxQYpbCqN/9b3AHD1xzAieW9M4BE4R5WVp4Mv
	 dzhGAXlUy5CvTZ9sBRdxI53dw/4/3v7KfLi2AEGDt4W3I1u0KfSqKmTgdyu7H5A2VUXeO
	 FC4hBgubpZFAGasUUqbOQ1kzr5ET9EuUsl885f7miOxuMomtUzNlCuPCTQ/eQoigVRpOw
	 iMrwTEfcptygHMDGQ8LCSgcox8nFn1biu12ioW27bYsDUaUx7YxOJmikg6ZZ1/+rhC16f
	 6aUjW2WP6THnZO4UXocHJq1arpE1sOY8tTYvyo4i9x+LCyC51uvdiMcZ0SyC6SgTZVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l5nM8DE9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDBA5606A31D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 15:14:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l5nM8DE9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D93CE1F000D9;
	Thu, 17 Dec 2026 15:14:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797520495;
	bh=Vqxfb1PX1dkA6fjXwiMk6zZPq4LBU9HZAH6Cud8q3/4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=l5nM8DE9O3hwHcUfYl9vQ4UjMOzDGtHLv57oMKGExaB42QZGc/x0cOpLxcliGWFwv
	 hW1tI8u+gQy1iEQvDPDgajqmD2LkyjXtt3+/VamFQI2c35X2QMgpnVFQvFdx35NV18
	 VcDzeHIlYTXxnxUQ3BEBO125xNe6Rw0Mxf52wnOb7/jdswLCze3s0cUnofHTMVwSYm
	 kwyqiN5YhhtF/bzQxvRHFZV3eiQFxUKfl3Hip0CQoJa5SdRLK0NGeFoqa+dlYACT1e
	 cl2s8bs0xMcGpmLP4D5HPPo8ItgGkQ0UZqc7vzU2VeTI8paJPjXuXJI18oUQ/peqqJ
	 giKehb52gV5JQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Ankit Gupta <ankit6791@gmail.com>,
	Chaitanya Kulkarni <kch@nvidia.com>,
	Keith Busch <kbusch@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y] nvme: limit Write Zeroes to 65536 logical blocks
Date: Thu, 17 Dec 2026 10:14:53 -0500
Message-ID: <20261217151415.3085770-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121658-anemia-smite-1a7b@gregkh>
References: <2026121658-anemia-smite-1a7b@gregkh>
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
[ sashal: Inlined the limit calculation in nvme_update_disk_info() to match the older queue-limit API. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/nvme/host/core.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/drivers/nvme/host/core.c b/drivers/nvme/host/core.c
index 8243c82955796..15178ac70f051 100644
--- a/drivers/nvme/host/core.c
+++ b/drivers/nvme/host/core.c
@@ -1935,6 +1935,7 @@ static void nvme_update_disk_info(struct gendisk *disk,
 		struct nvme_ns *ns, struct nvme_id_ns *id)
 {
 	sector_t capacity = nvme_lba_to_sect(ns, le64_to_cpu(id->nsze));
+	u32 max_zeroes_sectors = ns->ctrl->max_zeroes_sectors;
 	unsigned short bs = 1 << ns->lba_shift;
 	u32 atomic_bs, phys_bs, io_opt = 0;
 
@@ -1998,8 +1999,15 @@ static void nvme_update_disk_info(struct gendisk *disk,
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

