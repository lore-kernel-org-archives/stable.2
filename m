Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.6.129.82
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797214369;
	b=tCoN7PJp2uhfJvYZ6uv01PgbXLxE+VLuLb6tTXX2+DlBiMEe8EDGkQn0nr0wduF0vLnh
	 mDI4RYejfagFuvdC3kxfAxrXa3FR4fYhvOYpyO3stOQ1AbBjSVIqK+c/jl8f6cXCzkGAy
	 TfSGiAYgYA77rbJnHxdZlEdJxOrjnxfC/w8JCOYGZ/1kF6XPLnfaXx207neAU2kzl4nUQ
	 d0/EnaHbYG3CQ4YsmaZd/JtP25scO72ProR6hN0r6Te9SaDMx+xM98Kz7SwP1wz15Hc56
	 pl0ck7FON4PmSKqzJipSrh17SWddRDonD+DOYYtE2zLstT3TllYN6QRBQXfYqwX5ARw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797214369;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:Message-ID:Subject:From:To:Cc:Date:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version:X-Mailer;
	bh=GDyrS0kl+fq1oRHpKdODaIyaDOk9b1UWitB8F4vPak8=;
	b=2O4cj1L3eSN3j/8M3YtJiTR91UARDMoKSH5N/14NPywiOfG8OFLnZgUrxBMgsQjwLUKZ
	 QejAVicMvGrp5PMwW/I1udmETcZK64q3zDscT95cQNczdtT+AwaNMVzN9vPmQfTv4wqsD
	 uSczSH1KgsftPLTcO1LZ/P886nh/DLU3IKj45DO7aNTmJhaBQMMfQ3VhY5MfAKL187VN6
	 y4MkwiLcwQsfKVmP6amoI2L020+aqBUwyFAXJlTThYuTc0R3RVyKHSUQt7p3Baa7UMCpx
	 f4Xhi7eadB/7Buo3RFN4ClyM8oVWC15RuY/e3YJrgbxhGlFjzjYhhhUcamJNC82nIbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yahoo.com;
	spf=pass smtp.mailfrom=yahoo.com;
	dkim=pass header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=tZ6UPSUm;
	arc=none smtp.remote-ip=74.6.129.82
Received: from sonic317-27.consmr.mail.bf2.yahoo.com (sonic317-27.consmr.mail.bf2.yahoo.com [74.6.129.82])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60A64606A327
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 02:12:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60A64606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=yahoo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yahoo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=tZ6UPSUm
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797214367; bh=GDyrS0kl+fq1oRHpKdODaIyaDOk9b1UWitB8F4vPak8=;
 h=Subject:From:To:Cc:Date:In-Reply-To:References:Content-Type:From:Subject:Reply-To:Content-Type;
 b=tZ6UPSUm6F0x7qHLmp12z9G1Yi6+8etTAmuftL2zZap9M5+ZRVmvxwOI3F33AEhkDsVO1j6mDD6
 B4dFRjuJWr19rOG5oh7nYAXvxdz5aT0dil7yUnVHiclFUWM2g2U407nDwEEfZAAZK5uUggpyvDFLn
 2RbxrUqOypb1bbGe0x37QNwxfPwMbf6K4JLqenXfi6dDLfaAvNvfv0ndC/qdyl2VKCaDYt/mVYjcM
 6w1wRQj6S1J1x1+QQ0Qk/xaEXayooGmFXeiMdYV5WRME9Ui7shHMhRrX62tb9TTd7gJbbmGynymeb
 7FDXBdUGHFjVjWcdQFnvTPcRvIk/A9rIxYqQ==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1797214367; bh=xKwu5Me9lbAw+CQHtxkl/4ghbrSarld3jZYHZdIjZgw=;
 h=X-Sonic-MF:Subject:From:To:Date:From:Subject; b=k2pCsPj5XowwYSbi2bb3XfDAGp4
 jWKowWIiHx6csL4NqYT20eF7z6WnvmR4e/3hq9GOsqRxT+Yrgl+xNYnZeT4UraOPZteYdE0WqzqLL
 scj1GwuL14TupfY23NQudHm1yFbhlMT5ekzNVm1I2Fdq0HmcjQCVCWjDWhEmqyyTjy8pI5VXli7/H
 IKdLZeMf+lWfDGG7Y7haxMstcuxk/FY58fg1uvlcEwOpZo/WVGyEZbFOeefsvmcgLWp3nxQzidXgm
 I7bumENYy63P8DPY9N32tCfx4ir7FE2u1c0SLi//5woUSauCkYNv20f9OgNRK7iloEkOgUMHpCel0
 IwK+A3A==
