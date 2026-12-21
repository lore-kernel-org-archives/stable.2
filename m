Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797812712;
	b=K7JL5CgWJ4P+jN4ngwsiWTthyAZ9fTj0OhntujNnDDY+T1vtUw1gw+zv0bzmd+uJ4fXu
	 qL+yoaumroB6UnM7cB/X7rVLHx6ND5FV4HCOEKnX1+VOGJbhoBU1udpfV5iVEAHHqCRmh
	 e0ApmTnShx8rVWD75ki7EBy87b/ZhJEyoMCkRNlI4PM7lJKbGaPT9GqbrvA0p+mUmK7Xm
	 bvvqFMgXTia5ihYFH8IMcHcFBa5RUMXesNV1XDgfZShXuDrrXfhjdKgctJ5qpZjLLu1cg
	 Fgj/t+B7qUwcLax9JOxVsnfZ/OVilaPYTmGrtv6wAVllGymhAwBj5GhYvqJlSjc5ZgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797812712;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=GFN6atq7SJ+yG69rC4kmaglGYnHh9MLXiIqScFHgD6A=;
	b=RgwAoDN0jJU1pkbm1DSatyAgFtXY5aa1BsUeqWnxpuxWR9aoq+xPe7Jel0Dpd9lKqW/x
	 8Rr2ssetELgcizk3O/EOtZhmedpqEwcy9sYMd+Jzmc/aMDVJy5eHt43ZOy522D6+E9VMb
	 aOv0J964R3saRuTy8eXAxucjI3SU8pHO6L6QahcMaBXJJSwl1jKC4U9t6l5XzEGGmi68I
	 +/6jyGu9Ri18+HnDnMAx0ckbiHkqvI4+oI1RkC+hclHE67j+Ce60ZT2XNsAPOHLseiBXa
	 2iy4w7Z5qkifhdLmbF8Y6bsYO8cAtiMHj4zsAG6iy2Q8xqImZobzbgbtYL6RUU8E13A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rc2Df8oZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56BF0606A31A
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 00:25:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rc2Df8oZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 18F961F000D9;
	Mon, 21 Dec 2026 00:25:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797812711;
	bh=GFN6atq7SJ+yG69rC4kmaglGYnHh9MLXiIqScFHgD6A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Rc2Df8oZUdADCL8nXMEjSbPZy00ixDFVcEkImjf1UDuNA84V8svZ4oOvrkQqVXQpq
	 qncJ0yWrMw2jguLu6N8G9C1ojUeGZNy1tR+hTYFf2TG6lYjJTaVS1q3aGW3Pxxe8c5
	 IzIN/tV7RmbVg1sKJc3jKO5nmhcX1Dvxcn0USg3h1H5/Rps+YMmBi0r2epvGm/BMPr
	 tJRMM0+oY7i2oea1V67uiaOMdXT1cXFXiZXS1q3MIV2bJajErTFI/WMzXXCrGU1+le
	 /3JuZvFZEmZWBCa8erbYEhOuvgiKtLoq4jSdwFg20JBKr0M/+GPZU65bOIt1dfdTwK
	 VeO1dJ91quI7w==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Vitor Soares <vitor.soares@toradex.com>,
	Francesco Dolcini <francesco.dolcini@toradex.com>,
	Peng Fan <peng.fan@nxp.com>,
	Advait Dhamorikar <advaitd@mechasystems.com>,
	Ulf Hansson <ulfh@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y] pmdomain: imx8mp-blk-ctrl: fix suspend/resume order
Date: Sun, 20 Dec 2026 19:25:10 -0500
Message-ID: <20261221002503.242622-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026122050-crept-gizmo-499e@gregkh>
References: <2026122050-crept-gizmo-499e@gregkh>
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

From: Vitor Soares <vitor.soares@toradex.com>

[ Upstream commit f7185c1b07dc2441d2d8a659f224e27edca04d0d ]

As in imx8m-blk-ctrl, the GPC domains behind the HSIO and HDMI blk-ctrl
are driven through the virtual devices from
dev_pm_domain_attach_by_name(), which have no parent and no device link
to the blk-ctrl or its consumers, so nothing orders them in dpm_list.

On Verdin iMX8MP, with the phy-fsl-imx8m-pcie module loaded after the
HSIO blk-ctrl has probed, the virtual devices are suspended before the
PCIe PHY, and the CPU hangs in genpd_suspend_noirq() of
32f00000.pcie-phy with the HSIO bus domain already off. The system
never completes suspend to mem.

Add a stateless device link from the blk-ctrl to each virtual device,
bus domain included, so they are suspended after and resumed before the
blk-ctrl and its consumers.

