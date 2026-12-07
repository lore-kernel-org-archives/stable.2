Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796629026;
	b=sOf9Ge7/cjiGf+XrAJ8m4Nb46sf68RzLgxWTsZZXxsWkORcETeXsqftVlRtbKSLlvRWm
	 5oDQM6q+t4iXEgQPMb710nttbJ3gwCKmACnk6ihpcLXuDtFP6L+IkJVnLHroUU6PCZeo2
	 iKMSkKBCka3TRYkVuEo/qvY/0yOT9lnyN7vUiia2+VYlN0kNQ1WSZzubuFEgmSTKtg1n3
	 W8d2Gq8oyxgHI57kWt8IGTvFk/O16Jsha4MQK5SZptps/Z0ed4yD/pRoUv4K1g47kljTg
	 HB83EL4YrvWyKykM4dJHDcgBcZTSN+gunf78CyCgexp9EIcRlbYEfg9DnB7LytX1mXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796629026;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:Received:From:To:CC:Subject:Thread-Topic:Thread-Index:Date:
	 Message-ID:References:In-Reply-To:Accept-Language:Content-Language:
	 x-originating-ip:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=syv9c6nnf5c9Ms57PN6fh3cOiH/xxu+Xb9lW4Z9CYQ4=;
	b=n+sg+ojhTxqgjk8TaOGkaZMGvTXBQ8lMAi4p2OSpbOWLnrGOShW67eruDuuCg48kiFse
	 qb+okrihoZv9yqqtLPDJ4LZHcBiNN0J8bNfefxeuehHCRutbjiOvLXreWz3pByzShPe8I
	 DMBIhKh80DldoJqBLkrdtpsIvur1u9CuP9InJrlOu9zW4WbhRw+Om/ttHnv3ifMTfCAsk
	 R3q6xyOgqYYH53mBUeF9MBe/Bhv7QCqCmDLVoX7phTDu7QSRPwPv90m6cG7b1bD2nky4Z
	 60CtxjEV6JjjmZFZR2/Ry01GxY3lwg/PP0t2oe2UqSDLNQxn2ryWAlhSqKQJu+ZaxBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=jLZWFgEj;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 583C5606A31D;
	Mon,  7 Dec 2026 07:37:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 583C5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=jLZWFgEj
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6B77akvlF741215, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1796629007; bh=syv9c6nnf5c9Ms57PN6fh3cOiH/xxu+Xb9lW4Z9CYQ4=;
	h=From:To:CC:Subject:Date:Message-ID:References:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	b=jLZWFgEjfGu+UVMbsIsTZ1TSn2UQjtQe4flzQo88lTDUCicBQnHlGJuNfNHcwXcHM
	 7Qv4/7zfQbynUKb1I9JyXwFqxnq6yaacswXGbFkckXl8c14aQ0u25MmCV+7YtXCElN
	 LntBVUIWHktYzrdb22s6IKKXfccZkMDovI9Nrfls8tCMSPn6egX/6Z+THwk4HV1Qq+
	 j8isvBE0LpQa7JQLTmzNYG3URIPrv3xbM3DNKbS+9BByQMOSizExZZZtKy+4UboUMF
	 K3kFbCT1ywX1VWElMjtBrjjB/mS/r9C8zH8TgaBAJCYVZK56Zq5Xjy7l9ythrMxK4F
	 pQ4ODLIK7QtAg==
Received: from mail.realtek.com (rtkexhmbs03.realtek.com.tw[10.21.1.53])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6B77akvlF741215
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Mon, 7 Dec 2026 15:36:46 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS03.realtek.com.tw (10.21.1.53) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Mon, 7 Dec 2026 15:36:46 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS06.realtek.com.tw (10.21.1.56) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Mon, 7 Dec 2026 15:36:46 +0800
Received: from RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef]) by
 RTKEXHMBS06.realtek.com.tw ([fe80::eeeb:c765:ca73:5eef%10]) with mapi id
 15.02.2562.056; Mon, 7 Dec 2026 15:36:46 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Luka Gejak <luka.gejak@linux.dev>
