Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797271960;
	b=KLVepDSnKIMBkK9mOmfknmwCp8P3SwNuhPjHmaCAaMRJGm8+d4D/pTx4RPuEXvH+b9LH
	 wToJxhFQX2KRoFDoBJ91FUqq/NuMkOc820NIWZ0ekfOE96Rcrr56BX/prkZwKWI11m4RC
	 gwFGWKVngBnkr1QATNmVCOFxw9a0HMS+N9uYPxqYOG4pmJaWIb9KqtHC0bcP2b+jJRp0B
	 FX+BzKetk8JikVIehD5ngmCLqrMzjdZ0EOiNGTystj90lsx08yKeZvPTAkV4+tAIxIh8a
	 o+u+GsWOfLwKFpkG+s74pTC4VGfUwk7AAvY7qp7co/kF0kZ/E3NQ0RZtCbNul+WzQ5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797271960;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=JkKfeMbVWztqMm/wwe3AR6GrWFHxYUcByRJbHVuH8Ek=;
	b=5qwuKKshgWYgAkvUI9Op/hliF6xBuwklVI3yFWrMdcxmZ6flMy9PpZ4ZFrTxUHkmhG01
	 MjZnD6f4uxgcD4G+7bQjTESknfyEARAMqAHprISKNRPKI5ac/A2NURJjj0FTf8mr6A9B+
	 aOPiw6zEmGK24Fi+A8+3DRILhyxzmUWmpXxPZIxC9oJCl3o3Dt4j4D2OWjH1rb4d80r4u
	 KuoRxR48/1MedCEe3CmsyL40SPYe2F7Ix7jv3dcNjHi5iFNK/PeIEnjesSFcO+QqdYme7
	 JH6Xs9It4H+f5inC/SypbbHvKVXLj4DBfa5pBN9lBwgtGQUAg3r2V37n31pghYIcBjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="KGk3/ctk";
	arc=none smtp.remote-ip=74.125.82.71
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AB69606A689
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 18:12:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9AB69606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=KGk3/ctk
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1b5d5f27b91so4314835c88.1
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 10:12:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797271959; x=1797876759; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JkKfeMbVWztqMm/wwe3AR6GrWFHxYUcByRJbHVuH8Ek=;
        b=KGk3/ctkAZsB0d+fB9OGVjjOq54DBN7Fdiwz5YYwVEcB2gcOSEWMaZGjsu0ePxBvgv
         aRPV9spvlpJ7sL9MdzuAWDKXRS/onfHZ3Qb2XwgrFOj415SYqR3g6PyVz5Rg9C+4Mr6D
         LL+1k3sSfboGP+Ez2v8ug+Lp6Bf8NfyzMkc5l0IMQ1H47irhIPKDkYPq1MJ4fp9wCkxN
         Y8+TVo3/v3db2+qlFiY0uvSCxbLgp6Urhr6vJ4nZCZdHcZM/pB/yCeJDwRfRITcjIPSL
         pCCtY2WcF2Zjtnf2AePpPLIRkWl76d7ygu7bM8nWQT/MGRobvIE9y4/oBqD9g5reOx52
         2pdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797271959; x=1797876759;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JkKfeMbVWztqMm/wwe3AR6GrWFHxYUcByRJbHVuH8Ek=;
        b=22O8gvF9CZ9eG7FerKWiSl6EAzZzLpCCVjnK0M25qJckrGuc/OBe6xsHGkq/+1xzLE
         Y/V1XQYmwk/vgiOKQHig3d/2hdac4tVkXJSXHunQiX2NQZbR2o0uMNMz7q+mrk9yCMyI
         9Wo0kmkP7jnWkKcLhu++kKKv/V2vgq5GO39aGVRlrnPx3puXg0JHqJs0e2Wom/1jXfmd
         d/4+IXnxKeg2HTgG3vAPvDT2JuRLJlOexH/Txo5GqXPWgAj1ukiHW6kEvzOSm7mXYWYu
         FpFidTwmjrGNZZBgMlzFzJ2K65w7/eAeBtEFvsfMQRLDlnfB4NIjciLO0aWUz7VuF7hT
         nhLg==
X-Forwarded-Encrypted: i=1; AL+hErE3ufXnR4sGtlC6DZbHoA6YJV0/3ccGcAFPitiNrvt3dYgwVDDMOos478BUGMMcFd3lTzrdeZw=@vger.kernel.org
X-Gm-Message-State: APuU4Z/vzUHdO4a+w+FW+pAK44Yf8lBSd9dv3lEo6YJI0ZHiLBoLk9q3
	m2dqqNAkJWLB26mdCePVSuqdU2NqYsOSjBjcToQSS7tEATFWCzMrdKagMn1TOB9eESAJq408SnO
	8R+E6G6VBgA==
