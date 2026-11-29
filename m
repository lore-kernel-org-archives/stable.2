Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.96.125
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795982538;
	b=k4tvis9PzISAGVxTy1KvpCQ1b0TTHaMu02VUyK2SFhYTfcmFImGo7YWwgeajx9BXrQBQ
	 FLfPnldeKFlSGTjWGceqHhAdhBVkEJbYmmAKveOq5791AxoAVh1TRsSd1jIEMvmI9R1oN
	 gIOSTT+N7sodH5QTMcaw9+hMPTdNIN+WI6KuLb4zQNKx1pXaLJXeHL6MsMrfGVMsz0mrW
	 KsIZzksOpizMOXEavuQjZfhbncDCg+2ruxkjpNHU0imCNJWKhXypmGtPdHg2+/oSOgWFv
	 qb3ENGpO4jVyCwmi9F8R3NlzIbHCjixtbt3jNnPqWiBX7cVT1bS5onFqL6ZrIaBHKfg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795982538;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:In-Reply-To:
	 References:Subject:Message-Id:Date:Content-Type:
	 Content-Transfer-Encoding:X-Mailer:X-ClientProxiedBy:MIME-Version:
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
	bh=tv+gvGpiOeSLwRlZn4I4qVP+UH57iQN0kLNrHNHqOxw=;
	b=lQupl1exxydhNF15rqR6NkiM8YYZZGdtY2zgADtg2QehFZ8OAkjXaKTmtQPU0nuVRN1j
	 qQn0BkKjsuYG0XICitTUbxn4BpON6V9Pu3XzT4pj9qTKeYRBx7YOnpsZC2hLwNsl9CALl
	 yLOnIx5LrcdNhijFDiApG7u/PaZZh77WxioXjpw8Po3APiWC46QISSoau5IyQC1LCvcOY
	 L8Ke7aY66eHK0dQwH6SFo6eLS7X7ZLEMg1VkPygkUg2gejzp0bEAQLbD+qRn8b/YN5my+
	 vMsodCndspej4FM1MAREp7KvSgRe8y+ngD00+Oztmp699iYsceJJo+1PowCIW9Dqd9A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=garyguo.net;
	spf=pass smtp.mailfrom=garyguo.net;
	dkim=pass header.d=garyguo.net header.i=@garyguo.net header.a=rsa-sha256 header.s=selector1 header.b=PfKm0IMF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.96.125
Received: from LO0P265CU003.outbound.protection.outlook.com (mail-uksouthazon11022125.outbound.protection.outlook.com [52.101.96.125])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6830606A31C;
	Sun, 29 Nov 2026 20:02:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6830606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=garyguo.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=garyguo.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=garyguo.net header.i=@garyguo.net header.a=rsa-sha256 header.s=selector1 header.b=PfKm0IMF
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vQ1oWb4tbdEqxFCHgMg8EvLAhFbOIEmjBikfxoXIqcHep2iKLLNoZek2CB+mWHH8bVulh8qUDF23H7cWQNlNdRR9hNBY1GTEHtqrs20HOG4O7aZiY2rgBpUSc2mSLUcYGvTnwmCAFHrjyZTgr4gQMMUYKNAukSYJLprloaQKD7xodHxHJ/3jZ7pZ9dvZKasCkkXO15vb8fkI58GXwquV95Lt5mlu/6UYdChZySAMe203hqwekb5A9UU+6dl28I3CdaMjLAITXrkfBGnQMF6Bd0j7EE0oCk1hCijS7vg0EysxjUdkXakfovJEmiB3z2TqbIFTwJyf4tyab2BSzLsXnA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=tv+gvGpiOeSLwRlZn4I4qVP+UH57iQN0kLNrHNHqOxw=;
 b=C0S31lYPpCXj3CwwoYJtmtBjTdhRxo9b23oyLvaUnVvV5tdvzqQ6aC18zYYDtsPkJCQZnWY1QMTy0MTKQ7G3pw8ZfkuH3GyzZsEmHSdjIaIHpgAEPA9U9bmW0/PI9G3sxvlLrRpdunm2EcDo4i2gfQJ84Avuy9kAD1hdAL0KZolPJXIAPTmebC5cTqlJ6ihLOSeHGACZPd4mV7C+RIC/574Lj3lhWAq4XpYrZTfPLsGm7W/zgTvWdN5nNd4DIVk9uRoJ074ojKdn8dT51B8sCxEPoHQhpjIZykvRZID99v3UvGa0U84V6FvkLTdcjWlB7PiyQXhJczbUf6fd0O+fKg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=garyguo.net; dmarc=pass action=none header.from=garyguo.net;
 dkim=pass header.d=garyguo.net; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=garyguo.net;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=tv+gvGpiOeSLwRlZn4I4qVP+UH57iQN0kLNrHNHqOxw=;
 b=PfKm0IMFW8BXukr4Y2PnTiVnKxM+6WT8yoa8F37sS516cCKorBExXofWtDbxFT5Mhv5J2bHU+JSvbgf8b8ZmQJsWlHtw495mUFVD3XuFmYJySkB7EKGsAUIdJwG87HiMhnZRnn7Uj3GC+M/rJC3JSVCrb+TP27yQ8G1cWGGRlLU=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=garyguo.net;
