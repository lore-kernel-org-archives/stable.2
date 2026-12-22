Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.147
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797933686;
	b=pPaLg5zq+K5Z1w5Z3n+d8olGAIQ9dv9KwE50Y8tjujyBy+PlbzYR92xJe9Vp0XVHyDBl
	 z5O+3N3FxhjrluvrVBNA1Ee4Aeu4em7c0NzMeGq6yZ6auiLROWyoQYjdE4QO7G/LKZcFY
	 KoRe9esxJG3xzLej2mS7Y+CY1BJq3fWeo+4jykNZkDbCiTT5zORwAdIbnEy/A5T06bQQe
	 xLXV4EOskljayWsLO2H63Yszsz9X0DBJ+7Q0gLQYKy+mmUVJAxVLEAKulHOZ4XOrD0uu7
	 Fl+QMfqw/BCevsbPjv6ygVkgukV8Mz/8/xCog75Y7WywcxQUtfh0PR446vzkkTDMhew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797933686;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VeeXCmTczco91YSPvTG2DBNMkZgh0y619n2S7H0ksaQ=;
	b=qBMZ2IIHUNDd8/+II7sVGv4qGRW7r/1m8kuNGWMQxltxSG6uJMebMJwfi+GMa+zxF4hI
	 9Q4TmS3r3uEjFpUDEmhGeZ65d/xDjOnCUtd3pzIzpxwJlzjkYrvKoUS+9rGcSyEjXxGrc
	 OCA1JOi8BdGtXVgu/+RDTTaYQH3nIx2vk2iy59bRKz2Z6tFWj5JzFWwM/kQTS9M2FjNR3
	 QJi2NOg9ptlLZF7m/tT2izXLSqP3ky4IjrzJAe7lBqIosGL2Y6RuXC28oJmRnYxEEvl53
	 vYRkZ9Z9eXG6aV+LNNPY0LVrWxoIIfRSJUnVmz9bohZi4bbN1CzZRAzWk/vjn+ypkbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=xiaopeng.com;
	spf=pass smtp.mailfrom=xiaopeng.com;
	dkim=pass header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=r+QrKBHw;
	arc=none smtp.remote-ip=115.124.28.147
Received: from out28-147.mail.aliyun.com (out28-147.mail.aliyun.com [115.124.28.147])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05554606A31A;
	Tue, 22 Dec 2026 10:01:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05554606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=r+QrKBHw
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1797933679; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=VeeXCmTczco91YSPvTG2DBNMkZgh0y619n2S7H0ksaQ=;
	b=r+QrKBHwC4YHfylIGBV6bN9yt8jitFlnfU/y/5ypBmdCrKeiy0VlBzEvgaITY2QCdfNMGqjq0yLackB25Nr94TLUvIkb4/JJflY4oJ7nNVeVpk11TgrBW4r6goFNmaSaNai+cjnabQ1tlJdmC36w7B8jK4pyufmXLnniKP3WxBQ=
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.04436263|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_alarm|0.002428-0.000156568-0.997415;FP=13693030280377926887|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033045005058;MF=fangxy@xiaopeng.com;NM=1;PH=DS;RN=7;RT=7;SR=0;TI=SMTPD_---.kTWGPUP_1797933678;
Received: from localhost.localdomain(mailfrom:fangxy@xiaopeng.com fp:SMTPD_---.kTWGPUP_1797933678 cluster:ay29)
          by smtp.aliyun-inc.com;
          Tue, 22 Dec 2026 18:01:19 +0800
From: Fang Xieyan <fangxy@xiaopeng.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>
Cc: linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Liu Chao <liuc63@xiaopeng.com>
Subject: [PATCH 1/2] mtd: rawnand: nuvoton: reject invalid BCH error counts
Date: Tue, 22 Dec 2026 18:01:15 +0800
Message-ID: <20261222100116.76262-2-fangxy@xiaopeng.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261222100116.76262-1-fangxy@xiaopeng.com>
References: <20261222100116.76262-1-fangxy@xiaopeng.com>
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

