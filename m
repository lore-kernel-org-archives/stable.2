Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796423291;
	b=suZzGrZ5d7ZIpqqR2D4TciHv8kbXp5Y3bj0D77W+AItEXQZB3Ln7vQmmSWdNhZnGoWzI
	 GEyw5p1I8zA+GOd1zpv5qn0QEqY/zNTldr4T0sfcI4628Tske7IayOrACxyUQTW01aF2h
	 BqZSaFIky60K9lQyhgFV912ErssGzOCi5xpkkf8+B2Rl/pNR0NIMNZYd62gxbMlN8SEzd
	 VrHkTgfw+lvWkHjwd3VwAF4ZOj4IzdF3z8fr4WMC2WJVGv8wLFP6jQfErwOtplCuXu2SI
	 cVSWbovrbtLXwdGtOH+MRgZ/D7NrRHAngXvXoizHJ4xSgMRsEaRWQNEVJIGu7WYEW4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796423291;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=0RoDpXKihy0m0eE8eaR3PRpGL9mwDqhVFzBp2hDW0qA=;
	b=z1cmm/SNxcmZtYLupIkHAnkYgt2d0C4Jq3i4nTagrTnFXKYS6DZdiiZk2Wq2H4TmK6Ox
	 VHxTNhfECtfn1a7Ox6mumLvrKTVRH44d9cVFTf/BYj9FReQ415mIJ/UQinOC4m4gh4Alg
	 CZ93j5EatUtB+2uxdfxY5+Q2nCX8RFLCD6sbNL2+kNeltI/j3A+ja2sLG7Wn5NqM/C3I6
	 MDg4ZFsin8Knqjfj5DrYijYl02e4g1WkyVtx1YhG8DLaHDKPKj3+RPn6iXfSBBt/YzsrQ
	 2VCnDQfPOWp4HT9tZIo5fZ9mlI13XaJ/kgtH80SsuBYpxEAYTPbXl7sS+RFTdCIWxGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MTXirXdn;
	arc=none smtp.remote-ip=209.85.210.47
