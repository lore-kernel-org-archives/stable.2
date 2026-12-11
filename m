Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797021089;
	b=oSIdvzIE/wlUmOyHJ4vcxQzWFE9W4ydOGJvGfk9SGkfDW94rIOsuzgvsF+uu2ffXSTJi
	 hBghI3GxlcGJFihUYiggihiiezISAqDu9tzVI6RVGpXP1xyPqOrDqFgYL2kE5qVc8KCBI
	 CYQ3WSa1kDPhcQxm1+90SOf0OzYa7hAQPFvSPzUf1fcH2QdO8snreQ/bOJypT0LQjYDYO
	 RXuZV+nHzeIjzuRl14s93MGTCZBaDJr1lQHP1qMmSYRYNHz8zEb1sd7hniHLLWne3yxhz
	 VZCtWdOZRzp2nQRTg4SLT2pObeNNlml/4Z1+zPVAwkSu5ifqnPVIlx/amHxI7Ij/fMw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797021089;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=pgivppkW4GStOsfUSaHANbPYB1ky5fhy9H5zzMvobFA=;
	b=1Hb+1p8BUXbF8WUVBnu3npaA9AzmH+WOFsz89wEHKkFM02JU8ajIk6WxPoRuKSu1jb3T
	 k823gqU1y1s4HFXef0jxwmLC5XAkIe46EqCXsZgXmoPg02x9LvYpQvxaWIkLJyPxstQZ1
	 9yLauqJMSSvoKHEcU6QXXCt6BiRcRi5iWNZw5KZ0SfMQVeSryXzNW15NkReuHGDmavOym
	 973SlwqZ9DfEpWoz6m8s3wIU8J+3uaLVDH0sAYSRL8NtCfkcwcN/zxplLPwldR72EvRAV
	 J+J3GXdu5Ypkp9r27HFJyq2KF6pQ609v+1t6b3n2hvTf5v16nSfVOnfGt1JXluE5Zgg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BSPu2v5z;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54A23606A685;
	Fri, 11 Dec 2026 20:31:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BSPu2v5z
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797021089;
	b=R9td1rhrkOrSlYQW+qnyf7U6DEpUHCGXwuoB1EjZEp6+7K4omwpU8k0EWWXhcyHAh2UC
	 Sg+UCxNQNKwg0CcV59PkKbrYk5ik960Hl5LyeMOzm4sFsoOhBzol6CFk9mWk7m4b80J2z
	 WUWmm+xRjvi3EOgJls/T+ty2RKRDgez2DR6VPL8dt44LxiSHTpXyTtMaO+hCSXwbPA6tX
	 MU1aWqTqtusBHCE5i+bMWFu3RrYneOG2taOZodQpF87NZ0kA8Q2W8mVUcrn9WaKAZh8Nj
	 6NJfiMLXLumnQLKMDyO2Cm/9teinVQ2L9XtrMbirJUhFZjAiyAzGiAX7msxGDPvgDyQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797021089;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=pgivppkW4GStOsfUSaHANbPYB1ky5fhy9H5zzMvobFA=;
	b=dBGgjKNd5KzCq9PN3JkHCfCWIplPTbF0exdrWSQaP1GylRGyn/Ve0cZt4orfJB1mLGm+
	 vnkL7VkkE8cEgopx69cLgBTCx+s8dLQGhEbuKqsJmT81BVmWZr4aL3mXlwksk6rBvkiGb
	 HgrJSuXbYXhbIg26Gr9J5fvhHxZZTDuKdurhos+ZMkmBDjMNOG/wAU6nKLH7M0w4QyyFF
	 pC2eIq+hzdp1upc0R3vrjQQw+qb4qIk9+7N4I7xrt0oEXkyVSGz9wI22vHyxPNJqjPDJG
	 ulpTUWJdeDOZQb1OtBCtsZmT39k2rODGby75tiLWHi6XwQwyK4O2AjZxzHP7nTJwtgQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 859C81F0156E;
	Fri, 11 Dec 2026 20:31:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797021088;
	bh=pgivppkW4GStOsfUSaHANbPYB1ky5fhy9H5zzMvobFA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=BSPu2v5zdq38IACfHN1wC0OKOHJ4KZ7wJG1TBU5HwesRiPY6epeXBOh3xBkiS5QKb
	 h07x5MymWWlAp/7U3WGaEiWxqLqELjHe4Je1L4WZJ8EnsTIlrXAqVF6/+qD61gfVIp
	 T9q9xxePDp7twHaZ+6aSE56k8+Qc074Xec/XMZBCdne24dvyyDG+8KilA1g+5SG6Lp
	 JV2IIhYK8+GVcUEZGbx10Usf4CwHn7MQe+OcEgRTiZdfkJWOLrV4Fe+WS2yt5BLxLx
	 nYkKmNSwfQAOksXwc2z57zqURU92xdiLdKW5q+x5TcPR8am1Hh34MZTskq2/vgYlrc
	 evK9vc/UT7Ptg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 84BED52A61;
	Fri, 11 Dec 2026 20:31:26 +0000 (UTC)
