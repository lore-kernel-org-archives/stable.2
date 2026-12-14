Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797254283;
	b=aFtmVCwh45SFNqJmn+LwGupWAKXUTF02N+fK+UVUqDZHAu6SfANWuuOo2jMB/+Da8ix8
	 TIWtbFjog+fBaonQ0Xx9sLEX0KIEFTZh055qZfOneyC1jKrVSotaehDN/gR3VB0h2H77l
	 Ll0UB7a/6lnnr9/u9DPAPZy/31T1l3WgaHH6uCKtfuIs9LmRQnCqQ87kh7gAEwr8jiaFl
	 J/E7ws3GKbJNTrdi6z3f3WZ0CFiMBpxExt+G33ncSr49IJODHFb7JDTHx2AT829JWEOxZ
	 3cLKdHtq6jYVW7+Ud4UQNCWu6MzKbTD6RmYOfAJhNjjeEJuslRqaLIlNFFQ3MQ696GA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797254283;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=MKQgucD2fFCVipv0NEF5aX+26B9e/rlztXfAk9e588g=;
	b=IU/Y6t2gLFuAfvlBYKWIqSg2Tpu7Zry5vCqGyNuqI2sgY0TnArvYyDHWcOjjjH+ROwuK
	 LFUhYTh7wc3HLoLGWZdm/jcvFM4nLX4FZ2zj0uUq/lmtEpgiAvgTnuB1fyhAO8Yv9ftXF
	 S8az/RQ2/iN6y3MiLvQtI2Ncvb2bPJiA+RkGUI+wyacS1bwSe/eVVP3OsItEIUKiooZqa
	 Fh3XlgBAlXP/n1+DpybbIkkbJ5r6aDEwRydoG/kB2ZDNUrZ2nY0WXc5xDUDChdkYmsQdJ
	 EKBxByxMZxojRdFQzj1SPzPR9FMAz3GEAY3hgaKxMvE3BQ5ZSkq9ZTe3RR13Hkk/EZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=xiaopeng.com;
	spf=pass smtp.mailfrom=xiaopeng.com;
	dkim=pass header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=PIUu1yWB;
	arc=none smtp.remote-ip=115.124.28.4
Received: from out28-4.mail.aliyun.com (out28-4.mail.aliyun.com [115.124.28.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FAD9606A32C;
	Mon, 14 Dec 2026 13:18:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FAD9606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=PIUu1yWB
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1797254277; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=MKQgucD2fFCVipv0NEF5aX+26B9e/rlztXfAk9e588g=;
	b=PIUu1yWBWpeB1G3Riir9QuzlHm8V3nGdctJewhZ3eaCmneP+SqjJ3DdujL6Ir2D1JeKc+BgJlqfApNaU9wP8WjOHnXpn56ygU4ckxlPSd2lmiDrNz7hi9i6nVNqdUkW85rYlJAcTA6tGEv5kRfZ2LU8GAOiy9G8gwKCJBJbNaVk=
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.04685913|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.00361987-0.000244829-0.996135;FP=12557833686556958231|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam011083006203;MF=fangxy@xiaopeng.com;NM=1;PH=DS;RN=6;RT=6;SR=0;TI=SMTPD_---.kNfrtGc_1797254274;
Received: from localhost.localdomain(mailfrom:fangxy@xiaopeng.com fp:SMTPD_---.kNfrtGc_1797254274 cluster:ay29)
          by smtp.aliyun-inc.com;
          Mon, 14 Dec 2026 21:17:57 +0800
From: Fang Xieyan <fangxy@xiaopeng.com>
To: miquel.raynal@bootlin.com
Cc: richard@nod.at,
	vigneshr@ti.com,
	linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 2/2] mtd: rawnand: diskonchip: size nftl parts[] for the worst-case partition count
Date: Mon, 14 Dec 2026 21:17:46 +0800
Message-ID: <20261214131746.53932-3-fangxy@xiaopeng.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261214131746.53932-1-fangxy@xiaopeng.com>
References: <20261214131746.53932-1-fangxy@xiaopeng.com>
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

Fixes: 1a78ff6b4114 ("[MTD] Fixups for the DiskOnChip 2001 Millennium driver")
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

