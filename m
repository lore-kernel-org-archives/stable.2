Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796449779;
	b=b2Lg6Uzt3tS+up0znIJ57YqHR1SWE3zxDYVLMI3Gq7CJsNqjOWp1QH7u7j5MesdtGwvE
	 4lVeZZLHuGJ/5zst3DWXfxtFnhB1UuFB5xhcoxtHt15SIIG7Nc2kerD7Goj4vkzAoo+pH
	 Yz9vHns7Jkv9zWNcH3PZ0Wm+5Bw69r1T5hPJowVvyXngP2e19MfU1m+HmVwED47B8G7+g
	 +9SJtVyC9wf8n6kE3Soto9iDxB+v2j2pWdAjAmIYzKSR8aAr1BEC24WCNQIxyPL69JV/v
	 PeQfl5k8SLC3M8Ozr+GiMa8hh0b86UFgFpV+sXDn6xCnIzZsoAwjRWyW/wmAvpkxIeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796449779;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=Tde75sz3jnw8ROO19AkzKLCynjD/zEtBxzxxxq1DF9w=;
	b=IFa82/pIioo/3P7BcZKm+xuGUqsrY1/xx/5Nj55Dnnr7z01CPQl9OnOe596AX4KuKitF
	 F1+KB2Dzk2N4MiolTn2IG4NIWKnL/k+2BM3oVbKltvJk8lRnUfQL8+E1C3PR/6a33SEgd
	 sp/liiAKRPMQVvTjlpCgkZXQp9AtISHFmKxWDeMNiWsbpsvn074d7a6t54XAuLp/YJl3A
	 H8t0utKs45HlCyg8PGYk8D6uBzxdEc526ZiSx9HfXlnbgxRUIMOSHYZ/pwFYJnUaojcQg
	 1LdrNPFga2Slcpr9YXvzl1MxHXCu3Ej6MgCwaOP1fdAZ+WR60gTL4dfaTPacMc8ZnRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FJZ363nj;
	arc=none smtp.remote-ip=209.85.210.50
