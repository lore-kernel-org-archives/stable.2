Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.62
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797255177;
	b=pn2+mmq32po+JTrppenjj7h0g/cQ1fzGZe+9jEzwHRLy2ZEBVsTiRnMr5et5h6JoT3W9
	 +LXICRBsGPqK0AXH6HulhSQ0QBMy7lOwI9UiLBcsnMZi/zrxcpFs1DU+cQ9qjOCntX93J
	 r8ppq2r25oN/T/fGBDBF32XvhG33CRk7g3dri2Zv9TXUBLwZ7sLMj1661csaMbzBnv45d
	 nBUj8f9WvLISN+I3+l9o7/9dpA8pECdz0qatD1Ms7SWQbbnoOMuYoTzOvl0EeQ8WaGB09
	 FDSbjSJe9pCIvqDz3RqzzyVm2kqMjMgZRDBavlic29gL3FYUfWoTRUolO0ZmTSIjGWQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797255177;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-Exchange-MessageSentRepresentingType:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SharedMailbox-RoutingAgent-Processed:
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
	bh=qeekxPi6BEaZzrv+piLgJ5zODT4eAQvLbnoFupRA7tk=;
	b=VTO6yCt+yEaJf1SJ7+qL6fxhW3cGXpghXocv9SYXDk9c0z27Wt6qEaITxl/Bao57yPoo
	 qJ5ZeNgP2QBsvS3bOrIiDGLGmDSHK5YaIc68eExsDKv0pwVSAmy/LoQHPEVKtS2i5Sw/Z
	 fpyhHc/adOXxlt9emcGkDXP/6Py8c5T8uOSk0Jg/scnSKZfCc6uCDHA//JUC1vHIIgnEK
	 m5EvDC6DkDG6y6OUbLssGDqcxquduXX7Zw4/7EDGwZYvCqu0dMNns9pgIzySGEp4EPIBQ
	 LxSudoiHc+hNEGnjXbCEa5vs07o//2XOOq3WSc8CCjeGd4rLfdTuruQrNh/xBfPs0QA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=JKOPgvBY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.62
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazon11011062.outbound.protection.outlook.com [40.107.130.62])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 178C8606A327;
	Mon, 14 Dec 2026 13:32:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 178C8606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=JKOPgvBY
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=CwMWKdgv6ebysRCyiBVYFaZFQf4eyGCcaFbC97LsIJYlceAPUrS7ALeEPIKAW07Q9MnQLOTtM4Z2ayP1iZsfjzc3MmU99qapmKdktu91xah3t4P8PPKfJo42Cjj3PyFoaoeqd4adF9LswxcAMU0JRqF27TSAMxI8DZxk5jRnW57mlHji37tyZyYq3zKYXnCYF1hAzhwAoEszFSk6G3qoqWWc2LyHlAmn4XWAIElYm66XsJyZbCbcCbgcnd+vmQJZlIKP9Fi0yUXK5v3giN0Kp1amxp+yYg7FaZSW3lnM0/4PD80Zl1zZ6oxNSzu2nk9gY/IFecSiY3EwCpi8XyW66w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=qeekxPi6BEaZzrv+piLgJ5zODT4eAQvLbnoFupRA7tk=;
 b=Q3pRDSV42xWb98BI/EIF557R8mOJvSsyP8Fx8jouPYACTH+AgPgFbbb2e3wrnBL26n9vX/vyqIO1eLW0Kxv77ET88Adt9T+HoVkLMjDGblYHwakJ7pjPdHZ86udhsi4YDxEm704mpjvZ4Ij93raqBIuyFcXBjXETKMaPQhopgdSYDA3/1Z9uAgx0CLenazK6ijjTu7Xf/r4mCjVwMPtYfC+VBpQnuJKjNNPLI3DN80p5//Clmzsh2jMY21GK1judXYthtItonO+LQ2I0YWpq76cQQEkMT7fLgs8DIwlKLGTay6/dmZa2Rsg2dpRJDlakhSiDumIsk6JHYcwhbYx3/A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=qeekxPi6BEaZzrv+piLgJ5zODT4eAQvLbnoFupRA7tk=;
 b=JKOPgvBYEzCLks+CRzofkvD6Qw9/8dIg2d5p/lp8yNum712y95RjN1Y00F7oLlWc7Fm8qAZxwnDzpMdeSiQyt3QKRGXgfxYf30l9a+fELda+X7pHd/8zu6lWn19SJTt3IiyDIdR+/JKytLFKOEfu9LcGkvXmve9l94Vo2HGWIBCJpJOfBqXCZT+9ukdVbMJLVFKxph9ZG4ypB8hN330eXmSMHdTnmZT+ipfjKtLO88q5NDDnl8HxA3tJ+T7Km0F4ZaFaBh9a2ZxCjVrQTUBrO+W3ls2QmRr3o9a9qyxri7wrDoML1RpjR0f26Gh99uCYag9Jy8I2mU84zCPbgpxz7w==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from GVXPR04MB12316.eurprd04.prod.outlook.com (2603:10a6:150:2c6::8)
 by GV2PR04MB12679.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 14 Dec
 2026 13:32:52 +0000
