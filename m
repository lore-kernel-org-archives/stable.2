Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.191.133
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798897124;
	b=CVeKAZarJgx8ImtDtKnIOV/iKYFeJJjhoVPZUpfIREHvamSyOlReoN8wrW9l8vO46zJ2
	 6u7FOkjYeUP1Nc6giYAAXIKXVl+ud8ybbdArdGAP/uxpXpNzBpACTOoODNzVuzdEsu1E7
	 hx7Tbs0frTqL4dyGQY0HCjUM8tthL80nNVUozVEIcaAlGVuzgNipygQAbJ2NBToB1QMWB
	 qjiOUStgpvWw3O+pkXLExhrEnGp8pushl6C3rYPzyDr90YHi5NpKWpo8gKGyWH1bcQTkA
	 wbg8WVai5kUUeMrigKGZmTfK3B3lC0U2FvP3jzZBwsip2Dp4lkj0fb0OTbKcHHD2Rfw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798897124;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:
	 X-MS-Exchange-AntiSpam-MessageData-1:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=sUv2x5fpC17YcGWumM+S52D9rVgQ/ZtGAmV965x/E40=;
	b=z07yH9EbHMf50uYpYd+w2hNBDNzzKjW86vat9dAWlPchE0X0IXjk5+KP/nrxneCE+ElN
	 abcn3IunjfBrci5/bAGjTg/vCZe/8bW37Vfizx/LkOJg7X5FhS1yPdX3TUojOCb7RtbNr
	 lPc67x8XuCcMLUvLYrFyW7mKPJ0ji/bppUoVLBkBNVA27QQUgcKw47YxR7wddBYGxsl2l
	 OG7awR9wJ9iB7PT6X+sLstlGXClBmKN3KCSqedOSlhTnDiM6Grk8+FyzzwQrUYgr+aPkE
	 v5eXe4cJO5eUQVvGb5umyIjtC44l6Dko4zX3BymA9ugRKaCN28faemlikoQrrpRYUfQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=selector1 header.b=M9m3Vxwg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.191.133
