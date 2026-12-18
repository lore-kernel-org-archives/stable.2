Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797589175;
	b=ngxUriH+hYwNyjR0U5M+0DWMZuYtg8Zf9DoDpdZoSvWnbZ4ZGL7m0cd2+ytQ6r0O9tJN
	 DbtcpBzIah8TzvDQlPrAPRm9ArrEXK+8XeA6G6G/4hYgFxoltrVWUX7F0X9C4Dxx7QN4M
	 li2AnmRjOMbherCtpgGbVH1VoipwDpvdz7EHcxctYLkZDGH0XhW9wCCtM6if/+7jZfwL5
	 bKuFuweZVAx1C3rOTTW+w97QhzKnJcTsr8hX97S3Nqj6ZJYJw3SAqXK/7XTkOYWiqQg6N
	 nhCRSrQWsS2kznksXC4VjgV0UL1ud/NC+cmetjZrFft8+dA+TpvgA9eI+FZlr/pHA5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589175;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=bp5ON1yrM1d8DmIcGdxGpgbKd8bqbEY9ZhblzxVrrS8=;
	b=Qf/3UCq/sqFys7uew5EVN44t9BabMjZTvSyiI9NX/hawRthF8iQsFmkr35MxttI2Qv4r
	 6NUtbu8NE7jQo5RQSBMp5Hk4pxYpTjX1SPfMHZ/nVJ4uZnlK+MwIScLKOS/BF/6M/tF7k
	 ZeqBxDKCYcV0MAPJb5g8x8/gTAbcpzWGN+xZdIq/3GMRgnwcplrlJTuau6cSDZxcMx26G
	 C7i5ZoqZ7gWqULjHZlyp6VN6lkrCjg+J6Mpt4FTkDXaDXdcrjQggiMpGNc++2lXOS/xtg
	 aNKNfgLUNOcEzUrNADZ6BgT2VjYOg9+wpccIbvzS7tFkEr51NidJM8FtjpPTWHS1tYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=S1lrij7c;
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A124D606A32D
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 10:19:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A124D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=S1lrij7c
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c4d28f75d62so265405966b.0
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 02:19:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797589173; x=1798193973; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=bp5ON1yrM1d8DmIcGdxGpgbKd8bqbEY9ZhblzxVrrS8=;
        b=S1lrij7cc4rbCRPXTIXpa8+0Z4CEu7E93wpYctyCQTf0pLaVUwrqlbNQj+YfC/xZig
         ewdieuRW7xFqJxt5rZZnM3fKaTjRTeB8jGiQJO8nlhtGG++SZ2KuYdXiynykZfm0W55J
         YLw2ZbMA8zUq+1IRCVq7DnI6+7lTvvI6GCEm8hdvK62Zc4uQhzDO3q4KcO2hnFHJDFox
         7FxWkuZAmpfLlhV2qJmODiYKuztF3T/nugM/854mEtmP7GWVbzdbOZtV5gACbVEO4nHe
         CNDpmz+kf+DfkrkASXMM+Ghy2YNClrxt/O8bvmzqbhIYap5ZERajCOtIeLudFS5TfCWM
         zJgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797589173; x=1798193973;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=bp5ON1yrM1d8DmIcGdxGpgbKd8bqbEY9ZhblzxVrrS8=;
        b=eMxJsorj3A1V92qDbhIALVew189fF25gY/O5eSKm76kZl/KYAN/8WIkHDdPJK7QUy2
         8NrW5VMDqDtA2j8EvLwpLWzbPQwYDSh0pvge52btiQWpKEWxnY4cW/+voYL4D/6zCcnh
         8kJQCynZQpSyCibCIriOrkWSJMaw4gD7STbLUQW1zoVSsf9WYwwx0EprRwoCkkur2Z+D
         O8ywvE3b1lXhDBTqkmuTVZVNOJBpwe1QjBwK5kldJSewYDdmWgM+p0FXaoJwcHbN9Xyk
         8QN/iJT3P2G498s4XAvxjoqNlmUDRhJcHTTLv1n9lHqQLtOZAJoHyK+k9UOpHTiKSvo0
         fNyQ==
X-Forwarded-Encrypted: i=1; AL+hErEMCMoPaEGAH6D5ACN4QUq/ELkOUvotRiHK7zdQh1KbOgxcgQqL+TPeEKqZc1lI7RpGNOUiP1g=@vger.kernel.org
X-Gm-Message-State: AB4q+uHUPOW9TgQjAUmNDtVY5icV6tFLRhLN+ox+uptOQJuZlR9qOIgo
	0vFeH09Y9KRDw6aGu7Hk+ZddZzLPtZw5IKe8EEzUQyv0I9Lz+/GlKwwU2ElAH6ZHRIEJ2HMaQ5c
	xqIVujAg=
