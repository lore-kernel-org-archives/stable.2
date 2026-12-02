Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.26
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796191342;
	b=uUgHcRxF+8L2oVa0tE0P6vdyOezyf6vmSLJGA4zrXoWJ7nQqUJk039VRlhgN+bToSeOm
	 qvkjxay3c6KZBB/enaqmQSGg4qA2qv9dVGxxHX1EZHeafUzXWRNY2utNo/QsZwjbpe+P4
	 EEtBooAogqeV9iT2PJ8o4bUJfU8k/ClXTOJXrJykcEp+WX9opZNpwp77yeOTW2F6eZv+G
	 ma3dkg9t1EDut0qbBj62G89HcOPBogZDW9esV1pZxOpQovWHb2GcCijWWLGB+xQXsjP02
	 Hs+x62uvLsbNIUE9mhCDL18EbHVKuAUiqOn2d/GbyPgKMB/BuofI7A+lCDPrKr0rrEw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796191342;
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
	bh=pcoPpbyspEt+umV/DX7HYJQgTu/7EsFuTrnsVBYErVc=;
	b=k1OHYiycG9BY/a1pQbar3JMuu0aJWSTiAZ/2C/5stBB1aG3VVttGzOsiWyrZGN58AHBc
	 L8W91jizQsgqLCJnKKHg/qGquU8yVWYDmUgtdbmYQoZu46GzcSU4dXdGyaVWBJHSi+5Pv
	 kZMdm7bdau1e09YGGty+jq2Mo1L1YtSf9MjZxuoM7Jg8G5qV2WR7yAp1PTySmobwrd2C8
	 bxhLfw4m427xccAoEHkD0rVzetT2of8s0kGnSLlmPHhSGWMU5Wa9CxrS0pHLeqEuYrRYl
	 BiMm2p4ouWfIVCeeZXsRs9EkeoyB25JdDDJVe1IS7uc190+M7GUz9eqsqcZ0ryPhvfg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=qY8hPaFc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.26
Received: from SJ2PR03CU001.outbound.protection.outlook.com (mail-westusazon11012026.outbound.protection.outlook.com [52.101.43.26])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9085A606A31A;
	Wed,  2 Dec 2026 06:02:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9085A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=qY8hPaFc
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QmXAAO3tIIfKrQlgAXTkg6aJvmMkcso2pJlmbg7SNqjUeSVOFv5y8GXDMrHxwiq1Qu/uhI0sfU41sA5LZbQW06trRDWzh5tLsER8oTwDDwM/REuC70Lvyz+YXTuCSkNjwYr1xCfUU2kjroPy5SNvdmey+ipqHyw4Doh8naZi9R+9rbnX9A57HrYC9Wh+4d35UKN2jsrftWeto2b+VToUfGsoKUADqRPwOORzi8KKd5mAsmBaPbBsbfSWQEviB2kdhqXDRlRuzuzk23+6K6eqdxe8Ra+UnnXm/0FFBMLpgP41OLDRrluQha7hGFLOqqc46cm+iq2lJZb67cIr4L+0YQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=pcoPpbyspEt+umV/DX7HYJQgTu/7EsFuTrnsVBYErVc=;
 b=rCFSwllqTCdIRw4U8cTbStWDhVQ4eXpz3OXU12FtJvTGpI2/cXju5DKUmyrRmVfSZcjP8dKE4FnB/3aB1KcClsYmRHmyaA6CfSDKYvJtURkaVikXlzgE/frfXevOr6jRuEw+DesV0QSm8mg9WuZvfVcbAfl4Q1OqHXw3CdNfKtG3UixcRR/jOKvIcElE+oHcmgaYNh4m587h3lwM5Fixu6SyTJJIDI62upG4XipUkwAcToh6j77yDmLHD3YpxiG2MzRVCdIL0l/Hw9QHvlsf16uNIA2l4k/Yn+vJTX2wnZUgz//4qmpdgGESXwfH9YQmDsxVZV2Y9hE5ffoPXqWNZA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=pcoPpbyspEt+umV/DX7HYJQgTu/7EsFuTrnsVBYErVc=;
 b=qY8hPaFc4dp7c/ZOQ/BYiLeZXQbxpXkXepf601o9dGSw8glAJI+/XoGn6swqRnE6nzUGgQZAZFY27XqriTucfuyxOIsmVd9779Ut2aM+GunD/TJ5n0hsxJqQKhK9KJ36keOtWHjKTRHwpQ+y1oeWR7ubfr2N4Vewj9dx6jYZVg4=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from LY0PR12MB903988.namprd12.prod.outlook.com
 (2603:10b6:404:214::10) by SJ0PR12MB6757.namprd12.prod.outlook.com
 (2603:10b6:a03:449::21) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Wed, 2 Dec
 2026 06:02:15 +0000
