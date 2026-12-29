Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798533746;
	b=0FN/OvA+n6QxIcXQyudzooOeiCjlWy60a9IjSjRaJLUuHziNxDmwX+hIkSooNMSIoERp
	 FANyqPPJjgJcXFB/TOCRwCqM3bFYU92XOo+BsyrVXSr6iEfSw6/mGhHl8rZyw9cvYRzXn
	 eh1h5a+6eCBo5rLrk+zjAiXmuD03gYHAyLYftUUaGBGWZ0YhnPE/5aQpLKcRpS0MURqzN
	 kQ5IsG4fMxYHuUi9QWAbZYyXpSR9xMOvYGaT+Y4J7gj9edET4/NFprierp1vuld142iVG
	 BBAx3GpsBnuwm7iLT/lQc11nMPL/OvwC2OeD35t7wRy2Ul4/0fPLPdPOSmnWVtFgIYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798533746;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=eZmfTsPmeTLz5rJjKcx6CFW9LQB/2hAqhXA0nQuzLgQ=;
	b=1Y66IzWPUWmhQM6rn3FCtIrPzY5AEfsYQc3J9IC6nP9ny3jc6omfDJohSmlDZghrQmjj
	 y38bw4oKMrfprogzIOqig17/2RxwHWGz4Vjr5SRjGYqNcx6zHn48BvWOOobd7KDZN8r2X
	 Mr9nFQBCy2VvmGvjIFJAJmdf/2uvzNgpmSz799izfZSA3UA+lDkQYTEjoKmfWgwVZRrfg
	 WNnr5n25wxm1Ihk0wq9NWyXVnvKTrZ6TXwWIG7WOTAus2St0yqBSUb0104wex3RPShyFx
	 PPuFrX/Gmrp7bPIB1L5k/EIYYQCRVeMuw6Y3tDsKwRkcv9H4eVIjmp+XCuuv6Zn/Iww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=HEDSAaJZ;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0160606A682
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 08:42:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0160606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=HEDSAaJZ
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4f16f23042fso692153f8f.0
        for <stable@vger.kernel.org>; Tue, 29 Dec 2026 00:42:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798533744; x=1799138544; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eZmfTsPmeTLz5rJjKcx6CFW9LQB/2hAqhXA0nQuzLgQ=;
        b=HEDSAaJZBhEY0/AlS3WO9oTwQbg98DKJtZfCUhoHaieAFnWUSz+dd4vv1Q6BKYqWMB
         3otzWEM8XO6YXWQj0/dg45RSIj/QWpYqWEaUFT9Buiq+4rv3T7PcETK8Xyi+GP7m9BuE
         nN/4p2OJyEN91d7ZOZlDI4znRuN5uineWa/7pNxA0HdewluhV/3TCMbANmpmctpoHlTl
         kToOwTo9ioG6KO5aPfo2hs8c5GQOIiUbjn2YdEAXvMJg3H/L1mRguEe0ajxj5Q3o8qLy
         wc+pWGdg6lpxY+Jj1NI2tyNXKijIVtZ9gDtFdqpyl22MiyzgL8hKLyCBWHz8UKUDKs6B
         w/0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798533744; x=1799138544;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=eZmfTsPmeTLz5rJjKcx6CFW9LQB/2hAqhXA0nQuzLgQ=;
        b=NtH9L5aqCCgLcHLNxk3nYKXGm/zeYVNUgIRKlZMWq9lUg9p0m8CXrxyGsvoCBpcIyT
         DUQSsDsJ4ldaqPIpJDn7vXZRH+bsec9bNXYq8sls/57voaSOrM1coVOZOCMAtqJuoxlU
         cEXlVI5lkpDaiKucEqGVIQsXjwb2bhNrc9S9Gqrx3kodVcJTcPbtGG8CxxfowsL737Rs
         VkNRrFzz+j98dxrPOwgRZRh50eFMz79chw9LDS/zcQEzEezGwoXjQtv88PkYHn0t6np3
         E4SYQVcy52h0+G2qqlkanoobKQfj4VlmQI4tqsaUpVkAVZLzmrS7UdKMrVLn7MoPCd0u
         nzsw==
X-Forwarded-Encrypted: i=1; AL+hErE0xk5ndRSNtan4/mF+1Hmy7tUuPjNDJLeIj1v/SgNRFjftXWAgP0qghUTBXP6RePgeXJLCHKM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEf88FDg6ir//nI0hGzdtQt4YqVw1zrySuyAAxRDJNc1r9etNXj
	PPz6MRlqBg57pJxIOyBtxyWK7OuNnTgjD07Tr0mUwyBSX6kk76JB7tj5MeW2Ybq0Lao=
