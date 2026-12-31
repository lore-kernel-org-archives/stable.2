Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798749075;
	b=cNsshYlNMC4c3B9dYWbPlEsiSGCAFov6fBGTM58aa14LtdnW5zzvLHXdfDbS+LA/b4Ov
	 XaQ29Wd3yhk/99iw9PXZuk6zfa9ge7U7rQh3Xms9Y4ewJB93Pb/zleyQOhlWy29+w0Cw5
	 Yf8VOXPKGtUhABh2dNM/5NI38TMYMNe5TahVRf4cU7YfvZbhQym4G9kPJ5Mmjr3ccsrR6
	 MUDL2TNshfF320jk9oHiKui/9/R2/U7RGF4mSxRw8al9YfW3wg3R7LGHnbWoh+YZA84ss
	 lcvmFWrAuIQPC+cIPew4l5HJJdKqFaWjxcac/gfULxV9G7us/ciwUymjrQnTSKnxFQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798749075;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/hXhXwVYAiJb/Nvy1K9gGgdK42kXIQtb+tmvvU8rJSI=;
	b=Q1syCciZX4j/jWvFpZK0PXqVO6PTWA7/3Vesv++7jKKR6Skg/JW5HYivLsg/VMjHBU1D
	 ooDgXmkOJTxilKyeEivIDc93kDqNBxm9BFshUPovhZP2eABX0XcIRB6+CBJ5c+qGxyL33
	 OD5bNsgtZujB4PfshLj8GKRWX/IwEzMwxM9dsTC5Ns0pv5vTDs3aKm+hpDk0/N52R8FT0
	 hVoeLpThPT0ytJDRLKdt8E8wc0Rbg7qHFW1Cb4v4A36AlL2ATjphrN7Zrt3n7D/oc5lpU
	 EE4TQbjlkY2fPmXj+BEK86fxZuaDbsVVHUcMBn/Ovphq3A2DEvXHOZSWsmyx/AnEeMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ekUKoJBd;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC563606A31F
	for <stable@vger.kernel.org>; Thu, 31 Dec 2026 20:31:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC563606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ekUKoJBd
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38ab8092b33so12578783eec.1
        for <stable@vger.kernel.org>; Thu, 31 Dec 2026 12:31:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798749074; x=1799353874; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/hXhXwVYAiJb/Nvy1K9gGgdK42kXIQtb+tmvvU8rJSI=;
        b=ekUKoJBdWP06cfL8FOlBSo9EhnIQxALdUJCR1sGmVSO+zjK3YaFpliFDJnKj4BJ+mi
         yxZoRXcu+wgeELdtkXQBrAF6Ixwktfep3wcyNL23rY7yUm2T6UELZikXV1BTs6aqi8LZ
         Jf/5wGLbY8uIw9P6QdcpsQKBXfyGWrm6wzBeL7YySEjutoDOwzG0khqzeQ41fCnwW7SC
         ihoFIJ5oF/m9vHVa7frR5k/6Px3ejNJI12xZYFXUD4BCK11wnmNjak0hddHweaC5viv5
         Bwd6pqZYXcsKS0Het2uBpLFw6VgFgOjjHcbJOaYoPZPKU/udE1tCvBT7d+DwZXSVPM9L
         DaMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798749074; x=1799353874;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/hXhXwVYAiJb/Nvy1K9gGgdK42kXIQtb+tmvvU8rJSI=;
        b=DIJCYmFFWFyD9qNpBIX2+xQKbWvGJvcIpx79u5qIP3WnBpciEI3qUTyY4mO0tFAkt+
         PzNfkNjvt4gaX1+S6JNJxh5wZHAUDHJ2iHK3fT6iB1PJZQSefnoZaHafcHO9f2lg09iK
         AlpDJWuyJTGoUP20N+QzjuitzslfkZY93x+JoMD/HltKsfmw4lZ7kGeuLdQNMSKVudYw
         0+RnxXi43XrleNR025bMKrTvNDIvpZTJE8FQo+4lPnxF7At8n94U4/7WHTaQ8ve4BMaV
         bboThMT82TGRJlw4xv7qLCdHJ1UuJXx1a6H10fvNQkexJipP2Zm0ZKJ35gQrsqvRE7e7
         b48Q==