From: Maksim Kukuruza via B4 Relay <devnull+cyeteam.proton.me@kernel.org>
Date: Sat, 12 Dec 2026 00:31:32 +0400
Subject: [PATCH net 9/9] net: wwan: t7xx: Use wwan_netdev_drvpriv() in
 tx_timeout
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261212-b4-t7xx-fm350-s1-v1-9-733ff4626976@proton.me>
References: <20261212-b4-t7xx-fm350-s1-v1-0-733ff4626976@proton.me>
In-Reply-To: <20261212-b4-t7xx-fm350-s1-v1-0-733ff4626976@proton.me>
To: Chandrashekar Devegowda <chandrashekar.devegowda@intel.com>, 
 Liu Haijun <haijun.liu@mediatek.com>, 
 Ricardo Martinez <ricardo.martinez@linux.intel.com>, 
 Loic Poulain <loic.poulain@oss.qualcomm.com>, 
 Sergey Ryazanov <ryazanov.s.a@gmail.com>, 
 Johannes Berg <johannes@sipsolutions.net>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org, Maksim Kukuruza <cyeteam@proton.me>, 
 stable@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797021083; l=1788;
 i=cyeteam@proton.me; s=proton; h=from:subject:message-id;
 bh=OLCWfo/+uiGRBWQeQ31spcHz7dsg55452QK2XBA3v2w=;
 b=7BEMY+OOB9iCV/+J/ToGtQqzjg7i1yEh076tMCyHnhTrULjMoBkg/6Fhxp8odKXVvRi/26ZiE
 74glgRWkrS/BrX/LzigrIEYLlBAeR/xeb5/HUYZFnoMB7649cclCPfU
X-Developer-Key: i=cyeteam@proton.me; a=ed25519;
 pk=uUJG+WREb5BxI+5gcvuWh+gdI+boUQNjJ4NhBkL1ptI=
X-Endpoint-Received: by B4 Relay for cyeteam@proton.me/proton with
 auth_id=1847
X-Original-From: Maksim Kukuruza <cyeteam@proton.me>
Reply-To: cyeteam@proton.me
Content-Transfer-Encoding: 7bit

From: Maksim Kukuruza <cyeteam@proton.me>

The WWAN core puts struct wwan_netdev_priv in front of the driver's
private data, and the rest of t7xx_netdev.c gets its struct t7xx_ccmni
through wwan_netdev_drvpriv(). t7xx_ccmni_tx_timeout() uses
netdev_priv() instead. On 64-bit, atomic_t usage sits at offset 4 of
struct t7xx_ccmni while drv_priv[] starts at offset 8 of struct
wwan_netdev_priv, so ccmni->usage reads the zeroed padding after link_id
and the handler never wakes the queues.

I found this by code inspection with an AI assistant, Claude. I didn't
test the timeout path itself.

Claude Opus 5.5, running in Claude Code, wrote this patch and this
message.

Tested on an ASUS VivoBook S14 M433IA (Ryzen 5 4500U) with a Fibocom
FM350-GL (14c3:4d75, subsystem 1cf8:3502, firmware 29.23.30) that is the
5G uplink of a home router. The same change has run there out of tree
since 2026-11-26. This exact patch was only build-tested on net, and no
kernel selftests cover this driver.

Fixes: 05d19bf500f8 ("net: wwan: t7xx: Add WWAN network interface")
Cc: stable@vger.kernel.org
Signed-off-by: Maksim Kukuruza <cyeteam@proton.me>
---
 drivers/net/wwan/t7xx/t7xx_netdev.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/wwan/t7xx/t7xx_netdev.c b/drivers/net/wwan/t7xx/t7xx_netdev.c
index a4419752c383..f050d225034e 100644
--- a/drivers/net/wwan/t7xx/t7xx_netdev.c
+++ b/drivers/net/wwan/t7xx/t7xx_netdev.c
@@ -173,7 +173,7 @@ static netdev_tx_t t7xx_ccmni_start_xmit(struct sk_buff *skb, struct net_device
 
 static void t7xx_ccmni_tx_timeout(struct net_device *dev, unsigned int __always_unused txqueue)
 {
-	struct t7xx_ccmni *ccmni = netdev_priv(dev);
+	struct t7xx_ccmni *ccmni = wwan_netdev_drvpriv(dev);
 
 	dev->stats.tx_errors++;
 

-- 
2.56.1


