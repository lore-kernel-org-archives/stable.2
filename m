Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798537968;
	b=0WirezpuqQukmhKdM7sTqkCb+907bE2h5DMzvkkmS3D36PToEstJ9li3vWjxG8C6hdXk
	 Uyxd+K+4XEXaosU5/vtG4HVw52pGQAWgzNPitRmD0pC/F+fsw4CDjyL2IXb288YFmDo5p
	 1Nxzaij5KV9waLqTA5HxNLk1Y+TGWjh60CKmh/oXDTyFIql27eVmGVv0qNYeZtwo7qwP0
	 tysFS8bJxKIhq1oQd67ZfMPy+RJbhsqSSAPnbVlvS5N+tve0UusbatSbi8hKXtNL8wi5v
	 xPGM01UlqRWQ72EC5N+/6aJZgY18e1wKV+s4ieei0mBYF0evXP7t51JK5zFH+FuK+Gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798537968;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9lwehdvlljCwhHQkysRSdfYbZjwx58+pj37ePNG+loA=;
	b=l7Tp8QN9fcp5OrgrMZA1k/nT4VYDRb0cmq6K+e0m/HpO6TKbM8ZpHmD/y6Dz/RuAqIjK
	 UHa5tXNqzycRZ6YfB7Jdlo7hqe4iIz9izhM1ClSPJ8dXqr6L51vEiRx0rlM+fHbjooXvW
	 MkoXBXwnrN0mk3aZFHpeYAdLvVKoPBoE8R7LwKYn2p0B0iNoDoZelrpKoVlkU16Ul4oRN
	 o5ul87bsjekFUw7IsGchBT8jw5r4AnKefok3MMfzhgl9qWX6CIPM3jt0VXjajQqWNFmJp
	 TfGTDgeBxiU7ydj0VF0sZuDtOaCWISzIC9fq1rfs/qUIrq+tJEfLdSJi+qoZ0sVtAXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=j0U4wtbE;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C94B4606A685
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 09:52:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C94B4606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=j0U4wtbE
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-49d05d51553so42688535e9.2
        for <stable@vger.kernel.org>; Tue, 29 Dec 2026 01:52:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798537966; x=1799142766; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9lwehdvlljCwhHQkysRSdfYbZjwx58+pj37ePNG+loA=;
        b=j0U4wtbE9yNv/Z0s6hxgsDL73hN4esGwHJfDU054s4wyKGgbFbnBxbrhb+CqNeDqMy
         y02oHhEm0QWxKS4Rmwo1zbQ/3qZPpNWHYuxbqsKofhOQy6fZyPlRaB9BbjaWi7vpuUU8
         TggjUMRvthQc/95T1Bbo8DZrj/QePmWrPy+9hkvbar6bzy7J3Xu5FVPxZCIadc7nYxMx
         avpWK6BnwkFQY4HVv+9IamGELTohrcITOFU9ktrfDut5dwr4uMSGfm7hTSHupwz5Uhk/
         blg2dScQxWFJ7SlkxM4eK2T0dUs0GB8Q/wynmuy+byTbuZwOVe2ZvGklCjVdr7NKJNIC
         wKYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798537966; x=1799142766;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9lwehdvlljCwhHQkysRSdfYbZjwx58+pj37ePNG+loA=;
        b=pxtVe7Vp+J9d0kMd/EB9P8Sq0rGvaR6FgiCtEifnV8EGtWItVdh+mN1J/pAjWfKVTZ
         fa/+bsZnjfZ/8r8p8of0QZnJS6bFi/P+HRgU3jDMGbIsXRvUf6ALKytwYQHg0oAb/HF5
         6+mwtIy/TxBeGoASf9M31eLyA7/Rq6SOPuWg0S5rdCdXsjI5WrcH3gIU4mhanWvD+fpL
         GKDX6c5gmqg9ZZ7ddWXK+yViEQOCUw9GPNom5SRVkc/SoH+to1zVeK8uKesFa2L3mq1J
         L2Dwku1Udhx1/OqI7ZasVeMYqCHLbOREkjs4Eth0jW3ZD0nR/xL4DdxYeweRhajc7X+C
         JOfQ==
X-Forwarded-Encrypted: i=1; AL+hErGoMfHzoYQF+dFmRH6bH0CMcTYpYJlfgQoRzLcw5XYlAK6wb3fMhqcRhJbtAslAXI9arYvIdEs=@vger.kernel.org
X-Gm-Message-State: AB4q+uHsCxxt1NRPPoX3KRwP275XX+sryg7Dw/ngGaA3+LKieT+3XDnd
	RzYZrzSgzyDWA2L7okJh1bXI6Bfu4oOGvaKEwY0pQ6vinL5WT4Em1bdbTj2e5aJKHEWj1mGPAWi
	Rs/K5PqM=
