Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797405154;
	b=3LV2ukUVhFvP4mWdiu1njZ4pVYOrFC63k0H4ivnzYm+XsajwWTHq5TxwW90l848vsCYW
	 vrZieMa/xZSTVTxZCBRbpRBJUcPW3aNYshxOF51MOha22Wtoa0VTJjP1KOhwJug/bkFFp
	 UEcHBiA/NsGZmPyYyIAu47CO/U9E/B13mipTShSEeBEfKO3eH6TLj4FY2e+I3xNKDRG6O
	 7yiPJm8yN1nT3i1S034WKYnrEfR9HFa7iXZfxe/47RiWHpHmun5fwKXvP7b1mhw8gKiWs
	 L9zcXcz79t5lIsLBztOqiwAmu9y7GthwEBMkAvLdAyNk8S/yIsn/82a/zXAPM48k2Ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797405154;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=lu4KorPP6XeUgTfbljf7WvcZ6GYahGgnl9hGIqu1AfY=;
	b=4Zw1Pd8ECNtfAVxTB/X2AhEEcVI4x4heOZrBI9LZPdK4Vwj2lQ1k03mh/IZ201+Gr+Yk
	 o4UjV4N3uAq0Jy6Jg0kvLYDCjiNwoN5sf/5uqxqD6uNQzBT6VHfE7RmerXNON76ZMkTed
	 oPOTCMpT+MnZWDUDU2EpFI1bGslX3hupfOlT8h8yfWkzc8IyhvdbgfzdhgaJSCQ3qnuEy
	 FQhBwfjyLtPQV++6m1tg3dmOK9Tfqrak+NMk44705Zm/rQeGbrBZ0RF0NnthIqKTJJIgD
	 eucSO+sVNYVDY3QtaxJ5JxTFoktJI21nnZfwbk/UsA8ujWyGWwiZEJ5UB6D4822R78A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="VhAj+KT/";
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37F52606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 07:12:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37F52606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VhAj+KT/
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38692f62b22so3142628eec.0
        for <stable@vger.kernel.org>; Tue, 15 Dec 2026 23:12:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797405153; x=1798009953; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=lu4KorPP6XeUgTfbljf7WvcZ6GYahGgnl9hGIqu1AfY=;
        b=VhAj+KT/fST/KLgqUDVeqdONkgZvbmRt+bNt8402mw/i5k20xmOFj0mXoIB6hVUR11
         Fir59znoHpnP0HMF9tY+9h9CX5gpq3/XaHWw2lSZ8agzDQXZWWyJXbPnTpluJhmu4+dF
         0FsBlld6s+IXJogrV78dtVwQTpuZN2rVXv8nCwJbe9KVz1e5ad2IFyFjmWBZMdmgylk5
         fkzU8G5iGQwEw0Vp1TZ6pDXponc2BixXdGUVWcX2pW5Z4MdJxex1T9xElOQdI0NN8hgk
         rFW0lS9TOj2Q1JzGqh7rhHIAX9h8BCY38qGVAQSYag1ZibeB2RArMMl/YuKcvGSq/lSG
         pnCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797405153; x=1798009953;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=lu4KorPP6XeUgTfbljf7WvcZ6GYahGgnl9hGIqu1AfY=;
        b=PfkUFLQiDPsy5tx3rxNvlKutmzNIolXPLkOgZBrPTJ3y3hQbB5l+knSDDTA2TtTltQ
         sBWpBbvpZqwpIPghxfgdZm+EqUUI7JLYXfxkfJ8FWuHfFOdvZj13Akj7FJ6eh8cc8sMD
         VqKoUngxayUVHAQwFL7hBJpN9NepIwXEIiafbyoOipfulHLcMSXEQUkQ1EqQXTKXUvts
         MaB+w6IUQpkGOUAG6g0KPGN29S0QdMwHvOsyCd3nEufSefVDIDlkDxlH6sFo1T3nsDC4
         OZidakqBDHaGzFEI6nskldxGN5+9aRKXZdCixX705G679jlzlHDVkHr54oJ4T/a9A2FX
         5Lmg==
X-Forwarded-Encrypted: i=1; AL+hErFEhMKA8Qdna279bsCfQCd/bORd2Sbxi6MdWTWZl08S8mdm/O4eLblYTBG3Jr58QVk4mcQJrhk=@vger.kernel.org
X-Gm-Message-State: AB4q+uEbVknDblCSHLkc+BQtFrFqQITmytgjB0ezKLiBQvtnoUgxaY2X
	Gih9o6W1TC/aYSCy0dEVO2gpHRyEzCY0US6wR0cn1Ek1jXWzd0Pz2ldW
