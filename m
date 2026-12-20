Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797771922;
	b=ihQsPbxq34jMf2KA9jSB/Fy3szAN+9ch1Me+jfHV3EOu8eQE1HGowh9/EbzEA+uvwdnT
	 dehaf5ezZ26gOTWMP7/skNahT1Iuq+SKaJrQ3HqCC47F5pR87GHyjdjhY8vRjpAyazodg
	 4gXa4A1IcSzkbWODPuHREr+GINtONEY6+uZEszGgDbGNtS7hrUI5QGipcPjQsgKPsTaA/
	 Sro4q3LenV6rt7AVcwJWIMdelV5Pv5OfCTI97j4Puw+OMJa1GNsfnextCNSmYRu0FzsOR
	 F9XiMemJWCCBdqjkFJtq5sl4PnPjRoRulGrq/eik25/jia0kBF14O31i/er0uxmJD7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797771922;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=1QgHekFa2i7IO0BynrawIIcdslcdfDQehrjMSRG3la0=;
	b=fYt5rKqVtmPEkWsSzOaU6G6FEYqmda4ipvklDZaurjunD2uIxEeIv6E22AW6GLC9lQ9S
	 qgt9u3BxPtazNqNgW+9y5EAGrm4CYYZ8LfkWAL7n+XKA++flCdFpCbPpkmq1HkL+gri4/
	 ZUL1EOCIkJCNmJmplunQqhlBTS8qWRRKZqKMj4WxMj9Z3eyHueEXA9CXPjpzHUfmPujjt
	 BbDYrHjiqjwgrXI97X1vypol9ZeVAAgQeJCUhnoV0Cob3nb6wMiXVNVsa81NMoHelBBLj
	 mPqej+rutg4Ym4LbHyEiXG5ydr00kP4ANBytGyFNMi0RZ1TX+drLh0CGAE0b2pA0VHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Up+lZ0Ni;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF7A9606A32F;
	Sun, 20 Dec 2026 13:05:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF7A9606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Up+lZ0Ni
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=1Q
	gHekFa2i7IO0BynrawIIcdslcdfDQehrjMSRG3la0=; b=Up+lZ0NiPnQAIxr8wU
	s2uJ7VAHP7mnr9C9c6r1LaUwbW7KHmQK7w1cytaw/Fwgc4D77rKuasxVM9WelOxB
	Gz1MvmTPpMcwYgzARphyH7BAhsRiDWI1svZMshMTj8AorvzNOlYUhXqAOADRqwKb
	cmw+6lzcAb/hi9PTWMgAaL8f8=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzsmtp1 (Coremail) with SMTP id PCgvCgAXYHFX0idrH2pKLg--.21171S2;
	Sun, 20 Dec 2026 21:04:23 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>
Cc: linux-mtd@lists.infradead.org,
	stable@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] mtd: rawnand: toshiba: handle NV-DDR in BENAND ECC status read
Date: Sun, 20 Dec 2026 21:04:22 +0800
Message-ID: <20261220130422.209542-1-zihengw03@163.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261220093324.183232-1-zihengw03@163.com>
References: <20261220093324.183232-1-zihengw03@163.com>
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
X-CM-TRANSID:PCgvCgAXYHFX0idrH2pKLg--.21171S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxur1ktr4UAw4fXFyUJFWDJwb_yoWrtrWfp3
	yYkayakr1UXryfZr18Aa1rKry3uan5ArW7Cr93W3sxu3Z8Gr45Z3sxZry2v3WUCrZrJryU
	Wa4Iga4jgFsrC3JanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UBuWJUUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7Rpvv2sn0lo74wAA37

toshiba_nand_benand_read_eccstatus_op() passes
PSEC_TO_NSEC(sdr->tADL_min) without checking the return value of
nand_get_sdr_timings(). That helper returns ERR_PTR(-EINVAL) when the
configured interface is not SDR. Because nand_choose_best_nvddr_timings()
also tries NV-DDR mode 0 for non-ONFI devices on controllers that accept
it, a BENAND ECC status read on an NV-DDR interface dereferences an
ERR_PTR.

In addition, 8-bit status reads with force_8bit receive every byte
twice in NV-DDR mode (once per clock edge). Without doubling the read
length into a temporary buffer and keeping every even byte,
ecc_status[] only captures the first half of the sectors duplicated,
so toshiba_nand_benand_eccstatus() double-counts bitflips for the first
half of the page and silently misses ECC status (including uncorrectable
errors) for the second half.

