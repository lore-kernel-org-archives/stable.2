Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797452992;
	b=dTGsl+f5Ozo5vu+61D8vF67868ZazchFxtfyyBe9XOZk8Jqn+OVcdySis+nkAPYIIkaZ
	 bf6RDaCH4Fsr0VyGUcAGbvzwTWm7RjAZ46bkU138Nbx78J4O5ITBsXZbl2iHBQcqCW1O4
	 lYUOar09yJ1OaGLAKb/lg3u9YGXHS+4Z84LZVYsjPOn8CN6NL7Qs3qMcnqRr+CTOzuk8v
	 EBuA9j0Qp1O5O4fc8RSctQMMtH/86QgtuzUWLhE+TIz6XJIJulbT2s0gfdn8pYBoioeVS
	 p5BA09cXWwht/TLI6SWZHqIAR6fitElOMuiiFLzf+B2APgAE318XMsCIezlk6alHVuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797452992;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=nVJDOuRcrXlzQnl6oXWX6usgd9aYcZETvAH4OQXYbik=;
	b=Ls2YCUij/+0hmuXJhoxBzx0F7U/zh1v2yRTDmOSaZXOMYPk+d7z0+5GXfivMYIvdbz2t
	 1EPFPN6MIUmzGTedlBG0oZ4Hi1Id6W5Gxp6+klxiVTPtUCok8VNvRZfuDr9S5DdKvoRLo
	 pn+4Rw1mLUrBujzwedcI+QQpY9HgMaGODiKnkXIm1I/3J7umyzjeVIK1xyFrPU7cIzhmR
	 0YgwNEeeGp6JY23G//g/Ph4Q6ZfClX3UYXkVLlW7/ou7aucbwHdS9y5KX26/HfWAOwkMo
	 ZZgFNxk65yBMEKr8GniYH4PM6mjiqnTid7HMor7PJ1KSFklyEZDqeLYEa+koyh+eA1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ie90wMeF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48898606A68C
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 20:29:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ie90wMeF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1CD5B1F00936;
	Wed, 16 Dec 2026 20:29:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797452992;
	bh=nVJDOuRcrXlzQnl6oXWX6usgd9aYcZETvAH4OQXYbik=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Ie90wMeFTiPDzF+gh0SSdiqFF2Ecs36mslZ6X/iQAiKB8EgmyDNLJEGI7SvS5Y0oq
	 /U1Kv0cbpP8v06Bxh0X2NzfGCOgyOuZ0PCfWfZTfDUXejX0f2+2NKmI59Z04Nj3dTT
	 vxUjKl0cOda2xP8tpHhZiEdxf03duddxF7oMGIwb17P23GH+gihn+CqTuf6+CIWVyR
	 1f/7WW5cuxXDDnxnQg0hVkwLlA4BfgEOCILuDsExmLa7y/JE/ioCkyCRSe/wfp7hT1
	 6jJw98JqumvmSGzZfCXBD9KToMCqkUQrZ5ukOEdZV/O8Llxdd6lhtkWdYUJLIF/MnT
	 SeLU4B6P1RtOw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Selvarasu Ganesan <selvarasu.g@samsung.com>,
	=?UTF-8?q?=C5=81ukasz=20Lebiedzi=C5=84ski?= <kernel@lvkasz.us>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	=?UTF-8?q?Andr=C3=A9=20Draszik?= <andre.draszik@linaro.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>,
	Vinod Koul <vkoul@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y] phy: exynos5-usbdrd: Use dynamic phy_cfg size to prevent OOB access
Date: Wed, 16 Dec 2026 15:29:49 -0500
Message-ID: <20261216202902.1653537-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121510-tamer-bats-06a6@gregkh>
References: <2026121510-tamer-bats-06a6@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: Selvarasu Ganesan <selvarasu.g@samsung.com>

[ Upstream commit ba6618a1e7c02f384069f7817133ff8cb5c793b8 ]

The probe loop currently iterates using EXYNOS5_DRDPHYS_NUM (2),
creating both UTMI and PIPE3 PHY instances regardless of the SoC
capability. Several SoCs (Exynos2200, Exynos7870, Exynos850, Exynos990,
and ExynosAutoV920) provide phy_cfg arrays containing only a single
element.

On these SoCs, when the loop reaches index 1, the driver reads past the
end of the rodata array, populating the second PHY instance with garbage
data. Since the configuration structure contains critical function
pointers (phy_isol, phy_init, set_refclk), any subsequent access to this
PHY instance via exynos5_usbdrd_phy_xlate could result in a kernel oops.

Fix this by adding 'n_phy_cfg' to struct exynos5_usbdrd_phy_drvdata to
store the actual size of the phy_cfg array for each SoC. Update the
probe loop and the xlate function to bound their access against this
value instead of the hardcoded EXYNOS5_DRDPHYS_NUM.

