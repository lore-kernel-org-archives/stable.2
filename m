Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798653129;
	b=ZSNljJeJ4sFGwIAQI26mduJaLdTeXYSN0GUdGOXlcGpntgtc4g2ibROFnGgdsdm86+mx
	 8n3Lw8ngc10hrCS5TaVTxCp+9x6iPr9AA4RspPQDybo1sk/nSofppBRDOcsxl9DWbSKZU
	 77KD0Ix20/hl/SaKEAa2uVQSLVJeWxY5a2bOFwRWAEixcQfZapI/81Sly6hPoNIWF75Yx
	 xtULH9jWYC5Vipl3wLy6W+IN5ViLW2IeX4/k7Y4kDEbBXJsfMZos3oGq/CD0qH72wcUna
	 YMB/4d6zjQn8VAKQGBFdULVqU3OORpRBqq0Ggey/Jpp0qktql2Nav5iXh0BZXkXdwJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798653129;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8yZ3JQn9UoU2hB49YMdnq6LvLEEelY18YhMgfk9q1Xw=;
	b=aaQ3/m5G4VJR94EmrDxQkRy7c3Tzw3FTljBo9/skLTLXtHbVBaECsK11jIpfHwn0CN9a
	 jejpAIFFlMvTaxAjdNE30FsKMP5uG0veV1Ih8ZHkR2PdbmZSUrCI6oB4uD5/ch7rop/0k
	 PRjdmAAasWFLFGZpXde4g4W8BtnRNTevGoFRewDV9/4nI9csOV+gifYyNnCbIEpxWC8ym
	 Xz498lAGDgKx8Kzl+kSK2JU4JYEGhp5BWyBC3otg8aK+EsNnuj11KdqTVchgSojaDm0Qi
	 FhaBugjsXGd2jEUeRuoSMK1tU6pp+h3FbmK1/A/7aHPY1L48kGXbrgo0nLg9uD+QysQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jl++OOJb;
	arc=none smtp.remote-ip=209.85.215.177
