Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.192.73
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798131227;
	b=w5K7ufhhY6utaXApxkeQtr2+HzmN89EReHzJbzFuXxveBrkALH7AqW2V5tdU4wS47wtS
	 OLYd14lg9+FoBlXRhB5SjzGjA7BwZkYNO+zBrBkiGYFOJQQB9dadfIaM5yazLtAxNVlxy
	 uIYe76VMGLSAUmSuArmBb9ZssZchgYnveM6Hvt8dHofb2jj2Ob4I+fLM1aJWI2jyuUT3a
	 rxPVbe4K2bIECjS8Za1pQ/tl5ykZlV6mjZnzpgnoFpuOQ/GXhXA8A3K0j0CkmP9Ri+Jue
	 Tx7Zz0K1d7PhFmdFczhjDhSGtgkE075MbQta+Gyfewu2orwSPqRuGwldIl5GpSNbYcg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798131227;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=tZRd/zWqidwqtlx1EqalrdfKcsocIl1Gbj6CCZRk5ss=;
	b=RHGZ9KLDrbnWkI3ZYdaczb0bEBMVwRGRD16pNE8oNzZh10rk+kskaviTM+s2A9bR2mXj
	 hBST/IR4P5zdYWLcaRM8xBKgQRK3fzbq9WKuaX6cKo36A+4/o0P8mDvFxQbZWQJD3mEVX
	 ku/5+3vzthGdsYnHk6Q5wLAZ02Lv8NskH4/k+v0h1RZc0hpDUFokzR1hkQJ33ox2KGe+J
	 zCiL22sRk8bYQqMlLg3mLBnh4sjAYzBppTx7sPWuI/abwRNOFtkmfZpemqO/NemfirAiG
	 zPJSA8LWCxlsUJqFmNj9jymVWW3vbTp7qrVqZGNZW/b8ejfA8dPivccRt61JiMiRccw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=selector1 header.b=Eahqn5Wf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.192.73
Received: from YT5PR01CU002.outbound.protection.outlook.com (mail-canadacentralazon11021073.outbound.protection.outlook.com [40.107.192.73])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E78A4606A31A;
	Thu, 24 Dec 2026 16:53:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E78A4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=selector1 header.b=Eahqn5Wf
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qBwN80kuhAXopjUSXlLYTsHdUgD0TG4KQWXt/VwNfCUbNC+Orf1UqmkMhumMo8EiNAuM6Fi1cw+bfUjJ1D7nNhHlf9pvt1ZEtt0k8KG/0E36OzeWoGPx4jEG9etjIMN0YmQWuH5cZJn2sY7V/tQSeW6/v99rjNBu0Mb+gMmBNC6wY6sFl0NAQlH8lty+/9QjyN+s3w0ho+0+Ns5LV2KT/i1qWrIJT6j7J7xFejKl/9aBxpCIGryrLblDfUwwwgDkS9udhDnubFQsldehwYOtdohxQn5s6QxtGeHAK8mMD2uIdiex4apwu3nHDT3l7Iq37bbI7ycP+9HdZ2+o9wv7QQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=tZRd/zWqidwqtlx1EqalrdfKcsocIl1Gbj6CCZRk5ss=;
 b=RlDaiTesOEgNo5C4V+WoHjlcJD5HLZLXqpBH5feIB4MfCj8P6lX1GgNIhoD3SS8PGK+K2VAJDZpbULxKcSGGiVWmI8idSWuwhgUne6mqYDc53P3mCvDQTfeaaYEfBcIbxd4hF5yR2keMgve14fAv9uVLM+JsqDZyjRMA0gJe7TIGcGiiJXeff3DJhqHZx+PFcym0wr1hIQ19nP1Ww3meAlwL8VMYREfCeCcgqK2LA8XNdOQn+86omBWrT31CcgEiFq/NpeJTshCkoM3LdAWf5jUklMD/BvwrnO8JzfL7s+qtaKooaZcHOJP2rbDTxyPQpp+7EglPCK0k6UvrOS76Ag==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=efficios.com; dmarc=pass action=none header.from=efficios.com;
 dkim=pass header.d=efficios.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=tZRd/zWqidwqtlx1EqalrdfKcsocIl1Gbj6CCZRk5ss=;
 b=Eahqn5Wfo7BpuPfIE9nHp1a8XhNTawVTnZ83zvRouNtpiPfRy+wZ52OfogOwppq9kWQEdi3rzv9cgBu9DUd6d7XuJtjNr+93yquV4PmXb3WbTnz+HV25Cxi2wfrj09HxVcjkJ/xDH9tAeaejWTadF6wAYpOo0wD4STcchQ6bcr38ceVvF3XFSg00uJrknVTrldGZtn2HtGA9kM/WoxzCCejbz5vjWajdjwfIOXOsg4AnuX7k1878++7aA+S26+D/JZ3/ErOY6PR8I6NFNJr+m0hepNtTPaONI31A+ZXqdflRMsrlYIXwObPhVnNA5eewYfO3DskzE4tnrqPNgudMxg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=efficios.com;
