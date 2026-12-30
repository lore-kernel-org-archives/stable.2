Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798644870;
	b=ijgSjmUzYblXGyV3KSOJRz4DO5TfGFN+h2zyrrk2iZjcftzpF2ztiSI/fS6WlHbmjsG9
	 vo2h0O1T7E/f2ydTO3vq4Ugpd1nDXY9yynqmDzAQsm/L77YKrcaEYAzhexaR28B1yy2Hm
	 gG4+tbJcXMuwwcIdflzSOvKSATq1VCA6I/kcltkZHIdoSC6YP5ml9CUKsKpmJ4jCNBAVX
	 DIsejYzxZHJY8WBocJAGWI4k1+N03HkJS2BhniuWu5pW44joYaWLkb++5ANtZ3EG+ZqOl
	 AS2YWh7tlAmkn0P78SgG0o0ksRJUp2uHYKksRgNfz/8/FJeow6u32K1K3f76slPnGdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798644870;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jLZxfWzy+mU+KM986fcKgzHtUsFQWFPVu0TH0mMT0PA=;
	b=Wr4Vf7mYeF3dX+wQkJOK3aQyDkBnwqzzWrbHR+sZe73E5pKlWmceYQ/73/bx8PaPNGjz
	 8DZj5gMk5xocEvN33mL/VtAJnVWSAs2Lr8SFE5uBKAKyHezrz7RRsGdJkWPwLUw3vO4vW
	 tp7X8cKzEchNHiTzM09JxjdAKWVLhyGjUZwfykP4z7mYBsHtgmYrOP+MtrJpt0tm4oDwR
	 U+Ad2c/iy2ZXpzQ3R1tupBtSlxl3QsizFff5Sw+nR0Opi2PCOzGSMqW947zOhfxevlxhz
	 KNoEXlPQQG28UZUXnVEU2iT25d9qg5ncxIGjjUZItvmTxrD0C5JegwuPc7D3haFRE/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qb3bPJJb;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1C7D606A684
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 15:34:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1C7D606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qb3bPJJb
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38acbc73b74so7034115eec.0
        for <stable@vger.kernel.org>; Wed, 30 Dec 2026 07:34:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798644869; x=1799249669; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=jLZxfWzy+mU+KM986fcKgzHtUsFQWFPVu0TH0mMT0PA=;
        b=Qb3bPJJbb8tnBGiCYiyAFGRcJeUhwRFXyEp3+EMgHc3eghh+EO/RjWwmBqyuMPRyrV
         Sx7y0Vya3GqF0ikKBDIkVnCJLrT6E33AgEQUrZVMrq4qMwUqiQtUnbeSBG3oZGkQF5E5
         hmKCUQsgdqNn4YKrJDTXzs744rQNiVcvBC2Od2/hbOkgj+PhEfIRFL03Yi/ZOvTTppZy
         lsiJW7Xw4KEGTPktNXjIVlpDBfEYFUgsnSgc1hczC1EMGbQB9jq4B5Onmg994Tx1fr8H
         +4kQtQ1Wt999954NlSGQBq8Gcc8kPUzwvcwZjXzm8ZI4h9peGygur72gyhEfIY/Mr5RQ
         daEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798644869; x=1799249669;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jLZxfWzy+mU+KM986fcKgzHtUsFQWFPVu0TH0mMT0PA=;
        b=XQYLKe0KNfMbnl+G27tksOsmAOSysDmMOpr5taCSOl31PlL5nWI/18/7t0CBDDfOVS
         L3LbGFYPIWAFUs7opH5Wd6Kk3kVcC1BRS26RDRdx3A9Zlk3RpEcwvoj+IGwPDjPL1jqA
         KBr765uI5PlFM9zaUkG3FO9YTR5QH7mpusGLW5k5Y4mTSIMch3egbm6QkToeyEl0+Zco
         vPu0kIM5Tls03wHLUQ7/vhHFhoTQE59IJQP4PYANa1pzHPVmAeIMj9orb1jAz9M4jah1
         5IByLAE2J5WcXvpl04cK51Ia06IXvxHOaiOBSowKr/ZJGUNjZy5L7BKP3R3duTQE3+lt
         zFgQ==
