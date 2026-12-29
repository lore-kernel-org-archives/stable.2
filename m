Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798534110;
	b=Hvptkxg4SIZGToNXGvJRZ1qZlj3vHbq3mBsZZunQLv81WpGuqe491D9iOGiRxTxrj/3W
	 wBZZ5oa9DOLR8A0iCPBrkqFfDv22+gCZ4wd3davOruWC0P9eZjjXe0VbCnJ+6p6pvz2PO
	 zhjh6SWsS0PBF0Y15qprBpF5t2tH1f92iD/EuCU4N8R42BwwciwfbjPhf6ll3iQpasCd/
	 oqp8tAmZaIPmRk3m+CvPYI7UMpwpL1dn+hl4juBrw+rpc24pRcI3rVZrTQD8DkhBAmoAk
	 sndXXbYwJaT2r8NcSFZQ4/gxb0Kv2LvFKDVZWQJ7tMdoF7gudimkHdSrNv/KPFsnO3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798534110;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jRo8hc5pXUCQIgLG5BC1YRBATTx2/5V9iqi3huUPqps=;
	b=xQK3xsF8sR2KtuCfFe2TIhCICsnoH4FoLNtMkWOYhrJdUY2EYkXevJQqLD+oEwMW6SRk
	 rJKLjJMAeCw9fAUw4uX8d2kZ3HKET7DA/47E7m7AurtFGGzUmcbV/DxQXjRnqwyOmAM34
	 OQQFcG5CgRvHWqoTOEEDoLpL7t6hBM+zLRqg1JpFm/Ao9ygrdDfK+FdYudyEEshmvtXMT
	 t8P8EHwYFQ8R/J9E9CNhJu1m3bqY3cmPV/C2Orpkdlt1U7f/oA3umlWCbjlH7KlmowPXZ
	 eemz4dcLFACqH2qn+FkSwkXupeFmY7m+nfF1PRgsBPXe3zMRZrL3Yqsy2hldjBu7feQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=UQDFhsJG;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B2E1606A335
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 08:48:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B2E1606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=UQDFhsJG
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f738ca2b60so31887715ad.2
        for <stable@vger.kernel.org>; Tue, 29 Dec 2026 00:48:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798534109; x=1799138909; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=jRo8hc5pXUCQIgLG5BC1YRBATTx2/5V9iqi3huUPqps=;
        b=UQDFhsJG2+r1vFglZEHPL9dzwLvyMtT+4esLHnlGDtLCkymCeHKlLfHn1A0GUzl0Ue
         sVJIwzbxTeGjMJfiPRe/pHPLiUCFmOv2PBOh45TJjvtIFmeXxHmBj6EN8s2tX0dGNMf/
         1iuDdCZqFbprh23+BCOT3vXsyd84X2qxSJNBjWw2/BXDbA6/mJ/e14zwVtUrrLVBCbja
         QsWDCKBG9ohlrgoIWTAvsTQhGYXZ+ZCqx0Iof7YtucbAdrPoH1pmqkPtpSddJmjoFZmN
         fzWntmbeYxS1op18uZDSrVuFp8fA31ZehJAJ0HYlraVzaY/8xUVUIT2syWeF3Of1gZKv
         HY9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798534109; x=1799138909;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jRo8hc5pXUCQIgLG5BC1YRBATTx2/5V9iqi3huUPqps=;
        b=jGTWMqN20dEzHd2r/xqiUvv0lVVNXqsPkG7lv4QHtQ9udRGUsUD/GfaPTzwn8p57xi
         yVUTs1ShOYjVqpBUFuwxNugOEFskun11LtOcVLeMK6smiL9I/C83PW2I6QAhGrE4FqeJ
         o+g6OKG0eNwWnQk2IMBDoPn2QoExS7s140PAJEaj2PnT34vt4UEBqci6hJ9cHoIZFsmU
         3t0ihfMx6rFj3h0q5PVgxeG9fy9vwZ+uWtw3L5LXJgd/QX9OLfSf+h5SwqjCmReBVT4X
         op7CutVe1Auh58t3molKZs6v8Y4d67MlcgsfEJiqQx6GvR7FF/cv3KBYkSlwcDPjnqIM
         jafQ==
X-Forwarded-Encrypted: i=1; AL+hErHm6zeOsolxbCFew50sbrzbnJ50Pv9vsvV2s0KaE4khZqIxHYnQ86Yo3ODeAg1ef/KLchh8EWQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFqAqnw9wdB6ToJDtbXN5G3guD1VE7LiRgFCTP3Aqwpnb8sijzZ
	E2gfYGg4j401vX75BExvQkvJTChOdAWSUhpI+sra23tIcnvro7XJyeLY2G9zYiXVkVIQYcGsolY
	bTcKBc84=
