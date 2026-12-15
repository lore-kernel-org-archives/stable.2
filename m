Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797340311;
	b=Wy/dxktuAS9O2d/6j5Bxgjs6U+rmZGvPzzyk7pOPwDW1hYy1C2ClG+BkNa64z1hPtL3z
	 kDd7khVYX9s//UTANR+3efShLd0tG4fLxvoZZDLIO9qVHewrLCnu+G761DudEDk8mEOT0
	 6ee9iCDIKuyTC36I4hUIpruxqjpscsfOsKwR9uMQisSNoVTLd9OFoYOLF331NhGfUakDt
	 L19OQrsBY4aS8oeVipBeNnsZd5T/q7SsfVwtqde0o5Ih9fcRde/Ax4qPKVhQsJaGDIOKJ
	 cKf5BEvsWi3avLfieeNJONpCJb//eGJDs6UWi0h8Vy6tXkCn3iiZ+9eM46uOclVm+Yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797340311;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=QvR6MJh8f/GOoiS6qqNvA+6T084/PQgl+ekVepGnxSI=;
	b=aFVWkfRSzMS13h6VtDX1j+K9vkGFsA66LrxcFdADthuBRMvZvHqJQ0mQ+gGSckawGIa3
	 rjwT7ROJNb53YJL0Im0sJQ3pBdA7hisRvt+nBQzcae4/ip56UshIEm4ZxK/YQvB2BqKmK
	 38b7MeCvfhwxE9gIEEZk9lXThiJ54cj2GQY8HHdN59Ky5P/D2rySalLRMwAKqC+s9S67p
	 RdfCCg5yRXRSRdva+O4joAsX9XN1/r9Y/g2v3LMgShNGnuVK+6npMsgWn+7cUpzgUyGAo
	 2VGsjT0es2rGgjkNG3ymi0m9etwmOZjstMx0Cx7l9eTlR9GHYU279Zsn7KdpK7ob5MA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=konJ3K2Y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7363606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 13:11:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=konJ3K2Y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E06A31F00936;
	Tue, 15 Dec 2026 13:11:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797340311;
	bh=QvR6MJh8f/GOoiS6qqNvA+6T084/PQgl+ekVepGnxSI=;
	h=Subject:To:Cc:From:Date;
	b=konJ3K2Yoza2XRTOxTsoFIHytXFrULfgG4Ro/75dv3Oyw39nuhSH5N4kzFfnWbPhd
	 ViX8udferf/2nsoo9xcpiZNi+TI8fL/5ATOC+i/HvQQEEa510c3vc7A3398Be0YHYF
	 8jDhDJLpT2F2ph3v9Rbh0101DqxDi7evRTL3W10U=
Subject: FAILED: patch "[PATCH] ARM: dts: samsung: exynos4210-universal_c210: fix BCM4330" failed to apply to 6.18-stable tree
To: m.szyprowski@samsung.com,krzk@kernel.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 15 Dec 2026 14:02:02 +0100
Message-ID: <2026121502-mama-pulse-5061@gregkh>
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
git cherry-pick -x 78d082e4eb600de4a28e36db89cc528712b2e928
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121502-mama-pulse-5061@gregkh' --subject-prefix 'PATCH 6.18.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 78d082e4eb600de4a28e36db89cc528712b2e928 Mon Sep 17 00:00:00 2001
From: Marek Szyprowski <m.szyprowski@samsung.com>
Date: Mon, 2 Nov 2026 13:58:25 +0100
Subject: [PATCH] ARM: dts: samsung: exynos4210-universal_c210: fix BCM4330
 Bluetooth GPIOs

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

diff --git a/arch/arm/boot/dts/samsung/exynos4210-universal_c210.dts b/arch/arm/boot/dts/samsung/exynos4210-universal_c210.dts
index 744039068e8f..79c0c27d9377 100644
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

