Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797352855;
	b=W1hlwVeL5Dg9kLCNwoGPhCs08sT5f6Ip1ONy3gPAoMW0+D4Xtug58kULeDbGo6Poj2zs
	 g77o06i34tjmP75ff6cd+h/C0VFOaOm+MenVUh+LQ94yWFpUdoUuvDkezd7RWtzwL/jyu
	 /xXhPi0/Dy1w3++rHMCPJy/+EsVXLMuu65rgfOVnzScU3Nf0m0SKjYOttZ/DQeIfO82Rh
	 BiV6yZbgmSw7YVp5my6EPHSSgn2SXkMe309PB+YGDclvNBruugoBSEBbkHv/xKm0rRthg
	 d1CwhB4Z7rBm88dH4E9X4vqRW3ju2JQQWHS6MLKNeyaqJ2KBUPvEjj6SJvg/SR199dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797352855;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=YYNXQeCI+FVdEGqnh8zAZgRetHSWG0RwYjVylXl1XQk=;
	b=28qkRZbC/FpjINDVLMt6rvKSzVjRKYgw4YeoVcB0r3JmmXNwYUBxKIKsb0OUl3wdW/FB
	 nv82H7nqdFY+Rc60LX82Wpp18OyJuufragVzTyk3ScEJct3pIJpD5rA3LfaZ+z4sJGIq9
	 XEcE3Huh2hgEblQUgl8qJBT+PYM/MI8CKRtvC9DPe+DrLXbuAjlq4Mm+uxvG6syZq7Yxs
	 y24KX7jx7kDsEDXHr2XquFJkmkd5xM0qeZsTngmo2CLrqsQkD5qPi/cc/weGqP2wNP63j
	 THCOypuOCUeampsqzrJd5hCXuNGRqxEGmquAH1v7OGs5g4pgDEdv+feGgopDZsUaSkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mtvYixzo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D04E1606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 16:40:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mtvYixzo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 302081F00936;
	Tue, 15 Dec 2026 16:40:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797352855;
	bh=YYNXQeCI+FVdEGqnh8zAZgRetHSWG0RwYjVylXl1XQk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mtvYixzoj5EDdXldkTd5+n4pyP8meZh+D8U/nAyQZjncGgXsGY3nLKtEZqXWn+xoq
	 1SkFc4vh+pdOHWr67pE3AOJw3SIU0b7AFtAyWW2MuC75v5ExozPsaVOFZYSeIZoJQr
	 pF4Auu0jHbaIw8LGhAGxqRelvjgeCipK4E28/7mmYL9QRUawg83z4ejT1KQ8Bg2I0N
	 Pwq4VP5RZin3zrqfOwlRlf72rWaoIH22zBAiU0fR9P81Nkru6/mMcXn7CCH8E459M5
	 k5UKslSXAVAtzM490lewW11V9l+m1JvkBGOmrcTJ8rnoHjQrKg322UrtyrBSwPIvdk
	 pHZCreYgOegyQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Paul Cercueil <paul@crapouillou.net>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y 1/2] ARM: dts: samsung: exynos4210-*: Fix Bluetooth nodes
Date: Tue, 15 Dec 2026 11:40:52 -0500
Message-ID: <20261215164038.518266-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121504-hardly-antler-da71@gregkh>
References: <2026121504-hardly-antler-da71@gregkh>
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
 arch/arm/boot/dts/exynos4210-i9100.dts          | 4 ++++
 arch/arm/boot/dts/exynos4210-trats.dts          | 5 +++++
 arch/arm/boot/dts/exynos4210-universal_c210.dts | 5 +++++
 3 files changed, 14 insertions(+)

diff --git a/arch/arm/boot/dts/exynos4210-i9100.dts b/arch/arm/boot/dts/exynos4210-i9100.dts
index b4c7b642e4562..1617d828b5d49 100644
--- a/arch/arm/boot/dts/exynos4210-i9100.dts
+++ b/arch/arm/boot/dts/exynos4210-i9100.dts
@@ -832,9 +832,13 @@ &serial_0 {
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
diff --git a/arch/arm/boot/dts/exynos4210-trats.dts b/arch/arm/boot/dts/exynos4210-trats.dts
index b8e9dd23fc512..8739c40046bc6 100644
--- a/arch/arm/boot/dts/exynos4210-trats.dts
+++ b/arch/arm/boot/dts/exynos4210-trats.dts
@@ -536,8 +536,13 @@ &serial_0 {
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
diff --git a/arch/arm/boot/dts/exynos4210-universal_c210.dts b/arch/arm/boot/dts/exynos4210-universal_c210.dts
index 62bf335d5bedc..3f0ecacb0c7ed 100644
--- a/arch/arm/boot/dts/exynos4210-universal_c210.dts
+++ b/arch/arm/boot/dts/exynos4210-universal_c210.dts
@@ -630,8 +630,13 @@ &serial_0 {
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

