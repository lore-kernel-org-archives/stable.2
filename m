Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797933728;
	b=DA3xlBDDmpF7Uu5SrRV15K+i2bhZSsl6MgBy+Oqte1btMGrOnLKrt/b8ScArW8KwRF/w
	 NhA+Gq9ShRK1TI1DaU5m+99Z0/h20wOCyWLiFwuSUMSmX6ZTjBbSrFifLMOUu2n4sVkMM
	 7vx48/I9dpWHfj6J91SXOnokkqgXXVcBdkL0d3uajQ/mS8eHlrKUxN3bbat3jS5kIKARu
	 jJBhLtB1m51RJR26ZcQuFKKSgeljm1sf32x1xjY6fWDLdzgYKD/WNfqv7uE3lxLmEqe6w
	 JA7+3F1fnqzPZXLtQndMGO0rVfAWU6TOniCC8Fx2DW+2RM6FIeQJ0Z/YjYGfWXtiajQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797933728;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Cl7BD+sAVsRYhJuHSe8CGOhbODdqbGlT/KyTT0+q0QY=;
	b=yB1th8j3r8+SoqSQfLxgviv3V5e//A/3ygnXWiyTjiUxsrMS90zKG/znH/SQTsbKYt6w
	 69oMzF3s+mipNtoNBgS+wtG5TmnupXKghVyVfCPfz/Mtyu4r1C5iShDVCmt1X3f+8Kbuq
	 pd0opUIaTTAepMsIvOdmC81AyVYVzJailvbablFutE/bTY5iWT5Bjme3a/sSgRCQ7cCJ4
	 XJjfU53BecGae2jDA3vDTZRq/tedpdLJ+KxWUygv0QrMzwXykHlzBRoCMQR3QHddaceLX
	 tjHF6PKGV/hIMmgrLLntHWlRQwanfsVBKGIOMFsCAePFB1aHiTUglVdmVdWq0wZCVuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=xiaopeng.com;
	spf=pass smtp.mailfrom=xiaopeng.com;
	dkim=pass header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=vhplOyj6;
	arc=none smtp.remote-ip=115.124.28.173
Received: from out28-173.mail.aliyun.com (out28-173.mail.aliyun.com [115.124.28.173])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D59C5606A31A;
	Tue, 22 Dec 2026 10:02:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D59C5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=vhplOyj6
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1797933721; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=Cl7BD+sAVsRYhJuHSe8CGOhbODdqbGlT/KyTT0+q0QY=;
	b=vhplOyj62iFpwhF2T1ohYe0hOztjPiWz3ClsF4xoNJAX+5I1XhxfZbuISRAk5rhiLyOaik5n5YEPDQ+z0lwTUnjFI3NUfHE7ob12MWaHsLIdacwYTKnPDVgXmQF8hQ1JP66FN1WeoSOFj0RAIuKIvvakfCfhCbV5r3LNe85kdbU=
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.06620047|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_regular_dialog|0.00221049-0.000679208-0.99711;FP=13607479473000705223|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033045023102;MF=fangxy@xiaopeng.com;NM=1;PH=DS;RN=7;RT=7;SR=0;TI=SMTPD_---.kTdpwC-_1797933720;
Received: from localhost.localdomain(mailfrom:fangxy@xiaopeng.com fp:SMTPD_---.kTdpwC-_1797933720 cluster:ay29)
          by smtp.aliyun-inc.com;
          Tue, 22 Dec 2026 18:02:01 +0800
From: Fang Xieyan <fangxy@xiaopeng.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>
Cc: linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Lin Qiaojie <linqj@xiaopeng.com>
Subject: [PATCH] mtd: rawnand: nuvoton: only check BCH status of configured ECC steps
Date: Tue, 22 Dec 2026 18:01:59 +0800
Message-ID: <20261222100159.78793-1-fangxy@xiaopeng.com>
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

The NANDECCESx registers hold four 8-bit status fields each, one per
ECC step.  The number of registers examined (nvtnand->eccstatus) comes
from chip->ecc.steps, so a 2 KiB page with 1024-byte sectors gives
steps = 2 and a single register.  The spare status fields of the
register do not correspond to configured ECC steps.  However, the loop
examines all four fields unconditionally.

The spare fields get index 2 and 3 from j * 4 + i.  A correctable status
in one of them calls ma35_nfi_correct() with index >= chip->ecc.steps:
addr += index * chip->ecc.size points to or past the end of the page
buffer, and the parity offset lands past the OOB area, so the
correction is written out of bounds.  A non-0x01 value in a spare
field aborts the read as uncorrectable.

Stop the inner loop when j * 4 + i reaches chip->ecc.steps, so only
fields that belong to a configured ECC step are examined.

Fixes: 5abb5d414d55 ("mtd: rawnand: nuvoton: add new driver for the Nuvoton MA35 SoC")
Cc: stable@vger.kernel.org
Reviewed-by: Lin Qiaojie <linqj@xiaopeng.com>
Signed-off-by: Fang Xieyan <fangxy@xiaopeng.com>
---
 drivers/mtd/nand/raw/nuvoton-ma35d1-nand-controller.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/mtd/nand/raw/nuvoton-ma35d1-nand-controller.c b/drivers/mtd/nand/raw/nuvoton-ma35d1-nand-controller.c
index 1a285cd8fad6..b8b9314773bb 100644
--- a/drivers/mtd/nand/raw/nuvoton-ma35d1-nand-controller.c
+++ b/drivers/mtd/nand/raw/nuvoton-ma35d1-nand-controller.c
@@ -400,6 +400,9 @@ static int ma35_nfi_ecc_check(struct nand_chip *chip, u8 *addr)
 			continue;
 
 		for (i = 0; i < 4; i++) {
+			if (j * 4 + i >= chip->ecc.steps)
+				break;
+
 			if ((status & ECC_STATUS_MASK) == 0x01) {
 				/* Correctable error */
 				cnt = (status >> 2) & ECC_ERR_CNT_MASK;
-- 
2.50.1

