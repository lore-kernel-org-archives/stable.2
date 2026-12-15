Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797350832;
	b=i8fcc3UmNqwvBUH/xaqtpOqgaAsAf9q3DQvUgBgwVApPh56vnaEeBsFgt8w3+rd7Hgkj
	 NW/WDuZpS4aZ4FZmHYmS3C4VzZT5jdnOF8lUKCq3l2tJdwqiM8lJ2wvgbPJFlqVw4g2cN
	 rcS0M1UIwBWodI3+igezYoyX1OdOJmzfawSXxYUVfp4SRSR3S1uspY38Hqp2vLMOh42UH
	 u5suQhPFQGtjHWT+wWz4vHH8tWPkZbfHzGxoUczhDdIGoXkfPjGu06AZyYwU7jKYJc7Yn
	 CnQV05BH3eumbhKudS2pPm9V3CZt/0R/wax/yU/ypaV9b2ek0drZusdHNteFArFi+Jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797350832;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=C8q+BAbGq49aoB5gFRW0Po57mrgAhbIVLuxgUe2hFnQ=;
	b=TB/VU2am42FyzsTXKuAf2RvWEdQbTWThRIKANHcyoVSgSOeekjtqI2N3a5/ZVW7vSFwY
	 kyS2CLR69lWeQ4extBTU+BtOxdNyfX6IzqIfZ4YbsK1QDemK4jiufb177aL0hdEQvc8vE
	 9UuLKF9cgPKR6uFOV4gCcKWCAxddFdYCk+eFv/71UJ0mfZZ7kw0l4T8otyfYGHQGQjAHl
	 dX9gax2b7GRCw1CDiN5BiiI6uJp1Gt7PVeDqynVHD9ai442XVRbUOOO22oopKtSp6B7LY
	 3NxMJ6kPpmY2C0AkAPC22J522CC7EIjdKXwSmcJksocGvLoY2iTWJfN9P5UmpFe7Dxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=msY82AAV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D5EE606A32D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 16:07:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=msY82AAV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 57C191F01567;
	Tue, 15 Dec 2026 16:07:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797350831;
	bh=C8q+BAbGq49aoB5gFRW0Po57mrgAhbIVLuxgUe2hFnQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=msY82AAVIH4untANDDlDNSh36kHpye/ISBPezBaBRvTYMrj1Z1NMx2obJAop99ZDV
	 jN6ZhSKM+F9hxEQvwg/u9uJkx/3F0LU+yS0hjFQ+RVKNGQiK7mDKhRFxaI0qCM2frl
	 92Kr7GXTC1jaxBe/L1VmQ8OBLyzTihtGrBCojbwH5O8dloP9Zdy1zuJtK1+yk3zDHC
	 hiWp9VHuW96JD4QwGYp5O/65mL0ayYi+DWWq7/vZR0sXruyyN5Hqgklut+6YJ3NlG2
	 i1GqM/mBHHTOsl8Bn7c813E+yTncRWAmz2dwCRR6JMuNGKWzMLck+m58Hp0OIp2MAk
	 y5fcKeHLWKJoA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Paul Cercueil <paul@crapouillou.net>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y 1/2] ARM: dts: samsung: exynos4210-*: Fix Bluetooth nodes
Date: Tue, 15 Dec 2026 11:07:09 -0500
Message-ID: <20261215160659.163459-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121502-mama-pulse-5061@gregkh>
References: <2026121502-mama-pulse-5061@gregkh>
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
index 8a635bee59fa9..bb4ca57fb402c 100644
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

