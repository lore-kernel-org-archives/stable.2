Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797352474;
	b=5Zn2vpA/45Cp9LOWUO0eoGR6SQBrRB8gFI3fsAnfBp4Q1Vt1UqHmRzVZaTZaUwEA1e03
	 eiAB1PeXcjiKBOHVlbK/J9+VXvFCSn+ic/BYUVGwaaU0cagkRc1dwWGsZsXCCIqW8Kh67
	 xSmaIR/+McumDRhTOx88rXw2CNC6RuvOFJwybaa+A5t4cieQW5YCgDpXmZAJjaxLnH5cI
	 VYD0qMyK8YN93oXcWfjvxJVH3DvaFVzKue1CbU+BiT+RwK3FBE4WOlpDS2h/q5dzuG3Yk
	 v+VDYwVfCcoBbDyJXimoD6rIsNM+bGKQXd+9zx2vYHiOPL901tx4vbdq4XoCneJwBRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797352474;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=0KI1b6kLGqUu/ydaI//3GtHvaxJxlS7OhTl6wmf7K5A=;
	b=gVz2RJ9j1aJh6WjYF5Zd399C9E/oFFtiFBCTuutL36XWHdm+Ve63LxN17MeK8yOlnGGQ
	 VD04RC5oRtn0tB6bNhbd+cLAA0polM9mUTW85iSaG41t5+gqZurOt2n5e64nxsDYQJ3eX
	 QUU+z23Cm4ytSVjKrCd/c+e7r6wslRufgmkARR86WRHUhQxcHA3yjVcqZTq4UduG0RyYs
	 Fqf0RRKVm04aVKDEmf9Y9h7614Q8jGwusq3p4k1Hf+51nGxeTUw28v9KKMY6VXSd2vj2s
	 ix55ugLsHHVFwFtRU8bMepQaQh5aZaN+opHOo1zMraEOj23g2PC3ZwF2RaX9YM47ASQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SGqXJTmE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A5A9606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 16:34:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SGqXJTmE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 724B41F01564;
	Tue, 15 Dec 2026 16:34:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797352474;
	bh=0KI1b6kLGqUu/ydaI//3GtHvaxJxlS7OhTl6wmf7K5A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SGqXJTmENPvbCIJnoh2P3co/Y0nzRmATnq8QvWc18Je0XzAGFF+ne3+ez0HR/akvV
	 qSmvyw4hcC2x5EHwGB3Rt56Ny2sOaEs2G3adYXifa5oasX0v5isxeS79k+8ZYSAi2J
	 qnh/uk/+46ElYLFSyjOUwWiDUGkP7zWZ00QIpDOU7uG4wK8hPQTUIgWVpEQa5nXuBi
	 VCk6cOhDcVdX0cvh+rf7WWA0lStlC/LKmLjskFo/E3DIYuB4k1QLYoTsyjOz7ECZ0g
	 VCB0VvaIkEYY+cngupjc4/D79WS+bxDOrsL6V1tOSG/ZvAsQHFO1JJbTy2RWywEDiu
	 GqAWt81U+QprQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Marek Szyprowski <m.szyprowski@samsung.com>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y 2/2] ARM: dts: samsung: exynos4210-universal_c210: fix BCM4330 Bluetooth GPIOs
Date: Tue, 15 Dec 2026 11:34:31 -0500
Message-ID: <20261215163419.438423-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215163419.438423-1-sashal@kernel.org>
References: <2026121504-pectin-woven-90b9@gregkh>
 <20261215163419.438423-1-sashal@kernel.org>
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

From: Marek Szyprowski <m.szyprowski@samsung.com>

[ Upstream commit 78d082e4eb600de4a28e36db89cc528712b2e928 ]