X-Gm-Gg: AZFdTZc8cZ9xyyu2dcUEc45FDVuOnltVkRDI1Q9xYw9191dw99IJooTjGpwFfTSSU2o
	lZvrw4+gGhkSn466eHaljBILgCuSc9rnJJMp0nnLpqk9Jel1xZ6mUyRugrXnN9qKUYoECZwRWZ2
	7GMTtOQErtDUAEwiA8KZoQqGIjnD0oVQZpOUVhDSZk4Wsb/5cRML42Yj7j4259Hrlp1/oGmquTv
	hT/trN3aHbESICzUxzjT4yv1uA2ICCBdNWxB/PeizeAC/8QN7bg4eO14j/ygB/bICwsu54IIjRF
	Q8jiODfqh9c3+duPeefUrXPETHQoxOPE47oU4OqitCKM7YJFVmEaaRUn84dbshoWKL0E+jx4H93
	NR5Y+BNd1z0AaMvPcJHz9XZ0dbvi9uXwfDJmKQbc7fW4oNprNI9BtXte3uYQoMQzsIvZvXZNWnA
	bOt7WrEYjh9Gx9cNE3t5O9yF/oIp5jLlYTbiZNm17arBKoC6YNhShJFXlZXPWxzuIJgaEIp2k6L
	+IVyFXU4M3H7x0jwsv9G9YGf8g/fJALXJZ61Ncr/9TknJkvioPN1CMK4j6uv4Ih5N5a8n21axqh
	A/0Nw4iW6no5JsyJfIumYudOu/8nEPhO6m966hdRISbYNQwoBmIYkqW7oJDm3Dz0gFQ=
X-Received: by 2002:a05:7301:7c0b:b0:387:51d9:4b39 with SMTP id 5a478bee46e88-38a543b5e8fmr2911540eec.3.1797405153305;
        Tue, 15 Dec 2026 23:12:33 -0800 (PST)
Received: from guoguo-lecoo.lan ([2a09:bac5:55f0:1d0f::2e5:65])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419c9fa2sm11476785eec.9.2026.12.15.23.12.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 23:12:33 -0800 (PST)
From: Chuanhong Guo <gch981213@gmail.com>
Date: Wed, 16 Dec 2026 15:12:26 +0800
Subject: [PATCH] clk: sophgo: cv1800: fix gate bit for clk_sdma_aud2 and
 clk_sdma_aud3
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
Message-Id: <20261216-sophgo-clk-sdma-aud-gates-v1-1-a369e481aed5@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/x3MUQqDMAwA0KuEfBtoO1HoVcSPaGMNblaabQzEu
 w98B3gnmlQVwwgnVvmqadkxgm8A55X3LKQJI2BwofPBd2TlWHOh+bmRpRcTfxJlfouRTLy4kFw
 /PVpsAI8qi/7uexiv6w8U+ZtzawAAAA==
X-Change-ID: 20261216-sophgo-clk-sdma-aud-gates-ebaf02d07b34
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Chen Wang <chen.wang@linux.dev>, 
 Inochi Amaoto <inochiama@gmail.com>
Cc: linux-clk@vger.kernel.org, sophgo@lists.linux.dev, 
 stable@vger.kernel.org, Chuanhong Guo <gch981213@gmail.com>
X-Mailer: b4 0.14.3

In REG_CLK_EN_1, the clock gate bits for clk_sdma_aud0..3 are bits 2, 3,
4, and 5 respectively. Due to a copy-paste error, clk_sdma_aud2 and
clk_sdma_aud3 both used bit 3 (the gate bit of clk_sdma_aud1), leaving
the audio clocks for I2S2 and I2S3 unclocked while toggling I2S1's gate
instead.

Fix the gate bit indices for clk_sdma_aud2 (bit 4) and clk_sdma_aud3
(bit 5).

Fixes: 80fd61ec4612 ("clk: sophgo: Add clock support for CV1800 SoC")
Cc: stable@vger.kernel.org
Signed-off-by: Chuanhong Guo <gch981213@gmail.com>
---
 drivers/clk/sophgo/clk-cv1800.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/clk/sophgo/clk-cv1800.c b/drivers/clk/sophgo/clk-cv1800.c
index c1cf9e042d22..966b3ef6cb5c 100644
--- a/drivers/clk/sophgo/clk-cv1800.c
+++ b/drivers/clk/sophgo/clk-cv1800.c
@@ -484,13 +484,13 @@ static CV1800_BYPASS_MUX(clk_sdma_aud1, clk_aud_parents,
 			 REG_CLK_BYP_0, 12,
 			 0);
 static CV1800_BYPASS_MUX(clk_sdma_aud2, clk_aud_parents,
-			 REG_CLK_EN_1, 3,
+			 REG_CLK_EN_1, 4,
 			 REG_DIV_CLK_SDMA_AUD2, 16, 8, 18, CV1800_DIV_FLAG,
 			 REG_DIV_CLK_SDMA_AUD2, 8, 2,
 			 REG_CLK_BYP_0, 13,
 			 0);
 static CV1800_BYPASS_MUX(clk_sdma_aud3, clk_aud_parents,
-			 REG_CLK_EN_1, 3,
+			 REG_CLK_EN_1, 5,
 			 REG_DIV_CLK_SDMA_AUD3, 16, 8, 18, CV1800_DIV_FLAG,
 			 REG_DIV_CLK_SDMA_AUD3, 8, 2,
 			 REG_CLK_BYP_0, 14,

---
base-commit: 25e3826fd0e2526f64bf8b664a2da5ea970c2ef0
change-id: 20261216-sophgo-clk-sdma-aud-gates-ebaf02d07b34

Best regards,
-- 
Chuanhong Guo <gch981213@gmail.com>

