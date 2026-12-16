Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797383190;
	b=0aunZS8ovOcZC13l85uw8wVFi9Q/VO1PpKpCY68LkBSG/U+/aA1zpILKwylZ3J7KEVQ7
	 iJCFjmsirYE2erEBxPJthreh38fCArmObEWGsVjMoqEtPjV0kDVlzFMNB+3UWnxDSkrD4
	 bhWfqX0pJXb145a/3GXC5f8ateB7O5+91PwnyXP/b33LNPAJYuezSkbpyzMKpq0dY/EYR
	 GuDGZi0mSKdiCg9iwSQjpxVaQQgKDdHrIxPk24GqlC/Uh7dMTJS21bczl5w7lQq3EPYhz
	 F/CtZth2CBUXGP2upL/7g3fRknIMjFUv53Eol+5H5r6JdaefWrEkRlsCiZTlwtj9D2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797383190;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=J5Zene/mTjuYVFOw0XlJzDtVL/6tA3BP9hICbARVlJ0=;
	b=vEqPxoCpviNJjE8dnHFcXY5A1T3gBWBZ+v7ozSxxkArN2x19Y6co+KxTLl4e1Pi8OUip
	 k7g2QJaMt4/qlgCRhQphWZoCJE7ygWJX/brL3xzt7UsHvuJKJLeQmTVp1gVUifHj23VGQ
	 vcc7krQMS3pZk6iEJCTtg9yefD4mUfo677N/EQk6A6Eqfg++jLnyMEvLKEUtvtBC4+lwP
	 iFr4XK70Hu9SVUdowYubS5i2ewp2zu6N1O1OwkWsTXJvaRusU+CCupBIvb8mgUoggGORe
	 rQuJ9JnnZ2Pn1K4spvNzT90AFkxm3R4hSFnhkWHnHQZ8mfPtdxUUCJq6masQiRY/IfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IEf838Jx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF77E606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 01:06:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IEf838Jx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 047E11F01565;
	Wed, 16 Dec 2026 01:06:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797383190;
	bh=J5Zene/mTjuYVFOw0XlJzDtVL/6tA3BP9hICbARVlJ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IEf838JxHiYaI7hNEGodB8qWtjJmbBanqQpda1p7w5AZPwN/taBYC1oq9do3+4ay7
	 uRDG6Q7N+OXO9XVCSLZfrYmvEhRpK487nYQFG/VBX0IKXyUGihOczjSKpICaVcmWk7
	 WvzMijaX1/SJmE1W7df5AiKePiLZov5YR6dXsNPVzoBfiiehjGlTUpDTx1kK7pVAPv
	 bsGugIaDmNqYGemb+GuNqzDTHNmyKuZWaYx0pa02tHGh0BCwIiS3oayXLgVQaq7bwb
	 aJuz37rIjlqyADTDw7Vd1CAAHuWDYIOMtNK6LMDUrZYIBl4CSmBFVHGH1sWuBypJNs
	 1vpwzgldTObTA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>,
	Heiko Stuebner <heiko@sntech.de>,
	Vinod Koul <vkoul@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y 2/2] phy: rockchip: inno-hdmi: Fix potential stale clock provider
Date: Tue, 15 Dec 2026 20:06:28 -0500
Message-ID: <20261216010621.1265780-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216010621.1265780-1-sashal@kernel.org>
References: <2026121521-calibrate-discharge-442c@gregkh>
 <20261216010621.1265780-1-sashal@kernel.org>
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
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/phy/rockchip/phy-rockchip-inno-hdmi.c | 8 +-------
 1 file changed, 1 insertion(+), 7 deletions(-)

diff --git a/drivers/phy/rockchip/phy-rockchip-inno-hdmi.c b/drivers/phy/rockchip/phy-rockchip-inno-hdmi.c
index 8dcc2bb777b54..90b3197b9eff1 100644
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
 	.probe = inno_hdmi_phy_probe,
-	.remove = inno_hdmi_phy_remove,
 	.driver = {
 		.name = "inno-hdmi-phy",
 		.of_match_table = inno_hdmi_phy_of_match,
-- 
2.53.0

