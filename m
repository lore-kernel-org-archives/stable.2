Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797779779;
	b=J8ZD4opZToJv5I+I6O9LFNzb83MUrM0oLdCHfkw9Xq/UTMYaaMOPgoM7mw1Q9l/U6jIU
	 8RkFP4PQQAxslOUe2BR+Bmp2eryislaChzO61HDCoGA4203pYxpPEHF9uUA9zxmd6nrxf
	 mH7+nZzJtdVI+860BSEEHYfJnwNb3xHYM1NjeHnU30fRzihqw0VdDUb4tHOXdz6F0pSBy
	 r+gOxudN6UndQEU+uPxfl6iSolfG0E1jbE0sEhtbh1cwx+FYJmW4LAtjL7wCaAwXPipRR
	 8C6E9rKYriEGzssE62hvdBLm1wBkScN9X+ey9CBBP35OP0uIv9mjzwcn/CakXthYHEg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797779779;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Vqm6kDq6SLnWsSXCALjlpHMEGWdLueHGFZDMxMHGmNo=;
	b=oZxEC6WEOx6NFpaqfqUvaUSExv0iwGQ4eVBKITNyvoIMAasYExYX/ZSNQLNUVrisww1T
	 YqmPdFZF45JFvxelrkiwuZIx1NRn1EMkDSs7EovMF1RYattsjWmPGq43JohfODbhgkx8z
	 UPVRA4HmZOAp72UGvIkRSv+cKn/xIBhA/xWgE9YbYOciP5AxN1DhqIULgCSwfBplht4SM
	 kWvruA3JSVoE0g1q++wH5QAcvImDQVkYJyKRofu2sNUuT/okqckfNuB3YkbUaEKh0/NaD
	 GPkQLpcuKSa4n9ZyLR6AzEHzjcand/28Aq+uZvYaKDHn7oVBa9XT7Hbo/xs1kjh0hrQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fVGom+U5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39BFE606A33B;
	Sun, 20 Dec 2026 15:16:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fVGom+U5
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797779778;
	b=QbScoCHRI4nyE5dQ5x8X4iLpr0dmeg2aTqurUaKvtFe3ZVGm8aA87wDeIrejDyer3kH5
	 T5q0UULVF0YtQ+37+X6MqvGkna2moVODWgA/yOZSu1NiVZy3WDVpuYH4OupY7hUH01SYd
	 G3vsXDpX4eV8Iwoga6uKIr5ldeoCWq4DGH03UDHwWsV7kEay5y3+FcG+rzb/6VnuXgsDo
	 hWjswKoP5smve+sLh9+ZXyO39pSHycuZxCVOJr2QXiMysbVXJajmOa2yvUzV1RbfevEgd
	 DyBqgrkOfIgWOhv6OJfWqlRD5c9iGkv+Uw1cwg16IKuB9UJkGwJVsLV17Fv32PRmvXA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797779778;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Vqm6kDq6SLnWsSXCALjlpHMEGWdLueHGFZDMxMHGmNo=;
	b=j3vlsHJmea5/P7EIBHik04GmaEdZQ4MkbsM0Xut5W3fjjKIMCzxAV7bXZhv2jUiZnZT2
	 lmWOBoxuhKwYnYGT7AJF8ryt986FIVHHUrV94Dn73N0qpkbH+r8/PPkN7m3t3QnTSDE5m
	 Hr3lvX1kgWBQuOapIhSD/t+Iq6GhzPPL+NnRRt1HBSArP3dcw0P+/SGfegU03WVHi02xw
	 Kf1BxeCsPLGi1U3VVVasfAM5NUkMBkvN2o6RTYnmu2B5y2DEgOEnMbLr7M4JcHQbzSDja
	 UagmXgutMWEPuwsugJAxk33nIM3Ji8UiYwl9vEWa992LQO/GI8i+EqpVXdS99PmvTqw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3CBA81F000DB;
	Sun, 20 Dec 2026 15:16:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797779778;
	bh=Vqm6kDq6SLnWsSXCALjlpHMEGWdLueHGFZDMxMHGmNo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=fVGom+U5CzSh5mqhkdF+ldw6HuY6Yr03xRjFIjsQQYDma7t69FDN+kRLeuJ2Gq2cM
	 chnBJ1ED65T41lnLrNxufz3zoOxmj4klVvkl91ah4FD5XxOHMd0FJaq+UbiZILAuv/
	 do6xeY4TXHAkD1f1/F7I8IeNivO0eaBINMLBqPV4TmA6aKMDbVgdNlSfVmY4eotXIX
	 iVLLlQ3chvsA45fuX90z75fQKWeS5IEDqQniYYdJyvs1dPZf5QtltEgYACNvBWPx6T
	 SOoD9luc8OriKq+F+RnAcYLLoeWa1cHinzNaOnkYh4m/QbuXHQFhvw4SkOEs1Eh9xG
	 9AKEIf05vGhFA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id BDBB955D36;
	Sun, 20 Dec 2026 15:16:17 +0000 (UTC)
