Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797352031;
	b=MZIG0SDi+zyl1GF53l2hfiFIPqrpTNSNRPLw2KIeuXNQYOAnz4GZyUAJ7Gwi0SPP54/h
	 WCk2p3+vxwPzFiysV8jqNrYNk6/chSOAAdGEoyxApnKDQFjo+p7F51QDzKI9UYDOm0jf6
	 Ym6lm3BFy14fIHNEQVLaleyYjGM5GgcPbtWHGfkBIeSVnh+KBbHkl6eNjZwPqBxPrAVbC
	 IR3StXYRDk5nco5O+B2EH/iwe7+Y09FbD5mXuQp+n56f/aVrPMGvjC7bo/iqt0FX69f91
	 N4e6vGmgQdUw8XGMxCNSsWry2jR2CEhHggvJXZdGLTzdFkBoK+jB+sEFtLvHohFhFhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797352031;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=0KI1b6kLGqUu/ydaI//3GtHvaxJxlS7OhTl6wmf7K5A=;
	b=s9hBvto/n0hV2JmGvTduIft8Q6ElcbN1op5hxe8KbBm1svkTL2cfX9nJ/6vMUod1qqpV
	 dYOzci/oVsQ03XqoAsZBMfiLl410C/r6/Vt4ek0eX90unVWf6rZ29gWtsbPW2OtHF9/jR
	 YzpwAIy9JypeQmXUtSr1n8DOjDbiLSrDb3OtZYhgoxnMsxNQSZPA11KQuiyewQomSbhjj
	 iBd86U73TGn6W+ql5hogVVZZy2fToV4XQ/y15qQErbIKGs4FJ/UIu3CY1WOf1eUoKjMhd
	 aucwlBnrhEvQN9Gvt4iwimY2ykXMQO90+mL2bJV1i8SjFv4Gj6h/gPmF8npncSGOcTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HSd+57vC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15EA8606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 16:27:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HSd+57vC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6B83E1F01565;
	Tue, 15 Dec 2026 16:27:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797352030;
	bh=0KI1b6kLGqUu/ydaI//3GtHvaxJxlS7OhTl6wmf7K5A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HSd+57vCn7Qg1htKQIYs2p8+HV2U5QjyUohkTQjfhdC9PWFdAKz7RY72Db3bvNWC+
	 FdnDJO7Uc+BypuRDlLq0T3/zunHP1ZvAIv5WnxJoXaHUclyORsMhbpvgzJkMU/ML1/
	 3GE1v0zaQMlw2wQ05/6tez8G4lym7VLBeWcIxh4BQKS7IY5xeb/eBE3vRFQGv7MtEg
	 i7xfUQV4bGgxMQ0MCY1DVsBGg1VmVYmlPcQhjwCr+2aWCJIdiGe1a04GLqq+YIH3T2
	 JM4GzSGRsDlwnIFbPM8F6OgIXlXRaeElHPSBwi+HJPFmORcy+JTc0Sl80w/v2eQIh4
	 u2r2oEJpR8EwA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Marek Szyprowski <m.szyprowski@samsung.com>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y 2/2] ARM: dts: samsung: exynos4210-universal_c210: fix BCM4330 Bluetooth GPIOs
Date: Tue, 15 Dec 2026 11:27:08 -0500
Message-ID: <20261215162649.319749-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215162649.319749-1-sashal@kernel.org>
References: <2026121503-oblivious-fifty-b0df@gregkh>
 <20261215162649.319749-1-sashal@kernel.org>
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

