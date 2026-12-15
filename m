Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797352030;
	b=iEppAln1HxT7FEVwu/9w54pOsu3454eqXCGE7NUTPHW9nyYnhu9TBv208w8xS06WdH5U
	 48V/VAIbp+dEaFd+aRAGMzYx6ABLwee9CCPRNmcVfHTxjcDhwBN3/TsibRm6XLsWCJqbF
	 LdTNuHEWH8wBKQLhSgMmro2RhWAJJxpEI7hUqf2l516YaweT29h76j/+51Tnn7YWnH6a3
	 XZ5RIo8ubWeJB0tiQCj0riIXrGk3dXMQnlsErTia4M03TWf8U4/bKDGzUspqJZZUf4KdD
	 b6+NL8W7Y7zn4HjsY4RFS9ruJIbjqOsOtDCT+hc6fOgjUF/V6k+kCtvZe5lKjBHRENw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797352030;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=uiFsffRSOc0VgMpiMWFCQJtspFmnRZM/S65ilOm+jYo=;
	b=xPohOrG66j0w8Qw6YFeaoMAGpsVexqbj+jqbqsPJrw4vk+fm1YsLO6qSBCk9oVIFXjqg
	 yUdTNxfoYQqRxu3Ldbb0XYenuFxBjQKVOBqg6EQtvt37JRR/aroA1CXkaVBFKX5v/UEn1
	 g1fZ/w7+6dwjIE3Xb17hx7GA2dA4Znpo8G7xAOgSQJS41oFfSgmQTvqZvTrNsSYc5H1nv
	 sQP6+qSrNa3eyGhJA+AhiSCpCEaOEht4sj2oJzxsjEfOXC+VpfEvLOev8i3UOKQnem0cb
	 942BgAv91/BcsXnRoUefdEvMFE+LY1Gf0Tt7aDggMgDJX1I3I4aREqFQmx0Ej9JPRIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=otpn7Ad0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81077606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 16:27:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=otpn7Ad0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A46431F00936;
	Tue, 15 Dec 2026 16:27:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797352030;
	bh=uiFsffRSOc0VgMpiMWFCQJtspFmnRZM/S65ilOm+jYo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=otpn7Ad0gEodwC5OfuW47Mmz4VtvA62TzCe4YXC0CyWAtHNNMf7wlGcuv2yyec8dy
	 hN8Y4UiZIz0LS8EAy6rbVvpX3oOLGVWLxoJXhnEiI6zQPgGGIwx8pgrIbLR2WIeyWS
	 QSRfIEmzUu8rDSAWbeR5qFDId1QgpZeONTr+1jJ1gpynCnexnz8EKYZeLB1hoKkIHk
	 k62F8c1R8qCzhqqO/+GqPTO8cOw2ir/MDuDjG5zbq4vmHqvIT67RwrdxzjwxmlFZe4
	 t+BR/GTQKiBSLtJjwupKy52bDw4H/ISF5XGqFNgCo8yjC/BCDj5+K0SBUATOAOTQDi
	 c7mrCImwgGdHA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Paul Cercueil <paul@crapouillou.net>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y 1/2] ARM: dts: samsung: exynos4210-*: Fix Bluetooth nodes
Date: Tue, 15 Dec 2026 11:27:07 -0500
Message-ID: <20261215162649.319749-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121503-oblivious-fifty-b0df@gregkh>
References: <2026121503-oblivious-fifty-b0df@gregkh>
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

From: Paul Cercueil <paul@crapouillou.net>

[ Upstream commit b47faa6004d86ade16b90d24fa1e1f179e6f7230 ]

The BCM4330 Bluetooth chip is capable of doing 4 Mbps over UART. The
Exynos 4210 however, can only do a maximum of 3 Mbps. Add this
information to the Bluetooth nodes using the 'max-speed' property.

This fixes extremely choppy audio when connected to external Bluetooth
speakers.

