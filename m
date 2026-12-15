Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797340325;
	b=UJgrpIx7/xTpV6pgrOgMY979UN8BVNx+LVG5yY+0ZBKn2V3tHgP11LSZpsEuEJ2n+m/h
	 BuvNMBRr21uW98xdR7Yw2XKIMMHu3ru1uzFk99XpfcdQYePTnPi+HPGrBwZAYLdx/u9G9
	 Oh2QP+sXj8W/AeuM221ouQ86fwXsHb+pRula82EjOIaii4wzdDQ2DXc2U0JwS4/KELZZF
	 7Q2yZtdtNSafCNG/1hkcWhD/OaGXCs+M5SL5uMN3BHjVq8TohRWfyMrLl7xTLZgulc/Yg
	 CsmcJLHN9tYeBsGH4+cXuzi9PQx5nyvRBc/sOVOn8do+kl8/pPf8UhBPIOtw+PYVvBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797340325;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=9wxC1WQaPV+xzl4F5aSONuIW9k+XXvCY2seI4QZFfAo=;
	b=l2sI3hoLli4byJhn4eo96NfZMMYcuRUefTnhAAua54Eou6BwWFYraQWR/Ih4MkVKEZbo
	 A5tcSce8ltQ9/O2NS/l1hKzomM8FI5bq6+SAy5zNcclkokFLEukje/o3k5w2VomF0+qTl
	 wubYYGMw4LDxbhWumdABZFJLFZ5t/1XaFOPJy/OQ/IkTPUjMLPZ3ftiMdoBgfpFt8U35c
	 Ut01X3PHIX1GmSC/uKkcfTR/MHoNojCidvf0Y7Thv4M+s5YuYH2fZ+sE97iqqOpzJtiJs
	 epRblApb6twvpgJIQIUHgdCUWVoDirixwZ2JcgLI7y+u8aY/3GtCZrzd+Pls2uRTchQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=GJK6awTG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F865606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 13:12:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=GJK6awTG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 25C481F00936;
	Tue, 15 Dec 2026 13:12:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797340324;
	bh=9wxC1WQaPV+xzl4F5aSONuIW9k+XXvCY2seI4QZFfAo=;
	h=Subject:To:Cc:From:Date;
	b=GJK6awTGzSVSxN1IhrNrJXtxZ38s33yhxBYt+gI8lwDB769rScMwPDuW8DUvcZDYj
	 AlKuTm0lirkPA/Vu3ARtZ6UTh3PCdCX7ej4K2qGImT9fLeokb2lUooP4rYDOrlW8pj
	 +/RtS/QLakoY2YJTPbtq/3bV5bTqda3nKTx0Erw8=
Subject: FAILED: patch "[PATCH] ARM: dts: samsung: exynos4210-universal_c210: fix BCM4330" failed to apply to 6.6-stable tree
To: m.szyprowski@samsung.com,krzk@kernel.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 15 Dec 2026 14:02:04 +0100
Message-ID: <2026121504-pectin-woven-90b9@gregkh>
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


The patch below does not apply to the 6.6-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.6.y
git checkout FETCH_HEAD
git cherry-pick -x 78d082e4eb600de4a28e36db89cc528712b2e928
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121504-pectin-woven-90b9@gregkh' --subject-prefix 'PATCH 6.6.y' 'HEAD^..'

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