Use NAND_COMMON_TIMING_NS(conf, tADL_min) so both SDR and NV-DDR
interface configurations supply tADL_min. Guard chip->ecc.steps against
TOSHIBA_NAND_MAX_ECC_STEPS (returning -EOPNOTSUPP), and when
nand_interface_is_nvddr(conf) is true, read 2 * chip->ecc.steps bytes
into a temporary buffer and copy every even byte back into ecc_status[]
on success, matching nand_status_op(), nand_get_features_op(), and
nand_readid_op() in nand_base.c.

Fixes: a9ecc8c814e9 ("mtd: rawnand: Choose the best timings, NV-DDR included")
Cc: stable@vger.kernel.org
Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
Changes in v2:
- Point Fixes: to a9ecc8c814e9 ("mtd: rawnand: Choose the best timings,
  NV-DDR included") instead of fca88925d769, because only SDR existed
  at fca88925d769 and older stable trees lack NAND_COMMON_TIMING_NS()
  from d7a773e8812b.
- Handle NV-DDR double-byte 8-bit status reads in
  toshiba_nand_benand_read_eccstatus_op() using a temporary 2x buffer
  and copying even bytes back into ecc_status[], and guard
  chip->ecc.steps against TOSHIBA_NAND_MAX_ECC_STEPS.
- v1: https://lore.kernel.org/r/20261220093324.183232-1-zihengw03@163.com

Found by LLM-assisted static analysis. Compile-tested on x86_64 (W=1).
Not tested on real BENAND hardware; runtime-tested in QEMU (x86_64,
KASAN + lockdep) with a temporary in-module selftest calling
toshiba_nand_benand_eccstatus() against a mock ->exec_op() that models
NV-DDR double-clock-edge byte duplication (each status byte emitted
twice):
- v1 on NV-DDR 4-sector [1, 2, 3, 0x0F]: read len=4, returned
  max_bitflips=2, corrected=6, failed=0 (silently missed 0x0F).
- v2 passed all 5 cases with zero KASAN or lockdep reports:
  NV-DDR 4-sector (len=8, max=3, corrected=6, failed=1, delay_ns=400),
  NV-DDR 8-sector (len=16, max=6, corrected=21, failed=1),
  SDR 4-sector (len=4, max=3, corrected=6, failed=1, delay_ns=400),
  NV-DDR -EIO fallback to nand_status_op(), and
  ecc.steps=9 (-EOPNOTSUPP) fallback to nand_status_op().

 drivers/mtd/nand/raw/nand_toshiba.c | 26 ++++++++++++++++++++++----
 1 file changed, 22 insertions(+), 4 deletions(-)

diff --git a/drivers/mtd/nand/raw/nand_toshiba.c b/drivers/mtd/nand/raw/nand_toshiba.c
index 32062b26a1f6..8519003032be 100644
--- a/drivers/mtd/nand/raw/nand_toshiba.c
+++ b/drivers/mtd/nand/raw/nand_toshiba.c
@@ -32,16 +32,34 @@ static int toshiba_nand_benand_read_eccstatus_op(struct nand_chip *chip,
 	u8 *ecc_status = buf;
 
 	if (nand_has_exec_op(chip)) {
-		const struct nand_sdr_timings *sdr =
-			nand_get_sdr_timings(nand_get_interface_config(chip));
+		const struct nand_interface_config *conf =
+			nand_get_interface_config(chip);
+		u8 ddrbuf[TOSHIBA_NAND_MAX_ECC_STEPS * 2];
 		struct nand_op_instr instrs[] = {
 			NAND_OP_CMD(TOSHIBA_NAND_CMD_ECC_STATUS_READ,
-				    PSEC_TO_NSEC(sdr->tADL_min)),
+				    NAND_COMMON_TIMING_NS(conf, tADL_min)),
 			NAND_OP_8BIT_DATA_IN(chip->ecc.steps, ecc_status, 0),
 		};
 		struct nand_operation op = NAND_OPERATION(chip->cur_cs, instrs);
+		unsigned int i;
+		int ret;
+
+		if (chip->ecc.steps > TOSHIBA_NAND_MAX_ECC_STEPS)
+			return -EOPNOTSUPP;
+
+		/* ECC status bytes are received twice in NV-DDR mode */
+		if (nand_interface_is_nvddr(conf)) {
+			instrs[1].ctx.data.len *= 2;
+			instrs[1].ctx.data.buf.in = ddrbuf;
+		}
+
+		ret = nand_exec_op(chip, &op);
+		if (!ret && nand_interface_is_nvddr(conf)) {
+			for (i = 0; i < chip->ecc.steps; i++)
+				ecc_status[i] = ddrbuf[i * 2];
+		}
 
-		return nand_exec_op(chip, &op);
+		return ret;
 	}
 
 	return -ENOTSUPP;
-- 
2.43.0

base-commit: 97d73c8251226cf27cc6656b4c542869bb8c69fa