X-Forwarded-Encrypted: i=1; AL+hErFLWw+CSEqGuOHge5+3nacN1sSW5ucSCWnLjoZEf4UzXq4LpP8U7Vn4cu2zieYqAVgENNa3el4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFXWFL6SqB1olm4+5ptsv6R5kWL3h0EF3eZaPF8LKm7k4k7N5CV
	oC8V0UlBnUTp5tWcon3N1MjYqz0emT1Ya6tFJSj5lVa0r8Tc3yxiV2R8
X-Gm-Gg: AZFdTZcjzyfcw0CUfnTTUqNEYJ0i92VKO4PxHztiXyAKZNSE6puczPBkmiBmj4W3iS6
	bMYS3bELG9e2ZiJiLTUuccxBgSKOo4mfD2Y6TqqtQTYFaOprJQxXrqeECITd9bqLIzqXQCP6PJI
	jEIXIfwlfsmEth5FgavZxY++H5NQfQuteq198ACq+Sjar6vWlTEdynz4aAUo3j1mCooALWapeKh
	7U7jY7D1h6HHEVTdBLh64/Se/OER6afOSy0dRLw+y3XCcUqIWE8eCVVHxysqJZKWudx2Bz6H0yU
	yl2HaccN0FLTqfuIeXUTLBgnWpG097pJRChM05PNcUZN048997uRzYihel+Tn+FWAqpaoKe2Gic
	UHF5lOiHxr+fr9T7Kv3hLn+XyXTjAF8e5XBcUrRyshxCbEX0a02kNFb1s2xWrK+tDVEwfmU/rPf
	5nmshnjH/o9GipR8Z9phY4kZOiCkmTwVKsj9Ihpd+070plPy51804A/+E1djeinpVz4UxcZcxDn
	G5HI/gc5D6HgdOu0VodxpvyiIYSQM0P8fJ/Ei1eSyEFUj8iUN/dmJ5jisUMc0zM0h/QxOzfkRkf
	L1f+ekQZcB6pyMC4K1vXTMMPvhOs8gNU3Eo=
X-Received: by 2002:a05:7300:fd13:b0:38a:b66c:f8ef with SMTP id 5a478bee46e88-38b181e8bbbmr47079021eec.2.1798644868812;
        Wed, 30 Dec 2026 07:34:28 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d217346eesm60205079eec.2.2026.12.30.07.34.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 07:34:28 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	=?UTF-8?q?Andreas=20F=C3=A4rber?= <afaerber@suse.de>,
	Manivannan Sadhasivam <mani@kernel.org>
Cc: Cristian Ciocaltea <cristian.ciocaltea@gmail.com>,
	netdev@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-actions@lists.infradead.org,
	stable@vger.kernel.org
Subject: [PATCH net] net: ethernet: actions: fix remove drvdata and teardown order
Date: Wed, 30 Dec 2026 23:34:21 +0800
Message-ID: <20261230153421.1756984-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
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

owl_emac_probe() stores struct net_device * via platform_set_drvdata(),
but owl_emac_remove() casts platform_get_drvdata() directly to
struct owl_emac_priv *. Since priv->netdev is at offset 0 of
struct owl_emac_priv, phy_disconnect(priv->netdev->phydev) dereferences
netdev->name as a pointer and netif_napi_del(&priv->napi) corrupts
struct net_device on every unbind.

In addition, owl_emac_probe() registers the interface with
devm_register_netdev() and requests an IRQF_SHARED interrupt before
enabling clocks and adding NAPI. As a result, owl_emac_remove() tears
down NAPI, disconnects the PHY, and runs cancel_work_sync() while the
netdev and IRQ are still live. devres then runs unregister_netdev()
after owl_emac_remove(), calling owl_emac_ndo_stop() on a deleted NAPI
and NULL netdev->phydev, while owl_emac_ndo_tx_timeout() or
owl_emac_poll() can re-queue mac_reset_task past cancel_work_sync().

Fix owl_emac_remove() to retrieve netdev and netdev_priv(netdev), use
explicit register_netdev()/unregister_netdev(), move devm_request_irq()
after netif_napi_add(), free the IRQ and disable mac_reset_task after
unregister_netdev() before disconnecting the PHY and deleting NAPI, and
serialize owl_emac_reset_task() under rtnl_lock() with a netif_running()
check.

