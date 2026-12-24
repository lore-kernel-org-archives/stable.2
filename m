Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798104149;
	b=M8Dr6HdpS8OvgWKGnUIONIJbqjaXyMBXpr54y/bNArt1Dhv97ROVtWSWiAKkJ/HzRXcg
	 +3ihi8ZSuPHwnAQC1vh+bi5kdDlQhXDIJGGc5YUSNwIdhiGJH4jWVbXxUJ7o0utOIu+9u
	 JAKmPDRrWMLoM1OHgKCnCnEEBI1Dvvgu5APNt/HtmF2ZajznztZtRtO+FconKLADZiROp
	 rLlIW7NSVFtdkFmwuay57+Wpx/uBKOsg31YR5PGOycrP8FKnRzt+/Ggi40JRZ8ZO8dKM3
	 MQghPyc3pyY2iDlqt2JjwO/DLFTpOWflCemusHkf9rr4gmRg5apAX3Ok3gSrIgGJZ3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798104149;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=yifHjqaxGYJt/TfkORTN+ntHr0v2C+c9eXKpuJHne/w=;
	b=FBRx5frEXJuefyOb9fA04kozZRHBTPiLKBH93T840C3AJWumhNNe52o1oPHB8CKGRQiF
	 vD4W4IFsIjeAo7Dd0TYKaPZMZPCyaoo0FWJn5ejPuU++yD2bpZVbMSK6/CJh9jTGSycF/
	 L6VlPU+WUWbPi0bRyOQrs5tIntvRuqmXLcYr7naRst1LRFa6GpDSjctnDe5Y6T+duy7/a
	 rZRZ5279nzqVZos8hyABaCS/6pv+rIcE+kKgCoUI8JIaZCjMfkYUjLau4WCvHOBjrFBUx
	 95HUnNkv1Y8RxDrDN4k0FMwdFbPJRglkMxV09UmVLP941H/LrJoS/IjXAODXOpnKjwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=WKxDMFUm;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFF62606A32A;
	Thu, 24 Dec 2026 09:22:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFF62606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=WKxDMFUm
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BO9M8UG03285328, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1798104128; bh=yifHjqaxGYJt/TfkORTN+ntHr0v2C+c9eXKpuJHne/w=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=WKxDMFUm1x2SiBtsVDkOhTF/yF/WQfGMkLVVSHcwaorFta6ozm6bre+/1tdAmTbyo
	 rTwVbw65LTZrlP8MGfV/12OyFy9hkrTxxvg8DhKecD9fTibu/D4eOXrc84Th3IZcmb
	 G4g7dAgi5CZaKjudWZ9ZHbzTxh1RmJisQx/uVPYB1pNH/P2c8Xx8QH7fx2R2GyMOnA
	 qhIO9MP+QuuXAgm0BFY5LgJta2zTcny9y6k6qjOSNFnvi01llCNJ/jennS6X4Ek4hJ
	 UzkgW77vX4p9dv5V4WufVrhwKi2ky0lQ+6RvJMjZ/gQbSl20tgbSUGSCiRgeYMuGPi
	 NHRgdhulyy1yQ==
Received: from mail.realtek.com (rtkexhmbs02.realtek.com.tw[172.21.6.41])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BO9M8UG03285328
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Thu, 24 Dec 2026 17:22:08 +0800
Received: from RTKEXHMBS05.realtek.com.tw (10.21.1.55) by
 RTKEXHMBS02.realtek.com.tw (172.21.6.41) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 24 Dec 2026 17:22:08 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS05.realtek.com.tw (10.21.1.55) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 24 Dec 2026 17:22:06 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3%10]) with mapi id
 15.02.2562.058; Thu, 24 Dec 2026 17:22:06 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Jeremy Fareau <jeremy.fareau@gmail.com>
CC: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>,
	Bitterblue Smith <rtl8821cerfe2@gmail.com>, Luka Gejak
	<luka.gejak@linux.dev>, "stable@vger.kernel.org" <stable@vger.kernel.org>
Subject: RE: [PATCH rtw-next v3] wifi: rtw88: restore the control frame filter
 after restart in monitor mode
Thread-Topic: [PATCH rtw-next v3] wifi: rtw88: restore the control frame
 filter after restart in monitor mode
Thread-Index: AQHdkeO1tObTVkJ2m0m2mmDZSPxbc7dr67Bw
Date: Thu, 24 Dec 2026 09:22:06 +0000
Message-ID: <6b5947ac36454a88aded01816805f23f@realtek.com>
References: <20261222071128.40670-1-jeremy.fareau@gmail.com>
In-Reply-To: <20261222071128.40670-1-jeremy.fareau@gmail.com>
Accept-Language: en-US, zh-TW
Content-Language: zh-TW
Content-Type: text/plain; charset="us-ascii"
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

Jeremy Fareau <jeremy.fareau@gmail.com> wrote:=20
> diff --git a/drivers/net/wireless/realtek/rtw88/mac80211.c
> b/drivers/net/wireless/realtek/rtw88/mac80211.c
> index 0349fc5bc5cd..4f80557865fa 100644
> --- a/drivers/net/wireless/realtek/rtw88/mac80211.c
> +++ b/drivers/net/wireless/realtek/rtw88/mac80211.c
> @@ -110,6 +110,19 @@ static int rtw_ops_config(struct ieee80211_hw *hw, i=
nt radio_idx, u32 changed)
>                 }
>         }
>=20
> +       /* power_on() resets REG_RXFLTMAP1, and mac80211 skips
> +        * configure_filter() when the filter flags are unchanged, so
> +        * restore the control frame filter here.
> +        */

First line of block comment should be blank, but is this comment necessary?

> +       if (changed & IEEE80211_CONF_CHANGE_MONITOR &&
> +           test_bit(RTW_FLAG_POWERON, rtwdev->flags)) {

The RTW_FLAG_POWERON is hard requirement?=20

> +               if (hw->conf.flags & IEEE80211_CONF_MONITOR &&
> +                   test_bit(RTW_FLAG_FIF_CONTROL, rtwdev->flags))
> +                       rtw_write16(rtwdev, REG_RXFLTMAP1, 0xffff);
> +               else
> +                       rtw_write16(rtwdev, REG_RXFLTMAP1, rtwdev->hal.rx=
fltmap1);
> +       }
> +
>         if ((changed & IEEE80211_CONF_CHANGE_IDLE) &&
>             (hw->conf.flags & IEEE80211_CONF_IDLE) &&
>             !test_bit(RTW_FLAG_SCANNING, rtwdev->flags))
> @@ -310,6 +323,12 @@ static void rtw_ops_configure_filter(struct ieee8021=
1_hw *hw,
>=20
>         rtw_leave_lps_deep(rtwdev);
>=20
> +       /* rtw_ops_config() needs it to tell whether control frames are
> +        * wanted, after the chip has been powered on again
> +        */

I think no need comment.=20

> +       assign_bit(RTW_FLAG_FIF_CONTROL, rtwdev->flags,
> +                  *new_flags & FIF_CONTROL);
> +
>         if (changed_flags & FIF_CONTROL) {
>                 if (*new_flags & FIF_CONTROL)
>                         rtw_write16(rtwdev, REG_RXFLTMAP1, 0xffff);

pw-bot: cr