X-Gm-Gg: AZFdTZcfYaXhTPPSvUhV0qXLvw4vjPHQsnCr1Sl6fumZArKHU72DO50cbyFzdKpUn0U
	hAESmEo+EochIzuuLzfcxgQb+iBNo6G6z7C4tozU4m5eppK/k8ZOe8DM2iKfit8c1OtU5yTvycv
	ObZptJZU2oRvzcfNeg9rzNTFNCTCyTehfVHcJ61ZTyvnQii5/gV5vMFxYOFDBymvx1VU9hGKYWU
	tyn8p5dyZQsLRw0rmVFSxSWhX94Swnz0hG51P2LkQxgjVITbJaTNVoxBsznRQ1kcwUosE67amwS
	FIcfboCp0OX94sGX+8SgilkBNZWxPVXDCh4cvHeKSZ8jxw/T9SyjXOc+QjfM2mtxzb9ujziwGYd
	fZGj7MnZUWGn+bp1P8H/bno805C/eSH1tzl78lfqVf+iOAgGep1Xouk9LlrHSPhSzRxr2TiA+sM
	N1ReZG1TkmLHbnDZ6Dpgjs1C+H+DqfaZmDuuEy5VZSGNd7BEoqo3qVPEvc1+qYfI0D9hGmFGhC6
	xl4jAUaKmcHiC+PpRqPBdo6+LK/7xp3VXmnd6Qqoh3NXrqCRcwnRL583ao7KanIpbIcSL7aEYie
	uKVO4C6antLgcCw8GkjGzIkLVo0f/xTun5xCQS9iAtrffXOtMz+TMWL66exNinQERE1PIyd5nwp
	EK1v/6yqHYBFAhL+e5EardhNT/swHcp6vQEsl7XmA
X-Received: by 2002:a17:907:fd8a:b0:c50:475d:980e with SMTP id a640c23a62f3a-c56a36f77f7mr336453766b.38.1797589172973;
        Fri, 18 Dec 2026 02:19:32 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c578e59b47fsm26258666b.32.2026.12.18.02.19.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:19:32 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Subject: [PATCH v4 0/2] phy: exynos5-usbdrd: gs101 PIPE3 init fixes
Date: Fri, 18 Dec 2026 10:19:30 +0000
Message-Id: <20261218-gs101-usb-phy-orientation-v4-0-21a630cee35f@linaro.org>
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
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIALIIJWsC/43OTQrCMBAF4KuUrB3JTGJ/XHkPcZHEpA1IU5JaL
 KV3N7pREcTNwBt438zCko3eJrYvFhbt5JMPfQ5yUzDTqb614M85M+JUImIDbUKOcE0ahm6GkMv
 9qMbcAimNqR1Kx4mz3B+idf72tI+nnDufxhDn56kJH9t/1AkBQTthpM6Tanu4+F7FsA2xZQ92o
 jeKxC+KgIMQJTq1c9VOii9KvCjiP78SmaqVpgpJKymbD2pd1zs7Zf39WQEAAA==
X-Change-ID: 20261119-gs101-usb-phy-orientation-44cc8f14f020
To: Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Krzysztof Kozlowski <krzk@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>
Cc: Tudor Ambarus <tudor.ambarus@linaro.org>, 
 RD Babiera <rdbabiera@google.com>, Juan Yescas <jyescas@google.com>, 
 kernel-team@android.com, phone-devel@vger.kernel.org, 
 linux-phy@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
 linux-samsung-soc@vger.kernel.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 stable@vger.kernel.org, 
 Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
X-Mailer: b4 0.15.2

Hi,

This series contains two fixes for the USB 3.1 PIPE3 PHY initialization
on Google Tensor gs101:

1. Re-initialize the PIPE3 PHY from the Type-C orientation switch
   callback when the orientation changes while the PHY is already
   initialized. When a cable is connected during boot, the PHY can be
   initialized before the TCPC reports the orientation, and DWC3 runtime
   PM is forbidden by default. Without re-initializing, the SuperSpeed
   lanes stay programmed for the wrong orientation and the link comes up
   in high-speed only.

2. Apply the existing gs101_tunes_pipe3_postlock[] table once the PLL
   and CDR have locked. It disables the high-speed RX squelch detector
   in P3 / U3 to save power while the link is suspended. The table was
   added in commit 32267c29bc7d ("phy: exynos5-usbdrd: support Exynos
   USBDRD 3.1 combo phy (HS & SS)") but never applied.

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
Changes in v4:
- Patch 1: Retry PIPE3 re-init on replug in the same orientation after
  a failed re-init (Sashiko)
- drop Reviewed-by tags on patch 1 due to this
- Patch 2 is unchanged from v3
- Link to v3: https://lore.kernel.org/r/20261209-gs101-usb-phy-orientation-v3-0-8ab2712ba449@linaro.org

Changes in v3:
- rebase onto next-20261208
- collect tags
- Link to v2: https://lore.kernel.org/r/20261123-gs101-usb-phy-orientation-v2-0-3361fa5f7543@linaro.org

Changes in v2:
- Add patch 2 to apply the existing gs101 postlock tuning table
  (PTS_PIPE3_POSTLOCK).
- Patch 1 is unchanged from v1.
- Link to v1: https://lore.kernel.org/r/20261119-gs101-usb-phy-orientation-v1-1-bf3c4bbf328e@linaro.org

---
André Draszik (2):
      phy: exynos5-usbdrd: gs101: re-init PIPE3 on orientation change
      phy: exynos5-usbdrd: apply gs101 postlock tuning

 drivers/phy/samsung/phy-exynos5-usbdrd.c | 70 ++++++++++++++++++++++++++++++--
 1 file changed, 67 insertions(+), 3 deletions(-)
---
base-commit: 9506959bd8b31926e29de94eb4edadf4ff2b1653
change-id: 20261119-gs101-usb-phy-orientation-44cc8f14f020

Best regards,
--  
André Draszik <andre.draszik@linaro.org>