X-YMail-OSG: QKKH4o4VM1lqLBjj9Tsv.xq1cO6sURUcs4thfpehVzS1dKIesiBWgTxdYocE3l0
 RJ_0pfXkNIhpwe3Sw5RrJWrxh7sPXLJ2zLZhEox..98tUnfz8AZmLa11rUqcQ_3BFUO2EX9A0cCi
 9cLSj75Nuqm5yCjr9cVS66IOo1S1bCJo3xgYRXXDIXfPsXFNGvQEsuwRx8B0yBXNQjsZJ1TEzfi5
 pOxqf0tq533rn35JDHukCBiFUbms7DuP.sUo5o496WN5iMA5tkXBoNhIXX_mrXY1d8HYE.51B0Fv
 .mvEMbuQ1sGKPhG8kV3AfNBFNVZR8.fCa2JBsmNkPCDiE4qVeoAukGrk0jp0PoEFu4bVNAIBiL6j
 LWRm__LJ7xEAbDPelEryWvbNSAVY0LCZKOW56ScM.0vapgYJ9ra4_IlvCof3QDoMUVGsN3IBzXpr
 fYJBmKAAkx2UDbq5W513JE6uxuvR5LRd_Fwp02GzZZ4IdzNrOSQuLDrBnf0AIVGd3hMPUzCNGCc.
 TGOqE94cPjtBDvm2xWseJNHDxdj2DRokV3LfEqHphbwnlrQSwCRwcvFaahlwFNXEmaSMXg5jK.07
 yj4hF3Aq2ET74l1ADBm35R3IzG5Wh5woHgm6Z687TY3Xm.POOLAGdIRiK0A8G0Qoqq6B6VSJrjYA
 bXRf1hMLj5juiHK5_ZU1dSuYkM0zKABG.V6KTTR3fTq3JFzPxwrOeEiis_FBo4q142pAO7Vke.g6
 Xu7ZXhdOfcU_AnlkeUEjF64oKwquS7keywJDWSsi9VB9xKO2ys2S8RW1yKqqvdSNm9IM.Bntb9Sb
 Cxs.BUVy44HMe4qkSWkn0GTKvG6747NCLR3xlZkk3V90shV3LjCF7DGGh4VcTvSgmjV3Us68bNAi
 9GPmXQA4VoWcOy_F8J_v6QpCTG98QdJhjsG_xYz2s4B6iSMxd_oN6eKItDprTza4ftuOqTl7ofcN
 weiYFme0W4DhkTEBfCMv6.Lw5o3vl.SU12rxL9AlZTSd7GLSrCDDkBM6_ReqVrO_dEwqG9wO1Clj
 voNoNldXOnudXgh0WVV89JkduXLRx31M9woUlcK4vFeFqbnPSg8RcimaXF87BEoiuas8MOAdBEdw
 v3tSTl67KBuNRcy0UY0.L99Ek1Su.Hm1c0N7u6LNM6xVMJIWlgDOMo3m69VoYY8QCf5uzu6Fys1X
 LK7Tj0wmRGSIH6Bk.7MPtDdKdnf.JOSrEjMP0EV6qyMjH29S5maTAq.xJ4PnrBenX6um_AV2JhFr
 mp6YH2Q2PW7aOHtEHRQBQYuLo5FxUIkL255o0YpfFXLJ9eXFxJDcaXNR57zKW4T0rNnchmYqaH4I
 qgX65VfN8_SjVmmMe8ZW1QpKo616DEvqLPrq8A7CO0AMXntoh7Bs_YJU8lMhwHbHVS6ZV.0rCeg4
 YGTN0LaASXOXzEg9pA_odL4pdjafqxFtwoBSc5cJcRxJxAWLNgboVelBz3QBvhJayc2bTe0JaS5X
 Hw5ASsQlWqylctWoP4SywgU_bfwJvcslsJGaBrESZmjSaxcIxJSwOEnhTHjjxTscAJCgJKGU5hbi
 h8SFZvyCZWI5juh374SgK3xZ3KOrnR5rxjb93wAPuWY9v.9bn99DO4PCRNl3SVwHIcp5AEIi4nmq
 OWBvEy1yd1XFBlgmtXhXIF61Szvas3LHV1W.mxCbEAlGpBnLtlWh0QxtpnzLKUyoTowxLQPbAPCp
 M3dYQ0UbHRT8NgdI4t6wvo0zX5R6_hbSP44vurs772piyBVVOHwJoSI6OIw73VP4HbP.da3pPnUu
 KzaGOqIX1CqwW0afXuk2f.Nta1YvVLattrjctRIjetwQvaDOC_5hDg__88KMMyX70aQqBXBPrLoa
 Y7nHDT8Ei1.4FlOaQi58NTP_1UtDhfQuuTRgnxU1AfK7Uk1i.ob7lPH_FO4IunWX6o_1gchIVWMm
 OIitYVEEwLuSG78Xl5C8v6A8noqVFsYk0L41MK909L4VTHZgAhZPBwsdqRYCf1ZbhrnnL4hvJuPM
 xoiWw9Ib8SVHkyVLnvxwL7FJy4JDDOqvx0OkVXS7S7Oqg5Xz8dV.6u1dOWpxp_EaOrOybNTlwtll
 l9pbp5GmS77.GM4T62MX0eYBOMILmyyt_zBk4dVzEVbkfLNjCx2oklR41OVesrcc8NZsEIqa9Ioc
 mMbk7sJfHbxYp4qmMuWtM3FK3eltRqLe1jk1plyI15XjPkZYn3FXi5PfoYIH3PJziCExO_uTHYie
 9lBjOs.Hx7yRffUq2OMWnfKVq3snO2lYsCWLw_Ls5BdHxa9u.XdlWrQ--
