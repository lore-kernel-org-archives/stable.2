Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.198.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796118166;
	b=zhf/Uz0noKNqU66MOAeBdOn7eSdAc2KsU8YV1fW2ggnRhQLvJSqyyzQaWrywniBxucvg
	 0qAii7APsEt4oIvlS9ujjakpctqsMFcyMzE6xH2KmR6JtJ3pvnfBGk7xsMoBGW4fXCezo
	 MRk03jFdjwFnWMxSrD4LjiduherbFvLgOeXdHdK2hcFtXyYUocIyxoq7z08ijp+7hXoYL
	 oBu/G+VcVZdXuQTDFl1oOM02rIh+AzNDpm2jkkyLZc+jT9aCLs1uXkZFSWJwZXhf3PxrC
	 t0fOW7tQJ0BqBUN3qJuoi0N9LVu/jHekYg9Ew726uPnc6gJ4i/LBJYZe7bqBN+qNkSA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796118166;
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
	bh=K4KeIy/RV3zMIMQSh7W4vXyZ2uEoKWGk98UkP+pD7xE=;
	b=a0mx/zTQ+o+etTWn+uJq6tkKZc5mKd92gkkAOLlOpnvwFir0YHggEokOdWBDYrDP1Xhn
	 wZ6t4EOossKwX2rk9ohMGzB2MKgQCl008kIj2YsJGFvlNkUFQY1pf1PWF4nfetmNj0Des
	 2Lxpekk298IJbIhKTXyt9p4P9AqgLpaSQKx5B6eP0XcVRa1E886RlJo0GyaLYoyBHKaYc
	 JFmhhUpzjD5rEdTuwNBbRqm7uIpGnewKKFLSjSRTe7kwF4Iw9p95hfI2+Ze0Qm4GyxBs2
	 +JUzqsiR2XqAo+UvUm32OEghW1mLDvi1+Fcu2J658UncjMmaoS2eG/Vtx+mQ+Gbyz4g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Gn+THvHV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.198.13
