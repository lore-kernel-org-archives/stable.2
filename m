Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798513083;
	b=jUXHj0Aju2QvttYQ4aQBoGp/BZQla+/WK+BfSNC6Nu5eSxrwoZLhqslzqGgfu09Dyc2E
	 B4Ojdev+ErFM6d7Om57niDWOkGWpGaa9zvVU8yDU46fWuyDSZD8zyHlenrrrRTWBJHQba
	 9cI2wb8+XNe85jbRhwO06tupfTrB7Ciy+B2HQWDKQQK9JjfCeK5AOcbrLKMhp1pJFTvwE
	 bowf9hZAIfNSWG4cnQSqL7uqZXMhWPID/RswFLSXcLMqRCvB+nrZnx5c80Ckw+i+XiPEw
	 XVEzKwIcLtLUSE4WNoRJFeamdS4YhN+9Kv8jXCuKMF5TuRs11sZZbbCDZPO2ZgqeOXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798513083;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=hDVjvK/pwuYERYlAYna2Gzz6im5Y7sjXy439R/Dl5nY=;
	b=47vUYV7Yw0R2A0Y7Iow+TiYIrDYO+JEZMjnzrQYiGTh3Ri6jwlByst3H0svuWd7+ZS4E
	 E2ciJjInJwljHgyNH6Ll0mD4G0fLzhmw4SsKMzA8xpWTtSa7i6ZKZTI8uzJzVdfH0Ai/p
	 2emuq7c6Q/XW+Oa60RpqwbT6Cbop6WGylhr4XyzIrigHnTw2o3yuYIe4vpphNrh/Xzlbi
	 qaTFJZ74PbRBAz+EX2xVIY+F40Q2Zn37Q/QU5mfQnX/mmwTkZ2FQ2r2lblLPO/Hf5lgeA
	 W5fUR26RpE08BryKluCw9o+Skfa6DYjGptQA1V+E3cxIZsXm7sISkhdqQycYuQ7WZaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=ZtUODA5l;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D93A6606A31F;
	Tue, 29 Dec 2026 02:58:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D93A6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=ZtUODA5l
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BT2vtdL72927744, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1798513076; bh=hDVjvK/pwuYERYlAYna2Gzz6im5Y7sjXy439R/Dl5nY=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=ZtUODA5lY+HjJp1LfrNfBF1/bdcbBZkW/hWlcEVHtERCoIu7WX2M37k4Oj+TlrrfX
	 GgmGkDw0a+kN3vMHnI7W7UdZHrjECN1NvQchu4JYxDBDJnYq1RKU4ZUV0dsal9crXX
	 b4MKkQny976mhWGXSqV9FfxnY2fTH2eHrW9GLSZkA8/Y9vDFFnp0laA6Y60egIRXIV
	 3rAqQPySIODTPWXtnowi8NCeEaG0AV3gm+rtRrMo/zhysO44QIxVPzDQafu3/1FtET
	 weEQw+wzXdYnkP+mEg1xOZ1/DVrNYYX6QEfUfZZCkMFJGc34KY0kHHMG6TrwH0cDij
	 w/Q7pyvtJLcIw==
Received: from mail.realtek.com (rtkexhmbs04.realtek.com.tw[10.21.1.54])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BT2vtdL72927744
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Tue, 29 Dec 2026 10:57:56 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS04.realtek.com.tw (10.21.1.54) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 29 Dec 2026 10:57:56 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS06.realtek.com.tw (10.21.1.56) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 29 Dec 2026 10:57:55 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3%10]) with mapi id
 15.02.2562.058; Tue, 29 Dec 2026 10:57:55 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: =?iso-8859-2?Q?Petar_Mesi=E6?= <Petar.Mesic@fer.hr>,
	"linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>
CC: "stable@vger.kernel.org" <stable@vger.kernel.org>
Subject: RE: [PATCH wireless] wifi: rtw89: always sync bw/NSS to fw on RA
 refresh
Thread-Topic: [PATCH wireless] wifi: rtw89: always sync bw/NSS to fw on RA
 refresh
Thread-Index: AQHdlqf0s79PkZq2RE6knsI4Lh5T1rdzUg9g
Date: Tue, 29 Dec 2026 02:57:55 +0000
Message-ID: <a19bb67ad4a541ca957fb6e24cf5359c@realtek.com>
References: <20261228084638.72670-1-petar.mesic@fer.hr>
In-Reply-To: <20261228084638.72670-1-petar.mesic@fer.hr>
Accept-Language: en-US, zh-TW
Content-Language: zh-TW
Content-Type: text/plain; charset="iso-8859-2"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0


