Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797352473;
	b=sdu86b1LsOi0eMcP82/KJiIB8Rbuqjld5HpzNYqWUu8eYxLuHwkPZ7nnVqHIiao/PkQV
	 +buM2GLv/9UcLL/SYwGcwF73U+Wr6Mzvhm0T52Z5FuYs+LlVKZ9y6cpr5Q1rCErXkfdto
	 /SmcZ8zn+WFNBHJD16eLUeha6rEjAuNqZr2k3Nwp5wnhuR3lMMzhYze/AuU3D9PEY4CJN
	 1oexhbPwbdKaLogbHbw5W0kk+0uGN1OdO9exq0BCi5Cj8O4cWIX4HeKdKJFoKKO4S3jXN
	 I/zU8WzzwjP2TwEDNALBmJPFzTu/H8a5GdnTnz9qtmse4yVC4v+E4xeoTzND52yU4aA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797352473;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=MCFKrAt3wshk56MD2nW7NHAj586l4XlQUdlmVJiKj98=;
	b=ooRJagJqQTc2vugI2ZolowgxzRyGOOd+UKrecnRgtXQjmeQm3W67Qdtgo4oQSuuKEBHE
	 6H2FnemVDfHomLJb+lpjPr5vmCnoKwZ6q49nT0lhp5z2Zcx1Tcwi83roWBAC6Zf0BUoWI
	 7/BOdDgDD+mHIIqjPxNPTTBpgJTLm7Iakyw35XFyoS7TPHAbDY3jFHVGw9nOgDGqZ1g/3
	 uc90qvCPNfIE08BOjLbGQVBlfW+SVTPK574qE9OlbZrs9LjfdYiy/iR4WoOopv8t+QIW3
	 evYrNsTo3HKmx8aCThJGKeS6eHpM5sHuCKpzDXuRL0pmTIwtdlCanyemHACcrUMIOOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G+vM8Re+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94B93606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 16:34:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G+vM8Re+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A92981F00936;
	Tue, 15 Dec 2026 16:34:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797352473;
	bh=MCFKrAt3wshk56MD2nW7NHAj586l4XlQUdlmVJiKj98=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=G+vM8Re+n9NpgGrCsE0ANopebgdZtWOoX6GP43LwrsTMeaIGuNcCokL7HBs5XkjAK
	 PnhdeUJgC6IDjxdwHwDSxPdZE7TC099THr1uq2eYkueoVtSkGAK3RkKseev0F5XxcD
	 ry6v+QKg+ZWcB8QJdiIr7eCMbyL0uGhlUQFCEtxPT4brRtaJifXp9sFKi/2f3J3c8N
	 cXaiBqouDkicSGkNynSOsWX263dnoazCZMXEE9oLpHVlufr5dAVVNU4L7I+fhSvoF8
	 NspKEBZLwVZcOxQIpZ8AItatAK3SPKxgnwCQNqqP423Y9Pqz8iIPw2DgHXEIOK5XqY
	 aYBuV7njezsGQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Paul Cercueil <paul@crapouillou.net>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y 1/2] ARM: dts: samsung: exynos4210-*: Fix Bluetooth nodes
Date: Tue, 15 Dec 2026 11:34:30 -0500
Message-ID: <20261215163419.438423-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121504-pectin-woven-90b9@gregkh>
References: <2026121504-pectin-woven-90b9@gregkh>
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
index d7adf2bd8f87e..e00256187d5f9 100644
--- a/arch/arm/boot/dts/samsung/exynos4210-i9100.dts
+++ b/arch/arm/boot/dts/samsung/exynos4210-i9100.dts
@@ -839,9 +839,13 @@ &serial_0 {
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

