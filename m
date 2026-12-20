Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797759251;
	b=ISuEiUjYojjyJpvktTCJ6qq45GerR000vFBLOr/FmQk6RMyvdFgJPzxL+5W0cn4NIOm1
	 7IXmYKwz9Fsws/34wK08wyCsTKWjsttf4dQZkWa26fawFZFE1Dp8uJZmnwIGdYujPh+X1
	 ZI1se7620NDjgYUNPSaqZMBAZxIEAa2sTkhwhpAoWtXTz8Xey0kiFTL/ZknDNEOgaGOM5
	 ooiXuwb8RLU9focGKYKimqlCqqKhnRIove/EQFNkL1eH7iwgxnV/fpv5D5frzyX/5STPY
	 yMn8Tl9GZsPJWoqVGoK2D+0s2YCNWWkm+cFECRh1r/LSeuwOJp1y0L332VCtgS9K3Pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797759251;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=EncDC2satpcTlYBN0EgXOCl3DRZ8KTNXs7u71nQQ46M=;
	b=r3Dk9IpBVnKdKCMi3PkfEhZ2CdsB4eMvdbJNSovyeSLA0v6bJxUiB1QbbYLopJG31LWd
	 kQzAlI6lcm/nOkf3CM4cXqUNOL4flPm/B6yF+ALJ4sGrnf2yjbNk3o8FQLPkFeSLzjlwC
	 j+ShIY3RdoIMXRYssA9FJAlEdGNWDKJyJ1oX+d2CCSuD8G3PkAMVF1yiIj24mXn0io3Au
	 GO02o6MkZMnXldoAnPaW9g/4qBe6mI+bA3JLnwH8gp+254dygJsnEoBv0GJLdBHHHW8c+
	 LjEn+oo7vnn6UuXXjrTLCDWmkCq7gIMS/s2FK25Wji/7jFAYs8hgWOxtfVwGXO3Y0rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=qfHIC1OD;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C28A606A690;
	Sun, 20 Dec 2026 09:34:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C28A606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=qfHIC1OD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=En
	cDC2satpcTlYBN0EgXOCl3DRZ8KTNXs7u71nQQ46M=; b=qfHIC1ODDcPP/TEG4v
	Y7mlNZHo1FE/OVRjoN/xyvQaErM0Z588wIVdSIdbAHqa3K090czKotv9Qq+IYaOX
	axJEbbBtuGGqJRlfnig6Evj1v3tdY8Ebr0MZO7H8PgUKbC128tGZZYQ8e1H1VOmA
	lnazuvGH2XZyLDw06+gO8uPrA=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzga-smtp-mtada-g0-2 (Coremail) with SMTP id _____wDHpCHkoCdrvbUhQA--.44954S2;
	Sun, 20 Dec 2026 17:33:25 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>
Cc: linux-mtd@lists.infradead.org,
	stable@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] mtd: rawnand: toshiba: use NAND_COMMON_TIMING_NS() for BENAND ECC status
Date: Sun, 20 Dec 2026 17:33:24 +0800
Message-ID: <20261220093324.183232-1-zihengw03@163.com>
X-Mailer: git-send-email 2.43.0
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
X-CM-TRANSID:_____wDHpCHkoCdrvbUhQA--.44954S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7KrWrJw1UCFW8KFWDGw43Awb_yoW8KF4kpa
	yjkay7Gr45GFWrAr1Duay8ury3W3Z5GrWYkryrZ34fuFnxXFyYvw1Yq342yF15C3yxZr13
	WFy0ga4jq3WUA3JanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07Um-ewUUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7gUGVmsnoOV+5gAA3q

toshiba_nand_benand_read_eccstatus_op() passes
PSEC_TO_NSEC(sdr->tADL_min) without checking the return value of
nand_get_sdr_timings(). That helper returns ERR_PTR(-EINVAL) when the
configured interface is not SDR. Because nand_choose_best_nvddr_timings()
also tries NV-DDR mode 0 for non-ONFI devices on controllers that accept
it, a BENAND ECC status read on an NV-DDR interface dereferences an
ERR_PTR.

Use NAND_COMMON_TIMING_NS(conf, tADL_min) instead, matching nand_base.c,
so both SDR and NV-DDR interface configurations supply tADL_min safely
without falling back to a regular status read.

Fixes: fca88925d769 ("mtd: rawnand: toshiba: Support reading the number of bitflips for BENAND (Built-in ECC NAND)")
Cc: stable@vger.kernel.org
Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
Found by LLM-assisted static analysis. Compile-tested on x86_64 (W=1).
Not tested on real BENAND hardware; runtime-tested in QEMU (x86_64,
KASAN + lockdep) with a temporary in-module selftest calling
toshiba_nand_benand_read_eccstatus_op() on both NAND_NVDDR_IFACE and
NAND_SDR_IFACE: unpatched crashed with a KASAN null-ptr-deref/GPF on
NV-DDR; patched succeeded on both interfaces with delay_ns=400 and
zero KASAN or lockdep reports.

 drivers/mtd/nand/raw/nand_toshiba.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/mtd/nand/raw/nand_toshiba.c b/drivers/mtd/nand/raw/nand_toshiba.c
index 32062b26a..0a470218c 100644
--- a/drivers/mtd/nand/raw/nand_toshiba.c
+++ b/drivers/mtd/nand/raw/nand_toshiba.c
@@ -32,11 +32,11 @@ static int toshiba_nand_benand_read_eccstatus_op(struct nand_chip *chip,
 	u8 *ecc_status = buf;
 
 	if (nand_has_exec_op(chip)) {
-		const struct nand_sdr_timings *sdr =
-			nand_get_sdr_timings(nand_get_interface_config(chip));
+		const struct nand_interface_config *conf =
+			nand_get_interface_config(chip);
 		struct nand_op_instr instrs[] = {
 			NAND_OP_CMD(TOSHIBA_NAND_CMD_ECC_STATUS_READ,
-				    PSEC_TO_NSEC(sdr->tADL_min)),
+				    NAND_COMMON_TIMING_NS(conf, tADL_min)),
 			NAND_OP_8BIT_DATA_IN(chip->ecc.steps, ecc_status, 0),
 		};
 		struct nand_operation op = NAND_OPERATION(chip->cur_cs, instrs);
-- 
2.43.0

base-commit: 97d73c8251226cf27cc6656b4c542869bb8c69fa

