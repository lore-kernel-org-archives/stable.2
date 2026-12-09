Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=211.75.126.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796800996;
	b=ZS5u+riGgDRN51urTDsO0nEA/55+UnW1a36DKM5K/n25QQY+XXMl6ufMXkm4x4qghFNh
	 qTAGPCC2J2ep82nQckumNZl7dYlNjiHzCpwrafHhELNTMU/cO4f9ldWykEVFGpWMapVrx
	 47/Hjui8pz/IalE47yjvi1XUK4z8Su0LdW5R4tJXWdfkB0kPchLNHh9+tOXCl49bA2o/1
	 ETQ5DI61FhkMR3UI+wWeiBDb32CQ9CXVPfk+mGFpKkwzMcxIEjXAGBfOutxgfV4ZkYbr/
	 i1v82rtfvv4Ph9SekZqotN2SQKnc31aSut+FAVJilQ8RjJ4UD00MMlFzUHNXAgsbj2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796800996;
	h=DMARC-Filter:X-SpamFilter-By:DKIM-Signature:Received:Received:
	 Received:Received:From:To:CC:Subject:In-Reply-To:References:
	 Content-Type:MIME-Version:Content-Transfer-Encoding:Message-ID:Date;
	bh=jd8mPSYcRFe2z8EfZLtPvbOesQY5H/AT7VlG7SaQvSM=;
	b=3NcfY6b6MJy9W2u/MTwLc5hkInMmqa6UJsXBRH36GlE65Y3xZAue7lVW7IJBI/cEJXxz
	 qfhjpN2PWMmjY0JAU2sY3MUllmnKFvhXuQxRjqisZTTVGLByq9qqH7goJUcj5zEjdv+l4
	 qXh1j95sGHPmywBs9zpa7uvj1zUBJHepvWmb1vkK5NccSy0pSSudhE3Hb3BGaYwTWlIIo
	 rxnWhgzcefeu2wPuROu1+swWB5lKNx7/1qgpFveTtU5q1Por3RGY4mEe7VuJw67QYY+3u
	 IAEpTaV43iyPHZlyV+kxfNfC06n2q5RqZUYTdl5ystmqBQ6WqGAODQY5+2FzWZByN/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=realtek.com;
	spf=pass smtp.mailfrom=realtek.com;
	dkim=pass header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=rvIrKfIa;
	arc=none smtp.remote-ip=211.75.126.72
