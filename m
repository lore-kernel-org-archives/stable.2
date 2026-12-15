Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797352135;
	b=1z0KMLwxCk1DMC3H2Xl8D0zE5Oi0fM9bNJuTNywa6WITVJgdodPrYM+YdleYS7rpiMgQ
	 XQNqDkd161hIq/XB/53usWd7jfQljzLo3Y1eiqu9zGcv6REEWEwhKxEOv8lfCJvAmA3nS
	 /enWK3rUSR+pBIxb4QXZcSuFL55rFn6mYeQ2Tegw1fDh3rHFOKUBrESmYmq0mHTehchmG
	 OI7ZDN/JxoiYXNvypDv2rtAaOoUF10z+rpHRD+zeBdelHZ4d8dHp9A6cLtpZdNWbRISwm
	 VNNrz9gW8CkXUNSS/tZBd6OFTl4Bmlm1AqPfDYt1ZgG9ECRaEjRJYXgd6rMBGeCnAMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797352135;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=rkIO/pJUame+O/DKwhm7q1dtqszfB+lb6nzXWY45Bd8=;
	b=FZflciWxMcld9+gqm94dO4XuPLl6iRY2Go/uzZNWD30jBgE302P1DkMkfVXAhtL+3D7O
	 Ktut5MsFqL2bQJWxpq+3am+x1DSi9bwMMqIAkW9v4SdbSmEk8zMusHblZLKjnjjr+L/N0
	 K46lgetyfbvXM45xFw78Cen4LG+KnkOTcEta9OlGMiwMh3BbkkO+LdAAt6Xhm94Qfv5uo
	 1bVIM3tbEpw5T7PDFR9Zk/xEPfcCnpS0lpj/nUnzyhag5B+9Nq2EawPfs7CfU8Wx/Pyz6
	 tSN/b2gnE/amja5lMgHqs7gEsgMmu4xSA6vu+Zg09NIkGPopuc7au0XlJDclK9YdNdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ls0h13cQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BE1B606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 16:28:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ls0h13cQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1E2991F00936;
	Tue, 15 Dec 2026 16:28:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797352134;
	bh=rkIO/pJUame+O/DKwhm7q1dtqszfB+lb6nzXWY45Bd8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ls0h13cQZBqg5d3P/wabiiz+6pphpcR9wXHAtrTXMyQGrSbJEac9hcLLDQxLDpNXu
	 yCGOnSUw2fCw/egVyAWu9Q1uZrzDemtmCsX8XCEBRLi6znKUZLcDIq8N8e1wxvU645
	 w2ZB2LHUbaqPzCOPLSlN2HKFfi0WbOyPSoyxmiOlAOD75HgT36QA8PiZtw5veyyNP9
	 OKd9slX6nat05a1Ljft3B7AVt/LKAe8PC/as+troJ9kh+YITBOvEpjg4hxLkePaUgY
	 B6+viSuilnPFfWuOnAWSX9MtDFouDdzaGh4fe4WdwGrFj+pesPrhSK5hDNChkUb3IG
	 8rR1ZYJJdnTrA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Marek Szyprowski <m.szyprowski@samsung.com>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y] ARM: dts: samsung: exynos4210-trats: fix BCM4330 Bluetooth GPIOs
Date: Tue, 15 Dec 2026 11:28:53 -0500
Message-ID: <20261215162841.405074-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121512-cried-heritage-0ca7@gregkh>
References: <2026121512-cried-heritage-0ca7@gregkh>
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
Depends on <20261215160659.163459-1-sashal@kernel.org>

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

