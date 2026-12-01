Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=66.159.246.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796129720;
	b=oS9hRaXzxLDB2yiIgDWBrsqOCCe2o1VWuLYAlMtOdwjFbF2U2stqnKhScfKE8JJy7HZW
	 nbIlrzoa7vByPpYbB0+lWOTczrYv70gMI5nZBD74oFtWIH3AGL1hzS40C3s4qGfwPY67p
	 1QhPUD7YaIoq79j17yda9PfdngeMRGY1AY8W6jLHkBLBCIUVybMoxsSegiSIMEe2qVeaF
	 zEstKmaAsHHPaLUoCDTVduPCAZuCtebtbxhELndruc/fF+IwKfBa7hcPQ3D6r5bQ1ySEi
	 Gk2xWElKMxq0ZApBBkfsKQPfjJkPmRuVCubxWtHdJjOLM2lIjx3Meotx+RWyoIi782A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796129720;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:From:
	 To:CC:Subject:Thread-Topic:Thread-Index:Date:Message-ID:References:
	 In-Reply-To:Accept-Language:Content-Language:X-MS-Has-Attach:
	 X-MS-TNEF-Correlator:x-originating-ip:Content-Transfer-Encoding:
	 MIME-Version:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 Content-Type;
	bh=ymODV0OSMneW3rHY5r48QWdYwVDoJk3CBLQyl9mTMis=;
	b=dRrXOnOP70xDhBoHzSyhnpXbvejL/3WQc+Bu3TJ57hdG7c2STp+0RMoPou+2XPsbVchR
	 CyJsBoahY3jzKRdc380gUVJpAK9vfG8TTlzDQmfIpWFlTQrP993YAITYFQmtR53mDoJCD
	 fD3x3uh33JqvTgWaphlqWJSrIQaI0lXChmUk8kg1JY5Nea5ff7cqaEUtjoPtqtLxpxspG
	 xxMzd3hq7RqGMlri4bd2M1FDUxJRf2lAQc32IahWnh2oMnbX1SNmTuQfMJ83rUdrsakeQ
	 ULJNet0IPD7DaEoCuwLHpR1J4CjCPT84XOuAm/V9rnozKuYxwNO6OpZG+P/mOO/74KA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=beckhoff.com;
	spf=pass smtp.mailfrom=beckhoff.com;
	dkim=pass header.d=beckhoff.com header.i=@beckhoff.com header.a=rsa-sha256 header.s=mail2022r header.b=anUzpFzX;
	arc=none smtp.remote-ip=66.159.246.175
Received: from mx08-0090a401.pphosted.com (mx08-0090a401.pphosted.com [66.159.246.175])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2193606A31A;
	Tue,  1 Dec 2026 12:55:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2193606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=beckhoff.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=beckhoff.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=beckhoff.com header.i=@beckhoff.com header.a=rsa-sha256 header.s=mail2022r header.b=anUzpFzX
Received: from pps.filterd (m0463075.ppops.net [127.0.0.1])
	by mx08-0090a401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1BHGVx728830;
	Tue, 1 Dec 2026 12:54:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=beckhoff.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=mail2022r; bh=
	ymODV0OSMneW3rHY5r48QWdYwVDoJk3CBLQyl9mTMis=; b=anUzpFzXGoB/DpDY
	iAL5OnZIQvUDJbnUEk2jNbZhxlyRZfGOaLxI+4ijsJzgS6JaLnkbIIrm94D4B9uy
	+pWVQgRMTTGxAZtTVHnZhwcYjyoyfaw/P4WWePoGwe8XTmImbOQyGBf8H43ji5Zj
	lHg+xIjWX+jlZOxnqnkyIBg6gqQ1JQwidYEc/atsJD5Skq5qdEzoFNbJxvszFAu7
	OTnM2ukPBiw7hJbicPzmqhZ/hImSdR3u1OJQPSTpgmLJtnAvGVWfTuBKy7Fc8kNB
	3/Zm5uOV7rOFsc1ueZ1qo+CAtD4uR2vMit6YSzdh+jGfgNIyhyyZ/d7uUEt+hp+T
	xOZpcg==
Received: from ex09.beckhoff.com ([62.159.14.12])
	by mx08-0090a401.pphosted.com (PPS) with ESMTPS id 4j8afwxu5g-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 01 Dec 2026 12:54:56 +0000 (GMT)
Received: from ex09.beckhoff.com (172.17.6.17) by ex09.beckhoff.com
 (172.17.6.17) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.53; Tue, 1 Dec
 2026 13:54:56 +0100
Received: from ex09.beckhoff.com ([fe80::6f50:ad73:308d:1a24]) by
 ex09.beckhoff.com ([fe80::6f50:ad73:308d:1a24%9]) with mapi id
 15.02.2562.053; Tue, 1 Dec 2026 13:54:56 +0100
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
Thread-Index: AQHdgNQ4pQFqR90s8kS60kRJRxfWRLdGtqWAgAFdQrA=
Date: Tue, 1 Dec 2026 12:54:56 +0000
Message-ID: <8db7978c30414489894930948e438a36@beckhoff.com>
References: <20261130-piix4-fch-reset-v1-1-b19497ed5514@beckhoff.com>
 <7a7e8d26-6f3d-4b79-ade0-f68ab447fb17@kernel.org>