Petar Mesi=E6 <Petar.Mesic@fer.hr> wrote:
> The periodic rate-adaptation refresh, rtw89_phy_ra_update() as called
> from rtw89_core_track(), passes IEEE80211_RC_SUPP_RATES_CHANGED only.
> That sets ra->upd_mask but not ra->upd_bw_nss_mask, so every tick hands
> ra->bw_cap to the firmware without telling it to apply the value.
>=20
> Propagating bw_cap to the firmware therefore relies solely on mac80211
> sending IEEE80211_RC_BW_CHANGED at least once. =20

I suppose mac80211 will notify driver via rtw89_ops_sta_rc_update with
IEEE80211_RC_BW_CHANGED changed, and driver send an update with
ra->upd_bw_nss_mask=3D1 to firmware.

Doesn't it happen?

> If the link station's
> bandwidth is finalised after the initial sta_rc_update() -- as observed
> on RTL8922AE, where the AP's HE 160 MHz operation is parsed late -- the
> firmware keeps the 20 MHz bw_cap received at association and nothing
> ever corrects it.
>=20
> The resulting link receives at the full channel width but transmits at
> 20 MHz:
>=20
>   [Chanctx] band 1, ch 50, bw 3              (160 MHz chanctx)
>   ra update: macid =3D 0, bw =3D 3, nss =3D 1      (driver value is corre=
ct)
>   TX rate: HE-MCS 2, NSS 2, 20 MHz =3D 51.6 Mbit/s, constant across
>            RSSI -37..-75 dBm, idle and under 12 MB of sustained
>            upload, tx retries 0, tx failed 0
>   RX rate: 160 MHz, MCS 0..8, 68..1633 Mbit/s
>   iperf3 upstream 29.3 Mbit/s vs 138 Mbit/s downstream
>=20
> With the firmware told to apply bw/NSS on each refresh, the same link
> reports HE-MCS 6, NSS 2, 160 MHz =3D 1297.1 Mbit/s, expected throughput
> 1049 Mbit/s instead of a frozen 44.31 Mbit/s, and iperf3 upstream rises
> to 201 Mbit/s.
>=20
> Cc: stable@vger.kernel.org
> Fixes: 9d9a9edcf8ed ("rtw89: add ieee80211::sta_rc_update ops")
> Signed-off-by: Petar Mesic <petar.mesic@fer.hr>
> ---
>  drivers/net/wireless/realtek/rtw89/phy.c | 11 +++++++++--
>  1 file changed, 9 insertions(+), 2 deletions(-)
>=20
> diff --git a/drivers/net/wireless/realtek/rtw89/phy.c b/drivers/net/wirel=
ess/realtek/rtw89/phy.c
> index 9d13d3177e40..26aea6109425 100644
> --- a/drivers/net/wireless/realtek/rtw89/phy.c
> +++ b/drivers/net/wireless/realtek/rtw89/phy.c
> @@ -545,8 +545,15 @@ void rtw89_phy_ra_update_sta_link(struct rtw89_dev *=
rtwdev,
>=20
>         if (changed & IEEE80211_RC_SUPP_RATES_CHANGED)
>                 ra->upd_mask =3D 1;
> -       if (changed & (IEEE80211_RC_BW_CHANGED | IEEE80211_RC_NSS_CHANGED=
))
> -               ra->upd_bw_nss_mask =3D 1;
> +       /* Always keep the firmware's view of bw/NSS in sync.  The period=
ic
> +        * RA refresh (rtw89_phy_ra_update() from rtw89_core_track()) onl=
y
> +        * passes IEEE80211_RC_SUPP_RATES_CHANGED, so if the station's
> +        * bandwidth is finalised after the initial sta_rc_update(),
> +        * upd_bw_nss_mask is never set and the firmware keeps the bw_cap
> +        * taken at association.  On 8922A that pins TX to 20 MHz on a
> +        * 160 MHz channel while RX uses the full width.
> +        */
> +       ra->upd_bw_nss_mask =3D 1;

This will reset adaptive mechanism in firmware periodically. I think this
has side effect.=20

>=20
>         rtw89_debug(rtwdev, RTW89_DBG_RA,
>                     "ra update: macid =3D %d, bw =3D %d, nss =3D %d, gi =
=3D %d %d",
> --
> 2.98.0

pw-bot: reject

