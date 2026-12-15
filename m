Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797352856;
	b=jwnxUZ+je90K/rl+ws0eVXcwA/t8yBBoV8EdqsnWrAq5D1PaxWsyNKSb8Uhy5jJHVgzN
	 CPJn5C9+LlJTLQaqrNocsqeVnDRz7Rv4S/ImqXEVz1SwVAw/ZbnOyCnKzwEHpiCraHAqN
	 IFmYQ45jyeuxm1VdJQTZ3OUPeALLhox7+A1eVSA0tLtfg8iev7OpVUz6V9edwpzKP9obV
	 IVBD9l+1qUDXlN8PgMy4Vb2m5fz1ynQ2RN9U1IgDrRUzaBXJxCsYQTIMhMKittwZhVmnd
	 JmehktJ52MoYXR61n7XosGnvPghCbrLXM5EZurRsvHKSsUuRMWt9T1TjM//xJyGRmCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797352856;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=oiXKPuNol2Upw/070NMsPZn4sk6klTIRiKdj/5LMjgg=;
	b=Km6wxsuYBH5qVJO5pCy5zTHuY8s5KtDUwb18cgKMI2OsVSGT4WxI26jBRzMReLugw5QH
	 IkTBOwh0zhnn6EqAxHtVHFZ9QWDgihTPIYsfjHGQHIxOJ3fCjsjqb9NQulimM66DKhY3o
	 lyzFnzsWn+GHuUy+VH9IY/2K4I5bESAl3OIE4ZgoTFyk06onUgsvpEHgVqCZ3R1FNowuo
	 Z4a6QUORAEawXG3bt8oiUNTnqpHACzJcNr1gUK6Fr3qdiOPs0nMxhNQnSxqn0bPJPOZHN
	 we477S/LeWl98AAwjOQbCLfXYPz5NkzCsf9l3SBBOt9qpyJhlsJqGMMsJaMbEi7JCyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XDdQPK1B;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6681606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 16:40:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XDdQPK1B
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EFF721F00936;
	Tue, 15 Dec 2026 16:40:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797352856;
	bh=oiXKPuNol2Upw/070NMsPZn4sk6klTIRiKdj/5LMjgg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XDdQPK1BQ7KsuusNt70Cv8YC5pdJHCvNaKL0//9rXUO07TewQvMLCEoOSNDXs+uFP
	 dgSuazLeu1toXWxd7QbIEzAC6ldh17oLNduaB21TVLaByoyK1LCKEJMqn4X1eC4JGC
	 2gG0Q8VSQdnt2cWry8mXd3w+H/x2TBhRCIh3Cf+SO+nlQ++n9Y2USaqbTivqvdtnzh
	 quysv1QzwZwjn1xmr8lxF1HIXwdMq8Tsd2I/W04ghxwrDr3k19Vos6fHlk8pQkYoFz
	 ce9V0ZjK16Ug5NsAV8AuL+Y4Ck9JTFjRN+8c+S2I6IOz7NLIl5cSPrsX2NmkmhSFUo
	 7bp3qXn1arOuA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Marek Szyprowski <m.szyprowski@samsung.com>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y 2/2] ARM: dts: samsung: exynos4210-universal_c210: fix BCM4330 Bluetooth GPIOs
Date: Tue, 15 Dec 2026 11:40:53 -0500
Message-ID: <20261215164038.518266-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215164038.518266-1-sashal@kernel.org>
References: <2026121504-hardly-antler-da71@gregkh>
 <20261215164038.518266-1-sashal@kernel.org>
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
 arch/arm/boot/dts/exynos4210-universal_c210.dts | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/arch/arm/boot/dts/exynos4210-universal_c210.dts b/arch/arm/boot/dts/exynos4210-universal_c210.dts
index 3f0ecacb0c7ed..0f7c1693ed22f 100644
--- a/arch/arm/boot/dts/exynos4210-universal_c210.dts
+++ b/arch/arm/boot/dts/exynos4210-universal_c210.dts
@@ -534,7 +534,7 @@ &ohci {
 
 &pinctrl_1 {
 	bt_shutdown: bt-shutdown-pins {
-		samsung,pins = "gpe1-4";
+		samsung,pins = "gpk1-1";
 		samsung,pin-function = <EXYNOS_PIN_FUNC_OUTPUT>;
 		samsung,pin-pud = <EXYNOS_PIN_PULL_NONE>;
 	};
@@ -569,6 +569,12 @@ i2c_ddc_bus: i2c-ddc-bus-pins {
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
@@ -637,9 +643,10 @@ bluetooth {
 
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

