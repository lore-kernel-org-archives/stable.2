Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.30
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796980512;
	b=Pu8ujK1SvFlZOQ+TlPqEMmPRX5J+CWD36RDUeRGXfu4ICS31EEu/7gMDa0J75TfKd2xW
	 iwZUasO2g/eSoF4ETEeXHW6Qwvz0PnMes3juiKz/S3sBAPJAzMMQyw+y1M3ZDuQYrrGpC
	 tpwy4YWaF6ug6pKtAe3lWu+CuG2YufckKgW3rw/au50vHQdfZks+FfFYJRFBYrXk6ktbU
	 TE/q+ZmWwvUTxExFstS8LHUAMQtm0hjurEmwkLpkPM9ssgzA4AVbqa8fz8S4u4krP2OZ8
	 pUv95yFs8Q0jcDwYWWwI9dKcvJ9MaTf1uH+4b/Kezmiy6eOFTcIgnuJ8i23G5YZHszA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796980512;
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
	bh=QhsXe7q6qHSQmdaWMRFYGtHcuFvlV7RfWG1oA6Qh6B8=;
	b=ogC9egcnmSFjeN7UdCJE2uYGMPOorVptB5PhUHhljEwQgZ8eDg9sAW+tsVgTfoVE85dm
	 l5USxr2Kqhm3twa1oticXh657ZSrtQIyK3Vk/VsRMvuQVtkvxB6Wlu15n+RmtG4LKlnNs
	 KdTeYAGx+p/c9gafKzOVr3xt8j5Vl4iQMcl7lVQVq4lAE4X0gOC9zm238Yl8X3n+8x4et
	 /w32dYkL5RZhMfliqWpz2TgD/9RN6h6pQ8UlqpINYr1l/jWaGoASla5TfLY1A3KPOhgRE
	 D+iGy8RlZyeL9Dm8/SMwaEnkgsL2HMe8CFIleaJCusdfaJfpxpAZ7IF4TpbPhtgV9gQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=utc4gYoJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.30
