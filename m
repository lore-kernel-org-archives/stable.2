Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795898906;
	b=J+Kcca4QBELpMiNr7fYmp1JeDPJHbdv59wPHADzw+bWD4h0Fao8qToxk5YlEnA5XYmYv
	 +AQzuODkO7fqPIpOmeHr+1zdV4T5QO5UBWKdq51rFPKNJelM9hdgMHbICMHDVRVI1eMD/
	 DZdLeT4U2V4QR0RMmXK3lc1AQGV7EoletgF8LDLUMD4e7iEDwUY5lCAsS7blGe+6YKLwk
	 4Lv/Vul0PKb7yx+r55l9/50rO/2VqYxFGEbjjIFkcHqKdOLwm6b1ER5DCj4p52sFHPhb/
	 JWcWoL6Afuqi/umy8uCEGdMDHv32yS3pGqGoqZ0qKAbbNYomThNDTbsg8Z26VY0UeOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795898906;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YEIOmdONe37RhIWuru5PWrPcaCmyPrb3JXUJ+Va48sg=;
	b=H0BUtYbIBesEsHC/2LTddeKKRAXzMwfHNIHBriNTowdmWAtP44FOUBLJp3N8ev01k/ty
	 Q2iXEZFMdxhloFBTuuWbyTfsMJMC9G461ZoCqAgrAZxT1BzQ0pu7urR2F18hblmDwv40U
	 SUEY0LM2reOytaiZoklRz+pB+C8sStPYH+gwHAKLY2xG5j3kfA1+fJblhvHk81aym28ir
	 yy61siGIOctmS5tXEXjHXAsahn5OF7aZrlMLJEj7AVhS3N8/P7S3EUfOoPJ6IG7h2gMFm
	 xkICBCwdh4WlQjDYZaYtyVeRyeuOPZ87ASvt8xxPZbMEcuiXTjMwUnNnXGEnYCgbExg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ADYGFosc;
	arc=none smtp.remote-ip=209.85.222.170