Received: from YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:1d0::10) by YQ1PR01MB538901.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:c00:104::10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Thu, 24 Dec
 2026 16:53:43 +0000
Received: from YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
 ([fe80::6b9e:a901:67c5:7ddc]) by YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
 ([fe80::6b9e:a901:67c5:7ddc%6]) with mapi id 15.21.0755.012; Thu, 24 Dec 2026
 16:53:42 +0000
Message-ID: <14808950-1d8a-4d47-835f-fbdee1280d15@efficios.com>
Date: Thu, 24 Dec 2026 11:53:41 -0500
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 08/16] LoongArch: membarrier: Add full memory barrier
 in switch_mm()
To: Huacai Chen <chenhuacai@kernel.org>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>,
 WANG Xuerui <kernel@xen0n.name>, "Paul E. McKenney" <paulmck@kernel.org>,
 loongarch@lists.linux.dev, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
References: <20261127185822.158216-1-mathieu.desnoyers@efficios.com>
 <20261127185822.158216-9-mathieu.desnoyers@efficios.com>
 <CAAhV-H7b5trXwZX6tUMz3DbMAS+vz9xKr0M5Hz0PQc1VsN9vLw@mail.gmail.com>
 <ee333f31-f0c4-40a1-9a85-f58db3263818@efficios.com>
 <CAAhV-H4ybY_k2Erf1AQgOLXn0-MGSW5kosF+K3K2S7vuixtB0Q@mail.gmail.com>
 <054ad46a-46bd-4e04-8479-4bc3b19637fb@efficios.com>
 <CAAhV-H4fKNpx2UXiPXM=rLrgVkcx0zNWLPqArWoKQcRFa06hZg@mail.gmail.com>
 <f8422cad-3d83-4416-b391-292f996da156@efficios.com>
 <CAAhV-H4+R8gp2StKjwo5oyP5unpDBPJT04A4w3V6w+izOQOW_g@mail.gmail.com>
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Content-Language: en-US
In-Reply-To: <CAAhV-H4+R8gp2StKjwo5oyP5unpDBPJT04A4w3V6w+izOQOW_g@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: YQBPR0101CA0329.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:c01:6c::21) To YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:1d0::10)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: YT6PR01MB491026:EE_|YQ1PR01MB538901:EE_
X-MS-Office365-Filtering-Correlation-Id: 27ed2f23-f229-48cb-7208-08df61de7798
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|261223233116899003|366016|1800799024|376014|23010399003|18002099003|22082099003|10067099003|261022105027099003|261026121527099003|261026140227099003|261028144727099003|4143699003|56012099006;
X-Microsoft-Antispam-Message-Info:
	yxDV3ZntW/+8dpUIWPwi3LYwPeM/p1UFRfX9rXXC9wskFflZPDqR0zLBVGY/0rhSCQiycpp6FQCdeAKXcdSY9A6yshbgvzqxht3nRLk1C5ur2h07h+xgnxsmrEjvMUeFBnx7i8jZFKlJoXHbRjE5CVERL3sw8ILgbhlcWRoSf9D1kY+tmMeyesMWyQITY0XGSzGkKUKjoZbtc9h8j3hsNc4FSgu3+fhKkB7NRNEiHqPPCTzS+sBmDKqnIm21EOqLYJO+zk1T0azeOMWsakJuUFyuKGVMrgl6V/9nR9GMVCX6t5BGvM7AXXjBJfB0Oc8fl5iTuMsKKcbyoge47tq/IVkQ/18HMJnF+uCVh+4sUFNq90sUATTmCY9w8PIvMeVjxZvgtBOPXm7VPzhNG9eyqGhUfeJkODmz5kl6m32IXLCMq2NOHcEyQQN0Y0H7szPFAtpLnZ2z/vPW3hoKKtCWKiUTL1CqDxTx7ytvDbixkZQe7w8VDFZ6AkDoEJVnHO6m5gcXom1g7DSPco30mkAUGKfcyXFHt5gOdMsxqfAWpgdVjmesUYxdiSELCKP3Kco7PsN0olv4R8CkI+xrQoswIJ6ag402AG2oz+WWZNEDuPo=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(261223233116899003)(366016)(1800799024)(376014)(23010399003)(18002099003)(22082099003)(10067099003)(261022105027099003)(261026121527099003)(261026140227099003)(261028144727099003)(4143699003)(56012099006);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?YVVWSXZFYnozUzJ1L2lBTXZSbDRoR0pSdEhtV0h0cHh1cFpvR0xiVDFZcUEw?=
 =?utf-8?B?NDNLV3I2TkJ3UmRwbHZ1WnRYNURxSWZJUGYrQS9teGo0RFVNeC92cTlIaFhn?=
 =?utf-8?B?TllybTlqU0F2MGd0Z3VZUXVJVm5JcFVoUnNTbmFKWXowM1hHV2UzaGlGbjM5?=
 =?utf-8?B?ejJ0UlBRdTFWSWhtR2lScXRiNk5FazBEUExiYWZwL011VmhNa0dkdUcrT1Iw?=
 =?utf-8?B?MDVwNVRNZ2NoaElGQ0d2RXBzeVpObnIvUjNiNHJmZi92Y2dvRld5UWxJL2Jq?=
 =?utf-8?B?dGtrWEh6TzE1THp4YmFhVGo3SXNBQlRzTVFTZGZvNUNaa3huSXk0U2JjWmZy?=
 =?utf-8?B?R0VMeEoxbzVLY2hqOGsrSHVRZFhPRGE0YjNmc2dLRlB3TjdRNXQxci9ndXJM?=
 =?utf-8?B?SkNzQThROXd6Q3N3cVFCRldFa3dJUUJFZWt1OHpmZXRYc3JPTnJtSkYrYXd0?=
 =?utf-8?B?d2pWTjk1VVN2b0RTREZubnd0UUVTK3RjUkxnYnBkMklaV3E3VElLdlhuTVBE?=
 =?utf-8?B?L016TlMxZW9ybFVrU2U1SFIyUVM0UFZPQy9ld2RmQ29yWVlFKzNoSkJ6OVJV?=
 =?utf-8?B?bFFZN01FbzJnOGd5Ni9VRk1mOER2d1BuSURObnNYWUFrSDJnaFQzMENxSGw5?=
 =?utf-8?B?bTl4VERvQ2ZIZGNXM0VZSHBVbHZxUEtnSE5NL0Iya3dWdVUzczFndVJkdUpo?=
 =?utf-8?B?cGxwdzZFWWVBdnN0RjBGNVpnc3NNbC92VkJwWHhPQlhURlNKRWg2bEJ1SnRK?=
 =?utf-8?B?MEFjZGdJRlR1OTc1Z0dPd05xL1lKc0F1Q3M2d0t1RmJKMkcxSUIzYjVObHpV?=
 =?utf-8?B?cEhFQVFKOC8xYnMwV2FFd2FsYmhrMWE5ZVF5bW5HTU5JSFlkNEJnQW5XWUpw?=
 =?utf-8?B?bDZXeTNLQUFXNGlnMEtQKy90YllUN2RrQzFVZlQvRDFDbzV6WWpON0QzS1Zl?=
 =?utf-8?B?UmQ2bzl3MzlmZFE5SStRNksrSmpHQ0VybUlZSzNJT1VOMDcyMTRyT09TL2sx?=
 =?utf-8?B?TGdleW91a3NaSkNvWW5KNE5XbUpTSk95YzU5d0x1a0dwTk9BYVJZcEtxWDc4?=
 =?utf-8?B?cWNEdzNldDlUOGxrSFk2N3Z4SEVCWGNUMkR2Zll4R3A3VHR6dWlmN0wwcWM2?=
 =?utf-8?B?WStWTS9POVBPZUdUM1FralBFUnFlVDZvWFlOU09Mb1h6ZFE5a2dwSUV5ZlNP?=
 =?utf-8?B?TUFScWNHQjFhTnVUdlVFTDNPcXFudVZRQkFuLzIzRVJ0WjNvUFc2cVg4dHRl?=
 =?utf-8?B?eDRLN1NFZlNpS0Yyb2FuODBTVURPVDNvbS90RENYcWNJVGRkL2lFRjNyaXN6?=
 =?utf-8?B?Z0RzT2hJZ1VRRWNSVC9QT1A1MTJ4cEE2Vk8ycFpaelc2NUN1SEtkb1lUbGZJ?=
 =?utf-8?B?NGh3cHpDZ2ZsSVlEUlEvVHlXRUZ1bXlnYlFVK3p3TVBRVGVwVlBveGFySm8v?=
 =?utf-8?B?SHBZM3JLSzBRaHMxdGJrM3VrcmY0eVNSTnRwVjhjVTlvU205UFFFK1VTN1hh?=
 =?utf-8?B?R0Y5YktoRFROMlhKNVNxdkZYODA2c2xYa2QvN3UvUVp1SEVsZ3VwUHc2RnNs?=
 =?utf-8?B?Ulh6N0ZGckJjZEM1Z1RmWXMyMFBNc243cEtieWo1aHYzdzFnS3c2N04yelVv?=
 =?utf-8?B?ckk3V09ZQW5XYkp6MFpMdFhjYnNzTzduM3czd1l2d0xlc0JUSENHOTJsMnlG?=
 =?utf-8?B?ZWh2UUp0M1FaUDRNdUNtNUZGWjBWMHE2QnZIbmV3N3poYzIzTXN3eGxkdG9x?=
 =?utf-8?B?SUFCYjF0RktrTVlUa3BrTUJ5ZXlZSnp3T3Z4a1dHZUpSVWFPR0JZNlhMTjlu?=
 =?utf-8?B?SnhYZitVd3VBcHN3RlZYbjFMRjd1a1JHdVcxbUFwWk9WSzNRVjZNdWRxVnI1?=
 =?utf-8?B?TzAwK2lXTlk1N3NxODRVTVBuNjcvUWRpS0lTN2R2bk1raGZZV3JUdFBIUU8r?=
 =?utf-8?B?N3k0ZHJOTEtPMDVhSHUzWWYyajlxTFl4MGJvSS9IcTBkZDU0TWxkWUFYSnVy?=
 =?utf-8?B?TEd3bjRlVmhWSjB3VlB3VE05c0djQjUvalJSd3JVT2dXUlB1Sm9tcUZGbmdn?=
 =?utf-8?B?YlJmeE9hZnJERmZQMXluS044cUkwcGY5UDZrRmhzL1phQklHK1Q4am9zQ3pI?=
 =?utf-8?B?elVCcW90d1ZHYjNHOVpDY2ZyZkthb29OT0x2M3JLaThQaGdBaWx0d0hLSEJF?=
 =?utf-8?B?emtSUlFVb3VHajA4VXFUcmRtU0U1QWlmMGFpamNPVFltZk5BUHhsWlRQTjdQ?=
 =?utf-8?B?a0EyRkoxRXF2MmhoTDFGenl4bTRWa1dMOU5xd28xREtRaUtSMjF6bzVYNVB1?=
 =?utf-8?B?Wk1pQStGRHZ2V0xseWNZWitpeXViYUYzTlQ4UzE5WHduRlkrczJYTDNod3Ba?=
 =?utf-8?Q?ChGh8NuCc5XMHLU4=3D?=