In-Reply-To: <7a7e8d26-6f3d-4b79-ade0-f68ab447fb17@kernel.org>
Accept-Language: en-US
Content-Language: de-DE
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
X-Proofpoint-ORIG-GUID: kEX-6MzWF_U6u_5_cWjs1Uy5WEJ4AWu8
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1MSBTYWx0ZWRfXyvNv79fSvk0h
 tyYUg8kZGBAci20F/bwWF3uE0MIup/X1MCpO+qoXw5CTAt43YZ1U0nzpzS3LBrZThLkLhOP5bUM
 R8YfTWpJpjmKi0e/bH8B4iUoLmmuD+4rFPD4/0+xznI1v8XI3utuX4zdnWenDfu2jo7JgaOCH6n
 M98gLgsiJavpOZalWY1zw3DyPxiV2ZHNzau4yVEVB8Mt5CMszLsQWSBTO68xeQofCMdeO47p2xN
 Ri7DoViVNA3DScH28VwDHeDkul/NSxV1kCVHc6w/mvOo4FiYap1t1iT537u2wy4gHClBuZ5ZUTh
 Qe4/b48K6DoTRoTbpI+OAvTnfi5Lk8oQvzN7hyLDNJ66Y3ExMiOpsGVSXWiuqsgpmosmcaTYCB6
 6slCEiGahNx+hbhdRZRZu5nWQNhALmlwiWlJh8Wrd/IHRnKus50Fqy8Lp8JxgQLFSpkYSRAFEaH
 duCEs6oMqVPTI+v6I+w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1MSBTYWx0ZWRfX0VH/KUN68vGY
 /Teey9NHX56T/U36Ef36sMpYOvPsIOj8UuwwNwQQtO5b06Gk5SAk1XLpdgDG+zk1CKdDZmLaj/O
 +cknIVAEl4baO7vpu9oGStkXEUMYoVk=
X-Proofpoint-GUID: kEX-6MzWF_U6u_5_cWjs1Uy5WEJ4AWu8
X-Authority-Analysis: v=2.4 cv=Vb1ir1p9 c=1 sm=1 tr=0 ts=6b0ec3a0 cx=c_pps
 a=ZkhbYXbYXnnsONUOWLo3Bg==:117 a=ZkhbYXbYXnnsONUOWLo3Bg==:17
 a=xqWC_Br6kY4A:10 a=O1aAFaL1pwYA:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=M51BFTxLslgA:10 a=VkNPw1HP01LnGYTKEx00:22 a=a9bgyBvlNMQzFU9Z5g25:22
 a=pEnWR6l_7HET9bmtpPat:22 a=k-jolHMNAAAA:8 a=u6ovO8EAZMS_hikwrJIA:9
 a=QEXdDO2ut3YA:10 a=yeu0PtCsVa5VB5VCVbnF:22
Content-Type: text/plain; charset="utf-8"

