Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797484115;
	b=p6A4My+2gj7eK6ba11e/jSrE7p2ScmAWgPDQEbJiLExxZ4So7ruDC95tHIobmOdOUVoK
	 0/O0Msfj7Nzr+/6gPqP+TJ/3Aj2FSk8zEUy541RdNYLGB6h2YcibbC9AyHBy6KJtKYIba
	 UrbsEXd8nbFyU7ziSNsjFXbb2uTUXMOb0WoRuUYyJLmAbgkudpyDjjks/KMDquRlfQmqT
	 9SA3Mu4hUUt1lTNYsH9hAtMXnSKLkW5A6cAb5ZroCKQ7Zf0tKylRwEG3MD4ZYlUMml0+j
	 OhKzfu2/LeC5qiYlRSwUX+V/IGlBfHB4zA4Qc8gavhvoJzb3S8FzXE26EDjR4tZx6nQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797484115;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=d20qcZnFTlUlyy1eucx7oUVYNVasW+/u1HW0KkmQ9AA=;
	b=egJb01C5MDNKkDy/6cR9Lk8S9vPaADqmUhPKln/DLoxd4rAWqWqD8vw2drygNrvhvSvo
	 cYz0t9h/gDWCR7bZT89EvrfcJmsLC7PAD43rJGj+E65ooTqX+xg1V4tZMHMx5G29Ey2ke
	 CsBg79fsLa2nnYyK+kYlDMqfCjXwFYrVKCjUYA1L2LZOn4MG78aJu7YA9+LVJthVp446R
	 7M5yCW3a9HH3BJCK7CEo3y6xWU1dE/BXudmMCTjelQe2DxkPCgt+MAMzV0c6jZbOTvXk+
	 q4+9g87gw5727RVWEqto6zeRvndWtcBwBICARmn/g5LsWTm9VEX0asUStghIKeERxWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=xiaopeng.com;
	spf=pass smtp.mailfrom=xiaopeng.com;
	dkim=pass header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=uMeNYbNg;
	arc=none smtp.remote-ip=115.124.28.2
Received: from out28-2.mail.aliyun.com (out28-2.mail.aliyun.com [115.124.28.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEE1A606A322;
	Thu, 17 Dec 2026 05:08:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CEE1A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=uMeNYbNg
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1797484112; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=d20qcZnFTlUlyy1eucx7oUVYNVasW+/u1HW0KkmQ9AA=;
	b=uMeNYbNg6qbVcK662nGGDzSP2Ix1NVShH5dVVe7OTmNTvPkUkxykrH9i4WcxDDfVwJhxJbr76HH6OFvliBA1O1zKJHX5aN1O0oSosQhDC6FcbbND+JMQ1knVw3vRwpWpLrYY4iHhOuEdCZxVeDJBiQ2w6V64Zh+XtC3UsSVntfc=
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.04666089|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.00265422-0.000325324-0.99702;FP=12557833583477743127|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033032056217;MF=fangxy@xiaopeng.com;NM=1;PH=DS;RN=6;RT=6;SR=0;TI=SMTPD_---.kPmiE2T_1797484109;
Received: from localhost.localdomain(mailfrom:fangxy@xiaopeng.com fp:SMTPD_---.kPmiE2T_1797484109 cluster:ay29)
          by smtp.aliyun-inc.com;
          Thu, 17 Dec 2026 13:08:31 +0800
From: Fang Xieyan <fangxy@xiaopeng.com>
To: miquel.raynal@bootlin.com
Cc: richard@nod.at,
	vigneshr@ti.com,
	linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 2/2] mtd: rawnand: diskonchip: size nftl parts[] for the worst-case partition count
Date: Thu, 17 Dec 2026 13:08:23 +0800
Message-ID: <20261217050823.22738-3-fangxy@xiaopeng.com>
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

nftl_scan_bbt() declares struct mtd_partition parts[2] on its stack
and passes it to nftl_partscan().  The callee writes parts[numparts]
from three sites: a Firmware / Media Header entry when
show_firmware_partition is set, the BDTL entry, and one Remainder
entry when offs < mtd->size -- a worst case of 3.  The tail entry
writes past the caller's array.

Enlarge parts[] to 3.  The overflow is reachable only when
show_firmware_partition != 0, so the default path is unchanged;
memset(parts, 0, sizeof(parts)) at the call site scales with the
array automatically.

Link: https://lore.kernel.org/linux-mtd/20261214131746.53932-3-fangxy@xiaopeng.com/
Fixes: 1a78ff6b4114 ("[MTD] DiskOnChip: Scan the entire device for Media Headers.")
Cc: stable@vger.kernel.org
Signed-off-by: Fang Xieyan <fangxy@xiaopeng.com>
---
Base: mainline v7.4-rc5; nftl_partscan() unchanged since
1a78ff6b4114 added show_firmware_partition.

Boundary: Firmware-header + BDTL + Remainder = 3.  New size matches
the maximum.

Testing: compile-tested against v7.4-rc5 with MTD_DOC2000.  No
DiskOnChip NAND flashcard for a runtime reproducer.
---
 drivers/mtd/nand/raw/diskonchip.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/mtd/nand/raw/diskonchip.c b/drivers/mtd/nand/raw/diskonchip.c
index 361e12627..7d01be776 100644
--- a/drivers/mtd/nand/raw/diskonchip.c
+++ b/drivers/mtd/nand/raw/diskonchip.c
@@ -1132,7 +1132,7 @@ static int __init nftl_scan_bbt(struct mtd_info *mtd)
 	int ret, numparts;
 	struct nand_chip *this = mtd_to_nand(mtd);
 	struct doc_priv *doc = nand_get_controller_data(this);
-	struct mtd_partition parts[2];
+	struct mtd_partition parts[3];
 
 	memset((char *)parts, 0, sizeof(parts));
 	/* On NFTL, we have to find the media headers before we can read the
-- 
2.50.1 (Apple Git-155)

