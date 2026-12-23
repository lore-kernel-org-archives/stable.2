Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.218
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798006185;
	b=5nxuKkf57q1V67a0db435AM/IkBYfbXIAqQxKoFec0PGIhW9+9D0nhOLdX8U6oQCnUns
	 FAv6WlQvc4qljqdXkW4aGi6R8JbjNWAWmhnO/tU3Asq2pQ5BwVUkSrKvqWlqzqygbIf7s
	 e4OL4MLr4pjsJkjyq0sp+UeVdvWKF3ht37I823qKGZ1DdtZCUgFAcBVItuqgjzfAPmveb
	 fbixoyyMxi9qypThCHZVeavU7dwVZ1a2Yi2N/7dds+2f+niRp1VGLYwq+AJtT6oW2DSNh
	 PKzPiD2vDX0rRC+jR1FlFyvFHlklubA7quwJoW+/5eOq+Xg1Cl4v1e0hLjfjl5MAQ2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798006185;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8x80d9HgMxy2QNMoXlJcon+/cTIa0jkLzIi4hf6/X78=;
	b=ZX/EWbniD/2F3OCxxm1Qjq8ePuWP4JYpGZ1wSkripI2cIUlN8chtjKm+iuLYJ6onQczc
	 Ai1hNKwgzsHNoZlhM/xRVsBXlLOWPKtD9bb8pA3LhYHXKIxHReOrCpA1L7K9fVsCnhhlj
	 d+sDnI4phFg5jOi6Hskbr0HhMvrf2GegF5wRmyWOfuXVijJZODKGmx2f7W+V+CnFyyVc1
	 j/8wonUwDdKiygxN1QhjL6vY9wmNT+hIKs9w02XkXsucaYbzkp2Rmqle37AkMa6lYMORE
	 cN/kQTXW3pyEp5Gu52KVmQHOEXIEnnSG0BdU5FTmH5wuvvq5bbFtjhlZ05vwW2JA3kA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=xiaopeng.com;
	spf=pass smtp.mailfrom=xiaopeng.com;
	dkim=pass header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b="refk/Js5";
	arc=none smtp.remote-ip=115.124.28.218
Received: from out28-218.mail.aliyun.com (out28-218.mail.aliyun.com [115.124.28.218])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B377B606A31A;
	Wed, 23 Dec 2026 06:09:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B377B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=refk/Js5
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1798006174; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=8x80d9HgMxy2QNMoXlJcon+/cTIa0jkLzIi4hf6/X78=;
	b=refk/Js53s0GjFfOBXDahx588ORiTVt0eBMVO9RvzadWTWyYnU5XjAuFXHhvs3sQTNOD0Ne29KNMvncqU4+W2NzjNPAWpsn98sHriRF4TOUXNYApqvnb3vjLzUmxnhN1ZidaNucJErS56A5qhnNEN9BmkWjXndzlxHGt0pKFaZM=
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.05487569|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_enroll_verification|0.00350752-0.00266493-0.993828;FP=12429929459316452551|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037034017;MF=fangxy@xiaopeng.com;NM=1;PH=DS;RN=7;RT=7;SR=0;TI=SMTPD_---.kUGrhgG_1798006173;
Received: from localhost.localdomain(mailfrom:fangxy@xiaopeng.com fp:SMTPD_---.kUGrhgG_1798006173 cluster:ay29)
          by smtp.aliyun-inc.com;
          Wed, 23 Dec 2026 14:09:34 +0800
From: Fang Xieyan <fangxy@xiaopeng.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>
Cc: linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Lin Qiaojie <linqj@xiaopeng.com>
Subject: [PATCH v3] mtd: rawnand: nuvoton: skip error-free and unconfigured BCH status fields
Date: Wed, 23 Dec 2026 14:09:32 +0800
Message-ID: <20261223060932.31883-1-fangxy@xiaopeng.com>
X-Mailer: git-send-email 2.50.1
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

ma35_nfi_ecc_check() only skips a NANDECCESx register when all of its
status fields are zero.  Within a non-zero register, every field that
is not 0x01 is treated as an uncorrectable error, including 0x00.
A field of 0x00 means that the corresponding ECC step is error-free.
As a result, a correctable error in one configured step is reported as
uncorrectable as soon as any other field examined in the same register
is 0x00: another error-free configured step, or an unused field when
the register holds fewer than four steps.

The inner loop always iterates over all four fields of a register,
regardless of chip->ecc.steps.  For a 2 KiB page with 1024-byte ECC
steps, chip->ecc.steps is 2 and only one register is used; the remaining
two fields do not belong to a configured step.

Skip 0x00 status fields, and stop the loop once j * 4 + i reaches
chip->ecc.steps.  Correctable errors on configured steps are then
handled without the zero fields aborting the read, while genuine
uncorrectable errors are still reported.

Fixes: 5abb5d414d55 ("mtd: rawnand: nuvoton: add new driver for the Nuvoton MA35 SoC")
Cc: stable@vger.kernel.org
Reviewed-by: Lin Qiaojie <linqj@xiaopeng.com>
Signed-off-by: Fang Xieyan <fangxy@xiaopeng.com>
---
 drivers/mtd/nand/raw/nuvoton-ma35d1-nand-controller.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/mtd/nand/raw/nuvoton-ma35d1-nand-controller.c b/drivers/mtd/nand/raw/nuvoton-ma35d1-nand-controller.c
index 1a285cd8fad6..504a7381ad9e 100644
--- a/drivers/mtd/nand/raw/nuvoton-ma35d1-nand-controller.c
+++ b/drivers/mtd/nand/raw/nuvoton-ma35d1-nand-controller.c
@@ -399,7 +399,13 @@ static int ma35_nfi_ecc_check(struct nand_chip *chip, u8 *addr)
 		if (!status)
 			continue;
 
-		for (i = 0; i < 4; i++) {
+		for (i = 0; i < 4; i++, status >>= 8) {
+			if (j * 4 + i >= chip->ecc.steps)
+				break;
+
+			if ((status & ECC_STATUS_MASK) == 0x00)
+				continue;
+
 			if ((status & ECC_STATUS_MASK) == 0x01) {
 				/* Correctable error */
 				cnt = (status >> 2) & ECC_ERR_CNT_MASK;
@@ -412,7 +418,6 @@ static int ma35_nfi_ecc_check(struct nand_chip *chip, u8 *addr)
 				dev_err(nand->dev, "uncorrectable error! 0x%4x\n", status);
 				return -EBADMSG;
 			}
-			status >>= 8;
 		}
 	}
 	return maxbitflips;
-- 
2.50.1

