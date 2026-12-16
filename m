Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439912;
	b=qWLNFGbSqnJZ5SsSHJBG2nw+Fv7ZrfgBjQupTliM3enpkbYbffnagjuRXGzwUfgVnzNf
	 gHUsTUnUryULTaEacahJoM8hbaQZyJ8jakeDp1/x7dLD63QUT5waLaS35nDBs0XI1HOtV
	 9ptqKffxuYg0M/AG5wyrcmICle59f6/i4Z+0aCLsCmzgWF0zOgYhjzf9NNLO5X65M0iaV
	 PpfriGudrNPTbsqBS0QP3rwnhCB0D7+XrV6DFzBFum84+8SbE1w4djmemyA8IOejKFynf
	 Ifv7DP5nIEQhHd9+MWsiAUedUIxG+sbh4U43TqE6LSwhjPjfm8bQShfgpOHNwIJMwJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439912;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=YfigH7/aP4iesUwCDxtxz6wKoLr6hoEkUiSmNl690tw=;
	b=Sfbr2Wekl/t05osjvefkRbXESGqlBS2aM2ZMV+ttTcM6zJHh9g9DqeX63d7MLKUVzaHS
	 HQvSE7QHMqbRt84qltFtrdleptt7OlVBqO7IWD9aELuP01IKr6oTGOFdcOBrtyIv7zy7Z
	 s7VuOnbCwN1Urm6VkzARkeS8ze+leyhxAXrk3OZoEpOkTzrKiPChQf64N6Nyv2xjwTSUe
	 4GbGeV69hiLacwUqeU/LWpXlVlSKH16y0AOTxP1HmK6cG5nABk6RYuQ/8l5uGWnofQroR
	 SEmHQ981jsPivL6bTLsxDmHo86EeoDv1y2Bl7m0jdZGLMIrDTNb//g0nwdVADUSVNig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S0jwOo7v;
	arc=none smtp.remote-ip=209.85.215.172
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com [209.85.215.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 273C7606A324
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 16:51:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 273C7606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S0jwOo7v
Received: by mail-pg1-f172.google.com with SMTP id 41be03b00d2f7-ce3ea79807fso250773a12.2
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 08:51:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797439911; x=1798044711; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=YfigH7/aP4iesUwCDxtxz6wKoLr6hoEkUiSmNl690tw=;
        b=S0jwOo7v1nNO+G9ytW3bLXm5OqMdh4aiB630e/KKtotOsR443hsDV2faIXiTtl/vKo
         dBkzHqcVG37Dol6UpoWCL5wRSNJKkxaYWSvdA681w7EGgAQv17+JBkbcUY7eGnS2A5Xk
         V8n6o2zikeXly00MHI6Opzow45j47p1v1J/r1bcPuNVljSDnn+9Vh9URG8wsOzeW2bQH
         LxdlMQfMNSRNwFITq0StUzEyj/4NTGvfldm3K6QspWpTZWaods9Lo4ZHfnwE2DKddm5C
         mrqIwJAyVJVD6C35d5lQHm/3QXS2XT0ixHvhXx8+anHiQsnUKIX3FMD2PE4S9nHht+OC
         kY4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797439911; x=1798044711;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YfigH7/aP4iesUwCDxtxz6wKoLr6hoEkUiSmNl690tw=;
        b=SVEk95skWbu5KxSeWw0QyvwmKJdgduzW/Qr1+htTagxtxL3rbdfUyjr2e/AhjL+fJr
         a2irAl3Kft+SV33tRobNXV5jv7UqMrsdIkpJ87rivSaCR9becNxaEHdIh2y7N8hqHI9u
         X4B9Frm6pDrl+QfdF7p2E+PvSE4VNNtu9un64Eo3/fPOD18hFPp+aV7NRKwOfBLBgH4p
         QtUtE9QSR9cIgAULjn8wpZla8M0kfjSBNrAWD9ZEAC88NWNjy4AoCK+pTkBSM+tJMdxI
         h0hN5B54lwPWQB9EWse5zOUb+vp9zG5G8mb7kLixeuP/VP95NQzbGFz/7qWErpmqbin/
         wuJQ==
X-Forwarded-Encrypted: i=1; AL+hErEigAbCedWDiXihWLvYRY8JolJDpd7Kyte7iNmMh2LL4lEJnBnMq0BMJb9WmfYc84W/ltWT5o8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGCWX8quDkGHw/lXyWV8PKDr9SfADCHfGD6IbcPT1VugcfSvlOK
	McZGVZJuivSU0JydQWkkTieLT5R3yAViVqnUAC+XBJcKGDZKrvG/YY8=
X-Gm-Gg: AZFdTZci8DGrdHt2UMRB98S7EthKwW5iapOPlPgQUDuFVmdCI3+Yzm+hgcY0X9L1b/t
	71nJLlBFBD0QGJFtqJP4lL00d71xweqQhKhGFYPWV+13Cmws1nPaJIrK2VTz6x5iTwmOvTcJUun
	EpBTjuFXcWUkCY3+6+fjuikFT1WLcProc1e0IINVwWEVYlAEO65T8D0H4gP/GWwst1wxxSRCkv+
	8JrI1GRaQrdJvYbX91AANee70HB2XSf2w4Xs/dKH+0Hq35yOvQJ2qRZVc8w344GDLZxV/3Ckmdp
	Oa8Ba0Tagv5xQr129KKajE+cdK1LvnSpQwlipzJfjR3XHpy0bnaMvcij34mwUkvZe13bzMr4TnS
	Z0K/ukfD3iBZZ64UBO7L/ig0utVxu/ikrC/iflkDrwAWbXEXWJL7/2B0ibKXXfDF3AfZKm2DtIl
	LKrEvP1FLg2qBUWjGyVeSjHhEtmtm8uZuLGbRknFC/mzMd/0IyhANMndp0pmq0vu34d3vnpdszx
	MwXfy6AuC92O+WthTgCDoD16Z+EsvabDZfSfn23ZJXNR4OJ5yOxHJcmjThehUeNVwSZiC0Ovv4E
	tYklmKOTMkqETVQAsRuhrZGy5AcVwl2cra+Z9w1YemyVX6fNbDkAcl58e6czrPk/YpbP2p17JT8
	0g30WcKTciOnTQw==
X-Received: by 2002:a05:6a20:958f:b0:3fa:6e4a:a31b with SMTP id adf61e73a8af0-428316d5a2cmr3754495637.51.1797439911050;
        Wed, 16 Dec 2026 08:51:51 -0800 (PST)
Received: from localhost.localdomain ([2406:3003:2002:639c:f436:49d7:b03e:eb57])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3daf90c99sm3229672a12.28.2026.12.16.08.51.47
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 16 Dec 2026 08:51:50 -0800 (PST)
From: Yige Jiang <yigejiang86@gmail.com>
To: Iyappan Subramanian <iyappan@os.amperecomputing.com>,
	Keyur Chudgar <keyur@os.amperecomputing.com>,
	Quan Nguyen <quan@os.amperecomputing.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Yige Jiang <yigejiang86@gmail.com>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH net] net: xgene: release the SFP/RXLOS GPIO on remove and probe failure
