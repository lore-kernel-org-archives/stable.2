Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.39.35
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798627135;
	b=SYgL1oRKYUsDiABhkKAX5kLtZ7Tg82/vOSCw1SIFQ6jcUgudiIowVS8Cqi/3+M+Uxr7g
	 ghBhKBVcOMugD1a9SYiT2vz76OSHTHxtI9+OwCtR4fXw61iN5eSDXej0hDmvieo80pKfN
	 xBPwwpFMav+nmkmFxv0NhPJkkII9ZXECvJoyClj6UDjO4lMtAI4fQK7kxMsFz98ahCyl5
	 nSK5tIdjAAM8mV5X3K+JoB33KCpyVI1CXpDQiGpZhPsjMGORJtBqiTVNf4VmPBo/H6xPd
	 sgHA/GlKjB5JQSaD4jZZeaqqvv5VTxb4I2+EF/06X33ttx+MUb5wRaGw7FbxGz5zLEQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798627135;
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
	bh=E7w1IXZW66BdBFWZ1eu7OoI2ZKaoWec5QXVQPEX5OBI=;
	b=cPiHHWnHENiI34yPaekEP4YowtEFE7OyNxlo5E47vdaKHA+sIKGGuLU+DEvjVitzSgks
	 vN8UbZ4ofERihgjyu4ai1gC/LKHhJx8Ju+3sBVr/BQ89HFnROy55oKq7fzuasz99Xpae1
	 fP2r2wLJnZunMAewbNUQsvnmluE8xHTXcqdtNusYEja9vldzmn26kDZssEAmn8gvMxnWw
	 Dv1u96orpr9YSil8zeBYNSsjNPvpy21+8AWXoo24ajaQDsW0WYQ9/Xgx1B/ZvBnEpVCfs
	 hlfc2qkjvKWx8I/+MVNWgPaKGuCS2YpV+/A7QrrBgogb2ztQs1dqUAlF9l/hHvhrECg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=outlook.com;
	spf=pass smtp.mailfrom=outlook.com;
	dkim=pass header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=iyf4o9IF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.103.39.35
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazolkn19011035.outbound.protection.outlook.com [52.103.39.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35865606A68F;
	Wed, 30 Dec 2026 10:38:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35865606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=outlook.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=outlook.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outlook.com header.i=@outlook.com header.a=rsa-sha256 header.s=selector1 header.b=iyf4o9IF
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=PwLWkDiUKxkrn1ZkF3ZsnhyCbyxJ0IgKboClvANUUCdZxDjyJovA+xj2IM4Izym2+R4777PMc6YkkqFn704k2YFu0Mh9ukdT0nv5N7TCiTY7Mpa18tY0rPcfBJ1n9y+7cAVYF8l0NXLAZQT1lHOiO9xc52Ru6eL1k2Zm6a0vWJs0ZCd2jqkn9X7KbNiRngcfzQgRDbleb9we0cHetRGz4e4mpQKcC9I0rLrZPtD/rAzCXlmlIsXHoBSIRWETDXY7UhwZSWczS6I6wXekfKJP2cIJA2YpAxRlbSGhnCAES8qyI1B0vvK18DyUTnO+oKXtEMYulHDji/ztOEbkzFDeFg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=E7w1IXZW66BdBFWZ1eu7OoI2ZKaoWec5QXVQPEX5OBI=;
 b=Rmp0pSrlUAoG16YhRxzsY2CkgnLTzdbFeqi1lr1LTKENsM2lxvIb9QOqLPfOziAu5uUr0SaW9/9PPoDqKQnhFbK5hghyhxzCtAZUCg2+cy54WM8YVdRbLTD1+ZnBCwfV9KsLxMC7T+EsaJ/hkHEH/uwCHdJLgXHi3qs3dA0wgohIxGBp2b/rci7QdRQjdPE2+cz4sXplYSU+51XTYyTEh3RwhAZZ08sZjdAtM0KNR+KJuwNxGqDa5iKI8HmmcqgI+ceiHfhoEPrwQLVefjpPwBa4X4j+cgarOk2uIUCHBkRM4YZK2n3jMqFhujGJEw2KYn49zX8tV7yQnw81qFNxyQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=none; dmarc=none;
 dkim=none; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=outlook.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=E7w1IXZW66BdBFWZ1eu7OoI2ZKaoWec5QXVQPEX5OBI=;
 b=iyf4o9IFi2GHbabFyT99ftjtH6ZsUKVZiwsSqoJxpRiIQkJiox/wpOT4Wzh+UTeznsvUw2DD0qjMZMHrW21LI9sKjpsGw+ITlk9wc6ajqMvt9EC7FnzvEFkL2o+Prg2qz9jTZwCX1yMi4MB1UOtS/Sk1etAPGPm9XDgxjlBwfwGN8wKAvvhaMCUzUUyZIMv/0z8TGPgLrPetBS53qJCXOB3ii+MNmP+kHiaSUnmlR1U0MyYL1/fLLuowgz6u9o4y2NCbgGsAHT38smx1WvZHf/IiIcbZTw7NU9YRHq9gcWc0KFKHFSd46I3er6J9cJ0WFk78YqiiWgU6OMj5KFuegA==
Received: from DU4P194MB2971.EURP194.PROD.OUTLOOK.COM (2603:10a6:10:641::19)
 by AM8P194MB1155.EURP194.PROD.OUTLOOK.COM with HTTP via P2P; Wed, 30 Dec 2026
 10:38:51 +0000
Received: from DU4P194MB2971.EURP194.PROD.OUTLOOK.COM
 ([fe80::e38e:ed60:52c6:4554]) by DU4P194MB2971.EURP194.PROD.OUTLOOK.COM
 ([fe80::e38e:ed60:52c6:4554%7]) with mapi id 15.21.0779.007; Wed, 30 Dec 2026
 10:38:51 +0000
From: James Sawyer <jamessawyer@outlook.com>
To: Qingfang Deng <qingfang.deng@linux.dev>
CC: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
	<davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski
	<kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Paul Mackerras
	<paulus@ozlabs.org>, "linux-ppp@vger.kernel.org" <linux-ppp@vger.kernel.org>,
	"netdev@vger.kernel.org" <netdev@vger.kernel.org>, "stable@vger.kernel.org"
	<stable@vger.kernel.org>, Sashiko <sashiko-bot@kernel.org>, James Carlson
	<carlsonj@workingcode.com>
Subject: Re: [PATCH net v2 0/2] ppp: fix two multilink reassembly bugs
Thread-Topic: [PATCH net v2 0/2] ppp: fix two multilink reassembly bugs
Thread-Index: AQHdmEn1yQsvVurVqUqGIyT/sOhWdA==
Date: Wed, 30 Dec 2026 10:38:51 +0000
Message-ID:
 <DU4P194MB2971A02F3E4C46B7C7E57B3EA720A@DU4P194MB2971.EURP194.PROD.OUTLOOK.COM>
References: <20261229-ppp-mp-v2-0-1c8347fdf5d7@jamessawyer.co.uk>
 <8dd363a1-4b85-4033-b9f9-1ef0c0ea76ff@linux.dev>
In-Reply-To: <8dd363a1-4b85-4033-b9f9-1ef0c0ea76ff@linux.dev>
Accept-Language: en-GB, en-US
Content-Language: en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
x-ms-traffictypediagnostic: DU4P194MB2971:EE_|AM8P194MB1155:EE_
x-ms-publictraffictype: Email
client-request-id: 612ef4c9-a02a-4974-92fb-ab02b4bdf9cd
request-id: 9dff6463-4c63-4ae9-a9b7-08df66611867
x-ms-office365-filtering-correlation-id: 9dff6463-4c63-4ae9-a9b7-08df66611867
x-ms-exchange-slblob-mailprops:
 igNrEvV8uhEjvtWg4HuO4afqtzhSzTL4ff6LT1fKx8X4wj+ADJPiqTD8UtkCA5/+Zy1piFIf2YfMckjV1ga8u0o8w+MXlxa/csrOR8ZN48zCcuacOFVjZoh77Gq+1nfs/hb4vYR6taTCn3ZbQGtPZme53Foj5v9yXEafMpsTCYUk8bzJlFkVAjsou8n9GX34ZvwYohklmESjt+fgpz3ec2GHBsXa5+qCeTI9Gx9uiHuuMLKaLvj8SfuvruqvHBXdyB20LQOIu7n/GiNzOf7D+V04dEaZ7tYsW5wfj1OJ2pxVZVuWHWkO6AXG5N6cmpHUT9nTth3/PiZXqI6UNOj7Crv5Rgx+uPp1d74VeYlvNld9NrHRLYqgCXZQaS9/+FU2M/6R9GubcskSw17Xl1QdzZ9sp3KBymfleGwQLe6iykrKDPgxhcUAR3DHv+kWrcwX66fS22SOK/9Y+FBChDTYpPkHC6g3MbmS99Fs7U/ARPsRqNyhpe3YQP0UIIjN0RzNvtOsQyVM31JfThnVc9qe4ls4xdHfezZo8+P+Goza0BtJzfn7goPenL/MsAYWAt9fLVvSLKQJeSEWcLpN2LHJm8lUpiP+i7eutjgDHopW7VnQM1+6t9l/oqaPqxd9ABbRs3c6EKnw2nyq1UBAg7agqhFR5O6M7+DiFVE3lWTOHAyVtX/QzmwwFkdRqeOq7cxMN+S3mY06gu8=
x-microsoft-antispam:
 BCL:0;ARA:14566002|19110799012|261223233016899003|38102599003|31061999003|2604032031799003|8062599012|51005399006|8060799015|37011999003|24121999003|15080799012|25031999004|22091999003|24021099003|55001999006|4140399003|25010399006|102099032|3412199025|440099028|19061999003|40105399003;
x-microsoft-antispam-message-info:
 =?us-ascii?Q?aDyY0bBUbbYylXb1B9P5/VRI1fgahgLCthst99BVKomIf49r7mlDST8mVR2j?=
 =?us-ascii?Q?Pp+dYBEM0C+vXp9Cs85YeDMWBUW4uz0BoNDKEt0Fcgatch5el4LO8vUuisCx?=
 =?us-ascii?Q?7h2wwEXMaE7FM0a14qgxZmuEwUrFf/+WT5HGqRbgrlk8SURKQPiOwJFAjWIL?=
 =?us-ascii?Q?KbwyzhYuoi+Crzlrl6cpTCt+wYRyUW+0/T/d4oPsjuTlKO+YTr1mGzyWwGIe?=
 =?us-ascii?Q?0zkSw3NeVLhTshDKtdrmHhSGpyL2cQJMZrr8HWORussAGKWUcLYcjmlILOWT?=
 =?us-ascii?Q?iwH4fybrRmlMj+uVGt095Pfm8IJIoocgbDyrkYmJTY+3+HSWRMTssNxlmBUq?=
 =?us-ascii?Q?p8I5vBv+079pcvx+k2pSS7ZVlb5ZRDIcw/SItaQ5l2bF36KpyZgn8/3ljPfu?=
 =?us-ascii?Q?enKL9I4guAIi+P8k21utOghQpssmL1Qf+XNwFqETQMJ5VF9kV2uPwbaoHf27?=
 =?us-ascii?Q?cSOjnkQhT/63b5hSH1KepTalERm6fRQKqlq+XhWY2Fc9gRYWfqk07oE5DUhA?=
 =?us-ascii?Q?5681pooQkFcaga4yMKinyKIWbt2/dH1ttpGhqO3RSONOnphj6CByCRY4qVRk?=
 =?us-ascii?Q?+69QVW4Aw7BqJ7Sggdgfac9tpIacSlFICgCO4s7jQP11nLs8jTlIpG5K6lMg?=
 =?us-ascii?Q?hsaUW0V0ToX5cjKijEoCAZLLm+AAZ/WtNKQlglukbLKWGoGImbguj+kDvL05?=
 =?us-ascii?Q?2ei5qR0SrSvD22OR+EBrcboHAWVmsXoGMaYVU8WUSynvaCYv9sZ4u9ZV0sN1?=
 =?us-ascii?Q?XQTAMoZP436nJV78ou6bTxYczXzNmqtFIPKN12iIef0aTkTYdIUaMsHPzAj5?=
 =?us-ascii?Q?/U6Bfzb0xkHeE5BsEpRw2cBPbByZexizd/K35Oowgoou6iiKxeaDlguqVodG?=
 =?us-ascii?Q?TWeCpN4JswoD3uJ9XihACHVfaRVhL/UQOWfR6pMYJx8LV3yIJMSYgYM4rZGj?=
 =?us-ascii?Q?Ja+K0YS1GKC6pNo553Se7hBlNuW/JK+/MftpSBxh86zj2Zkcuz38YK5RtTi8?=
 =?us-ascii?Q?nNPXYjfhiHT/rRJuaNYi3fURDQ4drRPjWldUES97wYBHO4Jk+N20pEWIO3Vi?=
 =?us-ascii?Q?fa0gxnxSYEv0ZNISDrxSGz39az70F15WneH6Z6YjVlR/aU8qgcUaXebHnuN+?=
 =?us-ascii?Q?VqdjGnCB/Ccbnb0FZ25BnfSAbJiioU5bXmqYjVmWLWExKlnalUbb59m+VoiN?=
 =?us-ascii?Q?DCarYKCvE1Qk47mlfK04GOdK0ar0Q2SW7W1riQ=3D=3D?=
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?us-ascii?Q?p1TgyGaCJcBLNhTOVKord388BxFTVuCSwwTsq8FLAGPFSP9CYXIdKioTSL2J?=
 =?us-ascii?Q?URAEngN1JSyG4+DOb0iJ7NtX2oyj9pCdTpJ7BKJO8m8JtLNiuzoOHYJtw471?=
 =?us-ascii?Q?RftLrP2slCmUFkbDIUUbhbfVNh6qY/8iYzSuyC1K3hh1TkOmiKYNet+Pffgu?=
 =?us-ascii?Q?03eEqvicehzxnTy7yXZQhKrHi02WRN1lvjHItunkRYqwR5cv4l5ZbS2PHoZf?=
 =?us-ascii?Q?vXMDAPhIrAJ+zc2mhhjm9ETUnJ11ibbNcQar69rU9IadzT6/wWqt7eatUthR?=
 =?us-ascii?Q?raS+OyN7aoFK2IDnXRim8Nyy8gc+uKsmSc/IYi3D/jdgXKwcE2Kue87T5og4?=
 =?us-ascii?Q?VQlkOjD+92DItZoSO29/QRjJI3wrMdqr6GbbQgof+s7M5BshHTQ1o7ILComj?=
 =?us-ascii?Q?r9KGxfAAxxpGj9a3Mu+oxlImjvjyfd4I5zP/sAGbsO5H8o2M1xZ4KYZMqlay?=
 =?us-ascii?Q?NocAZ44J+NcnYJYgXVj9LJhkFNxeO0bjNcw6BGYcfra9vLx9DRhWnGXBs5Uz?=
 =?us-ascii?Q?W+O3+EoBLUnksCSv3ROJoGCrKuIEc4ZfLCDy+6L2YOfogbk8hapeSgBVQrUK?=
 =?us-ascii?Q?O+Eflzfl48sDjMBXb5IExsnsBuXWyLf1FbHQT4M1suR96yKA+jEg0ceHTSNr?=
 =?us-ascii?Q?YvIvBA1Cm5pO486nAIFJlxxCH83c00+ff6Hr0HSC0vbI4uDCkcm8+uMMxRpV?=
 =?us-ascii?Q?vDNEei5DIjqRYBUijzI0uKeHzU0Lwet7q7w+ZphQANGpLPoCE+I4FCXys5Kg?=
 =?us-ascii?Q?DL9VMq0PLq/HNru68LiR8swtqu+viYcZu6J+WnHATqBDuo/kf7OsUaAL8e73?=
 =?us-ascii?Q?5GOB8h4LpCBjgqpi2l8It0Zih5IEWtODBvy0vKmdqkQtfLbOgq6LVwI6TFgL?=
 =?us-ascii?Q?CO0nxTbE1YJIT6hIGJ034SYHEfe54lzmrGBpY/NvEKNl38J3o5urEf4k3WAj?=
 =?us-ascii?Q?1+TLTd1HwxNa5yxpOFF1zGyavvzjD4hwho83kxLdsd+LTFTvZIs+4Cg9YZ+9?=
 =?us-ascii?Q?UmGfpJz5oajK0f7+mugeJTKkTL4C4DywOqUBejr1fime1GRagcD81d6Lurox?=
 =?us-ascii?Q?AY31ncAAqzCt3MR2P2dc3b+3oHUXVqwyhLbi9RqjPPwOjmLqzBgt/lOMoZlR?=
 =?us-ascii?Q?l0IxdgqK/H+01xpSeMAQRhJzPPD572IAihM24Y5h7nQZo3D0wVYdHx6KDWf5?=
 =?us-ascii?Q?FPbSDVSo7SjbR85+4LrSKYnEPusHum9QNVci00Nke9+yBDisp3JS5uJwWZnd?=
 =?us-ascii?Q?Ja+HkRYj7VDD4ETMtk3vl77WrGUcFs4MnJLQ5ekb1z3Dge2axJmNWsKYO/ae?=
 =?us-ascii?Q?zlqWuyOG0wmWsJ/Njtt2XONzvky73DFQqEIHcb8d510QGlKu+1rQIahs7H45?=
 =?us-ascii?Q?HbsT3lZ9awvRGaEKUS2gZV37K8al?=
Content-Type: text/plain; charset="us-ascii"
Content-ID: <EADEDC6F69ACBD44BD13C99E893B3EB8@EURP194.PROD.OUTLOOK.COM>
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
X-OriginatorOrg: outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DU4P194MB2971.EURP194.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-RMS-PersistedConsumerOrg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-CrossTenant-Network-Message-Id: 9dff6463-4c63-4ae9-a9b7-08df66611867
X-MS-Exchange-CrossTenant-originalarrivaltime: 30 Dec 2026 10:38:51.5758
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 84df9e7f-e9f6-40af-b435-aaaaaaaaaaaa
X-MS-Exchange-CrossTenant-rms-persistedconsumerorg: 00000000-0000-0000-0000-000000000000
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM8P194MB1155

Hi Qingfang,

On Wed, 30 Dec 2026 17:09:27 +0800, Qingfang Deng wrote:
> Given that it's outdated, unmaintained, and flawed, I'll consider
> removing it sometime later.

I have no objection to removing it. I don't use multilink, and I don't
know of anyone who does.

I would still like these two fixes to go in first. A PPP peer can panic
the machine with either bug once multilink has been negotiated, and
stable kernels will keep the code after it is removed from mainline. The
fixes add 16 lines and are tagged for stable.

Do you see a problem with the patches themselves?

Thanks,
James