Fixes: 59025887fb08 ("phy: Add new Exynos5 USB 3.0 PHY driver")
Cc: stable@vger.kernel.org
Assisted-by: LLM
Signed-off-by: Selvarasu Ganesan <selvarasu.g@samsung.com>
Tested-by: Łukasz Lebiedziński <kernel@lvkasz.us>
Reviewed-by: Alim Akhtar <alim.akhtar@samsung.com>
Reviewed-by: André Draszik <andre.draszik@linaro.org>
Reviewed-by: Peter Griffin <peter.griffin@linaro.org>
Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Link: https://patch.msgid.link/20261020063559.3530901-1-selvarasu.g@samsung.com
Signed-off-by: Vinod Koul <vkoul@kernel.org>
[ sashal: Omitted n_phy_cfg initializers for seven SoCs absent from the older driver. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/phy/samsung/phy-exynos5-usbdrd.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/drivers/phy/samsung/phy-exynos5-usbdrd.c b/drivers/phy/samsung/phy-exynos5-usbdrd.c
index fea76f2ce6fff..debbf6a680d08 100644
--- a/drivers/phy/samsung/phy-exynos5-usbdrd.c
+++ b/drivers/phy/samsung/phy-exynos5-usbdrd.c
@@ -194,6 +194,7 @@ struct exynos5_usbdrd_phy_config {
 
 struct exynos5_usbdrd_phy_drvdata {
 	const struct exynos5_usbdrd_phy_config *phy_cfg;
+	int n_phy_cfg;
 	const struct phy_ops *phy_ops;
 	u32 pmu_offset_usbdrd0_phy;
 	u32 pmu_offset_usbdrd1_phy;
@@ -719,7 +720,7 @@ static struct phy *exynos5_usbdrd_phy_xlate(struct device *dev,
 {
 	struct exynos5_usbdrd_phy *phy_drd = dev_get_drvdata(dev);
 
-	if (WARN_ON(args->args[0] >= EXYNOS5_DRDPHYS_NUM))
+	if (WARN_ON(args->args[0] >= phy_drd->drv_data->n_phy_cfg))
 		return ERR_PTR(-ENODEV);
 
 	return phy_drd->phys[args->args[0]].phy;
@@ -943,6 +944,7 @@ static const struct exynos5_usbdrd_phy_config phy_cfg_exynos850[] = {
 
 static const struct exynos5_usbdrd_phy_drvdata exynos5420_usbdrd_phy = {
 	.phy_cfg		= phy_cfg_exynos5,
+	.n_phy_cfg		= ARRAY_SIZE(phy_cfg_exynos5),
 	.phy_ops		= &exynos5_usbdrd_phy_ops,
 	.pmu_offset_usbdrd0_phy	= EXYNOS5_USBDRD_PHY_CONTROL,
 	.pmu_offset_usbdrd1_phy	= EXYNOS5420_USBDRD1_PHY_CONTROL,
@@ -951,6 +953,7 @@ static const struct exynos5_usbdrd_phy_drvdata exynos5420_usbdrd_phy = {
 
 static const struct exynos5_usbdrd_phy_drvdata exynos5250_usbdrd_phy = {
 	.phy_cfg		= phy_cfg_exynos5,
+	.n_phy_cfg		= ARRAY_SIZE(phy_cfg_exynos5),
 	.phy_ops		= &exynos5_usbdrd_phy_ops,
 	.pmu_offset_usbdrd0_phy	= EXYNOS5_USBDRD_PHY_CONTROL,
 	.has_common_clk_gate	= true,
@@ -958,6 +961,7 @@ static const struct exynos5_usbdrd_phy_drvdata exynos5250_usbdrd_phy = {
 
 static const struct exynos5_usbdrd_phy_drvdata exynos5433_usbdrd_phy = {
 	.phy_cfg		= phy_cfg_exynos5,
+	.n_phy_cfg		= ARRAY_SIZE(phy_cfg_exynos5),
 	.phy_ops		= &exynos5_usbdrd_phy_ops,
 	.pmu_offset_usbdrd0_phy	= EXYNOS5_USBDRD_PHY_CONTROL,
 	.pmu_offset_usbdrd1_phy	= EXYNOS5433_USBHOST30_PHY_CONTROL,
@@ -966,6 +970,7 @@ static const struct exynos5_usbdrd_phy_drvdata exynos5433_usbdrd_phy = {
 
 static const struct exynos5_usbdrd_phy_drvdata exynos7_usbdrd_phy = {
 	.phy_cfg		= phy_cfg_exynos5,
+	.n_phy_cfg		= ARRAY_SIZE(phy_cfg_exynos5),
 	.phy_ops		= &exynos5_usbdrd_phy_ops,
 	.pmu_offset_usbdrd0_phy	= EXYNOS5_USBDRD_PHY_CONTROL,
 	.has_common_clk_gate	= false,
@@ -973,6 +978,7 @@ static const struct exynos5_usbdrd_phy_drvdata exynos7_usbdrd_phy = {
 
 static const struct exynos5_usbdrd_phy_drvdata exynos850_usbdrd_phy = {
 	.phy_cfg		= phy_cfg_exynos850,
+	.n_phy_cfg		= ARRAY_SIZE(phy_cfg_exynos850),
 	.phy_ops		= &exynos850_usbdrd_phy_ops,
 	.pmu_offset_usbdrd0_phy	= EXYNOS5_USBDRD_PHY_CONTROL,
 	.has_common_clk_gate	= true,
@@ -1083,7 +1089,7 @@ static int exynos5_usbdrd_phy_probe(struct platform_device *pdev)
 
 	dev_vdbg(dev, "Creating usbdrd_phy phy\n");
 
-	for (i = 0; i < EXYNOS5_DRDPHYS_NUM; i++) {
+	for (i = 0; i < drv_data->n_phy_cfg; i++) {
 		struct phy *phy = devm_phy_create(dev, NULL, drv_data->phy_ops);
 
 		if (IS_ERR(phy)) {
-- 
2.53.0

