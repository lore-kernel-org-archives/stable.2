Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797340334;
	b=Xz23l8qfGtdwHG5Xll6oq6hLMvAY03BgDccJwmD+KODAg6FEtZcenioIKKaq/TmxCN84
	 2VqvXG5+PCXb1EAHdErStAE/8Dl+BcF4Qbv2HIAxOiIP8MGwBB/QC5t1UZmdmuosL5PQ/
	 ORhgU0IW46+nnYryAJuaeu/+ITiM3Xh22vbe+Wk44u0g5F47WMI7FPuLJ5EhEJs2+HkqO
	 hjuDkOYc6sJGvbY/ita0GpREzqM4/hBRU0wY5tu7EIKPW6s7inWf/Cx1W3HxDMf5wI23S
	 IdKy9+KyPozxvSO9DTb/ApDnXDqI7WmG0eyr+WWq1qqXl6wmBNXJt86a3P4C6PXaChw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797340334;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=yy9XI3OWXw/bT/kMZOGWEcVTuGtTfMbr9D8GqBp+YRk=;
	b=nQ3Fy/l0wfFAkY/gJwBmlrEKG87TBW2b1zGYBhEP6w3mAQQAjLhKdgccInGcbd9eAIt1
	 B7geNgh7ZNOGF9AqF+dxOFzavNVNUDxrzqSBVmuAb/VlE8xRX+VwCA9GYXJsxrDs8csUd
	 zWs3qXZIBSlySiXFcpvDWS8Jvef8U2ZqxU1JFQPQS4vGq17Dzdx3Z/SDXvgDfownMzC9v
	 XMh1BsVnkJ/QSnKMaWRsXY1rfmLmF3/92bh07Kq6DBqt4zcSdBt494ErwiS6vDEtWqMDS
	 DFKJpRew7DCgloacOvQy//4GM9YXd15B/Io8hzXTS7+D7p1YbBxcOECNYD652VrUP9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="DNQQBS/A";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE038606A321
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 13:12:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=DNQQBS/A
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 090191F01565;
	Tue, 15 Dec 2026 13:12:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797340334;
	bh=yy9XI3OWXw/bT/kMZOGWEcVTuGtTfMbr9D8GqBp+YRk=;
	h=Subject:To:Cc:From:Date;
	b=DNQQBS/A7MPcMu+8TEHaogENOy1aFeMUufatKBp2KsYVpkhhqWeXdZpUUUzxAtWWG
	 F+JMDJgoDBG67MKOVehg8AbC985X+49n1RUsp2oGvSWEdJ7/ZuArwHhIWcTccWkCrP
	 7SXz2+3G9s+ZQRuus32B9tyXtSErQMntnmaO/Q5o=
Subject: FAILED: patch "[PATCH] ARM: dts: samsung: exynos4210-trats: fix BCM4330 Bluetooth" failed to apply to 6.18-stable tree
To: m.szyprowski@samsung.com,krzk@kernel.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 15 Dec 2026 14:02:12 +0100
Message-ID: <2026121512-cried-heritage-0ca7@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=ANSI_X3.4-1968
Content-Transfer-Encoding: 8bit


The patch below does not apply to the 6.18-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.18.y
git checkout FETCH_HEAD
git cherry-pick -x a6b33da67ef16a4bdf359d4e76870b1ba1a1360a
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121512-cried-heritage-0ca7@gregkh' --subject-prefix 'PATCH 6.18.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From a6b33da67ef16a4bdf359d4e76870b1ba1a1360a Mon Sep 17 00:00:00 2001
From: Marek Szyprowski <m.szyprowski@samsung.com>
Date: Mon, 2 Nov 2026 13:58:10 +0100
Subject: [PATCH] ARM: dts: samsung: exynos4210-trats: fix BCM4330 Bluetooth
 GPIOs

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

diff --git a/arch/arm/boot/dts/samsung/exynos4210-trats.dts b/arch/arm/boot/dts/samsung/exynos4210-trats.dts
index 20fe148387fc..ae4327770799 100644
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

