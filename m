Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797682925;
	b=3KzYDZHn0eKCzb+9CMZuTbxjt2cRpcje5TDhE/iwCbQLYrTUk++I0UIjbGczx9Gt9jj5
	 7K+1k0FjV8S4QzKLxeDHTHnoJpsDl1WF2r6uKHBoogiqcQWr5fELh/0zshDUyEb7G6RCI
	 oRYJn1f9x6mxaKDtZvBnF8yOGQVzr3cmkbECx5ph/aBjYcE6L3QCzSSyJVhljv0muhLKB
	 lEA6VliH7T6fzKUhg+Wwdd2DTZ5iVUTQdy/CVO34HJ5zkVVC9LhuBdSu66sYO9PmqmNuM
	 5qpg6oA4MPSQU53FOnzGpAI090HY+BpZ6ECPDGiX9WSwx4rPRcpMP1Id5YVYZgcYyOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797682925;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=7Y9FPinDjR42O3pcCcknLFXeUhW65Cf40O4AB3zYjOc=;
	b=cEiClApnQQpp8bfb4DhKp6v7OeM8Pe3nSqzfLQwrSuyG/kwIzVAAQz6eblHTEcJ8MCGd
	 uslacP5pkQx6BS1m/o96UvFSWCPcwB6G/p9i6YgHr/1DbOgrvzOhfeTCGG53szEVguqGr
	 P44h1YHOLigRDKDEh1Uz9tJ+CGaRiKdZX6EfjsEPjqi6NsLMzbEU+q+XpPx+XFO4uqgo0
	 W1SzPZ8SpyxzpsPfjU/jMMZmbf9hfiBxhkKsENE1cUu2Nj44jv8oIKiK7NiBJuMwMOx+b
	 ATBeiu9M74QnL7NZAtLg9261JKPehJp+kixDBoAVbnlwh/gHZH3mHQEez5u41ch4L2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xyRUJwVG;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACEEF60A260A
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 12:22:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ACEEF60A260A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xyRUJwVG
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bcb9d0f8c0so11207765e9.0
        for <stable@vger.kernel.org>; Sat, 19 Dec 2026 04:22:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797682923; x=1798287723; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=7Y9FPinDjR42O3pcCcknLFXeUhW65Cf40O4AB3zYjOc=;
        b=xyRUJwVGRNSAiPj14ib2JTQujeARHsn94jQqcWXxCdPO7B9Meatg+pjYAURiVyRmjP
         2BOgTG5bKx2nQRhca749I6eRRfXu3txUmZKCjfmp0DRNKuD+jAeo9m+Vhfxv8tW2/9+A
         yeL75OwyIQFMnugSjtejzHQgOOlvJzOuzxEk83lUTH4nJagGFP2fc1lmk9lB1ALaj1vO
         cKWIaulQhnh9HsSvx9RDskW9FffOpgyr1hO4Lm9d8VoIj96Tr8Zo6BvVswsNwCkNDjRY
         7GqCv4rQ/3zEOwzUZJ17JsnwoAPYdw88+xmGyQvNpfEWMSxRbfuJ89cChFb9h1J7X0Yf
         eQWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797682923; x=1798287723;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7Y9FPinDjR42O3pcCcknLFXeUhW65Cf40O4AB3zYjOc=;
        b=BFAArEQTYNZ4QJHSwjh0AGIxbe249nNGpOilMH9mgXGcm8kTXtFoeDS56l8v7wIjzR
         csMImg8xHlm0exynF/Tg8RV0coEgO5Y1pHpmKZC1p/FVQvf3p3MZ0mnUtsmYzq00lAVH
         HW423/po9ek2jAqmwFNWu387QDxCZUZ9EtjKrti6GQUX0f9X5ww7CCfaCo2+G0Y/H5jH
         Hna+ux13S9PANf0oZZk1Q3AwvSPsQpqkQnBL2z257aLFNoIO9a8lozbqLsygmzu7yKzH
         Fe9u3GihdZtcOPtryApie+1JvE/pytY4KptyGRLVd7DOd8wusavH0bmYcX1rQy8KO+lZ
         QG3A==
X-Forwarded-Encrypted: i=1; AL+hErGXxxkPCeR6DEYRu4ShJLeO+G588sQfdkRTzUQkJKJYKmEVZw6JXPOi3yjcEn/kqkyp9ch17Ic=@vger.kernel.org
X-Gm-Message-State: AB4q+uEpC9iJ3ZH7ad1Qyek0seB6Yuf7tvAHfUkH37XNcUjEw6AeH1aT
	OkRWghDI4odthadvGA1KOjA9SSZD3fNxnIYbhj8Xlp0Q0Bg6esHVVjM=
