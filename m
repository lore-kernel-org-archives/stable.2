Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797351801;
	b=gcXc/Cx0DJP8kT9QLpzkdde4smjo36nsFAtO/FWF38VIXOMNUB4tFrrKaZKUHX4tZLln
	 sR5gxnse0CZq0KBCrAyxaOAaZI5OZpdEr8POQt1GtWE+9wp8S9dKkRVFKh7irQSobBy2b
	 AZDO4Ttui25guVRsT/dZRrkOJmXxKV83J3a43opewDPDRbTjjAwboSGlZ+QMuNyPuvy70
	 NFeM3XzCEDhg742L4qqZkis4N8SpOxNJ+ZGL44RUdIAsRS5yeSLhZZU9MtsL3+USen8kv
	 R15yxyIWOlBjfTe1y+jedX0aulLzPjQJodEFq5H1PBJVhinkv84rZ/g68xVI9GDNQGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797351801;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=KEE+ay7mvsIPTE7KsKLrmw2T8xhl7PjN3BSCdnrdJSo=;
	b=Fpi9zOIxkGN4chageeJvriGJXyqwNrOAKk7N1vHOG/zrYPuzA3IVG4VsB4CzvNE0/ZgQ
	 PL9383N+1TgcTETqLHrntfASNSIJwy5/lfat/dNm6RxXtNLN7vV9/bO/IGBmnzcRm05rS
	 AAza6f0fHs2p1hU79FFn2d27aAPgbDN3ugU7MAh10SVRmbcNqN/YRA7ObuRnVXt0/1LvD
	 0bpgYb39F+OIivApfQ07IKC/EP+6qQhO8R+6CjjcNVOCRqD/YuhMSVAKg2tB2tKnOKwN7
	 i2kxjaP/PE0W1EFvsu8W1CxejL8IsaoPFKpD/ti7Vs5xixz4s95DPYGTrscNiC5IaSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZQm8dHsH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 371C1606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 16:23:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZQm8dHsH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 442771F00936;
	Tue, 15 Dec 2026 16:23:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797351800;
	bh=KEE+ay7mvsIPTE7KsKLrmw2T8xhl7PjN3BSCdnrdJSo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZQm8dHsH6G+Vj1FuAR54Mpw9xFLTabxGRrQKfkBBpB3+40NZJzhZV0VIJWaIwkctW
	 zrKeNm01kzYZgz7JojAqzKriKeipY+7mSkAP+xny06aXS1IgLBetpR7snT3oUt27RQ
	 j2096Fl56vRPkW2FY8MjCLu1wZh2c/1GZkwEOkOzMQE8FomaEZM2VCdOhRyMMUtiiu
	 /dz8L6lDMGd+yImYR8MbUL4qhYesU7JD0TJlCI1EFMah4lFcDAUdxvKuD6I5w2kd2b
	 ve9nAQy79uuBfNu6wwADF8QjXmHBN7O74fIPFbTSP6RejEmLqK8P0BCucuO8VplR7o
	 iGMR9Rjq4jnMg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Marek Szyprowski <m.szyprowski@samsung.com>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3.y] ARM: dts: samsung: exynos4210-trats: fix BCM4330 Bluetooth GPIOs
Date: Tue, 15 Dec 2026 11:23:18 -0500
Message-ID: <20261215162256.160644-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121511-ungloved-rumor-d72b@gregkh>
References: <2026121511-ungloved-rumor-d72b@gregkh>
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
Depends on <20261215155933.2466-1-sashal@kernel.org>

 arch/arm/boot/dts/samsung/exynos4210-trats.dts | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/arch/arm/boot/dts/samsung/exynos4210-trats.dts b/arch/arm/boot/dts/samsung/exynos4210-trats.dts
index 20fe148387fc2..ae4327770799a 100644
--- a/arch/arm/boot/dts/samsung/exynos4210-trats.dts
+++ b/arch/arm/boot/dts/samsung/exynos4210-trats.dts
@@ -469,6 +469,12 @@ EN32KHZ_CP {
 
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
@@ -548,9 +554,10 @@ bluetooth {
 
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

