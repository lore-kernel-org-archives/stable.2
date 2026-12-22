Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.74
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797933689;
	b=MvccSJ9VqcKQsMPfAxErjQiyF9x+9hRoIJ01OUAiMzxYmT2LIksK2Kem9AMZ/lEth7tB
	 xZ1izlc0edEVYpohC2/pDRovw6i612SAzJW0cL1+3eR2aMXlX0jcYzZJldPGT1sYgAA+r
	 qGqXZ9XGbj0mcEokTmoao7lC5si0h9wdAqHgL2+yMBE3Ip8TvEQQcwjrlnDUHxOLdsAej
	 Ek9hBlWPiMf2o8C9nbz3drH4zrGWx4SNMUY12x7/roo2pwPFMAqCMxWOW5JzvIEN7IYBE
	 gCuo4KjcjV2obZZUaPrDgAffVJos/mWzTO7ydIsldUe4IV9Spa1Qm7VTC4RFtDOWc5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797933689;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=218i03rmUEg5epxDuDVKGOJKTDjTh+Nd/AlwaBDG+gg=;
	b=Vcy1nIvM8qMlfZIRmW3LPtkI9Htphj6e221KEaN0OCASNGu3K91vJRg2h3YD/tja6XlW
	 eMblnCZyZKaZcBeDgIbDEHcHv9WZCo1Q7rCiNUI2JFQEojKO61yOz4qhL/Wfq8w7/hO7Q
	 uLXDsKPQcO70A694VVNC57WPidGdxjqZb7huKBJ4xpg89BPcbpnJeQnSkf5Ma2hxztwEt
	 +2Ar6zYAuYrHkJ7kIBkZeQfWJX3EaS9PG/rQ2EZrrpM79qIFrb7JJPwYn9KQ8/3so4plY
	 WFwRO0gCT+xCU+SjfI/gceeJq9F+QvaYPyAE/DJO9aJZ4KJ3f3ZKqIkAteJHo0TWydQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=xiaopeng.com;
	spf=pass smtp.mailfrom=xiaopeng.com;
	dkim=pass header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=ggq1j7hn;
	arc=none smtp.remote-ip=115.124.28.74
Received: from out28-74.mail.aliyun.com (out28-74.mail.aliyun.com [115.124.28.74])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A981E606A33D;
	Tue, 22 Dec 2026 10:01:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A981E606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=ggq1j7hn
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1797933680; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=218i03rmUEg5epxDuDVKGOJKTDjTh+Nd/AlwaBDG+gg=;
	b=ggq1j7hnlYDwL/7kdwjV7O4ckj7KQo6Lcfxpsukl8k7esAkJM7V17Fi9qfs2xrWfLF0DXIxw194zK76yVNdiC8eBoC9R8dCrtDtRv+GTxkwaDK9Wg308Naj20a2GH16OKcvtIU0mhEkdFqPv9/3duxuBgBZZHFN/dtT5T3oc2lQ=
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.04436344|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_alarm|0.00435553-6.99049e-05-0.995575;FP=18326245828818175203|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037034017;MF=fangxy@xiaopeng.com;NM=1;PH=DS;RN=7;RT=7;SR=0;TI=SMTPD_---.kTWGPV4_1797933679;
Received: from localhost.localdomain(mailfrom:fangxy@xiaopeng.com fp:SMTPD_---.kTWGPV4_1797933679 cluster:ay29)
          by smtp.aliyun-inc.com;
          Tue, 22 Dec 2026 18:01:20 +0800
From: Fang Xieyan <fangxy@xiaopeng.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>
Cc: linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Liu Chao <liuc63@xiaopeng.com>
Subject: [PATCH 2/2] mtd: rawnand: nuvoton: reject invalid BCH error addresses
Date: Tue, 22 Dec 2026 18:01:16 +0800
Message-ID: <20261222100116.76262-3-fangxy@xiaopeng.com>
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

ma35_nfi_correct() takes the error byte address straight from the
controller (NANDECCEAx & 0x07ff, up to 2047) and only classifies it by
position.  An address in the padding between the three redundancy bytes
and the parity code, or at or past ecc.size + padding_len, is not a
byte of the codeword, yet the code still folds it into the parity
offset below:

        corrected_index -= (chip->ecc.size + padding_len - parity_len);

        offset = (readl(nand->regs + MA35_NFI_REG_NANDRACTL) & 0x1ff) -
                (parity_len * chip->ecc.steps) +
                (parity_len * index) + corrected_index;

The subtraction underflows for an address in the padding gap.  For BCH
T12 (512-byte field, padding_len 32, parity_len 23), address 515
makes corrected_index wrap to 0xfffffffa.  The subsequent offset
calculation can then wrap to an unrelated OOB offset, causing the
read-modify-write to corrupt a byte outside this field's parity area.

An address past the codeword end remains large: with BCH T8, four
steps and a 64-byte OOB area, address 0x7ff gives offset 0x61f,
past the 0x600 bytes available after NANDRA0 in the 0x1000-byte
register window.

Check all the addresses of the step before applying any correction,
and return -EBADMSG for such an address, so no bit is corrected with a
bogus offset and the read is reported as failed.  Also correct the
comment in the same branch: the last parity code is at field size +
padding size - 1, not at field size + padding size.

Fixes: 5abb5d414d55 ("mtd: rawnand: nuvoton: add new driver for the Nuvoton MA35 SoC")
Cc: stable@vger.kernel.org
Reviewed-by: Liu Chao <liuc63@xiaopeng.com>
Signed-off-by: Fang Xieyan <fangxy@xiaopeng.com>
---
 .../mtd/nand/raw/nuvoton-ma35d1-nand-controller.c  | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/drivers/mtd/nand/raw/nuvoton-ma35d1-nand-controller.c b/drivers/mtd/nand/raw/nuvoton-ma35d1-nand-controller.c
index 5a4952a494e5..91628fb20ac0 100644
--- a/drivers/mtd/nand/raw/nuvoton-ma35d1-nand-controller.c
+++ b/drivers/mtd/nand/raw/nuvoton-ma35d1-nand-controller.c
@@ -343,6 +343,17 @@ static int ma35_nfi_correct(struct nand_chip *chip, u8 index,
 	/* pointer to begin address of field that with data error */
 	addr += index * chip->ecc.size;
 
+	/* validate all error byte addresses before correcting */
+	for (i = 0; i < err_cnt; i++) {
+		u32 corrected_index = temp_addr[i];
+
+		if (corrected_index >= chip->ecc.size + padding_len)
+			return -EBADMSG;
+		if (corrected_index >= chip->ecc.size + 3 &&
+		    corrected_index < chip->ecc.size + padding_len - parity_len)
+			return -EBADMSG;
+	}
+
 	/* correct each error bytes */
 	for (i = 0; i < err_cnt; i++) {
 		u32 corrected_index = temp_addr[i];
@@ -363,7 +374,8 @@ static int ma35_nfi_correct(struct nand_chip *chip, u8 index,
 			 * for wrong parity code in redundancy area
 			 * ERR_ADDRx = [data in field] + [3 bytes] + [xx] + [parity code]
 			 *                               |<--     padding bytes      -->|
-			 * The ERR_ADDRx for last parity code always = field size + padding size.
+			 * The ERR_ADDRx for the last parity code always =
+			 * field size + padding size - 1.
 			 * The first parity code = field size + padding size - parity code length.
 			 * For example, for BCH T12, the first parity code = 512 + 32 - 23 = 521.
 			 * That is, error byte address offset within field is
-- 
2.50.1

