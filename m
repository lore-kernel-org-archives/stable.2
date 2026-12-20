Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797779778;
	b=eWXefJ8NC4Bv6YU7Yhtod0IGMAzn7rIWrJj3Yhnyj6fs63tVJvP//H2eREt4rh/UvJeb
	 j9SKJDLtCJ/9h5efpqTphtZLL2oCeGnIKpDkJaEaZR2e+kiPV68Q9DLbnYW4OPpuJMnM2
	 x5xIN8HTw1jO7yeBkr7nPvi9kYwWaSDdHvK8dLZYbXHLnALR7vaPCr2oTATCBgisrTFbV
	 ADTOjrLdaY/YbJm24+bB3j6Ms/ooIC9yu3BLwgiCtABG8r2G8qorCrLQFszylPl7KqSeg
	 rlmJqFlFU4qpdkcClcG9PUlYAgnfHrNHIBWGq8lddI0hn+xckTNcQmYiAjQ9YiXvGzg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797779778;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=oH95esIlVAY1btOFQI3/FDK8yF3SFAy93tWQcku0JF4=;
	b=v2+3kQqbu2JWdisA+ifkWbWDoRHX9Fow2uFSIlGiCG3pb4I5llABZN6itYSvk/Yew/2Z
	 FW+ypGSfXfNCzO5nJaPaV8q1rHLFvHkYFtZweFKz8oA0jlx7fxToctwA0umpfv9PQ9fgS
	 WMF965YpeRUTCXk0fTlWs2lnti0EArncxe4ejnjggaO2ocIkYWa09881BmWfybDmnvHZu
	 auWcyWXEX7K/Y2YHBy7wFeX8zgJWHzcunK0FdJmo1vqUat15BWisex1nYY8FSAtXNJFsg
	 LfqyJcukwrQOSJuZYoidmRJD3cZWafUFPZDuBPWmu3bE6YAC72yioKmwHIDFDc9BjFw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="j/hCNDI0";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B4AF606A325;
	Sun, 20 Dec 2026 15:16:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j/hCNDI0
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797779778;
	b=eIyMiMwbFj7q+XfioAzFtb9XlXHnR/pcWUfeD8l+SP65xrQG0yt3m+wLrhTSFi05Spxz
	 hQKqOmbb9QZevaLPW0kEZCUnm4qcKJv4lA1OfBL8Ndc3kVbzsLcJ3A2alBFs19+7koWSe
	 VxNdz9Jza94vWT2f70qpYAVLJEwF9ItVp8OfDwt8EtfqHKyvsjcwT2w3iRupGQz6oU4mE
	 +myNtXZmWG8f89Ji8OFE94zKfA8dRunzcNjDb1OxCefltsC4cirSRsVY2MWHiMGnrtMmx
	 VEEsXJowOto1cTGe7tJij9RyRq8F9+hyNM1+LRne4L+aGII907OHlYKHolJkFsDW5Hw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797779778;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=oH95esIlVAY1btOFQI3/FDK8yF3SFAy93tWQcku0JF4=;
	b=U+Xcl2GkpAz7+u5Lj9UZco/7zXcFF0gpSHStFcCRVFiqosxFiJFmk5XYsFathj1oMadh
	 qEtlcqzKN2SdKVVCNbt/izRFGNKdArat6MZIbpCjn7VTLwZEBWdK97wtx6jg7uxTV/p2h
	 2OG9zAn9Qrjem0KMlxIXUt5QxmuM7PP3Eis8enG6JGTDv+jtuZtV3+57dCKp/GEdoi0c9
	 fnSRL+mEMoU8y/uuCBjWnlcCqa5um+F2XD331DhvOl1FJeokyoeMH4/+IPx31EzaqXBK9
	 4ktCXqDp5KCIj50yQxj74utuiEzzFXvQnumgEF+4hnlKQnU4/tho+jjnDSCeA3UvaMw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 047101F000DA;
	Sun, 20 Dec 2026 15:16:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797779778;
	bh=oH95esIlVAY1btOFQI3/FDK8yF3SFAy93tWQcku0JF4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=j/hCNDI0SO4uEeUStgIMzEAJyAvUO4go7BpTBoadKSSqByOWMHULGrqiH3zJnfZUM
	 DLIxc7uB0YKid8Zw/rwwNlozzZ864Pnnyu2LsFz/McGKfONVOvoVhJSoQ3YssRhPKG
	 INhxuN8W4nIHAzPHzMs/kXzskWJDMLRxJwgJ8TW3WqeG5VDzPbvjMiikfbiEdZgFN+
	 hJpH2SZyfV5+4d67L4QCIHCA0GleMWt3xV1o8Xmzpgm0L5vKqsB9K6VDyH+0Ig3I8S
	 U0JV9oyMMbZFRYno9hMXfDZ3inp74y0sEUxplxkdA/iXDVIwdQrny06RpCQGLfaUos
	 U9Uyk/jQYB8VA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 85A6355D2F;
	Sun, 20 Dec 2026 15:16:17 +0000 (UTC)
