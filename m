Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797264169;
	b=TmPXJ9MF/RdYdS6+vtJAfvHDo6iN53oSPqXdHmuHdhNw/8fU1tezP5J380ZY+CbOR0lz
	 Xo2jHVOL3ASnOca7622M+Y0ihgeVqSQ94tE9Bxlf+EPW4vIakxg7iDV4P1ghj41Sg3Kwp
	 dcPT9pwhfzIHz2VknqNCTQ14VXsD71dy0JUBzZQixu02Vxq+oXQmmurlljKH5vgKjrP31
	 Jb3NNg8aeRAdcf54Dc5MbUYHQl8UcgwJPd5t+A33T57rwkPnMx+Wlb+xpjffw0nQ+e+YJ
	 P3TdUYgdiAg6mSb3RTivsEeguw4LEb44u8UiMPXvWw9SbZa+A+JVIF37SWTwjAMn3fg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797264169;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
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
	bh=eM3mzLalFEvmAKWh58Z/F7VFlsMohqpvwBJE6LKAOuM=;
	b=m6sl9pAhATgjIZg9ha2/X2gxx19qBZ2jmvVH8wvRabPQiHslkPfdG7pVspBplXKCc+m6
	 lFYoJRCosZvZAJMofn8wZHQf46DZ9tPZXdaMF3QHtuJZf9Htq/v4hDg02uGhD//qSDOxo
	 vZdE14AsXfrGMCUyvcI8CMnen/uVMICfZdgHDj9WYKEwzyrl4tAg6cPL0iay+tVGjxq1N
	 ZbCyrsRiEaZi6cuIByhZxNAL+2XPtOOE47ot8zQr9DPaX8wsCE+UkyQA7k8H0mUDss+f1
	 ddx8++CaQ3ldkiKffIyXx3Tv003jRqXM0KRLQxYaxoF6ANRUi0WK/p9y8Hqqkl7DOHQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Pcm7OHJG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.41
Received: from BL0PR03CU003.outbound.protection.outlook.com (mail-eastusazon11012041.outbound.protection.outlook.com [52.101.53.41])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 674B9606A31D;
	Mon, 14 Dec 2026 16:02:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 674B9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Pcm7OHJG
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=V9BtwmsfcKlooeHNLzWylO3BrQV1Gu2twmJeZeQ8h5eBZ0xD/cu095AUSztO8w1YlKlFjtSGjeinQ19QCYzi50a/it8IAkXfzQdRI8DghV+OSOKMx1ntE8QO+aitWFH/EuLuws/Z2qah6G9SofEGxMCGwNvwcjXGyLaQKS0Xa7f2TvZwqD+sJcyFoJw8nUflephp2ErcIVcDl/P79gW3fZo94MNlAkEsY1hvS6tlxObAbjJtxGI6AAj1t1su1li+djI+ra3wD7vmemepYWYr30+Utntoe+FLvEZXveF1bDNrDPStiwwMQ+23QJrF/sjD6bub7rJCMaEJgBBcSFGwjg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=eM3mzLalFEvmAKWh58Z/F7VFlsMohqpvwBJE6LKAOuM=;
 b=cvfAEB5P78DFZKsAmH0hAGtu6+9iSA/MOxzT3tZ9/JodjimokrUJFQjMnO0Qg7IfXUKXKtYxqEnBZpAejoO+zVuI7bV91Fi1Zsh2mNLDswZgZo2pthiiO76P7P59ubkVv6kwKKvo5EpF0tGCuTYO6vvDb3kB8SRhCQDHfxSz8VGctiPzcRlIfLiT6BV4fyUFlLkYuTtPGCbTQhXUfOR0wLJGgJuKvRcoGUSm8CwORDCTrgER3oPTFckwfKaOBN3XcgP0/W3QVD4ZJXWivA4uDky8wChC3AGRQfK4uVo4KxnuEinSivNjbcFtzFDv1jzW53oL6D1OJhguUDu21iVhEg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=eM3mzLalFEvmAKWh58Z/F7VFlsMohqpvwBJE6LKAOuM=;
 b=Pcm7OHJGB8WiuHjMELfIN7RwkoYGFJBYSBkE7MZeTtzsFUYqtB/RU4xmdudP42cumtxBFBi7t149TMjFelYRJ2X+/t4T9mCEniYkEPA+I1VqdgcamFvc+yWWYvImp2/bQiOkigvXSYWSezd/v+KFJxxFZiR3Ir5Vak9u8rAmVsI=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from DM4PR12MB5867.namprd12.prod.outlook.com (2603:10b6:8:66::18) by
 MN2PR12MB4109.namprd12.prod.outlook.com (2603:10b6:208:1d9::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Mon, 14 Dec
 2026 16:01:28 +0000
Received: from DM4PR12MB5867.namprd12.prod.outlook.com
 ([fe80::69c8:c5a8:c781:a914]) by DM4PR12MB5867.namprd12.prod.outlook.com
 ([fe80::69c8:c5a8:c781:a914%4]) with mapi id 15.21.0709.015; Mon, 14 Dec 2026
 16:01:28 +0000
Message-ID: <6656bd11-85c8-4a6d-98b7-5a00659d8053@amd.com>
Date: Mon, 14 Dec 2026 10:01:25 -0600
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 4/4] thunderbolt: Defer DP tunnel creation while DPRX
 is pending