Received: from LY0PR12MB903988.namprd12.prod.outlook.com
 ([fe80::4e24:4085:cdc7:9f02]) by LY0PR12MB903988.namprd12.prod.outlook.com
 ([fe80::4e24:4085:cdc7:9f02%3]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 06:02:15 +0000
Message-ID: <dcaa9168-b6c7-48d9-aa1a-b45f4f7099f5@amd.com>
Date: Wed, 2 Dec 2026 14:02:07 +0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3] media: amd: isp4: keep the subdev format when a stream
 stops
To: mateoamadoares@gmail.com, Nirujogi Pratap <pratap.nirujogi@amd.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Sakari Ailus <sakari.ailus@linux.intel.com>,
 Sultan Alsawaf <sultan@kerneltoast.com>,
 Mario Limonciello <superm1@kernel.org>, linux-media@vger.kernel.org,
 stable@vger.kernel.org, "Li, King" <King.Li@amd.com>,
 "Chan, Benjamin (Koon Pan)" <Benjamin.Chan@amd.com>,
 "Limonciello, Mario" <Mario.Limonciello@amd.com>
References: <20261201-isp4-start-stream-deadlock-v3-1-21b41d0448d7@gmail.com>
Content-Language: en-US
From: Bin Du <Bin.Du@amd.com>
In-Reply-To: <20261201-isp4-start-stream-deadlock-v3-1-21b41d0448d7@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: TPYP295CA0013.TWNP295.PROD.OUTLOOK.COM (2603:1096:7d0:9::7)
 To LY0PR12MB903988.namprd12.prod.outlook.com (2603:10b6:404:214::10)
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
X-MS-TrafficTypeDiagnostic: LY0PR12MB903988:EE_|SJ0PR12MB6757:EE_
X-MS-Office365-Filtering-Correlation-Id: c532124e-d825-4dc9-c6ed-08df5039d03a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|376014|23010399003|261026121527099003|56012099006|10067099003|261022075727099003|261021121427099003|261022105027099003|261026140227099003|261028144727099003|261102123227099003|11063799006|18002099003|22082099003|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info:
	9C6E6jDPvDxq+qT4VT5A8Gow3Kyk37BUFOHv2ZlOov6VPilL8dISPQ5uH1bJQFojoZI9CBSCVh/eFbETTmcaYkQZcsa0eRMCNFE+nrMHsptrFa4NZUgxMJ3pRLN96UkTn3A/sD6UE97qiCZExyaszy8Ddt8jC0hj+a7G8nHUfBK3dyB1H/k6uGPPdcOttS+6mZCmLdN3beYxFWUWzpA8t3X3DrDKDuLLpPuIsdibdVVi712HK2rIYQMyfJ/ZH6j/kYsF8AopLXD76kxiuJ3XjaOvO+SruI4YL9y8UxeJ1KxZVN2m24Wq8le2UUdiEx3HIHCYMqrZIS7asfg5ewuQhGX67jmtlR3JaImH1WpaScGaKa8cnrOxlI3mHma73wNQvhKzHAuSsq1hjaJoBnZvcwGNSjvH7qWzfS9PHOMC05RgOPT5tRk5DhhcP8n+8uFWW5FlaFR4vwTh7IDlhyfvP3kaCWLyWXp9h8uueAnUT+qvQ/G0oTPMncLNtJz33anc31vMhUNdubi1d3DQl6CmMCfoJ12g03wGhKBGwIdos1JzrL0+zc5XgSpBsaHXfNcLhLeU46V1lWJMcCnSqJOVJrbtGT4aILX8cJTUH8xdJqHlfOqAt/ykngWYImd7VsaoFaKrBlrDMUcYF8/cbvqYgtaADPtSADO0F0yxLFWMV9E=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LY0PR12MB903988.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(261026121527099003)(56012099006)(10067099003)(261022075727099003)(261021121427099003)(261022105027099003)(261026140227099003)(261028144727099003)(261102123227099003)(11063799006)(18002099003)(22082099003)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?cytRSko3YThiNXNudWZVSjR5QjhER3NrR29temVyaDhXK2dsb2w3L0NNaEZi?=
 =?utf-8?B?VC9kWmN0R1VMR1o0YnN3VFB3bmh6VU41M01Ib3oxZ1VYMjc0MHhoOTNPbnFn?=
 =?utf-8?B?ekhkYjUrYmY5bjBYNFRmaTBhemVOYlc2TWp0RW1NZktXNDNxUzV1aHN1TnFF?=
 =?utf-8?B?U3FqM0FIR0M5SmRENzR4a0RGTEppa3dER1ZtRm45ZnN1OUFSNDRQQVFmRVVR?=
 =?utf-8?B?UVJyZ0xlUXdteXl6L2hucTR4Znl1b3l1VTVBMXhMWDhJaVBjSHl5WWI2NFNB?=
 =?utf-8?B?NXZwM3RGazJjNVVSNFFyQlVJcmJuQzRzWUtuUVgzL0p2V0dVZ3hCbTZCVDc1?=
 =?utf-8?B?ZnhEem9QWlBEak5pS2lUS01GZWs0SXZvYzhHcDJZUytxRHNzN3dYN1hudmtN?=
 =?utf-8?B?K0VkY3ZjdWFSTHZZUkRSR0ZJNUxiaGFyK2pGdTV6d1JTMEF4RzJrNFJQVHdU?=
 =?utf-8?B?NW1xWjdOSlltZ2xqRDVlcWtmNncvTkxYckNoc1lrMklvY1c5WklJb2ZVS0Vk?=
 =?utf-8?B?cXpZV3ZrZEMydVM5YmE2YjRpYXdFV2psbkc0dHNlTHJrN3B0RjJFTlorbUpH?=
 =?utf-8?B?dGNNS2h1U1JEbzE3VXJ0YzYrZTQyaHZSNVN4NjFCQzlNd0dJTXVlSU1qV0NG?=
 =?utf-8?B?TS9BcTlCRkRBZWg4ZmNBVFZUSXBIQ3IyRkJyYkdEQmpqNWJVWDZMT3l0eURq?=
 =?utf-8?B?ajMxd3BWRU5zSlZzcUJ6aWxBa3FGMGhuZjhQM1MwcVFBWmcySW84cnpIQmtr?=
 =?utf-8?B?WUNjS1Q0SWxlRk9uTmhSUmgrZm9MMEVLeUZqbEhuNFZrejBBMWlmRXhpVURL?=
 =?utf-8?B?ZTVtUlI1L0hCdUtMbThLMm9wYWNFajNYZzAvNFh5Q2haQUs1Q3FNUkRtMmhP?=
 =?utf-8?B?S0tMWHNLaXlOb0tRdzQ2cmNxSFNMMXVRU2t6akdOOGF4NkViMGhuQTZIK0Ju?=
 =?utf-8?B?RkU0dEZxY0lrVllKdk8rRFdzbStuMGtMZlBFeFJrY0E5ZUVJTWkydWJWSVVy?=
 =?utf-8?B?bFZLU2w2TDdYcW8yZmhOMWRzSnRlT1hnc2U2TG9IZzhRekVlUEpiZk1YSFo5?=
 =?utf-8?B?eWJGSXlBU0hDTURsMC9uK0dZaVhma0Q3L3BDRGZpdHZ2cFZVazc5dXBwQjIz?=
 =?utf-8?B?YUkzbW10NnJYeEFHcm1KbzltL3JURzZJRjZvNTRHK2Q0NWF2c2Zyd2Vmd0s5?=
 =?utf-8?B?NmNwbFFVM3RqejRieldzM2NFZlVjVW42emFzUE5MdFNsV3JxY0ljaU5kbEcw?=
 =?utf-8?B?eFBBYXVIMVQrTzhoQ1hYYjR5Rk51WHhRcDdVcUlUVzc1SFBVQVNGZzFRcU1I?=
 =?utf-8?B?S1BQUTJMdG8xcFNZWnBabEhRMjMyYzZnTjBOMVVGLzhmVmUzeGltcDh4VjA0?=
 =?utf-8?B?Uy9yQkx0Z3B1ZE9sL3FOQW5ITU92Y05XdHRrUWJGZmM2cjdHbVI5THJqeUFE?=
 =?utf-8?B?N2R0a1NwRmJReGdqcmNFVk5iakxtS3N1MmttcmE1bEY2QU1lUUNJdDVMUzc3?=
 =?utf-8?B?enZnc3l2REJhcnpmMDVFQWl5TUxiNVFYRWxRWXIrUC9Xd21VUVBnUzEzbzV5?=
 =?utf-8?B?YXk5U2JXYzZINVZmbmRIYmZNbERBVmkrbzBkdkpkSlNwNmVCT2lGRmtoWEE2?=
 =?utf-8?B?SXhTelZJRTZWOStKQnRHU2llaW9vUVJOa2pPV2E5RW1acG9tbUNvUHlwSE9G?=
 =?utf-8?B?S2U2ek1BdGJJSnE4b3hqa1ZDRUNZQ1QyQURmZGpDN3pwLzBPbFhMVmx3Uzc2?=
 =?utf-8?B?b3YycWwrUGcyZmlLRFVZVkQ0T3ZlblViclZsNnI3NHRzNUZRSWdxeUg0dnU2?=
 =?utf-8?B?VTJiQWVtQVF1eERjTnBsZDBnOGtCOWxZRVNqRTJaamc3M1JpWG9jZjVrNTZl?=
 =?utf-8?B?RmRwN1NCeHFHcGpydE54TVRHbHExbjVBZ0ZtZXdMRTZtVjNSdG53ZHRMdmR5?=
 =?utf-8?B?bGYrbUdja2RHK3RKd3J0bHErUDRGYnlzRWlwMnFVVGtVY1FiYXRmNThocWpx?=
 =?utf-8?B?bHZ1Y0lVSDJBUE9YT29KZjFIbC80akJjMWU2MmRrTnZnWC9hL2xxa0U3Vncy?=
 =?utf-8?B?anBoa2ZQUXFnRFRWQkFQTVhtR2tXNkR3cGRUaUZqZVFwbDR0S2dTc3R6bUhT?=
 =?utf-8?B?SDNoWjNSMUh4SytYcUd3NGhZTktQOFYxYzArQ28zaFpqVVc2cEZ0TFgwbHo2?=
 =?utf-8?B?S0JrUlVtNEpETDdnM2VHVW9QUVowUDFmdkdDbmFpM3BvcnlIKzNVRUN3aENv?=
 =?utf-8?B?WHNGOUN3ZXQvZjZza0p3Qi9xblRKdjJEaStxY1FsUmFWdTBkOWNHckxydE95?=
 =?utf-8?Q?xOR3f+f/gGsvZQK+1a?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c532124e-d825-4dc9-c6ed-08df5039d03a
X-MS-Exchange-CrossTenant-AuthSource: LY0PR12MB903988.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 06:02:14.9688
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 1nSL11ZEHWFTxBHGPCJ8ZrzqHjjpfesZdGgSIwwlPmfIlkq/d5RreJcLnZVKwe+A
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR12MB6757



On 12/1/2026 5:57 PM, Mateo Amado Ares via B4 Relay wrote:

> From: Mateo Amado Ares <mateoamadoares@gmail.com>
> 
> isp4sd_uninit_stream() clears the subdev pad format when a stream stops,
> but the video node only sets it at probe and on VIDIOC_S_FMT. Restarting
> a stream without S_FMT, which Chromium does during video calls, then
> fails:
> 
>   amd_isp_capture amd_isp_capture: fail to get out prop
>   amd_isp_capture amd_isp_capture: fail to setup output
> 
> Keep the format across stream stop.
> 
> Fixes: 4e5e7a7ddb4a ("media: platform: amd: isp4 subdev and firmware loading handling added")
> Cc: stable@vger.kernel.org
> Suggested-by: Bin Du <bin.du@amd.com>
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Mateo Amado Ares <mateoamadoares@gmail.com>


Reviewed-by: Bin Du <bin.du@amd.com>

Regards,
Bin