The BCM4330 is connected using CTS/RTS too, so add the 'uart-has-rtscts'
property. The driver does not seem to check for it but that still should
be there.

Signed-off-by: Paul Cercueil <paul@crapouillou.net>
Link: https://patch.msgid.link/20260918212923.148505-1-paul@crapouillou.net
Signed-off-by: Krzysztof Kozlowski <krzk@kernel.org>
Stable-dep-of: 78d082e4eb60 ("ARM: dts: samsung: exynos4210-universal_c210: fix BCM4330 Bluetooth GPIOs")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 arch/arm/boot/dts/samsung/exynos4210-i9100.dts          | 4 ++++
 arch/arm/boot/dts/samsung/exynos4210-trats.dts          | 5 +++++
 arch/arm/boot/dts/samsung/exynos4210-universal_c210.dts | 5 +++++
 3 files changed, 14 insertions(+)

diff --git a/arch/arm/boot/dts/samsung/exynos4210-i9100.dts b/arch/arm/boot/dts/samsung/exynos4210-i9100.dts
index 0394b948443b3..3d7982f934e0d 100644
--- a/arch/arm/boot/dts/samsung/exynos4210-i9100.dts
+++ b/arch/arm/boot/dts/samsung/exynos4210-i9100.dts
@@ -877,9 +877,13 @@ &serial_0 {
 	pinctrl-names = "default";
 	pinctrl-0 = <&bt_en>, <&bt_res>, <&uart0_data>, <&uart0_fctl>;
 
+	uart-has-rtscts;
+
 	bluetooth {
 		compatible = "brcm,bcm4330-bt";
 
+		max-speed = <3000000>;
+
 		shutdown-gpios = <&gpl0 4 GPIO_ACTIVE_HIGH>;
 		reset-gpios = <&gpl1 0 GPIO_ACTIVE_LOW>;
 		device-wakeup-gpios = <&gpx3 1 GPIO_ACTIVE_HIGH>;
diff --git a/arch/arm/boot/dts/samsung/exynos4210-trats.dts b/arch/arm/boot/dts/samsung/exynos4210-trats.dts
index 6bd902cb8f4ad..20fe148387fc2 100644
--- a/arch/arm/boot/dts/samsung/exynos4210-trats.dts
+++ b/arch/arm/boot/dts/samsung/exynos4210-trats.dts
@@ -541,8 +541,13 @@ &serial_0 {
 	pinctrl-0 = <&uart0_data &uart0_fctl>;
 	pinctrl-names = "default";
 
+	uart-has-rtscts;
+
 	bluetooth {
 		compatible = "brcm,bcm4330-bt";
+
+		max-speed = <3000000>;
+
 		pinctrl-0 = <&bt_shutdown &bt_device_wakeup &bt_host_wakeup>;
 		pinctrl-names = "default";
 		shutdown-gpios = <&gpl1 0 GPIO_ACTIVE_HIGH>;
diff --git a/arch/arm/boot/dts/samsung/exynos4210-universal_c210.dts b/arch/arm/boot/dts/samsung/exynos4210-universal_c210.dts
index 91490693432b6..744039068e8f3 100644
--- a/arch/arm/boot/dts/samsung/exynos4210-universal_c210.dts
+++ b/arch/arm/boot/dts/samsung/exynos4210-universal_c210.dts
@@ -634,8 +634,13 @@ &serial_0 {
 	pinctrl-0 = <&uart0_data &uart0_fctl>;
 	pinctrl-names = "default";
 
+	uart-has-rtscts;
+
 	bluetooth {
 		compatible = "brcm,bcm4330-bt";
+
+		max-speed = <3000000>;
+
 		pinctrl-0 = <&bt_shutdown &bt_device_wakeup &bt_host_wakeup>;
 		pinctrl-names = "default";
 		shutdown-gpios = <&gpe1 4 GPIO_ACTIVE_HIGH>;
-- 
2.53.0

