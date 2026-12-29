Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798547096;
	b=BXtWMDh4mPivqgeFiVot4Vo+TZsS4zpk57i2Cak+OSgERu5W2YIQ+YjRgV9etkpyu5o2
	 gRYjxklKWMWoIIvibM51kTO+ht9QlNRjf+E4bJwUnKVJMbYtGm7eRz9LjTuKiwIyUG/oV
	 ByCDCrXZg5OKh3oUDSthfvasO+SGHsbJYRMYOComdGTwSIpCJuP9wG+EjOfXTrCOCAOlw
	 1QObErCRUE5qmG5Gii63ExzjvJ6/miR0ceEWZp7NDyfj+hrQIW4h9Hye+tFnqa3X9CG5x
	 zvqBqrU6aBEKT3IIki3/ENPItCdpOGqwy7GehChqw2AG1ZbQd6vrcUoe3Y068G/c2hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798547096;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=oFNHAT/kd9xlHKGV0W+2W/CVN24FR9FAHUTW1phLHco=;
	b=bUN1kUlG/ciTs5CIh3Cjknkheq0vaOT+dzy2Ov3uNGxGpPz46LWO3+WbcmDd9ZHHC3/D
	 63Ykoe5DzW2RqrNmjDRIKRKyVuxmNW9yVRIRJV1g7xQpq+TePds3Rcw/9dONTMGkzeua/
	 2OZPgKW+eaH3JopHdyQCu0QN4jVhBJ7Gh0NjngUnpUrAj62Ssl2yvA1a1+DBAyiQsCF9/
	 lVZAE39O2jV4JYNwPn6qPf4cSrFmwKoxPOYalWnwNiD+tY4pZecl5G/P55lXHiAYXdB4Q
	 dcWgIkRMyLFnMCyF/xKM+bcAM1H5KWN4UQUuTXGbrRgSTcMmxeceQJlR3S6peHB7i5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=DcNHXWVb;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 775B5606A31F;
	Tue, 29 Dec 2026 12:24:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 775B5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=DcNHXWVb
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6BTCORNx83276125, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1798547067; bh=oFNHAT/kd9xlHKGV0W+2W/CVN24FR9FAHUTW1phLHco=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=DcNHXWVbXAuV14sTnHJTRHwyNOxIBdy03DSu8cRBZJBE40IA+393xyfTnyDp+zCSc
	 N6sFkq40iAJTepqq21c5ahW7tmadeplaMNY2LjGO7FZvGYe8bA9/8J9bXSZ7xMVIr5
	 9lOqKwX+WpnyBsygyu+p5l937gGhSwPLowBShQId3YGInvF6V3dax4yyNlKXNRLvHx
	 pO8hk4iueNzHRBuNGijiVozzztsusDM8YxMZ2mPKjuGaS/cnmEywPIZWE6BTboBlDC
	 XT4GEOC17tOaPgIsQH/euPmoU1eyakpDMZNun1yfGu5sHUDfosY3NqNdbQjjC7E3+p
	 f5F9SoAUztczA==
Received: from mail.realtek.com (rtkexhmbs02.realtek.com.tw[172.21.6.41])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6BTCORNx83276125
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Tue, 29 Dec 2026 20:24:27 +0800
Received: from RTKEXHMBS05.realtek.com.tw (10.21.1.55) by
 RTKEXHMBS02.realtek.com.tw (172.21.6.41) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 29 Dec 2026 20:24:27 +0800
Received: from RTKEXHMBS03.realtek.com.tw (10.21.1.53) by
 RTKEXHMBS05.realtek.com.tw (10.21.1.55) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 29 Dec 2026 20:24:26 +0800
Received: from RTKEXHMBS03.realtek.com.tw ([::1]) by
 RTKEXHMBS03.realtek.com.tw ([fe80::8451:22aa:4043:1ecd%9]) with mapi id
 15.02.2562.058; Tue, 29 Dec 2026 20:24:26 +0800
From: Hayes Wang <hayeswang@realtek.com>
To: Linmao Li <lilinmao@kylinos.cn>, Vladimir Timofeenko
	<vladimir@vtimofeenko.com>
CC: "netdev@vger.kernel.org" <netdev@vger.kernel.org>,
	"linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>, Paolo Abeni
	<pabeni@redhat.com>, nic_swsd <nic_swsd@realtek.com>,
	"stable@vger.kernel.org" <stable@vger.kernel.org>,
	"regressions@lists.linux.dev" <regressions@lists.linux.dev>
Subject: RE: [REGRESSION] r8152: RTL8156B never gets carrier after "r8152: Use
 BMSR to detect the link state"
