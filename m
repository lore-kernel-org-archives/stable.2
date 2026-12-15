Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797353507;
	b=lHOY107cN+UIsNEAZd0Yq+WshSKPmwlxvXIT5g7NyOnojq9/Jx5crrD4x+M7ROTjr6YN
	 rZE4GHkxp1cwdKK0itWOZW/NEh6AO5YqRqaAMPjpQG72BbIZoRnhT0mrnBzf7yIaZI3cO
	 1EXI+xwPKYGP3E3WjVrdR7U9AQ/9E5eH1cUrBi7KuTAggQIikzBW47hj9pQ4Bd93lLRxc
	 4leSYVRdTYMFjMfCsyPXq9VbKJCvmDGa9PObG0Tjit1bpO4q5xjZreJTs2D8uBMKoJldY
	 DRIn+VQWylcvGHdmh80GxugPonXQq+mgHCfSmLd10LrREwnERRWxX60EL59CvSI7c7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797353507;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=2OIhVeYRTELEg/8dV4MeAdeM4cx8y+5qm61uVuYurtw=;
	b=l1My3Fovvlzha0C4b7MIT3/1RGxyzlS5Dl6gNWrTTg0aKGT6rE7noA0QZlmGr6oDKM4T
	 GwU/NqBp9gt3N7gjxxl/YcI6UtJI8fkR2rNoCdJIvuHSBicmh2BbOY13ZhmYh6xBUPyI7
	 jidtIiTULF6QNCIasb2ZR8TB48Ys8p1W7x8o4tmeVjNYg88P8KnOyLiczMtEbj6z1BBFa
	 03BVDckyVN+NlJOy/lD77jcSjSeF6b6gbotGQjBi/uqaUSoT2YhVkAjGKK/BHoUlYHjhF
	 mRNkmGrai+V4bvg7zX84zyAQlgsqc3IySS9wvgVlS+7HEekqcSgWmQrWQJtGKIx8lQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fssfwgS9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CF3C606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 16:51:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fssfwgS9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9353B1F00936;
	Tue, 15 Dec 2026 16:51:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797353507;
	bh=2OIhVeYRTELEg/8dV4MeAdeM4cx8y+5qm61uVuYurtw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fssfwgS9GZHJGO8C+YVYulTR6S1cfq2w/BxkdzBwNSVioodvY2hyBBDW0pco4iG18
	 BJUuFfSriVn8oS4XSY/V1Gc0e8G7DX5gYI0mJ6CJxF7r4wgBe34fLjy9iCpQtVraQb
	 6vHxgkGVxedHbLAcB37d5RySTLF6yWhqpUeD10nykLe5MNEt7G2LdAKgKD+ZSj/Emz
	 Rea3JMmdDXZXokpqN6JMgPP0teId52W2n0v2T8FK0ozgPqAD9a9ml9NYQnNRArmsFv
	 NfGu7oaCKAmQN0zF86HdWe2GUoDmcMOfBr3FluLRrnDpQtBv+9j72iVANLNgFhOKff
	 nQDHKdKos44SA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Marek Szyprowski <m.szyprowski@samsung.com>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y] ARM: dts: samsung: exynos4210-trats: fix BCM4330 Bluetooth GPIOs
Date: Tue, 15 Dec 2026 11:51:45 -0500
Message-ID: <20261215165137.711594-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121513-blasphemy-pacify-bcc1@gregkh>
References: <2026121513-blasphemy-pacify-bcc1@gregkh>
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

[ Upstream commit a6b33da67ef16a4bdf359d4e76870b1ba1a1360a ]

According to the board schematic, BT_REG_ON (BT_EN) line of the BCM4330
WLAN/BT combo chip is connected to GPL0[4], while GPL1[0] is connected
to BT_RST (BT_nRST). The Bluetooth node however used GPL1[0] as
shutdown-gpios and left the real BT_REG_ON line undriven, so it was kept
low by the default SoC pull-down.

This worked only by accident: the internal regulators of the BCM4330 are
enabled when either WL_REG_ON or BT_REG_ON is high, so the Bluetooth core
was powered via WL_REG_ON driven by the SDIO WLAN power sequence, while
toggling GPL1[0] only released it from reset. Once 'cap-power-off-card'
was added to the SDIO node, the MMC core started to power off the WLAN
part (asserting WL_REG_ON low) whenever it was idle, what cut off the
Bluetooth power as well and resulted in HCI command timeouts:

  Bluetooth: hci0: Opcode 0x0c03 failed: -110

Fix this by using GPL0[4] as shutdown-gpios and describing GPL1[0] as
active-low reset-gpios, together with the respective pin configuration.

Fixes: 132e900a47b8 ("ARM: dts: exynos: Enable Bluetooth support for Trats board")
Cc: stable@vger.kernel.org
Signed-off-by: Marek Szyprowski <m.szyprowski@samsung.com>
Link: https://patch.msgid.link/20261102125811.3111427-1-m.szyprowski@samsung.com
Signed-off-by: Krzysztof Kozlowski <krzk@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
Depends on <20261215164038.518266-1-sashal@kernel.org>

 arch/arm/boot/dts/exynos4210-trats.dts | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/arch/arm/boot/dts/exynos4210-trats.dts b/arch/arm/boot/dts/exynos4210-trats.dts
index 8739c40046bc6..29d0b617e9e2c 100644
--- a/arch/arm/boot/dts/exynos4210-trats.dts
+++ b/arch/arm/boot/dts/exynos4210-trats.dts
@@ -465,6 +465,12 @@ EN32KHZ_CP {
 
 &pinctrl_1 {
 	bt_shutdown: bt-shutdown-pins {
+		samsung,pins = "gpl0-4";
+		samsung,pin-function = <EXYNOS_PIN_FUNC_OUTPUT>;
+		samsung,pin-pud = <EXYNOS_PIN_PULL_NONE>;
+	};
+
+	bt_reset: bt-reset-pins {
 		samsung,pins = "gpl1-0";
 		samsung,pin-function = <EXYNOS_PIN_FUNC_OUTPUT>;
 		samsung,pin-pud = <EXYNOS_PIN_PULL_NONE>;
@@ -543,9 +549,10 @@ bluetooth {
 
 		max-speed = <3000000>;
 
-		pinctrl-0 = <&bt_shutdown &bt_device_wakeup &bt_host_wakeup>;
+		pinctrl-0 = <&bt_shutdown &bt_reset &bt_device_wakeup &bt_host_wakeup>;
 		pinctrl-names = "default";
-		shutdown-gpios = <&gpl1 0 GPIO_ACTIVE_HIGH>;
+		shutdown-gpios = <&gpl0 4 GPIO_ACTIVE_HIGH>;
+		reset-gpios = <&gpl1 0 GPIO_ACTIVE_LOW>;
 		device-wakeup-gpios = <&gpx3 1 GPIO_ACTIVE_HIGH>;
 		host-wakeup-gpios = <&gpx2 6 GPIO_ACTIVE_HIGH>;
 	};
-- 
2.53.0

