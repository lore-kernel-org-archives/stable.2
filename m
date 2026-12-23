Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=60.251.196.230
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798002952;
	b=OHjyMT+A29CzN5o9HYWLzKeIpQbuAwF5LPjN0IEXrBFOipFQ/QjxBauN0xk8Oh5tgKZI
	 CAH/S5pNzYbnrM4DvAhpTtmqfTdu/jLCmoirB9oPC25yhE2gQ10M7zzJ2vji4mUvwrm66
	 SSl2xK1k/4Onz3ynWsVw5ica+ziPzLOHypisLm6RW1K4aEvmh4dHBzrZHnGFuP3ArGWZk
	 0aNoCu+HCEnu03cWAiRtPhb15Z9VqCVh8bPsxuh4p7bQ/soE+CdtKUJRLytUyB5u/R+Yg
	 1dXQOLUBLazQIfKB9dqnp8wkO941xIRR0H2BZiMP/c9h3fJGxEMF8ZA3aXvcO7MR2DA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798002952;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 Received:Received:Received:Received:From:To:CC:Subject:Thread-Topic:
	 Thread-Index:Date:Message-ID:References:In-Reply-To:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-originating-ip:x-tm-snts-smtp:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-MAIL;
	bh=5KGhB1P+ZbUv1pV7eYtS+ZUlIC1hwMsItRjd9NcoAlw=;
	b=UGRflI1uAnRJKH1pWajiDrSJbwuF5T/ULIm79hG0i+1jwq9k5FzcgKnCU6ZzS+ZTkJdk
	 a04VfCWLLDdlOTgxHu15R40CsgxKTNi84LgaZimWl+oZ+EL3by96NiC5QedJccSsxxZpH
	 VhOFoQ1BPlQDzs5cRqDqcWu6+lBCfpZSi8p2yYstisEWFOBy+r7m703P4o8beJf3L72Pf
	 ooLjLRCtB2j1/r86Q0eDju8yZH07G3V4SHYq2flU4VelQ2pZiE9Z0eq9icKtZ5DfrTmY/
	 Nw9XLsYm6sBApxZGcpOPiqgr2bnBn9yC2GwuUEKxHb1sg+JLgQf3tQMwkT/lXsBpyUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ite.com.tw;
	spf=pass smtp.mailfrom=ite.com.tw;
	dkim=pass header.d=ite.com.tw header.i=@ite.com.tw header.a=rsa-sha256 header.s=dkim header.b=ikD3osLu;
	arc=none smtp.remote-ip=60.251.196.230
Received: from ironport.ite.com.tw (itemail.ite.com.tw [60.251.196.230])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45B1A606A31A;
	Wed, 23 Dec 2026 05:15:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45B1A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ite.com.tw
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ite.com.tw
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ite.com.tw header.i=@ite.com.tw header.a=rsa-sha256 header.s=dkim header.b=ikD3osLu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=ite.com.tw; s=dkim;
  h=from:to:cc:subject:date:message-id:references:
   in-reply-to:content-transfer-encoding:mime-version;
  bh=5KGhB1P+ZbUv1pV7eYtS+ZUlIC1hwMsItRjd9NcoAlw=;
  b=ikD3osLudiagyTqkvWiSlmg1AwldftlXeCXQNcMw8bNr96tt9O+ijgGz
   N6QE6H0BkFlGgFoPErOYU6kAiwF1yEtdV/KufI12zl6ZhUaX/rROTavFq
   oQ4miF5WEYPw5D2qg340fHCJnEhjDKzmxmKCmv6XLSebTsO1P+b3K/LMB
   4PFFNPMwEdaixHZqlugThoXWjzj4a7kxzB0T0MXvc+MriRS8hgzVCs8JU
   166FwrVk9xh7w4lS2nFaAnM75700Xd7xSLLEUSHinBGIbDJPfBfyX+csE
   OjW0y2eBMyiPQQS4hyS3RLB3abB+wH/dNqPIXU1ZazZnBOkyT6HiQ4xny
   w==;
