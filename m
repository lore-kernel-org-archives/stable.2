Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.66
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797270366;
	b=VAVjIRKmC6+sNkNZDtG7IYtH7yVML7UtGqQ6+2kZyXB5mGHlrHRm8NOLp3LHceyJebPy
	 khLHxfUj1wIhDzX0PFpwQ6yHc/rsawS+um4z4qmHDJEw7lnoW6Plo7NojBFEqcoZJBSJ4
	 2OLgV/4FB/DQbgWmL9xu/5FzmQ13EfF1rtoqzDUw/dmuO5oZ/00Z5fTW9hJc2hB8I5b6A
	 G2iuYERniEQQqkx2/KdvWoQeSiljCGjdCQ+wKMxTPOLSx56cvQ35IOudEFlO4RkDl/MDg
	 9/Qdyv4/twsj31EebCBexPnT2qbADC8CnSfim5a0WpkEc64iPiXKTnpJbLQ956Gnmng==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797270366;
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
	bh=tyY5u+jj51SYsnhz8owAeZee2qLW+8sKyZCCrJWzQaQ=;
	b=JCWXw6b8RFjYf7jyYZQedRmtcnwo70NPB70EdyImGgVNudg5pmzFgE6di69ZmaRAkE8Z
	 A3hfbh8FOEApIbh2WVqk4qkugOYKB3YJAkjFag9NXVzE+Olac6fAmqQ8yCMw6sSHRe5AZ
	 pAhtlKNRjGFAF0XEkk3t5KluWF1L61MaJP47PUGYOHot2hk/apwc962RmE+yCupB3fFMr
	 8mOMnnsV+azhRV61EBnH6XwWeY3vcrmRtfrpFQx2ZIR3M6mVEFbttIziE8JR6oNECE9Ts
	 QN28oOM0D5/gh0hQWpfCBRRZW+FFrmwKhHwvdECGfqNR9zi42jwnnp878nyOvMprvOw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=DIYx4FBs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.66
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazon11013066.outbound.protection.outlook.com [40.107.162.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AD3C606A31D;
	Mon, 14 Dec 2026 17:46:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7AD3C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=DIYx4FBs
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DCzCyAw5ygLOqSnh53v71swJ0W1sHtojrwYz/ZDVoXPpztUZfD3mFpmeYuhdT0p54PLEBKYX1F0CDKnMFd7LavkM1HyR2E+wsTnqXag59ZNLn6kpxeHzqzJ6a5HSxO3OSp3+qHH8Co2kiOL2kv65cZuPK5tCnplrBGH3dJjqY5ZyzC4dvLpBUPKCFF5HUDZK0yxlTO+HG8vKzzw7I82ioZtuLGZIBg4lEd4F4vWfY1WcGtgSfFSpbei7GUK3Szi7aX8WdyVP2BZl1j0odNyULAAOpe+/kEOAbdLlmJSvJgiB1wcuRf2r2hrXQwGL2oAnb9Jtth5y6NUWusse0jpilQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=tyY5u+jj51SYsnhz8owAeZee2qLW+8sKyZCCrJWzQaQ=;
 b=OWrtN0SQ4WLYFta4HPzbblZHfliVBEgIr2Iu/jJcaxD25mLG0PmA0BcZQpLJGCpuB6C+LTV9/P7OhcafYXsWte4RMbL0iQi/vQWfvKRlMUA8UhjyfZDo8SDAHCjraIb5ADtQ+ia4NByBmWRgPN+neKHrrezRgJ6rvrDtOu05HiVYLSqaHILP92YwRSRzzI37XwJSQ84o0RA19R6EzYhrbg4FWpEhnm1XyJwYZPF5Phc+ih83cHBHB/MteZ1P80YExpJ1brpOHyHwW4I2+5iW5tEljSjyIho8IuD/gogKwU7Kso3XGMv5RvNmr8Qi8jCSdcPLg6bMCD0DFf7F8XMU+Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=tyY5u+jj51SYsnhz8owAeZee2qLW+8sKyZCCrJWzQaQ=;
 b=DIYx4FBskBZBipSwL8HQoLMRKgoXeyk1Q9hynhTjgEi9vfoEZipheCYJlVLwD2GniybfwG9HvBtqnUJ45Q7ZJw3jXfgQNoJoLPBbEOc342+44LxFfuSOFcsWmjIlfWbi8CAoGsUkTCvtbpZ9MOD0yqX34Fsi5gKt+imHD9MQ3rKPSZTwsM62bpfC3u1y2//1xmkHckAFv/88cIWeaqs/w99r0lILczY5Xsb68+IDi9XFuAIOxZYUoL5jcXTIOK6od8t9FqW5+WfDblk9vdS1jjJ1puFB9m3jyOCODqJ5K6IS76kOdnt8IvyfvGA3h8ljq8E0FHtfRez4zwxsjXM/Vw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by AMBPR04MB473359.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 14 Dec
 2026 17:46:02 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 17:46:02 +0000
Date: Mon, 14 Dec 2026 11:45:54 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Lee Jones <lee@kernel.org>
Cc: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>,
	Peter Pearse <peter.pearse@arm.com>,
	Linus Walleij <linusw@kernel.org>,
	Joachim Eastwood <manabian@gmail.com>, dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v3 1/9] dmaengine: pl08x: Defer OF DMA controller
 registration until slave setup
