Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796815681;
	b=oFGJ6kpWJq11A0IU+C3qEzV7wo9r8bUbxEYWfMZEYuzrmspghN2+UL4EMc3OKacBjZL1
	 zZshmaA2t8NnFajkPHj2GrAcMOYS3qr/4siFGlQ+/lxlQUHhgbZEjVnKFiPEF1AgdljIv
	 0rGSF5zOmfyxXW23TDvcJKJkXnxVYEqG0K3BI7+yFOJbD8N0p+EWyhF3DYGQ03YagyKKd
	 lzmcMn2TUAffhrQiVhyNGHQJwooYL5ttQ+MxH02dlz7K+AL3fQGt2QelounkrA1DAexqK
	 mI1eX3jdwBpCUBWvv3Wg4aultmpFrCsG5dE/D1l1CHQwsqiolTKcp9eutFob4twn7EA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796815681;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=/RkEwAmYmFAKQeHXhh3TyJLA8qc7Rt7ARODpshcg+F4=;
	b=LAHGwUyrM0Kz3lWpHJPYL1eil8JM/SL2DQTNcwC5pgc7OdA54/CxpWtxEcc0eWIqwp1b
	 Wf5cAi0LJ4EwM1J6nSFeZFIbE1OLx/TwZRbUz1SxJXuCk+hrbty++0wJYgvTOqA1G7L9x
	 RoSdNAfgBRmnFjISyiZZbxU0JKaMVE8GP1xqnYN3Z8Wwi9PMMSoLSDyzFnf6N8QORuz6N
	 HEDu8Oh4mrFKSO+wbw3VfUYv/tmJEOXuQyM1bil00nDmKA5kud7atEUoxIiOneUbJrVE6
	 a5MGkZ69Q7EisXcj6Fkw4Re42sXIcyDaJeZ6L2qU9LbRFhtQV4pY3jmmY99aU+SS2JA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="u+Ri4i/T";
	arc=none smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57214606A334
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 11:28:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57214606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=u+Ri4i/T
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6bc91681ccbso1028452a12.3
        for <stable@vger.kernel.org>; Wed, 09 Dec 2026 03:28:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796815679; x=1797420479; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/RkEwAmYmFAKQeHXhh3TyJLA8qc7Rt7ARODpshcg+F4=;
        b=u+Ri4i/TSZUKj8FGK3fl1QyIjmPKmtR4SAZRlw2bNrIlw6OvEDNVPyvspZrmb916Kk
         Nr/D8wS34c2QFj7jX1WLIGXWNfjOEgRqToyyCmnHvyxA91RFP2hZLGHWXBqOfHtD2+Xm
         yQ1URowlRq0SicCXfGEMrqF6T+wEXhUHu6YK/PdwJpAgAm7rH1OhTUkxkAGDcdJFA/n/
         3BJ+m/zXrL8EGbR0Q00Q7WODy3yDHIU5cdHy4Nf4hT6QY2KnlwqZ3V4STxBjWbktwDNL
         CyDuh05JiVZbWjB5Ggr4I9dPTk9vZR5RAOVNEONLG39PvMLSrSESGXhAWv68OdOwVrVD
         lj/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796815679; x=1797420479;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/RkEwAmYmFAKQeHXhh3TyJLA8qc7Rt7ARODpshcg+F4=;
        b=phxfrEi9Im0zRR5Wp4wmYlPPCKaZhzMpfQ4+56ZfC3ZcwbqYTqbH9BgwNhldfjwURW
         95w6Tg2mu7A/zFGWwMuvLtpEMxL80qHjYmChjyQRbyGwW0AQbfzSty8CjpTOOtzndYhK
         89Yb8DS8TTKe51WRxj1b0abpRop0m/i3sOCTQrHaOphgFjObIKYB7++MvrEGorX27BGq
         6cENZouJI7i00lp4J1/ZU+5hi8x/+xxypd9ZKAqdmuf4mB1+G5dMs1UhK2Vp5U2rKzMu
         bt5qwmNQZkyszbp6WeOXK5FkSTcAUYbEgbdvW82v0q/v5cLUdoSm8Pu2VK+BeqC5y/Eg
         kFZg==
X-Forwarded-Encrypted: i=1; AL+hErEBQD7fObF2AOGrpGTb8gZ2LgXvLQSxVAvyS0MAAM6DHZNo3m7dzssFaS89LOuUO+0rXs6SVSk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGSCbJEu644PPS+YmadivHMJb7GMB769PrpARhXOx1MDn8dI7S8
	YWWW1JSdIE/mp9q77M9/e2WObeBk+bt1EceqhhLNJFsEQWQp8q4yqThOqxpAzC3WnKA=
