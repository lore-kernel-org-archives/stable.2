Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.6.132.125
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796970092;
	b=nN+5MHx+OrV7WSZ+kvV4IqR9mJr4CZ5dD95lfmpwXJwSOZSIcrbHCDWKltEMd2MXYDNg
	 chx/a64uWCjhjOPN2hpucssgUJPQgFB/4CpyXWjYfrz/XkqeUGFhZ4qTG1CQtLBj7pvQf
	 PE6ACq98MMWK2gFe0rwhBEIE8hZSnmOy/52ZPZJ4xhxe2dmi5lSw0fsdRIM3B8H2O+CBM
	 hBGEdHRcwDG/r6fcS+AvogCBirphuN+d2RutCGtS9OkLe0HTdLuScW5QSNhNjIu16DsJ1
	 ubd3Ha/olAFLgV6q38f5MiVOL9t+swS8q0/2soz1Ro38sscxdbc0UCUgE1KyJzX0bfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796970092;
	h=DMARC-Filter:DKIM-Signature:X-SONIC-DKIM-SIGN:X-YMail-OSG:X-Sonic-MF:
	 X-Sonic-ID:Received:Received:Message-ID:Subject:From:To:Cc:Date:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version:
	 References:X-Mailer;
	bh=WT9bWXvQM5F/7pMZCTBOMLcqYWl1nNdKiINxStLtU2w=;
	b=zZOk0HN28Per1gM+6HNj/CZZgZhlVq+iU8dVbr5sJSyQaW85o+mQkkSxoj3rjCGm+TVm
	 tFKnMIs+htDmvbvvpshyWBlisnp+j++M0I2B1CM9QolyyHinxdhZQJTEUK8CiW3WHGKMU
	 yS7iXcmev+0utEOZU9pnMViAgnZksX7w7rA01HYgj61UWUnQ2XzDe0oZrm8DroZ5xTvKR
	 yZvlT0B2nCB4aTn+c8ILms5Jze86OV3LQfRqDe2WEXRoGrfMRX5uQthRF2SWfUDRkX1Or
	 lCGCT0dlbnm6b3oM8WWjl5eZ2TYfXyLGOxQL+uXPczhMT82WJHp8+5zUtEco1UsBsCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yahoo.com;
	spf=pass smtp.mailfrom=yahoo.com;
	dkim=pass header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=gCvhfRrB;
	arc=none smtp.remote-ip=74.6.132.125
Received: from sonic314-15.consmr.mail.bf2.yahoo.com (sonic314-15.consmr.mail.bf2.yahoo.com [74.6.132.125])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD31D606A682
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 06:21:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD31D606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=yahoo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yahoo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yahoo.com header.i=@yahoo.com header.a=rsa-sha256 header.s=s2048 header.b=gCvhfRrB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1796970090; bh=WT9bWXvQM5F/7pMZCTBOMLcqYWl1nNdKiINxStLtU2w=;
 h=Subject:From:To:Cc:Date:Content-Type:References:From:Subject:Reply-To:Content-Type;
 b=gCvhfRrByCnTQQBJtGfQdJwMnzRTB93eUbLITCqGJCKJpDDrymQBEQnXNXz7Vu1oiV1f1lafLj9
 rt1WB/m31NUNs5UmGSh1NggZmJKnj/292s54mpJotg0Vkw7Mgcx/R31qGO+TSENMqKdL9NIMnmrS+
 lQd02xTXA8nSZ+QgMU8Ny00l1ReKrVZnThMcXWpSo18gJuvZ60TgBswJLhS1+vmPcMiFD03dqM4Fk
 ++PIu8slvi18N61ZSNfbA9aqgSOaw4a9lomLn9JV8VQm69/E4MQKUwXUbMMvocTwwpb49mRr4i6f9
 2a8coASAiV9xJoCknGO7kFoVDgfOMGcBNmqw==
X-SONIC-DKIM-SIGN: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s2048;
 t=1796970090; bh=hIZF9aV5djLFIEDeJeKjZJQQGjASY3QK7F4Qex5wLsj=;
 h=X-Sonic-MF:Subject:From:To:Date:From:Subject; b=NF23LYjRDeBdqY+H7UFxMR+UdYn
 okNK32sjjjVlQaPuPeoTTiK6HGWpfLgNQfsLL3WL42PlZ+DEXcP743a2G4pGwHPBG5D/upMJI4zfq
 6665mk1VmDjbvZKj++dVQMHCGy+RaP01bOadvAl6fOBVN6ARYGV5leEQgZwHvtrsr8jKITjt2T7Zs
 R9sqmBQymVCFYtPAHOO1fq5eX1P6k5G2Ba2XtpXhKPLTXYd8U3BGfBtY6Z5E22ddFLXB41fEWJtUy
 OYW09NFQ/EGnTwJ/k8yc/rwEw6fHwybyGXgSM5HRPw9lAHhCP5lUxKQtyu6eFKUWqi+FGjU9kYLuz
 I+BcR9g==