CC: Kalle Valo <kvalo@kernel.org>, Yan-Hsuan Chuang <yhchuang@realtek.com>,
	"linux-wireless@vger.kernel.org" <linux-wireless@vger.kernel.org>,
	=?utf-8?B?UGFibG8gTWFydMOtbmV6IFLDrW9z?= <pabloriosmartinez@gmail.com>,
	"stable@vger.kernel.org" <stable@vger.kernel.org>
Subject: RE: [PATCH rtw-next v2] wifi: rtw88: fix coexistence setup for 5 GHz
 authentication
Thread-Topic: [PATCH rtw-next v2] wifi: rtw88: fix coexistence setup for 5 GHz
 authentication
Thread-Index: AQHdhh1U5hx9R5FhtkuaOjq+nOGDCLdRLwoQ
Date: Mon, 7 Dec 2026 07:36:46 +0000
Message-ID: <46ba060eb92d45408e7bae43f3d53489@realtek.com>
References: <20261207073351.774514-1-luka.gejak@linux.dev>
In-Reply-To: <20261207073351.774514-1-luka.gejak@linux.dev>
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

THVrYSBHZWphayA8bHVrYS5nZWpha0BsaW51eC5kZXY+IHdyb3RlOg0KPiBydHc4OCBzZWxlY3Rz
IHRoZSAyLjQgR0h6IGNvZXhpc3RlbmNlIHBhdGggYmVmb3JlIGF1dGhlbnRpY2F0aW9uIGV2ZW4N
Cj4gb24gNSBHSHouIFRoaXMgY2FuIHByZXZlbnQgYXV0aGVudGljYXRpb24sIGFzIHNlZW4gb24g
YW4gUlRMODgyMkJFLg0KPiANCj4gU2VsZWN0IHRoZSBzdGFydCBub3RpZmljYXRpb24gZm9yIHRo
ZSBjdXJyZW50IGJhbmQuIE9uIGNvbXBsZXRpb24sDQo+IENPRVhfQVNTT0NJQVRFX0ZJTklTSCBj
bGVhcnMgdGhlIGNvbm5lY3Rpb24gZmxhZ3MgYW5kIHJ1bnMgY29leGlzdGVuY2UNCj4gd2l0aCBD
T0VYX1JTTl8yR0NPTkZJTklTSC4gVGhhdCByZWFzb24gdXNlcyB0aGUgY3VycmVudCBiYW5kLCBz
byB0aGUNCj4gZmluaXNoIHBhdGggYWxyZWFkeSBzZWxlY3RzIDUgR0h6IGNvZXhpc3RlbmNlIG9u
IDUgR0h6Lg0KPiANCj4gRml4ZXM6IDQxMzYyMTRmN2M0NiAoInJ0dzg4OiBhZGQgQlQgY28tZXhp
c3RlbmNlIHN1cHBvcnQiKQ0KPiBSZXBvcnRlZC1ieTogUGFibG8gTWFydMOtbmV6IFLDrW9zIDxw
YWJsb3Jpb3NtYXJ0aW5lekBnbWFpbC5jb20+DQo+IENsb3NlczoNCj4gaHR0cHM6Ly9sb3JlLmtl
cm5lbC5vcmcvbGludXgtd2lyZWxlc3MvQ0FMVHZpRGtFV0VSUHJ0YzUxV0ZCMUszU243d0xkdDZZ
aEI9X0NrNFB3QlBkTGNvakJRQG1haWwuZ20NCj4gYWlsLmNvbS8NCj4gQ2M6IHN0YWJsZUB2Z2Vy
Lmtlcm5lbC5vcmcNCj4gU2lnbmVkLW9mZi1ieTogTHVrYSBHZWphayA8bHVrYS5nZWpha0BsaW51
eC5kZXY+DQoNCkFja2VkLWJ5OiBQaW5nLUtlIFNoaWggPHBrc2hpaEByZWFsdGVrLmNvbT4NCg0K
DQo=