X-Gm-Gg: AZFdTZcm/KLkT93YBxZpcwFquuLN5CEldTfNZGYIYhxkYtlMsF1q6SG6H7C+sBdCFlT
	r/RSr4UnU3WfcIlitKv8DiGfpDp9H8DBty1VZ0bxJiInUVqYXkr6o97TOPoZgqoIaB4qJuVEX2j
	2BLce01juxvd44N8zawT5za2sDQzt8uFrLMx8Avz1mGFLqPwuch+rf0CpHaqjT0pnr7qFAVW55l
	2QQgJDeXocNWnhhynl/mt3dB9JyXO0mtK7GGA0bfkkHzb32XFWqniiSrc/idbrXlT1tRO8AzWzk
	TkeS2OK/QyEg8aa3H7TSav7tBl4smjiRKctCUcdbUZr2WiHQl6yRKQ6nsbgvhyw85CeiDHBvg3X
	+da4XafrYU5DvNpGSHmjY0dZTl31HJGi8Bf1W5jO6dSckpiAboxDk+OTXFY7Utsz6EcbzcqaF7a
	SnQ4hGvJUtsFpNpRjTT5znQCthPUwV8R8pvMgRiUTBVRkcb/8ootuN0kegslWQpKPFhBIlgVMqC
	wBeyPhxyXh4buo2xcTF40mulwv2U/uc0XvqFl5qxvY2vSOAwu9L2PjWIB33QP8feugtCmIVPC2C
	cYkpZblgHg6FKLzUOWWncdM8C+NgPXXGm5gt2NBjinN3vKrjUlRDBDGSZFQet9lE4+G9Ig==
X-Received: by 2002:a05:6000:26c6:b0:4f1:5b2b:5a33 with SMTP id ffacd0b85a97d-4f15b2b5e73mr17879798f8f.6.1798533744426;
        Tue, 29 Dec 2026 00:42:24 -0800 (PST)
Received: from localhost.localdomain ([2a01:e0a:1264:e140:4d18:9bd3:e16:ab6f])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13e47cc58sm39350605f8f.36.2026.12.29.00.42.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 00:42:24 -0800 (PST)
From: Jean-Michel Hautbois <jmhautbois@baylibre.com>
To: Herbert Xu <herbert@gondor.apana.org.au>
Cc: "David S. Miller" <davem@davemloft.net>,
	Iuliana Prodan <iuliana.prodan@nxp.com>,
	Chenghai Huang <huangchenghai2@huawei.com>,
	linux-crypto@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jean-Michel Hautbois <jmhautbois@baylibre.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 1/3] crypto: omap-sham - resume the device before preparing the request
Date: Tue, 29 Dec 2026 09:42:24 +0100
Message-ID: <20261229084222.252318-6-jmhautbois@baylibre.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261229084222.252318-5-jmhautbois@baylibre.com>
References: <20261229084222.252318-5-jmhautbois@baylibre.com>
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

If the runtime resume fails, the request never goes through
omap_sham_finish_req(): what omap_sham_prepare_request() allocated is
leaked, and the flags left in dd->flags can make a later request free
memory it does not own.

Resume the device first, so that nothing is allocated if it fails.

crypto_engine stops after such a failure today, which hides the bug.
Reproduced on a BeagleBoard-X15 with crypto_engine fixed.

Fixes: 133c3d434d91 ("crypto: omap-sham - convert to use crypto engine")
Cc: stable@vger.kernel.org
Signed-off-by: Jean-Michel Hautbois <jmhautbois@baylibre.com>
---
 drivers/crypto/omap-sham.c | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/drivers/crypto/omap-sham.c b/drivers/crypto/omap-sham.c
index ef9fd1fcef22..235ad40aaac8 100644
--- a/drivers/crypto/omap-sham.c
+++ b/drivers/crypto/omap-sham.c
@@ -1066,16 +1066,18 @@ static int omap_sham_hash_one_req(struct crypto_engine *engine, void *areq)
 	dev_dbg(dd->dev, "hash-one: op: %u, total: %u, digcnt: %zd, final: %d",
 		ctx->op, ctx->total, ctx->digcnt, final);
 
-	err = omap_sham_prepare_request(engine, areq);
-	if (err)
-		return err;
-
 	err = pm_runtime_resume_and_get(dd->dev);
 	if (err < 0) {
 		dev_err(dd->dev, "failed to get sync: %d\n", err);
 		return err;
 	}
 
+	err = omap_sham_prepare_request(engine, areq);
+	if (err) {
+		pm_runtime_put_autosuspend(dd->dev);
+		return err;
+	}
+
 	dd->err = 0;
 	dd->req = req;
 
-- 
2.47.3

