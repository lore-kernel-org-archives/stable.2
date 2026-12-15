Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797350382;
	b=zW9j9R25cAPKAuIffFbGNT4yK9Qop678WU3RQ60kbfbcvVILziEqtu5aPHzzzV+SFvpq
	 nlZJAIIIl+cT3nRaAgTKzK1ozbRNnszD8L0034V1MAcV1pXnXuMOmnZgLUxB89oA7gW6i
	 ngPk0KuLtoqkQCEyPbmbTF9bClvS0dBQzF7RQHfAX5+AssohPQXqp3Smu6gjPIfkKw2GU
	 azob3NWjWPGNGk29JFp10DzrpwXsCz0l8BG84muYG5GCXapdzAVov+EobOd6hT7LxOjvv
	 3ar3cFS559zO+M0ebPk1M7PFyRgTZs1kKNJxAVVEyxRCompVpj/+cb5jAKrZw3cKQnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797350382;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=C8q+BAbGq49aoB5gFRW0Po57mrgAhbIVLuxgUe2hFnQ=;
	b=guM+BNcLnndi3H+ikg8Gh50cpQ8TpVCegJnJ9V1y0KdNTLxWSSaqdSc22HToIPCXL+4e
	 Lw3MMxiG+OsdKPd5Q6UvdPSTc+7eczquHL11xHpbA9xho2ZrlF2ZeHxsiVdXQj+xumVq3
	 qKt44J0xdNcXyrc3j6kAHGe7YZ1Kf77q47Eu/o5nkCuLybMSCRUVKaj6YGJD4Aa0D5VLi
	 NA7EaCUK72WIvzGaRN+zKycBZpSGpjlyN83lEo7jNK1ndO98EOhg7JMfDLU9ykdkHqbEP
	 EZUR/YU5eC8/de2IJCwKDC/2F5I1wLYxorvWa6calnbal9mwCX1okCcIsoO/vNwytmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jcyeKnLN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21BDF606A336
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 15:59:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jcyeKnLN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5E9E01F01569;
	Tue, 15 Dec 2026 15:59:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797350381;
	bh=C8q+BAbGq49aoB5gFRW0Po57mrgAhbIVLuxgUe2hFnQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jcyeKnLNVFOpcwM5XodjNauJDZIPe8UlY9UriFP03LB5K849bVjsyCHeTRX2cpu20
	 MnNoJj1PL++KrEqaCkyQDpTnM/B2BWJLjd33Rx4RkY3JAvBcW+uvFSsJzQ0rX0gcTA
	 R9tlOT3NOJ9KHCszLv8eoi5BHAyQEz4Wu6Uqcz/xgnu2lt1lOF/2PvgMyodkPkbYei
	 7xV/FXgVzg+4v/Bitsyx9m/E3vfg8Bak+jKSbQniUNbcs0vj0YolzFOitpSv27H0Q1
	 t6P8OiFoqGC8krgLf3Mtrh2aPAxvV5MLCx/epL/e2eSx6tLmWzQisjWFKwImhcWoXW
	 1D5uzLfjNuBTQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Paul Cercueil <paul@crapouillou.net>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3.y 1/2] ARM: dts: samsung: exynos4210-*: Fix Bluetooth nodes
Date: Tue, 15 Dec 2026 10:59:39 -0500
Message-ID: <20261215155933.2466-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121502-thumb-congested-c9d6@gregkh>
References: <2026121502-thumb-congested-c9d6@gregkh>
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