X-Gm-Gg: AZFdTZcIReheJmTx9dlIH0+cNrU117joCXvmtYttLLZ3LaH9XV7NwExhc6Ujz0G7b5P
	m1+S5uNqXiV5N3eSNF6RmBKliu7BNBrgy3Asx99ztIrrgoaTNJr1MRAN7AdbGgVCIp8BTPSwDsR
	LOKUHpJWqU9D1LUFaENsqvLpJSzyITBC61gbLSmJnGUpN5B6YDTjqkfWmpR7vePZKZmyLSoVQgK
	FGHmqscMqYRyzm/VxlouqIxL1zZ1HQsCKE9q0gFEXrhaoqG+/bjEeeDcbZzMHEpiaNjcNi51NZV
	odmJ2fvu3ukDbOw6+7zYp1+f8aSILK4bUmYxcRTLNFZRTmPJ6V4HvsUlCXNClzHa2HQYdVJ0lFe
	otyl6sF1ssG8S9fBDFJsAoD9dseSY+X058FA8HVP48zYgNPkzMRG0Auc5TONse/xv04PWSLo24i
	eptdaCpiWT7tNpyR57WSHTiIQ6wL0HlAzANVFRwIIjplV/ADX4OcRezVtdaXO+VCRGsmsz8yeFH
	77Nj5WGwLhjIbYbgzZE6BbRieZRXqPvIn/uDXf5dzCn2fcDuWvHAy7aW6sn739352k0XbzqN8g1
	xZSn8YIiingjuQ0lDADfp+OcARgPTSMX2L6LWcXsSJM5ViAxHZH+Ci5kt9coFJ2MZ014qxbLw7P
	/3jLXyFdxRgZHSNNY0FRmoXQJpSYMrLwIdBMwG426Y7ak1uhIHy8n7tzpKw9Y6ZOc0Q==
X-Received: by 2002:a05:600c:4e91:b0:4bb:9457:3c93 with SMTP id 5b1f17b1804b1-4bdb24eee71mr24583215e9.2.1797682923153;
        Sat, 19 Dec 2026 04:22:03 -0800 (PST)
Received: from nn ([2001:1ab8:1003:0:5454:f357:ba89:4e22])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5f32ab1sm12213235e9.3.2026.12.19.04.22.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 04:22:02 -0800 (PST)
Sender: N B <gen.benner@gmail.com>
From: =?UTF-8?q?Nerijus=20Bend=C5=BEi=C5=ABnas?= <nerijus.bendziunas@gmail.com>
To: =?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>
Cc: linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jeff Johnson <jeff.johnson@oss.qualcomm.com>,
	"John W . Linville" <linville@tuxdriver.com>,
	Simon Wunderlich <sw@simonwunderlich.de>,
	Oleksij Rempel <linux@rempel-privat.de>,
	Kalle Valo <kvalo@kernel.org>,
	Felix Fietkau <nbd@nbd.name>,
	=?UTF-8?q?Miko=C5=82aj=20Pisula?= <mikolaj@pisu.la>,
	stable@vger.kernel.org
Subject: [PATCH ath-next 7/7] wifi: ath9k: skip the old channel's noise floor on AR9271 fast changes
Date: Sat, 19 Dec 2026 14:21:45 +0200
Message-ID: <20261219122145.2089392-8-nerijus.bendziunas@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219122145.2089392-1-nerijus.bendziunas@gmail.com>
References: <20261219122145.2089392-1-nerijus.bendziunas@gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ath9k_hw_reset() reads the noise floor of the channel it is leaving,
three register reads on an AR9271 and each a WMI round trip. ath9k_htc
asks for a fast change only on off-channel hops, where there is no
calibration data and the reading only sets the channel's noisefloor.
On an AR9271 that value never changes the reported noise: the reading
is limited to -116 and ath9k_hw_getchan_noise() adds to the default
only above -112.

Skip the readout when a fast change is requested on an AR9271. Leaving
the operating channel no longer adds one sample to its history. The
arriving channel's noise floor is loaded as before, and other chips
are unchanged.

Signed-off-by: Nerijus Bendžiūnas <nerijus.bendziunas@gmail.com>
---
 drivers/net/wireless/ath/ath9k/hw.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath9k/hw.c b/drivers/net/wireless/ath/ath9k/hw.c
index 4dd042b45e7b..8e8d3790aca2 100644
--- a/drivers/net/wireless/ath/ath9k/hw.c
+++ b/drivers/net/wireless/ath/ath9k/hw.c
@@ -1903,7 +1903,8 @@ int ath9k_hw_reset(struct ath_hw *ah, struct ath9k_channel *chan,
 	if (!ath9k_hw_setpower(ah, ATH9K_PM_AWAKE))
 		return -EIO;
 
-	if (ah->curchan && !ah->chip_fullsleep)
+	if (ah->curchan && !ah->chip_fullsleep &&
+	    !(fastcc && AR_SREV_9271(ah)))
 		ath9k_hw_getnf(ah, ah->curchan);
 
 	ah->caldata = caldata;
-- 
2.56.1

