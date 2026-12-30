Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=87.248.110.84
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798591365;
	b=tt7ewY0a/Gqb46QMED6qquIvlZfEOPD6Hyqng02vteaqqlBMzK23PimluAqnXLu0i0Pj
	 qI9fh/P4Ysso8lWUenDbztyDoxvqGntczNWIbGKWjfylEu+kIp2LEozWq6c2s4SJdF/4u
	 KMKCf2zQbqRVfsqQjVp4/zGf8RCXjxO63NPh7ERZsJKu1UyNvWYq1nZL7ARVm3V9Mgu41
	 2G3H6oYuysLmMRRBTO7k7zCQHQMA36yko1wEOfX15yMflNJ0kuM/NB33jMQOr+xvaoOf1
	 WsqEZYD6nEDl+C1bQ7WtdFHyqMzJeTE2KRZtzP37s1+14E05qXd5jzh1yLDcfBSj0iQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798591365;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:References;
	bh=Q6buijIK8qr6g9CEd46UQV6NzpvEbKrEL66DafGURNA=;
	b=SmoR+yBT+7zOqxju2u8AOJTU4aEsmFJ1YaSOsVLikaMbyjBx5vfI/F0BhPQLO+WLzuzJ
	 pXamof7jUf0C1VC7UANg/7yd78q6c1WqD/OytQSdnSvDWs9cj6jISviVs+IADMTmt/6aP
	 yzPbbXIsyrR+MGJT63Zekc9DMbhKjhQFcZ8iTJNpVy/nGMgQrIQVWcI8X+/W9s8++8lyV
	 dDlgriaVAdomlNUNDv2miYAHNJbsqom5sL7X4aDMe3LsC/KlzbowBYCtUtSDqZJTw/G6X
	 wFmoleST0W1xQ6b7FdErhel0CShUjKd33Hm+RaYq6XepC0wAgOtuXe1zZY9/uLk2ZhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yahoo.co.uk;
	spf=pass smtp.mailfrom=yahoo.co.uk;
	dkim=pass header.d=yahoo.co.uk header.i=@yahoo.co.uk header.a=rsa-sha256 header.s=s2048 header.b=ZlWxJT4Z;
	arc=none smtp.remote-ip=87.248.110.84
Received: from sonic302-21.consmr.mail.ir2.yahoo.com (sonic302-21.consmr.mail.ir2.yahoo.com [87.248.110.84])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A571F606A31F
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 00:42:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A571F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=yahoo.co.uk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yahoo.co.uk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=yahoo.co.uk header.i=@yahoo.co.uk header.a=rsa-sha256 header.s=s2048 header.b=ZlWxJT4Z
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.co.uk; s=s2048;
 t=1798591361; bh=Q6buijIK8qr6g9CEd46UQV6NzpvEbKrEL66DafGURNA=;
 h=From:To:Cc:Subject:Date:References:From:Subject:Reply-To:Content-Type; b=Zl
 WxJT4Z/qMCs7gvLgtSp40EiupcDPD5BYC1HnbZm7x4AKKykdQRizEF74/27r32nzOUB0U4jycnW9W
 qWja0o4kzVjNpqufzba+6ju4biLyWq3A54Se5I22Ac6sPc9MYYdbEB/RQSYAmJ+01t/nxM7OimrC6
 0HH9biK6uQ51V2X6GHXwOjWJEpSJFmrDeK+ptqY2XKsmRra6kLv1zuuELewv9yfGzDBa792R/C6hF
 OsDD/ezrkj0js3rurg6dOQ1vVajDKHDYwimb1fMZIoWv2SK7E0XewOTZJRnHOhyNPPjxgDEPtZJgM
 /98geUwZBUpHu6d3aUgZvoMqgHZKgHjg==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1798591361; bh=bPpw6P9/lRW4sRmRbiwYAsD9hqTVs86ksOCNoxMJ6LX=;
 h=X-Sonic-MF:From:To:Subject:Date:From:Subject; b=fdC+2/2Wphv1y/0hyNo3KEwYj4T
 YvvVYVS3hmylA7hnOOlA9OoREVQxy0IYxZKYyzu5VqMTFJE0zLIYIDFxuhokiWW2ZBE8B2SMyLXW/
 vaXsm/4srlZx36AG1PSTJE4Z4vnQyDJEiugVZZ5NHRU/8a5ylZ3ij6kxpYM9RyexVdPHq7fdPiTa8
 PJwxMFINu+ZgF1pxc8qjDlUreiEaOy5rNul4iRg/t6iRgRb5pwlSdWx75A07WPLn05aP86zekyh6W
 iHSYPr1/G72YYcY2x9vCwfGdxIhTJ8dZ8cGt9//LQpgqcpBQqO7YVLfALK2Bne79ffC0Sm3V0qp9b
 /2DCqKw==