Received: from YQZPR01CU011.outbound.protection.outlook.com (mail-canadaeastazon11020133.outbound.protection.outlook.com [52.101.191.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 199FD606A31F;
	Sat,  2 Jan 2027 13:38:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 199FD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=selector1 header.b=M9m3Vxwg
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=r/R4oRK4Tas5TepeqUzn3HSAJ+a2yNrN/kBTOOYrvcO0S/cuLSKPHuvFD31WbJCu3nJ4lVKtmL8TrBTXifp8d5Lu6NxVPO/2kYMfYikcMqtvTXdfQImr4t2elNSnddJdrGavKLaBC1BD1i3q+f/LxGmpaZtJt5dZ37bbAajVIOSG/2B5w5qJK7+0KpVSvAjkKsr5zf5FSFcOTk8R0wfa0Jr8Otm+KFomTJ1j51KZFjFNXqPMi+EkuMwjCr+fENkBFB5b/ffYLi9Iy99DO4/nJyHA+AgC/GffqDyiVE0IQOlotz6N61OM3StT6g3mY50u6tCQCjoiFL9EGDhDcAkG5w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=sUv2x5fpC17YcGWumM+S52D9rVgQ/ZtGAmV965x/E40=;
 b=noyXc3byF3rjjGZamF3GtS5jGbgNFJnzVD2N9MkrynZbCsY5bbNqr9gmKePr/DM3bcfnAgGgO4SN2R7PMqqbVNNyDrxX2MJPhTuwdhc8OrjuVqOQINTDU63bIva4mNraJGq0ovKg3Ldp4CRk+eTUAVE1EuHza3e0PVyTEJJsB+fln78qDo8q/RogihJbnDhsAwg5hKrZ9rIIgFouZekWwSx4bsM/Pkr8sHPCAfJ4Q9XtM44y88zfNqjt+/rrUqIH9E7hv3mvNtIiM/GGySLKDhOK87JnQezVyowZSMLWnDr6ml9czMxc1nTbvZqHgD1i6sgM5wht87I+kwSr3SpKIA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=efficios.com; dmarc=pass action=none header.from=efficios.com;
 dkim=pass header.d=efficios.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=sUv2x5fpC17YcGWumM+S52D9rVgQ/ZtGAmV965x/E40=;
 b=M9m3VxwgEJAOuzq+TfWLeMrP1MeQpsK3VaVm9VajU2vMftp3iesYK/3E25c9CdqnGHc5nJM7p7CXVHI5KMMOPNLuX12UO25yhYvpgMIiuZKIi9HnbSC4kjSy9/E6y380OYyt/EldysvxjsNHowNcq9JLWb/AfX5JymFm8qpH6dNXFT0Mvw3dtQw9NIXyP4lkpCFfQBwqwejP7H+y4jkxZJ/57ly1G2rOmju4ZH+E07oG/H/N/gZntZYzQkDFMFiMXLdI3UFFwFjm9WhfIMhGQ1hlosPqL6JawdHnNKq4ddp+iP0sL96B+uo+4BeyHlI6b98tmPIEHoKHUAKW2XdZug==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=efficios.com;
Received: from YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:1d0::10) by YT4PR01MB11681.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:159::6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.12; Sat, 2 Jan
 2027 13:38:40 +0000
Received: from YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
 ([fe80::6b9e:a901:67c5:7ddc]) by YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
 ([fe80::6b9e:a901:67c5:7ddc%6]) with mapi id 15.21.0779.012; Sat, 2 Jan 2027
 13:38:40 +0000
Message-ID: <29667926-1013-40c2-8f73-b7e9a5234f3c@efficios.com>
Date: Sat, 2 Jan 2027 08:38:40 -0500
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
 <14808950-1d8a-4d47-835f-fbdee1280d15@efficios.com>
 <CAAhV-H5wrB=8hv=isg1aNuc+uCe7sj0p_V6uoFyWdfe8XEOykA@mail.gmail.com>
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Content-Language: en-US
In-Reply-To: <CAAhV-H5wrB=8hv=isg1aNuc+uCe7sj0p_V6uoFyWdfe8XEOykA@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: YQZPR01CA0124.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:c01:87::14) To YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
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
X-MS-TrafficTypeDiagnostic: YT6PR01MB491026:EE_|YT4PR01MB11681:EE_
X-MS-Office365-Filtering-Correlation-Id: c939bd8a-63d2-4248-5f68-08df68d5b5ea
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|10070799003|23010399003|366016|261223233116899003|22082099003|18002099003|10067099003|261026121527099003|261026140227099003|261022105027099003|261028144727099003|4143699003|56012099006;
X-Microsoft-Antispam-Message-Info:
	z2xThkbEntLxN+1KUkTdyHvcvqO7vuNOpEM1IesteasE8UPRSVG6ki6Ay8+bZg2UYsq71/GbdmMTaKGyN6CC2u+XDXta6UJPHFHAGPUZK0XJr3c5JxK/W4GOFuWnEpdHjA7O/SdaAy6Uvp9vaXjaKBDVL9YPnwXnKQNpHBZq2wQO4XyMK+ynv4vz48rs07kl1WiEPnbUKHpE0vt/4PX0wx4B6c/JIXqNgmcIoMA5liUSOvd4YgGgiptJfuLRs599wnY0Eutv66XMYFRXh8znKycZQFaOrDtzyM78jnpZ2IyIknvKj7tUFymeZCPYLGOylBDC+iiv6Xvi5qmAu0lgA2BAOijRzZOd97yAF1pZtMdR5cUpy74ClbnTVGGb80pjfVjDnu9UJlfU57lA29jmgxWasABNl8Wr/yyIFVODXW7vdHlojg2i7KM1MU/lYOmpunxLDGRLSGLPI9dGUruNPhttcNCjqI9SDPJuopFMmIlF/Gq2FPS3Gfi6OYlNgq5DU6QcgUrnCXwX3w8NOyMtJf6alGUM0Jv4A04BH26Q/fVSelNapgMoXQb7C1ESmquLsnv0blBRqki7UBruSknPOghteOJCTejzHi66iq6AqkE=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(10070799003)(23010399003)(366016)(261223233116899003)(22082099003)(18002099003)(10067099003)(261026121527099003)(261026140227099003)(261022105027099003)(261028144727099003)(4143699003)(56012099006);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?LzA3dDdobWtQOFRWUVlXZ2RUcnNPNjNuZmNVeUs3aGprZXhHQ1ByVzRRdG54?=
 =?utf-8?B?R0p2QWgvZEVrTXoxbyt3c09Pa0ZqUkh0VlU4OHRWQlRzREpiaFNrQ01QVFMy?=
 =?utf-8?B?a1Qyc3Q5RHc1K2lYYnNzQnJ3SjZXSkE1ZGdnSDNDNTJYZDdIZkZlcEZTNmk4?=
 =?utf-8?B?ZWFoZmNzTUJZNTdMSGJJOW5LWjNmTXFsQXFZWTRIbjFtUGdhdWF5Qklua3Fo?=
 =?utf-8?B?a005WE4rNmR2VDZ1SEQwSW9NSG1adnJhU2R6UGJ4MHR3dUUwTHhCOXlQVHhP?=
 =?utf-8?B?aWExQ2xGWnlHRTZWalB2Rkg4MHVDcVU2R05yOEJQVm1aRzNNTGltRTJWSXV4?=
 =?utf-8?B?MVV6d3h3Q2hYSVpDbkFaMDAySTJJOUtrRnVkejRGZHNabzdYREgwbzBZbGo4?=
 =?utf-8?B?VWtXRlYzRm1HdnV1ejVGQ2g4Z3krbHk0ZTNjaGxRa3F2d0FjT1V2SEJPTm4x?=
 =?utf-8?B?M0ZTVlhIWjlyekovSFROR3g0REV5UnlGYStVUFFUYjR6RWQ5K0dCOURaOGVC?=
 =?utf-8?B?UnY5UzVraldiNjViOUF3SkorS1pXQy9RSzF3bU1QV0pWNmRkY2lqeW1PYkVN?=
 =?utf-8?B?SnloQkpXZWZSekpDTzhENmxwMnA0cW5VRm5neGRoc2tIeWZWNDNURHdpKytn?=
 =?utf-8?B?OEhPRnprTnpHNjlsVnVIeUhkU2dIWlRlY29NU2R4b2EreFd6bnNvN2s5emht?=
 =?utf-8?B?QS9UcmdGUXcxY1lQamJPRHRNemtUSm0wcGdEQ1dCbEx6Z1B3ck01blIxMUJX?=
 =?utf-8?B?dTJCVnc3Z3lXOEVEaGtJUTI5c3oxR0ZxTzlBazNpZ1RxcHFXd1htbVJsZUFM?=
 =?utf-8?B?azBQRWZHdmxMakJOQ1orWEM0UHhlQ3VoMjg2cFhkNWJSVlljQkppei9ER05s?=
 =?utf-8?B?RDZPcGFseFp2eVBhRGcySDhHVE04RnhIV0NSRkV0aEV2TVE5ZjNwYnhvTEV2?=
 =?utf-8?B?WTdNUWQyQ016QzV2VmgzN0Q3VURTeS9va0VZVytHclJJcmQvc0JyeTMzYWhS?=
 =?utf-8?B?Z3h3eHgxdUJCeWovZzhXQmNEYStNYkFmT0RIemNlaG1UMTJWQjYwZDNPSWpv?=
 =?utf-8?B?NzNMOUhiNFBHTkpqQlFxRjdhYldudmZ4bm1xOGowYW01QUVGSEIzQTFObzRv?=
 =?utf-8?B?RjRBdzFZK2M3eW1TUHlETUNmTmR4OVZ1TmhqODQ1NFlEVWJtUCtIbWJXa0pW?=
 =?utf-8?B?K2NZeTJ6cXZ5c3FJWEQvOXppdnJzdlVtcUQrZFlUNWpBYmQvOWQ2Q0V1TTRn?=
 =?utf-8?B?KzhFbzhQTHNzWTNuc29IUHVlWkI4VDE3Nk9tRjNmbitpbmJHZGdYb0tBUzdj?=
 =?utf-8?B?S2VQeW5uOEpTUys4S1FOVjNXZjRUTVFXLzBWRmNrbVp2czJOTzNDU2d4SlY4?=
 =?utf-8?B?Q1VMWVVuMGZWTzVtVklXT1VlK1g4ZXcweVp0ZjgxRythMDNQenFkVml6eVlo?=
 =?utf-8?B?UDlvbHVVUVlaUXh4ZC9ZbGUxR1plWTlJby9ReDBRMlZ1SVNmTVdSRXpTdUta?=
 =?utf-8?B?TnBtTE8rSXkwby9uNzVDaTlzUmQ4bW8wL29ZQ3RJWHM5bEx1aWVuNitFdzVI?=
 =?utf-8?B?aWdRT20xcVVUSkRwTENveWVDWXBMbkZXcDhjUVhlK3BMK2hvc1BaZ1Y3VzBh?=
 =?utf-8?B?eHpPUFo0VSt4NEtVazJTdWJKRkJyWkg2eXFVNjlwcWc5enIzRXFUSDBKMFpJ?=
 =?utf-8?B?Qm9iNUNOQzFIbW9Zbis5MFJqYTd0U3FSVjZRZjRvcUtTdkZISFNqWk5xL01x?=
 =?utf-8?B?RS9ZeVpvV002cWY3YTBrM2xqYmd6TTAwdXNGL29VekI1SkpibXUrdmxROW5Z?=
 =?utf-8?B?Rzh5dlZqOFhvYm1TelVhR0J5VXRYNHRpd29kd0lYeCtFUDRRZHlmeFFwdjhC?=
 =?utf-8?B?RDlkUjJKQzJqQ05YcytrVWFWV1VRVGI0aS9OUit5MGF1Mm1MV0NIbzFJL1VU?=
 =?utf-8?B?NWJGTEVxdjJnMCtsNEFTMUVBblZ0bU5yUTZqTjBIK2dYVzNaYTJkTkFxOGE2?=
 =?utf-8?B?dGhGSklpRVMyMFdKMlVCNVdpTUxpUnphRFp5Vy8zVUF5dE11UThrUlV2WDFT?=
 =?utf-8?B?U0JNMHNITUpoRFpIOW8rYnlRSk14TkFNU2l6U3BoZTUrZmdGVnRVcFNHQUM2?=
 =?utf-8?B?dUxsQ096OVBqaE95cXprQ3ZUd2lGVGo0L0xnOVZ5VVA5Y2JQMkRQN3ovMDg4?=
 =?utf-8?B?UTZGZy95YVMwSDFHME1weU9iT1FneXpYUERPSnVsRCtQTTZjTkFFYzdVRXUx?=
 =?utf-8?B?d29kNG9KNitxNDVKYmxSVkE0VHZwZDliSWI2L2dXRVNSTDJMOFIxbUFHTzRJ?=
 =?utf-8?B?aUx6eG5sWnJ2UVIwNkx1WWsrMWxvT2FrT2RuUk5oN1NLRitIa29LSzlJSWVT?=
 =?utf-8?Q?qXGg4wy4sy+mUsLAUPAcJp5MFo66byXRrVoEef4aY1kr4?=