Fixes: 556f5cf9568a ("soc: imx: add i.MX8MP HSIO blk-ctrl")
Cc: stable@vger.kernel.org
Co-developed-by: Francesco Dolcini <francesco.dolcini@toradex.com>
Signed-off-by: Francesco Dolcini <francesco.dolcini@toradex.com>
Signed-off-by: Vitor Soares <vitor.soares@toradex.com>
Reviewed-by: Peng Fan <peng.fan@nxp.com>
Tested-by: Advait Dhamorikar <advaitd@mechasystems.com>
Signed-off-by: Ulf Hansson <ulfh@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/soc/imx/imx8mp-blk-ctrl.c | 29 +++++++++++++++++++++++++++--
 1 file changed, 27 insertions(+), 2 deletions(-)

diff --git a/drivers/soc/imx/imx8mp-blk-ctrl.c b/drivers/soc/imx/imx8mp-blk-ctrl.c
index 5357711b2584c..bac93db9271e7 100644
--- a/drivers/soc/imx/imx8mp-blk-ctrl.c
+++ b/drivers/soc/imx/imx8mp-blk-ctrl.c
@@ -557,6 +557,17 @@ static int imx8mp_blk_ctrl_probe(struct platform_device *pdev)
 		return dev_err_probe(dev, PTR_ERR(bc->bus_power_dev),
 				     "failed to attach bus power domain\n");
 
+	/*
+	 * Make the genpd virtual devices suppliers of the blk-ctrl so that
+	 * they are suspended after and resumed before the blk-ctrl and all
+	 * its consumers.
+	 */
+	if (!device_link_add(dev, bc->bus_power_dev, DL_FLAG_STATELESS)) {
+		ret = dev_err_probe(dev, -EINVAL, "failed to link to bus\n");
+		dev_pm_domain_detach(bc->bus_power_dev, true);
+		return ret;
+	}
+
 	bc->power_off = bc_data->power_off;
 	bc->power_on = bc_data->power_on;
 
@@ -613,6 +624,15 @@ static int imx8mp_blk_ctrl_probe(struct platform_device *pdev)
 			goto cleanup_pds;
 		}
 
+		if (!device_link_add(dev, domain->power_dev, DL_FLAG_STATELESS)) {
+			ret = -EINVAL;
+			dev_err_probe(dev, ret, "failed to link to %s\n",
+				      data->gpc_name);
+			dev_pm_genpd_remove_notifier(domain->power_dev);
+			dev_pm_domain_detach(domain->power_dev, true);
+			goto cleanup_pds;
+		}
+
 		domain->genpd.name = data->name;
 		domain->genpd.power_on = imx8mp_blk_ctrl_power_on;
 		domain->genpd.power_off = imx8mp_blk_ctrl_power_off;
@@ -623,6 +643,7 @@ static int imx8mp_blk_ctrl_probe(struct platform_device *pdev)
 		ret = pm_genpd_init(&domain->genpd, NULL, true);
 		if (ret) {
 			dev_err_probe(dev, ret, "failed to init power domain\n");
+			device_link_remove(dev, domain->power_dev);
 			dev_pm_genpd_remove_notifier(domain->power_dev);
 			dev_pm_domain_detach(domain->power_dev, true);
 			goto cleanup_pds;
@@ -666,10 +687,12 @@ static int imx8mp_blk_ctrl_probe(struct platform_device *pdev)
 cleanup_pds:
 	for (i--; i >= 0; i--) {
 		pm_genpd_remove(&bc->domains[i].genpd);
+		device_link_remove(dev, bc->domains[i].power_dev);
 		dev_pm_genpd_remove_notifier(bc->domains[i].power_dev);
 		dev_pm_domain_detach(bc->domains[i].power_dev, true);
 	}
 
+	device_link_remove(dev, bc->bus_power_dev);
 	dev_pm_domain_detach(bc->bus_power_dev, true);
 
 	return ret;
@@ -686,12 +709,14 @@ static int imx8mp_blk_ctrl_remove(struct platform_device *pdev)
 		struct imx8mp_blk_ctrl_domain *domain = &bc->domains[i];
 
 		pm_genpd_remove(&domain->genpd);
+		device_link_remove(&pdev->dev, domain->power_dev);
 		dev_pm_genpd_remove_notifier(domain->power_dev);
 		dev_pm_domain_detach(domain->power_dev, true);
 	}
 
 	dev_pm_genpd_remove_notifier(bc->bus_power_dev);
 
+	device_link_remove(&pdev->dev, bc->bus_power_dev);
 	dev_pm_domain_detach(bc->bus_power_dev, true);
 
 	return 0;
@@ -708,8 +733,8 @@ static int imx8mp_blk_ctrl_suspend(struct device *dev)
 	 * can power down our domains and more importantly power them up again
 	 * after resume, without tripping over our usage of runtime PM to
 	 * control the upstream GPC domains. Things happen in the right order
-	 * in the system suspend/resume paths due to the device parent/child
-	 * hierarchy.
+	 * in the system suspend/resume paths due to the device links to the
+	 * genpd virtual devices added in probe.
 	 */
 	ret = pm_runtime_get_sync(bc->bus_power_dev);
 	if (ret < 0) {
-- 
2.53.0