X-Gm-Gg: AZFdTZfx8qYDHg+AKIvttweKXvXZYnUnXT8TRGMGPUaU8R9AU/VzlauS2/LOdnqLdJi
	GafgdCvY/Fht69+JJBc7ENHiLXq00VPrJBb9YEMi9VH2J7eFvVhizT2BZnLlp68w4XXhzyRUztp
	2i7abd4CseEkygFa7HpPBxpe9e+op9TGUfqi/FSoY7DsJTMUMA204zneo67IbIMC58iyOa6slFB
	4XBy9ykaeG/cNbuPfBbpVsifXake+UCGDyiIeWbXDbW4+sIi6PEqOZ7VIxtCowyKP+O361DYNbi
	X/atEXg9d4p7F1KcTddFxrRJa2YSvCGDWKg/SVcM6xBPnqx5a6eryirEKFVHvP+BdMhZG+YdnhW
	fL/xCqDGHX9kds14XHo1qRpPJ237b0qRDKSWXkFkctuCxL5KfbzXW3wApeXgO4OoBMqfLgltCkW
	HKgWl+pULMyIX9e8lu4dG6E079pSxnfLLfVaWuSnh/nbBxDDHnxnS3X4FdEEBaPnlo2DOPs24vI
	gtAl+bFM4HbtG7D8gPDcKlgPqT05Ew5Sq0rRZE3DRAHo3FFf2uWMJjrzlI0Eteja5lQElyLnixM
	IrUJGG6RWD0SesKoomuqNl57pIeNAEmLHNNQcyzZJ+HGAO/ue4wMftSI4+ugxZrajZOqL3nE+Bm
	9W/0csF+evwySCN59/A==
X-Received: by 2002:a05:6402:5188:b0:6bc:a422:faa8 with SMTP id 4fb4d7f45d1cf-6be6660cd7amr1767760a12.43.1796815678718;
        Wed, 09 Dec 2026 03:27:58 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be69ce4d38sm609876a12.36.2026.12.09.03.27.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 03:27:58 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Wed, 09 Dec 2026 11:27:52 +0000
Subject: [PATCH v2 1/3] phy: samsung: gs101-ufs: terminate pre_pwr_hs
 config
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
Message-Id: <20261209-gs101-ufs-phy-oob-v2-1-ae799b9ac9a5@linaro.org>
References: <20261209-gs101-ufs-phy-oob-v2-0-ae799b9ac9a5@linaro.org>
In-Reply-To: <20261209-gs101-ufs-phy-oob-v2-0-ae799b9ac9a5@linaro.org>
To: Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Krzysztof Kozlowski <krzk@kernel.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>
Cc: Kees Cook <kees@kernel.org>, 
 "Gustavo A. R. Silva" <gustavoars@kernel.org>, 
 Nathan Chancellor <nathan@kernel.org>, 
 Nick Desaulniers <ndesaulniers@google.com>, 
 Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, 
 Juan Yescas <jyescas@google.com>, kernel-team@android.com, 
 linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
 linux-phy@lists.infradead.org, linux-hardening@vger.kernel.org, 
 llvm@lists.linux.dev, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 stable@vger.kernel.org
X-Mailer: b4 0.14.3

Booting a gs101 platform with KASAN triggers a global-out-of-bounds
read during UFS PHY calibration:

    BUG: KASAN: global-out-of-bounds in
     samsung_ufs_phy_calibrate+0x144/0x530
    Read of size 1 at addr ffff8000825a894d by task (udev-worker)/179
    Call trace:
     kasan_report+0xb0/0x108
     __asan_load1+0x98/0xa0
     samsung_ufs_phy_calibrate+0x144/0x530
     phy_calibrate+0x70/0xc0
     exynos_ufs_pre_pwr_mode+0x280/0x2b0 [ufs_exynos]
     exynos_ufs_pwr_change_notify+0x208/0x2b8 [ufs_exynos]
     ufshcd_change_power_mode+0x58/0xd0
     ufshcd_config_pwr_mode+0xf4/0x1f0
     ufshcd_post_device_init+0x2fc/0x4c8
     ufshcd_init+0x12bc/0x18a0
     ufshcd_pltfrm_init+0x200/0x3d0
     exynos_ufs_probe+0x48/0xa0 [ufs_exynos]
    The buggy address belongs to the variable:
     tensor_gs101_pre_pwr_hs_config+0x2d/0x40

samsung_ufs_phy_calibrate() iterates through each configuration table
with for_each_phy_cfg(), stopping only when cfg->id is 0.
tensor_gs101_pre_pwr_hs_config[] omits the END_UFS_PHY_CFG sentinel,
so the loop reads past the end of the two-element array into adjacent
memory (offset 0x2d is cfg[2].id).

Add the missing END_UFS_PHY_CFG terminator to
tensor_gs101_pre_pwr_hs_config[].

Fixes: c1cf725db106 ("phy: samsung-ufs: ufs: Add support for gs101 UFS phy tuning")
Cc: stable@vger.kernel.org
Reviewed-by: Peter Griffin <peter.griffin@linaro.org>
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/phy/samsung/phy-gs101-ufs.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/phy/samsung/phy-gs101-ufs.c b/drivers/phy/samsung/phy-gs101-ufs.c
index a15e1f453f7f..d4af94f3fed4 100644
--- a/drivers/phy/samsung/phy-gs101-ufs.c
+++ b/drivers/phy/samsung/phy-gs101-ufs.c
@@ -98,6 +98,7 @@ static const struct samsung_ufs_phy_cfg tensor_gs101_pre_init_cfg[] = {
 static const struct samsung_ufs_phy_cfg tensor_gs101_pre_pwr_hs_config[] = {
 	PHY_TRSV_REG_CFG_GS101(0x369, 0x11, PWR_MODE_ANY),
 	PHY_TRSV_REG_CFG_GS101(0x246, 0x03, PWR_MODE_ANY),
+	END_UFS_PHY_CFG,
 };
 
 /* Calibration for HS mode series A/B */

-- 
2.56.1.987.g2ec0ab4260-goog