Date: Thu, 17 Dec 2026 00:51:44 +0800
Message-ID: <rc-900-20261201-vc-503-c0a8c5be4dd5@gmail.com>
X-Mailer: git-send-email 2.50.1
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

On XGMII ports with rxlos-gpios or sfp-gpios, xgene_enet_gpiod_get()
and the link work's xgene_enet_gpio_lookup() request the line with
gpiod_get(), but neither xgene_enet_remove() nor the probe error path
ever calls gpiod_put(). After an unbind, a module reload or a probe
failure past that point, the line stays requested and keeps a reference
on its gpio_device and on the GPIO provider module. The next probe can
no longer request it (-EBUSY), so the port silently loses the SFP
rx-loss check and reports the link from the MAC status register alone.
Root can trigger this with unbind/bind or a module reload, e.g. on APM
Mustang.

Put the descriptor, if one is held, before free_netdev() on the probe
error path and in xgene_enet_remove(). The link work cannot run at
either point: it is first scheduled from ndo_open and then re-arms
itself, and ndo_stop stops it with cancel_delayed_work_sync() before
unregister_netdev() returns.

Fixes: 27ecf87c8a9d ("drivers: net: xgene: Poll link status via GPIO")
Cc: stable@vger.kernel.org
Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
---
Compile-tested: arm64, GCC 14.2, W=1, CONFIG_NET_XGENE=m, CONFIG_ARCH_XGENE=y, CONFIG_GPIOLIB=y (object only, no new warnings).
Not runtime-tested.
The path runs when root unbinds/rebinds or reloads xgene-enet on an XGMII port with rxlos-gpios or sfp-gpios (in-tree: apm-mustang.dts), or when probe fails after the GPIO request (device data).
Found by our LLM-integrated static analysis tool under development.

 drivers/net/ethernet/apm/xgene/xgene_enet_main.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/net/ethernet/apm/xgene/xgene_enet_main.c b/drivers/net/ethernet/apm/xgene/xgene_enet_main.c
index 35ea9a024736..0e3be3a7d6e1 100644
--- a/drivers/net/ethernet/apm/xgene/xgene_enet_main.c
+++ b/drivers/net/ethernet/apm/xgene/xgene_enet_main.c
@@ -1674,6 +1674,12 @@ static void xgene_enet_gpiod_get(struct xgene_enet_pdata *pdata)
 		pdata->sfp_rdy = gpiod_get(dev, "sfp", GPIOD_IN);
 }
 
+static void xgene_enet_gpiod_put(struct xgene_enet_pdata *pdata)
+{
+	if (!IS_ERR_OR_NULL(pdata->sfp_rdy))
+		gpiod_put(pdata->sfp_rdy);
+}
+
 static int xgene_enet_get_resources(struct xgene_enet_pdata *pdata)
 {
 	struct platform_device *pdev;
@@ -2105,6 +2111,7 @@ static int xgene_enet_probe(struct platform_device *pdev)
 	else if (phy_interface_mode_is_rgmii(pdata->phy_mode))
 		xgene_enet_mdio_remove(pdata);
 err:
+	xgene_enet_gpiod_put(pdata);
 	free_netdev(ndev);
 	return ret;
 }
@@ -2130,6 +2137,7 @@ static void xgene_enet_remove(struct platform_device *pdev)
 	unregister_netdev(ndev);
 	xgene_enet_delete_desc_rings(pdata);
 	pdata->port_ops->shutdown(pdata);
+	xgene_enet_gpiod_put(pdata);
 	free_netdev(ndev);
 }
 

base-commit: 253f86660c1f882fbf554db5eaa34bc5d66dc7e8
