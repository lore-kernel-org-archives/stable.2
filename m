Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798099584;
	b=xBvQfpE9H1qUuV39XuE8cxJ8jWGjVn+o8Ga1urAfrVBS8o2oYizyJVFYR5UWeqsDPEM8
	 cdtMMYzlzYVQ4ZsnohQN6q3eRkC2k0IcYhuKQfDJ5OfT6QHZHyjOKL4qXFYSxZCuBrNoj
	 gPkhoLedc7bKK1BhQUz8HDlWqw7DUBXNW+o/iUfJgan1Z/wejhIiDPLvKGzleADYQWhCN
	 TtQ5OmA1cPHVDMrDEzAE0nWos62ugAtSQDZI0ETBzjxKv+wHlu4IfpLMuuSTdstL/tfcY
	 VWmjgEAtHdzqnlo5B3jc7FhWjS8TjxJvQ4h8oOxVuwszFYtIdH8SZFiFOvWUldwo8NA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798099584;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:Message-ID:
	 References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=OHYEN911bMj/FIvHdvU6U7bUYVF1PdbCneZxYjBy+mE=;
	b=cOgWC4gCZzUZku2qq4wI4/RYDcOPyhbUCwOGrIhvNTnQQMFl6bFbCefFAD4ndlwHYXJg
	 cQcP46zBVwjwPlOeXcXgpH7FJbHjxP/gtfRTdBsiJ7rMnF3S1IFMuvZQzE+LseEaoJV6U
	 lMVlJAu4yOpvcv023Y1JFBraUZmpzmJu/0scK2dmDOaTzTc3AWIXuJ5UEoWfkO/ZTMmxK
	 OmBuhEYoF0iSdpXrrJxGpDJ8tf8nKg+yEkV8DuBiNbJU4uSelhnMSK33uzUFi5mbDMj64
	 Vxr89r9r4iH7TazLbeMbC3Z/Wr2Qo7AQNoTzdvFYFJwF0K2Et5m4YqmX27FX7w7U85A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=fhdG9Q7D;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4E8B606A31A;
	Thu, 24 Dec 2026 08:06:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4E8B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=fhdG9Q7D
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BO85p5O23250225, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1798099551; bh=OHYEN911bMj/FIvHdvU6U7bUYVF1PdbCneZxYjBy+mE=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=fhdG9Q7DdUgsDDMpkZynt+b5xGphA4EQP99TkLn1WH0eDiejks0X/EXUihzgFrdKa
	 hkG5aX3gwZytAw0drZm336wCAAgDiYcDkxwF/hCxpERKHDmGQXV1tL34wTWg7ws4GH
	 trRkLBKXEmP4O57yQ6Pq6U94N5y8Ah+Rxk3Uer59QUOOE3pVMnuEhDWa6jqWUa7XTx
	 orDINbWikW6QzDIVKD8DJ+GsEkFtp/687mieAN8LFptUeqq4DAkDQ5vxq2Z52mYZXL
	 94lj+HZqMCue0oIqmH+42QxAFXurigNPz1UxERgQIQxGoIeJDE7VPS3ZkOXrmnEoEZ
	 gZdBG+CWCO+rQ==
Received: from mail.realtek.com (rtkexhmbs02.realtek.com.tw[172.21.6.41])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BO85p5O23250225
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Thu, 24 Dec 2026 16:05:51 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS02.realtek.com.tw (172.21.6.41) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 24 Dec 2026 16:05:51 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::e1b8:2185:22f1:b5e3%10]) with mapi id
 15.02.2562.058; Thu, 24 Dec 2026 16:05:51 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Tristan Madani <tristmd@gmail.com>
CC: Chaoming_Li <chaoming_li@realsil.com.cn>, "John W . Linville"
	<linville@tuxdriver.com>, Larry Finger <Larry.Finger@lwfinger.net>,
	"linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>,
	"stable@vger.kernel.org" <stable@vger.kernel.org>, Tristan Madani
	<tristan@talencesecurity.com>
Subject: RE: [PATCH v2 wireless] wifi: rtlwifi: tighten IE parsing loop bounds
 in rtl_find_ie and rtl_find_221_ie
Thread-Topic: [PATCH v2 wireless] wifi: rtlwifi: tighten IE parsing loop
 bounds in rtl_find_ie and rtl_find_221_ie
Thread-Index: AQHdk0eFLCQUftT14E2/Q+QsC840eLdr1H8A
Date: Thu, 24 Dec 2026 08:05:50 +0000
Message-ID: <a2813e94d1fe496cb90aa9d3932b47d0@realtek.com>
References: <20260904084940.3885379-1-tristmd@gmail.com>
 <20261224013834.2535682-1-tristmd@gmail.com>
In-Reply-To: <20261224013834.2535682-1-tristmd@gmail.com>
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

Tristan Madani <tristmd@gmail.com> wrote:
> From: Tristan Madani <tristan@talencesecurity.com>
>=20
> rtl_find_ie() and rtl_find_221_ie() iterate over information elements
> in beacon frames using a loop condition of while (pos < end).  When
> only one byte remains (pos =3D=3D end - 1), the loop body accesses pos[1]
> which reads one byte beyond the validated buffer boundary.
>=20
> In rtl_find_221_ie(), when the last byte happens to be 0xDD (221), the
> code passes out-of-bounds data to rtl_chk_vendor_ouisub() before the
> bounds check can prevent the access.
>=20
> Tighten the loop condition to while (pos + 2 <=3D end) to ensure that at
> least the IE id and length bytes are within bounds before any access.
> Additionally, in rtl_find_221_ie(), move the full IE bounds check before
> the vendor-specific processing and require length >=3D 3 for the OUI used
> by rtl_chk_vendor_ouisub().
>=20
> Fixes: acd48572c396 ("rtlwifi: Change base routines for addition of rtl81=
92se and rtl8192de")
> Signed-off-by: Tristan Madani <tristan@talencesecurity.com>

Acked-by: Ping-Ke Shih <pkshih@realtek.com>


