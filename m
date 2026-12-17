Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.219
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797484119;
	b=Dt4fIkt9UM4zIPjiMsfg2MXMNlPqHtG/G9uj025fycZa8DZCnpbKg6lwvGi372r5m2zW
	 SSIUwmaAYyEj3/rFv3RvQRYsyixTsXRAUOuqGbqpKWI6W5Ons/oGX1mS1X4GOI07gR5td
	 HoRDROoi1AjV15jNLg9sZnTr81gT5KHoqNPcBpxFwPQPdrYjlMGdFwiKejOObgfdndQk2
	 UFu+RkgFIO5XPdRDvPUmVLUU6NxR+FizCst02MWj52hKYN+Byi9znx1klULICkEO6dRcl
	 3RO0qqr+b0gT6/3yqW78GGrHL8hCZOE6aDwXJXZ5C9Trk9z0SOU4E2rivLTan0VXP7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797484119;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=HwavGkB1UtwMXDiXTQscyAK5uP7NQU/+sU22xQR2tI8=;
	b=4/FNw2s3As7ActWiUxUcV66sYR2I4OCpMeWsX9WVe616YQ67JgdSpbEzart2sxSmLgLl
	 g9+x+lXMC13K2rH4607y2hj6FlUozxFggnCvkPSB9aZiJORIf9pXiaTneUWW7cMinjOT/
	 isgwmw9b7M7cPMnEG8noSxy0IBuwIIPnVehTdRgzXis4MEivnu4f2x79+tXijuNTUcWUB
	 3JTExu2vpFAzD1WGZN6VOxoC9Mc8fKpg0OEcj/SK+9Zj+qm8Drfs0Oc/B1yKWPbtlqoJv
	 pRhwpavVjTKDGBi1klGN1+m+ndFModEgE58B1EDgAek0PygQXVTOEE4HUkFuyciupvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=xiaopeng.com;
	spf=pass smtp.mailfrom=xiaopeng.com;
	dkim=pass header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=lmuswV4v;
	arc=none smtp.remote-ip=115.124.28.219
Received: from out28-219.mail.aliyun.com (out28-219.mail.aliyun.com [115.124.28.219])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D22F606A680;
	Thu, 17 Dec 2026 05:08:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D22F606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=lmuswV4v
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1797484110; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=HwavGkB1UtwMXDiXTQscyAK5uP7NQU/+sU22xQR2tI8=;
	b=lmuswV4vf4QvQzaRsVewwEvifjIq+Jcd+2qz45m815U0iyO7HF9j4YN4uvI8yXBS8hd0zm94f+fJALy4jDDsJbmUn03KWmod85hSB/oeGbZGZb5LHob6lM9Qm3SWU0Q+hXXHt10t6fKUdRz3EEHtd5Vb11PVHqOdKBSWXDBoOrc=
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.04510648|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.00317526-0.000289814-0.996535;FP=12451999683725319749|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033045038069;MF=fangxy@xiaopeng.com;NM=1;PH=DS;RN=6;RT=6;SR=0;TI=SMTPD_---.kPmiE.x_1797484107;
Received: from localhost.localdomain(mailfrom:fangxy@xiaopeng.com fp:SMTPD_---.kPmiE.x_1797484107 cluster:ay29)
          by smtp.aliyun-inc.com;
          Thu, 17 Dec 2026 13:08:29 +0800
From: Fang Xieyan <fangxy@xiaopeng.com>
To: miquel.raynal@bootlin.com
Cc: richard@nod.at,
	vigneshr@ti.com,
	linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 1/2] mtd: rawnand: diskonchip: size inftl parts[] for the worst-case partition count
Date: Thu, 17 Dec 2026 13:08:22 +0800
Message-ID: <20261217050823.22738-2-fangxy@xiaopeng.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261217050823.22738-1-fangxy@xiaopeng.com>
References: <20261217050823.22738-1-fangxy@xiaopeng.com>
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

inftl_scan_bbt() declares struct mtd_partition parts[5] on its stack
and passes it to inftl_partscan().  The callee writes parts[numparts]
from three sites: an IPL entry when show_firmware_partition is set,
up to four BDK/BDTL entries from the i < 4 loop, and one Remainder
entry after the loop -- a worst case of 6.  The tail entry writes
past the caller's array.

Enlarge parts[] to 6.  The overflow is reachable only when
show_firmware_partition != 0, so the default path is unchanged;
memset(parts, 0, sizeof(parts)) at the call site scales with the
array automatically.

Link: https://lore.kernel.org/linux-mtd/20261214131746.53932-2-fangxy@xiaopeng.com/
Fixes: 1a78ff6b4114 ("[MTD] DiskOnChip: Scan the entire device for Media Headers.")
Cc: stable@vger.kernel.org
Signed-off-by: Fang Xieyan <fangxy@xiaopeng.com>
---
Base: mainline v7.4-rc5; inftl_partscan() unchanged since
1a78ff6b4114 added show_firmware_partition.

Boundary: one IPL entry (only at i == 0) + up to four BDK/BDTL
writes from the i < 4 loop + one Remainder = 6.  New size matches
the maximum.

Testing: compile-tested against v7.4-rc5 with MTD_DOC2001.  No
DiskOnChip Millennium board for a runtime reproducer.
---
 drivers/mtd/nand/raw/diskonchip.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/mtd/nand/raw/diskonchip.c b/drivers/mtd/nand/raw/diskonchip.c
index 540b6baf8..361e12627 100644
--- a/drivers/mtd/nand/raw/diskonchip.c
+++ b/drivers/mtd/nand/raw/diskonchip.c
@@ -1167,7 +1167,7 @@ static int __init inftl_scan_bbt(struct mtd_info *mtd)
 	int ret, numparts;
 	struct nand_chip *this = mtd_to_nand(mtd);
 	struct doc_priv *doc = nand_get_controller_data(this);
-	struct mtd_partition parts[5];
+	struct mtd_partition parts[6];
 
 	if (nanddev_ntargets(&this->base) > doc->chips_per_floor) {
 		pr_err("Multi-floor INFTL devices not yet supported.\n");
-- 
2.50.1 (Apple Git-155)

