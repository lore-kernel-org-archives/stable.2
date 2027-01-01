Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.46.86
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798820009;
	b=yXWy+gFjpsYt9XDJ5O5kAkvB2n6qA9vMXOQQHaYZvmbCIgXOfKH4UY4W6dDe5ogOoZRw
	 rpAinNbI5g3PLDhhvb2Ci5L7love9Zvo502CHdgxbSuFgNGyXIw4Po1tiveqM82Hrk8sO
	 rNTtQ9dR+zRazN9Yp+PXQNBWfDXiTLu70P8up5Jtwkk/OWCMdaMSk2zimb60kaDucfuWC
	 +B7zpOajR1ENCA4DR8sHlQXI2eMF2DPlRXakkT2ozd+Y8O2mp3x9/QcX7hi6bYfaKdOwO
	 U7yKT+4KkITijLGVcT7ReSv/HzZYRtHNoNc3+eilqDd7LSQreAeKu8+t3//06mhzdJA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798820009;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-traffictypediagnostic:x-ms-publictraffictype:client-request-id:
	 request-id:x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-slblob-mailprops:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:Content-ID:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:
	 X-MS-Exchange-CrossTenant-rms-persistedconsumerorg:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=60gvE2i4HXQYH778W99Ci5U8JTSCd7cSTRRm6k3K95Q=;
	b=hsff46xiNJB7ZWXY6UeoXaQxkqNrOdth7L5zRzTZ45JZsD+SOH8OAUh5fBA11K32fXQC
	 7Mq7UOSRk5BSnnAp3BV6Yk4bG9s/N+Zsx4ef2daDnoWAR1AP4b4ynXCu6aGrRetcfskb5
	 qDi8BIwZI79GvD6vhI2WLg9AQ8NU4ktnG7CqWW1NDMOrDtg46vRubwvVmyH3wQ/g+MEtj
	 kc9p9JNZtNlYrzGR5D+CMD8jbs5BMAQkI5lBCwrPM5AqbLovJSAkjLTzkf89CilM+dZ+J
	 oM6xundP8Y2RNVh03yPygwoTBkIZWQ5q5p8ggWSm+Q3Gj9fBF6qvBIJhEP4v1V9U5MQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=qVXgMkNT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.46.86
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazolkn19013086.outbound.protection.outlook.com [52.103.46.86])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00C03606A31F;
	Fri,  1 Jan 2027 16:13:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00C03606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=qVXgMkNT
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=cpm0Tfwg+d8hD426DaqalCPZQT2QxrVBo7hInmGARzKiw+odsoKRgnXkNWq75AlwKPsslptKLrnM13wdS2HrE18WpG60iWYnoL2AKnT7O9REcJaSMSVUvaROH6bY6/n/WW3Jhn81VoxmGmbM2kxrMO9754hlro/qK6zItoQKYMpwKgUGeEbfK3u3Rjo0+pCUAOgYjwi6nbEcNl63sBcQSZP0mSU+cwuhtecsPVmeGb97CfjGnKXEl5AMb5HGTQ08DLYY+D1LsJI0tPnsOUVcwqPIP8SgXEAEVxVe+7d/8O2UhSnEvVFjiJFpTmzIfwerrkyriY1Wv0v3KRCCkgeuJA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=60gvE2i4HXQYH778W99Ci5U8JTSCd7cSTRRm6k3K95Q=;
 b=KONiz4mUxDvGvX53HxtCQ/YcHVPY7iiZ6NThAPEExqn6mzox4GnFpzurwTt2L8C+/XOf48OohkamQ4gNDCjRHValRwfUPPtzQ0Wuilb/Jry4PAWqANq++tolWwwjRmbgg0kC8mVkN9VgISOO9yM3rMoWJiKb3l0+n9LAkdOWBD+IuUqcOjjesvwYA7RPXutT7jJN0JUYVmAMS6YTurQ560Rb3okq5a0itKBf0JaHQiTixiflvrvFFnosTrBETSu6d39/dRV4cmpmbItFCQK7JwsJb5Kf4A3LXvz9ModEmnxXrc6cDtcp5Kqk95HuO4xfvEVcOCan+ciC/vJqnZi3Kw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=60gvE2i4HXQYH778W99Ci5U8JTSCd7cSTRRm6k3K95Q=;
 b=qVXgMkNTPxwPsMl+U91yc3FLrK+2FRn5lMTzx/D6mH0kCKidGaysi5Nbwn2VAiVA4SB4dRV+p/gwKq67gSuvCpQDXb9+Lio1IN5PpLkLmmzRgQcKxP9JNuAfxBd54vGthAT/tFLLuJ6ShwYkFl+CnvCZu4Olap5jCIFxw6/Zs2bUrdsxirvZxDLELI0sV4uR5WFljbmeHIRuDuMvVbD1HfU8c7QyfLJhckFrKUaYJcBI5CbRQ6V5vYRVBB3TDMx4Jd42JWGURnsdrjJ1+HpkAjxf2syXyf7s0dye8Kp6Lo1UG/te5wRNOQ9hcixyOB5MVLn1Hfbu6j4dDEA4l185tQ==
