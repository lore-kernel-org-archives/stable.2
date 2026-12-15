Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797336076;
	b=OVBb0dltgWenj+Ea4RG0DhqpeJG0MRltlkWegTj5zsuwSweTUef9V3v367FXitJGXe3+
	 pJs/YtDFjuxiA395dFbhn3K48W1n51UG1W1qsfg+BXmdOuCha+bgUJ/BrzwNxqozPmms3
	 LzgHKnMpumWGZvL/FbmasXAX+0OH5tr6nVn6w83k7cVur3z3YzZ7wR1+nrQjq0OcrG27N
	 m8sCTBm50hCI5erXTF/zXbTE1xsF4tyOrBXR8Hi4uLJ+kCV9fiNr87MyABvBthlF3BZMW
	 LQwnGkZu5hwCoN1/LJYU8szUvrnKb76xAiOwe3FuZDjt1cmEk0pb6TngO4bDsKvJTBg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797336076;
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
	bh=m6Y+K/febJzkc1kda2s2hHuhAJdPZpMT5E5rLKPn/Sw=;
	b=jQSqA9chF3HDJMwmZabLdqK0KCwIG/wR92B35eRP32Eusl8VGvErNGhldzbh8zKBkRZD
	 WbiDyOVwu+k2/IYXDnqMMbtu888CkAzzoFTOpu+Rwo5/0uRpc4gv+Hgr196br3gAflW6T
	 HN6xn0uNtvQKASvcjZeOrigi/5YxpcGI8yuStY7appn4Eot710nwIJ3BxZRTiarenn+C+
	 Td8Kpuz0yPLpCSZXfYeKL7t3c3RjtRMwecXvrSf1MiyGY8HDczt21STgEEt3XGizsMaT8
	 d0gn22tilMm3bdYBihklPwSwJoWH0eEpGK3xx3cnz4cbtkRpc3SvD1xZ32laQY0reig==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=mH7MxEwG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.41
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azon11010041.outbound.protection.outlook.com [52.101.46.41])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12618606A31D;
	Tue, 15 Dec 2026 12:01:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12618606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=mH7MxEwG
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=erZWa8GvsfGWnm24Ghdq9Fbh18XhyfY8eb08Vb0X0BTvglYhtzSJN9LPmqHJPXh6Kkp1txrR+0MxIfVNEGD9Kxnr0iZUA18eTHvY4cufXMBByh77eaFunGyZwhQvHRV3nmQ9DTM4x3oagYP0hT3zTgfP2ePCy0y2YcdIDNFa3jWCnsroJuuYjRH8174ym2YEcY40scZLOJa74A1f2A3sKZ3qbX7H+JmwJUEfv9RG5eQP8TW+WUGAhdXZVuVMfFXe+evXjIQ7WGvx11YLNy7ew0hsCVqsMuLGlD5IXTtLr4XKKPPWz646bV2YQkXtg+hLR+I6xx2VQpLL/+ZALiB03w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=m6Y+K/febJzkc1kda2s2hHuhAJdPZpMT5E5rLKPn/Sw=;
 b=vDqR2ZO44l+6V48L33dJL4RHAmUbLi+a0Vh6bArCgploLmfrnyMweJrnBqsPz1dbvmv8rjar67nUQ6RnsMnRrFqWVwii4sA2XwO/kdRms7gvhB3Jc1sMw5/GNMpP0SF0WhkmXdkqsB1dXiPCglJ6kCV3dWZeYbwLB0XM482WAeNlvbwQmqyQoIBUdPKbK/FL+6XAu5flQ2diYLYZH2ggTgNkQh17UC6o82JPxLHJg2M3Q0gc9apKiHoqFd76fimJkyHW8B1T7CjDXskor8O2C1SC3ifXmz56ItJUu2EEwW38/jvCN85+T1S1fsIT4LQHD2dc1HmxQq/buT4xXYJtYg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=m6Y+K/febJzkc1kda2s2hHuhAJdPZpMT5E5rLKPn/Sw=;
 b=mH7MxEwGBLuOomyQK7NrSjrORQ+K5eafYntNRbCsaQ1wwSFyCYwyjH1p0i+dCn0s3yUdpqi1QRFUqwO1xxhAQojpsSu8wOs0iFtILlwVGMvf/QB74N7Mp3dzb3Y0B9k8m+hEJLx6uu2SvInpPv4ljAUFutxsLzuLcJT0i1OqMpU=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from CY5PR12MB6252.namprd12.prod.outlook.com (2603:10b6:930:20::17)
 by BL1PR12MB5780.namprd12.prod.outlook.com (2603:10b6:208:393::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.18; Tue, 15 Dec
 2026 12:01:09 +0000
Received: from CY5PR12MB6252.namprd12.prod.outlook.com
 ([fe80::ab00:d77:6014:64a2]) by CY5PR12MB6252.namprd12.prod.outlook.com
 ([fe80::ab00:d77:6014:64a2%5]) with mapi id 15.21.0709.015; Tue, 15 Dec 2026
 12:01:09 +0000
Message-ID: <52428f96-d02f-4a78-8ff9-0d6217e55ea8@amd.com>
Date: Tue, 15 Dec 2026 17:29:38 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 RESEND] ASoC: amd: yc: free the parent IRQ before
 removing children