X-MS-Exchange-AntiSpam-MessageData-1: 15fBWy8zp+DL7UI6NLARzZd2mkU5P6OvN8c=
X-OriginatorOrg: efficios.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c939bd8a-63d2-4248-5f68-08df68d5b5ea
X-MS-Exchange-CrossTenant-AuthSource: YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Jan 2027 13:38:40.0649
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4f278736-4ab6-415c-957e-1f55336bd31e
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: w72+WdPA2mtqrQYIjIghJqkczppiK2rx9CAnYsMaLQXYZNZOZP+hXZwLG8dbE9MONdAS9f27bb2rY44oG4O057Plsxom7MZCiCv/HhmbV0M=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: YT4PR01MB11681

Hi Huacai,

On 2027-01-01, Huacai Chen wrote:
> Do you means
>
> write sth
> dbar 0b11100
> dbar 0b10010
> read sth
>
> can be reordered as
>
> dbar 0b11100
> read sth
> write sth
> dbar 0b10010
>
> So smp_rmb() followed by smp_wmb() is not enough for this case? (In
> other words, these two dbars are full in the high level but have a
> hole inside).

Yes, this is exactly what I mean. Both pairs have this hole: your two
dbar, and smp_rmb() followed by smp_wmb().

> I think read sth won't be before dbar 0b11100 and write sth won't be
> after dbar 0b10010.