Received: from DU4P194MB2971.EURP194.PROD.OUTLOOK.COM (2603:10a6:10:641::19)
 by PAWP194MB2372.EURP194.PROD.OUTLOOK.COM with HTTP via P2P; Fri, 1 Jan 2027
 16:13:26 +0000
Received: from DU4P194MB2971.EURP194.PROD.OUTLOOK.COM
 ([fe80::e38e:ed60:52c6:4554]) by DU4P194MB2971.EURP194.PROD.OUTLOOK.COM
 ([fe80::e38e:ed60:52c6:4554%7]) with mapi id 15.21.0779.010; Fri, 1 Jan 2027
 16:13:26 +0000
From: James Sawyer <jamessawyer@outlook.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Frank Haverkamp
	<haver@linux.ibm.com>, Arnd Bergmann <arnd@arndb.de>, Suyuan Wang
	<shyckless@gmail.com>
CC: Kaixuan Li <kaixuan.li@ntu.edu.sg>, "linux-kernel@vger.kernel.org"
	<linux-kernel@vger.kernel.org>, "stable@vger.kernel.org"
	<stable@vger.kernel.org>
Subject: Re: [PATCH] misc: genwqe: require CAP_SYS_ADMIN to update the card
 flash
Thread-Topic: [PATCH] misc: genwqe: require CAP_SYS_ADMIN to update the card
 flash
Thread-Index: AQHdmgsHcD8xvTkNZ0e91mi87qnqPg==
Date: Fri, 1 Jan 2027 16:13:26 +0000
Message-ID:
 <DU4P194MB2971F86C3C291317D6BA09CFA72EA@DU4P194MB2971.EURP194.PROD.OUTLOOK.COM>
References: <20261223-genwqe-flash-cap-v1-1-c29749a7d979@jamessawyer.co.uk>
In-Reply-To: <20261223-genwqe-flash-cap-v1-1-c29749a7d979@jamessawyer.co.uk>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-traffictypediagnostic: DU4P194MB2971:EE_|PAWP194MB2372:EE_
x-ms-publictraffictype: Email
client-request-id: d80e8f25-6504-47f4-acd1-ad2bd2f88e06
request-id: c86aa5d3-7065-417f-8bab-08df68222a7b
x-ms-office365-filtering-correlation-id: c86aa5d3-7065-417f-8bab-08df68222a7b
x-ms-exchange-slblob-mailprops:
 laRBL560oLSPhlJ95/U7v6W/AahuugGanWcJcMLRy/u6RKkV0JhKdEE/NnG45df0Jz5kOEOoHCXfFX5eSWw8dfGjMEM/AY3UQsyzfmOPkI3rhQxLQ6tj6u7ZoKY50zQRSXtEPYGT9rYPP0SlgHvk8exp9B1bYuV0va6TlvF8XsFqMsKqDwAbWoXjfnUvn7MPaU/Vu9Tj2jhx0nOotRfW7I0AM/RRr0YRB+7bF0yNZn9pRzCzvhlB78LQwL9eMvcXtMg6s8cAzWVhusU74QUlYtxfOQ2IecakRMEPqxpsAO2DKQy+pcC0gkrqMQyMg1NKhFyRZfeBTLr4acxEl84v/8SBTCB048MSJ0FXr3Jt8csOY5Wv6yOC9t5uZpWXFj2IoHRxAw3Y3WxN+gmRU0N9BPOQxwVvLiG4Uic69N9TzaPSqAg8oM+SDQwZAIaOA/T5F1EKcDVXrhi4xsFLtL8UTwVGcWSOfO2T556RMuIAXJTAS4eC+ZRUN/MVaWNWwPtVRByXV1a7P2DfhmQvkxM67Q8ufCD5aZdKwtyMa4jeYlmbe1bYlfTxDqebzhftsKSVoZmtlwAWggFmGownV2/azO8K9Nl+1LRHI6ZFgvLcPzn4x1Q583zlzn1NeONP42Yfr13w/717Jkj664X3qrIlN3rr54BaPPR3xp62vP0c+pvkYXi2G2/UX+3yPjirwJvywy+c9i9S2RAzQskhYNk1N58SRWh5nWuIzrTmmS9PWpAgFpkFLt4Lc/tyE7lvHdrvnyqfGLoi/47YrJ6UWaJW39rGnYJQIjBd