X-YMail-OSG: a_xkxX4VM1kX9eIqfY63O9_sJpdVs4mhar4DsTGRg0vuhW33FKkTjT9XC9BY8WU
 Y6yrf8Q7HBPXJ94hb7SoHbcdo22tOwPkANc.h4tYpYeQImM7q5qiqwlEvXWk_7t3LJf5SqFwCLlJ
 bNk5XXAx.woxA6fUxIWIBUQVnG5tIfGp7w2zvbcL5pbLQ7RGhyueQctf2.VeFOmtzN9BmRGjTCbA
 0FHWM0ny2rzjzq8igrKwazm0s9dZiV0EV9Aho7FPfy0uLbRGrih3qdHSN_E2RyKp1pC7N1aeBtNN
 i8bFOE.JP1WPs2Jf38L7MsxgypOrE6oz61VSiiLdS8m_I9NYcyxUxc90_vq5HRH7sOltf1dpa2QX
 qQjaYvwM2FYD1YA9Ey_DZ6So19GSx0oYlQZ2.lNQvDEr2MTXx0RUf6.2Nv3x3n0850wTeBXjMyOd
 PK03WjzcrE6RBAFT4zZdFCzvbd24xSDyH6iLBmJCvGOEyB6Vogk0h6Mes6_dBvue9RBq5M9p9_f9
 SfE6xD78G6PHuH3Wf9GI9uCpGV4jISyeah7.tcDUFEdvdQiSbVoNDmmuMUY8AEkf0U1gH5nsyyHu
 Ynvpl7kgj2kxkGNasq8LkegfyV7uTYPepvxNZ0S28B.RP2i27SjTh0niA4oTfe8DxYYzfR4TgL0n
 6993lpGwFGSk0alMDxQQpDyj3ZGJ1pwHNaPfTUn.dS7uAt4VU.ZSbCWUWsnDPZEwwd.dqKcEgeic
 xclkwKoDC7uBJLpXshvJmTBfH7XJx_DPD.9uFon_DpXJldXrgMWOblvL81s8OCnzzsJHYXwqJ89f
 FC6wj6MRUjOZZk7LE5Yt79.NfOs5fxElY_zLatVGjoLF5kYZfP9FqNHpDm1RnhlGzZ9aXCUs1p3j
 hATlqPKw.OLH0pGuqNxIpBEAeWf0FqQFdxfu66M.2peiY6h9xX132S_HJ2S8_NdKNsJ48t3TZFNl
 KbUQw.oDOCIwbeT_fm9w7G9M.af9MDwXm978qRWF1OhEPcD5tKtcjzvqEO_rXeZhxHt8ew06W68V
 mTrXj5cc6skjuz4k5P0wcXANZFyvwr5k5hT3a5FO6Zti8XI40RDktyaq63qOef1vIob__QaT5rI4
 _EwTEt1E33.afOn1xv8cPk54_ylAkDi.n6feFveRNpDIPc9s2AxQLTRmxG8CHX2EazplwzrHG6Y0
 oBIEnLOW099_UqWGfzvXQi7BNn96TtlafTIVh2RFyZMz5UAj4LoJkcxLXpCRTWZ4xL6fQgTfQr6o
 HURqUdMIAWPSP056YmZCua1GzTsbm1xq9wsUUIXszArxh1tWq2krRNG3YyeaaCUcKFQN8ntRr66H
 MlFNUfIi9gl4DszaFDRPIpnH4IZ_laxM0_2piA0usHelrivX0umEdb0lnZj2g8xnXizqQJ2RTHCf
 m7QDQL3iJQH59p4hWDokGIOzRUTDBuHG1vD0kUW5QJZfS8cpvu806QQmCo0sz_Z_GirLM4_O.N85
 __zxt25wdms9x6glu3n89utNKU4y6SDtRpFeCmN4TJj.w39qwTcXaH4iLDCDA50r5sxjeY06N6uA
 rJcwLy3uMMsR9B3HrEiPitVLgbv8PtF8TkRMQfX4skayIM_NqVpywcoE6ocybdY5pJg2pzbqyDFR
 2ViUChwc4lEazYYz2rIL_PdtyLfSghuWpHY2X02SXNZoLBlnw2GVcBsvBmTn.TY.WKD1XUF11KQv
 XOaJJBtbA7jIkLRnRM9v9Z92lfbG..1q3_uvVgQw950gRT5MARC0XZclWsP80bfyIgyJf0WbECPy
 aDX7cQdSY9JXIG.E4AiJ7f1HJyVPAjATrhxoc3.hVGk_T1eRV7C_pNNBV1KEPJVGUMI5sZVDoEof
 8uBWzxCgMzjjAOyPXf1usQKGaiotxAMbjJm8lM2imtvFtsSrnDFVn4dY0MsYTuntJHQ8yRRNjssP
 lJsDej5hvqRVyok6LujfGqtknKQ8qmKhgMtSQcWTQTWFjK7IP0MbjvnFFgsZkWNZuZLxnB6z39a7
 IlRl61YUpaIkYlSnQ9Z_eWa3fovhSLSPV0fmKL88WSh8DedN5Rr.pkz5OJu_olvR3IGIfKydGdtj
 C9QiGg_p3uoHYxj6SX2U4wiGjOZl8yvuwYAcEsFnleEPIeEqRVKOtfmPT6G73lyOg9XeyEp8hKdr
 weVp6KkH2y8ABlZbxRPqaOONS2FsM5fb1FjbmHryNqHFVORnfTO0to.Afiirge22lFQBVDCYTlmr
 03ozNv7W5F7LfeMZ4gArbAnhzO9zpKD_L2L5qceTh5SnwBqot8kKvwD39W2Ywdtf_6L_oupBxNTm
 igr.wlkpkKrAd7YyqbchfDUS3RiAbOg--