TWFyaW8gTGltb25jaWVsbG8gd3JvdGU6DQo+IEknbGwgcG9zZSB3aGF0IEkgaG9wZSBpcyB0aGUg
b2J2aW91cyBxdWVzdGlvbiAtIHdoeSBhcmUgdGhlcmUgdHdvDQo+IG1hc3RlcnMgb24gdGhlIHNh
bWUgYnVzIGluIHRoaXMgZGVzaWduPyAgQW5kIGRvIHlvdSBoYXZlIGZ1bGwNCj4gY29udHJvbCBv
ZiB0aGUgc2Vjb25kIG1hc3Rlcj8NCg0KVGhlIHNlY29uZCBtYXN0ZXIgaXMgYSBtaWNyb2NvbnRy
b2xsZXIgb24gb3VyIHBvd2VyIHN1cHBseSBtb2R1bGUuIEl0DQppcyBhIHNsYXZlIHRvIHRoZSBo
b3N0LCBidXQgaXQgYWxzbyB0YWxrcyB0byBhIGJhdHRlcnkgb24gdGhlIHNhbWUNCmJ1cywgc28g
aXQgYmVjb21lcyBhIG1hc3RlciBmb3IgdGhvc2UgdHJhbnNmZXJzLiBJdCBydW5zIG91ciBvd24N
CmZpcm13YXJlLCBzbyB5ZXMsIHdlIGhhdmUgZnVsbCBjb250cm9sIG92ZXIgaXQuDQoNCj4gSXMg
dGhhdCBtYXN0ZXIgZm9sbG93aW5nIHRoZSBhcmJpdHJhdGlvbiBydWxlcyBtZW50aW9uZWQgaW4g
dGhlDQo+IFNNQlVTIHNwZWMgKGh0dHBzOi8vd3d3LnNtYnVzLm9yZy9zcGVjcy9zbWJ1czIwLnBk
ZiBzZWN0aW9uIDQuMy4yKT8NCg0KTm90IDEwMCUsIHRoYW5rcyBmb3IgdGhlIHBvaW50ZXIuIFdl
IHdpbGwgZ28gdGhyb3VnaCB0aGUgZmlybXdhcmUgYW5kDQp0cnkgbWFraW5nIGl0IGZ1bGx5IFNN
QnVzIGNvbXBsaWFudCwgdGhlbiBydW4gYSBsb25nLXRlcm0gdGVzdCBhbmQgbGV0IHlvdQ0Ka25v
dyB3aGV0aGVyIHRoZSBoYW5nIHN0aWxsIHNob3dzIHVwLg0KDQpFdmVuIHNvLCB0aGUgaG9zdCBj
b250cm9sbGVyIHNob3VsZCBub3QgZW5kIHVwIGluIGEgc3RhdGUgaXQgY2FuIG9ubHkNCmxlYXZl
IGJ5IHJlYm9vdGluZywgZXZlbiBpZiBhIHNlY29uZCBtYXN0ZXIgbWlzYmVoYXZlcy4gSWYgb3Vy
DQpzdXNwaWNpb24gaXMgcmlnaHQsIHRoZSBGQ0ggc2VlcyBhIGNvbGxpc2lvbiBvbiB0aGUgYnVz
LCBidXQgaW5zdGVhZA0Kb2YgYWJvcnRpbmcgdGhlIHRyYW5zZmVyIGl0IHN0YXlzIEhPU1RfQlVT
WSB1bnRpbCByZWJvb3QuIFRoZSBwYXRjaA0Kb25seSBhZGRzIGEgd2F5IHRvIHJlY292ZXIgZnJv
bSB0aGF0IHN0YXRlLg0KDQpXb3VsZCB5b3UgcHJlZmVyIHRoaXMgcmVjb3ZlcnkgYXMgYSBxdWly
aywgZS5nLiBETUktbWF0Y2hlZCBhbmQNCmxpbWl0ZWQgdG8gYWZmZWN0ZWQgYm9hcmRzLCBpbnN0
ZWFkIG9mIGVuYWJsaW5nIGl0IGZvciBhbGwgS0VSTkNaIEZDSA0KY29udHJvbGxlcnM/IEknbSBo
YXBweSB0byByZXdvcmsgdGhlIHBhdGNoIGVpdGhlciB3YXkuDQoNClRoYW5rcywNCllhbm5pY2sN
CgoKClRoaXMgZW1haWwgY29udGFpbnMgY29uZmlkZW50aWFsIGluZm9ybWF0aW9uLiBJZiB5b3Ug
aGF2ZSByZWNlaXZlZCBpdCBpbiBlcnJvciwgeW91IG11c3Qgbm90IHJlYWQsIHVzZSwgY29weSBv
ciBwYXNzIG9uIHRoaXMgZS1tYWlsIG9yIGl0cyBhdHRhY2htZW50cy4KSWYgeW91IGhhdmUgcmVj
ZWl2ZWQgdGhlIGUtbWFpbCBpbiBlcnJvciwgcGxlYXNlIGluZm9ybSBtZSBpbW1lZGlhdGVseSBi
eSByZXBseSBlLW1haWwgYW5kIHRoZW4gZGVsZXRlIHRoaXMgZS1tYWlsIGZyb20geW91ciBzeXN0
ZW0uIFRoYW5rIHlvdQoKRGllc2UgRS1NYWlsIGVudGjDpGx0IHZlcnRyYXVsaWNoZSBJbmZvcm1h
dGlvbmVuLiBTb2xsdGVuIFNpZSBzaWUgaXJydMO8bWxpY2ggZXJoYWx0ZW4gaGFiZW4sIGTDvHJm
ZW4gU2llIGRpZXNlIEUtTWFpbCBvZGVyIGlocmUgQW5ow6RuZ2UgbmljaHQgbGVzZW4sIHZlcndl
bmRlbiwga29waWVyZW4gb2RlciB3ZWl0ZXJnZWJlbi4KU29sbHRlbiBTaWUgZGllIE1haWwgdmVy
c2VoZW50bGljaCBlcmhhbHRlbiBoYWJlbiwgdGVpbGVuIFNpZSBtaXIgZGllcyBiaXR0ZSB1bWdl
aGVuZCBwZXIgQW50d29ydC1FLU1haWwgbWl0IHVuZCBsw7ZzY2hlbiBTaWUgZGllc2UgRS1NYWls
IGRhbm4gYXVzIElocmVtIFN5c3RlbS4gVmllbGVuIERhbmsKCkJlY2tob2ZmIEF1dG9tYXRpb24g
R21iSCAmIENvLiBLRyAKTWFuYWdpbmcgRGlyZWN0b3I6IERpcGwuIFBoeXMuIEhhbnMgQmVja2hv
ZmYKUmVnaXN0ZXJlZCBvZmZpY2U6IFZlcmwsIEdlcm1hbnkgClJlZ2lzdGVyIGNvdXJ0OiBHdWV0
ZXJzbG9oIEhSQSA3MDc1CgpEaXNjbGFpbWVySUQ6eDlkNXUxNDAKCg==