Thread-Topic: [REGRESSION] r8152: RTL8156B never gets carrier after "r8152:
 Use BMSR to detect the link state"
Thread-Index: AQHdjzm11UK4GnHbM0WQDMOKjbY9S7dmRF8AgA26mOA=
Date: Tue, 29 Dec 2026 12:24:26 +0000
Message-ID: <1c40ab689d4142c1a47a7593ec9998e9@realtek.com>
References: <7069e172-9bbb-4043-9474-fabb27681101@vtimofeenko.com>
 <24a45d2b-36fb-4a74-90b4-e73e558cc456@kylinos.cn>
In-Reply-To: <24a45d2b-36fb-4a74-90b4-e73e558cc456@kylinos.cn>
Accept-Language: zh-TW, en-US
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

TGlubWFvIExpIDxsaWxpbm1hb0BreWxpbm9zLmNuPg0KPiBTZW50OiBNb25kYXksIERlY2VtYmVy
IDIxLCAyMDI2IDEwOjM5IEFNDQpbLi4uXQ0KPiBUaGFua3MgZm9yIHRoZSByZXBvcnQgYW5kIGZv
ciB0ZXN0aW5nIHRoZSByZXZlcnQsIGFuZCBzb3JyeSBmb3IgdGhlIGJyZWFrYWdlLiBJDQo+IHdp
bGwgc2VuZCBhIHJldmVydCBvZiA4NWI0YmM3OWRkZTcgdG8gbmV0IHdpdGggQ2M6IHN0YWJsZSwg
c2luY2UgcmVzdG9yaW5nIHRoZQ0KPiBsaW5rIG1hdHRlcnMgbW9yZSB0aGFuIHRoZSBzcGVlZCBy
ZXBvcnRpbmcgaXQgZml4ZWQuDQo+IA0KPiBUaGUgcGF0Y2ggb25seSB0dXJucyB0aGUgY2Fycmll
ciBvbiB3aGVuIEJNU1JfTFNUQVRVUyBpcyBzZXQ7DQo+IFBMQV9QSFlTVEFUVVMganVzdCB0cmln
Z2VycyBhIHJlY2hlY2suIElmIEJNU1Iga2VlcHMgcmVwb3J0aW5nIGxpbmsgZG93biBvbg0KPiB0
aGlzIGRldmljZSwgdGhlIGNhcnJpZXIgbmV2ZXIgY29tZXMgdXAsIHdoaWNoIGZpdHMgd2hhdCB5
b3Ugc2VlLiBZb3VyIGV0aHRvb2wNCj4gb3V0cHV0IGFsc28gc2hvd3MgIkF1dG8tbmVnb3RpYXRp
b246IG9mZiIgYW5kDQo+ICJEdXBsZXg6IEhhbGYiIGV2ZW4gb24gdGhlIGdvb2Qga2VybmVsLCB3
aGljaCBjb21lIGZyb20gQk1DUiwgc28gdGhlIFBIWQ0KPiByZWdpc3RlcnMgbWF5IG5vdCByZWZs
ZWN0IHRoZSBsaW5rIGhlcmUuDQo+IA0KPiBUbyBjb25maXJtLCBjb3VsZCB5b3Ugc2VuZCB0aGUg
b3V0cHV0IG9mICJtaWktdG9vbCAtdnYgcGh5LWxhbiIgd2l0aCB0aGUgY2FibGUNCj4gY29ubmVj
dGVkIG9uIGJvdGggdGhlIGdvb2QgYW5kIGJhZCBrZXJuZWxzPyBJZiBpdCByZXBvcnRzICJObyBN
SUkgdHJhbnNjZWl2ZXINCj4gcHJlc2VudCIsIHBsZWFzZSBpbmNsdWRlIHRoYXQgb3V0cHV0IHRv
by4NCj4gDQo+IEhheWVzLCBpcyBCTVNSX0xTVEFUVVMgcmVsaWFibGUgb24gdGhlIFJUTDgxNTZC
LCBhdCBsZWFzdCB3aXRob3V0IHRoZQ0KPiBydGw4MTU2Yi0yLmZ3IGZpcm13YXJlIHBhdGNoPw0K
DQpJIGNhbid0IHJlcHJvZHVjZSB0aGUgaXNzdWUgd2l0aCBvciB3aXRob3V0IHJ0bDgxNTZiLTIu
ZncuDQpJIHdpbGwgZG8gbW9yZSB0ZXN0IGFib3V0IHRoaXMuDQoNCkJlc3QgUmVnYXJkcywNCkhh
eWVzDQoNCg==