X-OriginatorOrg: efficios.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 27ed2f23-f229-48cb-7208-08df61de7798
X-MS-Exchange-CrossTenant-AuthSource: YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 24 Dec 2026 16:53:42.8032
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4f278736-4ab6-415c-957e-1f55336bd31e
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: AoMiRl684M13GbfA+opmklUfFzTFH0qs40lF73n15C903q66VEtm4dkWwZ+qsT/+iBYL/o8jzjacyXa0RkDh6RWAMa6wU1f5dg6ZyNwV4FE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: YQ1PR01MB538901

Hi Huacai,

On 2026-12-24, Huacai Chen wrote:
> I said that writing to PGDL/ASID has a weaker ibar, but I didn't say
> it doesn't have any barrieres. As I now understand, it implies "dbar
> 0b11100", while finish_task() implies "dbar 0b10010". So I think the
> "Writing PGDL/ASID + finish_task()" combination means "dbar 0b11100 +
> dbar 0b10010 = dbar 0b10000". And "dbar 0b10000" means smp_mb().

Thank you for explaining this. I agree that we are not in a hurry.

I don't think that two dbar hints can be combined like this. Here is
an example with two barriers from asm/barrier.h:

  smp_rmb()   dbar 0b10101   earlier loads before later loads
  smp_wmb()   dbar 0b11010   earlier stores before later stores

