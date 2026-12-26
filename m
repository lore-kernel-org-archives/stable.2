Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798294834;
	b=LJd1pmMe/DEFYdRhTNFZEHq6GdBsNL56XMGvfLH1hUnCpiFYKIEikGySuHnogOFw2sxE
	 rUA7UBhqrY2e/0fFjNa4baWJeefYzlg8gpBkzrYIt9e0cwVMsdg7jz9Vzi+jk6n5q7+8+
	 +cb89M1k1axJayLnQsM7Lj02PVWVWWHgfZlquTe5915T9PG+xVpHVD8dkyC8bewqQ0gNK
	 vrhX4hCeOxJBmoE8lxJH8M0JLX2JcoycHZgcSVeTjiKJyiEXA6ZGQDB0gD5woHLS8+r4C
	 rXP+gMYquV5JGK06EHMo7RZjmnb8uskMHqUWknD/t0iV7ltLKlsuT7/r5vuAKUHeB6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798294834;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=dzmaFwH8CBFsHnARy1FwLOO52heoJhAUl/gekKw7juE=;
	b=tYQ46RTuM79dDwX6/KidSU8IQMpMAoFQ0wFgZz2roegl7INecsAKXJmFZ7eVSxFH+w1t
	 CiTW65uv1ew7h52HomXu8Gejwd5f27fCMARxNCNxaygPtNQRFeWeo6WFgB9PM+yO7r51h
	 WZ40k22tqL5QzDlf8KTQmOFu3AhAvbUw4MYh97M2gcF49k3QjYi8rhukhYzRszEyVDJqm
	 NoJEC1LHoK3xi43SsqNv7Gmw8qkkOecvSL+ZypVZXwh588wZEbIiB0HxQaQE8gzYMBnPH
	 4Cub8kN6N3/D3YMhCtpjkGoOalu1MZZj/dcU8mqiSJwhbc6NLHIM2gh5tenXxvu4AqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=fhs8TLSP;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 543DE606A31A;
	Sat, 26 Dec 2026 14:20:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 543DE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=fhs8TLSP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=dz
	maFwH8CBFsHnARy1FwLOO52heoJhAUl/gekKw7juE=; b=fhs8TLSPtbkon+uX5T
	AZexs0xrsX9BiuEx7Z+0JxXX/Gr+HMERHbL2mnwJHLqY+Mc/TwBRiM4ED/xo0Yfx
	z1VJE79bqjz/30jEI0L7ShZ+yeRWbqa8ntoeAv5JHLYYWdpIcDuChl9jNJ1uKEuK
	IUC+kY3qAfoNKmuMeTAoDHziQ=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzga-smtp-mtada-g1-3 (Coremail) with SMTP id _____wDnL2j2zC9rPxa6RA--.21245S2;
	Sat, 26 Dec 2026 22:19:36 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>
Cc: linux-mtd@lists.infradead.org,
	stable@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v6] mtd: rawnand: toshiba: handle NV-DDR in BENAND ECC status read
Date: Sat, 26 Dec 2026 22:19:32 +0800
Message-ID: <20261226141932.1202753-1-zihengw03@163.com>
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
X-CM-TRANSID:_____wDnL2j2zC9rPxa6RA--.21245S2
X-Coremail-Antispam: 1Uf129KBjvJXoW3Jw4DKr17tF18uF18uw4DArb_yoWDJFWkpF
	WUKa13Gr1UGF4SvF1DAa1rCry3J3Z5JrW5Wr95u34Uu3ZxGryj9r1Fk34IvF1UCrZxAr15
	ZFWjgasIgF1DA3JanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UQXoxUUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7RkYaGsvzPkT-gAA3Y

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
interface configurations supply tADL_min. In toshiba_nand_benand_init(),
validate once that mtd->writesize is a non-zero multiple of 512 bytes
and at most TOSHIBA_NAND_MAX_ECC_STEPS * 512, then pre-allocate a
2 * TOSHIBA_NAND_MAX_ECC_STEPS (16-byte) DMA-safe heap buffer via
kcalloc(), store it in manufacturer private data, and free it in a new
toshiba_nand_cleanup() callback. Reuse that buffer (serialized by
chip->lock via nand_get_device()) for both SDR and NV-DDR status reads
instead of passing a stack buffer, allocating on the page-read I/O path
(where GFP_KERNEL direct reclaim could deadlock under chip->lock,
chip->controller->lock, or filesystem locks such as JFFS2 f->sem), or
re-checking bounds on every status read.

Found by LLM-assisted static analysis. Compile-tested on x86_64 (W=1);
runtime-tested in QEMU (KASAN + lockdep) with a mock ->exec_op()
selftest; not tested on real BENAND hardware.

Fixes: a9ecc8c814e9 ("mtd: rawnand: Choose the best timings, NV-DDR included")
Cc: stable@vger.kernel.org
Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
Changes in v6:
- Validate mtd->writesize once in toshiba_nand_benand_init() (non-zero
  multiple of 512 bytes and at most TOSHIBA_NAND_MAX_ECC_STEPS * 512)
  instead of dropping the bounds check entirely, addressing comments
  from Miquel Raynal and Sashiko AI review.
