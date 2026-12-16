Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797383726;
	b=Ka4xA92xMqbVtKW7Q3fdM9roP8MRBG79/nT2e+TNpDlQbc1IQHrnKW/L+UguwMUx9pDh
	 Ub3MDT4vigt6Y8oc+X1H2a5gUuDpWp4V7amMvBz27J2Jbw5SBjS8wl8Qwf/gkqgghxf0g
	 HibEf5fO8aZ/VPapAOTlaT0iu8kX0fY3mR1od2E6yp7CJ3PduAcCWT6vDhsjGcWcAN37S
	 sPd3DreQcaAbeozA+AjiUH+XW1Satvp2Hr+tqA1iDs1eCyq3OipF26a/TyiXBc2s9o8v5
	 doBM4gKtC8wbJDSo+ZcK67qZfCM4HJneKfQQkR+wvTCqDG0u8K1DASag9mR+HjJvwZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797383726;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=9xhnSaQcLwG5gbCy+dESFlAb5vNOhDLAU34BFPkID0E=;
	b=xymlVEv1TNy3NdbGt6+7tBtpgfWM7VFAtU7DQwEutMFHRux+XDnWaR/GkfTjRPq5Yc1J
	 yNnIizJXdud0j63mttVVGJmka+autCj2hOPUA/07enAgh8SVQtTlnBlTCXVWzcjcCTB1h
	 UgCRANsck9WZypIQmXTitrWYTRFKWKaCi8KsyN6AaS+jz27ET3xY+QG0J3n+9kLwF08PU
	 Ak4XerCzSVSafcLSoiVmGL7gQ5ymdhcMZKfXWj2NVsF6QFS02KSIHwrikcEUj4NXjVXax
	 pqkwFO7rwa/gXnhpNngDB3pwhdaXDS/S/nRtgHr/LpItmcLzrQ2aCe6qQ+bGozhAh7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MHrPOBwv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 146E6606A326
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 01:15:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MHrPOBwv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0F58D1F00936;
	Wed, 16 Dec 2026 01:15:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797383725;
	bh=9xhnSaQcLwG5gbCy+dESFlAb5vNOhDLAU34BFPkID0E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MHrPOBwvc20/c/Yf/uH19UBjh659mpP8KOj5RbnZVEIz4M4kV2ic4LEFDLll/vdjd
	 sQIdgFEVEiqyt5Vjzj4iyiCylwXzZZaLIq5FIcrOSEL002EZqTkBJY3fHTr8/XbtWK
	 TMrOa32Cr+LPDQqWP/pV3n/Zp9CZMrRTgbNQZaeeVbbJ3owhxwaSLOtbblaf+a/rE7
	 cmP6yb6aspdxlv5f+WefhkFE6Xnj1swywzZkjS1Iy9y8/RHYmw5ToCQU4eXgXIRJf/
	 o5xTR2JkmX9umslwRc9p2zIAFbqKDeZ5DVv5GEcCjFFCvYXfym0n+0V7OODcujCqDg
	 vFwkhkH0J+nrw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>,
	Heiko Stuebner <heiko@sntech.de>,
	Vinod Koul <vkoul@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y] phy: rockchip: inno-hdmi: Fix potential stale clock provider
Date: Tue, 15 Dec 2026 20:15:24 -0500
Message-ID: <20261216011501.1299083-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121522-monologue-squiggly-e286@gregkh>
References: <2026121522-monologue-squiggly-e286@gregkh>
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

From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>

[ Upstream commit e7d2f93a4426ea6b33dbca1ce585a9876e3a7344 ]

The clock provider remains registered if PHY provider registration fails.
Device-managed cleanup then frees the clock hardware and PHY private
data still referenced by the provider.

Use a device-managed clock provider so both probe failure and removal
unregister it before the clock hardware is released.

This issue was found by our static analysis tool under development.

Fixes: 53706a116863 ("phy: add Rockchip Innosilicon hdmi phy")
Cc: stable@vger.kernel.org
Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
Reviewed-by: Heiko Stuebner <heiko@sntech.de>
Link: https://patch.msgid.link/20261110-9f141e6bc8-phy-rockchip@mail.sdu.edu.cn
Signed-off-by: Vinod Koul <vkoul@kernel.org>
[ sashal: Adjusted the .remove callback deletion for its int return type and trailing return 0. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/phy/rockchip/phy-rockchip-inno-hdmi.c | 10 +---------
 1 file changed, 1 insertion(+), 9 deletions(-)

diff --git a/drivers/phy/rockchip/phy-rockchip-inno-hdmi.c b/drivers/phy/rockchip/phy-rockchip-inno-hdmi.c
index 2556caf475c0c..2a02fe43cad7a 100644
--- a/drivers/phy/rockchip/phy-rockchip-inno-hdmi.c
+++ b/drivers/phy/rockchip/phy-rockchip-inno-hdmi.c
@@ -864,7 +864,7 @@ static int inno_hdmi_phy_clk_register(struct inno_hdmi_phy *inno)
 		return ret;
 	}
 
-	ret = of_clk_add_provider(np, of_clk_src_simple_get, inno->phyclk);
+	ret = devm_of_clk_add_hw_provider(dev, of_clk_hw_simple_get, &inno->hw);
 	if (ret) {
 		dev_err(dev, "failed to register clock provider: %d\n", ret);
 		return ret;
@@ -1250,13 +1250,6 @@ static int inno_hdmi_phy_probe(struct platform_device *pdev)
 	return PTR_ERR_OR_ZERO(phy_provider);
 }
 
-static int inno_hdmi_phy_remove(struct platform_device *pdev)
-{
-	of_clk_del_provider(pdev->dev.of_node);
-
-	return 0;
-}
-
 static const struct of_device_id inno_hdmi_phy_of_match[] = {
 	{
 		.compatible = "rockchip,rk3228-hdmi-phy",
@@ -1270,7 +1263,6 @@ MODULE_DEVICE_TABLE(of, inno_hdmi_phy_of_match);
 
 static struct platform_driver inno_hdmi_phy_driver = {
 	.probe  = inno_hdmi_phy_probe,
-	.remove = inno_hdmi_phy_remove,
 	.driver = {
 		.name = "inno-hdmi-phy",
 		.of_match_table = inno_hdmi_phy_of_match,
-- 
2.53.0