To: Lingfei Cheng <chenglingfei@foxmail.com>,
 Venkata Prasad Potturu <venkataprasad.potturu@amd.com>,
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
 Takashi Iwai <tiwai@suse.com>, Jaroslav Kysela <perex@perex.cz>
Cc: linux-sound@vger.kernel.org, Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>,
 stable@vger.kernel.org
References: <tencent_C609B6078F489CCC0F13E435189C8E89A806@qq.com>
Content-Language: en-US
From: "Mukunda,Vijendar" <vijendar.mukunda@amd.com>
In-Reply-To: <tencent_C609B6078F489CCC0F13E435189C8E89A806@qq.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: PN3PR01CA0082.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:c01:9a::17) To CY5PR12MB6252.namprd12.prod.outlook.com
 (2603:10b6:930:20::17)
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
X-MS-TrafficTypeDiagnostic: CY5PR12MB6252:EE_|BL1PR12MB5780:EE_
X-MS-Office365-Filtering-Correlation-Id: e3e12caf-d3a0-494c-85d0-08df5aa31b0d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|366016|1800799024|376014|18002099003|22082099003|10067099003|261009223027099003|260925022911599003|260925021911599003|260925021311599003|261021123027099003|261021121427099003|261102123227099003|261022075727099003|261026140227099003|261028144727099003|261026121527099003|261022105027099003|6133799003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	lIt2r/oq6ozVY+poz/Ja6pusW+xvXYE1R/6142fx2xFyZrwZqpTpuEzAb2qR3oK2W/r85sWVtNgM4w3uxr3FmTWBwxGm/wuVdEVxBMGlhdxLnWWajTlmsDSe19IkyGx7io83gjLDNj9fVkHaFqwzi7dx5r4uSkNpFqWI5/LnC63UX+yMOUTroMYmY9kFkH7GBiciD7OI1QONteCpnMlWBlNgYXPYMv927ROjHaQ+a/Dc9nldjB9lPCyBdEAjWYJk5bzmZe4P6rzUdkm211fOsMt+72ywEURCn1jxp1evNGEAoNpsazlDwJ82U94X3JmnRmCFeSNYKoGcr776IkiA7BGLJDJ3LEqOJ7xjYjkGM5bKaVk9kIIBN1584ocnDOd/xArt2ei4kW0YlQdg6/owB4LHDocDNPyYAFLsJB6u0r7AeNRQIQCFuNqASkM5PyDGKc3pD5iKFns/S+ASRfDcQlHUcqbUpr6GX6wHicu9zLOHVd1ubB1IssAAJa9HhdIbxwUDb5vYUR3YeRx6H9Yw09C5ycumifyiO0yxRmtNtDp3tXwrXNlUYJTZjk+P0B7RoAbK9ir3xF+QN57FQa9WBw8R+W0DO+g0Phyj8oA/n8cgtCSZBfB6uMrdYJNzptMW
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CY5PR12MB6252.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(18002099003)(22082099003)(10067099003)(261009223027099003)(260925022911599003)(260925021911599003)(260925021311599003)(261021123027099003)(261021121427099003)(261102123227099003)(261022075727099003)(261026140227099003)(261028144727099003)(261026121527099003)(261022105027099003)(6133799003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?YzNtM0tYclBnbmtna2xsYzBpYmpwTlZoM0ZmWElSaXlZTWwwcm1Pb3AwSmo2?=
 =?utf-8?B?V3lWUjg3SVp6aUg2N245L3N0YktOL2hneUwraFVOQzB2RFlkMXZibEI2N1BX?=
 =?utf-8?B?OTZuOWd0K1VRc20rRnlrTU85KzMwbTNHUXpXdENkeW9RaE5zZHFMamxEZjlE?=
 =?utf-8?B?c0c5UW45RzRuT1dBZTFJRXc2UnhLRkdhTE9QNEtRV0tvczc5elRha016Y1R3?=
 =?utf-8?B?c3Q2K0UrcWY5MEVyNFZrWm5NVXBDM0g2VTBoYXpJWktLalpQL3NTK1cyK0xk?=
 =?utf-8?B?dzBnSU90cHllZEZLc3NSMVJCQ3MwcVdvaXcwUG9KU3A2UERhY0s2NFl4VlAv?=
 =?utf-8?B?UFJ5ZHhyNVlaUy9RRG8rbDJWN1VwS3JKMGh3cEtYRllMSVZNN2kwaGVXOCtR?=
 =?utf-8?B?UFIwTEZJa1ZVdFRWQXRDcU1CMElLZVFFN0xnbmVOSE1BZkdNVCs5Y2dVUW40?=
 =?utf-8?B?S0J4Ymh5cU85VGVXcVk2T1JKOGRvWnUydVNmNFNEd05vVnFrZHhzNUNmaklK?=
 =?utf-8?B?eHkxRTNGWGFsbXVjVTNSNmJKSTI4Tk02U1V1SHpsVkJNcUhzMjNjdk1KdWd6?=
 =?utf-8?B?c0pxRkNrU01teTljM0F5UzlXVXp4SG5RSGRvSTBMRVVRamJpNTdIb1BaWmhX?=
 =?utf-8?B?VVhDZlBXbmpaNVBPZmZYNUl0V2x0NWdKWGQ4Y3pLaG43VExhRUVhOThQU1d3?=
 =?utf-8?B?dmx2NkZWTW93YTdGalpDQi9UdndYUjJYQy9zQ2Fna1V3L2UzM0pOS0RLeU5S?=
 =?utf-8?B?VHVDanNlWHNEQ29SdU9hYXBiUFBPZkJXSUFzaDNTQ29pejVLVTdNaUFsdFNy?=
 =?utf-8?B?VmsvdE5PQlJmZXA2UjdRS2FvN0xTeHpVMUlYTzhINnRycGJVNG1jMFg1WXBi?=
 =?utf-8?B?YUNaMWZuQlVUR3dCSjNVTk1STHZUa0RhaVB3ZWUvc1dHS1FkVFJmNVpDZG9w?=
 =?utf-8?B?ZjVaWkVBVzJRTGI0bDdiWUpQQ3ViYmNpaXIrSzFydC9JV2FGc0tGUFJiQnJu?=
 =?utf-8?B?VHZNRmFoZW11WUt2dW1sRnZ2WnlieWJza0FKZ3RtN29XNGZZU3NEZ1Z0VFdy?=
 =?utf-8?B?NVZMRzErRE9pMzNyODRHWHM5b3RnOVFZak44VzhjVXBlZTdFcGVMLzNUY3Aw?=
 =?utf-8?B?TnRLeHR3SUl2U2EwSEJIK1VqM0FoV3VEMlNWRFNWbUVqdis3a2xVRkxaZUc4?=
 =?utf-8?B?WXJ1VHVRQXc0L1ZURG5SQ1R1MkNoWXUrU2hJZHVQaHpJVUZVNTBva0REdktz?=
 =?utf-8?B?MkFGQTJ6cERveG50czRxbHFZQ0RXSUdiTG5QNzMwWUhpbW4wUUlxRnJSemFN?=
 =?utf-8?B?WTVCV0Uvc2RpVlhzdFhuVm5zNWhqNFJlZ1VITjRNc1RlamRETlM4OW4wNTJp?=
 =?utf-8?B?RjlTblovdmFOOFgvanRLMm43ZmJzb3NQakxEbkZnOWZYTmRqaEVxaWovQW9F?=
 =?utf-8?B?cVpMUzlrNlc3eDU3dHlBbTZUcSt5bDQ1cURVZ2pyTUt0MVVZSk52RWx2aU5U?=
 =?utf-8?B?Y25hWHN3VlpnMVRTRXFIbW9DQUprclJWc2NBY0pxUjZra3BUaGdEUHFwb3ZQ?=
 =?utf-8?B?KzFKUVRocXZwbGZaNkxBM0lnenZIM00zaW9nVzQ5NmZIWU05M2RtRWpPbVkz?=
 =?utf-8?B?WmRCUkRXK2V1amphMkRBcXNSZnV3MHVLdTJ6VU1MNVFMelZSSFdzQml6bG5J?=
 =?utf-8?B?WXM2eGtHaUNuSlkyOXlacVZ3Sm1wSUcySkkwR0NLTU9kVmtMdTdjOSsvWnZC?=
 =?utf-8?B?UVErcHlMYlNKSWhpcTJwM0JSTjlVam5VWW40SzBHdVp2QTdvemhKNmxuakk0?=
 =?utf-8?B?bWxRcGtTTHdVeFgxVEVwY0tudG5uRng1clNKd0dWNFVjZkphRjVEMkdpOUtG?=
 =?utf-8?B?Zy9KbzJ3Skc3VTYzTno0d1lzVFZQQXpWK1djYlVQNUlFeGFVSHoxckJkV0tu?=
 =?utf-8?B?Si9uOGNlbHJGWUFkNGcxOFJVVkovRWl3eXp6RmF3cW5wbG9Samw1UU15OWVZ?=
 =?utf-8?B?Sk9UN0dnSFc2ZFhreFlGSmVyMEs2aTdEbjlEcFZxQ08zaUpIdGxjZzZ3aVZ1?=
 =?utf-8?B?dm5FS0FLcXlZK21EOXB5L082cXFGc0s5a3dzZjI1Z2hzUTMzcE9TQ2ExMWZQ?=
 =?utf-8?B?UEc1dzkrb3VacmJkNnNoOTFaQTVVY0NONEdMcmZPdFJJVHVqVWswQ29vVUxk?=
 =?utf-8?B?WjlYMnp0UXord09nMldCVkdkUmZjSTJVZTBnaGs1emp1UVRlOXFHdjRUTmw1?=
 =?utf-8?B?bjNJR1lxdUxyZCs4NlQ4K0VkUkI0SC9sN1ZlVUFnNXYwSE05VXBBeFFpaThr?=
 =?utf-8?B?MUJJTWZhVy9iWFZRY1VFbzZSSGlhN3k5b21LbGZyVWpVL2lCMEFsUT09?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e3e12caf-d3a0-494c-85d0-08df5aa31b0d
X-MS-Exchange-CrossTenant-AuthSource: CY5PR12MB6252.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 12:01:09.3663
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: QkGmr7rxsquLJ7eZiup+PjwSUDavBGibaXkS+Z6KKAAdMeYfRTJKXoZub0qbPn6DHo/fEAiysGHmZBoh/hvAeg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL1PR12MB5780



On 12/15/26 16:56, Lingfei Cheng wrote:
> [Some people who received this message don't often get email from chenglingfei@foxmail.com. Learn why this is important at https://aka.ms/LearnAboutSenderIdentification ]
>
> snd_acp6x_remove() unregisters the PDM child devices before
> acp6x_deinit() disables the interrupt sources, and the managed IRQ is
> released only later by devres_release_all(). An IRQ in that window
> reaches acp6x_irq_handler(), which reads the child drvdata through
> adata->pdev[0] as the teardown frees the data and clears the drvdata.
platform_device_unregister() is synchronous: it runs the child driver's
remove callback to completion before returning.  The child remove stops
all PCM streams and tears down DMA, so by the time control returns to
snd_acp6x_remove() there is no active DMA and no interrupt source that
can fire.  The window described above requires an interrupt to arrive
while the child driver is mid-teardown, which cannot happen once DMA is
idle.
>
> Request the IRQ with request_irq() instead of devm_request_irq() and
> release it with free_irq() in remove before unregistering the children.
> acp6x_disable_interrupts() turns the enables off before clearing the
> status and reads the status back, so the posted writes have reached the
> device when free_irq() detaches the handler. Clearing the status after
> the enables are off removes any PDM bit latched while the DMA was still
> active, and free_irq() waits for in-flight handlers, so the teardown
> cannot race with a handler. acp6x_deinit() only polls MMIO and does not
> need the IRQ.
The original devm_request_irq() path is already safe. snd_acp6x_remove()
calls platform_device_unregister() (DMA stopped) then acp6x_deinit()
(hardware interrupts disabled) before returning. By the time devres
releases the IRQ after remove() returns, the hardware is gated and no
interrupt can fire.  The switch to request_irq and the register reordering
and readback in acp6x_disable_interrupts() are all unnecessary. The
original code is correct as-is; this patch can be dropped.
>
> Fixes: cc0deaa2dc7300bb33e44e52cde0b6947a5d3a5d ("ASoC: amd: add acp6x irq handler")
> Cc: stable@vger.kernel.org
> Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> Signed-off-by: Lingfei Cheng <chenglingfei@foxmail.com>
> ---
>   sound/soc/amd/yc/pci-acp6x.c | 11 +++++++----
>   1 file changed, 7 insertions(+), 4 deletions(-)
>
> Changes in v2
> - Use request_irq() and free_irq(), as suggested by Mark Brown.
> - Mask interrupt sources before clearing the status and read back
>    the status register to flush posted MMIO writes.
>
> v1: https://lore.kernel.org/r/tencent_15CFB0B379B2E20A7EE02059C19874024409@qq.com
>
> diff --git a/sound/soc/amd/yc/pci-acp6x.c b/sound/soc/amd/yc/pci-acp6x.c
> index baf2bae..59b81ad 100644
> --- a/sound/soc/amd/yc/pci-acp6x.c
> +++ b/sound/soc/amd/yc/pci-acp6x.c
> @@ -76,10 +76,11 @@ static void acp6x_enable_interrupts(void __iomem *acp_base)
>
>   static void acp6x_disable_interrupts(void __iomem *acp_base)
>   {
> +       acp6x_writel(0x00, acp_base + ACP_EXTERNAL_INTR_ENB);
> +       acp6x_writel(0x00, acp_base + ACP_EXTERNAL_INTR_CNTL);
>          acp6x_writel(ACP_EXT_INTR_STAT_CLEAR_MASK, acp_base +
>                       ACP_EXTERNAL_INTR_STAT);
> -       acp6x_writel(0x00, acp_base + ACP_EXTERNAL_INTR_CNTL);
> -       acp6x_writel(0x00, acp_base + ACP_EXTERNAL_INTR_ENB);
> +       acp6x_readl(acp_base + ACP_EXTERNAL_INTR_STAT);
>   }
>
>   static int acp6x_init(void __iomem *acp_base)
> @@ -260,8 +261,8 @@ static int snd_acp6x_probe(struct pci_dev *pci,
>                  }
>                  break;
>          }
> -       ret = devm_request_irq(&pci->dev, pci->irq, acp6x_irq_handler,
> -                              irqflags, "ACP_PCI_IRQ", adata);
> +       ret = request_irq(pci->irq, acp6x_irq_handler, irqflags,
> +                         "ACP_PCI_IRQ", adata);
>          if (ret) {
>                  dev_err(&pci->dev, "ACP PCI IRQ request failed\n");
>                  goto unregister_devs;
> @@ -355,6 +356,8 @@ static void snd_acp6x_remove(struct pci_dev *pci)
>          int ret, index;
>
>          adata = pci_get_drvdata(pci);
> +       acp6x_disable_interrupts(adata->acp6x_base);
> +       free_irq(pci->irq, adata);
>          if (adata->acp6x_audio_mode == ACP6x_PDM_MODE) {
>                  for (index = 0; index < ACP6x_DEVS; index++)
>                          platform_device_unregister(adata->pdev[index]);