X-Sonic-MF: <sallysocial-int@yahoo.com>
X-Sonic-ID: 5222a91e-893d-4871-ae5d-05a88bc6f4af
Received: from sonic.gate.mail.ne1.yahoo.com by sonic317.consmr.mail.bf2.yahoo.com with HTTP; Mon, 14 Dec 2026 02:12:47 +0000
Received: by hermes--production-bf1-8768df57c-29xxw (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID 5f792756697a11d1d64a523810d6fa71;
          Mon, 14 Dec 2026 02:12:43 +0000 (UTC)
Message-ID: <8a975535b2cdba74d301460a40bd913e1c7a72af.camel@yahoo.com>
Subject: Re: [PATCH] mfd: rk8xx: Move the poweroff handler before
 efi_power_off
From: Sally Haj <sallysocial-int@yahoo.com>
To: Heiko Stuebner <heiko@sntech.de>, lee@kernel.org
Cc: linux-rockchip@lists.infradead.org, ejona86@gmail.com,
 mfd@lists.linux.dev, 	linux-arm-kernel@lists.infradead.org,
 diederik@cknow-tech.com, 	sebastian.reichel@collabora.com,
 stable@vger.kernel.org, 	regressions@lists.linux.dev
Date: Sun, 13 Dec 2026 21:12:42 -0500
In-Reply-To: <20261213190240.3476278-1-heiko@sntech.de>
References: <20261213190240.3476278-1-heiko@sntech.de>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.1-4 
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Mailer: WebService/1.1.27227 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.yahoo

Hi Heiko,

Thanks for sending the patch. I verified this exact change on my Pine64
Pinebook Pro (RK3399 + RK808, UEFI via U-Boot 2026.04) on top of Linux
7.3.6, and power-off works cleanly again on both AC and battery.

Tested-by: Sally Haj <sallysocial-int@yahoo.com>

On Sun, 2026-12-13 at 20:02 +0100, Heiko Stuebner wrote:
> Subject:[PATCH] mfd: rk8xx: Move the poweroff handler before
> efi_power_off
