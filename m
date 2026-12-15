Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797350473;
	b=gg1VUfWyBTObkXs0eIs99iZVcADgG5eFmEv7vGhm//W/3w81Ihxb8439Kmhqzb6oZxJq
	 LIqCzg08473lxBKfsa8sWzZpb2eCcd3+XYyHNsfq5nw9vgFGLJETD9f13mjx929bCi2Co
	 ahEDn/4qLLcdmzo6+nbNmoIc5J2g5L2oLLX87dhnzcsrG/kD0uz3bZiUCPKX/pnGAgeew
	 i/CYC2JS6p4qdl6qSOD1p1m0Gp9p8jh0hoPlstHrg1qjzo4uyQOtPjl8iCQm+/ET4yiHp
	 krgfrDw2oIba8WrmsjN8OhIuazK6uR1DUf4BVZyiULXVLI3n/JaaVOKfy19zHMGbqzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797350473;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=pQQaKojLASCbhRoc/h1GLhTk4gfxvsSn9ktKP4AgZVY=;
	b=Crz4/sROiykwkO84zo8VxXmxsoDsxxdw9fDLuZ2fgWm5eCPkxC9yXp5wWXB4ImI7mGZG
	 9Xtbl3ycCE99ZgomsckOW27RWmJ5e4JSciqmxeRogFcpTDIOLVW0JTdGqpF/edti0Wxwp
	 /7+jHzMWlD9jcOLpQ6fNVK9a2CP5NdfzRvZ1y25UPDHZcvFOUf/ZZPpokAiXNzKr5t1QO
	 UnZDNTgMa7WAmuqvUqnU6RlnwwxZSdG59WKa6HxSzoKeVA40YYy8bRT4RrgBkctYN8RCV
	 U7ZthAexr1T58wmiv0EsgYRdprvUZ/SgcDt+mNDz0xtioro1MJYIRdjN3am09vTWhGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=aw7uiSeV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 131BD606A338
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 16:01:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=aw7uiSeV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5E83E1F01565;
	Tue, 15 Dec 2026 16:01:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797350472;
	bh=pQQaKojLASCbhRoc/h1GLhTk4gfxvsSn9ktKP4AgZVY=;
	h=Subject:To:Cc:From:Date;
	b=aw7uiSeVNVj2SDmN+K/paUA+pZJ9Pw9UkvvSiAHd/eGzpAZqDHHy84sHJQNklIMP5
	 /yoaNo1X9RxSbG2VYmawRdiPIAxBQxYNraH2RDLgvA19ePdl2PEvx1hTm6trVfUWCJ
	 du2Ol1T2Daof+UJ8KNWtzlZt4AFSfWlLRkgYgUJ4=
Subject: FAILED: patch "[PATCH] phy: rockchip: inno-hdmi: Fix potential stale clock provider" failed to apply to 6.12-stable tree
To: liguangshuo@mail.sdu.edu.cn,heiko@sntech.de,vkoul@kernel.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 15 Dec 2026 16:44:21 +0100
Message-ID: <2026121521-calibrate-discharge-442c@gregkh>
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


The patch below does not apply to the 6.12-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.12.y
git checkout FETCH_HEAD
git cherry-pick -x e7d2f93a4426ea6b33dbca1ce585a9876e3a7344
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121521-calibrate-discharge-442c@gregkh' --subject-prefix 'PATCH 6.12.y' 'HEAD^..'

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