Your second sequence respects both of these rules. But the read is now
before the write. Neither rule orders the write before the read.

I think this is the key point: the hint bits describe one dbar.
Combining the bits of two dbar can give an order which neither of them
has. Section 2.2.8.1 of the Chinese edition of Volume 1 (V1.11) defines
the bits. The English edition (V1.10) does not. The translations below
are LLM-assisted. Please correct them if they are wrong.

  Bit1 为 1 表示该 dbar 指令后的所有 load 操作不受此栅障约束
  Bit1 = 1: all the loads after this dbar are not constrained by this
            barrier.

  Bit2 为 1 表示该 dbar 指令前的所有 store 操作不影响此栅障执行
  Bit2 = 1: all the stores before this dbar do not affect the execution
            of this barrier.

Bit 3 does the same for the earlier loads, and bit 0 for the later
stores. So a bit set to 0 selects its accesses, and a bit set to 1
leaves them out.

Bit 4 is set in all the hints below. It gives the rule which links the
other bits:

  Bit4 为 1 表示仅有该 dbar 指令前后的 Cached load/store 访存操作与此
  栅障有关，此时该 dbar 指令后由 hint[1:0]的值确定的的访存操作的执行
  效果全局可见不得早于 dbar 指令前所有由 hint[3:2]的值确定的的访存操作
  的执行效果全局可见。
  Bit4 = 1: only the cached loads and stores before and after this dbar
            are concerned by this barrier. The effects of the accesses
            after this dbar, selected by hint[1:0], must not become
            globally visible earlier than the effects of all the
            accesses before the dbar, selected by hint[3:2].

