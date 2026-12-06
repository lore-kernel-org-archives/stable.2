Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796541049;
	b=JbOKLpEWX+AiZ8Vshs8XLQVYcs7FqUzQWMLEGqDzOizf2uRy5GVi0p1vE/vuBmhBhzz9
	 iJR+ptx7C6Z36mU3lWVooTUZ3gVtbM+L49XEOu70PR8xS36XRiA/Lbzcd9u3ScXeK23eS
	 VEqHU3fw3qLRxBZPM0TJNrlmklJnx4+cEjrItQueM+81uZLAHdjA/HFlzCskCaTjHxwax
	 jKRIZZQ5XasnOz+Qkh++xdB/mss2bCuiG2xDGcrKtSO62ns8GeKzhRpT4OYNmB/txLQAB
	 BPXCPHkqjwWXEXY9PLQg2z2Qeh9JT2FQxl97+iQVR4FqRte8BZADPbQkordkOtcrWWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796541049;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=7eA23uHlKBTo6BrM2OvXcPSYpJl+m6RnxndjA94fCOM=;
	b=Viy7WbKdCIZoPrK0Hc3IIZCWMFxrfKsYOME7yASTXIjJlvv5cuZ9j2BsdXBkPHohzgq9
	 aXC184QvXFut4R5M2aYtw6b9hpGEwxzD1ojb+iGtEW0aBt3ZIA4jeZ2XnNMx9w35tQ9Qf
	 OxfWpKN16k1qE5nB6nGQx3dTrjKEJl7gSeZVzDDwMeeM2zCzsaAahe1zmrkf1T4Zaj/mG
	 x+oHpBoomTeo81atauQyU0pt43S5G1+j3SsNemYQ7Xc9SrOR32IJmqxGY3cXi3fgVDBwa
	 z7fOxsNi4AbK1NvnIvFmSV2352sNTimLQlOJcU3AiHpRcCWgWHBVMpd4UwepdDLMjMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hJSbjQ45;
	arc=none smtp.remote-ip=209.85.210.50