Received: from GVXPR04MB12316.eurprd04.prod.outlook.com
 ([fe80::fc6e:ca22:f065:def4]) by GVXPR04MB12316.eurprd04.prod.outlook.com
 ([fe80::fc6e:ca22:f065:def4%4]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 13:32:52 +0000
Message-ID: <b4134b6d-70b4-4bb7-8755-91e6630c6cc6@oss.nxp.com>
Date: Mon, 14 Dec 2026 15:36:07 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] firmware: imx: scu: reset rx_size before sending a new
 RPC
To: Stefan Ghetu <stefan.ghetu@nxp.com>, Shawn Guo <shawnguo@kernel.org>,
 Sascha Hauer <s.hauer@pengutronix.de>
Cc: Pengutronix Kernel Team <kernel@pengutronix.de>,
 Fabio Estevam <festevam@gmail.com>, Frank Li <Frank.Li@nxp.com>,
 Dong Aisheng <aisheng.dong@nxp.com>, LnxRevLi@nxp.com, imx@lists.linux.dev,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
References: <20261214132251.2110038-1-stefan.ghetu@nxp.com>
Content-Language: en-US
From: Daniel Baluta <daniel.baluta@oss.nxp.com>
In-Reply-To: <20261214132251.2110038-1-stefan.ghetu@nxp.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: AS8PR07CA0052.eurprd07.prod.outlook.com
 (2603:10a6:20b:459::13) To GVXPR04MB12316.eurprd04.prod.outlook.com
 (2603:10a6:150:2c6::8)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-TrafficTypeDiagnostic: GVXPR04MB12316:EE_|GV2PR04MB12679:EE_