This rule links the accesses before a dbar to the accesses after the
same dbar. So each dbar gives its own order, and the rule adds no order
across the two. In your first sequence, only the second dbar selects the
write, and only the first dbar selects the read. So the rule does not
order the write before the read:

  hint                      earlier        later          write before
                            accesses       accesses       read?
  0b11100 (CSR writes)      none           loads, stores  no
  0b10010 (finish_task())   loads, stores  stores         no
  0b10000 (smp_mb())        loads, stores  loads, stores  yes

Section 2.1.9, which is in both editions, lists dbar as a
synchronization operation. It says that all the earlier accesses
complete before such an operation, and that all the later accesses wait
for it. It does not mention the hints. If this applied to every hint,
smp_wmb() alone would be a full barrier. So I use section 2.2.8.1 for a
dbar with a hint. Do you agree?

If the CSR writes only imply "dbar 0b11100", membarrier needs the
smp_mb(). The manual does not say if they do more. So the test in my
previous mail is still open. Can you ask the following question to the
chip designers?

  Does the architecture guarantee that r0 and r1 are never both 0?

- If yes, I will drop this patch and add the comment in
  atomic_update_pgd_asid().
- If no, I will keep the smp_mb().

Thanks,

Mathieu

-- 
Mathieu Desnoyers
EfficiOS Inc.
https://www.efficios.com
