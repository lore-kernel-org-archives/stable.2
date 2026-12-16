Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=66.159.246.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797415595;
	b=VJ2o9z1+85EhIQ3or1tJfRVEvOuSftUg3xwSF4BYDpbTnpsXu6e3DQoQVK2HwI0yccZe
	 U5S4VzrfGhRp1kPhRwpRnAdy2YcCshdlHbFPE01KaafuqOsJJaLDQSbgpMLf94tmYeWif
	 O68eTe1k+Nh+8WycOUKBb1MkMVgJN8szO0ue5s6SmLJ5BVBO6dwGub/1epL4m9vahOeaN
	 lekh03WeE9GDRyzOQuJILW5gnPCJpjoQ30z4YPj/eKLsLr5f+63Uj6cUxnO4UAGiG+1ab
	 6p1eOs5y35++aOfsoTDPBLTid39947cfHKf8Ov4iaZ0xaaf/Grfml8EHVokX3vd1fbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797415595;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:From:
	 To:CC:Subject:Thread-Topic:Thread-Index:Date:Message-ID:References:
	 In-Reply-To:Accept-Language:Content-Language:X-MS-Has-Attach:
	 X-MS-TNEF-Correlator:x-originating-ip:Content-Transfer-Encoding:
	 MIME-Version:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 Content-Type;
	bh=FNYYFpgEL1oK9dHnu8kGl9ITlLl7iUvcjdZ2I4TvBAk=;
	b=edMEoBgZkkjZ34JdwlQzmxV5od48UaAQOTv2dbv43vIuLfJDvprzxTPbSmv+icDyG+KS
	 dlu5v+nKe62kqknrl3AgM5RQI1cN4xHeK+yk6EDHOfnAyaVRlduMvYfb1hhMCSdGLAOqY
	 jnkJjYFjuKLPqdWhBfxxZUbf6Amzi7ksCiAbpc3BwzNmbvD1xQxO4dmqsqSjKx9rKBGr2
	 CU5v6vScmelTqJjSpNYHER6G57WJoJPfgcxd0cTjiXvW/YPdYhLofKlzABB/QxpChy6ih
	 ZN6pDAsQm+QFdEvzBTGAOTjg4nzB+MgJBtQ1xT1M/32908FLjSD+5wqJnK61dFGmDuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=beckhoff.com;
	spf=pass smtp.mailfrom=beckhoff.com;
	dkim=pass header.d=beckhoff.com header.i=@beckhoff.com header.a=rsa-sha256 header.s=mail2022r header.b=SwhhTYA3;
	arc=none smtp.remote-ip=66.159.246.175
Received: from mx08-0090a401.pphosted.com (mx08-0090a401.pphosted.com [66.159.246.175])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18503606A68C;
	Wed, 16 Dec 2026 10:06:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18503606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=beckhoff.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=beckhoff.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=beckhoff.com header.i=@beckhoff.com header.a=rsa-sha256 header.s=mail2022r header.b=SwhhTYA3
Received: from pps.filterd (m0463075.ppops.net [127.0.0.1])
	by mx08-0090a401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG74M6A1084228;
	Wed, 16 Dec 2026 10:06:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=beckhoff.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=mail2022r; bh=
	FNYYFpgEL1oK9dHnu8kGl9ITlLl7iUvcjdZ2I4TvBAk=; b=SwhhTYA3njBGNxh+
	dlvXalyWDIMyZIL7sq+bjjfHdyeH7dkhkWbkdv1Qby37/y8787cT+daxBSlh5H7c
	vp0YvfGmjiRycVz7WPXU+BzWoykfU5k/HWX/hBraMQ0bUq6IFe6YdipzRFY7sq94
	6UTFs7ZvycYTD9ntZyU4p1/NjlUggnqoLoHExE5Bw9+2U8Xi0IhiLDm91tPEgTzM
	iyc1RLOXuqBuo3dsC+MuqoM2f5MhCyQKCOwGeW9PihXGb5JQPW3Gq0EZ2AJb6c16
	aFoPxLLBctGPVAgCyozCVVmhKTlgef264cSr0OE9e1kpVMD0jptSa65A9JloVpPS
	d98B9Q==
Received: from ex10.beckhoff.com ([62.159.14.12])
	by mx08-0090a401.pphosted.com (PPS) with ESMTPS id 4jhhswua5u-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 10:06:16 +0000 (GMT)
Received: from ex09.beckhoff.com (172.17.6.17) by ex10.beckhoff.com
 (172.17.2.111) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Wed, 16 Dec
 2026 11:06:15 +0100