Received: from CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM (2603:10a6:400:1cb::9)
 by CW1P265MB166544.GBRP265.PROD.OUTLOOK.COM (2603:10a6:400:2a0::24) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Sun, 29 Nov
 2026 20:02:13 +0000
Received: from CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 ([fe80::55f6:f98b:7fad:c6e3]) by CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 ([fe80::55f6:f98b:7fad:c6e3%2]) with mapi id 15.21.0662.007; Sun, 29 Nov 2026
 20:02:13 +0000
From: Gary Guo <gary@garyguo.net>
To: Benno Lossin <lossin@kernel.org>, Miguel Ojeda <ojeda@kernel.org>
Cc: rust-for-linux@vger.kernel.org, Boqun Feng <boqun@kernel.org>, 
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Andreas Hindborg <a.hindborg@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
 Trevor Gross <tmgross@umich.edu>, Danilo Krummrich <dakr@kernel.org>, 
 Daniel Almeida <daniel.almeida@collabora.com>, 
 Tamir Duberstein <tamird@kernel.org>, 
 Alexandre Courbot <acourbot@nvidia.com>, 
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>, stable@vger.kernel.org
In-Reply-To: <20261129143528.142974-1-ojeda@kernel.org>
References: <20261129143528.142974-1-ojeda@kernel.org>
Subject: Re: [PATCH v2] rust: init: clean Rust 1.102.0's
 `clippy::large_unopt_stack_frames` lint