- Leave toshiba_nand_benand_read_eccstatus_op() and the 16-byte
  kcalloc() unchanged from v5.
- v5: https://lore.kernel.org/r/20261224095619.262635-1-zihengw03@163.com

Changes in v5:
- Remove the redundant !status_buf and chip->ecc.steps range checks in
  toshiba_nand_benand_read_eccstatus_op(), as requested by Miquel
  Raynal, and initialize len directly for NAND_OP_8BIT_DATA_IN().
- v4: https://lore.kernel.org/r/20261223070729.105593-1-zihengw03@163.com

Changes in v4:
- Remove the per-read kcalloc(..., GFP_KERNEL) / kfree() from
  toshiba_nand_benand_read_eccstatus_op() to avoid direct-reclaim
  deadlocks under chip->lock, chip->controller->lock, and filesystem
  locks (e.g., JFFS2 f->sem) as well as per-page slab churn and
  -ENOMEM fallbacks, as requested by Miquel Raynal and Sashiko AI
  review.
- Pre-allocate a 2 * TOSHIBA_NAND_MAX_ECC_STEPS (16-byte) heap buffer
  once in toshiba_nand_benand_init() via nand_set_manufacturer_data(),
  free it in toshiba_nand_cleanup(), and reuse it for both SDR and
  NV-DDR reads.
- Propagate -ENOMEM from toshiba_nand_benand_init() through
  toshiba_nand_init().
- v3: https://lore.kernel.org/r/20261221074024.318639-1-zihengw03@163.com

Changes in v3:
- Avoid placing the NV-DDR bounce buffer on the stack because
  cadence-nand-controller checks virt_addr_valid() without
  !object_is_on_stack() and can DMA-map an 8-byte status read on
  kernels without CONFIG_VMAP_STACK.
- v2: https://lore.kernel.org/r/20261220130422.209542-1-zihengw03@163.com