To: Mika Westerberg <mika.westerberg@linux.intel.com>
Cc: Basavaraj Natikar <Basavaraj.Natikar@amd.com>, andreas.noever@gmail.com,
 westeri@kernel.org, YehezkelShB@gmail.com, Sanath.S@amd.com,
 linux-usb@vger.kernel.org, stable@vger.kernel.org,
 Mario Limonciello <superm1@kernel.org>
References: <20261214104633.2490836-1-Basavaraj.Natikar@amd.com>
 <20261214104633.2490836-5-Basavaraj.Natikar@amd.com>
 <20261214152546.GU210128@black.igk.intel.com>
 <b7558f88-c555-43cd-80ef-9a0b3182b3b8@amd.com>
 <20261214154848.GW210128@black.igk.intel.com>
Content-Language: en-US
From: Mario Limonciello <mario.limonciello@amd.com>
In-Reply-To: <20261214154848.GW210128@black.igk.intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: DM2PR03CA0023.namprd03.prod.outlook.com
 (2603:10b6:5:385::26) To DM4PR12MB5867.namprd12.prod.outlook.com
 (2603:10b6:8:66::18)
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
X-MS-TrafficTypeDiagnostic: DM4PR12MB5867:EE_|MN2PR12MB4109:EE_
X-MS-Office365-Filtering-Correlation-Id: fe8dd87d-9fcb-4a66-a170-08df59fb8299
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|366016|23010399003|1800799024|4143699003|11063799006|6133799003|261009223027099003|18002099003|22082099003|56012099006|261022075727099003|261028144727099003|261102123227099003|261021121427099003|261022105027099003|261026140227099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	gHUmXiRlE32So9jnt8/SAB9YgiJOpQ9X2/jKAFDkMVn3aleRPScdUHpBt2wM2/6DCiB7k6UEi+YsdGzSai4a6FJCgaWFkWN+634eTuFq7FhuCrcveh/TUdmtaLuhCcaRnD2Xh8Sq463m2dtPvE1q/JhHtUK0aYf5nXHTfuyVkcsKDvRKeVq734oJlxPcEgwwkokeOStyFP6ZoO/s0TjreTu/NJiZfkvc4nvfoqwzAKj0e9eudXnysbtNIh7PvDoLmAY7FSm6tb+G5cMbAfOZWLP3N0AZYbMuezIHHdw6QFhXrG0/7Wx3hMhRl2dhW5r8lp8T9wfKqGb7U9E9CnUnQkaZ/fvsa1vAF4fdhaky5oD+34cEe59iIcf681QCnQ4Ub1e/7UCodlAmShI0JRp0DMZG7XmIwufg26ZcShqg3tf9xG9YctUlcqGlA1tPPPLyO9wCiFUh+cRoC8THZOER4ED5fazwpfHAx6DihsURFXVMDei8iQnNEnpwRPKcf7ZDyDyJan5xuVLDZ8Uqm7SpcUtGfIhOK4rgLkR6sneQFfcs0plR4dX5pdylq1uan7ciPxVA6eN2KUxngmaF933xNE44laktHvNOx6tA+euDPseLhl0UhwJC76HGuaWWME1U8VoZVNCrqWoNfykPKGzVhnbh9Tgw3O0w92u2e+V9kuY=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR12MB5867.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(4143699003)(11063799006)(6133799003)(261009223027099003)(18002099003)(22082099003)(56012099006)(261022075727099003)(261028144727099003)(261102123227099003)(261021121427099003)(261022105027099003)(261026140227099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?NVI2SlBPT0I5Yk10eTlrYzUvSTBIRnN1TVRJemJDUkJ5RmxyWnNBR3p0SWQw?=
 =?utf-8?B?SXJpSU9KYnk0S29LUXErV1FJRWpCUXd5MmNyNHBvdDBERTVPcDgzVXNRb2NC?=
 =?utf-8?B?dUJoSm1FRU5mVEN2dFAwMjAzWUgzNlROZ3ZleEs0K05FY2MzM0pEUGxZVlFN?=
 =?utf-8?B?c3habjRCakNhU21sTVFJTEhLVlBsV0FyOFdyNlVPWDlMNmo5a2ovbkNubWFr?=
 =?utf-8?B?WnRFMldoamx0Uk9LdzFwbkNqazhZd1JlOUNtQ3J6ZUhhVWl3ckhTZWFjUGFP?=
 =?utf-8?B?Wk9SemhCY01nK3Jnem5SYTVLWmd6WGduOTlnZkxmNUlEMWU3aHUzUE5jWFg3?=
 =?utf-8?B?U3BRTk0wbE9IK2J6dUVac0tyMHE5VTBwaXJBUVJkNGRqZVZCTkFvSXRXRDha?=
 =?utf-8?B?T094UE5IZG9GWURHcS9HdjZORHd4RkF6QWdOZ2piakN5TVNTTHRaQXBsT1dO?=
 =?utf-8?B?ejdJTjlHd3Yxa041MS9wVXpGcDdsVXJJejUySSs3bFFZYTNCaXNKbmUzUm8x?=
 =?utf-8?B?UWZEZUc4eUdLV3NMRGFyYXRwUU5pamRyT0VhaVIzRGdsc1Zyd1ZwOTMxOHcv?=
 =?utf-8?B?SWUrSzd6c1YrdVdMenhtYkdYK3Y5bXlsQUo2YmgvSnNjaWRVbTUvN1A3b0p3?=
 =?utf-8?B?TFNEcXJIUTg5V3pFbXh1LzVWZ21zZEhBL0ppbXJsR3BFUkkwVXNNWWpLbkZP?=
 =?utf-8?B?MHdJZ01CdG42S3Q2QlhDT1gvYlVUUHVsVS81REk4aVlqZU1ZR1hHRTlqQkcw?=
 =?utf-8?B?bVV4NmVrbk1Eb2lDanQvYktNdlZxU1U3dkRwVStiNk5la1ZGYzFZSnJCam1w?=
 =?utf-8?B?MGJCQUtBV3JneXJNa2hvQ0pXNjdOaEdsdGN6YlZPNDVoUVNtYmVZL3oyVU1x?=
 =?utf-8?B?K2lVbkpLUis5NU55U1F0WEZPSnJnclI2Wko0RjU0MkExMWw2aUhKSTQ5ZndR?=
 =?utf-8?B?YzFEdE9oZmphWHBkaGNYVkNZSno0TkF0Rkx6NjNhUmovb0NLM2JVcG5Ia1l3?=
 =?utf-8?B?VWEyM3Rzc3VLeTExTCtxU2lFeG1lMnlBZHAwNG95V2pSVkg0aWY4T29McEow?=
 =?utf-8?B?RDc4aDVkaVdXNlQvdlpKKzdHbFVYNGRVbkpXWWtMaXRnTWVxTGpqVEQvRUhV?=
 =?utf-8?B?OERqZDJRVDJRNjQwRm1yUTk1UGdjUWs4WlFUeEZkMTF5cXJ0bHRwNnVKYmlm?=
 =?utf-8?B?ckczWENySGF2NisvVDFwYWc1VVpXd09vQ3hpU2p3WEFTakVOakNLZzZtbnFS?=
 =?utf-8?B?VnRQRGgyK2tSdXFQRDB6M0RLRmRFQ3lsTmhjZkNydlliY0pXakdaS2JuQmhP?=
 =?utf-8?B?TlVxTEo2ODlMbTdJOURiL3huZmVHczBCSUZ1NGFremFlbkFMcWVWOXlyekJR?=
 =?utf-8?B?VlVYUEgwWFZBS1liTnpYR2ozdmlXN21Kc3JGY0I2c1FwWWtyTU0vV0ZrK0tC?=
 =?utf-8?B?UnpmdjltUEZ2TWt6WnhveTlEK1A2eHRrTHNoZEZSZFlZR0FjTks1MWNGaHFG?=
 =?utf-8?B?b1ExUCtaek1sZDJSZkI1YXQrbmNGMGFxbXo1Vis1aVptTWY5NjJmQ0VuVm15?=
 =?utf-8?B?RDZXck1NMEwxSUhqTXBhQVFUdERMWHpqemswT3puUUxXU0V4TnhRbVdpZkdG?=
 =?utf-8?B?eWtrdjdPT1hSWXBtcVFON1k0YVZzeU5xYVh2bGVKM0ZrTFg3ZVljcDZJbWJl?=
 =?utf-8?B?MGdPQWk3VEk3TitZQW1BRXlmTGNIY3hrbFkwc0lHUWNpY1g5a0VZb1FIcmFE?=
 =?utf-8?B?eHVIWWdQdTZEOTF6NTMvaHFwN3Z4L01TRDV1T2YyT2lub2tHNGlhY2hFQjRt?=
 =?utf-8?B?NjBWUjduQUZhYTVjTTFPWUNWM040bFJpZ21zTkdlV1ZCVHlNUnhMR3ZieTZD?=
 =?utf-8?B?cTFvN2Q0dnVac1FHZUJHc3dmbk84UlpnN1hVMGwrL0Zlc3JmNVUwczJpRWtB?=
 =?utf-8?B?bjJhbHVxd2VLR2xoTzA0QWV0ZUlsR0l6Qk92d0FjenY5L3JrOTNrQ1ZEMHFy?=
 =?utf-8?B?N2hKVXlINEE4RjFXUnhvRVhCeElHeUpaYldRK1RnMEFwT2ROZmxlMkNLYXUr?=
 =?utf-8?B?NU11Q01wV2JldlhHQzFQTTlSWVN6OGxYTkZzZ0pkRHprZStjdkU4Zmh4Z0Nw?=
 =?utf-8?B?Z09VVTBKM2dlNnQwbTNldFphUmMvUG5wbUlmUElUVHNVTVk3MVZOWjdML1BG?=
 =?utf-8?B?Vk1naHFiY3ZyOXNQQkhYbE9vbEdLVmlHWEtNOHdPbVp0TUFacENFOEs0YTgr?=
 =?utf-8?B?MjZoVmp4dm9lTWlQcDdSVm9DblVXd1NqbWlNQkVhU1FORm1WUkd2WHVIbksx?=
 =?utf-8?Q?0eGeACLh0enzAHuMPL?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: fe8dd87d-9fcb-4a66-a170-08df59fb8299
X-MS-Exchange-CrossTenant-AuthSource: DM4PR12MB5867.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 16:01:27.7381
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: eira7YOGyRuS6Hc1YixFazzF+YVE9KaT+sg9cRKb8IhyHpIziRSRW2vEhi/SaAaVASGA3/2zFDhqDYteSG7thQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN2PR12MB4109



On 12/14/26 09:48, Mika Westerberg wrote:
> On Mon, Dec 14, 2026 at 09:37:33AM -0600, Mario Limonciello wrote:
>>
>>
>> On 12/14/26 09:25, Mika Westerberg wrote:
>>> Hi,
>>>
>>> On Mon, Dec 14, 2026 at 04:16:33PM +0530, Basavaraj Natikar wrote:
>>>> Since commit d6d458d42e1e ("thunderbolt: Handle DisplayPort tunnel
>>>> activation asynchronously") we do not wait for the DPRX capabilities
>>>> read to complete anymore before the next DisplayPort tunnel is created.
>>>> However, until the read completes the tunnel consumes as much as it
>>>> reserved initially, see tb_dp_consumed_bandwidth(), so a tunnel created
>>>> in the meantime may fail or end up with a reduced rate even though
>>>> there would be enough bandwidth once the first one has settled.
>>>>
>>>> For example Apple Pro Display XDR has two DP OUT adapters. On a 36000
>>>> Mb/s link the first tunnel reserves 25920 Mb/s (HBR3 x4) and consumes
>>>> 17280 Mb/s (HBR2 x4) after the DPRX capabilities read. The second tunnel
>>>> is created while the first one still waits so there is only 10080 Mb/s
>>>> available and it is reduced to HBR x4. If the monitor ends up using
>>>> that tunnel it cannot be driven in its native 6016x3384 resolution.
>>>> Once the read has completed there is 18720 Mb/s available and the second
>>>> tunnel gets HBR2 x4.
>>>
>>> This is exactly why bandwidth allocation mode was added - the GPU driver
>>> can then, once it has figured what supports what, dynamically tune these.
>>
>> Right.  The patch distinguishes between the two.
>>
>> If dynamic BW allocation mode is supported by the HW then it's used and
>> bringup of tunnels remains parallel.
> 
> Hmm, I don't see anywhere in this patch that it differentiates between the
> modes?

Oh right; that was the earlier version.  Now it waits until "at least" 
one tunnel comes up "because" the DPRX read activates it.

> 
>> If dynamic BW allocation mode is not supported, then serialize the tunnel
>> bringup.
>>
>> We confirmed this on both sets of hardware (HW w/o vs w/ dyn bw mode), and
>> we also confirmed this is how Windows works too.
> 
> I thought they only support bandwidth allocation mode, maybe it was
> changed?

The internal team double checked with ETL traces and that's how they 
realized that this was so different in Windows and Linux.