Message-ID: <ayArUpfPUqcffFO0@SMW015318>
References: <20261213165545.3432049-1-lee@kernel.org>
 <20261213165545.3432049-2-lee@kernel.org>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261213165545.3432049-2-lee@kernel.org>
X-ClientProxiedBy: PH0P220CA0005.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:510:d3::25) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|AMBPR04MB473359:EE_
X-MS-PublicTrafficType: Email
client-request-id: fe514396-96a1-4cbc-a3d3-fbd75b41e20d
request-id: 30748b93-e51a-44d0-870b-08df5a0a1ee4
X-MS-Office365-Filtering-Correlation-Id: 30748b93-e51a-44d0-870b-08df5a0a1ee4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|376014|1800799024|23010399003|366016|56012099006|4143699003|11063799006|261009223027099003|18002099003|22082099003|261022115727099003|261102124527099003|261028144727099003|261102123227099003|261022105027099003|261026135527099003|261021121427099003|261021133027099003|261021123027099003|261022113327099003|261021135927099003|261022075727099003|261021130227099003|261026130827099003|261026121527099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	A10GjNrrD+qLrBdSD8e5YhP9QJa0p9mgb6aQwWdXIchRoLjpe/t3hWIRLbxBNTrEG2L1HD61zTG+OkC4RRwk3mt5IPRxKLxipa+fqfjprzVMjrzarP1tyl6/6zyt2Pn3+Hgr8rYSXLWMlIf0CFE76b79s7RYtaz3u0S1Yzdz12SLXgDU3VKw0XHjgrsHGMXc5ko9DwukCbq1aD7SRU9yLOf/z8UNd4T3uSixim6JgPVNxQ2dmqdqm0MVhhVtY59E3kPBxVJS9FpcNtP0YwOECJPQdrw6Q8Ah+h5q3kjP8qvaQJ+c7Tqimv4Ij0ksbs2cevqXvLSysbI3A+ffCXq0MBVS/Qr8UaVx2YwGjTxH5oeDCIaO1W1PVdXpSIw7lqlhtiiEz7YED+LI5HaYZyf6o7FC9hSKpeRKoMe4N/TU13EwWUoS1JXBKS/XL/CR/Nnh/FnHQzdHuUW+GiYbzIplU5MYteRb6I1BVAojyi2v5iHQthjus89Ls4qTp8pcV4fvubqzb6meffcw/YZLxCjC9mAvCaJ5o9QCn9KuWqcwFGQXKeeVfc712zqKvip65pU/7aGTDrLRimyLjQwasu4hgPNZgsPebLMTTBoVf/ZKnFo=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(376014)(1800799024)(23010399003)(366016)(56012099006)(4143699003)(11063799006)(261009223027099003)(18002099003)(22082099003)(261022115727099003)(261102124527099003)(261028144727099003)(261102123227099003)(261022105027099003)(261026135527099003)(261021121427099003)(261021133027099003)(261021123027099003)(261022113327099003)(261021135927099003)(261022075727099003)(261021130227099003)(261026130827099003)(261026121527099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?fxx6+nvTqlIojpSiohxB1QMRuRNXlgQoYUZB5V8FOJN+n+dr4I4ZQqNxQand?=
 =?us-ascii?Q?tr03V9/AmAL99mShf6YEkESMI6vfBibjrDMIlAd8zb6nWmNpZJcioAJGmf0N?=
 =?us-ascii?Q?aaE2JW+mUv4bY/SXhBD71Wod7LRuxlbXDyjM0awYY7wgxf0bUEGMuU3sCYHZ?=
 =?us-ascii?Q?syTZrPUhr7fVg5ec3fc5MjS/n6vVyGYLNMBpsRoN1qdyJf5jE98FP0g1hoCE?=
 =?us-ascii?Q?io2qYZymqz3FMpf8t3vhjqEGJRTKCNjusuW6Gb6fJ1NpA04FmnGYhfPz/v+E?=
 =?us-ascii?Q?DLeGzdt650UWB5MGMSRAu3jbuiSvgoKcsCwSBWiUT9YT0deC6apJngpDVY5A?=
 =?us-ascii?Q?unJ5SCCl7C/BfDuztv4f/nfwPBj754wGeXEyaHvPk1YZY2uCsG2e3WbutqVO?=
 =?us-ascii?Q?GKSuawNsM/7QkSzg5g3jVguuQqx3fZ6F2XgI4Ka6wC6ZPtORcKBVG08hDGOm?=
 =?us-ascii?Q?jRrJsnHOjcq0Uz+aNmBWfkdBw3DMEPmXvUX9+ik8wSVUw11grq/YzEJpxEIY?=
 =?us-ascii?Q?Q1d4NCS/IB7gWN2GBgUz6uYWWXR0YF78/s20ZY0KVSilzB0e9AI88Lr6vqBT?=
 =?us-ascii?Q?hBmh/gapkIalZm2dqGrBLdKAFIG2gEKbDe1hwcF2vqYGOgn8H3aMqjccuU88?=
 =?us-ascii?Q?sqTx1N56xMYngZMI16DYr6hS0cEIzhqXy/jeKfQvcpSrBj6OB8s9xo2WwDnh?=
 =?us-ascii?Q?KgzdQAPn++1utfi+d/c6dqPSVB/DGxD0x54Y8Nw3D/4wmLoLfAfHZP/tVL4i?=
 =?us-ascii?Q?JycLSC7qYSUe0iBq0DnfY8PbbYi65Re7jCMREjonS1Rs5NNaDselMKUh2pSI?=
 =?us-ascii?Q?SZkR1QJRbFI3qxOzurQmT77pcQPPnU+zN+fMViShqnijNyi9VyVC+Ws2EujA?=
 =?us-ascii?Q?kpSslSoOwnW3E2ZePinQMonbkBsVr5UTwoGSSWeKS2AJDiz8JjHUyfhd/NeG?=
 =?us-ascii?Q?URXKT8Oj2CuafFESIu99+1Weh8lLGowJGiASiu+Ol0HqCFP8xgu9/KkXRqBi?=
 =?us-ascii?Q?xvssFl8RS+vewsNtiYg6vbLCJzlSOC/35k8Z2W+fheJNhRlYPzrvuq69Ao4e?=
 =?us-ascii?Q?lcY7SEQTxnu+j0B4LMOdYsjqdW72iN4yU2zXilM9gDDw/uqJto93QAurOI3f?=
 =?us-ascii?Q?+IsJozMbvj0EpqttkZkvysZnVUD08VcC7htSfdMZh1I04krZ3hN7VqVwycaW?=
 =?us-ascii?Q?B4ff9+HMU28V8mzInFli5MrB5wNgTWQlGtiEkfDxR/SXw8gkJyJ/zw6kWSGU?=
 =?us-ascii?Q?V06YBEWvDSzhIP9VxdOv59Acdb7gxl4+CRZUUvq5jdqENS8EeR90cl+EbtfJ?=
 =?us-ascii?Q?0xIVxoc7ccQiA4u5r+DuS+RXxnX/mv263PXaSKHAnbS5Ux1pgUPWXEU8lhFO?=
 =?us-ascii?Q?ka4tYC1JXobJJP4yPYTxnqBHYvi5h2mAiTwxagzQAMhE85C/kHTvMwZLosBr?=
 =?us-ascii?Q?wSRCDb45RB6oXqGcLt1KgU6t82Z/Tsk2X7jwvwF2aQQtXTqelY480bKnSAxY?=
 =?us-ascii?Q?Biau1RoJ3ncAzJ12mrGNU0c+5mddTj4nA6f402FpO+uc+o4nCm/gozOqvVeq?=
 =?us-ascii?Q?gjLQHGSey/JiXP2E+4NpcSKTCMo3z8ZKMGZB0a0LPURTv19dEukk/lY1PHOW?=
 =?us-ascii?Q?CR4rrXwGupjv985F6MHeraVWntH8URrN0isydfhrW0jOIn3uRU2dJN1WkvIZ?=
 =?us-ascii?Q?5dIkiq3pAOn+eMrPc0x8r+cWzx95looALV2v4T1sOXFbfYOvy6r41oQWu+TW?=
 =?us-ascii?Q?UWSboCiVLxs+v6A6Yshdm+/Vp+bwwHjRHrrPZ2kELpQcjAUlkahs?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 30748b93-e51a-44d0-870b-08df5a0a1ee4
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 17:46:02.6512
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: nDdn7xNrEBSn2RDbheoMykz+6H5LSdp84/oRZeejjiUeJ1de6CBAO2JuxMAC+Ut6W0RtEaLifWefUHhTZh960NdJuxhsv8QG2RS4FF0nSl1/8kqbbXzayeWmmDuEeV5Y
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AMBPR04MB473359

On Sun, Dec 13, 2026 at 04:54:41PM +0000, Lee Jones wrote:
> pl08x_of_probe() registers the controller with
> of_dma_controller_register() before pl08x_dma_init_virtual_channels()
> initialises the slave channels list and before
> dma_async_device_register() registers the slave DMA device, and
> pl08x_probe() does not unregister the OF DMA controller if subsequent
> initialisation fails.
>
> Move of_dma_controller_register() after dma_async_device_register() for
> the slave device and unwind slave device registration if OF controller
> registration fails.
>
> Fixes: aa4734da6674 ("dmaengine: pl08x: support dt channel assignment")
> Closes: https://sashiko.dev/#/bug/linux-4e233fb9-3b0c-4442-b601-c6706c9f5aba
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>

>
> v2 => v3:
>  - Guard pl08x_of_register() with !dev_get_platdata(&adev->dev) && np so
>    DT platforms using OF_DEV_AUXDATA platform data are unaffected
>
>  drivers/dma/amba-pl08x.c | 23 +++++++++++++++++++++++
>  1 file changed, 23 insertions(+)
>
> diff --git a/drivers/dma/amba-pl08x.c b/drivers/dma/amba-pl08x.c
> index e2bc7d5b2f31..3ba5ec5dada3 100644
> --- a/drivers/dma/amba-pl08x.c
> +++ b/drivers/dma/amba-pl08x.c
> @@ -2676,6 +2676,12 @@ static int pl08x_of_probe(struct amba_device *adev,
>
>  	pl08x->pd = pd;
>
> +	return 0;
> +}
> +
> +static int pl08x_of_register(struct amba_device *adev,
> +			     struct pl08x_driver_data *pl08x)
> +{
>  	return of_dma_controller_register(adev->dev.of_node, pl08x_of_xlate,
>  					  pl08x);
>  }
> @@ -2686,6 +2692,12 @@ static inline int pl08x_of_probe(struct amba_device *adev,
>  {
>  	return -EINVAL;
>  }
> +
> +static inline int pl08x_of_register(struct amba_device *adev,
> +				    struct pl08x_driver_data *pl08x)
> +{
> +	return 0;
> +}
>  #endif
>
>  static int pl08x_probe(struct amba_device *adev, const struct amba_id *id)
> @@ -2942,6 +2954,15 @@ static int pl08x_probe(struct amba_device *adev, const struct amba_id *id)
>  			__func__, ret);
>  			goto out_no_slave_reg;
>  		}
> +		if (!dev_get_platdata(&adev->dev) && np) {
> +			ret = pl08x_of_register(adev, pl08x);
> +			if (ret) {
> +				dev_warn(&pl08x->adev->dev,
> +					 "%s failed to register OF DMA controller - %d\n",
> +					 __func__, ret);
> +				goto out_no_of_dma;
> +			}
> +		}
>  	}
>
>  	amba_set_drvdata(adev, pl08x);
> @@ -2952,6 +2973,8 @@ static int pl08x_probe(struct amba_device *adev, const struct amba_id *id)
>
>  	return 0;
>
> +out_no_of_dma:
> +	dma_async_device_unregister(&pl08x->slave);
>  out_no_slave_reg:
>  	dma_async_device_unregister(&pl08x->memcpy);
>  out_no_memcpy_reg:
> --
> 2.56.1.987.g2ec0ab4260-goog
>