Received: from mail-ot1-f50.google.com (mail-ot1-f50.google.com [209.85.210.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 021F8606A33A
	for <stable@vger.kernel.org>; Sun,  6 Dec 2026 07:10:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 021F8606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hJSbjQ45
Received: by mail-ot1-f50.google.com with SMTP id 46e09a7af769-8479f46ecd8so1055241a34.0
        for <stable@vger.kernel.org>; Sat, 05 Dec 2026 23:10:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796541048; x=1797145848; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7eA23uHlKBTo6BrM2OvXcPSYpJl+m6RnxndjA94fCOM=;
        b=hJSbjQ45XygYgoODnwSvFpVU3L5+A+i2Fr6VWxKkSN/3N0XtCVmNzy+gutzFiFlQ3s
         QrBjx7UrOH54vrw2iOWMzUfHpAVmG/4zZ4I6JwSrEh2VftWgVOV9nmL6X8piMmaywcmc
         1dsSXKGa3oqoFRQOgah231xscOLo3Cp6rj9l8ZF1NaXz9X9exg6JU5+nh3yKldBuVFco
         9tjG6kCy4+8s3sN5+R4VUwF4MA15mcGnfGl0fo4F3yyGLU9SOCIiFNHScA8Lq7h9xZ36
         CIaWlzjiMtF7MHPX7xJfyeoXvuzYPrMks0U5uKYuhCKi2hOxddY61LHN44dlpflSIUXj
         Ghog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796541048; x=1797145848;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7eA23uHlKBTo6BrM2OvXcPSYpJl+m6RnxndjA94fCOM=;
        b=qW2i7hqJN3/5Ew0KhDKCmVF444SUNfP+4S65KCS2lvLtiRsQQoGycs+1geRToXODAq
         mS9215BlMJvzaZ4MVhPDs2vCpzWW+7tdLfTIZ27CWbqh9g27gB9tekCY/mhhkEjxxrQk
         j3qElvxZU+Gg4qQw+7Uj+L3CargtkSjNqTZDBCg39DJIPQManONbjNmlVGcgiB/dZOMw
         FyhiNzg4oZ5q/bgpz1JPZaXsfNWlfgYrhmv5JaWmUJcmtOwIcr/WFwMiPICCc/rbIXY5
         ILZmkL+MFxFdU2/4Ih+c3GjLMfsoSu30L+nYvbe0sYC9/xIUPFr6UMQK3q3v5CP+F1Cj
         CRvw==
X-Forwarded-Encrypted: i=1; AL+hErGokkksCXolqXVUXvRZRBFvxCW/FkjZ2uOQD+EXoCZ9lfcjyVvX+ISQ86bTPGgpVZQX24X4tMM=@vger.kernel.org
X-Gm-Message-State: APuU4Z8rJxPEhaxcawNAC1c3trz7vau9sLFvwojQBO1TgS0sxhiLWDEp
	tOxzI7WsNDn+Xd2ZTQby3ZTpqwOxdexPc31RDeGGwmMnyDPoM/syLvK3
X-Gm-Gg: AZFdTZfg6wYX1RkFpVCof5YK3enoM3UmSqzGXdL/RthqMQk/uC4zuuBVnlKKzh4VbUC
	3PgVoRgQ74vesRYvx8o0bQC9hGfB3x2ruGX1xuVSVojiVThcnADgvxfHqjj7nkU7zkz4wtgTNKU
	6iOemk7WLFdW0zSsqvLDkU9pV3UVkSu89VvbFajI9tC4zsSMF5Zh/oGaZUSPAEWKRYcXb+OnNtH
	8GmE4kTJTG6VDmsY8ljT4HYa1Xq6fbPAjtqDZn2d6492fngQ+TRlw8nx6PM8SIJDVFVH16CoL7w
	1xxG9o0RL+s51Vwfm7aBTOQDf7wG6wlf4ogRZu+C6LHRRW4ynZJ3HeiiwgVTSNhSGYzpJqAYtA7
	Ljpn457oQgrIDLYXF2qI9+XJJjb9W3tBtC7Vah/MN2A6gb+31D/N0g3sJolJpvj0yEFIUC4Sz3Z
	uSlZQ+gyDs/CZo3vnHvNQKUcnnqjBByyHGS9aASCJUNm8HJVjx2SRlpZ72+MXfAUfqW+qofJBba
	p0kigtsPPHcgEpyfj965F6X8VQTZ6mRt+be/hwosuzngPhl4gZOxJTx16SX1uPZF3lwO4uKUctt
	LbcwHXVQyz1V3FI0f72xW5rXIxtAB06EtlFT7a+lxCNQlO19DZsv7eXwfq7HpxtnFhnC3ddEOVm
	UB61gh5CDBfC54skppJDPlidjPg4qcBLOTsWgB0aRk0WCowNR7NoHDsqQstPqtMfPLxQmE0HrWR
	UkaFM4CjbdQ29y4y3vmav/swi24tZXDALoeQ4PXwYeW92ACwTXbLMHUw==
X-Received: by 2002:a05:6830:411a:b0:862:9993:2d27 with SMTP id 46e09a7af769-863f89f9bfdmr6598634a34.20.1796541047996;
        Sat, 05 Dec 2026 23:10:47 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f8313082sm7217226a34.16.2026.12.05.23.10.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 23:10:47 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sun, 06 Dec 2026 00:10:36 -0700
Subject: [PATCH v2 3/5] mtd: docg3: correct BCH errors in the buffer
 holding the affected byte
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
Message-Id: <20261206-submit-docg3-oob-fixes-v1-v2-3-3b0c523d750c@gmail.com>
References: <20261206-submit-docg3-oob-fixes-v1-v2-0-3b0c523d750c@gmail.com>
In-Reply-To: <20261206-submit-docg3-oob-fixes-v1-v2-0-3b0c523d750c@gmail.com>
To: Robert Jarzmik <robert.jarzmik@free.fr>, 
 Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 Ivan Djelic <ivan.djelic@parrot.com>, 
 David Woodhouse <David.Woodhouse@intel.com>, 
 Mike Dunn <mikedunn@newsguy.com>, 
 Brian Norris <computersforpeace@gmail.com>, 
 Artem Bityutskiy <artem.bityutskiy@linux.intel.com>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, stable@vger.kernel.org
X-Mailer: b4 0.17-dev

A full-page read can report a corrected error in the spare area while
returning the wrong byte. The BCH codeword covers 512 data bytes and
eight spare bytes, but all corrections are applied relative to the
separate data buffer. A spare correction therefore writes past the
page data instead of fixing the spare byte.

Apply each correction to the appropriate buffer before copying the
requested spare bytes. Leave the stored BCH parity outside the data
correction range.

Fixes: d13d19ece39f ("mtd: docg3: add ECC correction code")
Cc: stable@vger.kernel.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/mtd/devices/docg3.c | 48 ++++++++++++++++++++++++---------------------
 1 file changed, 26 insertions(+), 22 deletions(-)

diff --git a/drivers/mtd/devices/docg3.c b/drivers/mtd/devices/docg3.c
index 06de6d43fe32..c9fdd84353d7 100644
--- a/drivers/mtd/devices/docg3.c
+++ b/drivers/mtd/devices/docg3.c
@@ -620,16 +620,14 @@ static void doc_hamming_ecc_init(struct docg3 *docg3, int nb_bytes)
 /**
  * doc_ecc_bch_fix_data - Fix if need be read data from flash
  * @docg3: the device
- * @buf: the buffer of read data (512 + 7 + 1 bytes)
+ * @buf: the main data of the page
+ * @oob: the physical spare area of the page
  * @hwecc: the hardware calculated ECC.
  *         It's in fact recv_ecc ^ calc_ecc, where recv_ecc was read from OOB
  *         area data, and calc_ecc the ECC calculated by the hardware generator.
  *
- * Checks if the received data matches the ECC, and if an error is detected,
- * tries to fix the bit flips (at most 4) in the buffer buf.  As the docg3
- * understands the (data, ecc, syndroms) in an inverted order in comparison to
- * the BCH library, the function reverses the order of bits (ie. bit7 and bit0,
- * bit6 and bit 1, ...) for all ECC data.
+ * BCH protects the main data and the first eight spare bytes. Apply each
+ * correction to the buffer containing the affected byte.
  *
  * The hardware ecc unit produces oob_ecc ^ calc_ecc.  The kernel's bch
  * algorithm is used to decode this.  However the hw operates on page
@@ -637,10 +635,10 @@ static void doc_hamming_ecc_init(struct docg3 *docg3, int nb_bytes)
  * requiring that the bits be reversed on the result.  Thanks to Ivan
  * Djelic for his analysis.
  *
- * Returns number of fixed bits (0, 1, 2, 3, 4) or -EBADMSG if too many bit
- * errors were detected and cannot be fixed.
+ * Return: The number of bit errors reported by the decoder, or -EBADMSG
+ * if the errors cannot be corrected.
  */
-static int doc_ecc_bch_fix_data(struct docg3 *docg3, void *buf, u8 *hwecc)
+static int doc_ecc_bch_fix_data(struct docg3 *docg3, u8 *buf, u8 *oob, u8 *hwecc)
 {
 	u8 ecc[DOC_ECC_BCH_SIZE];
 	int errorpos[DOC_ECC_BCH_T], i, numerrs;
@@ -654,12 +652,15 @@ static int doc_ecc_bch_fix_data(struct docg3 *docg3, void *buf, u8 *hwecc)
 	if (numerrs < 0)
 		goto out;
 
-	for (i = 0; i < numerrs; i++)
-		errorpos[i] = (errorpos[i] & ~7) | (7 - (errorpos[i] & 7));
-	for (i = 0; i < numerrs; i++)
-		if (errorpos[i] < DOC_ECC_BCH_COVERED_BYTES*8)
-			/* error is located in data, correct it */
-			change_bit(errorpos[i], buf);
+	for (i = 0; i < numerrs; i++) {
+		unsigned int byte = errorpos[i] / 8;
+		u8 mask = BIT(7 - (errorpos[i] % 8));
+
+		if (byte < DOC_LAYOUT_PAGE_SIZE)
+			buf[byte] ^= mask;
+		else if (byte < DOC_ECC_BCH_COVERED_BYTES)
+			oob[byte - DOC_LAYOUT_PAGE_SIZE] ^= mask;
+	}
 out:
 	doc_dbg("doc_ecc_bch_fix_data: flipped %d bits\n", numerrs);
 	return numerrs;
@@ -870,6 +871,7 @@ static int doc_read_oob(struct mtd_info *mtd, loff_t from,
 	u8 *oobbuf = ops->oobbuf;
 	u8 *buf = ops->datbuf;
 	size_t len, ooblen, nbdata, nboob;
+	u8 oob[DOC_LAYOUT_OOB_SIZE] __aligned(2);
 	u8 hwecc[DOC_ECC_BCH_SIZE], eccconf1;
 	struct mtd_ecc_stats old_stats;
 	int max_bitflips = 0;
@@ -917,20 +919,20 @@ static int doc_read_oob(struct mtd_info *mtd, loff_t from,
 		doc_read_page_getbytes(docg3,
 				       DOC_LAYOUT_PAGE_SIZE - nbdata - skip,
 				       NULL, 0, (skip + nbdata) % 2);
-		ret = doc_read_page_getbytes(docg3, nboob, oobbuf, 0, 0);
+		ret = doc_read_page_getbytes(docg3, nboob, oob, 0, 0);
 		if (ret < nboob)
 			goto err_in_read;
 		doc_read_page_getbytes(docg3, DOC_LAYOUT_OOB_SIZE - nboob,
-				       NULL, 0, nboob % 2);
+				       oob + nboob, 0, nboob % 2);
 
 		doc_get_bch_hw_ecc(docg3, hwecc);
 		eccconf1 = doc_register_readb(docg3, DOC_ECCCONF1);
 
 		if (nboob >= DOC_LAYOUT_OOB_SIZE) {
-			doc_dbg("OOB - INFO: %*phC\n", 7, oobbuf);
-			doc_dbg("OOB - HAMMING: %02x\n", oobbuf[7]);
-			doc_dbg("OOB - BCH_ECC: %*phC\n", 7, oobbuf + 8);
-			doc_dbg("OOB - UNUSED: %02x\n", oobbuf[15]);
+			doc_dbg("OOB - INFO: %*phC\n", 7, oob);
+			doc_dbg("OOB - HAMMING: %02x\n", oob[7]);
+			doc_dbg("OOB - BCH_ECC: %*phC\n", 7, oob + 8);
+			doc_dbg("OOB - UNUSED: %02x\n", oob[15]);
 		}
 		doc_dbg("ECC checks: ECCConf1=%x\n", eccconf1);
 		doc_dbg("ECC HW_ECC: %*phC\n", 7, hwecc);
@@ -944,7 +946,7 @@ static int doc_read_oob(struct mtd_info *mtd, loff_t from,
 		    (eccconf1 & DOC_ECCCONF1_PAGE_IS_WRITTEN) &&
 		    (ops->mode != MTD_OPS_RAW) &&
 		    (nbdata == DOC_LAYOUT_PAGE_SIZE)) {
-			ret = doc_ecc_bch_fix_data(docg3, buf, hwecc);
+			ret = doc_ecc_bch_fix_data(docg3, buf, oob, hwecc);
 			if (ret < 0) {
 				mtd->ecc_stats.failed++;
 				ret = -EBADMSG;
@@ -956,6 +958,8 @@ static int doc_read_oob(struct mtd_info *mtd, loff_t from,
 			}
 		}
 
+		if (nboob)
+			memcpy(oobbuf, oob, nboob);
 		doc_read_page_finish(docg3);
 		ops->retlen += nbdata;
 		ops->oobretlen += nboob;

-- 
2.53.0