X-Gm-Gg: AZFdTZfV0rh1BjZtAtOO7RlCqVNIhbn1nIsleAVz6uIGboOpEFTPgaUbQ2EwnkUHFvs
	Ng4ADc3UNUdiZJUFnX6sISZ97vu+YRfmTkAVo0jCftdv7tTt9kxUZyKKFgHNu2SRAeFDPVoQ5FY
	OYLRT+ZD+KM3bYry8WN1kOxF8W68Psr2huezeiL3NlUJR29urR4CJx4TlwYVWaEpnqriOLR8laI
	TZLA9TUva8EbtIUg4qMI9SoklRVq7BvkwWM2mNB3C7Xmx5jhg1DKwmLBRwF3ckBjxJVqIpWHlWN
	4psRakCMIH71TmAV2Ce84RsP51RZ/vPzHFzM6IJ2Ygu2ZkI0uIKNStfoKXeO7AbDjtUjUWvsqft
	+IwjyTPVyoQkMudmxPxAD9JYMgtMIKT0FyxF+AOWGBLsM97Lk/FmNfZglOerzkTub3tmQFLeZUz
	Na1tt5i9mJ62A149Q07kTmghosDF+UWsWyiVZincMPXcNIwOV9z5VgnioA5nMFOZmyLVIx1JFD6
	FEl6qz6RY2QXu9gZTHcVjY2ppSvL34HvInJDwN0nYRY305pc3FUZSASgnY4J7mDjXoIjCz+0Sbc
	49r7RCtfTePz87s7QB29/sRFVRgtz77acWtqZOJp1ZnGBPLkC9x3eIRcic0iwOoYd/l9
X-Received: by 2002:a17:903:950:b0:2f7:6c4b:d629 with SMTP id d9443c01a7336-2f7723f39camr166136265ad.70.1798534109464;
        Tue, 29 Dec 2026 00:48:29 -0800 (PST)
Received: from localhost.localdomain ([2a01:e0a:1264:e140:4d18:9bd3:e16:ab6f])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7c58b880fsm84065465ad.15.2026.12.29.00.48.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 00:48:29 -0800 (PST)
From: Jean-Michel Hautbois <jmhautbois@baylibre.com>
To: Corentin Labbe <clabbe@baylibre.com>,
	Herbert Xu <herbert@gondor.apana.org.au>
Cc: "David S. Miller" <davem@davemloft.net>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Jose Nieto <jnieto.alaber@gmail.com>,
	Alexey Romanov <romanov.alexey2000@gmail.com>,
	linux-crypto@vger.kernel.org,
	linux-amlogic@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Jean-Michel Hautbois <jmhautbois@baylibre.com>,
	stable@vger.kernel.org
Subject: [PATCH] crypto: amlogic - Fall back for segments the descriptor cannot hold
Date: Tue, 29 Dec 2026 09:48:19 +0100
Message-ID: <20261229084818.254853-2-jmhautbois@baylibre.com>
X-Mailer: git-send-email 2.47.3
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

The descriptor length field is 17 bits wide, but meson_cipher() writes
the whole segment length into it. From 128 KiB on, the length spills
into the next bits (DESC_LAST from 256 KiB) and the request succeeds
with a truncated or untouched destination: an in-place request returns
its plaintext. Hand such segments to the fallback.

User space cannot reach it: AF_ALG builds its destination page by page,
and cannot select this driver since commit 7524070f26d8 ("crypto:
af_alg - Drop support for off-CPU cryptography").

Found by checking each request against the CPU implementation. On
S905X, cbc and ecb segments of 128 KiB and more mismatched; with this,
all sizes match and the self-tests pass.

Fixes: 48fe583fe541 ("crypto: amlogic - Add crypto accelerator for amlogic GXL")
Cc: stable@vger.kernel.org
Signed-off-by: Jean-Michel Hautbois <jmhautbois@baylibre.com>
---
Jose, Alexey: patch 11/35 of the v15 series [1] fixes this as part of
the rework, by capping each descriptor at DESC_MAXLEN. This patch is
the small fix for stable. It conflicts with 10/35 and 11/35, which add
DESC_MAXLEN next to DESC_LEN and remove the loop it touches: keeping
the series' version resolves it.

[1] https://lore.kernel.org/r/20261202100714.115460-1-jnieto.alaber@gmail.com

 drivers/crypto/amlogic/amlogic-gxl-cipher.c | 4 ++++
 drivers/crypto/amlogic/amlogic-gxl.h        | 1 +
 2 files changed, 5 insertions(+)

diff --git a/drivers/crypto/amlogic/amlogic-gxl-cipher.c b/drivers/crypto/amlogic/amlogic-gxl-cipher.c
index d78815b0547d..3e30a6442c6f 100644
--- a/drivers/crypto/amlogic/amlogic-gxl-cipher.c
+++ b/drivers/crypto/amlogic/amlogic-gxl-cipher.c
@@ -8,6 +8,7 @@
  * CBC and ECB mode.
  */
 
+#include <linux/bitfield.h>
 #include <linux/crypto.h>
 #include <linux/delay.h>
 #include <linux/io.h>
@@ -44,6 +45,9 @@ static bool meson_cipher_need_fallback(struct skcipher_request *areq)
 			return true;
 		if (src_sg->length != dst_sg->length)
 			return true;
+		/* The descriptor holds the length on 17 bits */
+		if (!FIELD_FIT(DESC_LEN, src_sg->length))
+			return true;
 		if (!IS_ALIGNED(src_sg->offset, sizeof(u32)))
 			return true;
 		if (!IS_ALIGNED(dst_sg->offset, sizeof(u32)))
diff --git a/drivers/crypto/amlogic/amlogic-gxl.h b/drivers/crypto/amlogic/amlogic-gxl.h
index d68094ffb70a..7c403519a43c 100644
--- a/drivers/crypto/amlogic/amlogic-gxl.h
+++ b/drivers/crypto/amlogic/amlogic-gxl.h
@@ -26,6 +26,7 @@
 
 #define MAXDESC 64
 
+#define DESC_LEN GENMASK(16, 0)
 #define DESC_LAST BIT(18)
 #define DESC_ENCRYPTION BIT(28)
 #define DESC_OWN BIT(31)

base-commit: b4ad2021a7c1b66188b13649a5b6c10c13dd6f56
-- 
2.47.3