Received: from rtits2.realtek.com.tw (rtits2.realtek.com [211.75.126.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A829B606A31D;
	Wed,  9 Dec 2026 07:23:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A829B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=realtek.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=realtek.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=realtek.com header.i=@realtek.com header.a=rsa-sha256 header.s=dkim header.b=rvIrKfIa
X-SpamFilter-By: ArmorX SpamTrap 5.80 with qID 6B97MxluE2560781, This message is accepted by code: ctloc85258
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=realtek.com; s=dkim;
	t=1796800980; bh=jd8mPSYcRFe2z8EfZLtPvbOesQY5H/AT7VlG7SaQvSM=;
	h=From:To:CC:Subject:In-Reply-To:References:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Message-ID:Date;
	b=rvIrKfIa0gBa83oKafMsHTIzwIXnp/7epmFHDR4Ncp8IM6p00bmY9vLp0Gy/ex5+w
	 6g+2xeLiz2LuGPF+h6U0hatDeHs3VngYryNB2ba9Y4V/Kj4cV6QOUqbJVdty6JVei3
	 XqRr0BhwJOxZPO90ro29ZLkeYbvY3NfmfYaTwjbUg2ZVe+eM5A50lsXncBGXMojjz+
	 B1/3Jwn7O+Wi9HPd/MA68/nwl/fbg8u1931EtFQrgVCbclNMfm1i+EHAIhQXB0XFla
	 OV68Pgj5OGcF8S7z8U3mJopyj87V6ouBCdcU/ehtioZtPM9BVmkSAQNPxhMQ/1tBV1
	 j2DsYeFFXjcjA==
Received: from mail.realtek.com (rtkexhmbs02.realtek.com.tw[172.21.6.41])
	by rtits2.realtek.com.tw (8.15.2/3.29/5.94) with ESMTPS id 6B97MxluE2560781
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=FAIL);
	Wed, 9 Dec 2026 15:22:59 +0800
Received: from RTKEXHMBS05.realtek.com.tw (10.21.1.55) by
 RTKEXHMBS02.realtek.com.tw (172.21.6.41) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 9 Dec 2026 15:22:59 +0800
Received: from RTKEXHMBS06.realtek.com.tw (10.21.1.56) by
 RTKEXHMBS05.realtek.com.tw (10.21.1.55) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Wed, 9 Dec 2026 15:22:59 +0800
Received: from [127.0.1.1] (172.21.40.75) by RTKEXHMBS06.realtek.com.tw
 (10.21.1.56) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56 via Frontend
 Transport; Wed, 9 Dec 2026 15:22:53 +0800
From: Ping-Ke Shih <pkshih@realtek.com>
To: Luka Gejak <luka.gejak@linux.dev>, Ping-Ke Shih <pkshih@realtek.com>
CC: Kalle Valo <kvalo@kernel.org>, Yan-Hsuan Chuang <yhchuang@realtek.com>,
	<linux-wireless@vger.kernel.org>, Luka Gejak <luka.gejak@linux.dev>,
	=?utf-8?b?UGFibG8gTWFydMOtbmV6IFLDrW9z?= <pabloriosmartinez@gmail.com>,
	<stable@vger.kernel.org>
Subject: Re: [PATCH rtw-next v2] wifi: rtw88: fix coexistence setup for 5 GHz authentication
In-Reply-To: <20261207073351.774514-1-luka.gejak@linux.dev>
References: <20261207073351.774514-1-luka.gejak@linux.dev>
Content-Type: text/plain; charset="utf-8"
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Message-ID: <867332f3-5605-41d0-b9b7-fd2da00357f5@RTKEXHMBS06.realtek.com.tw>
Date: Wed, 9 Dec 2026 15:22:53 +0800

THVrYSBHZWphayA8bHVrYS5nZWpha0BsaW51eC5kZXY+IHdyb3RlOgoKPiBydHc4OCBzZWxlY3Rz
IHRoZSAyLjQgR0h6IGNvZXhpc3RlbmNlIHBhdGggYmVmb3JlIGF1dGhlbnRpY2F0aW9uIGV2ZW4K
PiBvbiA1IEdIei4gVGhpcyBjYW4gcHJldmVudCBhdXRoZW50aWNhdGlvbiwgYXMgc2VlbiBvbiBh
biBSVEw4ODIyQkUuCj4gCj4gU2VsZWN0IHRoZSBzdGFydCBub3RpZmljYXRpb24gZm9yIHRoZSBj
dXJyZW50IGJhbmQuIE9uIGNvbXBsZXRpb24sCj4gQ09FWF9BU1NPQ0lBVEVfRklOSVNIIGNsZWFy
cyB0aGUgY29ubmVjdGlvbiBmbGFncyBhbmQgcnVucyBjb2V4aXN0ZW5jZQo+IHdpdGggQ09FWF9S
U05fMkdDT05GSU5JU0guIFRoYXQgcmVhc29uIHVzZXMgdGhlIGN1cnJlbnQgYmFuZCwgc28gdGhl
Cj4gZmluaXNoIHBhdGggYWxyZWFkeSBzZWxlY3RzIDUgR0h6IGNvZXhpc3RlbmNlIG9uIDUgR0h6
Lgo+IAo+IEZpeGVzOiA0MTM2MjE0ZjdjNDYgKCJydHc4ODogYWRkIEJUIGNvLWV4aXN0ZW5jZSBz
dXBwb3J0IikKPiBSZXBvcnRlZC1ieTogUGFibG8gTWFydMOtbmV6IFLDrW9zIDxwYWJsb3Jpb3Nt
YXJ0aW5lekBnbWFpbC5jb20+Cj4gQ2xvc2VzOiBodHRwczovL2xvcmUua2VybmVsLm9yZy9saW51
eC13aXJlbGVzcy9DQUxUdmlEa0VXRVJQcnRjNTFXRkIxSzNTbjd3TGR0NlloQj1fQ2s0UHdCUGRM
Y29qQlFAbWFpbC5nbWFpbC5jb20vCj4gQ2M6IHN0YWJsZUB2Z2VyLmtlcm5lbC5vcmcKPiBTaWdu
ZWQtb2ZmLWJ5OiBMdWthIEdlamFrIDxsdWthLmdlamFrQGxpbnV4LmRldj4KPiBBY2tlZC1ieTog
UGluZy1LZSBTaGloIDxwa3NoaWhAcmVhbHRlay5jb20+CgoxIHBhdGNoKGVzKSBhcHBsaWVkIHRv
IHJ0dy1uZXh0IGJyYW5jaCBvZiBydHcuZ2l0LCB0aGFua3MuCgozN2VmOTBmNDc3Mjggd2lmaTog
cnR3ODg6IGZpeCBjb2V4aXN0ZW5jZSBzZXR1cCBmb3IgNSBHSHogYXV0aGVudGljYXRpb24KCi0t
LQpodHRwczovL2dpdGh1Yi5jb20vcGtzaGloL3J0dy5naXQKCg==
