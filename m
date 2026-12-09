Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796815747;
	b=xfO92/KaiuOE/Uh7cjt9dS1yHf6erxKStO7poAR7WsMP/qoc0o/uKgi2owFUEhrWU72G
	 KHX2KMVmeWKCnhYD1bD/FZOmh6iWpDoUDeTsBeFfR+oBslIBASwTPYgsNls39Sw4jXXi1
	 0GSCNT9lso10d7R1+77vuGLOxtWLRiVEq5QfxcrFyWaYzijSrR0x1hjoPVJjD/Ps/GYgU
	 o2uJp/u1Nzfs00uxWq8Y+XBnpvCy9IAnx6JSsu0eeYXUzM5we7JcijVe4vgChMUqO/iQR
	 Ktgen9YrgJm4J32wHI9293UMfmenyfzSk/rwj37vZfsOcS664etGzcHSsSZeAn8dx7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796815747;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=HcWI5osp9c1Fo1du/KuGgCIg+GkYpiBkXApbCv+z8H4=;
	b=GPKVpivLJzTTzhaGtDwB+s2yucCqycdOFwT+/hiwdtS6MCXSchTniujvRcvjT76LqJeE
	 cA84qdiF7rD/RjO3A4HhA9o0ZSJBzDfIzLjlMA8oIP29dOUzjd1xPdgtpdhuFGvQFxASP
	 XJc351Dw2dJm+V/N2h7bG7l+oaFJgo65lzIB6I5HnDse71cRBeCvlsOZjgn6HDq5HLGEA
	 1C3+NeSznAO0PWvId6acCenyUhfapWI66754iMT9M/VW/AndXC1A9j8AhNhJb0IRumnN/
	 +Y7bqyOJfegWPGZgzK38Nh+aKnBtki8s4eXEufWGOzYnTXRjXKK4x5VQhIOvWW704Yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=RbRwXnih;
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EC9A606A68D
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 11:29:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7EC9A606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=RbRwXnih
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c516a574bffso109507166b.3
        for <stable@vger.kernel.org>; Wed, 09 Dec 2026 03:29:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796815746; x=1797420546; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HcWI5osp9c1Fo1du/KuGgCIg+GkYpiBkXApbCv+z8H4=;
        b=RbRwXnihI4di3/tzc4vPSjko/YvbtWX+lIh0ozaL2zBgRN9EzTLOy8PpwmQOz1mMnc
         adfeBlEianepveHNOOI010p8f/WRpwrPrHEpLrVNY0bh91a1z0b4Q/B/hgcxFXVyy6E0
         SP3ttEX5+i/K/Zqx2MjFs5jqhbDZ/MRNO7/LCJh9Bzqk5S9SMKGImyh9gU6Jr7W8H5Q9
         5MQhQuXSiu8+VE9MhAIvpsGlFfgupffgbjYiYdFZzk6F5ARRnE8Wbqe6bQbs+lDvl01W
         xVs2oe+0ycxTXSxDuQ0gm3lOfL5CJtJQXfAM6h7DX7LfKvTBmDZ1JLCDnnzeFbbNXZrv
         QihQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796815746; x=1797420546;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HcWI5osp9c1Fo1du/KuGgCIg+GkYpiBkXApbCv+z8H4=;
        b=cYsLDpD0Lj/OlqO0fQel84zTb0b23I16z/hF6l4WVlK2NoohMdqQkEAv7ElrAqwFCa
         zldjfUIzwxbWqbFheqOu5XZaIonlu9N3menSd65tivi7m7sHs23RtnUB+vIKC4H/gQnu
         HJizvD7dRcJFIPCYDMH/ym/ebRBXNsG013qVIMdYePNBxH4q2BGeI7Yeszxmq0vbb/Xg
         ZHV8gL0eGBa4qEFZxS0JR6Fz+isJmBUs2CUM79iCZWW1bQ3SolGvxMePIJK1+KWz34Wo
         tCFNEWpQH2d64LQKPIUO0wt4c63dtomBoSlSIUzxV5iglUi1Elzq3fgjMbT+RW2QDwpN
         4meg==
X-Forwarded-Encrypted: i=1; AL+hErF5scm6b2Bv0imBNU+Up+uZ7VWXRmWY9qBd4IfJz5qGSf/mjRRV1x6DRFZkdxcrdgIfB9qZeGk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHuOl1jwCtp0gBMUSZiIAa5h5+UMj39dLAtSAj1/uk7ATZRiFTY
	9fGXEYejev+Kf6lIN4GvAnAOQnkoab6QCAOtTorNoFMpcNU3as0pqX6xOdE59Vtz2oc=