Received: from MW6PR02CU001.outbound.protection.outlook.com (mail-westus2azon11012030.outbound.protection.outlook.com [52.101.48.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99122606A690;
	Fri, 11 Dec 2026 09:15:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99122606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=utc4gYoJ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=g+3VVroKD4ALfMhES7MiSDy3SvPeuMNwQGtIVeqAxHlhU5XY+6Z/yhc3j+RvyH/+BhmbHGc/WTSS3tz+BRME3lZAltDjOzqqRCq0d58MlPIafEtvt8R9Zupe3IHPprQtFP8Yq7Wqth6Kd32o4cmREK4aGvQR7p1N6PpovdkceLxPqN5vV/9dBbZNGL7syGbL7tS+oAL2/qYy4yDmohkUhaoaua+BCfLNLKRUz6VpN4LsKE8ZwFyjchMLI/3FNOXUielST13+ukqUgRIMw5aSiZLOc0ouMJ8Mlge/3ke5Qpck8JDjMm6SpRShVqiXtixWhr/dNaogs++trdFdswAqxw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=QhsXe7q6qHSQmdaWMRFYGtHcuFvlV7RfWG1oA6Qh6B8=;
 b=c1g/sAwp+16KTOdwBOFGNR5N2VrkF3QJxGJcGW9tUTB5SJUfC3ZkP2K5X8l1ZIS/hejV1K6NBIArWVkDMla2xVeVI3Bxg1J63HZO+rN9oBn2IISi5pP7q53e621lqBLBqhq7eyZPd1o6aV8EFHpsFqIEK4Jl4pP8HwWF5n5QPLn65bT1KVe8kFQXln6QI2TxiWOFrdub9p8KT+Op9T8F/VC3cgUR2fmZjMpLEt3Ns/h5b/HpGpMTQWVbZepRq0/KZpKer6ALIHhH4h/vPNmyP7QZEuLmf04ng18UTRcraLDhVLtiH4ixFQ2XZaeasHlw1Q3Dx7RhNMGrLM7MKets1g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=QhsXe7q6qHSQmdaWMRFYGtHcuFvlV7RfWG1oA6Qh6B8=;
 b=utc4gYoJJbz2rtPWG0ukqeEoZHvrPUa4kgjMto1vO8jHvb9vIr5TyzQb/3rEqUIQ2RjQcQEKoumQuRzhdeBL6MzQ7hjd++ALoc9tlavwbWIrqJ8MKU8uqls0xNh+CusNZg37FtEoQuiqjpqH2H7bsqeECZlzLUULjVYa9ziYEdOkaO0EguaP/N8EshE56Av0vpbFw2M9Jh64AlJQ6La7/NgmJPyjdwKMFImIKqxYSFe5g+17nYD0hOriNiftvj4w3JL14/m7iM6XCzIoACKrC631Z0R2LUVKDPnhcIr0T5M02QLgIeQna0uQKIKIgwWTly0AHBLiof+7m7xwEZqs8Q==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from PH8PR12MB7110.namprd12.prod.outlook.com (2603:10b6:510:22e::11)
 by PH7PR12MB6788.namprd12.prod.outlook.com (2603:10b6:510:1ae::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 09:15:06 +0000
Received: from PH8PR12MB7110.namprd12.prod.outlook.com
 ([fe80::736a:e1be:ec64:5740]) by PH8PR12MB7110.namprd12.prod.outlook.com
 ([fe80::736a:e1be:ec64:5740%6]) with mapi id 15.21.0688.013; Fri, 11 Dec 2026
 09:15:06 +0000
Message-ID: <d716b0dc-6c7d-4d8d-9881-f9a61e2b83ea@nvidia.com>
Date: Fri, 11 Dec 2026 09:15:00 +0000
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] gpio: tegra186: Disable unhandled interrupts instead of
 warning forever
To: BouziguesAlexis@JohnDeere.com, Linus Walleij <linusw@kernel.org>,
 Bartosz Golaszewski <brgl@kernel.org>,
 Thierry Reding <thierry.reding@kernel.org>
Cc: Prathamesh Shete <pshete@nvidia.com>, linux-gpio@vger.kernel.org,
 linux-tegra@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
References: <20261210-tegra186-gpio-unhandled-irq-v1-1-7447c3c964d5@JohnDeere.com>
From: Jon Hunter <jonathanh@nvidia.com>
Content-Language: en-US
In-Reply-To: <20261210-tegra186-gpio-unhandled-irq-v1-1-7447c3c964d5@JohnDeere.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MM0P280CA0081.SWEP280.PROD.OUTLOOK.COM
 (2603:10a6:190:8::31) To PH8PR12MB7110.namprd12.prod.outlook.com
 (2603:10b6:510:22e::11)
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
X-MS-TrafficTypeDiagnostic: PH8PR12MB7110:EE_|PH7PR12MB6788:EE_
X-MS-Office365-Filtering-Correlation-Id: 5bcd5097-0407-48f0-9308-08df57673edc
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|376014|366016|10070799003|1800799024|22082099003|18002099003|10067099003|261022075727099003|56012099006|261102123227099003|261021121427099003|261026121527099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
	OwDKfWEyf6HMftSH3h3a6yj06mNW4LBxiaJ8GwI78Ki3P/llcgnTSXW3QpjnZWFaw1WDysYPKL6scYcZfHYy3wR2/Lq1XblHbB+hdwJpo4iRW3TL/MivG3flLmepzrvo2EQcUqBWrQsBAoerfhXB42uZfp83E1yJ7bEMR3p/g45GNs00JVpWIyR4KqMyDBPuQ5LsKmkZsnXaxJ7loRq/XhKGqvjDWO3wlxkwo6IAjwCQsVVas2v0PfDHSOgvzcYl/2rDyFv9iO3AmR+lzKrx5DJ1uw3asAbJaeoE91dg3nq/mwi0MHvOZdBQYaVq4leNrR7EdBF34o5tixUvfsQx1djP14LSIpAUg+R1eGX8zKcZi6aXVRZpMC91BU8FCUzA9VPQoAzEDW4lWCwNwl8h9VRlYjm2tTyJQvcwnBX5r9v5nmpI2FmXxKi0Pe8LzisMRunHKBC3hi24jqRkmYmGEqL3mMrWuHRKFyNt7Aiz9+diqPG+jGamNvuagAYDzWiOmthz/QumMoA4Iaa0TjZMMKywur5qDoGuce3ZiSmB+tmvYiJredJSOTeTjRw7XDwx2TW3vTpQ8Z+u2Q+KI+m2zGrBqOYLjCVOOrjX4Faa9ACPaen9bYbVn+OyDahD4IkWvF+P1JSleyHrfoDC6LAF6kv+SA2s0IGRNiU7/VxhWjw=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH8PR12MB7110.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(376014)(366016)(10070799003)(1800799024)(22082099003)(18002099003)(10067099003)(261022075727099003)(56012099006)(261102123227099003)(261021121427099003)(261026121527099003)(11063799006)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?dXdqNFAzcW1LaWFCejRSamg1cEtxeTkxOFZRSm1jcDh5VUNQK2tZZ2R2V0Ja?=
 =?utf-8?B?ZjR1TnBNY3pFQkR3WFFOVzQ2dFBiRjd5bXkzNmlwZWxNbzJZZXprMXdmcnF1?=
 =?utf-8?B?ZGt4YitEelliQ3NyWGh0SkxtQ0pkRFZmcmFXb0xZc1VjVHQvUEYvcEpBYUZV?=
 =?utf-8?B?QWRkWXZNUXY4S085blJvVFdmWG9kd0p4NzVweEdnWENvV2p2TnVIdkZCN3Fw?=
 =?utf-8?B?bnBxSVhuWjNTRGxldTFtQXBiNjBMS2JCZzZXUCtaZW1TSVhiSGFMbUozSk40?=
 =?utf-8?B?cjBsMTM3UU1sL3dXb2dlSTBQVUZNVEd5MWJtM0w4UExjZitEMjBoNWNDdDVB?=
 =?utf-8?B?UEFGZFVJNjE5cmprT1U2MEtsOE1HNWFPMEtRa1FIMmtPbE90QWdKVkRHbXFJ?=
 =?utf-8?B?MDNTSlN6RUlUUHBzbFZjTlZ2Y0x2c2lZbytXdUNSYnB3QnVPU1NrQThINThJ?=
 =?utf-8?B?UXNTNEUxK2VxaFRVWEdDMW16bWFQa2k2R3hOQnV6a2Jsenc1M0loVHdvYWVZ?=
 =?utf-8?B?U1ZZUGIzMmJ0L2FKN2M0eXdTS0ZEYm81U2hCQUlhUTdBQ0lTMHNZUitOQVcz?=
 =?utf-8?B?ckczeWxqa1ZPVnVXTFo3NmFhWWVscFZ5bXpnbUkvc3JSeXdCMkNqc3JiNmlP?=
 =?utf-8?B?WUhWOUhZajVNYkpqMXh5RGVydFlVOXozMmR4NzM2R0JlMTlCM0VQVDloL0dY?=
 =?utf-8?B?UUd0UVc5cVEyUkgxd29ibXB4ZVpMNlVOMDQ2WnREd1ludUJUUjRTekRlSUVC?=
 =?utf-8?B?N3BDVDZrdEdLM0lIbE5pQTZyWTQ5T0RCMTByZGxCczMreE9rTXdlaWVoYndD?=
 =?utf-8?B?N0xVd1R1ZUZQTW5leVdlMDYyTXlUM2psVW9EVlFHZ1F1NVRDUUR3VEZpNmZG?=
 =?utf-8?B?RG1VQXVTMVNsSWpRc2NGd01qdkdYNy9GblpMZzBnU0FSZzczWVBVcTdZVEVP?=
 =?utf-8?B?ZXgreGFPbThWaXA0SE50K0dLMFJsdmZqbCsyRFRsZkFIVmRnZzVPam1OTEFN?=
 =?utf-8?B?Wk56UXBIdEpBZy9JZjIvT0dUbGU5aWtXRmE1cDh1OWFBdEFNaGlUVkJSL243?=
 =?utf-8?B?K0FWRlJTTW5iQUltZHMxT1lXbzZ4ZlFDSitLK2E4VEVvczZsallkeXhxdmVj?=
 =?utf-8?B?c0w3Z3VhM3g0d1pyRmU0a2g5VDZVa3d1TTJ6SENBcjd2MkQxMENFSzVVT1dD?=
 =?utf-8?B?K0ExdnlzVUVCbmVROTIzd2dkRHlkb1JWKy80cDlXNzh4MDRSRU5ibWwxZ3FT?=
 =?utf-8?B?dnpVTHAvZm51Q0VnN3lqMU1RVDZ4Q3plbVM0QjBXbGFVdE81WElvWkthbCts?=
 =?utf-8?B?MmphekVIVi9nYW5wamRzT3pkS1BBK2JhU2hacDZySHVIZldWWkxFdEt2VkVu?=
 =?utf-8?B?Y1VrMklsQXZjOHgvY1VPSkRNYUpwZHFBYzM5SWZJZENvdlp4M0d6c0NkbEZX?=
 =?utf-8?B?UytNOWk0b2s2Q3VEdmd5cjlYQXBIK1NkVXVCUXBjb0JnWXd3dm9jY1Y5L3cr?=
 =?utf-8?B?eGZBYmYyL3MyNlUwbEw1NDhNTzVzdmorS0dKcjdhREJCMHBtVVF5bkZETlJi?=
 =?utf-8?B?M2hEU3hzeEkranJzTGllWTI3d2VIMjJSQTZZR0NYb3owNy8zWHZPRWNWbXBi?=
 =?utf-8?B?MEJiS1JNcUtWSlErWTJObHEvQ0ZFQlZmOWlRVmdjTmFib05HS1ZZdmlLcDFQ?=
 =?utf-8?B?MGMxWExyRUpLTTRpSE9lM0xlVmNUUzhiWUIxSGZnVkFjMFR0N0NacVg1RXRG?=
 =?utf-8?B?U254RUF0dmtHV0xCTGlIam9QSkZpUkVtV2VBMk1oWm9LTHl3bWlWTGpMR2t2?=
 =?utf-8?B?STREU01VUm9pdlBzQkdzOE05MlE2cDZuOU5Memc1NmUyekx1S29KREZnVzht?=
 =?utf-8?B?b3pMVEZQSEFOTnRFdmxDeEpwWUt2eVU1UlAxem5tQVIxOTh1SUh1YUhuYW9I?=
 =?utf-8?B?Yk1hWkw4MUFGZThScGZqNytFcmR3L25IQ0w2cUNLYVVDMDJRN1Zkd3Jqc0ow?=
 =?utf-8?B?aWNlSllNMUxobmNTbDRCenQ4WTRYTmlCS2VIbjZqS2Z6VS8vQmZyZDFnTmFF?=
 =?utf-8?B?VStIakhJcFBqOWtOZzY3V0ZQSTJGMUp2WW5oaFdkK3VjUEdTaS9xUW1COC80?=
 =?utf-8?B?REFWN244NmRIOHExclVZSVFCcDRzUjJUVVpURmJJTDJJU2tlb1l5SVJia0Ex?=
 =?utf-8?B?dHYzeWVjNSsrMWZnU1VLNk9HNXlKdGc2dkpvMCtjKzI5RlRSc05aRThJMExY?=
 =?utf-8?B?K2ROakVRYlJ1R1pSRVZuanVDWURvcDFRWm54eVpWTXFubmdSYWpFR1UxNGNQ?=
 =?utf-8?B?ck0rcTdXQW9XRXNMWjlnd2VZSkVDOGZIYjJOVDloc2xWRUhySGErYzFKWDJs?=
 =?utf-8?Q?kNJwSG8iZxyOpVPdwJHmb4yINsDZlB0m31Gp04jTDk2B3?=
X-MS-Exchange-AntiSpam-MessageData-1: +gbpozeeU5t8Aw==
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5bcd5097-0407-48f0-9308-08df57673edc
X-MS-Exchange-CrossTenant-AuthSource: PH8PR12MB7110.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 09:15:05.9808
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: BKykMFHAWbriFVs6GR6oZJB26tAES35geeQyVim9K22S3p96BJafhyCr7/NbCgiLwwr7Zy05/Y6hq+3Dct98iA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB6788



On 11/12/2026 00:00, Alexis Bouzigues via B4 Relay wrote:
> From: Alexis Bouzigues <BouziguesAlexis@JohnDeere.com>
> 
> If a level interrupt's status is set but linux has not mapped it,
> tegra186_gpio_irq currently prints warnings indefinitely and stalls the
> core in hardirq context. This was encountered on an Orin, where
> a ethernet phy interrupt left pending by the crashed kernel led to the
> kdump kernel's makedumpfile userspace making almost no progress to collect
> the dump.

I don't understand the 'not mapped it' part given that this is used by
the ethernet PHY driver.

> - Tested on Orin (6.12.y kernel) by crashing with the phy

Any reason why this is not tested on something more recent?

Jon

-- 
nvpublic

