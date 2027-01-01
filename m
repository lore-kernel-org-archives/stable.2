Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798820591;
	b=vH+PNrOj6bOV7czq8kD7wZmCXOxMg+m9nbIyIzFD6BKJzPSnbig4OGH59Pr0oitLY/b0
	 oAa90n13BZ5kqcEDIfxR8hsq4aBFxXWDHz7z9Ia5CTQwE1HU93sV7DJUu0IV1drgifl/X
	 QGSBIe3UcEIELXfHLZpVS6fkbXgcXs3hlVbp8O0gGyoI0lx6BwHQpQ58vEVvYLuiEY62o
	 ZE+httk2cY+GkAQKkPSe19hDr4XKFzWjtA5gEQ+K+ea8Jp9YQ72o8wM5V2uqNa8WX0NHb
	 zGQk4aufC+bPwDJGMB6jmDFHqT1T5jO5WFIGgTFkzgBrJ5m9MSc+ywuub5/cu6Kkxfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798820591;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=jADKfaVtMirGbpGJi3+LiS7A2nqmLuEes+5gKICSHKU=;
	b=ZGehaFOJJUcAocnpqqLf9kxkpTJT4IsKfARUx5TR0cVkWcgK7QuYz6MCZXD5vfDHW38K
	 Rn8ophWzE0N/3P0jTpgoD96kgqtWXHkUOum2hE/Lb0KEhIxQUKnp72bXT2VdKA20ma0dG
	 4itFKeSuD6gJ6pjkXVDkjGDj2UF36jlLDvSnZlYh+pwgSxoTkU4iSe5vB7NE7wkYBjdzM
	 z4toDV3H6HDX0dFs3P1DouPYuPoH5vyHBd/0rgfMX74EbHxUZ6C6tZ1w8kcxzmtG+yKaM
	 zVQvy5OFygUVyIm3utv7W3NBvkZjprBny+5U8HLZgQMf0LjuTYiir4BUEqOYYK+GYAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G9IWsNaE;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3709606A31F
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 16:23:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3709606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G9IWsNaE
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4ef5f92842eso6389588f8f.3
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 08:23:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798820589; x=1799425389; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=jADKfaVtMirGbpGJi3+LiS7A2nqmLuEes+5gKICSHKU=;
        b=G9IWsNaEa1hFr3e0X4TOYV6TdeB3fOZ3HapSDSjmT+WdIbqxtfAA49o2K5qQCLY+tL
         J+VcJg4ga9m0Df8srzbXXX53lKSQeBINNx3rJeI0RPMMsEM7sx2sqDJTXe/Z/STHOi/Z
         J2DuzMeDyIUbY+Eu06gcHTBUhRwIAEdc8atwElLNu1LwCsC0FbIVyfTq0UXRGS4Nizyj
         s5MTQaq/8zZJg5Q2JcDyHljdzSR8yfpYN/+Uc/WCm/3/FC/X+pmtpkfIxZVevmhSOZCI
         /OwOLZ/yr55JJsPb0Aa2ljZwNPBkwPopyghSV3XQ325ozd+KduHislEH/PFBA8xKKgsF
         4dtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798820589; x=1799425389;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jADKfaVtMirGbpGJi3+LiS7A2nqmLuEes+5gKICSHKU=;
        b=0nFJMWMUInnpD4Q5gSMXysKMXScVZVpHxFsC3B+oBet/OLor3gHDv6aXsVrv7sSocr
         KJrytfk/AVVC/jSTbH2grcCRsSx6Odnck42NghxYAdpgev7ikGFf9Kn/ayWcSl8Tmdul
         mIv9Y+R6bL/zQpTbIPBLCEUxi018pBMrDuZmNCTx/+TD1lEQi56zyCBJFv8uaAkSaYY8
         aNuIFUq8zgMA6x14+RfnVDt3C2yYmboZW/AyliFngIxkrpBU6Xut7LYw6na5GOJMyyQa
         KfsGUN8MdW7t828vFRG3tTFGcedDE3xiS5MG+dRRZh7cZzH0+qoOjDxBtigHD1VU5qyf
         Th9w==
X-Gm-Message-State: AB4q+uGVlTITEsIrNAKjTAeapAxGrbwwgsS7+OordpeEpkZ3Ez97ov0b
	EPBy/pxaAAfIWH+5bezMHQCktmmSH3Gd0vN/IiNW9X3CslgWWyQ6DxkisDXZbL4xjeS7nQ==