Combining the bits in the same way also gives 0b10000. But smp_rmb()
followed by smp_wmb() is not an smp_mb(). Neither of them orders an
earlier store before a later load.

membarrier needs exactly this order: the store to rq->curr before the
user-space loads. As I read the comment in asm/barrier.h, neither hint
gives it:

- "dbar 0b11100" (CSR writes) does not order earlier stores.
- "dbar 0b10010" (finish_task()) does not order later loads.

The CSR writes may do more than this hint says. Could you ask the chip
designers about the test below? It has the same CPUs as the example in
my previous mail. curr stands for rq->curr. curr and x are initially 0,
and on_cpu is initially 1:

  CPU 0 (membarrier)         CPU 1 (context switch)
  ------------------         ----------------------
  x = 1                      curr = 1
  dbar 0b10000               write PGDL
  r0 = curr                  write ASID
                             dbar 0b10010
                             on_cpu = 0
                             r1 = x

Does the architecture guarantee that r0 and r1 are never both 0, on
current and future processors?

- If yes, the context switch already has the order which membarrier
  needs. I will then drop this patch, and add the comment in
  atomic_update_pgd_asid() which we discussed.
- If no, membarrier needs the smp_mb(), and I will keep this patch.

I will wait for the answer before I send the next version of this
patch.

Thanks,

Mathieu

-- 
Mathieu Desnoyers
EfficiOS Inc.
https://www.efficios.com
