Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=77.238.177.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798677801;
	b=d+RxOd5oqsEQgexM3oyMIRGVwYtEm1bZiUbY/L/6srjnCIFkMHNO36iShPhvf4WTrxDl
	 c0yW94YkOxnagHmOXstmNnM43zBwtC7MPQQev/UkpJ2l0LSKcXVMh/K5ZQSOXCObcDmT9
	 0irEO+eHhuHbyabGSpfEg13rIgbdkA5oVYUo/HYys0bXEmFPtSC1lM1Y/Ua6DdB4UuKIH
	 dqhyy86OclBQDUsDZ6mYUxjidS7GonaFDLYxMeMZfVwUqXNJUBqVDvEWxD/5oCmCFFkg+
	 VHOd5tXFUh4FMrkv8p1Q3dvbR8xnUbJpOJHrXHv/SyRijDOvXi/jg1mVJib7pTvJWbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798677801;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:References;
	bh=MmvJFs5InUPLN7/RJEn5jDfq00eKXW6aZBKtBDoNWrM=;
	b=I4AH9+CWbYbctKESRJi+u4BgWf3ADB2kuJmFg04t+kLjUxuC+Q13e+1rv1Pu6W1keNGd
	 X5dvIHHlxRHxwWIuCWbSEFrkZtmVuVyO7aJLrulWjLNt8yvZlvRh5YdlTDhaUCf5E0IUV
	 ztqzPcvOfkbpPcmILdoPYiYGarF4aXTLh0w77+O6BiqWL76GY9Sy9m264YF9phq/a8XTr
	 rip7cTaNDKC5iK5dH1BCeY8TcqkrhkYcQpnI08Qc+Uj87cYRKsv/3lu1F+XH71qGa7Y1r
	 wM8mpJCqrHJJGb/jFHpGl2Pg14qnj4ZqnuYhhIHOJCTKzR7TsqWzWoEaV8NaaQK0zsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yahoo.co.uk;
	spf=pass smtp.mailfrom=yahoo.co.uk;
	dkim=pass header.d=yahoo.co.uk header.i=@yahoo.co.uk header.a=rsa-sha256 header.s=s2048 header.b=Tn2nSXCV;
	arc=none smtp.remote-ip=77.238.177.33
Received: from sonic310-12.consmr.mail.ir2.yahoo.com (sonic310-12.consmr.mail.ir2.yahoo.com [77.238.177.33])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A16A6606A683
	for <stable@vger.kernel.org>; Thu, 31 Dec 2026 00:43:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A16A6606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=yahoo.co.uk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yahoo.co.uk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=yahoo.co.uk header.i=@yahoo.co.uk header.a=rsa-sha256 header.s=s2048 header.b=Tn2nSXCV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.co.uk; s=s2048;
 t=1798677797; bh=MmvJFs5InUPLN7/RJEn5jDfq00eKXW6aZBKtBDoNWrM=;
 h=From:To:Cc:Subject:Date:References:From:Subject:Reply-To:Content-Type; b=Tn
 2nSXCV0pIKTz/Z14aBsB4eWKjjmfjeUv7qQnFow90ZEthYbROQXxtpD3rQust1zF4TnliSFozP9ln
 +o5i60Cuh/dft41v49+SoIOjUFlWhii0cukfV8gwdbsnHrNgqznHeJsUeJPMvBjPvZlO5UMbp5hB6
 LPAaw9yyCJ3XKUPqc78HVVb2GrRxoo0AW4+UvntQMY+l7xQtf3jvgndKQ/lPkQMkYuU3ZEHHtoT7x
 BuPak+Dfxhp2aDQJFokkxt32BxBQey8oVaGj9/KwU9kFY/fL+g7vaLTSTTl5I4ZSzi0GwjSGFvrg+
 Hwr/oLuhlz3wRGLj7z6cVIQKpEN7pYzQ==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1798677797; bh=HyrWOvwaQeysLJdrB4Ii+67FWXw87TWMazju7oGH5E7=;
 h=X-Sonic-MF:From:To:Subject:Date:From:Subject; b=GzCpjLUP2jaOFsTUveP9d2I+JhK
 rJazEfFB/rHkPk+x9e0pZYmb92xBof42pxfOa+kQPosYUnfr0fih48R7A4HS5dUVM2PLkQMabRQmK
 X3q18+nxb65TmoOr2wdVwocwYo1Jq6+pNR/A6v/+roNxQ1MFeUgaAijtlQY4FgIwZY/X+mWwLdUQF
 eYc/eCuwXT9JzlTerdnPrcyYufIqx3m3IL+itWckAuY8j8tdrGrb5kQGFDLdVliD2U+ngCVbhwI+E
 mDtGU9x4i+lIai2NruIjUcqiipmlp5O5pzwiUfhcr35m8omXYdnU0FCoDSkrsQb8m9np3ZsbF4DzO
 KQLIgSA==