Changes in v2:
- Point Fixes: to a9ecc8c814e9 ("mtd: rawnand: Choose the best timings,
  NV-DDR included") instead of fca88925d769, because only SDR existed
  at fca88925d769 and older stable trees lack NAND_COMMON_TIMING_NS()
  from d7a773e8812b.
- Handle NV-DDR double-byte 8-bit status reads in
  toshiba_nand_benand_read_eccstatus_op() using a temporary 2x buffer
  and copying even bytes back into ecc_status[].
- v1: https://lore.kernel.org/r/20261220093324.183232-1-zihengw03@163.com

QEMU (x86_64, KASAN + lockdep) runtime selftest details (temporary
built-in late_initcall selftest calling toshiba_nand_benand_init(),
setting chip->ecc.steps = mtd->writesize / chip->ecc.size to mirror
nand_scan_tail(), then calling toshiba_nand_benand_eccstatus() and
toshiba_nand_cleanup() against a mock ->exec_op() modeling NV-DDR
double-clock-edge byte duplication and verifying !ZERO_OR_NULL_PTR(out)
&& !object_is_on_stack(out) && virt_addr_valid(out) on 0x7A ECC
status-read transfers). All 9 cases passed with zero KASAN or lockdep
reports:
- Rejection of writesize=8192 (steps=16 > 8), 256 (steps=0), and 768
  (non-512 multiple): returns -EINVAL, leaves priv NULL
- NV-DDR 4-sector (writesize=2048 -> ecc.steps=4, len=8, dma_safe=1,
  max=3, corrected=6, failed=1, delay_ns=400)
- NV-DDR 8-sector (writesize=4096 -> ecc.steps=8, len=16, dma_safe=1,
  max=6, corrected=21, failed=1)
- SDR 4-sector (writesize=2048 -> ecc.steps=4, len=4, dma_safe=1,
  max=3, corrected=6, failed=1, delay_ns=400)
- SDR 8-sector (writesize=4096 -> ecc.steps=8, len=8, dma_safe=1,
  max=6, corrected=21, failed=1)
- NV-DDR -EIO error path (fallback to nand_status_op(), ret=0, fb=1)
- Cleanup clears priv and second cleanup is idempotent (priv_null=1)

 drivers/mtd/nand/raw/nand_toshiba.c | 61 +++++++++++++++++++++++++++++++------
 1 file changed, 52 insertions(+), 9 deletions(-)

diff --git a/drivers/mtd/nand/raw/nand_toshiba.c b/drivers/mtd/nand/raw/nand_toshiba.c
index 32062b26a..3f1f7625f 100644
--- a/drivers/mtd/nand/raw/nand_toshiba.c
+++ b/drivers/mtd/nand/raw/nand_toshiba.c
@@ -6,6 +6,8 @@
  * Author: Boris Brezillon <boris.brezillon@free-electrons.com>
  */
 
+#include <linux/slab.h>
+
 #include "internals.h"
 
 /* Bit for detecting BENAND */
@@ -29,19 +31,35 @@
 static int toshiba_nand_benand_read_eccstatus_op(struct nand_chip *chip,
 						 u8 *buf)
 {
-	u8 *ecc_status = buf;
+	u8 *status_buf = nand_get_manufacturer_data(chip);
 
 	if (nand_has_exec_op(chip)) {
-		const struct nand_sdr_timings *sdr =
-			nand_get_sdr_timings(nand_get_interface_config(chip));
+		const struct nand_interface_config *conf =
+			nand_get_interface_config(chip);
+		bool nvddr = nand_interface_is_nvddr(conf);
+		/* ECC status bytes are received twice in NV-DDR mode */
+		unsigned int len = nvddr ? chip->ecc.steps * 2 :
+					   chip->ecc.steps;
 		struct nand_op_instr instrs[] = {
 			NAND_OP_CMD(TOSHIBA_NAND_CMD_ECC_STATUS_READ,
-				    PSEC_TO_NSEC(sdr->tADL_min)),
-			NAND_OP_8BIT_DATA_IN(chip->ecc.steps, ecc_status, 0),
+				    NAND_COMMON_TIMING_NS(conf, tADL_min)),
+			NAND_OP_8BIT_DATA_IN(len, status_buf, 0),
 		};
 		struct nand_operation op = NAND_OPERATION(chip->cur_cs, instrs);
+		int i, ret;
+
+		ret = nand_exec_op(chip, &op);
+		if (ret)
+			return ret;
+
+		if (nvddr) {
+			for (i = 0; i < chip->ecc.steps; i++)
+				buf[i] = status_buf[i * 2];
+		} else {
+			memcpy(buf, status_buf, chip->ecc.steps);
+		}
 
-		return nand_exec_op(chip, &op);
+		return 0;
 	}
 
 	return -ENOTSUPP;
@@ -119,9 +137,20 @@ toshiba_nand_read_subpage_benand(struct nand_chip *chip, uint32_t data_offs,
 	return toshiba_nand_benand_eccstatus(chip);
 }
 
-static void toshiba_nand_benand_init(struct nand_chip *chip)
+static int toshiba_nand_benand_init(struct nand_chip *chip)
 {
 	struct mtd_info *mtd = nand_to_mtd(chip);
+	u8 *ecc_status_buf;
+
+	if (!mtd->writesize || mtd->writesize % 512 ||
+	    mtd->writesize > TOSHIBA_NAND_MAX_ECC_STEPS * 512)
+		return -EINVAL;
+
+	ecc_status_buf = kcalloc(2, TOSHIBA_NAND_MAX_ECC_STEPS, GFP_KERNEL);
+	if (!ecc_status_buf)
+		return -ENOMEM;
+
+	nand_set_manufacturer_data(chip, ecc_status_buf);
 
 	/*
 	 * On BENAND, the entire OOB region can be used by the MTD user.
@@ -141,6 +170,8 @@ static void toshiba_nand_benand_init(struct nand_chip *chip)
 	chip->options |= NAND_SUBPAGE_READ;
 
 	mtd_set_ooblayout(mtd, nand_get_large_page_ooblayout());
+
+	return 0;
 }
 
 static void toshiba_nand_decode_id(struct nand_chip *chip)
@@ -273,14 +304,19 @@ static int th58nvg2s3hbai4_init(struct nand_chip *chip)
 
 static int toshiba_nand_init(struct nand_chip *chip)
 {
+	int ret;
+
 	if (nand_is_slc(chip))
 		chip->options |= NAND_BBM_FIRSTPAGE | NAND_BBM_SECONDPAGE;
 
 	/* Check that chip is BENAND and ECC mode is on-die */
 	if (nand_is_slc(chip) &&
 	    chip->ecc.engine_type == NAND_ECC_ENGINE_TYPE_ON_DIE &&
-	    chip->id.data[4] & TOSHIBA_NAND_ID4_IS_BENAND)
-		toshiba_nand_benand_init(chip);
+	    chip->id.data[4] & TOSHIBA_NAND_ID4_IS_BENAND) {
+		ret = toshiba_nand_benand_init(chip);
+		if (ret)
+			return ret;
+	}
 
 	if (!strcmp("TC58TEG5DCLTA00", chip->parameters.model))
 		tc58teg5dclta00_init(chip);
@@ -298,7 +334,14 @@ static int toshiba_nand_init(struct nand_chip *chip)
 	return 0;
 }
 
+static void toshiba_nand_cleanup(struct nand_chip *chip)
+{
+	kfree(nand_get_manufacturer_data(chip));
+	nand_set_manufacturer_data(chip, NULL);
+}
+
 const struct nand_manufacturer_ops toshiba_nand_manuf_ops = {
 	.detect = toshiba_nand_decode_id,
 	.init = toshiba_nand_init,
+	.cleanup = toshiba_nand_cleanup,
 };

base-commit: 97d73c8251226cf27cc6656b4c542869bb8c69fa
-- 
2.43.0