X-Sonic-MF: <robbie_cox@yahoo.co.uk>
X-Sonic-ID: 50b14713-38ed-4e53-84da-ede5d83d6c81
Received: from sonic.gate.mail.ne1.yahoo.com by sonic302.consmr.mail.ir2.yahoo.com with HTTP; Wed, 30 Dec 2026 00:42:41 +0000
Received: by hermes--production-ir2-7c4859dc89-7fxqz (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID ab57241bf4a095f027f9ef947d3bc0dd;
          Wed, 30 Dec 2026 00:42:38 +0000 (UTC)
From: Rob Cox <robbie_cox@yahoo.co.uk>
To: Heiner Kallweit <hkallweit1@gmail.com>,
	nic_swsd@realtek.com,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Javen Xu <javen_xu@realsil.com.cn>,
	netdev@vger.kernel.org,
	Rob Cox <robbie_cox@yahoo.co.uk>,
	stable@vger.kernel.org
Subject: [PATCH net] r8169: advertise 1000/Half again to fix RTL8168b/8111b
Date: Wed, 30 Dec 2026 00:42:33 +0000
Message-ID: <20261230004233.90095-1-robbie_cox@yahoo.co.uk>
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
References: <20261230004233.90095-1-robbie_cox.ref@yahoo.co.uk>

Since the conversion to phylink, RTL8168b/8111b (XID 380) links up but
receives nothing. The MAC counts incoming frames as alignment errors
(2395 of them within a few minutes, and no good packets) and PHYstatus
shows a link without a speed. Taking the interface down and up doesn't
help. 7.3.11 works on the same hardware and cable.

The driver now only lists MAC_1000FD for these chips, so phylink removes
1000/Half from the advertisement and MII_CTRL1000 changes from 0x0300 to
0x0200. The integrated RTL8211B PHY doesn't work like that. The same
problem was seen in 2019 and fixed by commit 66058b1ca565 ("Revert
("r8169: remove 1000/Half from supported modes")").

Use MAC_1000 for the chips before RTL8125, so they advertise what they
did before the conversion.

Tested on RTL8168b/8111b with 7.4. Not tested on other chips.

An AI assistant (Claude) compared the two kernels' source and register
dumps, found the cause and wrote the change and this text. I ran the
tests on my own hardware.

Fixes: 8a3c76523e44 ("r8169: add support for phylink")
Cc: stable@vger.kernel.org
Signed-off-by: Rob Cox <robbie_cox@yahoo.co.uk>
---
 drivers/net/ethernet/realtek/r8169_main.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/realtek/r8169_main.c b/drivers/net/ethernet/realtek/r8169_main.c
index d68c4c933..94cc225b7 100644
--- a/drivers/net/ethernet/realtek/r8169_main.c
+++ b/drivers/net/ethernet/realtek/r8169_main.c
@@ -6649,8 +6649,11 @@ static int rtl_init_phylink(struct rtl8169_private *tp)
 			tp->phylink_config.mac_capabilities |= MAC_1000FD |
 							       MAC_2500FD;
 		else
+			/* The PHY in RTL8168b/8111b (RTL8211B) links at 1000/Full
+			 * but passes no data unless 1000/Half is advertised too.
+			 */
 			if (tp->supports_gmii)
-				tp->phylink_config.mac_capabilities |= MAC_1000FD;
+				tp->phylink_config.mac_capabilities |= MAC_1000;
 
 		if (tp->mac_version < RTL_GIGA_MAC_VER_61)
 			phy_mode = tp->supports_gmii ? PHY_INTERFACE_MODE_GMII :
-- 
2.50.1 (Apple Git-155)