X-Gm-Gg: AZFdTZfr0LU+C9gEY1Uj2HoYGetpgLx6guEmyKnN5TyRgL5qqi6HutdLUHTrJ1YYUya
	Qh7KT6mVvc9alfHVVsdYUTqZyTxYo8nPEcXfJLdTePDIuhNnqqGLo3pfbqg09/tXUs4jY9b0lYH
	Z86B6uJ8tKh3ZSlVEIy82yhje5mS56jW2T63KY+fz/gwqft0SjBk4EIssR3vNubIj0BDArbbQqL
	zZd8YqjDbSIEKLKmpcAiduxtGYnG40rWbPNcP4DNTvNlY5jQOwmbddQVZyMv4ViBgtyBGehTGUD
	O9qlrBacVnZycHcenfjg/FxWPIlhgdKkbOopTwMJOVsd/PHVSv6IcU6aDuJ5uxiYGZatxUtUT2b
	oBOKnOzjIPj9+9Zfeeal7hTqvE4dRR9qUnpCnWVIgsOJM2kCMlcCj12XjLVJOS4tuf59QGUfpjy
	pWJJjvTVHymQh8uQv1OtNa6SJaiKhCWPRCiKmSuNaCS4eOmjyjaNUsZGKP1Ut7W7FD8ERVE4bMx
	uK30usI/Kv2d5ED85t2z5wx92V3P97NZj0gblmEcrj4IuuJkReycBPyqvbgnu58xC2km3AbTFu4
	OYETKUQ1x5cKnO47Uju/cLhXke6+gg+3IWDqBZ2gRxhRDRS3cvrZ6TS6G/pwS1O6Y3pC
X-Received: by 2002:a05:600c:3b8c:b0:4bd:90cb:d5b6 with SMTP id 5b1f17b1804b1-4bdcf8dd21dmr344728745e9.26.1798537966329;
        Tue, 29 Dec 2026 01:52:46 -0800 (PST)
Received: from localhost.localdomain ([2a01:e0a:1264:e140:4d18:9bd3:e16:ab6f])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdc3a3fc58sm560255425e9.13.2026.12.29.01.52.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 01:52:46 -0800 (PST)
From: Jean-Michel Hautbois <jmhautbois@baylibre.com>
To: Herbert Xu <herbert@gondor.apana.org.au>
Cc: "David S. Miller" <davem@davemloft.net>,
	linux-crypto@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jean-Michel Hautbois <jmhautbois@baylibre.com>,
	stable@vger.kernel.org
Subject: [PATCH 2/2] crypto: omap-aes - start the engine before listing the device
Date: Tue, 29 Dec 2026 10:52:47 +0100
Message-ID: <20261229095244.299598-6-jmhautbois@baylibre.com>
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

When a SoC has two AES instances, a request can use the second one as
soon as it is in dev_list. Its engine is not allocated yet, and
crypto_transfer_request() oopses.

Add the device to the list once the engine is started. Remove it when
the probe fails after that, as it was freed but still in the list.

Reproduced on a BeagleBoard-X15 when loading the module. With the fix,
40 loads in a row pass.

Fixes: 0529900a01cb ("crypto: omap-aes - Support crypto engine framework")
Cc: stable@vger.kernel.org
Signed-off-by: Jean-Michel Hautbois <jmhautbois@baylibre.com>
---
 drivers/crypto/omap-aes.c | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/drivers/crypto/omap-aes.c b/drivers/crypto/omap-aes.c
index 36047bd6b0c6..da8ddecaf449 100644
--- a/drivers/crypto/omap-aes.c
+++ b/drivers/crypto/omap-aes.c
@@ -1118,11 +1118,6 @@ static int omap_aes_probe(struct platform_device *pdev)
 
 	spin_lock_init(&dd->lock);
 
-	INIT_LIST_HEAD(&dd->list);
-	spin_lock_bh(&list_lock);
-	list_add_tail(&dd->list, &dev_list);
-	spin_unlock_bh(&list_lock);
-
 	/* Initialize crypto engine */
 	dd->engine = crypto_engine_alloc_init(dev, 1);
 	if (!dd->engine) {
@@ -1134,6 +1129,11 @@ static int omap_aes_probe(struct platform_device *pdev)
 	if (err)
 		goto err_engine;
 
+	INIT_LIST_HEAD(&dd->list);
+	spin_lock_bh(&list_lock);
+	list_add_tail(&dd->list, &dev_list);
+	spin_unlock_bh(&list_lock);
+
 	for (i = 0; i < dd->pdata->algs_info_size; i++) {
 		if (!dd->pdata->algs_info[i].registered) {
 			for (j = 0; j < dd->pdata->algs_info[i].size; j++) {
@@ -1173,6 +1173,9 @@ static int omap_aes_probe(struct platform_device *pdev)
 err_algs:
 	omap_aes_unregister_algs(dd->pdata);
 
+	spin_lock_bh(&list_lock);
+	list_del(&dd->list);
+	spin_unlock_bh(&list_lock);
 err_engine:
 	if (dd->engine)
 		crypto_engine_exit(dd->engine);
-- 
2.47.3