Received: from ex09.beckhoff.com ([fe80::6f50:ad73:308d:1a24]) by
 ex09.beckhoff.com ([fe80::6f50:ad73:308d:1a24%9]) with mapi id
 15.02.2562.058; Wed, 16 Dec 2026 11:06:15 +0100
From: =?utf-8?B?WWFubmljayBWb8OfZW4=?= <Y.Vossen@beckhoff.com>
To: Mario Limonciello <superm1@kernel.org>, Jean Delvare <jdelvare@suse.com>,
        Andi Shyti <andi.shyti@kernel.org>
CC: "linux-i2c@vger.kernel.org" <linux-i2c@vger.kernel.org>,
        "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
        "Shyam Sundar
 S K" <Shyam-sundar.S-k@amd.com>,
        "stable@vger.kernel.org"
	<stable@vger.kernel.org>
Subject: RE: [PATCH] i2c: piix4: Reset AMD FCH SMBus controller when HOST_BUSY
 is stuck
Thread-Topic: [PATCH] i2c: piix4: Reset AMD FCH SMBus controller when
 HOST_BUSY is stuck
Thread-Index: AQHdgNQ4pQFqR90s8kS60kRJRxfWRLdGtqWAgAFdQrCAAH8tAIAViDBA
Date: Wed, 16 Dec 2026 10:06:15 +0000
Message-ID: <d59f4a525a964e3ebb278e03aaac0384@beckhoff.com>
References: <20261130-piix4-fch-reset-v1-1-b19497ed5514@beckhoff.com>
 <7a7e8d26-6f3d-4b79-ade0-f68ab447fb17@kernel.org>
 <8db7978c30414489894930948e438a36@beckhoff.com>
 <bbf6a96c-eab8-4902-883c-08ce9eeda47c@kernel.org>
In-Reply-To: <bbf6a96c-eab8-4902-883c-08ce9eeda47c@kernel.org>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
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
X-Proofpoint-ORIG-GUID: bvMheTK8E1MYMCDa5tgUElbNn2lKqssd
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzOSBTYWx0ZWRfXz9pU0nCOd7O1
 +2gcFQZdCp8iNrNJDEEtFNQV1E7TA+v8fyZwtvCUjwR01z4Q438IZDnqA6ZE2C1OIznGAGLDRdH
 9XT5Yol7o6l8oWFtohNryK0KqELnZYrRf54kK0isKtgrlbXKqciXtdYnxmucCwdRQMbPVem0S7j
 8mh9lmhnvQAB1Es5tTrDY4B4jyexbNaWyF3qblkA6b7Pox1muIWUnJ7NJL2Xxy8PiKPhSuQZEKC
 qAJ4Awwyu1NQw/JBxgD0XS80M03nTAdZbJmctV2e8m+eFDG3povQg17QwyaiPuMi18xMLN4VIsg
 E1TYK/S7qtK7sPE5ujj2yleW0IuLFVDLdZ/iCTtgnf6Cqh2z3AV8fELf7yPUqSLYO1TRmB9s29t
 y224FIY1M+zgPdk8sNxdj+FY1zrSGt8w/G5s+4Ht67j0qH8OQ4gZcbnn6VVQ1sPLYgqe+LpEGg2
 yaeEWqvuNC236Ni51pQ==
X-Authority-Analysis: v=2.4 cv=a+2lZkSF c=1 sm=1 tr=0 ts=6b226298 cx=c_pps
 a=ZkhbYXbYXnnsONUOWLo3Bg==:117 a=ZkhbYXbYXnnsONUOWLo3Bg==:17
 a=xqWC_Br6kY4A:10 a=O1aAFaL1pwYA:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=M51BFTxLslgA:10 a=VkNPw1HP01LnGYTKEx00:22 a=a9bgyBvlNMQzFU9Z5g25:22
 a=pEnWR6l_7HET9bmtpPat:22 a=k-jolHMNAAAA:8 a=rC-4394R2_9Ol1ZZ-SgA:9
 a=QEXdDO2ut3YA:10 a=yeu0PtCsVa5VB5VCVbnF:22
X-Proofpoint-GUID: bvMheTK8E1MYMCDa5tgUElbNn2lKqssd
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzOSBTYWx0ZWRfXxYeWvYAmCqMu
 7IJJMLrsYLCc4L/8Q6AATDDD8e47kvgb8Q8duucHHg/i/81DbnYvzeCLwlztp6xqkCQru6whiBe
 MoC3XEtGofroSQ1gZfVG9ObjfVdMuac=
Content-Type: text/plain; charset="utf-8"

