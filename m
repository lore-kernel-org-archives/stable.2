Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796532087;
	b=sUhL9wGc5C3bDh+dWJyWd8Z0CntXOMm5xaHiPm+3uAlxOZrILHvyRgdMZX4Y0p4DDvKC
	 SSZaMP8DT6/HBmWgkr+SaCVt4PKGnzoAv9gNeChlni3+3Z2JBtUtKt6yMd7RRsRCdH+UG
	 /GDOvRN0zQKXRQs8qnY5LBf/q2oOezYQgdOYl/KeqRdqNbGtzPjsLqkj/5jZTI97yTsog
	 2bsXhqcFqAkldjalo4dmmPQUD5wKgHknvjVRbmCg/boCePlAOjVtnHMvOJZZg4B4wxcK9
	 QSa4PmHhGpIPXK0Zj+FI8PACI765/aNQRrdluEpWq2Eu/PCcaOw+e1wbF+gsm1QyEZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796532087;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JugNEFPjpLfCw/k/+m1gM6UztUh+FGm3a9NYXi6N19U=;
	b=KB5Lx+dTtM1f36oyCHKdjIiu+lREEF/Vcz+XazJ3xbjVo33vht+VYY1zBozOfbPPI3dm
	 Q3+8RnaxYixM89hYyN0JLC2/YAX2GhigcwRxG4PgVrdsnzQXN6fVIc/6wY4v+Ko+H+aFa
	 ys0VA2sG0UvfMFzHDf7iOsJev334yfYpAeho4VzW2aVEH0ck3Q06Zed3GLSEHYKYq21DF
	 5OpmCRTgfwZLyLOZrLB3bkkc/PrqStVOV0BdRh7Kyz5QommeWetxh+Knc4K7Eh6MfMtqM
	 tzhgUuYBwqGQWzyUusKDn1CPgm+sqVrNwX/Yhd7AlgwRhzXRww7eFxx8laCvf10/aFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sdkiZZvk;
	arc=none smtp.remote-ip=209.85.215.172
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com [209.85.215.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 109FB606A31F
	for <stable@vger.kernel.org>; Sun,  6 Dec 2026 04:41:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 109FB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sdkiZZvk
Received: by mail-pg1-f172.google.com with SMTP id 41be03b00d2f7-cd62c570b5dso1599096a12.2
        for <stable@vger.kernel.org>; Sat, 05 Dec 2026 20:41:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796532086; x=1797136886; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=JugNEFPjpLfCw/k/+m1gM6UztUh+FGm3a9NYXi6N19U=;
        b=sdkiZZvkPI423C8pS7o/gXFnY/QXNfl2os7jrdvH1WHtJOF7lqCRcvr0pqn52ud79k
         XXCthhzCTiO4njP4S2IEX1YLStn/svPuYe49b9Evdb+mKGZ5V9913NwwDbvBa/gCQS7F
         pqhSHwPBBB/x2NjQ4DLLJ2Gd6/MtN0VnDL2nsG34VLfPSEVXVUdzzpu+wQoNSRXhQMJT
         /LXepuE+KvAtgCm/+3GCLPkMkxzE5GMWeuaTab8M8Bu319vEtx/MkATqU6huWOgQrUIe
         YhIR9Nq/oVKIBouaEidXK5Yxaj0xEAjjcHJyQw8FYWHAa417YA9WRG5+oDnx518c6dl+
         LM2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796532086; x=1797136886;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JugNEFPjpLfCw/k/+m1gM6UztUh+FGm3a9NYXi6N19U=;
        b=KtCU6XH5el80h73gwKH3KL1UMY7KFDPh4bUXm3CPaVDRaZhFVm3gbxD1/oBOiaM8D4
         sAMsVrJWPmeDMKtp1vc/Giu+ESXMxyqtFvThKgN0R55P58dkyJcGyjYqAkBNg527NBvH
         wyHLqCVDAC0GNvTvEFaIO7npVd4xIr91OEZl1w01b2jBZ/udWYnKdaGcsD1z2xwspMet
         ohn/oXZhe+GXjSi7DhE7UxO1TIhOJDrGR69ZRGCj6l7eHjEpBkiiUMAbaApPjtHKhZBf
         VbgVv5FBwNdX6GceAACS157F+UZxhGp3wqVb3QmqRhx7VybsB3msq5u4xKagbT9wgdxs
         FiAw==
X-Forwarded-Encrypted: i=1; AL+hErHlZD9/NtzFVY38uHGixZ4TScprVwva5iHxz+bfMMHmxplSTxI77FQxMl1TD71O5OIi5Y6gvdY=@vger.kernel.org
X-Gm-Message-State: APuU4Z86VmGH+hDtMcobiqCEg5xSuRy/hhtCUAcas9wFKLubbkDnQ0qD
	cwb9kJ7hGnWEKQt2f89sp/9XSg5totRSfBXaIHtUyp39ihPWsQnToY/X
X-Gm-Gg: AZFdTZf6NNMGpFbFBKxdef56iPGvVK0hI4XRuj2CgIW2EyNG+9FaAfJS5JXn/0LZJTY
	+jATf3D2qZIr5MPj8qobgLAdOVm2dPj7fCZSfThGITCI3RimbiRL+51AFG8UcXQLgdt+di+aEt3
	diFVqVtT/1Wjj4iAlJ6a+P/nEWEsbtQqGXzYADEQtnZAXMIqvNgHxCtIjq90bEoD4rjyI5kf1po
	rWNXzRLOIqQml+9HpZK0klRNeEJSfZfHpEa6/uUiG2joPOOGuY6B0/QmDzWhPX2ZMEp5e9/3WYW
	9+vsI/mkoQfwhcoEUkx5p0Naz+HPM/Vj+LaaFDCpjId9RruPspEc2kBUEesTFv43LX7c178sXH+
	GAGbluvrNhUA/rafPgv0q2sazoYG1s8dKejeyx+WbzzkXpHgeUqxwueatiYo0cLV8UowQr2ceKn
	DJrZoPvdiS8e+0AI0+Uo/G9sxJwk11haJYG9G6leMCvcpOiHwUs8WIvliJr1X2+X/F0GvebXjLl
	Zv3HbeWFPkDEV+G8oSl9uvhxytN8bQ8qPq2viIqFpKdXDcePpi6dzUp3+yXj1BLdGlCM4n4Y0zI
	d/VLk6sSCrHxIDrFHPgyXY+NLbG99/G5DcUPFv6X+LDwTiEVfg9L85EHS10PccfNvmjKicBWRJz
	sZD5jLclHIKdaDFOvrtmCCAJWfvuapzg38d5jW6KmSoOvsYlqBqsE5SXH0zzognKNtQ68P06prE
	2L2iZpRmuC9+LZuCRLOLwXD5U=
X-Received: by 2002:a05:6a20:da05:b0:3f9:7db7:735d with SMTP id adf61e73a8af0-41562b1641bmr7032388637.36.1796532086311;
        Sat, 05 Dec 2026 20:41:26 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce13adac369sm754060a12.9.2026.12.05.20.41.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 20:41:24 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: linux-mtd@lists.infradead.org
Cc: Miquel Raynal <miquel.raynal@bootlin.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	Boris Brezillon <bbrezillon@kernel.org>,
	stable@vger.kernel.org
Subject: [PATCH] mtd: rawnand: ndfc: correct ECC errors in Smart Media byte order
Date: Sat,  5 Dec 2026 20:41:22 -0800
Message-ID: <20261206044122.306763-1-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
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

The NDFC calculates its ECC in Smart Media byte order, and since commit
418b2e56b8a6 ("[MTD] NAND: use SmartMedia ECC byte order for ndfc") the
driver selects MTD_NAND_ECC_SMC (now MTD_NAND_ECC_SW_HAMMING_SMC) so the
software Hamming code corrects errors in that order.

Commit 309600c14e36 ("mtd: rawnand: Allow selection of ECC byte ordering
at runtime") replaced the compile time option with the
NAND_ECC_SOFT_HAMMING_SM_ORDER flag, but sets that flag only for the
software ECC engine. The NDFC uses the on-host engine, so
rawnand_sw_hamming_correct() has corrected its errors in the regular
byte order since then. That swaps the two nibbles of the faulty byte
address within each 256-byte step: a single bit error at byte 0x01 of a
step is "corrected" by flipping the same bit at byte 0x10. The read
succeeds and reports corrected bitflips, but the data now has two bad
bits instead of one. UBI then scrubs the block and writes the damaged
data back with a valid ECC.

mtd_nandbiterrs on a Meraki MX60 (APM82181) shows it:

  mtd_nandbiterrs: Inserted biterror @ 1025/7
  mtd_nandbiterrs: Read reported 4 corrected bit errors
  mtd_nandbiterrs: Error: page offset 1025, expected 80, got 00
  mtd_nandbiterrs: Error: page offset 1040, expected 48, got c8
  mtd_nandbiterrs: ECC failure, read data is incorrect despite read success

Correct the errors in Smart Media byte order, as fsmc_nand does for its
hardware engine.

Fixes: 309600c14e36 ("mtd: rawnand: Allow selection of ECC byte ordering at runtime")
Cc: stable@vger.kernel.org
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/mtd/nand/raw/ndfc.c | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/drivers/mtd/nand/raw/ndfc.c b/drivers/mtd/nand/raw/ndfc.c
index d7b119028a71..0ebe23726e0c 100644
--- a/drivers/mtd/nand/raw/ndfc.c
+++ b/drivers/mtd/nand/raw/ndfc.c
@@ -18,6 +18,7 @@
  */
 #include <linux/module.h>
 #include <linux/mtd/rawnand.h>
+#include <linux/mtd/nand-ecc-sw-hamming.h>
 #include <linux/mtd/partitions.h>
 #include <linux/mtd/ndfc.h>
 #include <linux/slab.h>
@@ -101,6 +102,14 @@ static int ndfc_calculate_ecc(struct nand_chip *chip,
 	return 0;
 }
 
+static int ndfc_correct_ecc(struct nand_chip *chip, u_char *buf,
+			    u_char *read_ecc, u_char *calc_ecc)
+{
+	/* The ECC bytes come from ndfc_calculate_ecc() in SMC order */
+	return ecc_sw_hamming_correct(buf, read_ecc, calc_ecc,
+				      chip->ecc.size, true);
+}
+
 /*
  * Speedups for buffer read/write/verify
  *
@@ -146,7 +155,7 @@ static int ndfc_chip_init(struct ndfc_controller *ndfc,
 	chip->controller = &ndfc->ndfc_control;
 	chip->legacy.read_buf = ndfc_read_buf;
 	chip->legacy.write_buf = ndfc_write_buf;
-	chip->ecc.correct = rawnand_sw_hamming_correct;
+	chip->ecc.correct = ndfc_correct_ecc;
 	chip->ecc.hwctl = ndfc_enable_hwecc;
 	chip->ecc.calculate = ndfc_calculate_ecc;
 	chip->ecc.engine_type = NAND_ECC_ENGINE_TYPE_ON_HOST;
-- 
2.56.1