Received: from mail-pg1-f177.google.com (mail-pg1-f177.google.com [209.85.215.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E367606A683
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 17:52:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E367606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jl++OOJb
Received: by mail-pg1-f177.google.com with SMTP id 41be03b00d2f7-ce150734d53so3530864a12.0
        for <stable@vger.kernel.org>; Wed, 30 Dec 2026 09:52:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798653128; x=1799257928; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=8yZ3JQn9UoU2hB49YMdnq6LvLEEelY18YhMgfk9q1Xw=;
        b=jl++OOJbfTHCJvjT+C2xcuxLAH5NFULRt1iwzJUwuBmbc/RFagFzqNQrrIuPoy2ynG
         ZdT3LBapJUffo85niOxon+lhcGVWaLXFaH5tqmmm5ihzXN8b8PNWSDXfA1xcuV2ny+nF
         S4dV4+DT1nGMBd/6iffukCFx68uFy//ZtcXF4ncbDTOLHuOAC4WCtrsoXwHwN4qczOUr
         xQCfATY8ADooIM6AHifkh4uN4UxtD7YlsAY7xlSRiZJWCyzBGFw5FKBKD0KTZtnS9bgq
         jd0pg/KvLUdJ1BBeygNRW1tC6wL8xI46E8KxYedJAlz80ACoYtRlddDTRLz7sEeS0625
         SFKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798653128; x=1799257928;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8yZ3JQn9UoU2hB49YMdnq6LvLEEelY18YhMgfk9q1Xw=;
        b=TYec01o4yJS3cCLBWQADBh0h4z/spJ3OoB1CrbwgafoBLjACjtKDUOKJufDcMJhN3H
         do0F9CfiYYLwQh64PdVdJfoymVmLWx31/YlYRNMtkpfkqDrpzCKyN7gFStYOHpbvza7V
         0pOb18CvicL1iqcTMX73q2IaXLx9aROTkHQA7BP3cdx56e3RRVossdfYtoMnldeCMHbM
         4ExKqeD1z8yX8U58V3VxKfr9h1RM9tu/U2g/I6B4C4eahlmLKuRmLrcBjUD8BZBjTRpM
         Y0bsj9lT2zDzQq9nWXXWoq6rheGBHX2fbfFMg5/QFjC3XIC+5wPtubZx6KR0b3qYWr5y
         +KIw==
X-Forwarded-Encrypted: i=1; AL+hErEiRw/JjI3nGTtmxHqeuueXlVTXLJllXnYemCPsa22rcm9R65TSdye3YdfHrfZnKhgzrY3a/Dg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFBGeknzOWI1WaVM2My+r8Bv9SxWVcauL3M86x37ZiqtUYo7BHK
	UZByD1EX7Dh/NW5/SOTAt2spT9v3iJqO7ggvAZQ1CNOsAcTxCepzmPkv
X-Gm-Gg: AZFdTZdIbC5/QOtImeVL9q9PXzaIJovXy3KYIMAlL9JpCJeeBJ1H/dyIfMgOC6Um/T+
	1FT2FrGr/0w6MhqU34EF06HeiAR+TJHrTtJ+Eeb5ONXS1H5nXAWqS2o8hCHxaTt9BIIO5vE9qF9
	O8ddqfSw/EHyBXKOFphGU+dUvdBBYArtd9423qZ8q20AC2enjCkdVPoBJw60K1VsryM8f80bf3B
	z9GZmhlkmic3BfPdaV39k0s+y+AvwX/Gf+U0v9T5X+AMryCsN+qTYo3aZ8vkAp57zZRpvtbsE59
	/DN/3V9h9E3Y6Y68FrQGPm/z8EyqNjQ4CEextDDB1RRqGpi86RpFJx0/r3ddq+EWRGF7/xGJlPM
	fXR9wECOgViAnBgK9EJLYxYLPyuWNZ2wydJ9LykUle8a6PTHOK/L7O6gTOtQfx+Ksmhzjq9hAWW
	5P15EbLTodG+P0js77a5MXvFSK9M+fGpl7otqUevfkQDuTO87HIBiFyAo0cDeNg2gFp7dpSxaOq
	tySlKhi5AVHputcsD6ZooML8JuJMNEEVGWYNtvNia4j2lbkhZLiUw4c2uutz5QcpOWmVW51tRsG
	r9gjhf4hoiI+HHwyyOis3boycf+MNKZAxTY=
X-Received: by 2002:a05:6a21:e081:b0:42e:e47:ee28 with SMTP id adf61e73a8af0-430dd41c110mr24189551637.30.1798653127720;
        Wed, 30 Dec 2026 09:52:07 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d143acbsm23761849a12.11.2026.12.30.09.52.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 09:52:07 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Krzysztof Kozlowski <krzk@kernel.org>,
	Vladimir Zapolskiy <vz@mleia.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>
Cc: linux-samsung-soc@vger.kernel.org,
	linux-crypto@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] crypto: s5p-sss - free IRQ before killing tasklets and disabling clocks
Date: Thu, 31 Dec 2026 01:52:02 +0800
Message-ID: <20261230175202.1827173-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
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

s5p_aes_probe() registers s5p_aes_interrupt() with
devm_request_threaded_irq(), so the interrupt remains active until
devres_release_all() runs after s5p_aes_remove() or a failed
s5p_aes_probe() returns.

Both s5p_aes_remove() and s5p_aes_probe()'s error paths call
tasklet_kill() and clk_disable_unprepare() while s5p_aes_interrupt() can
still run. An interrupt arriving after tasklet_kill() or clock shutdown
can access unclocked registers and re-schedule pdata->tasklet or
pdata->hash_tasklet, allowing the tasklet to run after devres frees
pdata and unmaps ioaddr.

Unregister both algorithm sets first and call devm_free_irq() before
tasklet_kill() and clk_disable_unprepare() in s5p_aes_remove() and on
s5p_aes_probe()'s err_algs rollback path.

Fixes: a49e490c7a8a ("crypto: s5p-sss - add S5PV210 advanced crypto engine support")
Cc: stable@vger.kernel.org
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
Notes:
  Compile-tested on x86_64 gcc 15.2.0 (CONFIG_COMPILE_TEST=y,
  CONFIG_CRYPTO_DEV_S5P=y/m, CONFIG_CRYPTO_DEV_EXYNOS_HASH=y, make W=1,
  0 warnings). Reproduced pre-fix KASAN slab-use-after-free in
  s5p_hash_tasklet_cb and verified 10/10 clean iterations post-fix in
  QEMU with a DT-overlay harness; not tested on physical hardware.

 drivers/crypto/s5p-sss.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/crypto/s5p-sss.c b/drivers/crypto/s5p-sss.c
index 43b1482..7dcbf92 100644
--- a/drivers/crypto/s5p-sss.c
+++ b/drivers/crypto/s5p-sss.c
@@ -2271,6 +2271,7 @@ err_hash:
 
 err_algs:
 	crypto_unregister_skciphers(algs, i);
+	devm_free_irq(dev, pdata->irq_fc, pdata);
 	tasklet_kill(&pdata->tasklet);
 	tasklet_kill(&pdata->hash_tasklet);
 
@@ -2289,8 +2290,6 @@ static void s5p_aes_remove(struct platform_device *pdev)
 	struct s5p_aes_dev *pdata = platform_get_drvdata(pdev);
 
 	crypto_unregister_skciphers(algs, ARRAY_SIZE(algs));
-
-	tasklet_kill(&pdata->tasklet);
 	if (pdata->use_hash) {
 		crypto_unregister_ahashes(algs_sha1_md5_sha256,
 					  ARRAY_SIZE(algs_sha1_md5_sha256));
@@ -2298,6 +2297,9 @@ static void s5p_aes_remove(struct platform_device *pdev)
 		pdata->res->end -= 0x300;
 		pdata->use_hash = false;
 	}
+
+	devm_free_irq(&pdev->dev, pdata->irq_fc, pdata);
+	tasklet_kill(&pdata->tasklet);
 	tasklet_kill(&pdata->hash_tasklet);
 
 	clk_disable_unprepare(pdata->pclk);
base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
-- 
2.53.0