X-YMail-OSG: 6LtqkjQVM1kOB9IpZW5v_f.f00Cr1y2V84ver7ypsqdctxB43DxS.1kqGiAmpM4
 j_GaqYdyVAnvxFp8GXdFh3Tgj_MTxLTyszAbYiaUQbEw890rLEXl5QEasjOs0ecoiNLsSBhzKFD4
 rG0e435tZ31NlcwNMwsbwtvu0C6Rxd2cVVCS2B_GyIg.36kBcCHmvkXHLN7aoMypCpmKwAymXcWc
 IaHmpY_OV3D5TUFlkxekAXfBqqhy4RgvWipOwmyOMU2SAiDgKw_03GWZK1LuvMwEWeMXa79AFBGC
 oEYCnsKl_S6khOzR0Fo4m__S3FcfSC.yh6j7MGQWvRhzHVHi4OXAbRZk1L2Z3zWHawY408AXWGmQ
 3S_ajQGwYBC8dk93WHPI5Q0uo9x5riQSbWq_O8mqdfiHoeaNNJ2UE4crnRH4wiPgdZVc1VBDSH4u
 CZqQbRIzkfiK20W1ENEP7yTWqdoPF8322lMTlcM576lzmpT64NJBAuQs0LKPob1sRpRGA2HnVoye
 1JXd5qPXfia9zfRFozBYTJsekDw6Ws6P2IwzaxrVwihTItwKRvpQRLpCSe4gnlLSTTUxkKODXS85
 BK1YujqNjD.2u6xLsEmScvDuASj4IF_lINSaEfVcq_Ix2jS37UuiTU3yOLC54JzRFELk44OiDza3
 Zlc42WDlXaaK8vdcoJVjCwNHirvRml0na9i7p03OoM.VzYZbJIqCXXP9mYgtiH1zqs1p6J_UTdiV
 Ch8.7eyJ5Mq5WkQQ7B9l8pL7nufJwZEuEOWbcP170F32gBNQstChaha9OBr4aP4_AeO3n1SPlE3Q
 FNHL0iI4.jJxlGamkzzAKXU3cpReu0UTVMyZXjUvaYNtaWYgMmojY.rvTbLqLZxdd1mcylF8UiPk
 geMNcMa2S4ut0acq_KBC72RAiQXVsX7._1dPKj5hT7csb6iSGcl65NSFCtP7GOcYXtR_j4TGb4FN
 xgaet4vIJ1J5vz3lgXzVjriDyNf2V1k77YWB._gOHetK8l73TCw_Unwu3iNnc3zEb_noDlKleHMg
 nDCz3Ub_jubrv3xp.s10p44C8LC9yF4jAbPELIhra3fhJv9PGXZRyvtMTzAbrswkPBePhm12b0jo
 MrO2T_Fw0iecWzFFSYuniyXzHrmJyix.EVQrnwHHR0BMXiu0T8C6D_m9.ghpxRrsJnSv53BV4imq
 xTFt0Xd99D6_3w_UwO2_beswbv2OU4ts7TN.tBzd9a7DHyxEiWegtQNQOG5ImuhuT5NB.o6bM8ik
 ULrY.EQGhRAV_T0jeyPLL1VmFkPb2slhZLoiR4.VSXYpklJJqQk2JkbEgNrC.axa81POiL0QwUHc
 7rMSK_uv03lZ2y5wyOfEwGABfd3HRL_ZPpM2NXXzBOfocWTtzILgtut6BkxYJxaDTGR0CZlA1ORJ
 qtIEQ0wm9_SvESArsC2ikYCyaa.c7ID49MfedkDV9wi0iZw0QhV.RqBw7fLDU7uV4YpOGsMKqSPN
 iPk8Mx0wFwuMwUnVWWrMP9NWZvWiP4zmCf8tfjLhxX7emB3E4PsXRkeuTfEVrHMhsTyASTLLq0_d
 ixwH1wiQx5KiA42y0G5Eq1a3bAnOaA0YmO5s.i3bFKbIKpuykVtVY54sZzxWB4PPA2SqI7SGgsjL
 OH58YsXZqZopC1wwImglx9f_te_7HNsjIkPRn4r_nlE7oaaw_61WsLfj2V8NOY.QS09j7hxS052P
 NWJtA_J7h.G_YgUWEZQD6sRVtRJTDuOKYN5AS5KbMLydEbnbzm6DasQFeHJf.MPOTc3KjN5Oujhx
 4r74HZXbjhZOlRQEM1dTHJxeoCxZzoFZLZxEdqxvHDDsv5zrSetHxlcRhkwwZR0wT5a.vrYegx7I
 Fp79RzpNGkF5avfDWZpr02pkxngkkCxLKn230pO3t0l8hlyHNEYRL4Vd5P5REBJLks5s7wR3Ihmb
 ZP9Cm4NY.CZoZ6Ihh.2AYNPuMj37pKIdBPASUPW5JN9EfV97wayfeHAqwttvUApQbduhfHN2Epq2
 Eku9063E7RboFExJYM.pMBKKyGDUA15RLJn.xRlzwiVCaA6uHhcfHiojkq0X1pLwBsHkUip7yyNL
 g4e0pAMwun36JH0zx7BTrJB03t_yD_C9NR_RUAM3LQuFZ_CwoC53oLQVCzZYdQXl5z6ZtTCVppGJ
 0s_b56vZTSRINdKckq7VyiZoOtqOS40aQPIHHnqyzCb2kJqT0hsVPA6n5oT_TAQnb1cmxKli8.5S
 C7xnzMFx0T.VfYok3Aoswiy7Wa1fdHidRAd7sJ69fQADTOmbaGoSqTnCOz8zJGCxRex.ThRMk2fP
 aozNGCSi6JpkJAysjh_x6sRPddojnvgWCis1q
