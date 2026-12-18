Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.3
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797599167;
	b=jRal20OvwQCSTSQNM8mS86o5aDsUGGOU3sxg+2m/GyCQjdG0FoJFTuw4NjUQLEJZ0NqS
	 mml+P4HPlw8oR0UDhp8dCcjM3oQEyTd76fdZygsunM75rNDwPtY1BULQqELaUz4JYrkS7
	 ll3x5JpvkWclF0W74u28xqR8f2ikEpJisrBGf2ZnHRGPcCwXQkwVXo66w1zT3PWoV9/8v
	 xxvD1EbSuANEI4RfzPHFvya5oJ/rOIp8gptHEi8DHXRrf93dWkopHNVFJMHE7MFfA7Cqd
	 HM+8sylfAK32DGDJyIKl5Rovs2x+aPvs0Y82PEdf6IMt/KA0mfwwlWsfF8ZCbrBGIiQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797599167;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-LD-Processed:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=d6/n31/kvCs1wsHwFFGtq3mGkWbQ81nIVclYdN6HvvY=;
	b=xZ2nPTQ8GIEN18CXSFyUhtw0XFZ7W2f7GKc+3+XM6yyil10vb/ogn7uYDzH17IzqAz7g
	 ZnCq+O97tDoAkUrFIEVlz5XqnUeElZDpockWQ1WTGwNB5Z5Th769oDVAl4ZHjiQgyR9Cx
	 FQHnsn79uq4imtkiR/TGJqq8/t65PMKhuq0f8Kk1qB38N7oUaJkrpHm0HlaZxPUNIJQSO
	 3lJ+2/lnD0Jc8bhz+HlosbJp+KQvXCkvEn0TbJNjp6FfpSE/NJRI5CfyhOLCodN1tIju6
	 b6R2xrpcsmDlI6gG16vFtezO6t9dEfb7f+WYphkcyDI1x3prU9/OSRwQr97eRXckWmQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=vQ6dXzBS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.195.3
