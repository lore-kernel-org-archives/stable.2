Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797453479;
	b=qJOV12KZTSduakD4Nx47BJhhIhsKI7f4Uoe1FErDt/tHIMfZJP/BNkNYUNZCWLbgq3ZS
	 Aw39Sahw1pHviwFH01tYqJTYqUZetX8i27W92gHbFtst74ZG2UIupiBxTTh44i7wqKwKa
	 G0eYNzLE+YT1zXx8R5BckE4hxe909kGG01wVXfsEv16OLCxdMqGOOuOSHoDGw87pZK92c
	 tdPJ1SaOCViJ+FBMpSuNaou9gR3ZOHwW9pT79+PLqxee2pPRrrbIjJ+uMzxJUDCucjJiB
	 /nPVPggxNS6PwfD9nM0hu9ETdiiS0E7iejvzcI2hqJ2mcH7RgbEObAA+QFnxzbkryGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797453479;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=mqjX+L+/TGeMFW5iyhf3NP2x6/Ll1r0HByagZuNEqsc=;
	b=ym2ESnJGvc6mAim43rGmnyr2W3XIhYItdJbd7j1jEOGF9Y5FCZw4XgoLJQyUlShzPI0H
	 CI6j8r7BLMH6WGBOK+IllaVzlLVPFMxxxUfDQzhQMVsCytiKLQc53cyhv3dvgO0dt+f+d
	 pTNcqEcuJrN/NtoyYgnUWjYy2J2JIMK+a4Niuum9w4J0d2oiwUyb8Fk770Mbohs0cAYpY
	 H7MzXcVfznFcj7DegBPG9Oi5XKBkNhqiTXApA/nWhWneqd3wOBtyvzmYoKffRjgXtrAtQ
	 b1foV3LUaBLVuLJFBNQi5iHiSUnTrQjm1w+eliscjOhtyV8m227CZ9xO0wvKWlAKnKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=niZ4b3JJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A722D606A692
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 20:37:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=niZ4b3JJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3B3F91F00936;
	Wed, 16 Dec 2026 20:37:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797453479;
	bh=mqjX+L+/TGeMFW5iyhf3NP2x6/Ll1r0HByagZuNEqsc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=niZ4b3JJRJPFjM76wkN2EHT0LUZKbwLO1aoPVX7M91dVrXlLYjMy+9623DHg8WlMl
	 y8lpMjVb7RJXBbmu+NXqyM+8uD5vHFG7CBVD3mpFK68PdcE6rDCXiub4b6XigABAz5
	 9RnLFYfARerhj5SIxUc7tPmFK/Ts4z+d9gl2xkGGyYnPUBUTfmQjkp9y0vzRph6zA3
	 Tx+CGeMwmKi+ThFZUzxEq2EDowl4gKMiSW1bk6EG5GtbiWyy6nTPPMUYadWlsCdveC
	 FfJyIEeJsX45XviKy5JNRmuMUub6/1yYwC0oHdiN3NpymZVH0Lhon5gRMCNc0+eBOw
	 IQlgFeAUy+a8Q==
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
Subject: [PATCH 6.1.y] phy: exynos5-usbdrd: Use dynamic phy_cfg size to prevent OOB access
Date: Wed, 16 Dec 2026 15:37:57 -0500
Message-ID: <20261216203611.1718879-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121511-wing-scarce-cb54@gregkh>
References: <2026121511-wing-scarce-cb54@gregkh>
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
[ sashal: Omitted n_phy_cfg initializers for eight missing SoC configurations. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/phy/samsung/phy-exynos5-usbdrd.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/phy/samsung/phy-exynos5-usbdrd.c b/drivers/phy/samsung/phy-exynos5-usbdrd.c
index ca6101ef60762..f9ec5cbb95d74 100644
--- a/drivers/phy/samsung/phy-exynos5-usbdrd.c
+++ b/drivers/phy/samsung/phy-exynos5-usbdrd.c
@@ -167,6 +167,7 @@ struct exynos5_usbdrd_phy_config {
 
 struct exynos5_usbdrd_phy_drvdata {
 	const struct exynos5_usbdrd_phy_config *phy_cfg;
+	int n_phy_cfg;
 	u32 pmu_offset_usbdrd0_phy;
 	u32 pmu_offset_usbdrd1_phy;
 	bool has_common_clk_gate;
@@ -688,7 +689,7 @@ static struct phy *exynos5_usbdrd_phy_xlate(struct device *dev,
 {
 	struct exynos5_usbdrd_phy *phy_drd = dev_get_drvdata(dev);
 
-	if (WARN_ON(args->args[0] >= EXYNOS5_DRDPHYS_NUM))
+	if (WARN_ON(args->args[0] >= phy_drd->drv_data->n_phy_cfg))
 		return ERR_PTR(-ENODEV);
 
 	return phy_drd->phys[args->args[0]].phy;
@@ -781,6 +782,7 @@ static const struct exynos5_usbdrd_phy_config phy_cfg_exynos5[] = {
 
 static const struct exynos5_usbdrd_phy_drvdata exynos5420_usbdrd_phy = {
 	.phy_cfg		= phy_cfg_exynos5,
+	.n_phy_cfg		= ARRAY_SIZE(phy_cfg_exynos5),
 	.pmu_offset_usbdrd0_phy	= EXYNOS5_USBDRD_PHY_CONTROL,
 	.pmu_offset_usbdrd1_phy	= EXYNOS5420_USBDRD1_PHY_CONTROL,
 	.has_common_clk_gate	= true,
@@ -788,12 +790,14 @@ static const struct exynos5_usbdrd_phy_drvdata exynos5420_usbdrd_phy = {
 
 static const struct exynos5_usbdrd_phy_drvdata exynos5250_usbdrd_phy = {
 	.phy_cfg		= phy_cfg_exynos5,
+	.n_phy_cfg		= ARRAY_SIZE(phy_cfg_exynos5),
 	.pmu_offset_usbdrd0_phy	= EXYNOS5_USBDRD_PHY_CONTROL,
 	.has_common_clk_gate	= true,
 };
 
 static const struct exynos5_usbdrd_phy_drvdata exynos5433_usbdrd_phy = {
 	.phy_cfg		= phy_cfg_exynos5,
+	.n_phy_cfg		= ARRAY_SIZE(phy_cfg_exynos5),
 	.pmu_offset_usbdrd0_phy	= EXYNOS5_USBDRD_PHY_CONTROL,
 	.pmu_offset_usbdrd1_phy	= EXYNOS5433_USBHOST30_PHY_CONTROL,
 	.has_common_clk_gate	= false,
@@ -801,6 +805,7 @@ static const struct exynos5_usbdrd_phy_drvdata exynos5433_usbdrd_phy = {
 
 static const struct exynos5_usbdrd_phy_drvdata exynos7_usbdrd_phy = {
 	.phy_cfg		= phy_cfg_exynos5,
+	.n_phy_cfg		= ARRAY_SIZE(phy_cfg_exynos5),
 	.pmu_offset_usbdrd0_phy	= EXYNOS5_USBDRD_PHY_CONTROL,
 	.has_common_clk_gate	= false,
 };
@@ -907,7 +912,7 @@ static int exynos5_usbdrd_phy_probe(struct platform_device *pdev)
 
 	dev_vdbg(dev, "Creating usbdrd_phy phy\n");
 
-	for (i = 0; i < EXYNOS5_DRDPHYS_NUM; i++) {
+	for (i = 0; i < drv_data->n_phy_cfg; i++) {
 		struct phy *phy = devm_phy_create(dev, NULL,
 						  &exynos5_usbdrd_phy_ops);
 		if (IS_ERR(phy)) {
-- 
2.53.0