X-Forwarded-Encrypted: i=1; AL+hErGO03iu817RHOqWrg1ng1t5lI/E2XTNXPIuMNl1ZyPL0qfZ9vfwBcxkZGXs3i5W1wD16N6awIc=@vger.kernel.org
X-Gm-Message-State: AB4q+uH66VExhvT0lc3oYnie6wfK0C8oLTcjP0yLQoqt8ODDn+G2yCde
	39VHqszWKBZnMOfq+3KWPam66QGtbGppbZ1OOa2vol5LfAUM8+ZgpFtk
X-Gm-Gg: AZFdTZczxZTHwf2t1oQyMOtrC8UkmGr2d7HRnTWYVJp/MDwvPVUZZpYRriRH3O2Ul6r
	o+ZhWNZ4+ydQ/3NZb/f6nxsRnXu0neWPeASvMztPWJNqYiiCB58XCsqrzcTBM2T1R+9nFuums9S
	iQG7I808dR+jK3KDAnLXR3Z1JJ2rAuYU5hOojgnGZE1gHi/da6QX6Ni7vJ44VUfwQInGu/cj33T
	aX6T6zqbM0+QcTe45xHr4kWMTPIOlqHln3+SQwfXk2Vp19ZbUpRSrFwlp9w1d7CBoTRDZre55Hu
	1ix5zfP6U3MitaZwOSmgoRYD9DazYoJjFwU8aoLjsLEg7J1Gd4FqR6gPvsEomYwMo6IEbdQRT9r
	ZMtmbbcUMd9PnJSLiFp+mU15n4em2ReQrDn2lm3ng/6OMF+nSZB4me1CJEn/FKqao+6hm1uQX47
	Xq1NLwrNRq4kE25peUcCLg6usDbhfJWnq0HUP6jfKniPshEmdq3t/dDHeSqutSbuK1B8Bk9GD2k
	bAQvptsy5GcJvzTdi4ORIDLFe4sQDBp6zCbp60GuHJOxlI/z9gDH8OWFOfgm41O/2aaemjyhBd0
	XnDbgYXc3fsKpUJWUKBGAtz5mvhhBzgUfFA=
X-Received: by 2002:a05:701a:cbe2:10b0:144:fdf0:9d91 with SMTP id a92af1059eb24-1c9b8c27c9bmr28893673c88.24.1798749073977;
        Thu, 31 Dec 2026 12:31:13 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c160d18635sm106770349c88.15.2026.12.31.12.31.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 12:31:13 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Inki Dae <inki.dae@samsung.com>,
	Seung-Woo Kim <sw0312.kim@samsung.com>,
	Kyungmin Park <kyungmin.park@samsung.com>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>
Cc: Alim Akhtar <alim.akhtar@samsung.com>,
	dri-devel@lists.freedesktop.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] drm/exynos: hdmi: free the IRQ before cancelling hotplug_work
Date: Fri,  1 Jan 2027 04:31:07 +0800
Message-ID: <20261231203107.3228185-1-0xbeac@gmail.com>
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

hdmi_remove() cancels hotplug_work but leaves the devm HPD IRQ
registered until devres teardown.  The IRQ handler can requeue
hotplug_work after the cancellation, so the delayed work runs after the
hdmi_context has been freed.

Free the IRQ before cancelling hotplug_work.

Fixes: 724fd140d568 ("drm/exynos: Debounce HDMI hotplug interrupts")
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
 drivers/gpu/drm/exynos/exynos_hdmi.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/gpu/drm/exynos/exynos_hdmi.c b/drivers/gpu/drm/exynos/exynos_hdmi.c
index 4cf92f2..70a4f2e 100644
--- a/drivers/gpu/drm/exynos/exynos_hdmi.c
+++ b/drivers/gpu/drm/exynos/exynos_hdmi.c
@@ -2091,6 +2091,8 @@ static void hdmi_remove(struct platform_device *pdev)
 {
 	struct hdmi_context *hdata = platform_get_drvdata(pdev);
 
+	if (hdata->irq > 0)
+		devm_free_irq(&pdev->dev, hdata->irq, hdata);
 	cancel_delayed_work_sync(&hdata->hotplug_work);
 
 	component_del(&pdev->dev, &hdmi_component_ops);
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
-- 
2.53.0