Message-Id: <179598253243.950618.17582878392826824529.b4-ty@b4>
Date: Sun, 29 Nov 2026 20:02:12 +0000
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.15.2
X-ClientProxiedBy: LO4P265CA0295.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:600:38f::8) To CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:400:1cb::9)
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
X-MS-TrafficTypeDiagnostic: CWLP265MB6051:EE_|CW1P265MB166544:EE_
X-MS-Office365-Filtering-Correlation-Id: bcdab18d-39d1-4976-8b9d-08df4e53a897
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|10070799003|376014|7416014|10067099003|56012099006|260925022911599003|260925021311599003|260925021911599003|261028144727099003|261026121527099003|261026140227099003|261022105027099003|261009220027099003|261009221727099003|261009221227099003|261009223027099003|261009223327099003|18002099003|22082099003|3023799007;
X-Microsoft-Antispam-Message-Info:
	r21T5z9/nns+NBW90ljtf6S7LZUlmo6itnlw7wj4aejnLNAbwyTyuGIpUU6P55XLJpiQGj2DLuxh106+3BF1nkWfqmkCXYGmLDMH2TUyPHIHz99jDGn/R28eYfPSl5cwd1frC80NZKerEpmNsg3GqOitxp/ZdORq14LxCqSYVO6dc/sCgPPwbHTLEV9VNJlVjZoitXSQuq8txKNwh/7yJIxetUJziBxhI1UeFdbmmf3Ifs48109wt01KT9aDCDk2lYErKYZRbmwj1Zv3Y8SvAI9tgxGfc1cd3Es8L1AYeTrAwsszYgrkUOwB0gJUrQFWpXWGTncHxqMr8MsT+hBl/cMbFoiN7fEWf31dRwBVc8sUWZqXAPQr4Td3g/JxVGGgAu+vlnCw1cTVwc1/jWGUVvcsvSnUHC04xx+doc8Et+A6YLGuSS+HqQ5eyD1EOaf0YvXZPN02j/ABVrJH12knRT3+wstvzUG/9fg49igVTNQ7L4/AEDLwrMimmQVWgpCcspDsazPXDX19wESXSty3iwFFf69gg1uu2D4hPZP9gxDnvGaG6kyZS5VZ4jYC/35Ga4aoEe52Z1lnD3EMzlejgAv8mVpB7wnrqpBsBVMqbIezMIgRuksd/IsMT4fT/cE3
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(10070799003)(376014)(7416014)(10067099003)(56012099006)(260925022911599003)(260925021311599003)(260925021911599003)(261028144727099003)(261026121527099003)(261026140227099003)(261022105027099003)(261009220027099003)(261009221727099003)(261009221227099003)(261009223027099003)(261009223327099003)(18002099003)(22082099003)(3023799007);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?c1EyZnlURHVwci9vOWQxT2JOb2lNWDl2VjQ4VEVsRVZUcTF4UjZYbnI5M1hK?=
 =?utf-8?B?ME1HWkFWZTk4Zmtxb1V5a3ovYmh1Y1h4UXZnY1VNTzRFTGtzNk1QZ2JUU0Vv?=
 =?utf-8?B?YU1WTEExL1dWSzNVOFpZamlxK21nRUN3ME5ENjdBV0UrMFRZb1FqaHJFNk9D?=
 =?utf-8?B?WlFoK1hkMmRvVUdQUkhGb0FkemxNVmJVMFdSeUFmVFdNdzJHMzVvdWtIRkJl?=
 =?utf-8?B?bHIrbzZUU2t5bWtqTUJ2S2RPYUQ0RjJJV2V0bmVSTzZwaCtMTzdPQzVRclpF?=
 =?utf-8?B?Y2F1Y21UTjloYnRTc1dSWW5UUHZXUFNkUFhkc2FoSHdwYUdHMmNKbmFudFA1?=
 =?utf-8?B?U2JZUzNtb2dhWUY3WHVmNG1EV2JwUjZZWFNVS0ZEYlNaeWlQYU1WQ05taEpX?=
 =?utf-8?B?ZTUvWURwaDlCU2pDRkpEMXNUcFZzakhsMXJkMlZPZDFIOWJvNlJvNFFXeW1s?=
 =?utf-8?B?UUFoUTZMTlUvZndieDF4cEFYN293Z0VNVmxhRjRhOHV1b1hvVW1PdXEwbGNm?=
 =?utf-8?B?Nml4SnNoTVNGK3QzTUFpQ3FGWjNOcmZLbEdtWXlUNFZYYnB4M1AzYkdVdUR6?=
 =?utf-8?B?Y3pIMzY2QTZDMnAwVmRkWGhuUjc4RVI5Vnc2aHdZYmpGSFRUZ2I1OG9vY3Bw?=
 =?utf-8?B?QkpRYjBtTWdKcjIvTlIvNmpJOUJHOEtqWjFQSXJSdVNiOU4vRmNmejVhcnNO?=
 =?utf-8?B?N1I3T2hIN3JPSlpvUmhvdzBWK3pkMTBjcVVjWkxFSEc5UmFrc0YvTjNSSThJ?=
 =?utf-8?B?MTB4U3R3eWhibVU1eE85TUluVFNPeEVIREtMdWFVdXg1VFRRVU9mSU9ENVZm?=
 =?utf-8?B?cmhHdzZFc2phV3JkV1Y0M3Q2bnl1K1FEUkRCNFFKbm9nR2wxZ2NEcXphQmFv?=
 =?utf-8?B?N2hGRUhmc0JIbEg5ZWFOZEtnN00rcVV2cG1TV1ZCbWJYZE8vNGJNckNTY2Vn?=
 =?utf-8?B?d2ViMHlPT1ZjMHJuTHNDaStUdko3QklaQnpxWE9pc1p6b0ZYSFZ3UXF2MlMz?=
 =?utf-8?B?UnhHZDcrc2t4ZlhiZ1FZY3hHMVUycHptVjgvckxMajdJZVQ0NmxKNjBndEZz?=
 =?utf-8?B?SElvR0NxVEhBOFRyckQ3Sk9jS01zQXBEQ3MrTSs5elByd0VpTHpBQmtycytR?=
 =?utf-8?B?S0VnMGZXY3ltUGljWFE2c0p2ZGRzYUpZQk4zUWVpeSt6dWlYdGt4Wi9sRDJ5?=
 =?utf-8?B?OGV0WEFLNEZ6OHpIdzBOK095Z2ZHSERvS3JmZVl0ajd0ZEVuWlROOVJKODFa?=
 =?utf-8?B?OWJadWswUTJaTnljczkrSksreDNkUEJtTUFUQUZ2K0hzcHRRWkViY0NoNERW?=
 =?utf-8?B?SDhieEcrN25yVXFQRVczTVAxQ29TN2hTaE1NSUxXVnZRRlB5RFZXcmxMdWhD?=
 =?utf-8?B?T0Z5VzBZOS9hci94T2FMZW9hVFNmVWJHU0N4ekQ0NGpZNmRtV2JvOSsrRFho?=
 =?utf-8?B?M2xXV2c1UVh4cmtCTllhQmpPMkYzd1VzWTc2Si9Cb2lJdTgxamhxcW81dFRU?=
 =?utf-8?B?anJScFNIVUxESXNCOVJXTHNaS1NWKy9NTDFqVjdBZEdLaVUvemdkYmFnSUhn?=
 =?utf-8?B?S1FCOENpZ1JsWkVqc0hKRDdjVUpJeXVYKzBkWjBrb1hQbVpTdldpSjBTUUow?=
 =?utf-8?B?Y05ZbTRPWjFiUjIvMHcvR3laSE92RHBHWDVqMlo4RkdhWmZpSSt3MlV6VEdv?=
 =?utf-8?B?a1ZpbEthTWw5am9VQXJPc2lZY0MyMW5lTDFoZDZtU3JkRkFRUHBVTEpzeWVq?=
 =?utf-8?B?czJpRXk2R1RsVzZRVFpuRDdGTzQ0S1lkb3VaODhrT1lFUnV6SVNLTERkU2s1?=
 =?utf-8?B?Lzk3QkVlVXZOTlVyRUMzS2czbGU0ZVhsclZBclRaU2o2bVRHeXA4cDVBZ3Vo?=
 =?utf-8?B?UFR4UzZxRTUrWDI4QkhBQi83M21rRnFDSFN3S01rQ2szUElialhPbVdaMlpa?=
 =?utf-8?B?TnhXRzhMZ3lWMm9LdjFtbU1DaFpoUzJnN3UvRWd0T0dkSURsc0RGaVpBSW1V?=
 =?utf-8?B?LzBFbFRLdHM3KzdzWTNWUGJZNEhEQlpxZld4S3k0WXBuRFBJdGhQbDJCdTM5?=
 =?utf-8?B?RnZNdHlJUFlvR2xUM2xJeFVMWG0vNU1RTDNkOFlOcjFkNm5VZGNQQnNRazZL?=
 =?utf-8?B?cUF4eUc4NGdVVkQ4d2lEeWdYamRUMkRML3psc21FQlB0Z3JQNGNWMFR1YWJj?=
 =?utf-8?B?SDdEb05vV2pnajNLQXlSYUNwd1Bpd0doMzFwS01ybGdtTzYvd09MMDQ2SE15?=
 =?utf-8?B?VG5wdXRGMWlUdEo0YjhpRGhpRUoyd2Jna2ZHOFV3T2haVGVPSHRJMGxyYkJ5?=
 =?utf-8?B?NE1NZnpZMnVlb1lmRjdLL0J4V0xLTkI5SHhUR0s0a2xRWFNWLzZXQT09?=