X-YMail-OSG: duzvRRgVM1lnM94fP5dsqzsDn_ljqh.jZ0W4pQyqeCuFG55QY9Zc7oxa1rAxxhF
 dltSHEFw2ogefiIBJ9srZgrgNh3Y3LeSMyvZnGvfNVfvZv.9fzerDpGqI2bvdXBQX9EsPNFr_MvO
 owlQnK9FTF0zHjrhmz1dmkmEX_IJ00IeDQqzUx7Z9dVGXBtQGSw5Fmm1Ik5EwLdCMbxvuknbi1IQ
 YcFwsmHOMPkAQy5AdE_rR_OYFg_KRhXLN8SILBcZ7Xm9eTFhIeAg40Z8TA5gYChiP3IW0OtyX5py
 H9JCGmBSwiaexp2ayUc0lrnrYtBVvkGncsYQCQd5hnY9dJDs9J5FDUUDvoCSWYgbpmMRCeWOCovl
 NozgMalojsiKaAbn9m.rTIhR6s3nmErv9JK9LdeO3p5X98CnPDtfKOXNYcsIfJw.N0QB0Ui7X4dj
 ZFHjN_jcqTHgmbeEdNnG9jX2dEFbCpfPteM5hvB12yBkLGmJahTY6ktcetsq1UHOdcubCqoth.pD
 roCaG4EbTyzY5cohWLTICX7mvWtO6jfJfUkeWCS4dTYpviNiKe0KBnmGK6tIUfktsbaEzN50f0Yj
 M.gJ3y_MxH6E_22FSlqzBSrzzLXlSH51vb4FyHMFJpybT6Rd7scykgyCuwZYQwJDE3RM3_y_BSz0
 so_iOS7dG6_57S9O0mJVPCBQhhF1Xo8_OSPOJH1Dlsv5yaG_iOp_wxSk.OYdmU1FJ5765EtcyesG
 2FBRfWcv48EsAsyDC3oqeQ.ojevqCc9iF3Puzb3ztqEo5vURM_KrEdgmIznKjVdEAh4o8yDVYi.p
 bAmkbrrL5zSA_TiksLaPS2Bo_Kw5BAmdkVM3tBt_wQPVlc5.3VnaNJ4qzSslQ92_11J0c0.5pyFG
 TKshzEMFqb7UcDyRjOnLyyYGBPZI6AIKIiEvATxUwMDAoXmnXRenXzrIwk70E.ZbhxkU3zr4k0YK
 _Cu2L9Humsah6LxvGBkL6PTRmUy5.EUrQp8.nFPxquanmLFR7g146m.yThYCKA2Hc3U8lKrHVIsn
 kg_4v5.Pt.oUt45wZbFKgYfygdbnR_do1l6pUgFFTH0e5OqaVYvGeZYvP9ouoRfmvTrobqdc4yHQ
 eCXKu9Xi6BloDKvfDjyiCnCmTyOebdaHIOlEgFAQZHrybqJa1eUV.trID0V0OYjfGAi8axEYlPJW
 eYYmULrvmF6Y3aaIZP_aS142GDoLaUEzsRoLyOXaAZjsASlJoNcJ08EdRlnHcD.EjCS0Mvc5E8VE
 oOdS5tBhLUD2o7.PagCEXtSNyNp48FgsP.xH93LHVK37p084oO8mSHIucrSo5BG83mkxBD2ImC_X
 ny8WxAwKfchhtSRlETDhGgU5rePHp.i61ucBar3_3r3Ew8QkPsi3tSwhIXn_fvdX_BceMXDYz7Mp
 QVDRVVKCuY.8NDgaU6oQKdw1IETKTuJHGLrAP104U.O20F9bUFSxo.4Sm5WqoTPNDOm_ashv39G7
 4cTnrT_QoT7gxkgkbeVN8.2hMBdmPVtYfCwXhS.MywsRbAyZlWBqLBLECOdD64jDIgwdj80g7t9X
 _yRzCL93mcLwcwTqrRqX2SqVfOW9gKbZFIc7_EudDgXno7rfsajqYi_QC7_6Ny7nq8iqDF76LcaT
 mEJvsC_hv_GP7Rjj8hHM3SQzYkM.mel7USlsmq1gIsZUtv6xpyI2IdUHUBqf.9UxRuKhEW4OGqb.
 5sNpSf819hdZFRc_gItXBP1aZBJAB6tpMIZEWJXVcxr2i0h4M.gkdyaPpkKua1PY6UdcDlCSwgrV
 nvqO7YU0WP2QSO5g3vFgBu3.jqOTyWSQKue7fE4gZy4Mnp9gm0bWSAVHn1zpst3YjuWxtU8KO6yz
 h_nBtdiY4clo27Ndo_7CEP0xkhEh9VL1jUViWgn0UaMflGBpw08.FOWXzwKtbyyxjcgCBm8BiqHV
 VC6SUbabKS.zE69Hd45TOBaDSYP18.JRES4xMeEfoQW69s6I7xdfSRsn6s7fMBvTrmDJV7TXhQWH
 cbGvGx0Mt8mR5ng1zY4b4yWp7n.en1.q3MdOJI2BmvlAU1M4I_966ypU.n91ncysxptcr70g8Udf
 wGLVuQfAVLcPi4TxNgOfnSRRBoJ6HL_0AeCcY3apSdpBGtETnuIliuzrohbgDCr1LyaDwkmLbBi_
 uSgsnn8QpM1XeJ_CbzuaRHLG9yIgO46_Uue._4XHdgxTWrbAr2fub2EefH1RPmVzc9vGHC0F1czr
 VP5yX5xYouX23_RdSh906QTv..GoelfMCy4EwuTPagdDVhKBJg2hme2voykk-
