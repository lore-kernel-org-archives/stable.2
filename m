Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797350476;
	b=OohPEP6dib+JLaZ/QssV1mYKe4P6H2BfMErNCq0cCwYZjnT8suvcx1Q11kw2DnFClPi5
	 jRcVKIHtrTqtKu0oLuoggRO3wbjqre6UPmAlefgcXueyLeVUiYUAxz/CtjzTLUqAvv/uP
	 yMNd/xx480mxLmZMfMGgR2GG9yK3yV3fRzO55h7d07j7WUoSYCq1bgXwmZsDav/ZZz11N
	 7tHvVscTd+Dt/6upvzTLIAe/c5aUSd6r9+z/UitlX1oyFbAj3IIUUbBiI1Ga9j6jVzNY5
	 4Dgym8Mc+pjcxI6fgHT1aJ6w+EOO+kGD8AqLuo3yH03eeHbRqBF5AWosCquDZ9mSvVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797350476;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=H35RdI4JKZLpRFJej4ZCen4r3UdZHROzAl5+B5Ffo+A=;
	b=dBFM/Avh91OQCAGlWOBnh0jS8VTDMHfUOJI02Gc9Ja/e5um3VWgncNtg0++qW86MLdbd
	 4B9W2CTfSYlaygy/n9HaMUTROMiH+jpVTUdYRJrL/rO9Wx8/ZhsVmZ2HvKhUPn20H5t/7
	 ekJ5m8uHPX42iUM+tksKSBYl45FMVrk9xfN/aXzqsWHPMx8BdfsFrBvkGv3RhBZEtRJvU
	 KVD8KFIMNAj1pEZLGw1sIyuocaMzqqp1ouIMs70ITQndecj/VKAHNw53/UE2khY5mGjsX
	 9dN0GDFZDkeRDaX3YkXYT0L9RlHofOnamL2mLTsyeTGi9BKlIaw67+F4jTg2NXC7u/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0FWC1ofr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07912606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 16:01:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0FWC1ofr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 441BF1F01565;
	Tue, 15 Dec 2026 16:01:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797350475;
	bh=H35RdI4JKZLpRFJej4ZCen4r3UdZHROzAl5+B5Ffo+A=;
	h=Subject:To:Cc:From:Date;
	b=0FWC1ofrSwIHlVKBb1uutY/3ypQHV1LW8CBlKBFCjYfCDFn7pzBHH5zZzJE/Zv6B+
	 Nmpps6wvtl7oG41+PnkkRm+6i5w3fqnZMDUjm6MaaEIR+V17f8L1AmbE+oLdGS6dZL
	 oEBu52tCuEeO9jUT4Si7KcuWl+GXzAwXRjLDEREw=
Subject: FAILED: patch "[PATCH] phy: rockchip: inno-hdmi: Fix potential stale clock provider" failed to apply to 6.1-stable tree
To: liguangshuo@mail.sdu.edu.cn,heiko@sntech.de,vkoul@kernel.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 15 Dec 2026 16:44:22 +0100
Message-ID: <2026121522-monologue-squiggly-e286@gregkh>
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


The patch below does not apply to the 6.1-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.1.y
git checkout FETCH_HEAD
git cherry-pick -x e7d2f93a4426ea6b33dbca1ce585a9876e3a7344
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121522-monologue-squiggly-e286@gregkh' --subject-prefix 'PATCH 6.1.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From e7d2f93a4426ea6b33dbca1ce585a9876e3a7344 Mon Sep 17 00:00:00 2001
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
Date: Tue, 10 Nov 2026 22:32:25 +0800
Subject: [PATCH] phy: rockchip: inno-hdmi: Fix potential stale clock provider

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

diff --git a/drivers/phy/rockchip/phy-rockchip-inno-hdmi.c b/drivers/phy/rockchip/phy-rockchip-inno-hdmi.c
index d2c2b17df5f3..09608f204798 100644
--- a/drivers/phy/rockchip/phy-rockchip-inno-hdmi.c
+++ b/drivers/phy/rockchip/phy-rockchip-inno-hdmi.c
@@ -1068,7 +1068,7 @@ static int inno_hdmi_phy_clk_register(struct inno_hdmi_phy *inno)
 		return ret;
 	}
 
-	ret = of_clk_add_provider(np, of_clk_src_simple_get, inno->phyclk);
+	ret = devm_of_clk_add_hw_provider(dev, of_clk_hw_simple_get, &inno->hw);
 	if (ret) {
 		dev_err(dev, "failed to register clock provider: %d\n", ret);
 		return ret;
@@ -1454,11 +1454,6 @@ static int inno_hdmi_phy_probe(struct platform_device *pdev)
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
@@ -1472,7 +1467,6 @@ MODULE_DEVICE_TABLE(of, inno_hdmi_phy_of_match);
 
 static struct platform_driver inno_hdmi_phy_driver = {
 	.probe = inno_hdmi_phy_probe,
-	.remove = inno_hdmi_phy_remove,
 	.driver = {
 		.name = "inno-hdmi-phy",
 		.of_match_table = inno_hdmi_phy_of_match,