X-Gm-Gg: AZFdTZc+9OMUCP4G7gFTWpQ+3u7MD82oSXoo9CHs1cNR4MO9e1eGez+a+a5KTZ2/FPL
	VhOI5M39DYEqujYsIqdxk5W3BXq6hiiqjs0KsdUOMbLmTrqzpQ5RZ7cAn+ln64zeyym60KnV7Tl
	XFusgfsBevNey0YMxUHYz36RjfWXL4xFY0zwuZvx2aTPZV4YZnYuKTP06KGHF1CjElHzgtzgJ3+
	DDRBJFEjmUSrjk9eIbQ09KLF4eMOg45RxCzAgwdD2uyoGwQ4zjY8wwDuXqaFwO6vd2KebvY00l9
	czULFfwT2niSiR9mMw23BDdAIz9b4UyH22LY7FpwWluVJTbyVHA6lTCZYvMzqK7lqYAvnVXtzet
	ZcJ0RJ/YPrrr2+rhDivqvxcZpj2UAIk+rYu/IrB1e0u4DrlmasTXr+yxuZv5pL3n5skAN4FWOYj
	MsopRX9Zv4/QngWZGn/y5WyUFxEuHHyTEtjF62hf9IadcEUCAW9GP/c63o97Vah+AFZIiiFGWS3
	FzfqNVK8FmJkrtjivpnj8SzBlI4R9nhkR02a1IuIwcTg2hvSRs19FUgSI8WjsF+ewgAvxkFpgBZ
	nxMeQpvEG4pUs1sCK+SkqdhaaEA1aHAdAtWS3BJg6tLmGkEhYUMtvtmCTi1PXTMBWkm050VHM/A
	Z
X-Received: by 2002:a05:6000:2c11:b0:4f1:4b35:5406 with SMTP id ffacd0b85a97d-4f14b355502mr47504804f8f.32.1798820589103;
        Fri, 01 Jan 2027 08:23:09 -0800 (PST)
Received: from localhost.localdomain ([2a0d:6fc0:13a6:8200:ace3:e063:cf32:6854])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1c3867ef2sm969657f8f.34.2027.01.01.08.23.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 08:23:08 -0800 (PST)
From: Aviel Zohar <avielzohar123@gmail.com>
To: stable@vger.kernel.org
Cc: nbd@nbd.name,
	Aviel Zohar <avielzohar123@gmail.com>
Subject: [PATCH 6.1.y] wifi: mt76: mt7915: validate skb length in txpower SKU query
Date: Fri,  1 Jan 2027 18:22:49 +0200
Message-ID: <20270101162249.46574-1-avielzohar123@gmail.com>
X-Mailer: git-send-email 2.47.0.windows.1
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

[ Upstream commit 4497665cf4f680f8befbe3c980c93917a195d26b ]

In mt7915_mcu_get_txpower_sku(), the response skb from
mt76_mcu_send_and_get_msg() is used in memcpy without validating
its length:

  memcpy(res, skb->data + 4, sizeof(res));

where sizeof(res) is MT7915_SKU_RATE_NUM * 2 = 322 bytes.

If the firmware returns a response shorter than the expected size,
the memcpy reads beyond the skb data buffer. The data surfaces to
userspace via debugfs (txpower_sku).

Add a length check before the memcpy.

[ Backport to 6.1.y: the TX_POWER_INFO_PATH branch does not exist in
  this tree, so only the rate query needs the check. ]

Signed-off-by: Aviel Zohar <avielzohar123@gmail.com>
---
 drivers/net/wireless/mediatek/mt76/mt7915/mcu.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/net/wireless/mediatek/mt76/mt7915/mcu.c b/drivers/net/wireless/mediatek/mt76/mt7915/mcu.c
index 5a518b3..5f28c7d 100644
--- a/drivers/net/wireless/mediatek/mt76/mt7915/mcu.c
+++ b/drivers/net/wireless/mediatek/mt76/mt7915/mcu.c
@@ -3165,6 +3165,11 @@ int mt7915_mcu_get_txpower_sku(struct mt7915_phy *phy, s8 *txpower, int len)
 	if (ret)
 		return ret;
 
+	if (skb->len < sizeof(res) + 4) {
+		dev_kfree_skb(skb);
+		return -EINVAL;
+	}
+
 	memcpy(res, skb->data + 4, sizeof(res));
 	for (i = 0; i < len; i++)
 		txpower[i] = res[i][req.band];
-- 
2.47.0.windows.1