X-Sonic-MF: <sallysocial-int@yahoo.com>
X-Sonic-ID: be3f768e-7cc9-48bc-8fc8-7ec981abf669
Received: from sonic.gate.mail.ne1.yahoo.com by sonic314.consmr.mail.bf2.yahoo.com with HTTP; Fri, 11 Dec 2026 06:21:30 +0000
Received: by hermes--production-bf1-8768df57c-x85xj (Yahoo Inc. Hermes SMTP Server) with ESMTPA ID 60a803f3065ea7471c814a27bf47c990;
          Fri, 11 Dec 2026 06:21:30 +0000 (UTC)
Message-ID: <065715c1d0a40709680e50b84bb62803a34da4fb.camel@yahoo.com>
Subject: [REGRESSION] mfd: rk8xx: Pinebook Pro (RK3399/RK808) fails to power
 off completely since v7.3.6
From: "Sally A.haj" <sallysocial-int@yahoo.com>
To: Eric Anderson <ejona86@gmail.com>, Lee Jones <lee@kernel.org>, Heiko
 Stuebner <heiko@sntech.de>
Cc: Sasha Levin <sashal@kernel.org>, linux-rockchip@lists.infradead.org, 
	stable@vger.kernel.org, regressions@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Date: Fri, 11 Dec 2026 01:21:28 -0500
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.2 (by Flathub.org) 
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <065715c1d0a40709680e50b84bb62803a34da4fb.camel.ref@yahoo.com>
X-Mailer: WebService/1.1.27199 mail.backend.jedi.jws.acl:role.jedi.acl.token.atz.jws.hermes.yahoo

Hi,

After upgrading from Linux 7.3.5 to 7.3.6 on a Pine64 Pinebook Pro
(RK3399 + RK808 PMIC), `poweroff` no longer powers the hardware off
completely.

Symptoms:
- Userspace shutdown (systemd) completes cleanly in ~4 seconds and the
  display turns off.
- However, the board remains partially powered: faint electrical/coil
  noise is audible from the underside of the laptop, and leaving the
  laptop powered off for 2-3 days drains the battery to 0% (observed
  twice: 33% -> 0% over 72h, and 22% -> 0% over 64h).
- Booting back into 7.3.5 and running `poweroff` powers the laptop off
  completely (completely silent).

Hardware & environment:
- Device: Pine64 Pinebook Pro (rk3399-pinebook-pro.dtb)
- PMIC: Rockchip RK808 on i2c0 (i2c@ff3c0000/pmic@1b, system-power-
controller)
- Storage: NVMe SSD (BIWIN CE430T5D100-512G on RK3399 PCIe)
- Boot: UEFI + GRUB (Debian forky/sid arm64)
- Last known good: 7.3.5 (Debian linux-image-7.3.5+deb14-arm64 7.3.5-1)
- First known bad: 7.3.6 (Debian linux-image-7.3.6+deb14-arm64 7.3.6-1)

Suspected commit:
Between 7.3.5 and 7.3.6, the only rk8xx / rk3399 poweroff change is:
  128115b520c6 ("mfd: rk8xx: Register poweroff handler in atomic
phase")
  (backported to 7.3.6 as 725b4ba6e592)

In 7.3.5, rk808_power_off() was registered in
SYS_OFF_MODE_POWER_OFF_PREPARE (before syscore_shutdown() and
local_irq_disable()), and cut power cleanly on this RK3399/RK808 board.
In 7.3.6, registering it in SYS_OFF_MODE_POWER_OFF (atomic phase, using
i2c-rk3x polling after syscore_shutdown() / local_irq_disable()) fails
to power off the RK808 rails on Pinebook Pro.

#regzbot introduced: 128115b520c6b61afbffd01809cfc3e8cbb78516

Happy to test patches or collect additional debug output (e.g. console
logs with `quiet` removed) if helpful.

Thanks,
Sally