X-Gm-Gg: AZFdTZeHBihOqghKtlt9RAHd1usotCZvSAa3eVU32QNnvkb14+CBRZB0zZ2KOhy3mVp
	myoza691YLQyacf2YBlf+2xBBwRM/TyUEepxio4HQRZsFjkI0Hcv+NDvnJ5Dwsw+LoO33jk3OC5
	gkh7mfHBgdLOzuHlCp3EuatSL9Qd+p/nUxJ50iNpKooIT89FmHuCFimsPqqzn4nyRSTiXuow8BY
	CYxsmxqQngzvpqho79itNkmeCj2+CRLtDts0d5WI5tGV2Sz1C0mmUk6rqHBkvw22Giwf6s9P3hU
	+CWlzBALGRJ7RZlrb8Ei6H2mef1zlAaZghUY3Gea1YVUWmSzw+uEiuCNvHsmfTH2Cw/l7hdqlI0
	/F7L+ir45e7LkSe0r89RPkNjKPpij5ecDdMtyBYgbreb/P6uiAhRy5vcd9IGZjmP7hwP4OLK5p9
	I5+OH2JNVJ7+kW8P1DYAL4NWeJeK31ESiqMXKG1KtefgCcvq21xh4KBRGyrQnIryK2Ma1pDhPDz
	D/q2fIGbSRNqv07f2ll3FXSwn6538GfWV4ht0CiUzAMZkiSHNq9+47WuP7iEoTml31b3NgpoB2C
	JDsKp7pyq+nu5hAjSJcDyq5o60MpG8X/wajMIIuWnMkP4rRvRVgzJtOmz8rE1KKdupcBvQdnnF1
	kyMY7AAOBPzkiSzqZ9QI=
X-Received: by 2002:a17:907:2d93:b0:c3e:f39b:2286 with SMTP id a640c23a62f3a-c5595e00377mr189095666b.0.1796815745952;
        Wed, 09 Dec 2026 03:29:05 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597bc7c13sm70635066b.20.2026.12.09.03.29.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 03:29:05 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Wed, 09 Dec 2026 11:29:04 +0000
Subject: [PATCH v3 2/2] phy: exynos5-usbdrd: apply gs101 postlock tuning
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
Message-Id: <20261209-gs101-usb-phy-orientation-v3-2-8ab2712ba449@linaro.org>
References: <20261209-gs101-usb-phy-orientation-v3-0-8ab2712ba449@linaro.org>
In-Reply-To: <20261209-gs101-usb-phy-orientation-v3-0-8ab2712ba449@linaro.org>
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
X-Mailer: b4 0.14.3

Phy tunings to be applied after lock are never applied on gs101.

On gs101, gs101_tunes_pipe3_postlock[] disables the high-speed squelch
detector when in P3 / U3 to save some power. In U3 (USB3 suspend) there
is no SuperSpeed data traffic to detect, and link wakeup uses LFPS
through a separate low-frequency detector. Disabling the high-speed RX
squelch detector in U3 avoids keeping it powered while the link is
suspended.

Apply PTS_PIPE3_POSTLOCK once the PLL and the CDR have locked.

Fixes: 32267c29bc7d ("phy: exynos5-usbdrd: support Exynos USBDRD 3.1 combo phy (HS & SS)")
Cc: stable@vger.kernel.org
Reviewed-by: Peter Griffin <peter.griffin@linaro.org>
Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/phy/samsung/phy-exynos5-usbdrd.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/phy/samsung/phy-exynos5-usbdrd.c b/drivers/phy/samsung/phy-exynos5-usbdrd.c
index ccaf0f27c4c8..f647688c3bfb 100644
--- a/drivers/phy/samsung/phy-exynos5-usbdrd.c
+++ b/drivers/phy/samsung/phy-exynos5-usbdrd.c
@@ -1745,6 +1745,8 @@ static int exynos5_usbdrd_gs101_pipe3_init(struct exynos5_usbdrd_phy *phy_drd)
 	if (ret)
 		return ret;
 
+	exynos5_usbdrd_apply_phy_tunes(phy_drd, PTS_PIPE3_POSTLOCK);
+
 	/*
 	 * Set this while still holding phy_mutex, so that the orientation
 	 * switch callback can't miss an orientation change.

-- 
2.56.1.987.g2ec0ab4260-goog