X-Received: from dldz7-n2.prod.google.com ([2002:a05:701b:4187:20b0:1b7:7981:1790])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701b:458e:10b0:1b2:6eef:3f32
 with SMTP id a92af1059eb24-1b6252ecdecmr4934917c88.37.1797271958604; Mon, 14
 Dec 2026 10:12:38 -0800 (PST)
Date: Mon, 14 Dec 2026 10:12:36 -0800
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214181236.526590-1-irogers@google.com>
Subject: [PATCH] i2c: mlxbf: Avoid out-of-bounds read in mlxbf_i2c_smbus_write_data()
From: Ian Rogers <irogers@google.com>
To: Khalil Blaiech <kblaiech@nvidia.com>, Asmaa Mnebhi <asmaa@nvidia.com>, 
	Andi Shyti <andi.shyti@kernel.org>
Cc: linux-i2c@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Ian Rogers <irogers@google.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

mlxbf_i2c_smbus_write_data() rounds `length` up to a 4-byte boundary and
dereferences `*(u32 *)(data + offset)` directly. In
mlxbf_i2c_smbus_start_transaction(), the read path calls:

    mlxbf_i2c_smbus_write_data(priv, (const u8 *)&addr, 1,
                               MLXBF_I2C_MASTER_DATA_DESC_ADDR, true);

where `addr` is a 1-byte stack variable (`u8 addr`). Dereferencing it as
a `u32 *` performs a 3-byte out-of-bounds stack read (and an unaligned
32-bit load) and leaks 3 adjacent stack bytes into the hardware data
descriptor register.

Zero-initialize `data32` and copy `min_t(size_t, sizeof(data32),
length - offset)` bytes per iteration with memcpy() instead, preserving
the exact byte layout passed to iowrite32be() on both little-endian and
big-endian hosts while zero-padding trailing bytes.

Fixes: b5b5b32081cd ("i2c: mlxbf: I2C SMBus driver for Mellanox BlueField SoC")
Cc: stable@vger.kernel.org
Signed-off-by: Ian Rogers <irogers@google.com>
---
Found by GCC 15.2 (-Warray-bounds=2) on an x86_64 allyesconfig build;
Gemini helped audit the warning and draft the patch.

Verified in QEMU (x86_64 + KASAN/UBSAN) via a temporary KUnit test
calling mlxbf_i2c_smbus_write_data() with length=1 against a RAM-backed
MMIO buffer: before the patch, KASAN reported a slab-out-of-bounds Read
of size 4 on a 1-byte buffer and the descriptor register received 3
adjacent bytes past the end of the input; after the patch, only the 1
input byte is written zero-padded to 32 bits with zero KASAN/UBSAN
errors.

 drivers/i2c/busses/i2c-mlxbf.c | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/drivers/i2c/busses/i2c-mlxbf.c b/drivers/i2c/busses/i2c-mlxbf.c
index 432d9588f32d..9ed2a9a876b1 100644
--- a/drivers/i2c/busses/i2c-mlxbf.c
+++ b/drivers/i2c/busses/i2c-mlxbf.c
@@ -571,21 +571,20 @@ static void mlxbf_i2c_smbus_write_data(struct mlxbf_i2c_priv *priv,
 				       const u8 *data, u8 length, u32 addr,
 				       bool is_master)
 {
-	u8 offset, aligned_length;
+	unsigned int offset;
 	u32 data32;
 
-	aligned_length = round_up(length, 4);
-
 	/*
-	 * Copy data bytes from 4-byte aligned source buffer.
 	 * Data copied to the Master GW Data Descriptor MUST be shifted
 	 * left so the data starts at the MSB of the descriptor registers
 	 * as required by the underlying hardware. Enable byte swapping
 	 * when writing data bytes to the 32 * 32-bit HW Data registers
 	 * a.k.a Master GW Data Descriptor.
 	 */
-	for (offset = 0; offset < aligned_length; offset += sizeof(u32)) {
-		data32 = *((u32 *)(data + offset));
+	for (offset = 0; offset < length; offset += sizeof(u32)) {
+		data32 = 0;
+		memcpy(&data32, data + offset,
+		       min_t(size_t, sizeof(data32), length - offset));
 		if (is_master)
 			iowrite32be(data32, priv->mst->io + addr + offset);
 		else
-- 
2.56.1.987.g2ec0ab4260-goog