x-microsoft-antispam:
 BCL:0;ARA:14566002|10092599007|22091999003|12121999013|55001999006|24121999003|15080799012|24021099003|25031999004|37011999003|38102599003|4140399003|25010399006|31061999003|21061999006|8060799015|19110799012|8062599012|261223233016899003|40105399003|52005399003|1602099012|102099032|440099028|3412199025|4302099013|10035399007;
x-microsoft-antispam-message-info:
 =?utf-8?B?RHg2QmVuaTUwY0RwSlFDWDhGcGx5dkJ3VHNKM1ZodFcyTy9Tc3NONjFBK2Jr?=
 =?utf-8?B?cjJDZ1dFdnpwbDJwN1NGQ29aRTNLT2prK3QzYkg3Tlc0WWl1VWp2R0xWZWQ2?=
 =?utf-8?B?VzdGbzA3VHBPQmRjUUZJWU94aGtrTysybGp3TWJjdWZoMmFQZW1JRU5TRUY2?=
 =?utf-8?B?L29xblgrc28vZW5hMWNReXVJMklUbTV5TkFzVWVoWU1mMDJFZ0Ruc3VteUtI?=
 =?utf-8?B?STRXZjU3aHNGNDNtSHAzckVWR3lobW8wanZmNXdLVHA2YkcwdElISERlOG1M?=
 =?utf-8?B?OHg4S2ROaUR5WFVrVkVNOEFvRG9jK1BiYlVmT3lrK2MrSzdLdUV3KzhlWE5X?=
 =?utf-8?B?K25XTmQ4alRCaDJLS1VWWnpmS1cva3Q2OG5abUpleWxnUEVPSGFZM0M4WnJn?=
 =?utf-8?B?UjcyaWhJaCtnWm1Oc2dnNG9UYkJDU0lpRGs2MTM3TEZwTk9xYk9GbGtkZXM3?=
 =?utf-8?B?RVN0NVdHN1dLOWUwZWhyWFJVbFFkbVh2VzlyRWJMQ1NiQ1JYNy9pNFlJaC9E?=
 =?utf-8?B?dUdWSERITUNiRHpka0Y4cGZSdkNFWkE1REkycWRVb3VNamM4NmJsV0g4eExR?=
 =?utf-8?B?MER2R0ZsdEszeTZQOWNoWFBwOUxWaWw3SzNsMUNFL1RLTWdBU0JVSlQ4SUh3?=
 =?utf-8?B?TERmT24yOU82UmcwVHo1ejhqdmliVEpocUwrNkwvMTlzcmNseVByc2RKcEd1?=
 =?utf-8?B?bHlYVjdNNE45RnlFWERuMUl0NlF4dFNlVWVvdFRudU9HMWFoTk93ckNLZkhr?=
 =?utf-8?B?ZU5ndlpDSGtoNi9tRFBwQ3oxM2tWQWZrc2Y1bDZQSkZ4UG93L0VsWTZRSnp5?=
 =?utf-8?B?WXlvYWtBUFFtZ0RWYlVKOGVWSnIrSmw1dWROZ0RLaUZ1MUpIbzAzLzlZVWNj?=
 =?utf-8?B?QVRzaDRvak8wU01kTkxJWlcrcFNoNm11L2k5R09kZnJyaFRKaXRwYmxwL1FU?=
 =?utf-8?B?WTNWZ3BhSUdpOXVCMmlyS3B6a3RKWHZ4dXI3U1Fsc1oxd3NVS0MvNFBNeHdr?=
 =?utf-8?B?NTNCR29CZ1pQemhZL0M5Ynl4NG9yZWNvY3RMa0xZZEhkK1J2UTVEWHFkajg0?=
 =?utf-8?B?SW5oc003czhzS1MveFZWL0FGMTlTVFc3aWhYcW8rV3BtbVpTclp1WFBLNitq?=
 =?utf-8?B?eTFiZE9xK0VId3B4eVA1bjM0RldORmR2b2UzM2tpUGVLQVozdUgzcklrYmdx?=
 =?utf-8?B?azYvTWljWk41YmZIQVRUMDZ6WU14ZHVFbWlwMmF3d1NmeUoyMmFZWk5HazMr?=
 =?utf-8?B?YTJYL0FzRXV0bHIvZ1QrS01RZ0NoUmY1UGhIZXdKMWhqMm1oVUI5RnM1RW04?=
 =?utf-8?B?bXFKbHY0ZzZhaDVLQTR2ZEhKRWhuTGFzSExrUHF5OGhMYVBqR1FGYmNoMzBp?=
 =?utf-8?B?UzBUY1NwLzd3cVJBa3JPcFdzL3RtbzJUeWdJWk9xUGR4SUhVUXgrMm1MQ1pr?=
 =?utf-8?B?Z2I0dW0xN21TZ0dURUkzM1NRK2hzbmd2R2FpRi9valpCTm1nb0J1cndaTmUx?=
 =?utf-8?B?Y1k5akVjaG1lWG1zOXNyZmJJMThyZ2Rkc3VmRnVFZmFrSzVuaDg4bUxOeGs4?=
 =?utf-8?B?QTN4MlRjNU1nbEY5VXJBZWxpUGxSbnR4YVkraEVXVFVQZHRTSHd3Ly82NUds?=
 =?utf-8?B?Z09yTFBGcUtnL0JId3BBWVI1Tm9xUVJPK1VldGJ6THI0b2JqWjd5d2dWY2lx?=
 =?utf-8?B?U1dsSHNueWRJeURISzhtaFQvWEZQc21BM0ZrY2Y4K3BYSVJHZkxuSTFRPT0=?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?YXVpMHRXT2VTdlFlNEtPMTdUNVFqTStHejhoOUJXTGlHbFB1WTZyOEFNZ3Uv?=
 =?utf-8?B?dXE2anlKMnN4YTUrcU5wcWFzaVNmOXZSTEc1TVpSMUYvMVZmRzRtR0YxcjVY?=
 =?utf-8?B?Y0NpZVlXc0lTcGxNbm9Oc0pDUlA1czV6V1pjZGxXdkxvQUxPTDhPK2crYk5C?=
 =?utf-8?B?QUpvRWZLTmcwZ0dHR3NSQ0UrRDNuVTdPTTJlWFh4NlUrWDlVd285OHhNSENo?=
 =?utf-8?B?c2dhcFBFSHBrb0VFbDJxNzc0MDRBNU5IU1hUZC9KOTN2RGdPZjRVbmRvbHps?=
 =?utf-8?B?RDl5azhvaGN0aytCdVRZdlV2NGZjMytqZ3RwM1ZrVmRvUGNnUmV5VngxL20w?=
 =?utf-8?B?cHBLa0ttbGxaVVA4SzVaUlZwUU5BZCtTN3lma2ZUWVZWeUZ4K0dGcitwZnRM?=
 =?utf-8?B?M2dXRmtORm5oMWt4V1NreFBua0VoTTlIZVhvTkxiRWtnNCtSRWR5ekRUR2tG?=
 =?utf-8?B?STRkV3k1S1RINDFXMmRDOFV6amxNUnVyWnlsOUxMdTJlQUtlVDhHQjg2cjlI?=
 =?utf-8?B?bmU4bTI0S3M3V2Mwbm9BL1Z0ZWdFT3BZNHdpOWJ2WFRNMmpHT1BrZm5OTGtK?=
 =?utf-8?B?QlBkZmRuNWl1eTB2UFJnNTNpcERibWhTbExoNE1jWFJlUHRqakRFdmZKdGd6?=
 =?utf-8?B?WWpxN3MxZGpUOExvTWVpb2lSU2V4QWVKMVJIKzNBaTUyaHNiUUJLYTVicGUx?=
 =?utf-8?B?ZERDaWhHNXNPaStTS2VGcGhIRTRFMS95RHgzRWJBc0pYeFQ5dlRtQ3EyOWsv?=
 =?utf-8?B?YTlvcUFTQXJUZ0N4S3dpQ3dpQU1zTVVIWXlmVzR2ZitMV3gwTUczS2RHWDhD?=
 =?utf-8?B?ZDdraDgvUDBCbjBxcFRRR2pFRE95MVpzZG11aVBsSWFqeXgrb1VlL1RVVWxy?=
 =?utf-8?B?TWZiMk82bFJEZXRxY0tMN1dBaStWekNLaVJPMVprU2QyS2JBejhJNzNHWjZZ?=
 =?utf-8?B?M3BaaGhXVEM5b2t3aVRJNFpMTWNwdjVpWGlyWW02VUpwT0YzVk9MZFJta3E4?=
 =?utf-8?B?K29oY0c1dGxuTTBQb2ZDRW1aMTFmUmRRTmh1bmt1VjZVbi9aVDkyQi9JQmNq?=
 =?utf-8?B?cHdwQmlzcjhGVWZSYVFxU2o3YlorWUpKcGtia3dscGtFSHdMZ1hoeCtGTHpN?=
 =?utf-8?B?QmhvM3k2Y2RRSHgvb0hTYmtTd1VmVkt6MjVSV0JaZVAvN1YwaFUvYXFDVnJm?=
 =?utf-8?B?TDh4NjdJS0gwMGRLKzNJUEpwWDhVdVNMZDU0T2Rwc2tOOXJXaUxvMTlzYkJ3?=
 =?utf-8?B?ZitaQURZWUlWd2hLMnFXeVU5SzJXYWUyRmM4MzhXYktxU1ZMVHJxUVMyazIr?=
 =?utf-8?B?cjlqa2pGM1RxREZUcFYyQnFMckNWVlVSeXRSU3N6MWhYL29RV3JiNGJMc3lp?=
 =?utf-8?B?amMwdXIyK2VydnFuTW5IaWFTWXhsbXpmVFVXZ2hDeGV6SEo5U2l1YlYxSzZV?=
 =?utf-8?B?QkQrSkJrT2ZXbEJVSFB5V09kaDVKdmRMei9CWWtPdEVrbGRNMG9rdjR4VlVl?=
 =?utf-8?B?R3Y0TWM3a3Y1c3lEYm5aQXB0WEg1aUtYZXRtTEhoSXZpY3Qrc0puc3kxRTZs?=
 =?utf-8?B?cGszeVllR0dwY0hSWE4xZmMyVjVheDBhdkNDMk44Y3ZVeldXcFdLK2tKeXRx?=
 =?utf-8?B?UUptU2ZTRVAvbTFUOUVDSEZ0VnR6VnVxaGxja0NxMWpzVWNPUG5iQ0ZuL3Ew?=
 =?utf-8?B?WitVOXRpTkJrckRxZkY2d0lXWFVlc1lKZjZyb2Q4aUppVVlHMGlzamE3bUsz?=
 =?utf-8?B?dFBJNmJiMWJLTFlsNE5VTHpTbzJPQlZyR1ZrZ0c2Si9oSDhTaHUxTWFRRWRq?=
 =?utf-8?B?QlBCOUNnNVdZOFdJR1JJblRXS2xRN1RLRnJidHIvNEh2UUUycmIzYUlFM3VB?=
 =?utf-8?Q?bmPpuy6AMDwXE?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <136CC6B82EAE5B4C9619639B617E51FC@EURP194.PROD.OUTLOOK.COM>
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
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DU4P194MB2971.EURP194.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-CrossTenant-Network-Message-Id: c86aa5d3-7065-417f-8bab-08df68222a7b
X-MS-Exchange-CrossTenant-originalarrivaltime: 01 Jan 2027 16:13:26.0530
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAWP194MB2372

