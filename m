Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798537968;
	b=q2i66Yk0NJOW5TojLLhchgnrK2jvJjeAC4K6r6rtv8DlX1Y/hAYKNsCtgx2VcWXfkXX6
	 FJuzoQ8AhdB8PZYjvXeElP8nA/UDKUCDLhyNbX7+lrcg5A2wN65KiqfYui7s/X2ElKQhv
	 xTjbxm02E6k5d/4Z8gWNk3Ix2fmvmkolvU5Sae0P/Rf/obLbBCR/N+IzxJmcDmOw+A79K
	 +tJ0d0KcfnQV/kvU4fQKXKlbUnXyBAGzUCjOMs70/c3fjvSCmLmHD3xpPhLzhU2el75OU
	 nnSRvcLMLIDcOlYUQjDC3FDmu6uETytgRrNlW4Nr09eNB294AzKeXR5pNrzlmdNrXtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798537968;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bKZu2x6ZTfwAb6Ao59CiToplOK/qeB4WkrkPjrs16+Y=;
	b=sBm9yhRySk+2t8+bz849IVAWpNu1UIoT5EA+t6EsfGVdNRpcKp/y3Z4XAhYy4LrU5F/R
	 yW0ZlvBE9yirSvcicnM4bEc9Qxy4YhonFmPTUAbFivmB12jLO5Nuvk/97FtujPklE7buu
	 jEryb6O4NvIyTN3uWdE4R3NAydAAed+k6CF5icELiUcuawJHJX4TvdnjCv06w00w8zw/N
	 Ct7ep6gY+EiBj63hyIFKGRcv/tZDZor7xisrdEmWqIWoYl7y0AkmRiTNdG4GaI5oYMCUL
	 bCVjgQ0zou7OgkonGeXrXbz6X2MeangkgKF8UUKxU3P43G1llsTzGNj4ZAOpj5MU1qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=CAjHrQwr;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5943F606A682
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 09:52:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5943F606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=CAjHrQwr
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bd8159a322so47328655e9.1
        for <stable@vger.kernel.org>; Tue, 29 Dec 2026 01:52:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798537966; x=1799142766; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bKZu2x6ZTfwAb6Ao59CiToplOK/qeB4WkrkPjrs16+Y=;
        b=CAjHrQwrkDVLt6+fhWxsusqD2xU+cIrVKJoRQBsADdOJmdjMf/ozEtTdIOBbmxH6c2
         ssizGlfhxCtotf/Au+TVb/H0CHvn0M3+Il1sSKIWgeItEFA2aqUuj/X7UsLHmQ4954E2
         T/7WzEZdnCt8KaXbpp3rzXQwsq/+kxxKuCGB7bcf5Vxb+PK+/x47Ew2jfaUQCxUl5Pvr
         MQiNf8WTzS3jaWo0Xw7SxEyYnqYmw1RP/gpd0bE4z9u0J4gVq/dYpvfK/SXEDOaZMK+v
         RYh/7Oxd3n8/crZ96k86wgaXx/XuBNmqPOlnLjSLJKR8XofDtZ/BoWfCcnFD5FpQNxEe
         kdyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798537966; x=1799142766;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bKZu2x6ZTfwAb6Ao59CiToplOK/qeB4WkrkPjrs16+Y=;
        b=kLSRF6ijyTp+BQjnOl9R1qKh4yRE82oTs9/sVwcsKE7YYjlvFNL+J0eSLVeA6ravX9
         wDq9W0GpyEuFydHEUfaP9kAjvqM227uezVbcNMYdgjxBpCZVdEQLZkhICtIipMHZWB8n
         2RAdOpb4oXWs0ax5r405epUxqkg7ECnDduQsOWJWFYcFN9itJS1jDiUnYznd/hSoobZL
         cJ0fIjQ7xDgj0rQzxuGthxGnTvMeMRfwnVdvgVH/w1rj7gbhPEM8/F0RkwXyhTQjY6o5
         bmHpns50LYzy3oZOHdQ/ZEjurpTxRLU+fMyD0oL9W0w/18QoJMt32Iywl881y+cp5Nzo
         cunw==
X-Forwarded-Encrypted: i=1; AL+hErGHcHnL6wReI2860hgTlUo1YuWHFrq6M31SR7la2MD5nLVHjSfQGrlouGMgiFsp6X2HgOvMVqs=@vger.kernel.org
X-Gm-Message-State: AB4q+uEiFBXhUYVLnwk1sXO2exuFbTgzNnbK8TPR19IXDPnW7eC7aTbw
	dP/knO9XW6BZS8bb7lfibeXUquXwhsfOGGHO70sOAOpD3binJR20GTsC8cgRRiNhJZc=