TWFyaW8gTGltb25jaWVsbG8gd3JvdGU6DQo+IElNTyAtDQo+IA0KPiBMZXQncyB3YWl0IHVudGls
IHlvdSBoYXZlIHlvdXIgbWljcm9jb250cm9sbGVyIGZpcm13YXJlIGZ1bGx5IGNvbXBsaWFudA0K
PiBhbmQgdGhlbiBkZWNpZGUgd2hldGhlciB0byBhZG9wdCB0ZWNoIGRlYnQgYW5kIHdoYXQgZm9y
bSBpdCBsb29rcyBsaWtlLg0KDQpIaSBNYXJpbywNCg0KdGhhbmtzIGZvciB3YWl0aW5nLiBJIGZv
bGxvd2VkIHVwIG9uIHRoZSBhcmJpdHJhdGlvbiBxdWVzdGlvbi4gVGhlIHNlY29uZA0KbWFzdGVy
IG5vdyBmb2xsb3dzIHRoZSBhcmJpdHJhdGlvbiBydWxlcyBvZiBTTUJ1cyAyLjAgc2VjdGlvbiA0
LjMuMiBbMV0uIFRoZQ0KRkNIIHN0aWxsIGhhbmdzLiBPYnNlcnZhdGlvbnMgYmVsb3cgYXJlIGZy
b20gYSBsb2dpYyBhbmFseXplciBhbmQgYSBrZXJuZWwNCndpdGhvdXQgbXkgcGF0Y2guDQoNCjEu
IFRoZSBGQ0ggZG9lcyBub3Qgc2VlbSB0byBmb2xsb3cgdGhlIGFyYml0cmF0aW9uIHJ1bGVzLiBJ
biBhbGwgaGFuZ3MgSQ0KICAgY2FwdHVyZWQsIHRoZSBwcmVjZWRpbmcgdHJhbnNmZXIgc2hvd3Mg
aG9zdCBiaXRzIG9yIHRoZSBob3N0J3MgY2xvY2sNCiAgIGluc2lkZSB0aGUgb3RoZXIgbWFzdGVy
J3MgdHJhbnNmZXIuIEluIGFsbCBjb2xsaXNpb25zIEkgYW5hbHlzZWQsIHRoZQ0KICAgaG9zdCdz
IGJ5dGVzIGFwcGVhciBpbiB0aGUgbWlkZGxlIG9mIHRoZSBvdGhlciBtYXN0ZXIncyB0cmFuc2Zl
ciwgc2hpZnRlZA0KICAgYnkgYSBiaXQgb3IgdHdvLCBhbmQgdGhlIGNsb2NrIGNoYW5nZXMgZnJv
bSB0aGUgb3RoZXIgbWFzdGVyJ3MgdG8gdGhlDQogICBob3N0J3MsIHdpdGhvdXQgYSBzZWNvbmQg
U1RBUlQuIFRoZSBGQ0ggYXBwZWFycyB0byBzdGFydCBkcml2aW5nIHRoZSBidXMNCiAgIHdoaWxl
IGl0IGlzIGJ1c3kgKDQuMy4yOiAiYSBtYXN0ZXIgbWF5IHN0YXJ0IGEgdHJhbnNmZXIgb25seSBp
ZiB0aGUgYnVzDQogICBpcyBpZGxlIikuIEJVU19FUlIvREVWX0VSUiBpcyBzZXQgaW4gbW9zdCBj
YXNlcywgYnV0IHRoZSBvdGhlciBtYXN0ZXIncw0KICAgZGF0YSBpcyBhbHJlYWR5IGNvcnJ1cHRl
ZC4gT24gYW4gSW50ZWwgaG9zdCAoaTgwMSkgd2l0aCB0aGUgc2FtZQ0KICAgbWljcm9jb250cm9s
bGVyIGFuZCBmaXJtd2FyZSB0aGlzIG5ldmVyIGhhcHBlbmVkLCBhbmQgdGhlIGhhbmcgZGlkIG5v
dA0KICAgb2NjdXIgZWl0aGVyLg0KDQoyLiBUaGUgaGFuZy4gVGhlIGNvbnRyb2xsZXIgc3RheXMg
YXQgU01CSFNUU1RTPTB4MDEgKEhPU1RfQlVTWSwgbm8gSU5UUiwgbm8NCiAgIGVycm9yIGJpdCks
IFNUQVJUIGFuZCBLSUxMIGNsZWFyIGluIFNNQkhTVENOVC4gSW4gc29tZSBoYW5ncyB0aGUgYnVz
IGlzDQogICBpZGxlIGFmdGVyd2FyZHMsIGluIG90aGVycyBpdCBpcyBsZWZ0IGF0IFNDTD0xL1NE
QT0wLiBJbiBvbmUgb2YgdGhlDQogICBsYXR0ZXIsIFNEQSBzdGF5ZWQgbG93IGFmdGVyIHRoZSBy
ZXNldCAoMHg4MCksIGFuZCB0aGUgYnVzIHdhcyBmcmVlIGFnYWluDQogICBhZnRlciB0aGUgbmV4
dCB0cmFuc2FjdGlvbiBJIHN0YXJ0ZWQuIEkgY2Fubm90IHRlbGwgZnJvbSB0aGUgYnVzIHRyYWNl
DQogICB3aGljaCBkZXZpY2UgaGVsZCB0aGUgbGluZS4NCg0KMy4gUmVjb3ZlcnkuIENsZWFyaW5n
IHRoZSBzdGF0dXMgZG9lcyBub3QgaGVscCwgS0lMTCAoMHgwMikgb25seSBzZXRzIEZBSUxFRC4N
CiAgIFdyaXRpbmcgMHg4MCB0byBTTUJIU1RDTlQgY2xlYXJzIEhPU1RfQlVTWSBpbW1lZGlhdGVs
eSwgdGhlIGJpdCBjbGVhcnMNCiAgIGl0c2VsZiwgdGhlIG90aGVyIHJlZ2lzdGVycyBzdGF5IHVu
Y2hhbmdlZCBhbmQgdHJhbnNmZXJzIHdvcmsgYWdhaW4gcmlnaHQNCiAgIGFmdGVyLiBXaXRoIHRo
ZSBwYXRjaCwgYWxsIHJlc2V0cyBhZnRlciBhIGhhbmcgc3VjY2VlZGVkLiBUaGUgcGF0Y2ggb25s
eQ0KICAgcmVjb3ZlcnMgdGhlIGNvbnRyb2xsZXIsIGl0IGRvZXMgbm90IHByZXZlbnQgdGhlIGNv
bGxpc2lvbnMuDQoNCjQuIFNtYWxsZXIgcG9pbnRzOiBpbiBvbmUgY2FzZSB0aGUgRkNIIHN0YXJ0
ZWQgd2VsbCBiZWxvdyB0aGUgNC43IHVzIGJ1cw0KICAgZnJlZSB0aW1lICg0LjEuMyksIGFuZCBh
ZnRlciBhIE5BSyBvbiB0aGUgZmlyc3QgYnl0ZSBpdCBzdGlsbCBzZW5kcyB0aGUNCiAgIGNvbW1h
bmQgYW5kIHRoZSByZXBlYXRlZCBTVEFSVC4gSSBhbSBub3Qgc3VyZSB0aGUgbGF0dGVyIHZpb2xh
dGVzIHRoZQ0KICAgc3BlYyAoNC4yIG9ubHkgcmVxdWlyZXMgYSBTVE9QIGFmdGVyIGEgTkFLIG9u
IGEgYnl0ZSBvdGhlciB0aGFuIHRoZQ0KICAgYWRkcmVzcykgYW5kIGNhbm5vdCBsaW5rIGVpdGhl
ciB0byB0aGUgaGFuZ3MuDQoNCldoeSBJIHRoaW5rIHRoaXMgYmVsb25ncyBpbiB0aGUgZHJpdmVy
OiB0aGUgcmVzZXQgb25seSBydW5zIGluIHRoZSBlcnJvcg0KcGF0aCwgYWZ0ZXIgdGhlIGRyaXZl
cidzIG93biByZWNvdmVyeSBoYXMgZmFpbGVkLCBzbyB0aGUgY29udHJvbGxlciBpcw0KdW51c2Fi
bGUgYXQgdGhhdCBwb2ludCBhbnl3YXkuIEl0IGlzIHJlc3RyaWN0ZWQgdG8gdGhlIEtFUk5DWiBt
YWluDQpjb250cm9sbGVyLCB3aGVyZSBiaXQgNyBhY3RzIGFzIGEgY29udHJvbGxlciByZXNldCBp
biBteSB0ZXN0cywgYW5kIGl0IGhvbGRzDQp0aGUgc2VtYXBob3JlIGZvciBhdCBtb3N0IDEwIG1z
Lg0KDQpRdWVzdGlvbnMgb24gdGhlIEFNRCBzaWRlOg0KLSBJcyB0aGUgU01CdXMgY29udHJvbGxl
ciBkZXNpZ25lZCBmb3IgbXVsdGktbWFzdGVyIG9wZXJhdGlvbj8gSWYgbm90LCBJDQogIHVuZGVy
c3RhbmQgdGhhdCB0aGlzIHNldHVwIGlzIHVuc3VwcG9ydGVkIGFuZCBhIHF1aXJrIHdvdWxkIGJl
IHRoZSByaWdodA0KICB3YXkuDQotIENhbiB5b3UgY29uZmlybSB0aGF0IFNNQkhTVENOVCBiaXQg
NyBpcyBhIHN0YXRlIG1hY2hpbmUgcmVzZXQgb24gS0VSTkNaLA0KICBsZWF2ZXMgb3RoZXIgc3Rh
dGUgYWxvbmUgYW5kIHJlbGVhc2VzIHRoZSBTTUJEQVQvU01CQ0xLIGRyaXZlcnM/DQotIEhvdyBk
b2VzIHRoZSBGQ0ggZGVjaWRlIHRoYXQgdGhlIGJ1cyBpcyBmcmVlIGJlZm9yZSBpdCBzdGFydHMs
IGFuZCBpcw0KICBjb250aW51aW5nIGFmdGVyIGEgTkFLIG9uIHRoZSBmaXJzdCBieXRlIGludGVu
ZGVkPw0KDQpJIHdpbGwgd2FpdCBmb3IgeW91ciBmZWVkYmFjayBhbmQgcHJlcGFyZSB2MiBiYXNl
ZCBvbiBpdC4NCg0KVGhhbmtzLA0KWWFubmljaw0KDQpbMV0gU01CdXMgU3BlY2lmaWNhdGlvbiAy
LjAsIHNlY3Rpb25zIDQuMS4zLCA0LjIsIDQuMy4yOg0KICAgIGh0dHBzOi8vd3d3LnNtYnVzLm9y
Zy9zcGVjcy9zbWJ1czIwLnBkZg0KCgoKVGhpcyBlbWFpbCBjb250YWlucyBjb25maWRlbnRpYWwg
aW5mb3JtYXRpb24uIElmIHlvdSBoYXZlIHJlY2VpdmVkIGl0IGluIGVycm9yLCB5b3UgbXVzdCBu
b3QgcmVhZCwgdXNlLCBjb3B5IG9yIHBhc3Mgb24gdGhpcyBlLW1haWwgb3IgaXRzIGF0dGFjaG1l
bnRzLgpJZiB5b3UgaGF2ZSByZWNlaXZlZCB0aGUgZS1tYWlsIGluIGVycm9yLCBwbGVhc2UgaW5m
b3JtIG1lIGltbWVkaWF0ZWx5IGJ5IHJlcGx5IGUtbWFpbCBhbmQgdGhlbiBkZWxldGUgdGhpcyBl
LW1haWwgZnJvbSB5b3VyIHN5c3RlbS4gVGhhbmsgeW91CgpEaWVzZSBFLU1haWwgZW50aMOkbHQg
dmVydHJhdWxpY2hlIEluZm9ybWF0aW9uZW4uIFNvbGx0ZW4gU2llIHNpZSBpcnJ0w7xtbGljaCBl
cmhhbHRlbiBoYWJlbiwgZMO8cmZlbiBTaWUgZGllc2UgRS1NYWlsIG9kZXIgaWhyZSBBbmjDpG5n
ZSBuaWNodCBsZXNlbiwgdmVyd2VuZGVuLCBrb3BpZXJlbiBvZGVyIHdlaXRlcmdlYmVuLgpTb2xs
dGVuIFNpZSBkaWUgTWFpbCB2ZXJzZWhlbnRsaWNoIGVyaGFsdGVuIGhhYmVuLCB0ZWlsZW4gU2ll
IG1pciBkaWVzIGJpdHRlIHVtZ2VoZW5kIHBlciBBbnR3b3J0LUUtTWFpbCBtaXQgdW5kIGzDtnNj
aGVuIFNpZSBkaWVzZSBFLU1haWwgZGFubiBhdXMgSWhyZW0gU3lzdGVtLiBWaWVsZW4gRGFuawoK
QmVja2hvZmYgQXV0b21hdGlvbiBHbWJIICYgQ28uIEtHIApNYW5hZ2luZyBEaXJlY3RvcjogRGlw
bC4gUGh5cy4gSGFucyBCZWNraG9mZgpSZWdpc3RlcmVkIG9mZmljZTogVmVybCwgR2VybWFueSAK
UmVnaXN0ZXIgY291cnQ6IEd1ZXRlcnNsb2ggSFJBIDcwNzUKCkRpc2NsYWltZXJJRDp4OWQ1dTE0
MAoK