X-Sonic-MF: <robbie_cox@yahoo.co.uk>
X-Sonic-ID: 632b8469-2a24-4b8c-beff-90f7cb0f7ab8
Received: from sonic.gate.mail.ne1.yahoo.com by sonic310.consmr.mail.ir2.yahoo.com with HTTP; Thu, 31 Dec 2026 00:43:17 +0000
Received: by hermes--production-ir2-7c4859dc89-hgxcv (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID bea79833f58fd75d7e0d7f0d0e8d2a64;
          Thu, 31 Dec 2026 00:43:14 +0000 (UTC)
From: Rob Cox <robbie_cox@yahoo.co.uk>
To: Andrew Lunn <andrew@lunn.ch>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: nic_swsd@realtek.com,
	Javen Xu <javen_xu@realsil.com.cn>,
	netdev@vger.kernel.org,
	Rob Cox <robbie_cox@yahoo.co.uk>,
	stable@vger.kernel.org
Subject: [PATCH net v2] net: phy: realtek: fix RTL8211B receiving no data
Date: Thu, 31 Dec 2026 00:43:05 +0000
Message-ID: <20261231004305.40772-1-robbie_cox@yahoo.co.uk>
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
References: <20261231004305.40772-1-robbie_cox.ref@yahoo.co.uk>

Since r8169 was converted to phylink, RTL8168b/8111b (XID 380) links up
at 1000/Full but receives nothing. The MAC counts incoming frames as
alignment errors (2395 of them within a few minutes, and no good
packets). 7.3.11 works on the same hardware and cable.

r8169 now lists only 1000/Full for this MAC, so phylink removes
1000/Half from the advertisement and MII_CTRL1000 changes from 0x0300 to
0x0200. The integrated RTL8211B PHY (0x001cc912) only passes received
data at 1000/Full if 1000/Half is advertised too. The same problem was
seen in 2019 and fixed in the MAC driver by
commit 66058b1ca565 ("Revert ("r8169: remove 1000/Half from supported modes")").

Add a config_aneg method for RTL8211B that adds 1000/Half to the
advertisement whenever 1000/Full is advertised. genphy_config_aneg()
clears the bit again each time, so autonegotiation restarts on every
call.

Tested on RTL8168b/8111b with 7.4: MII_CTRL1000 is 0x0300, 18096 packets
received and no alignment errors. Taking the interface down and up works
too. Not tested with any other MAC.

An AI assistant (Claude) compared the two kernels' source and register
dumps, found the cause and wrote the change and this text. I ran the
tests on my own hardware.

Fixes: 8a3c76523e44 ("r8169: add support for phylink")
Cc: stable@vger.kernel.org
Signed-off-by: Rob Cox <robbie_cox@yahoo.co.uk>
---

Notes:
    v2:
     - fix it in the PHY driver instead of r8169 (Andrew Lunn)

 drivers/net/phy/realtek/realtek_main.c | 25 +++++++++++++++++++++++++
 1 file changed, 25 insertions(+)

diff --git a/drivers/net/phy/realtek/realtek_main.c b/drivers/net/phy/realtek/realtek_main.c
index 460184e1e..202e15433 100644
--- a/drivers/net/phy/realtek/realtek_main.c
+++ b/drivers/net/phy/realtek/realtek_main.c
@@ -1064,6 +1064,30 @@ static int rtl8211_config_aneg(struct phy_device *phydev)
 	return 0;
 }
 