Received: from CY7PR03CU001.outbound.protection.outlook.com (mail-westcentralusazon11010013.outbound.protection.outlook.com [40.93.198.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 641B4606A320;
	Tue,  1 Dec 2026 09:42:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 641B4606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=Gn+THvHV
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=g1ZAqf9sBDAOtvDCkDjMNPjk5nu5fpQMVqGK0evHY+JC90/gQu2lLjKVbe7qAqo8xEVN5u6/bVv6PDAzVoxBUddg96Z2YbLssedQVN5Zr4Cg2yZ3rNiXW8m8sAGNh9TfvgyJu0aCBzLa4GR4BynSGJKcxaRf3NJhr0UUdL/n/nBDGuTSlckieCNjo9IfqVd6AaWmq0bBv2aUWn437nf3T0fbl7eTgOgdeZYICDfF3zYsAN3fh1Iw1G0h+QEFQWJEKLEUafiWzsn/+Nbc29XODYWhfjQVT2Jmj8bJWVHWtpqGy9510zaNCseiLY02WEpgZGF/q0TOFpaldx6JzlB64A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=K4KeIy/RV3zMIMQSh7W4vXyZ2uEoKWGk98UkP+pD7xE=;
 b=X0pt4FwHelWyuNaeG3MpurnSwoiiFQSStXx/07i+b0C5wtsxNFwV2QWfbMEWfk38lY/CjBEvHsF95kDokd+4/Ze1mcZC3LYIE95zIFaFr2gOBFWYaKMF0tj8Xp0hzD2pGGHXtgwlG4VCeoBU39nNdSjMmRhV7PifHxIlp6NlLrRuz0aeYT3tguEpCAtyJb/u4nCGfiwIKJfQjnzvzWiVyhf9dF1cNsYKnehdew6P4CUd3rvgk19u1RFGQKcZhIBGUB7AYhAs1Gs33t3E+7BOJ5ww/lYYncvRTKc+qLx9BT/CTIWVjXUJvYWHYRB2yamgYaD1Pq/NhJupoVBZfJat9w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=K4KeIy/RV3zMIMQSh7W4vXyZ2uEoKWGk98UkP+pD7xE=;
 b=Gn+THvHVWuzh+ciN0r5T8CoUGcaq0y0OoA4FinHBMJVCxTuCSbGHlbvR0sAzofKVVKte60/FEVKuKlpTQ2XQa/jLUW15CF6WH4ZkujXnIkagFa48wiwX3H6bLWQ1LK/GNYzqq5U2N3kFrcx76Yxd1CrVOPzL+OEo6OKtvbAa67Q=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from IA4PR12MB663679.namprd12.prod.outlook.com
 (2603:10b6:207:12d::18) by SJ2PR12MB8977.namprd12.prod.outlook.com
 (2603:10b6:a03:539::20) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Tue, 1 Dec
 2026 09:42:42 +0000
Received: from IA4PR12MB663679.namprd12.prod.outlook.com
 ([fe80::ef2:e849:3d0c:c6af]) by IA4PR12MB663679.namprd12.prod.outlook.com
 ([fe80::ef2:e849:3d0c:c6af%5]) with mapi id 15.21.0662.012; Tue, 1 Dec 2026
 09:42:42 +0000
Message-ID: <ce20dc16-edfd-41fb-9c16-516bfb3ca2a5@amd.com>
Date: Tue, 1 Dec 2026 17:42:36 +0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] media: amd: isp4: keep the subdev format when a stream
 stops
To: mateoamadoares@gmail.com, Nirujogi Pratap <pratap.nirujogi@amd.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Sakari Ailus <sakari.ailus@linux.intel.com>,
 Sultan Alsawaf <sultan@kerneltoast.com>,
 Mario Limonciello <superm1@kernel.org>, linux-media@vger.kernel.org,
 stable@vger.kernel.org, "Chan, Benjamin (Koon Pan)" <Benjamin.Chan@amd.com>,
 "Li, King" <King.Li@amd.com>
References: <20261201-isp4-start-stream-deadlock-v2-1-7e654e81e243@gmail.com>
Content-Language: en-US
From: Bin Du <Bin.Du@amd.com>
In-Reply-To: <20261201-isp4-start-stream-deadlock-v2-1-7e654e81e243@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: TPYP295CA0006.TWNP295.PROD.OUTLOOK.COM
 (2603:1096:7d0:9::16) To IA4PR12MB663679.namprd12.prod.outlook.com
 (2603:10b6:207:12d::18)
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
X-MS-TrafficTypeDiagnostic: IA4PR12MB663679:EE_|SJ2PR12MB8977:EE_
X-MS-Office365-Filtering-Correlation-Id: 5a0a648e-77ab-47d0-c4f6-08df4f8f7219
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|56012099006|10067099003|261021121427099003|261028144727099003|261102123227099003|261026140227099003|261026121527099003|261022075727099003|261022105027099003|261021123027099003|261009223027099003|18002099003|22082099003|11063799006|6133799003|13003099007|3023799007;
X-Microsoft-Antispam-Message-Info:
	crcgr8lN3Stcdw21Olpj0m+IqnIUuU9rJcYhK9Y7iXwGPJaONND1EReIYpc9dJbvnHSM5kuj7EFyYxGLS7I+AcGgTcB+avI1je8UjqdB0W5YpoWXWtFm/7LbHIfECXuHeif/OVOBKeKXJ49K1xKZ5Hx6cc+JMPGt0uVvhL0sFs+zOmkg82DXeXLDefVg/Ooc8rLNKTHj+XgMnIYCLVrQK3SsZhrBmq/jz+PmCtna3IzGsnqpAmsyUUUrMC3LSUonLFj9Nq5lxkSutS13SP8p2YMGNUKkF/gSRJqKJTXIYr0xec6SzYu/eH/XdJ6BtpwOjqmWa1f6JApqMMAFqkNjyx96Mf7NZE+aj1q6FXXrBpPjcQzcOtVdrprY/Jz3qZnuwC7ndmRhUYno0zGg4uZsxJR9QZl2ltWPr2mN+NlKIBeOmomc3g7W+5ybggWxnfIv1aC4VfMws2mHhjsE9qZEJKj4pJgGAM1qcaOeZWoAIpYqfMFTHLx0jGLsLGaGX3Sr0qGCTIf2hBOBteOJMUD1QVP2ySKaczVrFsv5oJCA7MSA+o4f2R+0Fa/lp9h2hmEXRhWYJ/tDP/WHH5hz5xpFZVIzv2ia66vtVlmGt8iFHaLRYKwBBMdA1rm3kb+3gHBl
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA4PR12MB663679.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(56012099006)(10067099003)(261021121427099003)(261028144727099003)(261102123227099003)(261026140227099003)(261026121527099003)(261022075727099003)(261022105027099003)(261021123027099003)(261009223027099003)(18002099003)(22082099003)(11063799006)(6133799003)(13003099007)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?MEhGMjVaMGpZNWJUZGNEWDIwOVd4N28yM1pCclh2V0JjU2c0SXdNL2FOeEtN?=
 =?utf-8?B?RTUwMnovOFZrVTNMMDV3Q0UyKzV0bDZaYWhQQnJCMXFtVkJ6c2lWa1dqL2wr?=
 =?utf-8?B?K2dFM0dOTTNSVWhoamZHOUthbk13SHUwMWxCakVsc1NCbTltRkhMTXd4dmli?=
 =?utf-8?B?bnJxSGFxTGlpNG9pZkliVzNQbG9hYU1icGFiL2VITjBnMzU5STU4dnZxekNJ?=
 =?utf-8?B?TUlkVVlpSk9Ld0tOUWd1UWNTQU44cGh3KzZNOWhUcTBxRWFJZzZCbWkycjNo?=
 =?utf-8?B?RXFwYWZ0c1hSdVBkd29nN0o1anp3QkV4UWFJUVVhajRQeXhsZHVpWjdDWkd4?=
 =?utf-8?B?ZTRKMThESW0rVnY0MU1NZEZia2l1UHkrTnNsbkU4ay9YYnRNUVFac2I0MWwx?=
 =?utf-8?B?MWYxQmVPVFpxbm9YT2djWGVOMHY2YUJlTXRIZXpibFJjZFBRR1kyeWhXblNt?=
 =?utf-8?B?U3Q5Z2t4TEFmZWRndGRISy9wNDJYZHN5b0RvUUFQYkRtZEs5bWJsZ2NNY2FT?=
 =?utf-8?B?MHZMU2dISHp6eG85M2ZDMlpQYW5xTzFYeEFjNkV4dHhvK0ZjRU1nWUt3dUtG?=
 =?utf-8?B?NGlKU1Mza3hRRklFRmVPc05Bd3I4RVpFYWlpMnB2UHRKeWlyaVNOV1ZtOE1U?=
 =?utf-8?B?VjJHR1B1aGliWFFRcUNBTUdxVVFraFgyOVJuNVVXMUJKY2pZQ25rdVRxZ0Nl?=
 =?utf-8?B?MGJIZ3lKVUl0aGF2UUpUWmZhVmh6c0hMcjQzYSsvd2ppMTEwdWlaWnc5Tno3?=
 =?utf-8?B?dzIyQ3BBclpyR2FoS1BMTzg3MXNub2NhU1loQTd0Um5iU21Pd2NwMzJXaGpW?=
 =?utf-8?B?ZWR0NUN1NmVPWDR1UmJWTkZKS1lPbnVrUkd6WXREUXVieGdXdkpnUU9NNUVi?=
 =?utf-8?B?bWorMGdoRmRhTGJtRUJ3NDU4SHhIWFFCK05NMXNYUU5nQTBselRiQi9LVkx1?=
 =?utf-8?B?T0J1WHVDMzVRMFVwTy9pWU0xK3VRdGRaVzBJcVBWSUtWQU4ya1psMi9IQzZJ?=
 =?utf-8?B?aERRdjN6K3gxMmVpT3ZOZjR6MFljOTFiTFdhQm4yOFFJakZ3WWNZT1FsajZJ?=
 =?utf-8?B?b1EydmdzaGZjS0Y3RHRGK3dacHB3aW0rM3hSY05jMmJOY004RXV2R3NrVmZB?=
 =?utf-8?B?TjBRSWZOa1B6NEc0WG83Q29HQzdXRWRFbU4wYWtMMnlUS2UzNHdtaE95YTN1?=
 =?utf-8?B?MGpmaHpBK0s5NENnaDBvaUVrWXRmNXhFZ2JVVENSeThKaXRHWFFweUdiQWJ1?=
 =?utf-8?B?M016UVRqeS84dEk0djFML2JIcW94ZDR1L25hSXVwOUp0bnpONUdSY0t2dDBQ?=
 =?utf-8?B?UXZKcUtCTkxRYXM3T01sVUwxeG9hVy9rWEpvYTEya0pvcjA4ZFJvMlRFTmlV?=
 =?utf-8?B?dFIrWENoVCtDdU1vUHg2WG8rdnZ2clhGZVFsTUhkckV0QitWa2JwS0w5cWRP?=
 =?utf-8?B?QnBKTkxkc240SjZGM2xQTmUrajBvU1o4ZkdlSDB6SHJvVzljWjdmV3ZVS3JK?=
 =?utf-8?B?ZWJCdTJXeXorWnBSTVkraTl4eFMzSmoycHJza0FiNHBYN0VOWDAxSnpSeU1R?=
 =?utf-8?B?SWF0N2ZYN3E1a0xEbVNKZmNJY2RMd1g2dGZvczBqVXBlZ0tBaWQvdW4xajhj?=
 =?utf-8?B?OU5UVU9IbGRSSUkrdHhpMDdSVUMvNFdkRUtHTlBVMUY0cmo2RFlEWEVaZ3gz?=
 =?utf-8?B?WnZBNUdZMkFGRVlNMmpCWXpOVHloSzIvTGxtY3Ezd1Qvc08xQ2hiVEdwL2Jl?=
 =?utf-8?B?ZktBM0FjVzJnZlFtUkZuZnptRWx4K01zai92eGhwakxvZTE5dnhPVFUrMnpE?=
 =?utf-8?B?c1hFdkgyaVFJdk1vTFpZQ0xZMy9iWHpPVG1jQldVZVBLTTd1Z1lITVFoOHVi?=
 =?utf-8?B?aVVaV1pFTkxvRnFBNmRqNUh5bWNsTUNJNWtiU1o1cDdudkZuUmlkTko2bW9u?=
 =?utf-8?B?ak1YRUNzc3RjSlg1Rmg5Y1FGN3pzdGpFaDg4V2U5WmZlT0srZGZoSDhVWDNn?=
 =?utf-8?B?dnpRNEtlT1NvUXltT0Z4OG15VDA5dEwyZXZUSjh6Q0xKMUx0YWlyc01tbmNm?=
 =?utf-8?B?TzNHSnJhMVBBODN6a25IdXV0b1ZPZjFhUDBJQXRyZlpXRWFieHlIa3RCV0RX?=
 =?utf-8?B?Ym0xVGk2YWd1MVNjTmlhWnNEbVBLZVNUWGJlMHI1KzhvYit6ZFdPOWppOGNO?=
 =?utf-8?B?UVlHQ0tEVHJoaG1ORzFWWm51T0QycUV0Ykc3Qi9wYkJvQ00ya2NqRlI2WE9M?=
 =?utf-8?B?WnRQSFZvSnBUMEFwL2JjSzd3WDRoQ0tFSkpZeDJPd280NWxibGFKcDNpeW15?=
 =?utf-8?Q?mTp75yWYwYEjLEhAli?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5a0a648e-77ab-47d0-c4f6-08df4f8f7219
X-MS-Exchange-CrossTenant-AuthSource: IA4PR12MB663679.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 09:42:42.5683
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: A1Vcm0TQ6WsHw1vgfBcu01a97vegBshGQMLeWnqH0glFdrUWO3SGtvmDCqqsva7s
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR12MB8977



On 12/1/2026 4:26 PM, Mateo Amado Ares via B4 Relay wrote:
> 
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
> ---
> Sultan, if you already have a fix for this, I'm happy to drop mine.
> 
> Tested on an HP ZBook Ultra G1a with v7.3.6 plus Caspar's deadlock fix:
> STREAMOFF/STREAMON without S_FMT now streams frames instead of failing.
> 
> Changes in v2:
> - Drop patch 1, a duplicate of Caspar's fix [1].
> - Keep the format on stream stop instead of setting it on every start
>   (Bin).
> - Link to v1: https://lore.kernel.org/r/20261130-isp4-start-stream-deadlock-v1-0-9bf5a6647ef9@gmail.com
> 
> [1] https://lore.kernel.org/all/20261028-isp4-start-stream-deadlock-v1-1-babd80273148@proton.me/
> ---
>  drivers/media/platform/amd/isp4/isp4_subdev.c | 9 ---------
>  1 file changed, 9 deletions(-)
> 
> diff --git a/drivers/media/platform/amd/isp4/isp4_subdev.c b/drivers/media/platform/amd/isp4/isp4_subdev.c
> index a108d90ac..5b63909d3 100644
> --- a/drivers/media/platform/amd/isp4/isp4_subdev.c
> +++ b/drivers/media/platform/amd/isp4/isp4_subdev.c
> @@ -354,15 +354,6 @@ static void isp4sd_uninit_stream(struct isp4_subdev *isp_subdev,
>         struct isp4sd_sensor_info *sensor_info = &isp_subdev->sensor_info;
>         struct isp4sd_output_info *output_info = &sensor_info->output_info;
>         struct isp4_interface *ispif = &isp_subdev->ispif;
> -       struct v4l2_mbus_framefmt *format;
> -
> -       format = v4l2_subdev_state_get_format(state, pad, 0);
> -       if (!format) {
> -               dev_err(isp_subdev->dev, "fail to get v4l2 format\n");
> -       } else {
> -               memset(format, 0, sizeof(*format));
> -               format->code = MEDIA_BUS_FMT_YUYV8_1_5X8;
> -       }
> 

state and pad are now unused in isp4sd_uninit_stream(). Please remove
both parameters and update the call site accordingly.

This cleanup overlaps with Caspar's deadlock fix:
https://lore.kernel.org/all/20261028-isp4-start-stream-deadlock-v1-1-babd80273148@proton.me/

Could you base the revised patch on it to avoid the patch-context
conflict?

>         isp4if_clear_bufq(ispif);
>         isp4if_clear_cmdq(ispif);
> 
> ---
> base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
> change-id: 20261130-isp4-start-stream-deadlock-08e421deb181
> 
> Best regards,
> --
> Mateo Amado Ares <mateoamadoares@gmail.com>

Regards,
Bin

