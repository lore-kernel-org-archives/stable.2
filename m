Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.32.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797623810;
	b=sAorhPKmXY5TneuwHs5iwF7NaTd051hZmoJnHmW8KXftsT9mVI1ATAm62eI2vzITggta
	 B/P+S87/qdgBOe+Mt1748PfoxmS16Jpq+ZY6zB01U6KLZaaBGUGz1OpXTHLXpFO07YM0e
	 7jHa0GFEr9wQ7nz43MjLvnqQefFg7UFKgKyBOhbRAuczr9fCbOklCUrnZOlSxF525Ew5E
	 QpJ7Hl9QMMB79HVtzpBqjI9SVRr2hkyDstE+696VtyeZ9rhoY2IScNV0rBK0Svv7DZJ8U
	 jxRBoiSPjxtp2J5T9NN3XNqmnHvTW6YMzAVlPEQwg9Tw1KFUKgLuHrsqKNo1pLU0s8A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797623810;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:References:In-Reply-To:
	 Accept-Language:Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:
	 x-ms-traffictypediagnostic:x-ms-publictraffictype:client-request-id:
	 request-id:x-ms-office365-filtering-correlation-id:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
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
	bh=afqTyLiq0ckqNuNa+OGLe1jgg1O0oNSjRqkZ6QQzfAQ=;
	b=wpAvfZQfnzhoHlGxhg7fzrEDW2vH7mzfNyDR6HHb23tkQA+snM0hXbKN/1OAyprl5KhI
	 UzNU7kEIdwAvO0pyPCMIkA+8GWf0hf449aeXvnCvG3tKoTDMv8/NtTP5/wrtV/TVRNe/1
	 EfkOSeo8HbgfvrcPpagQanMw0droBnpol9XhTis8M0uyXmFfb/Pezxbt++BxXJVB8CGvt
	 mrFiBia5hQqGoHodkzhXLwTCgEuQeT8FNIS6ltp4v9rllwUYEc6EFVL4mehaPFWpT0+uE
	 oH6SDcS3ESi2Qd23iYs4CqF2vMKdw1YYHZ/siON+Ov/gi+/a4bfkRPswVVbNw/gsj6g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=WS7ot5OX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.32.42
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazolkn19012042.outbound.protection.outlook.com [52.103.32.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1882606A32D;
	Fri, 18 Dec 2026 19:56:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1882606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=WS7ot5OX
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JxycmPWXx2YaOWHaDubx0PIAK07AL3bzE4XKzViwfeUJCCEKs2hxTU0ZSDdTTnye80ILgDav+Dt+O/jz1xRMikgwOFGR6MgpA7imZ0c1XU0c4cDWgGelYedekksk3zyJMSGjd9NatJTCTNyPhIHziJoRsGXqsFdZC6V080M+zabXoYtXOQFMzwSV7ZuDw/qqn94XNOAkACEXN1GgjNjFajy56CFEnt4eSjOrFhdDuc6MSgFdQGoSrWH4EgRKa6305Ye29cjEDmMH1N4znmPqHLrspWrwWrjKtobS9+7E67KpSqT6MwgRuORQIxucHQrSfNf4a+pGHY8KQB/NNCTEdg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=afqTyLiq0ckqNuNa+OGLe1jgg1O0oNSjRqkZ6QQzfAQ=;
 b=c+07BfTrrux9ejkmBIdYZqXqGXLG593ev4OWs7tHiLDHp1m/DqW0sx21RyK3OYGwEfSOjmwtMa0v9NftbABZct5RHPd60KRo4lg1xnAnYQBHCIiq90Z0s/jJd56t1d54+NBH8AidEhj/7LLsYBHNMGLJVtvNDg98l4qnn+B4Ps8AGNtmOagB8SVn3myMH+aIj+S8kMu55cZLwOxeCPjS0GQtHuFD2KlnwST2Z8pH+HhXm5XRDet9QCC/MtM5uESsQjEipZejlGR8Vs5yryvdqChTWCSmTzTkkq0fIUzkhKQGMsyjUWgED3/mZjZtR63kzEg9nR2juvN0CREAl07HGA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=afqTyLiq0ckqNuNa+OGLe1jgg1O0oNSjRqkZ6QQzfAQ=;
 b=WS7ot5OXP9Ybpz9ucv211ZdhaYAHplgnQNqrXwbtzY0XN8bPUuKwYZAThoaSkB2ima9g/4wpjSTAsFgdBz//x+wn/Hspr8Uvg3occY6d2fJLBvNAHVs3+LUjiNEoplJjfsOGTn+8og9c6rp9XyvQKTwMKdEUkCpFemiGfSDLmMs9rnxZ/u9ZQtYYrQk3SU2mfz2ibnm8QVnH+zskm0U3qJ4Y1fraik7CceymTo7BB3kY8ZFg8KCsJTybqqMLWnbErT1Ch3VoEMlY17WHZrnzDno9x9tZdAzhvIMXr9Q2r8X/t3LtZfH9yMjQvJ04wEhP7f3PypUXRrl27RdmPro1Bw==
Received: from DU4P194MB2971.EURP194.PROD.OUTLOOK.COM (2603:10a6:10:641::19)
 by AM7P194MB0930.EURP194.PROD.OUTLOOK.COM with HTTP via P2P; Fri, 18 Dec 2026
 19:56:47 +0000
Received: from DU4P194MB2971.EURP194.PROD.OUTLOOK.COM
 ([fe80::e38e:ed60:52c6:4554]) by DU4P194MB2971.EURP194.PROD.OUTLOOK.COM
 ([fe80::e38e:ed60:52c6:4554%7]) with mapi id 15.21.0731.009; Fri, 18 Dec 2026
 19:56:47 +0000
From: James Sawyer <jamessawyer@outlook.com>
To: Kuniyuki Iwashima <kuniyu@google.com>
CC: Willem de Bruijn <willemb@google.com>, Eric Dumazet <edumazet@kernel.org>,
	Neal Cardwell <ncardwell@google.com>, "David S. Miller"
	<davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
	<pabeni@redhat.com>, Simon Horman <horms@kernel.org>,
	"netdev@vger.kernel.org" <netdev@vger.kernel.org>, "stable@vger.kernel.org"
	<stable@vger.kernel.org>
Subject: Re: [PATCH v1 net] tcp: Don't queue skb to listener's backlog.
Thread-Topic: [PATCH v1 net] tcp: Don't queue skb to listener's backlog.
Thread-Index: AQHdjynqMUQb7Tg880W3oHjB3DqKKQ==
Date: Fri, 18 Dec 2026 19:56:47 +0000
Message-ID:
 <DU4P194MB29711C194F8159B8FFC39508A75C2@DU4P194MB2971.EURP194.PROD.OUTLOOK.COM>
References: <20261205112906.1410872-1-kuniyu@google.com>
In-Reply-To: <20261205112906.1410872-1-kuniyu@google.com>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-traffictypediagnostic: DU4P194MB2971:EE_|AM7P194MB0930:EE_
x-ms-publictraffictype: Email
client-request-id: aa84541d-1c18-4a1c-87ed-a6f6470e67b9
request-id: ac99e777-77a4-49bc-e5e1-08df5d410ca9
x-ms-office365-filtering-correlation-id: ac99e777-77a4-49bc-e5e1-08df5d410ca9
x-microsoft-antispam:
 BCL:0;ARA:14566002|24021099003|55001999006|15080799012|37011999003|24121999003|25031999004|22091999003|4140399003|25010399006|2604032031799003|31061999003|38102599003|16041099003|19110799012|8062599012|8060799015|3412199025|440099028|102099032|53005399003|40105399003;
x-microsoft-antispam-message-info:
 =?utf-8?B?VXR2bnFSZ0ZFbnpCUGtqbGg0aXVNdE91WnJLK1JpYjhYV0tEZDlyL1ZvL3ll?=
 =?utf-8?B?amJrZGNNcWhTQXY3TTVQRUV3UElxSGFoNVk2eEZDSUxVempNKzJmTFkralp0?=
 =?utf-8?B?Q010WE1YL2F5RUhtaHo2a01XRVNVaWVFSk1mRTV0NVRocnhpR3JCbTVYU0Ri?=
 =?utf-8?B?TiswVVg4MUhZZnFtSGp1bTRRZWRXV2hhMXZQZTB1SnJTaEM5TEsxV2d4WHBG?=
 =?utf-8?B?R0NJSHcxM3dOZFVzN25ENnhvWlRnVEpWK0VrSUVwSXFTSFRweC9KWjNhS3Z5?=
 =?utf-8?B?c2RLRm1uUVZRU2c5Qm81QllyRUlERzh6N1hCRS8xZHlNOHJkbGJ3Qy9GbGlp?=
 =?utf-8?B?UEk2S1ZwQWl4REZyblphNVFVVVU3WGRzRy9tK2IyRUx2V2tFZmFUMXI3b3B0?=
 =?utf-8?B?bFZ1b3htMFlyTXVXdFJWSWRJeWxVRENMZHcxK1hLb3ZBTE5IZ3hqTEZaYXdC?=
 =?utf-8?B?c1A1eVd5dzY0dUpoZzBNSzRWbDJ3a1dtTmNXSGNCcFFoQnJkQ1NCYmtwQkt3?=
 =?utf-8?B?ZVJRM0tWKzc2OEpjUjRvMW5XZ2taanFQT1J1eGl1OXZ2ZnY2bGtLR3RoSVZS?=
 =?utf-8?B?ZXJSTGxUNmtBdFU2ZDZrYTFnNlBwQlIyeWE4cVdINGdOSW9SVzJIRTZid2s4?=
 =?utf-8?B?aHNZTXpNVkZXdENmSnVnOGpieXVsQ1FzK29CbnkrbDN2WktjcEZhTmY4STFS?=
 =?utf-8?B?UXZ1UzBXZkk5ZUFQbW1lMHRDZytxSDF1U0puMzhVOTd0UytkRmFhL3hLNnRT?=
 =?utf-8?B?cmdLTEpjRFk0Zi93TWdzend2aFAybTNMKzR4bTcvUWxqNWIwd1FERDVVajJQ?=
 =?utf-8?B?TmVMNCsvUXF4MVpnaktTSDVlT1N2akVTc21kZEY5SlN0Y25oT3duc2UvZmQ2?=
 =?utf-8?B?WGJsMzJqRm4yakUvR3VYeVhxYnRqSytOZzc2ZEpBUlJLSWNLaVE5WmhGdXZE?=
 =?utf-8?B?bjZDbms3am5JNTJNNEdsMHNueCtLKzBOcW1IenZxWmdGWFNkN2dVc01uRkti?=
 =?utf-8?B?RkJ2SHRmVDlEeDdTRkJ2czNkUGIzWjZnZmxpQ25MOS84Vmp4QVk0YjlnVm9I?=
 =?utf-8?B?QkpLdXdTcEdEc3kyMGxsMWdZWnl5NS80cGdJL3RKRUtITmFBemxRUHRiVjhU?=
 =?utf-8?B?c1Z6OTdyMFIyR2ZEM3hDN0VlWVNrOVh4SFp1b1FUL0wwWENHUEZSN2h2YTlM?=
 =?utf-8?B?QUwrcE9yWGI5Z080V080YVR1L21MWVBqTXRWUENQWmYyWnhnbm5aSUsvNW9R?=
 =?utf-8?B?RGdpQUNETzlXMlViQ3dIVVh2dUU1dVFjSzF2N3VGSmVPNWZBbnFLaHE1ZTZj?=
 =?utf-8?B?emdmRnZXL0dETDl0Z3RyNUUrZlhpeXBKaTRmUVg5Z21mYXNRK1BacVcvMXBE?=
 =?utf-8?B?bDR3TWs2OHpHOEJnLzE2dnJvOGgrbmordHJtWUhsUUVQWUZHUHZXRGVKR1VM?=
 =?utf-8?B?WjRsRmRyMC91M1VCc05qdWgwV1RhbE56VlR4Sm1OajBIcnhTNnlyTEdvMzV5?=
 =?utf-8?B?N1Z6TUE5K2RHN0V5UXZnUHg3MEt4Ump3V0JzaDJHTW9hL0l0azhWVkdIVjRS?=
 =?utf-8?B?dDJHQ1Y2S2IyTWE3aUxPdW5XTGNuVDBxdHJ3QWZxeGlNbDl2TjcxdlRWYlZm?=
 =?utf-8?B?d05BUFN5Mkl6OGEwa1RVTEtXenpjZnc9PQ==?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?utf-8?B?VWYwWVpSaWZrbDNxTmFsMUFPalBOMVpOdVVRV0RrQU14Qks0YVAwcmsrKyt0?=
 =?utf-8?B?NG15Y1ZLbXVKS2lUQ1REOG12WERqR2ptd1htZjM5bnpjWk9lemFvbSt5emZO?=
 =?utf-8?B?THRGaGVjREt5VDkxTTZYclpQU0llVHJJaFVDQUpLVk4vczhXdFFKZW9sNDZR?=
 =?utf-8?B?cW1PU1ZDUXhkc3ZPOTVDYmJGRDJRdnRLbU9nekRkRkFjQk95OHpIWlRGSVhv?=
 =?utf-8?B?UXdJRk5YanpkMDE0eFgxMmozT3JNZklIUGFSWXBnOUJQTFh5dVA2RmJEWklL?=
 =?utf-8?B?TnJWdUoyUTk2RzloRGt0ejlwajlhT24xWFFFRlp6cnJxMCtPSTVVcnNNYWpo?=
 =?utf-8?B?RkhLaG1qeHV2YTRnN0lhcmNJQWhiWlBWN0IxK0ZjZ3UxVXFySEp0SHJNaU5E?=
 =?utf-8?B?VjBDVytId3dNTzNyVzV5aStpcnRwY0RSalU3bG1RZ3pLTVJKQnVLZE1VK3JE?=
 =?utf-8?B?eDFrb0lTYWZtY2VRY1lxQ2V0Y1YxUi91cndFUmZRcHdFUzlocno5amgxQ1Aw?=
 =?utf-8?B?a0F2SEhnWlZhMEZHdGNZemlyeWR3SkIxdmErZ3hLT1NUQVBCM3RBeFNWRXBk?=
 =?utf-8?B?Unk3endCeDNlT0tDOVQ3Uk83b24rL3NIRlc1dkZzTWI0ejh0QTZQQTVBenFN?=
 =?utf-8?B?SjRuSEExcEs4MzV3TitsVlI5MC9HRnBTTmxQeG9weC82RXpNaFYvYzRoQy84?=
 =?utf-8?B?SkVKa1Z2QWM1T2xTQ3RKUTY0TEFsQTVjOUNBUWdPdUk0d085ZlVnL0thditC?=
 =?utf-8?B?SmFoS2w0NFRmYkdHeTRDcGMyU2IzSEVSRjVnY09LTTFZVmxiY3ovUGpwby8z?=
 =?utf-8?B?MldwTG95aFp0UlA1U2NkdkJUcEx5MHhoNWVucE1lYVJST3I2MG95RVFodnYv?=
 =?utf-8?B?SUMyWmJtZ1dmYTI3UWIrTmxYajhGakFkWGZHckJvZWY2c29wMTZCN1BxQkwx?=
 =?utf-8?B?OWdsM3V6MjlYend3aUdSekhhSVdMa0p0QzhTZTFMeGdFM3gyNFdaRWVjVEpX?=
 =?utf-8?B?L2VxSGVZL0V2ZnVXWHBFUkxnb2ZvR2NnQU5nalFDeHA2OUt1Q1FjcktXaEgv?=
 =?utf-8?B?MlNsWENMSXBUV0NpS0hXeXdCVjNoUEU1TDd0dVIwTEg5YXhHcEZXWXgxSFdI?=
 =?utf-8?B?eG83bjhsUlgxUGpseTZOa0wvUklNNmtNTStnbk15UWNuTDd5UmZXSVhTdGg3?=
 =?utf-8?B?cXBiSFUwdHFWekNxcGI4cXJ3ckFFalQwYkJ6Q3dmcmFQdkNWQlJlRGl5bEhy?=
 =?utf-8?B?dHUyUWVjTHJNdExNamVOUkd5UHEzZjBNYVR6SDkrWTlXR29WUFFlSkQ0dkZK?=
 =?utf-8?B?SzN5bndRUHI5aXBIS3I5amZ1QUhFS2tna09hOGZXY3B4ZWYwbjVjYU9FeTEx?=
 =?utf-8?B?d0ZKeC9pdXpCbEZVeEticXpDMjVHN1BJNHJPaU1qUTFBT08zbXJtUC9pM2ha?=
 =?utf-8?B?ZUpqMS9ETWtpZExhWXc1OVBncW94QW1VWnV6VThKUUJTNzMvU1RPdWJtVDRW?=
 =?utf-8?B?b0t3cndBWVdHSnppWUxJWklrVEdOSE1iN2F5MmdaL09xMnkrLzIzbE5CaTRW?=
 =?utf-8?B?T283SlNaelZJUHEwZExmNVA4Ry9xOUMvV3lOOWJ2a1BJQTFXKzh3a1dVM0d4?=
 =?utf-8?B?allDcnk3eG80bGVUeFJkUkgvV001ajdPMUttNTNiZTZaZWk4aTFSNmFMNW1k?=
 =?utf-8?B?ZkNDN1FWalFoVjRIR1gvdStTSzNUY2pIRm1SR2N5VmJIazVPVkYwVW43MDB5?=
 =?utf-8?B?eVA2TzZCMVhMdHg3a1VHc25CRHF0cUZVQUY4aFpKSmI5MTFSaWZBbFNCRlNB?=
 =?utf-8?B?a3UyM2JPSUVMUHZaQnJuc0NlV3Y4SngyOG8zMkdBSjhKRFhSMVlWaGM3ZHdP?=
 =?utf-8?Q?E8DWevz+8y580?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <E07F02986B43AE42969780D4C3636AAA@EURP194.PROD.OUTLOOK.COM>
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
X-MS-Exchange-CrossTenant-Network-Message-Id: ac99e777-77a4-49bc-e5e1-08df5d410ca9
X-MS-Exchange-CrossTenant-originalarrivaltime: 18 Dec 2026 19:56:47.6607
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM7P194MB0930

SGkgS3VuaXl1a2ksDQoNCkEgZGF0YSBwb2ludCBmb3Igc3RhYmxlLCBzaW5jZSB0aGUgcGF0Y2gg
aGFzIGEgRml4ZXM6IHRhZyBidXQgbm8NCkNjOiBzdGFibGUuDQoNCkkgcmVwcm9kdWNlZCB0aGUg
TlVMTCBkZXJlZiBvbiBVYnVudHUgMjYuMDQncyA3LjAuMC00OC1nZW5lcmljICg3LjAuMTQNCmJh
c2UpIGFzIGFuIHVucHJpdmlsZWdlZCB1c2VyIHdpdGggbG9vcGJhY2sgc29ja2V0cyBvbmx5OiBv
bmUgdGhyZWFkDQpjeWNsZXMgc2h1dGRvd24oU0hVVF9SRFdSKSArIGxpc3RlbigpIG9uIGEgbGlz
dGVuZXIgd2hpbGUgYSBmZXcgdGhyZWFkcw0KaXNzdWUgbm9uLWJsb2NraW5nIGNvbm5lY3QoKSB0
byBpdC4gSVB2NCBhbmQgSVB2NiBib3RoIGZhdWx0Og0KDQogIFJJUDogMDAxMDp0Y3BfdjRfY29u
bl9yZXF1ZXN0KzB4ZC8weDkwICAgQ1IyOiAwMDAwMDAwMDAwMDAwMDhmDQogIFJJUDogMDAxMDp0
Y3BfdjZfY29ubl9yZXF1ZXN0KzB4MWYvMHhmMCAgQ1IyOiAwMDAwMDAwMDAwMDAwMGQ4DQogIEtl
cm5lbCBwYW5pYyAtIG5vdCBzeW5jaW5nOiBGYXRhbCBleGNlcHRpb24gaW4gaW50ZXJydXB0DQoN
Ci0+Y29ubl9yZXF1ZXN0KCkgcnVucyB3aXRoIEJIIGRpc2FibGVkLCBzbyBvb3BzX2VuZCgpIHNl
ZXMNCmluX2ludGVycnVwdCgpIGFuZCBwYW5pY3MgZXZlbiB3aXRoIHBhbmljX29uX29vcHM9MC4N
Cg0KVGhlIHNhbWUgcHJvZ3JhbSBpbnNpZGUgYW4gdW5wcml2aWxlZ2VkIERvY2tlciBjb250YWlu
ZXIgKG5vbi1yb290DQp1aWQsIC0tY2FwLWRyb3AgQUxMLCBkZWZhdWx0IHNlY2NvbXAgYW5kIEFw
cEFybW9yLCBvd24gbmV0bnMpIHBhbmljcw0KdGhlIGhvc3QgYWJvdXQgb25lIHNlY29uZCBhZnRl
ciBpdCBzdGFydHMuIE9uIGEgc2hhcmVkIGNvbnRhaW5lciBob3N0DQphbnkgdGVuYW50IGNhbiB0
YWtlIGRvd24gdGhlIG5vZGUuDQoNClN0YWJsZSB0ZWFtOiBvbmNlIDVmYTFkN2I0ZjUyOSByZWFj
aGVzIExpbnVzJyB0cmVlLCBwbGVhc2UgY29uc2lkZXIgaXQNCmZvciB0aGUgdHJlZXMgdGhhdCBj
b250YWluIGFkZTk2MjhlZDA0OSAoInRjcDogZHJvcCBkc3QgaW4NCnRjcF9hZGRfYmFja2xvZygp
IikuIEkgaGF2ZSBvbmx5IHRlc3RlZCA3LjAueSBhbmQgaGF2ZSBub3QgY2hlY2tlZA0Kd2hldGhl
ciBvbGRlciB0cmVlcyBjYW4gcmVhY2ggdGhlIHNhbWUgd2luZG93Lg0KDQpJIGNhbiBzaGFyZSB0
aGUgcmVwcm9kdWNlciBwcml2YXRlbHkgaWYgaXQgaGVscHMuDQoNClJlZ2FyZHMsDQpKYW1lcw0K
