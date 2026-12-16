Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797383414;
	b=F1Pt68GNbPgjYwbL8RuP1yKIHiIpuVzRMcpWJ5OQOjzxQm4hSv9RpYzaSwL/rDkgIU5p
	 ++ZFXBIhMT7StOOldyPEqE6p4MCY5ZbmLFemt1DsRDWk3a7NnKmi6wqXxZVyBmU9PnPe2
	 n9XIUfeY5OoSbaI4AjNF9DNdAlLh9ywzok69rYTIJ/N43GRTNJ/9FyjiQMoUl2CpjKNXS
	 VphRpQjA/vWV6spJtfWTyfzx2uJTmvd4PUMY169eupqP45Cf3d7d2C9fIUH2pFVPecVsN
	 eSwtL58x9Sehu7ppd7NkByLz+h5VRgJn7TDPkMFmFpG73rRrdW0Otq3iGLW+JkUZt9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797383414;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=/82E+Bohpp0aD9PMKX9oaszh2bO4FtSA/Ak2+PmcBZo=;
	b=wcAexEYWkHRMoQ177XSGm8OIEW3aa/N1cNhZid/rGsh77mei0CwUzYNCKGbvD1w+vgw1
	 rcKw3wpr2kURsRUW1Edto+kUV9IE4yLt8tQb32wLDt4SeVm2Go6eYrlxNdPmzQt/RNyRG
	 eq1GDXmT/8uUkESNjfWaP+jbSKPxIZZcsik+SVBQgeda1Djym9BVE/JBHJD+NGnvIpKlh
	 kNIlpCXioclO4jCra4TQ7l2Vsv/+IyG+SHKcehF/hyyffKQvVCO4VRehM71EA6ZlcvU2M
	 1kivmsOurAAGIX1/+zfdMdUV4mhl5YqUfYTi8DD1fIp8iIOcDXiMeLz9FgYIeJak34w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SC338al2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0DFC606A329
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 01:10:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SC338al2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E63171F01562;
	Wed, 16 Dec 2026 01:10:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797383413;
	bh=/82E+Bohpp0aD9PMKX9oaszh2bO4FtSA/Ak2+PmcBZo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SC338al2Dowoz7mAYsmRtGrn6qVX37gNiD5iBCK1R80q/UwRTHSkG1cqHmKUIskfT
	 02ZOx12SknK+0xSDrYzew+D673xZQdR7tHK+ZVmbT8zogAwzm6pIc/8lfoVp2eiYVB
	 1WpupFk7liR76UNDVBVgrqGIyQymAwyqzNPCGjbDdvR9+GQpE1azcZ/8LgLuWKkxxH
	 X/LIu8o+UHn1f+okRwmqod1sEXjLPKNKom3aJGTEYKcfrnGO9DK67pe8lj9jt946/I
	 pusIYktDB6aTnQvBjh7Wu4GaKn06xM294eMqVY6HwE5NcUv7NqoBc9cxWfenJEiXoJ
	 jOaacBkE7xXqA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>,
	Heiko Stuebner <heiko@sntech.de>,
	Vinod Koul <vkoul@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y] phy: rockchip: inno-hdmi: Fix potential stale clock provider
Date: Tue, 15 Dec 2026 20:10:11 -0500
Message-ID: <20261216010946.1277602-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121521-colonist-skiing-da9d@gregkh>
References: <2026121521-colonist-skiing-da9d@gregkh>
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
[ sashal: Removed the .remove_new entry instead of .remove from the platform driver initializer. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/phy/rockchip/phy-rockchip-inno-hdmi.c | 8 +-------
 1 file changed, 1 insertion(+), 7 deletions(-)

diff --git a/drivers/phy/rockchip/phy-rockchip-inno-hdmi.c b/drivers/phy/rockchip/phy-rockchip-inno-hdmi.c
index 053bd62e31ba7..2d27f46a46ac1 100644
--- a/drivers/phy/rockchip/phy-rockchip-inno-hdmi.c
+++ b/drivers/phy/rockchip/phy-rockchip-inno-hdmi.c
@@ -1021,7 +1021,7 @@ static int inno_hdmi_phy_clk_register(struct inno_hdmi_phy *inno)
 		return ret;
 	}
 
-	ret = of_clk_add_provider(np, of_clk_src_simple_get, inno->phyclk);
+	ret = devm_of_clk_add_hw_provider(dev, of_clk_hw_simple_get, &inno->hw);
 	if (ret) {
 		dev_err(dev, "failed to register clock provider: %d\n", ret);
 		return ret;
@@ -1407,11 +1407,6 @@ static int inno_hdmi_phy_probe(struct platform_device *pdev)
 	return PTR_ERR_OR_ZERO(phy_provider);
 }
 
-static void inno_hdmi_phy_remove(struct platform_device *pdev)
-{
-	of_clk_del_provider(pdev->dev.of_node);
-}
-
 static const struct of_device_id inno_hdmi_phy_of_match[] = {
 	{
 		.compatible = "rockchip,rk3228-hdmi-phy",
@@ -1425,7 +1420,6 @@ MODULE_DEVICE_TABLE(of, inno_hdmi_phy_of_match);
 
 static struct platform_driver inno_hdmi_phy_driver = {
 	.probe  = inno_hdmi_phy_probe,
-	.remove_new = inno_hdmi_phy_remove,
 	.driver = {
 		.name = "inno-hdmi-phy",
 		.of_match_table = inno_hdmi_phy_of_match,
-- 
2.53.0

