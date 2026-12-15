Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797340341;
	b=wFHqZglSndGn7BeEkEkDNAXT1JG8LXesNvfTYjgyis+h8ctoS5n++fdGn7rOkQ+E/3wd
	 29KifxCevVxmPsnEahqwcB6AvtQ9cbj4mtcp5yXCKJt7OB6X2J8+I3I7SNn0wsHfseFqa
	 LCNnHsWV36abn/LNr3+RRhEdqIQqlWL/Vq1k0vm2n0/J4oIyHYEvwSvSUxz2WKpPCelew
	 kK6K245qQ3d7hut6p+0c9DI3f15etyx39Km7PbNmsbfyMuXhr4ogMwgFGcMLkL5GZVqGj
	 JxzPZvGwLxj7tIHAFTWb0vDHMYAq8Y2+Zv5eEIIZP/z+6rX93OpRo7HhddMfXzNhK/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797340341;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=GqzYSOsKUYxAcDHXUeGOHR7CvWFw7xhAP/be6OeFGjw=;
	b=f+DQCGRztW9+6AFWxfjmnVAGbpANPW6GgNsMpPm4hpO/uWc3ZolOQ8r3pr3rRWlxd4Gr
	 7reVTyjfBekHL8//QLGr9Uw6xi3wFCv2ibh8l45bQJch/cTwbUhNBpAhjR5NpJag7ZbR7
	 6eEjRltQjSMwoXQZw2kzvPP844XPxvGdY8la4eYWLfFXJSejTdbBWunXXdhqkuVP/ZH5z
	 +lSDUyibVMO6yYWXTLuH06cjwf1rYbD2Dv77WcpirHeiWdVD4W5aainMTX/Yb3Drbc/TH
	 WlU8hNFww0cwfmgt5/wIETo+EgZwqerYhrJD/mk20tnTlIouLkXb9wJ8G5wAXzIp2/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=EHiEotKi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A12F3606A695
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 13:12:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=EHiEotKi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 96FC41F0156E;
	Tue, 15 Dec 2026 13:12:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797340341;
	bh=GqzYSOsKUYxAcDHXUeGOHR7CvWFw7xhAP/be6OeFGjw=;
	h=Subject:To:Cc:From:Date;
	b=EHiEotKi8LynZqo6F/oKE5zhUf2/qwPW+LunBY9pOwTLfI5cLY4Xyg8PtpuVbbtIW
	 C58mKpepCCRNwHjJrtOQAkbt4HODs374FG5U1YIeKVnZuBYLzdrRNcd7VgGv9p0f5b
	 A2+aUHSzuXQYOpugOYbNPmBWYvGykPrisCBfLrjc=
Subject: FAILED: patch "[PATCH] ARM: dts: samsung: exynos4210-trats: fix BCM4330 Bluetooth" failed to apply to 6.6-stable tree
To: m.szyprowski@samsung.com,krzk@kernel.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 15 Dec 2026 14:02:13 +0100
Message-ID: <2026121513-monsieur-flogging-58a3@gregkh>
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
git cherry-pick -x a6b33da67ef16a4bdf359d4e76870b1ba1a1360a
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121513-monsieur-flogging-58a3@gregkh' --subject-prefix 'PATCH 6.6.y' 'HEAD^..'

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