+static int rtl8211b_config_aneg(struct phy_device *phydev)
+{
+	int ret;
+
+	ret = genphy_config_aneg(phydev);
+	if (ret < 0)
+		return ret;
+
+	if (phydev->autoneg == AUTONEG_DISABLE ||
+	    !linkmode_test_bit(ETHTOOL_LINK_MODE_1000baseT_Full_BIT,
+			       phydev->advertising))
+		return 0;
+
+	/* The PHY links at 1000/Full but passes no received data unless
+	 * 1000/Half is advertised too, even if the MAC can't do 1000/Half.
+	 */
+	ret = phy_modify_changed(phydev, MII_CTRL1000, ADVERTISE_1000HALF,
+				 ADVERTISE_1000HALF);
+	if (ret <= 0)
+		return ret;
+
+	return genphy_restart_aneg(phydev);
+}
+
 static int rtl8211c_config_init(struct phy_device *phydev)
 {
 	/* RTL8211C has an issue when operating in Gigabit slave mode */
@@ -3227,6 +3251,7 @@ static struct phy_driver realtek_drvs[] = {
 	}, {
 		PHY_ID_MATCH_EXACT(0x001cc912),
 		.name		= "RTL8211B Gigabit Ethernet",
+		.config_aneg	= rtl8211b_config_aneg,
 		.config_intr	= &rtl8211b_config_intr,
 		.handle_interrupt = rtl821x_handle_interrupt,
 		.read_mmd	= &genphy_read_mmd_unsupported,
-- 
2.50.1 (Apple Git-155)