X-OriginatorOrg: garyguo.net
X-MS-Exchange-CrossTenant-Network-Message-Id: bcdab18d-39d1-4976-8b9d-08df4e53a897
X-MS-Exchange-CrossTenant-AuthSource: CWLP265MB6051.GBRP265.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Nov 2026 20:02:12.9601
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: bbc898ad-b10f-4e10-8552-d9377b823d45
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: AvQDYCVLsvMqiYx+gddvNg90+zSDzrGWE/IRm3DD7CPksuzMzjE15jzBTHkIQA3gA7D40Tmz9/8lScc8wVkG1g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CW1P265MB166544


On Sun, 29 Nov 2026 15:35:28 +0100, Miguel Ojeda wrote:
> Starting with Rust 1.102.0 (expected 2027-02-04), Clippy renames the
> `large_stack_frames` lint to `large_unopt_stack_frames` and moves it to
> `suspicious` from `nursery` [1], and thus we start to see it in the
> examples of `try_init!` and `try_pin_init!`:
> 
>     warning: closure generated by this macro may allocate a lot of stack space
>         --> rust/doctests_kernel_generated.rs:6716:9
>          |
>     6716 | /         try_init!(Self {
>     6717 | |             big: KBox::init(init_zeroed(), GFP_KERNEL)?,
>     6718 | |             small: [0; 1024 * 1024],
>     6719 | |         }? Error)
>          | |_________________^
>          |
>          = help: for further information visit https://clippy.rust-lang.org/main/index.html#large_unopt_stack_frames
>          = note: `-W clippy::large-unopt-stack-frames` implied by `-W clippy::all`
>          = help: to override `-W clippy::all` add `#[allow(clippy::large_unopt_stack_frames)]`
> 
> [...]

Applied, thanks!

[1/1] rust: init: clean Rust 1.102.0's `clippy::large_unopt_stack_frames` lint
      commit: 246f6b0262bae1c4a8145804713c0a338f907bc4

Best regards,
-- 
Gary Guo <gary@garyguo.net>