ma35_nfi_ecc_check() takes the error count from the controller status
register, masks it with ECC_ERR_CNT_MASK (GENMASK(4, 0), so it reaches
31) and passes it to ma35_nfi_correct() unchecked:

	cnt = (status >> 2) & ECC_ERR_CNT_MASK;
	ma35_nfi_correct(chip, j * 4 + i, cnt, addr);
	maxbitflips = max_t(u32, maxbitflips, cnt);
	mtd->ecc_stats.corrected += cnt;

ma35_nfi_correct() fills temp_data[] and temp_addr[], 24 entries each,
from that count and then walks err_cnt of them, so a count above 24
reads both arrays past the end and uses uninitialized stack words as
correction offsets and values; the count is also recorded as corrected
bitflips, although the driver only supports BCH strengths of 8, 12 and
24.

Make ma35_nfi_correct() return -EBADMSG when err_cnt exceeds
chip->ecc.strength, and in ma35_nfi_ecc_check() count the page as
failed and return -EBADMSG instead of recording the bits as corrected.
The largest supported strength is 24, the size of the correction
tables, so an accepted count stays within the entries filled by the
register parsing.

Fixes: 5abb5d414d55 ("mtd: rawnand: nuvoton: add new driver for the Nuvoton MA35 SoC")
Cc: stable@vger.kernel.org
Reviewed-by: Liu Chao <liuc63@xiaopeng.com>
Signed-off-by: Fang Xieyan <fangxy@xiaopeng.com>
---
 .../nand/raw/nuvoton-ma35d1-nand-controller.c   | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/drivers/mtd/nand/raw/nuvoton-ma35d1-nand-controller.c b/drivers/mtd/nand/raw/nuvoton-ma35d1-nand-controller.c
index 1a285cd8fad6..5a4952a494e5 100644
--- a/drivers/mtd/nand/raw/nuvoton-ma35d1-nand-controller.c
+++ b/drivers/mtd/nand/raw/nuvoton-ma35d1-nand-controller.c
@@ -280,8 +280,8 @@ static int ma35_nand_hwecc_init(struct nand_chip *chip, struct ma35_nand_info *n
 }
 
 /* Correct data by BCH alrogithm */
-static void ma35_nfi_correct(struct nand_chip *chip, u8 index,
-			     u8 err_cnt, u8 *addr)
+static int ma35_nfi_correct(struct nand_chip *chip, u8 index,
+			    u8 err_cnt, u8 *addr)
 {
 	struct ma35_nand_info *nand = nand_get_controller_data(chip);
 	u32 temp_data[24], temp_addr[24];
@@ -303,9 +303,12 @@ static void ma35_nfi_correct(struct nand_chip *chip, u8 index,
 	} else {
 		dev_err(nand->dev, "Invalid BCH_TSEL = 0x%lx\n",
 			readl(nand->regs + MA35_NFI_REG_NANDCTL) & BCH_MASK);
-		return;
+		return -EINVAL;
 	}
 
+	if (err_cnt > chip->ecc.strength)
+		return -EBADMSG;
+
 	/*
 	 * got valid BCH_ECC_DATAx and parse them to temp_data[]
 	 * got the valid register number of BCH_ECC_DATAx since
@@ -382,6 +385,8 @@ static void ma35_nfi_correct(struct nand_chip *chip, u8 index,
 			writel(value, nand->regs + MA35_NFI_REG_NANDRA0 + offset - remain);
 		}
 	}
+
+	return 0;
 }
 
 static int ma35_nfi_ecc_check(struct nand_chip *chip, u8 *addr)
@@ -403,7 +408,11 @@ static int ma35_nfi_ecc_check(struct nand_chip *chip, u8 *addr)
 			if ((status & ECC_STATUS_MASK) == 0x01) {
 				/* Correctable error */
 				cnt = (status >> 2) & ECC_ERR_CNT_MASK;
-				ma35_nfi_correct(chip, j * 4 + i, cnt, addr);
+				if (ma35_nfi_correct(chip, j * 4 + i,
+						     cnt, addr)) {
+					mtd->ecc_stats.failed++;
+					return -EBADMSG;
+				}
 				maxbitflips = max_t(u32, maxbitflips, cnt);
 				mtd->ecc_stats.corrected += cnt;
 			} else {
-- 
2.50.1