From: Willie Wiholm via B4 Relay <devnull+willie.wiholm.tritechsolutions.se@kernel.org>
Date: Sun, 20 Dec 2026 16:16:16 +0100
Subject: [PATCH net v2 1/2] net: phy: dp83867: set INT_OE when enabling
 Wake-on-LAN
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
Message-Id: <20261220-wol-net-v2-1-d8cf66d9a264@tritechsolutions.se>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797779776; l=2238;
 i=willie.wiholm@tritechsolutions.se; s=20261220;
 h=from:subject:message-id;
 bh=B87NcVtP8Gbvppa+UGSk6FssaUMl/qL287zqyqf5hJM=;
 b=Ti658ZxEt01CMUdf1qI1NNn5gO85rFs4b1Po+xfFaLEA1bc0x6GDff7aFrCM4C2egMsE5QJ0w
 GwYJU2YdcmJDuhrL9OPf4wSKNSgDK+HKDOJ2q58vx21pND74hl5xrXT
X-Developer-Key: i=willie.wiholm@tritechsolutions.se; a=ed25519;
 pk=OoqT88/xZubgWQDfn2dJ4QEfhHib/3AqEa5wiQs8a9c=
X-Endpoint-Received: by B4 Relay for
 willie.wiholm@tritechsolutions.se/20261220 with auth_id=1939
X-Original-From: Willie Wiholm <willie.wiholm@tritechsolutions.se>
Reply-To: willie.wiholm@tritechsolutions.se
Content-Transfer-Encoding: 7bit

From: Willie Wiholm <willie.wiholm@tritechsolutions.se>

dp83867_set_wol() enables the WoL interrupt in MICR, so a detected
magic packet is signalled on the INT/PWDN_N pin. That pin is only an
interrupt output when CFG3.INT_OE is set, and dp83867_config_init()
sets INT_OE only when the PHY has a valid IRQ. Otherwise the pin stays
a power-down input and the WoL event never leaves the PHY.

This happens on Intel Elkhart Lake boards with dwmac-intel, where the
PHY is polled (no PHY IRQ in Linux) and INT/PWDN_N is wired to the MAC,
which raises PME to wake the system.

The firmware on such a board (congatec conga-SA7) sets INT_OE, but the
global soft reset in dp83867_phy_reset() clears it on every attach. As
a result the first suspend after boot or after a link down/up never
wakes up. Later suspends do wake, because the firmware sets INT_OE
again on S3 resume, which makes the bug look intermittent.

Set INT_OE when WoL is enabled. When WoL is disabled, clear it again
if the PHY has no IRQ, restoring the reset default. PHYs with a valid
IRQ already have INT_OE set, so nothing changes for them.

Fixes: caabee5b53f5 ("net: phy: dp83867: support Wake on LAN")
Cc: stable@vger.kernel.org
Signed-off-by: Willie Wiholm <willie.wiholm@tritechsolutions.se>
---
 drivers/net/phy/dp83867.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/net/phy/dp83867.c b/drivers/net/phy/dp83867.c
index b4b4931c6f8c..e3617f01b5d9 100644
--- a/drivers/net/phy/dp83867.c
+++ b/drivers/net/phy/dp83867.c
@@ -233,6 +233,8 @@ static int dp83867_set_wol(struct phy_device *phydev,
 			    WAKE_BCAST)) {
 		val_rxcfg |= DP83867_WOL_ENH_MAC;
 		val_micr |= MII_DP83867_MICR_WOL_INT_EN;
+		/* WoL is signalled on INT/PWDN_N which must be an output */
+		phy_set_bits(phydev, DP83867_CFG3, DP83867_CFG3_INT_OE);
 
 		if (wol->wolopts & WAKE_MAGIC) {
 			mac = (const u8 *)ndev->dev_addr;
@@ -277,6 +279,8 @@ static int dp83867_set_wol(struct phy_device *phydev,
 	} else {
 		val_rxcfg &= ~DP83867_WOL_ENH_MAC;
 		val_micr &= ~MII_DP83867_MICR_WOL_INT_EN;
+		if (!phy_interrupt_is_valid(phydev))
+			phy_clear_bits(phydev, DP83867_CFG3, DP83867_CFG3_INT_OE);
 	}
 
 	phy_write_mmd(phydev, DP83867_DEVADDR, DP83867_RXFCFG, val_rxcfg);

-- 
2.43.0