From: Willie Wiholm via B4 Relay <devnull+willie.wiholm.tritechsolutions.se@kernel.org>
Date: Sun, 20 Dec 2026 16:16:17 +0100
Subject: [PATCH net v2 2/2] net: phy: dp83867: clear latched WoL interrupt
 before suspend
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
Message-Id: <20261220-wol-net-v2-2-d8cf66d9a264@tritechsolutions.se>
References: <20261220-wol-net-v2-0-d8cf66d9a264@tritechsolutions.se>
In-Reply-To: <20261220-wol-net-v2-0-d8cf66d9a264@tritechsolutions.se>
To: Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit <hkallweit1@gmail.com>, 
 Russell King <linux@armlinux.org.uk>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Thomas Haemmerle <thomas.haemmerle@wolfvision.net>
Cc: netdev@vger.kernel.org, 
 Willie Wiholm <willie.wiholm@tritechsolutions.se>, stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797779776; l=2183;
 i=willie.wiholm@tritechsolutions.se; s=20261220;
 h=from:subject:message-id;
 bh=OTu68TuDMbFEnIoadSFdiWgIpDYzTT9DBuTGVclx374=;
 b=JSTaL44jIAtp5xNks4MC0M1xlc66zYoyFtwUnWKO2Uf+jT/cuDou41zWccrhymKsKBSIY9gun
 pYJIMi6+c5RC7RNUVVl4mivqAS0oXlewNJU2THCSy+1jTUJnoBxK6zz
X-Developer-Key: i=willie.wiholm@tritechsolutions.se; a=ed25519;
 pk=OoqT88/xZubgWQDfn2dJ4QEfhHib/3AqEa5wiQs8a9c=
X-Endpoint-Received: by B4 Relay for
 willie.wiholm@tritechsolutions.se/20261220 with auth_id=1939
X-Original-From: Willie Wiholm <willie.wiholm@tritechsolutions.se>
Reply-To: willie.wiholm@tritechsolutions.se
Content-Transfer-Encoding: 7bit

From: Willie Wiholm <willie.wiholm@tritechsolutions.se>

WOL_INT in ISR is latched until ISR is read. When the PHY has no IRQ,
nothing reads ISR, so a magic packet received while the system is
running leaves the WoL interrupt pending and INT/PWDN_N asserted. The
next suspend then does not wake up on a magic packet, as the pin is
already active.

With WoL enabled, phy_suspend() does not call the driver's suspend
callback, so the driver has no chance to clear the interrupt. Set
PHY_ALWAYS_CALL_SUSPEND and, when WoL is enabled, only read ISR in
dp83867_suspend(). ISR is only read when the PHY has no IRQ, so that
pending interrupts are not lost when it has one. Without WoL the
behaviour is unchanged.

bcm54xx_suspend() acknowledges the WoL interrupt before suspend in the
same way.

Fixes: caabee5b53f5 ("net: phy: dp83867: support Wake on LAN")
Cc: stable@vger.kernel.org
Signed-off-by: Willie Wiholm <willie.wiholm@tritechsolutions.se>
---
 drivers/net/phy/dp83867.c | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/drivers/net/phy/dp83867.c b/drivers/net/phy/dp83867.c
index e3617f01b5d9..d997e10cd5ef 100644
--- a/drivers/net/phy/dp83867.c
+++ b/drivers/net/phy/dp83867.c
@@ -712,6 +712,22 @@ static int dp83867_of_init(struct phy_device *phydev)
 
 static int dp83867_suspend(struct phy_device *phydev)
 {
+	int ret;
+
+	/* The PHY must stay powered up for WoL. Without a PHY IRQ nothing
+	 * reads ISR, so a WoL event latched while the system was running
+	 * keeps INT/PWDN_N asserted and the next magic packet does not
+	 * wake the system. Clear it before suspend.
+	 */
+	if (phydev->wol_enabled) {
+		if (!phy_interrupt_is_valid(phydev)) {
+			ret = phy_read(phydev, MII_DP83867_ISR);
+			if (ret < 0)
+				return ret;
+		}
+		return 0;
+	}
+
 	/* Disable PHY Interrupts */
 	if (phy_interrupt_is_valid(phydev)) {
 		phydev->interrupts = PHY_INTERRUPT_DISABLED;
@@ -1274,6 +1290,7 @@ static struct phy_driver dp83867_driver[] = {
 		.phy_id_mask	= 0xfffffff0,
 		.name		= "TI DP83867",
 		/* PHY_GBIT_FEATURES */
+		.flags		= PHY_ALWAYS_CALL_SUSPEND,
 
 		.probe          = dp83867_probe,
 		.config_init	= dp83867_config_init,

-- 
2.43.0