Received: from mail-qk1-f170.google.com (mail-qk1-f170.google.com [209.85.222.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B128606A31C
	for <stable@vger.kernel.org>; Sat, 28 Nov 2026 20:48:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B128606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ADYGFosc
Received: by mail-qk1-f170.google.com with SMTP id af79cd13be357-94960131b30so828764785a.0
        for <stable@vger.kernel.org>; Sat, 28 Nov 2026 12:48:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795898904; x=1796503704; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YEIOmdONe37RhIWuru5PWrPcaCmyPrb3JXUJ+Va48sg=;
        b=ADYGFosc6w7L4CeHQxpjFDPt+GWFEqJa88YkKmwPxeKEkS4tb95ObEUPuBDkthjFg+
         kN+1wLsJfYOOIZUZJftfwIt5QAML+hLc8pW1iAkyDFfG3ULdLPaeZnMMbZP0r8L4Rf/M
         0TUWcHhQgjQMdzqvcAndbt0dqu+sR09/W0GMnTcXA7evLODKYXrlbgQqUAw58dEb/NYc
         ivQwwSuvBG050NvN498NxseblNQLPsBW39a1yABIVTAgu2FADOHXEq7OQfhiOh2F8Ew+
         Dvxy+0t6V3EYdHTHX7czuVJyXXroijv/k0iZ30tvG3SXulXksEC0LuREBcMtH6NUwGKu
         nemA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795898904; x=1796503704;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YEIOmdONe37RhIWuru5PWrPcaCmyPrb3JXUJ+Va48sg=;
        b=FRMCZSmXSArVLaCIYy7yTXWX+62uXQixGpaMF4Bx0vb4aYsR8+LmHcF4kb3XjPTOcy
         QaUNBynMVvGoGH8LGzhTuNfYQwdznpsEq3mJOYan18TJda7wuhWamu7cbSaL/JCxxozb
         GtNGKVpiUrDiEFFB6mxwYIEfq1kDgI2p4sqkAvo2lbPCOYH1Gut0s7lhKFEg4UhVOivX
         agaeJfUc5yyWWy12GptYqlCSCWSMUUojgcWTHUiGFMTCsSLjKNvj4SjymmRt+SZrK0YR
         BM1K0nS/+j5+MccmBUgcTdPTvEs9W6lUW94T2RyeljJ1vqpXnXRRxRTheXltB6bvDAvc
         IaVw==
X-Forwarded-Encrypted: i=1; AL+hErHcGX2l5iuWbWTtuvD9X0qdaxPX8dtvqiHPiiqq0BKE2pLgTEi1OkyP6cFtAQmCeOE04LXbjps=@vger.kernel.org
X-Gm-Message-State: APuU4Z+TjEOSd2Rl4LJbxtko5QlR5w3Wz+WmiDYqrQpL/IC1JWdLlJuf
	glLVdD4PyI121i7hm0JcxBNEAtOwc3kVjAC+W0HFxTduaO+OdkwISv6z
X-Gm-Gg: AZFdTZdKYtmIgGFCEi8yqTfUUctrH3uFD0VaNTSodLV9riQ6Yyb9eahLh8bsyqmYGJU
	SlWZFBkyQQWAfGMSt+2G72TXzYrIUrVVKqiMyVKvWdPyc1eqMtNovSTJAVeAs3OED9TJcr4RaNn
	jEhfikvisNpBFA738x8rLLYxcKQ5575K5ZF67KwCHrqMli9eBk/uFqV4qU+5s+4CPo0xy07eZdf
	iI8yfDE7gcDWnHgxRPBK0/gb4a4la0iu2cav0IsuIw35zDtdYgAlQVRMxDvPirfQ4qK2BQYhP42
	1huOB4Gm3ZFAJEcPHxhlSicjOefP06NSUWSdauGuwDS6X+4rjItgaA1gis5FG/g/HXDKNcjqvPv
	L9uWSGB7WpTB3aNWtQC4n6GeQTaqTSeVzPdY9oSjxuAzyuwQvK0cWw4REx4lf+ZtVbNv/1G/lvr
	gNFMFGhHyaurRQFeFpaCJ7LNEtT/QDQEJh+DMaKBPHLLC4I+9cVfHo8w5bmCIt1S12mKc5xmOyg
	rT0XhiUJuAc7CTmv88d5FaJQEq3YbDrPH/q/y//ZGT9JQjszCddvlFiKQ9k8Ht95Xlmf+LohwzU
	VxG8qERIxMkyu+3ODbClCdcphsP5WTqTnyV5w7/MowXk1kQMHH6B469zjD5wfKWIlsVOSllLWWw
	qWujAH+s1xSBn9B7XEb/ihxVlrmXbuT91RZko
X-Received: by 2002:a05:620a:1724:b0:949:71fa:5b0f with SMTP id af79cd13be357-949baa053dbmr5182999485a.61.1795898904079;
        Sat, 28 Nov 2026 12:48:24 -0800 (PST)
Received: from BOOST-MACHINE.localdomain ([163.252.152.153])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb349db3sm2129739885a.7.2026.11.28.12.48.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 12:48:23 -0800 (PST)
From: Timur Kussainov <kusainov.timur@gmail.com>
To: Herbert Xu <herbert@gondor.apana.org.au>,
	Corentin Labbe <clabbe@baylibre.com>
Cc: "David S . Miller" <davem@davemloft.net>,
	Heiko Stuebner <heiko@sntech.de>,
	linux-crypto@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Timur Kussainov <kusainov.timur@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH 1/2] crypto: rockchip - fix inverted hash completion poll
Date: Sat, 28 Nov 2026 15:47:44 -0500
Message-ID: <20261128204745.1044083-2-kusainov.timur@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261128204745.1044083-1-kusainov.timur@gmail.com>
References: <20261128204745.1044083-1-kusainov.timur@gmail.com>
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

Before commit 37bc22159c45 ("crypto: rockchip - use read_poll_timeout"),
rk_hash_run() waited for the hash engine with

	while (!CRYPTO_READ(tctx->dev, RK_CRYPTO_HASH_STS))
		udelay(10);

i.e. it spun until RK_CRYPTO_HASH_STS became non-zero (HASH_DONE set).
The conversion to readl_poll_timeout() inverted the condition to
"v == 0", so the poll now waits for the opposite state. The return value
was ignored at the time, so the bug went unnoticed: the digest was read
after the 1 ms timeout and happened to be correct.

Now that the timeout is reported as an error, every hash request fails
with "HASH idle timeout" and the rk-sha1/rk-sha256/rk-md5 self-tests
fail.

Poll for the HASH_DONE bit, as the original code did.

Tested on an ASUS Tinker Board (RK3288): the md5/sha1/sha256 self-tests
pass, and 300 digests of random buffers (4 bytes to 1 MiB) computed via
AF_ALG match the generic implementation.

Fixes: 37bc22159c45 ("crypto: rockchip - use read_poll_timeout")
Cc: stable@vger.kernel.org
Signed-off-by: Timur Kussainov <kusainov.timur@gmail.com>
---
 drivers/crypto/rockchip/rk3288_crypto_ahash.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/crypto/rockchip/rk3288_crypto_ahash.c b/drivers/crypto/rockchip/rk3288_crypto_ahash.c
index d3482619a..922980b66 100644
--- a/drivers/crypto/rockchip/rk3288_crypto_ahash.c
+++ b/drivers/crypto/rockchip/rk3288_crypto_ahash.c
@@ -325,7 +325,7 @@ static int rk_hash_run(struct crypto_engine *engine, void *breq)
 	 * complete.
 	 */
 	err = readl_poll_timeout(rkc->reg + RK_CRYPTO_HASH_STS, v,
-				 v == 0, 10, 1000);
+				 v & RK_CRYPTO_HASH_DONE, 10, 1000);
 	if (err) {
 		dev_err(rkc->dev, "HASH idle timeout\n");
 		goto theend;
-- 
2.47.3