X-Gm-Gg: AZFdTZfiWUGEwbapsQJr23R9RMIkWATUWo5qeuqe1RoOd2sYyDSm9fD2SeG9Yr+Rng6
	W5ovV/SUHaUQ5/3yBfMFFqp2FAVWglTiPY2xsly0qWjmpB7GKKrZqKFfXFACy69ukM/uuh4P3Af
	YuTC2tzdVtvYu2wW0zEDFtO42bySCNPQv5Zu/IcpcyHMY0T0OnAgePrKQUe8/AL3soHj8T+hbad
	31QwPjCSI1bkiExlDFNGpvxJvhIh8lMuJhK1+v5hGnHGa04ajINtnH6nXgcKjCfKK5F4XJh2Bop
	m7p5mfqtXI9lNuQzBjeax7f1o1Uc5nbgIvtoyOXQFked6R8Tz56GG3juGTFo4Wm+SG/ufkGdg3I
	inQsluAjk4sTv6m4TZl+ryFVg3LVfZ8zX8YvEjOUnvJG50ltgkfYDOWGh3UKQD/mFP4xSgAPVP5
	GQDwJZXaucJgGCLrMrcCUclOQjZnKAg78Kj/5mFWASx1DJQljrY6iTTiSyj+mE3SaJntKb5E4IM
	K/5U/TQEeDI5sgtQ1o3JLs6a4/BL8IeUgS5868U1iF3PPmHiiMs/e09IN8ClvPXgUFLjyLSOw5w
	u8gMNMac/enW38V53DMKI7Z6DS7qI9kYZ3FNGTpI7Rk7JhYHlCKQvajncAS49AadAMc8
X-Received: by 2002:a05:600c:4f4a:b0:4bd:b570:c596 with SMTP id 5b1f17b1804b1-4bdcf8ba046mr370057165e9.11.1798537965914;
        Tue, 29 Dec 2026 01:52:45 -0800 (PST)
Received: from localhost.localdomain ([2a01:e0a:1264:e140:4d18:9bd3:e16:ab6f])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdc3a3fc58sm560255425e9.13.2026.12.29.01.52.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 01:52:45 -0800 (PST)
From: Jean-Michel Hautbois <jmhautbois@baylibre.com>
To: Herbert Xu <herbert@gondor.apana.org.au>
Cc: "David S. Miller" <davem@davemloft.net>,
	linux-crypto@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jean-Michel Hautbois <jmhautbois@baylibre.com>,
	stable@vger.kernel.org
Subject: [PATCH 1/2] crypto: omap-sham - start the engine before listing the device
Date: Tue, 29 Dec 2026 10:52:46 +0100
Message-ID: <20261229095244.299598-5-jmhautbois@baylibre.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261229095244.299598-4-jmhautbois@baylibre.com>
References: <20261229095244.299598-4-jmhautbois@baylibre.com>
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

When a SoC has two SHAM instances, the self-tests started by the first
one can use the second one as soon as it is in sham.dev_list. Its engine
is not allocated yet, and crypto_transfer_request() oopses.

Add the device to the list once the engine is started.

Reproduced on a BeagleBoard-X15 when loading the module. With the fix,
40 loads in a row pass.

Fixes: 133c3d434d91 ("crypto: omap-sham - convert to use crypto engine")
Cc: stable@vger.kernel.org
Signed-off-by: Jean-Michel Hautbois <jmhautbois@baylibre.com>
---
 drivers/crypto/omap-sham.c | 15 +++++++--------
 1 file changed, 7 insertions(+), 8 deletions(-)

diff --git a/drivers/crypto/omap-sham.c b/drivers/crypto/omap-sham.c
index ef9fd1fcef22..8bb1207c8214 100644
--- a/drivers/crypto/omap-sham.c
+++ b/drivers/crypto/omap-sham.c
@@ -2062,20 +2062,20 @@ static int omap_sham_probe(struct platform_device *pdev)
 		(rev & dd->pdata->major_mask) >> dd->pdata->major_shift,
 		(rev & dd->pdata->minor_mask) >> dd->pdata->minor_shift);
 
-	spin_lock_bh(&sham.lock);
-	list_add_tail(&dd->list, &sham.dev_list);
-	spin_unlock_bh(&sham.lock);
-
 	dd->engine = crypto_engine_alloc_init(dev, 1);
 	if (!dd->engine) {
 		err = -ENOMEM;
-		goto err_engine;
+		goto err_pm;
 	}
 
 	err = crypto_engine_start(dd->engine);
 	if (err)
 		goto err_engine_start;
 
+	spin_lock_bh(&sham.lock);
+	list_add_tail(&dd->list, &sham.dev_list);
+	spin_unlock_bh(&sham.lock);
+
 	for (i = 0; i < dd->pdata->algs_info_size; i++) {
 		if (dd->pdata->algs_info[i].registered)
 			break;
@@ -2101,12 +2101,11 @@ static int omap_sham_probe(struct platform_device *pdev)
 
 err_algs:
 	omap_sham_unregister_algs(dd->pdata);
-err_engine_start:
-	crypto_engine_exit(dd->engine);
-err_engine:
 	spin_lock_bh(&sham.lock);
 	list_del(&dd->list);
 	spin_unlock_bh(&sham.lock);
+err_engine_start:
+	crypto_engine_exit(dd->engine);
 err_pm:
 	pm_runtime_dont_use_autosuspend(dev);
 	pm_runtime_disable(dev);
-- 
2.47.3