Received: from SN4PR2101CU001.outbound.protection.outlook.com (mail-southcentralusazon11012003.outbound.protection.outlook.com [40.93.195.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4937F606A6A0;
	Fri, 18 Dec 2026 13:06:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4937F606A6A0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=vQ6dXzBS
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MgqdUqxL5UtO2Bu4qPx45Su3kNGfZwIvPAhujB2vxA0u8kzaT1trR/onUR6r4TyGmbctqcFDk0Q2PUWFS78KYEQDp3dh6jNvF6DLNkSxH96wwMlkFcSFsg/BJzL3RzDjAb12/ElQqquW+X/JLX/zUPSSvysRH56OaYSbqCLf0fKyxg6n3obXYQ9L7HkQ57RC9I9+/tfMvOZ+nMr9PTVfNY359gLTwG4H/bE67kUcEiJHOw3+9In3HRxh4Qt1PHBb31A6dm3AXjFZW53cBWtCz5HKxJawoSJHJOJB30rn2CkDVpTgvqS7VWeujRUp7g+DsTk31co8UU2W4vB++xF34g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=d6/n31/kvCs1wsHwFFGtq3mGkWbQ81nIVclYdN6HvvY=;
 b=yAQqdFp9VSzrP5a8Q2iqIWciLVBWirhLw7cPolzISsRutuhrfF2y4isfDIRiJO7OZgvLQ6xW6N1/7gaOnkpnghhnp4dfg4gULP1HOnGv4n1qXansOl1muE1e4MxHx3vA1QXyhLIVvqHgQgeGzEzhjdMvwpjYHHBz4h+UiQGvBlR2BQuYOhj4NjpsdIklaUQEtAoWvz12Kg0bDTPzwAPdScbDlNJk2zV7E0rTT+K9sskrvcIduKIghuxQbzFajMpPo+StMs3xfR4WGkhUZ3BpXtn0rTjxFu+OItKGCe3n1hPe4tZuhUEBP0ZfTjbouCsChnzP49KYdcfxSg1vg6VRwg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=d6/n31/kvCs1wsHwFFGtq3mGkWbQ81nIVclYdN6HvvY=;
 b=vQ6dXzBSw9yynGw8zjoi9609rU1PdvOHKbuf5aGmdLtBYDNA9UWDiFqMTrOToCHZNMkSO9QKm+N7jrqseltkotIm5YJqjwMsSD9k8jEgazef7hxXua5clwpi1azdHNRo8JdZ5JWpaE8eU0lGnx3xwOYkH+gr6hHE9dFbaN/XCLs=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from SA1PR12MB6798.namprd12.prod.outlook.com (2603:10b6:806:25a::22)
 by IA1PR12MB6210.namprd12.prod.outlook.com (2603:10b6:208:3e6::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Fri, 18 Dec
 2026 13:06:00 +0000
Received: from SA1PR12MB6798.namprd12.prod.outlook.com
 ([fe80::e317:e4a3:6ae9:8c54]) by SA1PR12MB6798.namprd12.prod.outlook.com
 ([fe80::e317:e4a3:6ae9:8c54%6]) with mapi id 15.21.0709.014; Fri, 18 Dec 2026
 13:05:59 +0000
Message-ID: <5535c83c-6db1-4b2f-bc2d-cafa2dd13ff7@amd.com>
Date: Fri, 18 Dec 2026 18:35:51 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net v2 3/3] net: xilinx: axienet: Unwind reset state on
 ndo_open failure
To: Andrew Lunn <andrew@lunn.ch>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S . Miller" <davem@davemloft.net>, Eric Dumazet
 <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>,
 Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>,
 Michal Simek <michal.simek@amd.com>, Russell King <linux@armlinux.org.uk>,
 Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>,
 Daniel Borkmann <daniel@iogearbox.net>, netdev@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, git@amd.com, stable@vger.kernel.org
References: <20261217122704.3807004-1-suraj.gupta2@amd.com>
 <20261217122704.3807004-4-suraj.gupta2@amd.com>
 <ac8e4627-fe0b-4976-b999-6c12f8d96252@lunn.ch>
Content-Language: en-US
From: "Gupta, Suraj" <suraj.gupta2@amd.com>
In-Reply-To: <ac8e4627-fe0b-4976-b999-6c12f8d96252@lunn.ch>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5PR01CA0290.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:21b::15) To SA1PR12MB6798.namprd12.prod.outlook.com
 (2603:10b6:806:25a::22)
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
X-MS-TrafficTypeDiagnostic: SA1PR12MB6798:EE_|IA1PR12MB6210:EE_
X-MS-Office365-Filtering-Correlation-Id: 2165c819-dc95-47ef-f1b6-08df5d07a930
X-LD-Processed: 3dd8961f-e488-4e60-8e11-a82d994e183d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|7416014|23010399003|376014|56012099006|11063799006|4143699003|18002099003|22082099003|261026140227099003|261022105027099003|261028144727099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	92PO6piZVaFo1i/h4FI/1yW3YCs9jtQ25Bd+4wUwrzsOJuMHuSs/Qsvkb7vILQE/G16u8ELE2aj/GSwOx31SQhZNDR+lZNVpUPLe9P51UrxVbUOJ6kCs24/prFLWB03nxRDT7Dy8yszPAtjJz8UPnz3bLy6g1+FYpZUFVzf0TaVGAIcUVeSxpSV+Uc+/dGpLbLP0rwz0qvq0Rgx/Os+gNi1s9ATydhRUHNZBF8ynfxjn8swt7UNf2piubIGaJ/Z1GAXfUQPXrgOMHaEnKo5e/JRE+3zgwZtUHO5ZjLAWAJT6UWN7B/+VLlVc3iEALy1VFO9YqmVS5KYxJst5FLbUjQGberMYRRVZ3tAWR0Xxoa4XTOIsm8JyY5L5jhFip2H51LZhr1zxeALF3QrM7mRQSAEQKx6k+/2j6BIUGimjxcwn0vq6LDTkUoPiqbRlFW/C7XlxW9gYbb/j/3NAJ5FICkESCihRgbWQzZJuyaJd1RbyWdUhLgUGdgsjTRd8jGxewYk1O4e1nTIjx4FZLbZY0EKtkis4jSTUGSKefg/enQeBGto42w5W42zh+j8kEgxdK/gTLMKnDwvv1V1FZprNgSdZTXYTGX1ag7Ol7hE70X5Zn/R2p6GBOqCdk828qTtctYfqJgzkPuOZsEpxAQkd2h3Js1LxZxzEATUCsGcwzyo=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SA1PR12MB6798.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(7416014)(23010399003)(376014)(56012099006)(11063799006)(4143699003)(18002099003)(22082099003)(261026140227099003)(261022105027099003)(261028144727099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?TS9veWhjV3Vkd1dsekJsZ2plMzRrTDAzS04vYWhVTzR4TWpVZHAvSjlqMUhT?=
 =?utf-8?B?ZDNwQy8xdmsxWmlJSW5Zb3FZZlFUdUh3amYxWmswbjNjTVk4Q2ZzOE8vYkw1?=
 =?utf-8?B?cHlVdEM1aVpEUWVUL0dVUDdkRTdXOXFIa1NEUm9CYllIREliclVUd0pZSUQ4?=
 =?utf-8?B?enU3aDVXUEhTS016U1hzYS9oR1haa2xSNlAvT2s4VUpWdVhmL0pPb1B2bUd6?=
 =?utf-8?B?T203VXBobnN5QWttTUJFd3ZlTXVadTZJN0VQaGtNTkdCaHVRNnhlVU53ZU1h?=
 =?utf-8?B?WXh0NmlpV2pjS2REYXcrUEtZRnlSMHlEQ253ZSs3TlJPM3UwaXpubGhzejUy?=
 =?utf-8?B?a2FxTjNKcERVS0lEMjU5c3RvNEd2QlpxdkVVc2lTdkdxdlhkeVNIWmxwczlJ?=
 =?utf-8?B?a29ncnBUMzBYWlZPUWEyb1N0OWxoZGNER0g2SnBWM2I1WlRIZ3JRSFNscG0w?=
 =?utf-8?B?TFFvblh1TVhhNEhMQ1BKVXI1VXdyYUZudEtZdE5PNFdFcE85VXBoanpYcmp0?=
 =?utf-8?B?eTN1SkdOTjA2amVQazRxZ1lmdGVTcEEyRjVuNXE1RW0wbmNWb2ZjU05ickpo?=
 =?utf-8?B?UW4rN1ppSFpsa2UyV1NoZ3h1QTVHeGdBcTVCbGVVL2oxOGV4Y0dIcmtJV3lo?=
 =?utf-8?B?Nm5wUVRka05OQWpybFphMkhSU3I1bmoxRXZ6eFlWWEVCU1RZczNMcHgzRlhM?=
 =?utf-8?B?eHFCTGt0K1dtYnl0QXpnVFN0MEM4a3VvdDFSZU8rYlpVSlZxUk8yVWRCOC9s?=
 =?utf-8?B?RE5IK3E5VnRrc0Z5dDFjTU40VExNS2Mxb29DV2xTazgwMFlrZGZLZWZqRE9w?=
 =?utf-8?B?VXhZQU5sZ0F2VWp0dVduMy94TUw3L0tQRXB2N2ppS0szbWRQdEZQR1doTzVC?=
 =?utf-8?B?cGhQWlFIMlhncHpleFp1S0dTcC8yUXlxVy9EbGUyaUV2OUxoNFVPYXQ0MS9Q?=
 =?utf-8?B?WkxWSlBaVzBnMzUycC8rcTRiL1hXUVc4VHhNK3NCdGYrSFRCMEZXZlJUT2w0?=
 =?utf-8?B?UVdRbHBuVHdhY1c0czI1RmZnT0VpWkFqZ3RuUmJaSVpBSWl2RHdySERTVFV2?=
 =?utf-8?B?ZmVFZ3A0ZTJqZVJRMEdYaExjZjAxU1BNYlNBL2NPYWUzMElNV2EycVVHY2Va?=
 =?utf-8?B?MXZXdFpURXE3MW1DN2ZxZTBoSHZWZFUwNndoU3B3aGFmM2g0bm11eHU3V1R1?=
 =?utf-8?B?L2ZUZitXUFZwVzkzeSt2Sm15UFh4eHV3U0puRXBYd0hBNDNyRkJZM05RSUFV?=
 =?utf-8?B?aGVSUzMzT2xoTVk4QUhFbkprdnFacVh4Yy82MEE1ZDAwQkEyamtLUlJ5c2pJ?=
 =?utf-8?B?UDRPMG5ZMFNJTllTOTM1M2ZtV1d2WTROZHVpcVg2VmxraEU5R2pFck8ycDhG?=
 =?utf-8?B?WFgrWnF0Qy9LdXc1N2Q1ZVJ6K3g3VkZoeEcvRkpOTkZzc0NEUXZPaU1UZThi?=
 =?utf-8?B?Rnl2RlpLQ2NKelhFQjZXc0pid0M0ekZCeUxZYjk0S0lzVnR1TkMyUERYYStF?=
 =?utf-8?B?cmlJRG9kNWcyNlFaQ1RDVjRYNnViTVdKUVFNVCtETGJkTlFuS1BJaHZnYm1l?=
 =?utf-8?B?YU1OWE9YV2FELzNocDVJWlhmZUF3TlFxSVhtTTJnanc0N2pJNGV3N2ZKdmIw?=
 =?utf-8?B?eXR4bEtEdmNvT0c2cDJtM2l6OXRRL3o2OG1sbHpNV3YxUFNua0VjMWd1N2kr?=
 =?utf-8?B?ek83bndpTW1iNll0ZjhHMlJpcUIxUGRLc3R1MWNwbUtaTVpSeEE5RlZzZ09l?=
 =?utf-8?B?Z2NPeFBKZklKKytORXh0NkxLU2lBbXJ6VU9RSC9rdnFFck91YkxFZ3NkTitW?=
 =?utf-8?B?UGFEaXVycHRWOHM5a2Izb0FVWWxkSk5IWnA4TGVlSDJJVEtkR1BlMVFjWk1k?=
 =?utf-8?B?cnAxN1VJSTM5TDJ4bGdmTFh4TW15TVJlN1dTcGZuejAwZlBmUVBXTkRVM0RK?=
 =?utf-8?B?QnJCS3BjcTR4am5YYlE4bitGTCtWbjYrUGRZaWx4dlNxZDgwbS93RjdmblYy?=
 =?utf-8?B?b3pPWkZuQ01KdTBhRkozOU9UemZHanBITDZkU3NjcFcvTG8xdk1nM09CZUpy?=
 =?utf-8?B?OHdaUmtGL2ZoNmlmano4aW9yZS9DMVU2RUhTeGZxUUNKT1FaOWVjQ0hEQVVk?=
 =?utf-8?B?UXhGeDV3MVg1aGtmQTdwSUVHUWtCQm5aVVRsYUd0OWUzZFoxYUR5TkpBWlVr?=
 =?utf-8?B?ZVBpeHdENGtGQXRNRkM1WFFsK3lKamsvTENjZkNMdTVyb2JoZTlDUG51ZUR4?=
 =?utf-8?B?S0RlOVB5VTJ3MDl3ZWJETlZ2eVNHTzNFcGc5TnNmRW5HQ2NvVng2b09ieTdV?=
 =?utf-8?Q?99YvMFtgFaaRkCvnnl?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2165c819-dc95-47ef-f1b6-08df5d07a930
X-MS-Exchange-CrossTenant-AuthSource: SA1PR12MB6798.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 13:05:59.8041
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: jxKh2kqyKGx7TnJ0uhfivlyG8l66Ayl+MFXAAuj3W0BpnSEMbUdNeXzyzFLCCTlqpgkuv198VtXme/G7x2qFIg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR12MB6210



On 12/18/2026 1:31 AM, Andrew Lunn wrote:
>> +err_reset:
>> +	/* The core reset in axienet_dma_stop() re-enables the MAC TX and RX */
>> +	if (!lp->use_dmaengine) {
>> +		axienet_dma_stop(lp);
>> +		axienet_dma_bd_release(ndev);
>> +	}
>> +	axienet_setoptions(ndev, lp->options &
>> +			   ~(XAE_OPTION_TXEN | XAE_OPTION_RXEN));
>> +	axienet_iow(lp, XAE_IE_OFFSET, 0);
>>   	return ret;
> 
> I compared this to axienet_stop():
> 
> 	axienet_setoptions(ndev, lp->options &
> 			   ~(XAE_OPTION_TXEN | XAE_OPTION_RXEN));
> 
> 	if (!lp->use_dmaengine) {
> 		axienet_dma_stop(lp);
> 		cancel_work_sync(&lp->dma_err_task);
> 		free_irq(lp->tx_irq, ndev);
> 		free_irq(lp->rx_irq, ndev);
> 		axienet_dma_bd_release(ndev);
> 
> The ordering is different. Does this matter? Cleanup on error and stop
> should be similar.
> 
>      Andrew

It matters on the non-dmaengine path. axienet_dma_stop() ends with
__axienet_device_reset(), which resets the MAC as well, and PG138 gives
the transmitter and receiver enable bits a reset value of 1. v1 used the
axienet_stop() order, so the reset turned them back on; the AI review of
v1 pointed that out, and v2 disables them after the DMA stop instead.

axienet_stop() has the same issue: on the non-dmaengine path the MAC is
left with TX and RX enabled after close. It is harmless there because
the DMA is halted, so I had kept this series to the open path.

Thanks,
Suraj
