Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796525875;
	b=iKE4IXxHcGjSoGdzHryPsjD92iEPpvTLh9Vfn3CwgDLlAk7VfIM4u+9ew9VC33UNuLzK
	 gkX1gcLBtj7fWDc5aOYsRD8TIYMlTthmfKDGVM1bhWCppmRYxspkTKKrJwWb2W+UkXjk3
	 qrmLJc9ev2PJbGt99sluplJSJ6oRwuQovpM3TJFSXuzrj1i82pUaejB0rAX7X2kvV4K1d
	 3JazP+fX8L0+n+YhL1TqWHnB2/PywBWomQQOe3ERrila30YNLtIVSTscH4GQMDsrz9NhY
	 Xu2AIEXSD+LiCyQI1+KV59jo3Sa2dhPxZifNgejxXD/4pAeCB1xXlDWF9ET8JIGQvuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796525875;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:Message-ID:
	 References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=UuMUApkdJ89h07cEEmfGyNwz04X14+zBQl9SkidGN5E=;
	b=08/jLOZwg4HxeJM9GPtRpAmTfnZ1Q5K/KVNf3s7jg/2DlhrjOJfmP/dEAc2ips+Djzzc
	 VG2rSovbC36meK8Ibh+/AywyLp7K+cyKHSj+GzI/TGp8dVMXYVDrPhJeSD+yqo6KxJ80J
	 Bc1bp68lUnCZMiV8jJBYWdad9WTAXXzFVnDqd1ee0MZOY0N7O/6dUN8zbktemk/RzuCR9
	 bG4xUrtVx+I8idm9TV0k+5sIfhAV9OAYvn7Kguy0/srsoXaI8qpBI1GE0SNlggX0O/6F6
	 u4KzYbhwc4IIaOOtfuyEeYy8nSBFPYEowF/y6q7YD2j49fx7BMTQWb9E4t+q81YuKVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=nu8eq0Fe;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81146606A31F;
	Sun,  6 Dec 2026 02:57:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81146606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=nu8eq0Fe
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6B62vgUQ34050686, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1796525862; bh=UuMUApkdJ89h07cEEmfGyNwz04X14+zBQl9SkidGN5E=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=nu8eq0Fe7KZ302BlwHHgQoG3rfYDZN3+RjxAxMSOLQw0h5E33zTXQwIyD5U//zKwB
	 9o1QjxxxRy6AF+jBM9aQravgUoWnHApTdns+qyGkeBmmJql0YSmcnC9mm37Y5G6HeE
	 2Cx9uG7e+ElTxl+Yk4ZHRP4xdgRpusbfTSxlLgX6CO4/TBvazx8RjgyJvLoCKRm1va
	 01/VPoVqx5OibwgILN+0knFsavtv1Bqq9yWbRicupwbERSMCTAdYuh4CvBSkcakOJi
	 Y0otmxYo0+5Hzfy/bBQ83xh0zD0l3L1BMAaA+P1MOLBNCXI6mggmOs+yA4lwUgkGjf
	 85UWgSYCn6zxQ==
Received: from mail.realtek.com (rtkexhmbs04.realtek.com.tw[10.21.1.54])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6B62vgUQ34050686
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Sun, 6 Dec 2026 10:57:42 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS04.realtek.com.tw (10.21.1.54) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Sun, 6 Dec 2026 10:57:42 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef%10]) with mapi id
 15.02.2562.056; Sun, 6 Dec 2026 10:57:42 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Luka Gejak <luka.gejak@linux.dev>
CC: Kalle Valo <kvalo@kernel.org>, Yan-Hsuan Chuang <yhchuang@realtek.com>,
	"linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>,
	=?utf-8?B?UGFibG8gTWFydMOtbmV6IFLDrW9z?= <pabloriosmartinez@gmail.com>,
	"stable@vger.kernel.org" <stable@vger.kernel.org>
Subject: RE: [PATCH rtw-next] wifi: rtw88: fix coexistence setup for 5 GHz
 authentication
Thread-Topic: [PATCH rtw-next] wifi: rtw88: fix coexistence setup for 5 GHz
 authentication
Thread-Index: AQHdhRRn/B/UUC+Obkq4RXKSkrkJp7dPUEyQ
Date: Sun, 6 Dec 2026 02:57:42 +0000
Message-ID: <a373bc703fcf4ffab74861176117cd4e@realtek.com>
References: <20261205235716.66066-1-luka.gejak@linux.dev>
In-Reply-To: <20261205235716.66066-1-luka.gejak@linux.dev>
Accept-Language: en-US, zh-TW
Content-Language: zh-TW
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

THVrYSBHZWphayA8bHVrYS5nZWpha0BsaW51eC5kZXY+IHdyb3RlOg0KPiBAQCAtNzMxLDcgKzcz
MSwxMCBAQCBzdGF0aWMgdm9pZCBydHdfb3BzX21nZF9wcmVwYXJlX3R4KHN0cnVjdCBpZWVlODAy
MTFfaHcgKmh3LA0KPiANCj4gICAgICAgICBtdXRleF9sb2NrKCZydHdkZXYtPm11dGV4KTsNCj4g
ICAgICAgICBydHdfbGVhdmVfbHBzX2RlZXAocnR3ZGV2KTsNCj4gLSAgICAgICBydHdfY29leF9j
b25uZWN0X25vdGlmeShydHdkZXYsIENPRVhfQVNTT0NJQVRFX1NUQVJUKTsNCj4gKyAgICAgICBp
ZiAocnR3ZGV2LT5oYWwuY3VycmVudF9iYW5kX3R5cGUgPT0gUlRXX0JBTkRfNUcpDQo+ICsgICAg
ICAgICAgICAgICBydHdfY29leF9jb25uZWN0X25vdGlmeShydHdkZXYsIENPRVhfQVNTT0NJQVRF
XzVHX1NUQVJUKTsNCj4gKyAgICAgICBlbHNlDQo+ICsgICAgICAgICAgICAgICBydHdfY29leF9j
b25uZWN0X25vdGlmeShydHdkZXYsIENPRVhfQVNTT0NJQVRFX1NUQVJUKTsNCg0KRm9yIHRoZSBG
SU5JU0ggY2FzZSwgc2hvdWxkIGl0IGFkZCBDT0VYX0FTU09DSUFURV81R19GSU5JU0g/DQoNCj4g
ICAgICAgICBydHdfY2hpcF9wcmVwYXJlX3R4KHJ0d2Rldik7DQo+ICAgICAgICAgbXV0ZXhfdW5s
b2NrKCZydHdkZXYtPm11dGV4KTsNCj4gIH0NCj4gLS0NCj4gMi41Ni4xDQoNCg==