Fixes: de6e0b198239 ("net: ethernet: actions: Add Actions Semi Owl Ethernet MAC driver")
Cc: stable@vger.kernel.org
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
Notes:
  Based on netdev/net.git main (a522a9955927). Compile-tested on x86_64
  gcc 15.2.0 (CONFIG_COMPILE_TEST=y, CONFIG_OWL_EMAC=y, make W=1,
  0 warnings). Reproduced pre-fix general protection fault / KASAN
  crash in owl_emac_remove() and verified 10/10 clean iterations
  post-fix in QEMU with a DT-overlay harness; not tested on physical
  hardware.

 drivers/net/ethernet/actions/owl-emac.c | 46 ++++++++++++++++---------
 1 file changed, 29 insertions(+), 17 deletions(-)

diff --git a/drivers/net/ethernet/actions/owl-emac.c b/drivers/net/ethernet/actions/owl-emac.c
index b8f3040..c464acf 100644
--- a/drivers/net/ethernet/actions/owl-emac.c
+++ b/drivers/net/ethernet/actions/owl-emac.c
@@ -15,6 +15,7 @@
 #include <linux/platform_device.h>
 #include <linux/pm.h>
 #include <linux/reset.h>
+#include <linux/rtnetlink.h>
 
 #include "owl-emac.h"
 
@@ -1200,9 +1201,13 @@ static void owl_emac_reset_task(struct work_struct *work)
 
 	priv = container_of(work, struct owl_emac_priv, mac_reset_task);
 
-	netdev_dbg(priv->netdev, "resetting MAC\n");
-	owl_emac_disable(priv->netdev, false);
-	owl_emac_enable(priv->netdev, false);
+	rtnl_lock();
+	if (netif_running(priv->netdev)) {
+		netdev_dbg(priv->netdev, "resetting MAC\n");
+		owl_emac_disable(priv->netdev, false);
+		owl_emac_enable(priv->netdev, false);
+	}
+	rtnl_unlock();
 }
 
 static struct net_device_stats *
@@ -1508,13 +1513,6 @@ static int owl_emac_probe(struct platform_device *pdev)
 	if (netdev->irq < 0)
 		return netdev->irq;
 
-	ret = devm_request_irq(dev, netdev->irq, owl_emac_handle_irq,
-			       IRQF_SHARED, netdev->name, netdev);
-	if (ret) {
-		dev_err(dev, "failed to request irq: %d\n", netdev->irq);
-		return ret;
-	}
-
 	for (i = 0; i < OWL_EMAC_NCLKS; i++)
 		priv->clks[i].id = owl_emac_clk_names[i];
 
@@ -1566,23 +1564,37 @@ static int owl_emac_probe(struct platform_device *pdev)
 	netdev->ethtool_ops = &owl_emac_ethtool_ops;
 	netif_napi_add(netdev, &priv->napi, owl_emac_poll);
 
-	ret = devm_register_netdev(dev, netdev);
+	ret = devm_request_irq(dev, netdev->irq, owl_emac_handle_irq,
+			       IRQF_SHARED, netdev->name, netdev);
 	if (ret) {
-		netif_napi_del(&priv->napi);
-		phy_disconnect(netdev->phydev);
-		return ret;
+		dev_err(dev, "failed to request irq: %d\n", netdev->irq);
+		goto err_napi_del;
 	}
 
+	ret = register_netdev(netdev);
+	if (ret)
+		goto err_free_irq;
+
 	return 0;
+
+err_free_irq:
+	devm_free_irq(dev, netdev->irq, netdev);
+err_napi_del:
+	netif_napi_del(&priv->napi);
+	phy_disconnect(netdev->phydev);
+	return ret;
 }
 
 static void owl_emac_remove(struct platform_device *pdev)
 {
-	struct owl_emac_priv *priv = platform_get_drvdata(pdev);
+	struct net_device *netdev = platform_get_drvdata(pdev);
+	struct owl_emac_priv *priv = netdev_priv(netdev);
 
+	unregister_netdev(netdev);
+	devm_free_irq(&pdev->dev, netdev->irq, netdev);
+	disable_work_sync(&priv->mac_reset_task);
+	phy_disconnect(netdev->phydev);
 	netif_napi_del(&priv->napi);
-	phy_disconnect(priv->netdev->phydev);
-	cancel_work_sync(&priv->mac_reset_task);
 }
 
 static const struct of_device_id owl_emac_of_match[] = {
base-commit: a522a9955927556602df5ed2d8be68cd72531f16
-- 
2.53.0