X-CSE-ConnectionGUID: uU0AewTRRgCEKPxfV7ufQA==
X-CSE-MsgGUID: Jx0Tm0hUTeCSeYAmnfAz8Q==
Received: from unknown (HELO mse.ite.com.tw) ([192.168.35.30])
  by ironport.ite.com.tw with ESMTP; 23 Dec 2026 13:15:42 +0800
Received: from hscmail1.internal.ite.com.tw (HSCMAIL1.internal.ite.com.tw [192.168.35.58])
	by mse.ite.com.tw with ESMTP id 6BN5FaAj029164;
	Wed, 23 Dec 2026 13:15:36 +0800 (+08)
	(envelope-from amber.kao@ite.com.tw)
Received: from HSCMAIL1.internal.ite.com.tw (192.168.35.58) by
 HSCMAIL1.internal.ite.com.tw (192.168.35.58) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 23 Dec 2026 13:15:35 +0800
Received: from HSCMAIL1.internal.ite.com.tw ([fe80::d4ad:7d1f:bb56:79ee]) by
 HSCMAIL1.internal.ite.com.tw ([fe80::d4ad:7d1f:bb56:79ee%6]) with mapi id
 15.02.2562.058; Wed, 23 Dec 2026 13:15:35 +0800
From: <amber.kao@ite.com.tw>
To: <acelan@gmail.com>, <heikki.krogerus@linux.intel.com>,
        <gregkh@linuxfoundation.org>, <jeson.yang@ite.com.tw>,
        <Yaode.Fang@ite.com.tw>
CC: <akuchynski@chromium.org>, <bleung@chromium.org>,
        <yuanhsinte@chromium.org>, <jacob@riff.dk>, <johan@kernel.org>,
        <pooja.katiyar@intel.com>, <linux@roeck-us.net>,
        <linux-usb@vger.kernel.org>, <acelan.kao@canonical.com>,
        <stable@vger.kernel.org>
Subject: RE: [PATCH v6 2/2] usb: typec: ucsi: recover from silent PPM
 completion in sync_control
Thread-Topic: [PATCH v6 2/2] usb: typec: ucsi: recover from silent PPM
 completion in sync_control
Thread-Index: AQHdj4EnCGr2mFr78UKNP+u2xtRus7dp8tOA
Date: Wed, 23 Dec 2026 05:15:35 +0000
Message-ID: <2d6f20e46be84b24ab9bc10692cdc002@ite.com.tw>
References: <20261219062051.2858761-1-acelan@gmail.com>
 <20261219062051.2858761-2-acelan@gmail.com>
In-Reply-To: <20261219062051.2858761-2-acelan@gmail.com>
Accept-Language: en-US
Content-Language: zh-TW
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-tm-snts-smtp: F5F561777722327DCFDA85AD42DB3A25A3F001A9C37F4AADE7C935441AC1E8D02002:8
Content-Type: text/plain; charset="big5"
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
X-MAIL:mse.ite.com.tw 6BN5FaAj029164

T24gU2F0LCBEZWMgMTksIDIwMjYgYXQgMDI6MjA6NTFQTSArMDgwMCwgQ2hpYS1MaW4gS2FvIChB
Y2VMYW4pIHdyb3RlOg0KPiB1Y3NpX2l0ZXBkJ3MgLT5wb2xsX2NjaSgpIGFja25vd2xlZGdlcyB0
aGUgY29udHJvbGxlciBhbGVydCwgc28gcG9sbGluZw0KPiBvbiBhIHRpbWVvdXQgd291bGQgdGFr
ZSBhIGNvbm5lY3RvciBjaGFuZ2UgdGhhdCBkb2VzIG5vdCBjb21wbGV0ZSB0aGUNCj4gY29tbWFu
ZCBhd2F5IGZyb20gaXRzIElSUSB0aHJlYWQuICBBZGQgdGhlIFVDU0lfTk9fVElNRU9VVF9QT0xM
IHF1aXJrDQo+IGFuZCBzZXQgaXQgZm9yIHVjc2lfaXRlcGQuDQoNCkNvbmZpcm1lZCwgdGhlIHF1
aXJrIGlzIGNvcnJlY3QgZm9yIHVjc2lfaXRlcGQuDQoNCkFja2VkLWJ5OiBBbWJlciBLYW8gPGFt
YmVyLmthb0BpdGUuY29tLnR3Pg0K