Received: from mail-ot1-f47.google.com (mail-ot1-f47.google.com [209.85.210.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D662A606A32D
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 22:28:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D662A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MTXirXdn
Received: by mail-ot1-f47.google.com with SMTP id 46e09a7af769-86156cf8a7eso1927251a34.1
        for <stable@vger.kernel.org>; Fri, 04 Dec 2026 14:28:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796423290; x=1797028090; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0RoDpXKihy0m0eE8eaR3PRpGL9mwDqhVFzBp2hDW0qA=;
        b=MTXirXdnu15IacEt89pZbN1Lfyj81zmQIWaqUpFEkoTHfBPYmpfyeDMfy84K6j6k4s
         dPEn3OSsWapHLlPPcp/Gp/sKvvVj0W/NrGPz8e7Rol7y9SCAyXpWJKtC/9vCkkFV0nlF
         v4ZVHGoSe1M64JqBxBNBm8bfsPECuYkWBy4IHDOerM7TlTrXY9uM8d8gYLZsrhvDb1Ij
         HJdqbvSva1b1wFK7BEsuLuUrRp93ABXfKjxp9I7OgWGZGDvN3Q+n+ch/JbL37hFeHvib
         U9Iv5fFkPP1qLbyDS+yLYGgBLNSb5FmZeWjqC2tYDQyNtVQ39aAltwQLPsI1DLVA8ucK
         vXhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796423290; x=1797028090;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0RoDpXKihy0m0eE8eaR3PRpGL9mwDqhVFzBp2hDW0qA=;
        b=H8A0wtQNLNTGac293ZLbC4TvuNzGGPoc+0raCJ+4I5VpCuFEx5Q2WULz2a2L8sxeF6
         wWFE0gEoy1vuCO29rKJayvyXef8mqb8LiZ2jKKCkcslFkAE3IzEk2mrV1RsjmB2EM/tQ
         9ZMhevwRbMTT/GxHl8nj8gOh0LBi3weJZpFkJAz7hRcfaZPntWPwiK6EH6SltCZKqbT7
         W0JqA8YOpi4GlYk58DJj2DkNXfWrucl3W5eOc706KJ2ftR1t1DwVh1NwnPJ7eYK4FJ8F
         L/vOyXGHNxtkhnMboBFcKmlig9RdO1FCXwnX4OKNdNNQMGxAAXR5xXYZ5ZKuqS4r4dHh
         3VSA==
X-Forwarded-Encrypted: i=1; AL+hErHz+f1mpPcMeuDuY6B1cHHX2fUp7dyWkYcgaId86wYo/XyZ35WvdseV/P2YKHMg0Uc3nkJ8OKI=@vger.kernel.org
X-Gm-Message-State: APuU4Z/v1M86TXg4XN/y7MuZxnUmIx6CkNC7kAoy9+fCx8eH5miwDQfR
	IXnOe1Wvlcd9kGnw0EbROvm79Z38nVOjfktkCUdbBpZxidmjQrDRFDHeGvujsJ5QeOc=
X-Gm-Gg: AZFdTZdyI7zkSs7mk46kp0n9agshsJdQsDiubN2X2KvDv0CReBkm6Tjs0YlYdOONvHo
	VDVNi3/M5B0Onu2EDUXB89FvDFisYzjVzroEU403PsPNW0BmMPsOJS8uC+b7zkicEzzLflLpV+Q
	Qk1iyeht/hZxsOHrOCI/c5FM1MFyXSDqXmGtojb3mXyClq0nvwt2Rg5IvRnrJB1xhiqh6V2bj68
	1+uQemM8y/H6PI6+tV+Tvl7qkNFE6J17vsusTJh6JT3cv45tBWR5KI2t8xIeVfnXIUeSy71AY3/
	MxzPbMbdStVdwO/XlMblHApm0o9AUiv5KoYUJHbGBgLuYpE26Gu0AL/lsVKtRL66BWUUztINkSJ
	za/5ca2q1BAtQC9gbyzj2OBmZ0rgAFw1/HIu0sxgtQ8f+BLNyf+mOUxwc89CUjzzNKb62uf8VX9
	ZyUICHUE4zD8oqHofZNlAwohA0WGpDSCV+Y5eC6ljov77PS1nYTggD+YCP3Vn2B3GM/hp3l+wAl
	aHCFveO6i3lwGyQaSRsYV8L9xQAWAgMM+5xSsg6+3qtrsWxXRFdbwTPND0EdWpzQVWUzADs+cMG
	zTmjci2158g3lWlImSu3ucnPrIMDLSGKbVBsb6jiV7FU+wmgk+ILp/lajFkZTYkwzruMenoPxLf
	LbK71CS+akUR7YaNXNPKsCf1yso7Rx8DBclGX2iSeIFrwAlz/h6Corsd37rhmZbh1/TDjuHCQ+P
	SsWnn+4hwjrRBh3tM97cCjdX1D51uCW2rQTWaaIDxKbp5kJnBRmjd+rZo=
X-Received: by 2002:a05:6830:3d8f:b0:862:ba03:74ff with SMTP id 46e09a7af769-863ec0d5da3mr5616031a34.8.1796423289803;
        Fri, 04 Dec 2026 14:28:09 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f815f24dsm3380060a34.3.2026.12.04.14.28.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 14:28:09 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 04 Dec 2026 15:28:02 -0700
Subject: [PATCH v4 2/2] mtd: rawnand: serialize bad-block marker writes
 during BBT recovery
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-submit-rawnand-operation-locking-v1-v4-2-8478be1637dd@gmail.com>
References: <20261204-submit-rawnand-operation-locking-v1-v4-0-8478be1637dd@gmail.com>
In-Reply-To: <20261204-submit-rawnand-operation-locking-v1-v4-0-8478be1637dd@gmail.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 Arseniy Krasnov <AVKrasnov@sberdevices.ru>, 
 Kyle Roeschley <kyle.roeschley@ni.com>, 
 Boris Brezillon <bbrezillon@kernel.org>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, stable@vger.kernel.org
X-Mailer: b4 0.17-dev

When erasing or writing a flash-based BBT fails, write_bbt() marks the
failed block bad before trying another reserved block. The erase and
write helpers release the NAND locks before returning, but
mark_bbt_block_bad() calls nand_markbad_bbm() without acquiring them.

A BBT update triggered by a bad-block marking request can therefore
issue the recovery marker commands concurrently with other NAND I/O or
while the chip is suspended. The chip selection and shared page/OOB
buffers are not protected on this path.

Take the chip and controller locks around the recovery marker write,
as nand_block_markbad_lowlevel() already does for normal marker writes.
Expose the raw NAND lock helpers through the internal header for this
cross-file use.

Fixes: 10ffd570f117 ("mtd: nand_bbt: scan for next free bbt block if writing bbt fails")
Cc: stable@vger.kernel.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/mtd/nand/raw/internals.h | 2 ++
 drivers/mtd/nand/raw/nand_base.c | 4 ++--
 drivers/mtd/nand/raw/nand_bbt.c  | 2 ++
 3 files changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/mtd/nand/raw/internals.h b/drivers/mtd/nand/raw/internals.h
index b8b29341b88c..2668f527e637 100644
--- a/drivers/mtd/nand/raw/internals.h
+++ b/drivers/mtd/nand/raw/internals.h
@@ -81,6 +81,8 @@ extern const struct nand_manufacturer_ops toshiba_nand_manuf_ops;
 extern const struct mtd_pairing_scheme dist3_pairing_scheme;
 
 /* Core functions */
+void nand_get_device(struct nand_chip *chip);
+void nand_release_device(struct nand_chip *chip);
 const struct nand_manufacturer_desc *nand_get_manufacturer_desc(u8 id);
 int nand_bbm_get_next_page(struct nand_chip *chip, int page);
 int nand_markbad_bbm(struct nand_chip *chip, loff_t ofs);
diff --git a/drivers/mtd/nand/raw/nand_base.c b/drivers/mtd/nand/raw/nand_base.c
index 5c877e2536e4..886512cf87bc 100644
--- a/drivers/mtd/nand/raw/nand_base.c
+++ b/drivers/mtd/nand/raw/nand_base.c
@@ -207,7 +207,7 @@ EXPORT_SYMBOL_GPL(nand_deselect_target);
  *
  * Release chip lock and wake up anyone waiting on the device.
  */
-static void nand_release_device(struct nand_chip *chip)
+void nand_release_device(struct nand_chip *chip)
 {
 	/* Release the controller and the chip */
 	mutex_unlock(&chip->controller->lock);
@@ -336,7 +336,7 @@ static int nand_isbad_bbm(struct nand_chip *chip, loff_t ofs)
  *
  * Lock the device and its controller for exclusive access
  */
-static void nand_get_device(struct nand_chip *chip)
+void nand_get_device(struct nand_chip *chip)
 {
 	/* Wait until the device is resumed. */
 	while (1) {
diff --git a/drivers/mtd/nand/raw/nand_bbt.c b/drivers/mtd/nand/raw/nand_bbt.c
index a18e10284b9f..a56597dfcea0 100644
--- a/drivers/mtd/nand/raw/nand_bbt.c
+++ b/drivers/mtd/nand/raw/nand_bbt.c
@@ -721,10 +721,12 @@ static void mark_bbt_block_bad(struct nand_chip *this,
 	loff_t to;
 	int res;
 
+	nand_get_device(this);
 	bbt_mark_entry(this, block, BBT_BLOCK_WORN);
 
 	to = (loff_t)block << this->bbt_erase_shift;
 	res = nand_markbad_bbm(this, to);
+	nand_release_device(this);
 	if (res)
 		pr_warn("error %d while marking block %d bad\n",
 			res, block);

-- 
2.53.0

