Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.10
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796664864;
	b=tqWLqzpdCAoOknBpxy6xnRMlr4n/L9zNHXaVrMxwE/nyES5GNrTSCFqFfkoHlwjvipTw
	 slH1lTb45bnPZqJvXRq/S81w9C5cb2vxsbwL09JlP+LrvboYKq8yLRtypOhnMcWveMjUh
	 I/r4D0dWPVTyRTt1WsRPSaAB66UuHwH0tD7kxx8pFUgpZfM1eLQshAslFS435cEEYbDDO
	 Oo0kQYqLGXHQmsEM0B8w9kfRocn7pyhsiSJoXOH8hQ6QdLLGIL1XVqGtumSP7uyA4zhkq
	 MnWDOTCDeJQd59j/35i9af4kuih96LM+2MPV5bQkCH+cBZjOUrfkJ1eLn65L+ERIheQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796664864;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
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
	bh=MdLM5HuxpobzEwEGB9MK2qhsUcAwAwHQU/r+9BLMvCM=;
	b=4/HkJUe7zZtEhNtWERB7TDSSYgrFbv7KyuFjU1gMJT3uINi4eIp/k4IUMEIxmti4Hp8x
	 +D6qli9XyQIZ72tw6OcqOPpu7y/HLSeP6uoYIzjNsCpeLeutDvBLK+tevE/Y6mH8WN47n
	 WlZIVHovUk1mqimnej8K/Dvy/qQ9t5jYg1RUYf8ISYwXIY+DM/g08t0aLxj4mKk5PpzV0
	 sE1iZL/9O0ML+3HzsBTusFLmBiC8E0lBc9VEe/Bzgb45KTP4/7UBUllABA5awr60gb4YN
	 dBsw9Gullj4ZBWhfYuhAAOMqWWuwTlAgJHNnUspQ1Iizkgs9KQQQ2R4+tTrGL7Dc4hg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=b2kUdpUN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.72.10
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazon11013010.outbound.protection.outlook.com [52.101.72.10])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98CE8606A31F;
	Mon,  7 Dec 2026 17:34:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98CE8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=b2kUdpUN
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JmHMYhor0VXAlfmv5/wXTmfobQGKqt+ol6DgEQi6/PHz0M+IJvsnczPwoHopWiYvyK8egNjWkmNebYggPaBrlZAqxHJdR6rwjn35AspaEI/AUx/CgB8UZlmv3WuZu29o3sgh1lYq/PkxBovPcekyDI/zYEkVDIocMLxUoLRcYWG4+OhDuTnQLfTFpQHvh/B98+duCTVXACMDcLWsdQO69zM6bg8rG5jgSCzI1LUR339d9ls/4QbH3cFTEF8JyFq+awvl0JndSIpOu6MvHc2vkyFlNc85h9KmFSjFj4FGVsyZ019wHLI67OQxn1Lueg1Z2D4pa2jiAC8pBWFMOeLFpg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=MdLM5HuxpobzEwEGB9MK2qhsUcAwAwHQU/r+9BLMvCM=;
 b=xgENYYp6UUlp3xqjvt5LcBDlfHJKAba+kiyn39WvfVOiNFcQziXwL16Gawd9qnun4wrVobWvIc2Q6B/Ua6ITQmwrdlF4fJoJb8MQIXyKQoM0i/w0G3H+8oZUCKT7bVksK+FpRwca0TPd70MGsNRzp8MndsIr1ZzWTfZP/a4Zpbk2/O2oHU4zYxgGLLYXmF87FYH9TSlYzwBucafIMV2aul5UFjdN5EtohKhX3WtPBahg/iktMtvTzl4eVK02SLvpV0KLloCJFXwbS9m3r+hCfpUa8BGA5S9hif4BeqEd7uU4Dq0FtlE/UPN3bQtQPtChj3isvsMNW9H2UT/n1y97cg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=MdLM5HuxpobzEwEGB9MK2qhsUcAwAwHQU/r+9BLMvCM=;
 b=b2kUdpUNZUcvR2nLEhb6acfHp9weUw/DdHW439d5dfNBTYHfs1ahIVDbxaZXTlJ1gmQQBJMFQ2yImhILUGnbTfdg/xtj9AXqbZGdG0ZB7l1h6ghqU1xd0E6EVzX2QEQZ5eyxgHF0KtMaK7iaDbSqo6YL8zzWPCgcaFrr7RdAC8iaN6gEdYNIO4mjcCipPfB2hlB6ECVeb77cV9GoemKTBPrr/FFjky2AG5gOtQEVU2+LaPej/Hi2Dxg/Pj3efdEh1L7ZhSIUgZrTQevl6IzXiXAP4y8F8qSKJUCCEipvsy1gBfzHglVB98jPbb8LfI8aa5UP5tpbmpyWkAghwYr0gg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by PAXPR04MB8733.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 7 Dec 2026
 17:34:19 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 17:34:19 +0000
