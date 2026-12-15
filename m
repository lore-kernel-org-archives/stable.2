Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797350832;
	b=TfaxfJcQ/AUtXY+wEoMzjNVlZU2ZJOkIINdyBLmuCAmPHWQ/REOk6jMNVDcnb21woalw
	 pRcsRnCFEw5TVzlLzIUh7ci8s719EFlm1TKHIbxPaHJI7otltMzAFjY2umVUYEA9L+Vz7
	 6/NHdNk07QpWdQxuNZhSkvYH57v3ksEEkhGzibS/qR8tWyociZ5WjWk0JDUQoVVr5ds6A
	 asirdRzDqf6e9qOixsXMq9+H+5kaZYVqpRQtJVYv/5VgIvENVb8bqTcfABeqOR4jHWZHV
	 4dzRoN7c/q8q2C2ZQ78A6Tc/iKZOaFag8NPaF59kNXuJTNr40NBzi5ikqLTcBZ9RMWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797350832;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=0KI1b6kLGqUu/ydaI//3GtHvaxJxlS7OhTl6wmf7K5A=;
	b=sZeQaLA/WwQGfmb/3Zz8RCelY9Te93MMRMqjCUBpThK9CnbfdicyyBYXTTuPrIktE4wZ
	 dOwIGT64e5pMP4YaBdW7phgBOxlKPqhA8qAPOxQhNb+0G1KhJtRYAa1IKATaTmJF+lQvD
	 pB4TM9nBuXYKRuoe7Sq0hGaM4JSReP2+Ow8UZD3Bd67E+fTd9LqytNpBmjzp1sGiaMi8P
	 1X9+vruveocm2x5a74T7jh6acxLaX6B4FdP+zOxlM5jPGMwg8lD/rWEKesFH5r2qFzR2v
	 EB7Kt8FczzyneixwuVCLx6y8BrLvCa1BfOQTxfHPD+fP/5CirOkpcAXriMZ6GW9sYIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=adoOcHrY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7497606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 16:07:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=adoOcHrY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 240031F01568;
	Tue, 15 Dec 2026 16:07:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797350832;
	bh=0KI1b6kLGqUu/ydaI//3GtHvaxJxlS7OhTl6wmf7K5A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=adoOcHrYC1N1PU8SMcy2gYEVMOtMUx69K7oGdcVv6OqVlUSJvUfKSlmt6TTbGZk+U
	 a6Nxs5noRWeQoigPUalY5eOUrlWdBJ9SXDGrQnwhhVKbSuK8gTmuGAHy8wrP0RXYWl
	 RL875vSGuaVWwm0wu5bacKP0CHtN03RwakOs/PALhOwwEPyLlM7eW4uWvOcmLgy1fp
	 LfHcxLMcg2tzzWRL4BQwlhypOzJ+bgtJCZVqk9mglE3e8pLtcrqyClB9gWRX/8i1B2
	 64tEbyVqKSeMM0T1WdFo2l90Eds8IteT0TUg+Bcr/w/4WcOQP1B9mJl43gOUVHETAc
	 SyPMp6hs8wbiw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Marek Szyprowski <m.szyprowski@samsung.com>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y 2/2] ARM: dts: samsung: exynos4210-universal_c210: fix BCM4330 Bluetooth GPIOs
Date: Tue, 15 Dec 2026 11:07:10 -0500
Message-ID: <20261215160659.163459-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215160659.163459-1-sashal@kernel.org>
References: <2026121502-mama-pulse-5061@gregkh>
 <20261215160659.163459-1-sashal@kernel.org>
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

