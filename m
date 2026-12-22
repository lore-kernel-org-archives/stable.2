Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797902324;
	b=Y6nQl8kS/G2M84yn9x3tZ8g9GHZfwLYPxfcMDRZRNRLQNU5XIHVACEMbiY9fQZcPS3v7
	 +bR1Px1ktTCti75e/1GkDw8Voquy9ENieaAKL1KZMehyZsjHMX5OaHlVrqZHsv9O0qDr3
	 jxp54k+CVr5+ZhZIuAaTVPTZqJbhZT6Mw7OYw8bKV9gdL0TCTGCy/mBMYohx7va0Y7ppJ
	 xgawdaop5bkqWZon/LQj8mSkzZAuSM6vr2V80Zel/KAh3rhD9wyKsBwzEKJi96L9Fmmc3
	 6kGGCo0fmGx1SwLtPL2gkyFyrlWxWMEljIhMexj3CDCc/auSEV6vo+0kC68BTCRFOmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797902324;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=jlEb111A+ZlbZgR0kAIUSH2f1Mfara+g2ovdLImCpxk=;
	b=j+9rAGFj5BqgiMF6MukFQ71GwF9Fypzps8bFcNkljZPAZi3HhbG8HuTOTS/7FFTH+M2r
	 bxUZflWI04aHry+vyHsPUtkVUWM54Iv1du68JJQbyrp4MXVq18oJuvKVeC4ftQFw5uEz2
	 Vnjz6Z3bw1CXA5a/qXdxc4IqczjoMFRQAEonXmeeL48eZzFtESWHA1n/kR5DuhpYpmSgI
	 nQmiDx75rATBwZhdgGjJfokRA2fchE9EIMIBmAalrOyHQ0MTcIqqBII22QZgYDOMkfD0q
	 ihoIGQO76MAb2Erk5qME+bJ4h9riZ2rmBcA5vvDihiIQ5DUPUqsdEfIb+0Pc1uojxNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=EkNogXCX;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63E4B606A31A;
	Tue, 22 Dec 2026 01:18:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63E4B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=EkNogXCX
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BM1IS5901280363, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1797902308; bh=jlEb111A+ZlbZgR0kAIUSH2f1Mfara+g2ovdLImCpxk=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=EkNogXCX5l/EkNYVT4kW7VE/KinwPuiDIkxnyouIWYHaMHrg0zDUl6YtX/xO/PyjU
	 tjO9lyZFnV1IsT4r9iLD282D84rLSQCPBQk8PJq2cCVcLY7qWQvio7+2o4pKeo6AtQ
	 Tmy7Mr31+8IYrsbFB7zMuXkBBLYju/hbEzu0i8CpuPLxhy8r1wnCkxf7n1DoCe/PjI
	 nLhcJgCOiW3Zusz4VycltXeBWfcTH0vQ1NDdoczqyprpeh7IS4JeE7FyR1i8LVShLu
	 OQ1z4MQHMZ2GbMWoRTXva50ABwrhl9gABOipljTews9ai1b6BrQFY4A18oKfi/pKPw
	 gslvn2SRCzBTg==
Received: from mail.realtek.com (rtkexhmbs03.realtek.com.tw[10.21.1.53])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BM1IS5901280363
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Tue, 22 Dec 2026 09:18:28 +0800
Received: from RTKEXHMBS05.realtek.com.tw (10.21.1.55) by
 RTKEXHMBS03.realtek.com.tw (10.21.1.53) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 09:18:29 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS05.realtek.com.tw (10.21.1.55) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 09:18:28 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3%10]) with mapi id
 15.02.2562.058; Tue, 22 Dec 2026 09:18:28 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Jeremy Fareau <jeremy.fareau@gmail.com>, Luka Gejak <luka.gejak@linux.dev>
CC: "linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>,
	Bitterblue Smith <rtl8821cerfe2@gmail.com>, "stable@vger.kernel.org"
	<stable@vger.kernel.org>
Subject: RE: [PATCH rtw-next v2] wifi: rtw88: restore the control frame filter
 after restart in monitor mode
Thread-Topic: [PATCH rtw-next v2] wifi: rtw88: restore the control frame
 filter after restart in monitor mode
Thread-Index: AQHdkRcF96QJ8JmZ5kKth2+FHJWWQbdmsQgAgAAJD4CAAYf9YA==
Date: Tue, 22 Dec 2026 01:18:28 +0000
Message-ID: <fc6189be3d31497388155ec9c4f630c2@realtek.com>
References: <20261221092130.278246-1-luka.gejak@linux.dev>
 <20261221095355.59807-1-jeremy.fareau@gmail.com>
In-Reply-To: <20261221095355.59807-1-jeremy.fareau@gmail.com>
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

Jeremy Fareau <jeremy.fareau@gmail.com> wrote:
> On Mon, 21 Dec 2026 11:21, Luka Gejak <luka.gejak@linux.dev> wrote:
> > What happens if the user brings up the first monitor interface without
> > the control flag? mac80211 calls configure_filter() with FIF_CONTROL cl=
ear,
> > but then calls config() with IEEE80211_CONF_MONITOR set. On an 8812AU
> > this changes the filter from 0x0400 to 0xffff and the user starts
> > receiving control frames even though they haven't requested them.
> >
> > I think the same applies to your question about two monitor interfaces.
> > Once the last monitor requesting control frames goes away, we should
> > restore the normal filter.
> >
> > Maybe we could remember the FIF_CONTROL state from configure_filter()
> > in a flag as discussed for v1, and use that when restoring the register
> > after power on.
>=20
> Hi Luka,
>=20
> Thanks for the review.
>=20
> You are right: with v2, a monitor interface without the control flag
> still receives control frames. I forced 0xffff in monitor mode after
> Ping-Ke's comment on v1, but your approach also answers my question
> about two monitor interfaces.

I missed monitor flags during v1 review.

>=20
> For v3, I would remember FIF_CONTROL in a flag in configure_filter(),
> and in config() on IEEE80211_CONF_CHANGE_MONITOR write 0xffff only if
> monitor mode is enabled and FIF_CONTROL was requested, otherwise
> hal.rxfltmap1.
>=20
> Ping-Ke, is that OK for you?

OK.=20