Date: Mon, 7 Dec 2026 11:34:08 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Mehmet Fide <mehmet.fide@gmail.com>
Cc: Andi Shyti <andi.shyti@kernel.org>,
	Oleksij Rempel <o.rempel@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Stefan Eichenberger <eichest@gmail.com>,
	Yao Yuan <yao.yuan@freescale.com>, Wolfram Sang <wsa@kernel.org>,
	linux-i2c@vger.kernel.org, imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org, mehmet.fide@screeningeagle.com
Subject: Re: [PATCH v3 3/4] i2c: imx: unmap the DMA buffer when a transfer is
 terminated
Message-ID: <axbuEOZ0rMCi4uta@SMW015318>
References: <20261207172344.3616028-1-mehmet.fide@gmail.com>
 <20261207172344.3616028-4-mehmet.fide@gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261207172344.3616028-4-mehmet.fide@gmail.com>
X-ClientProxiedBy: PH7PR17CA0068.namprd17.prod.outlook.com
 (2603:10b6:510:325::12) To MI3PR04MB12438.eurprd04.prod.outlook.com
 (2603:10a6:290:76::14)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|PAXPR04MB8733:EE_
X-MS-PublicTrafficType: Email
client-request-id: e90ea7ab-2605-4b64-b549-ce63b38702e9
request-id: ebf6f564-e8fc-403a-b39c-08df548852b2
X-MS-Office365-Filtering-Correlation-Id: ebf6f564-e8fc-403a-b39c-08df548852b2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|19092799006|7416014|376014|23010399003|366016|10067099003|261102123227099003|56012099006|261026140227099003|261026121527099003|261028144727099003|261022105027099003|261021123027099003|261021121427099003|261009221227099003|261009223027099003|22082099003|18002099003|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info:
	E10j4Kg8xpNawHaYljzwbx/sVJ+JL4n0KTlN+Graw0QfM4usYXPbhyWWcUW92ZE5jW1Y3hTha3gSTTweupn9hetONVnErEhjQFzF/c5ptfwkwYDnK0l+0+RYX/w4WbNho5xG+KZR8EdlxozTLOKF6NwrO9KF6z1JtMRy4y8AoBV/kRIX3FBEV7AzrpqyARS7sSAK2GCRvNdAb+TPJhTFYCwPU1c+N9K2ldNp99GuU2eDrqBjSiG1Dq2HpJaRLUt6xdJKDUZ214osHAhNJZS+3ey99MxfCOsCAHSu817/kNSJVhKIe9H8gLhOGybXR+2kOife7kiVve16zwUaQza+1Usa6xvDbk80Kww0Mmrp5+Dk8OQqc8AksoLtGUhAk43QMXeS7cxOoDAL+SxaJGIm8PgdkzhYqCj0KXn5C/nSwY4x+8DQAuh0Ysm80qCJkJv1HrnppTH0mt9OEmh8Z5acKLzhBCYkYCvROTgGzVIqDyLoFgz3UdOmhKpQ+DOiwPS7KCNHgb8zj7Cri3dnRKI6rkc1pOBtoZLXzSFiSyTpclPcScwJ0amb3lG2/lBwKaarcUHm5m8n8eKOLPevBQmmVuWdCizf21kEJXrHMCPOW40d0GHOSxa/fIyyRZfY7mk4/krB68ZoRBDzyUL18IdEEcHaU57qcZQknTe97qu6100=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(19092799006)(7416014)(376014)(23010399003)(366016)(10067099003)(261102123227099003)(56012099006)(261026140227099003)(261026121527099003)(261028144727099003)(261022105027099003)(261021123027099003)(261021121427099003)(261009221227099003)(261009223027099003)(22082099003)(18002099003)(4143699003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?pANr4uhG8tukTmD3Im8X8Jc2OmIeqWuWbPGRl5I5d37BGIZslz5Ng35jG3Bk?=
 =?us-ascii?Q?hzzVAgY4Vhld1/+hNGMyZS5h8hmfMYGRDc2UIEKV+IcJFrTSq3qOrKkZ8Y58?=
 =?us-ascii?Q?MzHQeagWhQN05B+Gvk8q7eeCbrQCYx67M9zY5E40REp8ha9TlFw82Jys+xd3?=
 =?us-ascii?Q?r3HxmCdL9VDyhlqikOxu0F/ZdRn9mbmgBRY865ZvQNwWQSbZF/LCX49zct/e?=
 =?us-ascii?Q?bptZZy6EMNRCU5nkUXwfKj7tctu5hXOv/2ZknWm9NTRPR4hn/XgkPmBi0VW0?=
 =?us-ascii?Q?f4yJuhA3iIdgkxsHO/ih+wHIkoSRNMnSwZG/baI9vm5RvbD7KFHzOalT3Kmf?=
 =?us-ascii?Q?7Y99JviIIixAOyciYBJJEUHLPSgPN2OjLVNAwobcs2UpVXLPcfr4/gKFqnEW?=
 =?us-ascii?Q?+q+to2nvFjpRZtRlKPWvM6wMWKs8gxwCp2RY8TlNPiG5eR+Jb+NXC5wE1Ltv?=
 =?us-ascii?Q?TPOXSRe3rjnv4hOh0U7Rot9crkul7aB8dZ6sI3Nr6OuzqW4UevhXYcGBHzg6?=
 =?us-ascii?Q?pw/7oVgLsEQ3bkn6+lCK9v+gF3w6yHXQi0ocTdzjdqwNkV3RFejUry9sTIZM?=
 =?us-ascii?Q?LsmYLfyJHZXh2F0e92iCtp1KnkGIqbYZIfBmeaOaLSSnuwF2ax9qxtuC+aZS?=
 =?us-ascii?Q?50Jo0q+MemuX2FttqEQCyEL5GA94Gem/lk1LW27MpxOVn8KXIGdLQ0WdClVi?=
 =?us-ascii?Q?DqKlVxvGunRsO3wu+WyJQGV7+i/wtveW3y4qJ1IjVnu6gaHpop6r85qB6WUz?=
 =?us-ascii?Q?6py7b4yj04/D4oofJmaIBMFuKu/HX1vBtUVzlreGrsJkVAu7yPlE/OKhUJYI?=
 =?us-ascii?Q?ctSKVeYN27aOkB1E3vwvQxTdkdlH7bUerBtar3bmrD38+bIIBd502kqaXmzJ?=
 =?us-ascii?Q?7NR5qY48Rth9WAmtiFIlS99FrDD0jRhJaNh8OCVs9Ro1PS5DRd/Nm+EkCGSQ?=
 =?us-ascii?Q?e0FvEOU5TnqxQMemuJ2mXwgv/1Wai/hPemNmBZ6vCIDICqrEQouVoeRcrA1w?=
 =?us-ascii?Q?SEDf36f+5X4OsfamdofZ0sGTq2mpYX/bOO+Oulzbsj5+9HmKUUCD3jaruBiX?=
 =?us-ascii?Q?xTrq/HNPc0g43pYG8Dv+RBP4PktPqyuNX0SuBLcy3OZBgVPI36UrO7oLcP49?=
 =?us-ascii?Q?CnB8MQ/W8mKFTHpvjK8mVgEYISC7bSSD9VE8ftuSUMy/uhL73LlC+iarOOPQ?=
 =?us-ascii?Q?hpl515pYLzqGkyXPCOZgxEzStA6KpddY6mra/8YGOfzYb0fERJZW2grin20W?=
 =?us-ascii?Q?jnQ6j25yyCBbrnROY93EAodQI62vLYbICfKTQb7jP/HUrz18mdeneL0ROvTQ?=
 =?us-ascii?Q?SwzXJQvJ0sM3cRpxmDJmozGowYRvrgjHzLZBb2fJIKgOmjbybwtJQHR3lBPy?=
 =?us-ascii?Q?jSk3mTkOBimwFweEWzBFcwZcxKN4wHt7zKT98+0Qsj5dugJbmREUkzublSYl?=
 =?us-ascii?Q?Yir/xr0AyDvP1pwnDrLr73gKCVF7TYq2Emr0XAJRNMRWdza02JgqsCpCA8p0?=
 =?us-ascii?Q?ZRCjDXhduxRxrNuBmSxUNvgtrm6k+qtCmdRftd5v0xuyolxY21mwkvzrPR8i?=
 =?us-ascii?Q?hAxJ+PjA92td22TFhOQo0Du+8HAHGwkjg9+Cc/tG37cDEiDTw0ECrsPtsNOo?=
 =?us-ascii?Q?4bHdXMend+ITs123WWM2YvHoY/oUXyZ64pVMANNJP/YbstxMxfgt45JnDI6a?=
 =?us-ascii?Q?E7q27eB/FWgUajl9lR3PHFSpKEGTfGLV8CXx93DgE7xhOjPwubX9mFu/eCjF?=
 =?us-ascii?Q?BhHtfKrxN739A4M14vrHDC01i41SKJIwDUNvK+VZWRzaH2+e8pYM?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ebf6f564-e8fc-403a-b39c-08df548852b2
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 17:34:19.1916
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: wUNFSNtW3vdyx+h3CEHTvvZQkLCT171AWP5SwRs79Eo86rovFBVilb2OMbwiNjNjmyb9Jn2SBDD9ALPHQVC7CdfNh7Cw9mz6miOZ36Q5HCnha6Ng2oockzm+E+DefXWu
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAXPR04MB8733

On Mon, Dec 07, 2026 at 06:23:43PM +0100, Mehmet Fide wrote:
> From: Mehmet Fide <mehmet.fide@screeningeagle.com>
>
> The buffer of a DMA transfer is unmapped in the DMA completion callback
> only. When the wait for the completion times out the transfer is
> terminated, the callback does not run and the mapping is never released.
>
> Unmap the buffer in i2c_imx_dma_wait(), after the transfer has completed
> or has been terminated.
>
> Fixes: ce1a78840ff7 ("i2c: imx: add DMA support for freescale i2c driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>

>  drivers/i2c/busses/i2c-imx.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/i2c/busses/i2c-imx.c b/drivers/i2c/busses/i2c-imx.c
> index d8b4b1df2fa8..fbfabceb29ac 100644
> --- a/drivers/i2c/busses/i2c-imx.c
> +++ b/drivers/i2c/busses/i2c-imx.c
> @@ -469,8 +469,6 @@ static void i2c_imx_dma_callback(void *arg)
>  	struct imx_i2c_struct *i2c_imx = (struct imx_i2c_struct *)arg;
>  	struct imx_i2c_dma *dma = i2c_imx->dma;
>
> -	dma_unmap_single(dma->chan_using->device->dev, dma->dma_buf,
> -			dma->dma_len, dma->dma_data_dir);
>  	complete(&dma->cmd_complete);
>  }
>
> @@ -485,6 +483,8 @@ static int i2c_imx_dma_wait(struct imx_i2c_struct *i2c_imx)
>
>  	if (result)
>  		dmaengine_terminate_sync(dma->chan_using);
> +	dma_unmap_single(dma->chan_using->device->dev, dma->dma_buf,
> +			 dma->dma_len, dma->dma_data_dir);
>
>  	return result;
>  }
> --
> 2.56.0
>
>