UGxlYXNlIGRyb3AgdGhpcyBwYXRjaC4gU3V5dWFuIFdhbmcgcG9zdGVkIGEgYmV0dGVyIGZpeCBm
b3IgdGhlIHNhbWUNCnByb2JsZW0gb24gMTMgTm92ZW1iZXIsIHdoaWNoIEkgaGFkIG1pc3NlZDoN
Cg0KaHR0cHM6Ly9sb3JlLmtlcm5lbC5vcmcvYWxsLzIwMjYxMTEzLWdlbndxZS12MS0xLTc1ZTA2
NGExOTA2OEBnbWFpbC5jb20vDQoNCk1pbmUgb25seSBhZGRzIHRoZSBjaGVjayB0byBHRU5XUUVf
U0xVX1VQREFURS4gQXMgU3V5dWFuJ3MgY2hhbmdlbG9nDQpzYXlzLCB0aGUgc2FtZSBTTENNRF9N
T1ZFX0ZMQVNIIGNvbW1hbmQgY2FuIGJlIHNlbnQgd2l0aA0KR0VOV1FFX0VYRUNVVEVfRERDQiwg
c28gbXkgcGF0Y2ggZG9lcyBub3QgY2xvc2UgdGhlIGhvbGUuDQoNCkkgY2hlY2tlZCB0aGlzIGJ5
IHJ1bm5pbmcgdGhlIGRyaXZlciBpbiBhIFZNIGFzIGFuIHVucHJpdmlsZWdlZCB1c2VyLg0KSSBk
byBub3QgaGF2ZSBhIGNhcmQsIHNvIF9fZ2Vud3FlX2V4ZWN1dGVfcmF3X2RkY2IoKSB3YXMgcmVw
bGFjZWQgd2l0aA0KYSBzdHViIHRoYXQgbG9ncyB0aGUgY29tbWFuZC4gRmxhc2ggY29tbWFuZHMg
dGhhdCByZWFjaGVkIHRoZSBzdHViOg0KDQogICAgICAgICAgICAgICAgICAgICAgIFNMVV9VUERB
VEUgICBFWEVDVVRFX0REQ0INCiAgdW5wYXRjaGVkICAgICAgICAgICAgeWVzICAgICAgICAgIHll
cw0KICBteSBwYXRjaCAgICAgICAgICAgICAtRVBFUk0gICAgICAgeWVzDQogIFN1eXVhbidzIHBh
dGNoICAgICAgIC1FUEVSTSAgICAgICAtRVBFUk0NCg0KV2l0aCBTdXl1YW4ncyBwYXRjaCBhbiBh
cHBsaWNhdGlvbiBjb21tYW5kIChERENCX0FDRlVOQ19BUFApIGZyb20gdGhlDQpzYW1lIHVzZXIg
c3RpbGwgZ29lcyB0aHJvdWdoLCBhbmQgcm9vdCBjYW4gc3RpbGwgdXBkYXRlIHRoZSBmbGFzaCBi
b3RoDQp3YXlzLiBHRU5XUUVfU0xVX1JFQUQgd2FzIG5vdCB0ZXN0ZWQuDQoNClRoZSB0ZXN0IHdh
cyB3cml0dGVuIGFuZCBydW4gd2l0aCBBSSBhc3Npc3RhbmNlIChDbGF1ZGUpLg0KDQpKYW1lcw0K