X-MS-PublicTrafficType: Email
client-request-id: 18ba4fbb-b33e-4b00-9ebf-da9d50d033c4
request-id: b194e5f9-edb6-4694-3446-08df59e6c0d6
X-MS-Office365-Filtering-Correlation-Id: b194e5f9-edb6-4694-3446-08df59e6c0d6
X-MS-Exchange-SharedMailbox-RoutingAgent-Processed: True
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|376014|1800799024|23010399003|366016|11063799006|56012099006|6133799003|18002099003|22082099003|261021121427099003|261102123227099003|261028144727099003|261022105027099003|261026140227099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	n8EpOTELE0UyWtxOHksb6TE6aRf+zocbLtzQ5nJG6Sruq/Bc2G9qWmwh3bXk+CZcjVOy5AwAEu1e4TCS1tBkWwmtvRT0eXNU3Mv5RPXfEKGL4ltkhJ5cjq7u97QB3DuoSvZqJzdrv0uZPo54X2uvQTscJD4xOkzhaMo7sZjutBsfdKY+LWFDIjAw3gVYu/ZUhKNON3KwqwCDtilyveQPFQ7oc74iadblJXXp4ShYFWIJTf4hwCtez/4FDmrywBVKZQp+NNhnFeIYs5RAHkOTk1sZFZaSsRqgKEYKXeEmSSDoCjFFDmPPtBoIqFm60Jy74P2wTTqPnoKuXYCEkEHTpxaH8cFYCXooIpr1gxafx1HPHuvKMhO+/BypndTmekVgtkO8UiO+cApwGktCsHPKbO+p/jnhsanZCnX7VbkiDVvgfLum64E6ZhEOTxFJgRoBMEe7i8ozIN1y6zOjJewIzlfiC16+y4fWr1FRKdojktkPrX7fe64Nf+klkCX1QyxV+0ZU7PwvBY0YF5BCk9Qk/mwQQAq2qdCzQkMpiqq+SaI6yehA2m90XxRd3zvHUPXIc7DUgsX/FjNblAVitn16602OjIMlMC/Tbarl1UcZhYrO2BlQTtmrhKAYXIzRiwGsnAIsklzW0M9GYbMPLa624dZqUdbOVWzlPEXhVLneTIQ=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(376014)(1800799024)(23010399003)(366016)(11063799006)(56012099006)(6133799003)(18002099003)(22082099003)(261021121427099003)(261102123227099003)(261028144727099003)(261022105027099003)(261026140227099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?Rmlrb28raW81RjBTbFdTOXloUU90Y0x6b3o5UGdURlFVWDdUd3piamZBSmk0?=
 =?utf-8?B?TFU5bUlCSzhHODZ5OGVWZ2IrZnFsS0ZKSm43TjJra1ZDUlJER0lTZ1NDTzZ3?=
 =?utf-8?B?Tlhxemt2VloxYmw1a0hNR25yRkVnWk92c1NvZG1kUFN2WjJUWUlqSXlYZUxp?=
 =?utf-8?B?M2lmeWNxRXpCOFdQUmlGTm1Zdi9TN1dqSERpOHhDS3pYY2lSWTk3YTRUUnpz?=
 =?utf-8?B?ZFg5TEhaRUh3K2dXdFFXQkpuR0MyVUd4ejNKVFNKLzVvWVhqZ1IvV3U4Qldm?=
 =?utf-8?B?OUxJM1k4dXRMWmtLeXljYTFRYnZCd0Z4U3F5Mkwyd2pEV0xYL2JuSFpmamdJ?=
 =?utf-8?B?aXZ4UjZ3SUgwTlkyRUgrL3U0QXp4RjhvZHlXMU42LzVWSGw4ZFloY3pBVWtq?=
 =?utf-8?B?T1VDVHdZbFE0WXNVR2dyUWNKR2wxbzdhYXJnQXUwc3daZXBpdWI4ckRVWkx3?=
 =?utf-8?B?eVJjMG1HMTRPTEkwMG5EeE4ydWtLTkE3L0tsVmlpOG1mNXRCVFhqbzROSkpO?=
 =?utf-8?B?OGhMazlTOHV1TlBqdEV4MW1pa3g2RzRHVHJaY3NLQk5mNjlKMFFSYWxQYVlt?=
 =?utf-8?B?M0tBZC83b0Exam1NNWVaYUlJUUNlRm9nYk9zRlk5R0I5OUkzMWRFb0wzSGxm?=
 =?utf-8?B?VnozT3VwTkRWVTJhRDFsUEF5aXEwODJMMEdhdm9pUE1PWmhKVWtDNE50bU5y?=
 =?utf-8?B?cCtFeHFPTWxCVk5xS3ExYzZuMUNOM0tYckYvU1A5M2gvTVp4YkdzTHF4YnJj?=
 =?utf-8?B?R2tpVjFEeGhQYXo2T1ZFbThTN2VMeVlYcEpESVQ5Ry9aSTBRdURwT3ZhQlFp?=
 =?utf-8?B?dVBkTWttelM4TlBabXdFT1V4TEllS0NMdWNKWWc5OEhobnNXL2dXaEtmM3Fm?=
 =?utf-8?B?RTFOVjdrQU9mZldQbnV5L1BObTFxSDNFYXpNYkxabzlBL1E5Wkxiamx1bXhU?=
 =?utf-8?B?RkdRSld4YldjalQ4WVVXOWN3VldiMnVWRmo5Zk9WVVVKWVZOUllKLzZvWnB2?=
 =?utf-8?B?MmVMVGUvR0ZRNFYzS2pDcXBvOXg1ZXdWeWpVbURhQmNvenRwcnFQNjJ4ZTUw?=
 =?utf-8?B?WXd2MGNRMm14T0hjYlJaN21oa0huSXYrMGlad3U2YnpGVE5WRG01VXErNW5G?=
 =?utf-8?B?VkJZQWRoM1lERVJyNmRtL3lWeTZCNTYyYXNTZTBOOU1kVnU0cXcydXoybERZ?=
 =?utf-8?B?WkZKT2dkKzhwTDZwYWdIOWZXM0x3aVZSYjRNenN4VFhQRW11ZXk4Y1phOENM?=
 =?utf-8?B?TjNoWmk2NUNTUmdvdXhVZlFUaFdFelhjTlI5ZGpuT01yQjJ4L3FzUEZxdkp6?=
 =?utf-8?B?YUJTZ2c0WU1jaGg1SmNuU2NRb2tkRkdhdEtyTzJTNW9VOWQvRkpTbkhNY1p4?=
 =?utf-8?B?Z01waTR6d3ZxRkFVNTRMRXRKdGY2TzBnRmpkcW8yZjJyZ3hwdnhRdjM2aFFS?=
 =?utf-8?B?Z0JvTUliZU84MmEvSWdnbVVNZjFMaWdUR1g1Snp6YzlwdERRRlFXUDlLZjJm?=
 =?utf-8?B?ZXI0Q1dkUWdYRzFZelVyWVdFcFVmd3ptMHYxSmcwMmZ2L1hhZ1RweTdIcnd3?=
 =?utf-8?B?R3VDb2Z6V2ZtYW5tVjdsNjBRVU9JTE9PK25VSzJmbG51MTQwc2NYcW14VjhN?=
 =?utf-8?B?SXJHREZNOUxWQkFkNTBUQzhwZmZLc2R2cnVyWnVGSHRBcXJHZHVQTXUycHYz?=
 =?utf-8?B?NjdQMXEvN3B1R0E5VWpWOWtRYUZvZGNDYVoxeVdyV2NCMXJsSUhBY1hOS3RQ?=
 =?utf-8?B?RVBMdzEwTmNQNGFvUi9EOXJzcHJSVVFlWVFmS1NzNUZpTEJRYy85K2dxbTNG?=
 =?utf-8?B?OTZGS1NkblNUa2s5bkU3UVNHSWoyQWJhSTJzc2Y4cFJxVldERm93MU53YjNS?=
 =?utf-8?B?ZHVBa244VTFrU0xnTWRCQ1AyMXpmOUpUVXB3N0JpZzdmWW1DdTdkc2h2dU1T?=
 =?utf-8?B?MWVWMUJ6MG1sOUVzSCtxQk50TWtMbzQrb0ZDMWJBc2NkcFJQS2JDc1gvUUFh?=
 =?utf-8?B?c0ZiWnRqaHlkMnZuODNLS1RjRVF1Nk04RHJDU0hGako4NUVUL3dER3g1bnps?=
 =?utf-8?B?c3czUUhPTk91QWZUR0xSZUVvWVI2K245c3Y3b0lhYXY0RjhsUnR5WTNlSTFr?=
 =?utf-8?B?OHB6WG1paGtuOE9VbmdhbUhDNzVtT0hvbzFGRkRMb2NCU1lZOURXR2IyV0JN?=
 =?utf-8?B?ZnBmMDRudzJTMk1wSUZobG8veVlnU1lZSTlabEV2TCtKWk1qd2JjYXlURUI5?=
 =?utf-8?B?ZU15TEUrZG1YNWU4MDFNaVF5cnRKdDRRNTBSYjlyNWZCV3Bqc3JyendoeDN1?=
 =?utf-8?B?b0lhcm1KZTJiaEh3elh6a2FySUhyRTYrNWRkMEMzVFRSanNCUTErUT09?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b194e5f9-edb6-4694-3446-08df59e6c0d6
X-MS-Exchange-CrossTenant-AuthSource: GVXPR04MB12316.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 13:32:52.5743
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: VvL44zc5N3YCSuK+fo6teFjbzQ+gWl2D+aSaxZIIn0u+K6DA4OCJycR8U1StgCWgugaMbLuw/FUGGf1lnwDQgA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV2PR04MB12679

On 12/14/26 15:22, Stefan Ghetu wrote:
> From: Dong Aisheng <aisheng.dong@nxp.com>
> 
> imx_scu_call_rpc() resets sc_ipc->count before each request, but not
> sc_ipc->rx_size. rx_size is only updated when the header word of the
> reply is received on RX channel 0, so until then it still holds the
> size of the previous reply.
> 
> In the non-fast IPC path the RX callback completes the request when
> rx_size != 0 and count == rx_size. With a stale rx_size, this check
> compares the words received so far for the new reply against the size
> of the previous one, instead of waiting for the new header.
> 
> Reset rx_size together with count before sending the request, so the
> RX state starts clean for every RPC and the completion check only
> triggers once the header of the current reply has been seen.
> 
> Fixes: edbee095fafb ("firmware: imx: add SCU firmware driver support")
> Signed-off-by: Dong Aisheng <aisheng.dong@nxp.com>
> Signed-off-by: Stefan Ghetu <stefan.ghetu@nxp.com>

Reviewed-by: Daniel Baluta <daniel.baluta@nxp.com>