Received: from mail-ot1-f50.google.com (mail-ot1-f50.google.com [209.85.210.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5131A606A32D
	for <stable@vger.kernel.org>; Sat,  5 Dec 2026 05:49:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5131A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FJZ363nj
Received: by mail-ot1-f50.google.com with SMTP id 46e09a7af769-843b6f8e2c7so2476001a34.1
        for <stable@vger.kernel.org>; Fri, 04 Dec 2026 21:49:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796449778; x=1797054578; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Tde75sz3jnw8ROO19AkzKLCynjD/zEtBxzxxxq1DF9w=;
        b=FJZ363nj7Rb0e6DfgsoyVR65monA4FQW1xJtrTjV9/+KcQeZrgFazTzDt0XxbVqN19
         tldY4P1oxotALsRu215cmn26TLlEoOZSUKyU3nnxUcAELr87u10uOkScm023GH1g8+l8
         0t5dufeqCZlWE/4EA+dlerjPQB51DsJNKTrp8yKR0dtt+SQS6ldDrr27b8mQDRqp0xzP
         8KtMFzgWbpoLr6qyicWJ7B4CsctY/itoI8wbG3sXk2KI9wxydfH2VTy+3SkuUK5g+44c
         GBkhA2UOuGspXeXGXrcJ3c0M6AqHb/Mdlko0giKIlQ/0yYze0CcPT4jKLsFfUKAfWBm8
         jnuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796449778; x=1797054578;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Tde75sz3jnw8ROO19AkzKLCynjD/zEtBxzxxxq1DF9w=;
        b=oo/+Sl7Fy2uVcJYk1VokhaanM3iAWTlJPA+wSG9sETdApa6urj9whRVvlc3PUwi+Yw
         uzcS9Z8ehKjY7vnZr0tlyP2UWIUO/nnYqUYuTE4jJNhKjb1jYJQRvtd6XKdO1o4k80g/
         oUAGfZ0D6WmRPvkWLPgcUoqeT6BM8v+QCRRVtsiH60xmk8LIp4lG2/FtHlVlH4wUvzGA
         jRYfUi1RHWd9nYa75ri2qZXk+/Cyb6VbTFlHj4ZtGyPfxLGVOaNOaMsvrssnqb2ns95K
         EhcLoDGFGOz2d1WZkAUWpfIl4ugpgn40WjWq0hRjRn8RD0AGtkhEM9wPT8SVDWJ3AB60
         ThjA==
X-Forwarded-Encrypted: i=1; AL+hErFa59gQSCfhdm5v9PM6jap34WKYtOLRWpHjYrw7A3mn4lV3ItLAxMqPqXGxpFdR0h3laxqC8Y4=@vger.kernel.org
X-Gm-Message-State: APuU4Z9RBI8tthNFH9ENlEyDtUzWeyjzmpQFwq2aIAc1Ef1qgA7H7C+I
	hfIE05PKLywUKyNO6qRncci9802yRCBApdJFDPdjeJdt0cu0e9+63mWp
X-Gm-Gg: AZFdTZdVnh/h2BZDq+NVM3K3bjiU9om/62/CYoZJDOBxYp+0mFdwn9Ae7L5xt+kqi4g
	RjkUi0DsWZKd68M3ZG/L3oSVS0ZAoi2UASQjKtlhZ3FdneyG9a1z22ItfGwkTmDZ9OYPYQJb1ot
	5zmuS0pa8ccJEIaJkmWZBAAD+Nn/gLXm3UiDIjJAz5yAmiADRXOGxT63RESLv2hgx9Hebuagcds
	6tsphvldORBK2ohxDzFhGT7hxgd8CqUBFk3ZQA7t6+Y1mdxzC5vkBXo7iwKih1Se5by+sBUR5ZH
	aWBXFKZ6sQYzlRM/baPsBV/zRjRq/2zDOAUF2vVUAbPHIITDL2mURY62JJNUhSnlxWrQTRwQ5bb
	fqUyCta/dVZMR3Rh6b41AWTuGBZCQq/N/wciGtLZbgc/feHGoGdvD7z1q3zrn8mw/fwnk+Y6ggC
	TT9iG5a/DWJPo5I8iDBFbKKmd4BPMOJUdjzq77fDk2vcvczSyi2gDpRNyalT1bXnFfkSBS3ha2V
	2dlWT3Ltwixn7GO5iHzOxX9Yn3ExsDRH8FnTeLqp9zghmPHDzeJcR50sNuWlQhVBYUFGKbesYtG
	QvktQs/zTuxnpFzWs8ftXwsoTYsiQy6Tj6bhiRjavexATdLSNhtvm6runS6Q3BzhPZ2hfrmc8do
	T4oYfWwSKrEOfIAetr6+hccACaFcQMrujBY7cr1sIFn3GmwGJQaCapWp9H7UBmRrHowYFnGSG0o
	Mlsd7GIa+TNHcKEfOTYWbHYyCuHW6dNNbnRrcRzLCGrgZZ371LcV1+OyI=
X-Received: by 2002:a05:6830:4391:b0:80c:4d85:9aae with SMTP id 46e09a7af769-863f89a52bcmr4959921a34.15.1796449778289;
        Fri, 04 Dec 2026 21:49:38 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f8331d0csm3931160a34.21.2026.12.04.21.49.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 21:49:37 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 04 Dec 2026 22:49:29 -0700
Subject: [PATCH 3/5] mtd: docg3: correct BCH errors in the buffer holding
 the affected byte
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
Message-Id: <20261204-submit-docg3-oob-fixes-v1-v1-3-ea0bf6c535ca@gmail.com>
References: <20261204-submit-docg3-oob-fixes-v1-v1-0-ea0bf6c535ca@gmail.com>
In-Reply-To: <20261204-submit-docg3-oob-fixes-v1-v1-0-ea0bf6c535ca@gmail.com>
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
index 5b03a596e100..5c1d667c8f8b 100644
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