BT_REG_ON (BT_EN) line of the BCM4330 WLAN/BT combo chip is connected to
the XMMC1CMD pad (GPK1[1]), while the XMDMADDR_4 pad (GPE1[4]) is
connected to BT_RST (BT_nRST). The Bluetooth node however used GPE1[4]
as shutdown-gpios and left the real BT_REG_ON line undriven, so it was
kept low by the default SoC pull-down.

This worked only by accident: the internal regulators of the BCM4330 are
enabled when either WL_REG_ON or BT_REG_ON is high, so the Bluetooth core
was powered via WL_REG_ON driven by the SDIO WLAN power sequence, while
toggling GPE1[4] only released it from reset. Once 'cap-power-off-card'
was added to the SDIO node, the MMC core started to power off the WLAN
part (asserting WL_REG_ON low) whenever it was idle, what cut off the
Bluetooth power as well and resulted in HCI command timeouts.

Fix this by using GPK1[1] as shutdown-gpios and describing GPE1[4] as
active-low reset-gpios. While touching this, move the GPE1[4] pin
configuration to the pinctrl_0 node, as GPE1 bank belongs to that pin
controller, what fixes the following error:

  samsung-pinctrl 11000000.pinctrl: does not have pin group gpe1-4

Fixes: 4e7787929854 ("ARM: dts: exynos: Enable Bluetooth support for Universal C210 board")
Cc: stable@vger.kernel.org
Signed-off-by: Marek Szyprowski <m.szyprowski@samsung.com>
Link: https://patch.msgid.link/20261102125826.3111447-1-m.szyprowski@samsung.com
Signed-off-by: Krzysztof Kozlowski <krzk@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 .../boot/dts/samsung/exynos4210-universal_c210.dts  | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/arch/arm/boot/dts/samsung/exynos4210-universal_c210.dts b/arch/arm/boot/dts/samsung/exynos4210-universal_c210.dts
index 744039068e8f3..79c0c27d9377b 100644
--- a/arch/arm/boot/dts/samsung/exynos4210-universal_c210.dts
+++ b/arch/arm/boot/dts/samsung/exynos4210-universal_c210.dts
@@ -537,7 +537,7 @@ &ohci {
 
 &pinctrl_1 {
 	bt_shutdown: bt-shutdown-pins {
-		samsung,pins = "gpe1-4";
+		samsung,pins = "gpk1-1";
 		samsung,pin-function = <EXYNOS_PIN_FUNC_OUTPUT>;
 		samsung,pin-pud = <EXYNOS_PIN_PULL_NONE>;
 	};
@@ -572,6 +572,12 @@ i2c_ddc_bus: i2c-ddc-bus-pins {
 		samsung,pin-pud = <EXYNOS_PIN_PULL_UP>;
 		samsung,pin-drv = <EXYNOS4_PIN_DRV_LV1>;
 	};
+
+	bt_reset: bt-reset-pins {
+		samsung,pins = "gpe1-4";
+		samsung,pin-function = <EXYNOS_PIN_FUNC_OUTPUT>;
+		samsung,pin-pud = <EXYNOS_PIN_PULL_NONE>;
+	};
 };
 
 &pwm {
@@ -641,9 +647,10 @@ bluetooth {
 
 		max-speed = <3000000>;
 
-		pinctrl-0 = <&bt_shutdown &bt_device_wakeup &bt_host_wakeup>;
+		pinctrl-0 = <&bt_shutdown &bt_reset &bt_device_wakeup &bt_host_wakeup>;
 		pinctrl-names = "default";
-		shutdown-gpios = <&gpe1 4 GPIO_ACTIVE_HIGH>;
+		shutdown-gpios = <&gpk1 1 GPIO_ACTIVE_HIGH>;
+		reset-gpios = <&gpe1 4 GPIO_ACTIVE_LOW>;
 		device-wakeup-gpios = <&gpx3 1 GPIO_ACTIVE_HIGH>;
 		host-wakeup-gpios = <&gpx2 6 GPIO_ACTIVE_HIGH>;
 	};
-- 
2.53.0

