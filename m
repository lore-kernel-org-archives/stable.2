Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.30
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797289239;
	b=vqouWdAxSTFwIqahXTn0LIdO0Q4PmGZqUCA+j5XUxnYSZjIYpQySizmhhbMa/HaJY0zm
	 bBcqHXmyvo6NXcQexm0VmosJmxxJA/+4t+8S+JQlAjyFm4OGVOzJ1Snqu8+hfXtWFM862
	 KcbolgdDOQBgxgs6MsQNp+uDzN7OtFeFxc+LVpViqWF5BVEekqmda9vMt+DOaKbY1AKGA
	 n+SYo94B/FFNb/TDzpPCz4OTlu7H5zqzVPHItl/Z5ZmyfqZQ8ptb8B1QOHyeJQZcV+raP
	 ijvMfWaXm6qcYrM/buFBaOa9NTTsCb+kIFPh0tO/YS8OfnXG5o/xvgCPC+YNjGWkCng==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797289239;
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
	bh=pOVsNFYTiheYevinmlHjWuU4lGeW4t238YEBUfMTBhc=;
	b=YMmMpDKGcWagsdMvi6KSmyh2yfldtpqtxTTZRDF4qKfoeOKgUMnwyAZptzz7MPe5Ay8r
	 /FXLwIBWBE3ydxPLZU9XrXwar9Y/YgFWTXIe6Y+0ZCO9i0RWzbnBB8rN+kMOvCPaJj0s6
	 fGstsX18xaFyemLhwdWwJZwz4LhZM9JJ/JsMGMqHelGXpCc1tkKkAM1IFvNDYHljI78P9
	 2UtewqVN4NRUzXyvowt6zGmOc97h91UAc7xYtWMpnLS8bRR9pWBUMU5ST9ThbXeHh3bwM
	 JuL59jkbV4L5sq5aEzuAGuNI0kEhIhZLTq8MITikwUXada4Gn/BqpEMCu28BvE78qHQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=fDMRKKbe;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.30
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazon11013030.outbound.protection.outlook.com [40.107.162.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A6C3606A31D;
	Mon, 14 Dec 2026 23:00:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A6C3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=fDMRKKbe
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=q3+PndOXfXIDzRiz/12CVmBKKmA8LkhzhZooPfY9jXXfuNd6lzUnxBZIba2WaHCwTUCoxxMB7xZ7aF8SvDWEg/s7YWgike6Q6FQVYr/97wkeatxzM7n8Nym24WAfxSdR/RCL5WlZkwQzHHjWt0HD91EW7RMV/x2wgQNOaA5/NM5nQ48+AoNxDBmLj/otzCKd8yjB8fN2fH/riMI9GKThl2II5a/vckAR5szTT7LsI6TqRtytBJDi/4XYutWe5JAxD6ao5b+X+u/KO7GCeCZ+znx9xbrof68bS5B/CNq0Zg6LshjwkdKNr7JyhGTeoH32hMVfwFJ9kF/DnJiRa7twHQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=pOVsNFYTiheYevinmlHjWuU4lGeW4t238YEBUfMTBhc=;
 b=GLQTsP9QbDZD1gTAd4fcKpbOo5tdDNq+CNgA8HIkjHYUqgACmFceBB7CjKgiJxWu+sqs+yiy6muntqecQXszD3cb+KSwvywzvEeWH2iSQvAlRsfqHpZz/37uEVXZGHQkHddy0QpEPyMeB+FMN7iGtWV1CrLIwtEdi37h0O/xfEN2sN+6P5sJiuFiavV0v+BBSq8pFgkloiWJ3Aof0cg7Jd8N9AfmFL+ca1vhfPHqhaIscHwVp52X2Fd/D70nNx9l1TEZ5zRFE+OFNiNq4w8YgFa42JJj6LCxpNvaHwm7MvNqL9X7xDvJGDN4hO3tNsdHkTz+mwpoQJNb+PKHjr0DVw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=pOVsNFYTiheYevinmlHjWuU4lGeW4t238YEBUfMTBhc=;
 b=fDMRKKben1VxnvKguqJoCVWsqwbfN1+RjuJW2qAh5ZMz4AXHZ27jcDClti758nnAcxA/LhVv8wEiDc7wu6MJOg4LptCZa8T6B6tRwIOkDQcrfUYW04BBCL34c4WKTTLlMZEfm/Ybjc+Zhl1a5bPLJYeI3L58m/0egu3TUSxDhJXtotUsNObxaliqWfe0ILvd/VzM6jSXM+lQexnwQk8bBnWPuE2Kui4yv4HTM6ju0V23PVy9TBKD/vl64KOCcyinojhHnETq31TOhPBBHjrp8BZD9dl15s1Ur8m5q0LZq77U2jswgQJVjlOlmnf30CyQ8LqGWivDxDx2Ut09Iv/mDw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by AS8PR04MB9095.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 14 Dec
 2026 23:00:35 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 23:00:35 +0000
Date: Mon, 14 Dec 2026 18:00:29 -0500
From: Frank Li <Frank.li@oss.nxp.com>
To: Lee Jones <lee@kernel.org>
Cc: Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>,
	Peter Pearse <peter.pearse@arm.com>,
	Linus Walleij <linusw@kernel.org>,
	Joachim Eastwood <manabian@gmail.com>, dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [RESEND v2 01/11] dmaengine: pl08x: Defer OF DMA controller
 registration until slave setup
Message-ID: <ayB1Deu8UNg3Igbh@lizhi-Precision-Tower-5810>
References: <20261210200719.3541000-1-lee@kernel.org>
 <20261210200719.3541000-2-lee@kernel.org>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261210200719.3541000-2-lee@kernel.org>
X-ClientProxiedBy: CPCP307CA0001.DNKP307.PROD.OUTLOOK.COM (2603:10a6:380::11)
 To MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|AS8PR04MB9095:EE_
X-MS-PublicTrafficType: Email
client-request-id: a5967939-9bb5-49d5-9cd4-9bd5cd948002
request-id: eb89e095-9900-49bd-89a7-08df5a360fe8
X-MS-Office365-Filtering-Correlation-Id: eb89e095-9900-49bd-89a7-08df5a360fe8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|19092799006|18002099003|22082099003|10067099003|261026130827099003|261026135527099003|261028144727099003|261026140227099003|261022115727099003|261021121427099003|261021123027099003|261021130227099003|261021133027099003|261022075727099003|261022113327099003|261022105027099003|261021135927099003|261026121527099003|261102124527099003|261102123227099003|261009223027099003|11063799006|56012099006|4143699003;
X-Microsoft-Antispam-Message-Info:
	VMvSs1ugqZKXPcMOurLiQIiGLTLR2In3PeNmL+G0snAzBzfe8zJDJgV+eA4yH+LeLT1CJJuSBa2Oqz1c5T0PjDS9yWkh4XKbUm1n00w8vxST4a0aEduPLKpkIirtOK+XlVekws+QfamX7tkacr5xxtHPZ4hPsTG4l10Bi+P2idClPa6KHh4C0q5vrBXmBYRopsSzA30FKJn5o7Ac2/tmleH6qyF+6qZhhWprZtKRLxWnsCXKr90SMCv0FQPuvCOW/FA6NTwDiO/WLGHNACrDob8ImCqQiaRTPaZfxTL63SusBT/6d4l2KLxRn/HcuFKKU8ioqhMhT3MGkqIxfn+IbwnFwd8fPcMjhEwUYAy619mzBN8K6wxGRLW57cKA8Tyf3OuAWHRYZBZumSkfQ03kyMLqJ72kk0/+vUZlmbiK64/3q+hm+QSNlnHHbB975VXHFuBGX4MC7+YTXTwfcdUn8DwPJJGZSOjX/liuLJl9jxc7/NvCrltuXizTfhygvR67H5j59yj1uzOxzoSlS7Yhnc8oqf2yUIIM8+OFD25d7a4UOvwRjjrhMllzAedKqTfk2boTpZnzEwBcHZrjx7MkIeFuW2U+0W4gNu0/Q2zmPFE=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(19092799006)(18002099003)(22082099003)(10067099003)(261026130827099003)(261026135527099003)(261028144727099003)(261026140227099003)(261022115727099003)(261021121427099003)(261021123027099003)(261021130227099003)(261021133027099003)(261022075727099003)(261022113327099003)(261022105027099003)(261021135927099003)(261026121527099003)(261102124527099003)(261102123227099003)(261009223027099003)(11063799006)(56012099006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?5x5LdhEhGHlKEvrcWAhhry17J0EtGGcT9u2sTY5Ove2NTDPmndiLMB1/Cj50?=
 =?us-ascii?Q?BJqU0jaJCz5mx9IN9SvzUmyLCx2LLN1IGTyUjduRAkciy/vX/EgPDdEo46bp?=
 =?us-ascii?Q?7F3fXECOU10UZO1TczF32vSJ96wCp3OHrwDFyIjSI8Jg5ANY41wpWsAoUv7z?=
 =?us-ascii?Q?UsULQD2AzTw4cgRUb6KQsNSzpwcQ9Tw4fVXBI+kTJ98MXpPVnm5Dn8Zivb2k?=
 =?us-ascii?Q?yFQVKVGs7c3ewj5iiur2nBVnESGAsuqObDg31C9H1tCADvoQwsQYESaMeeWa?=
 =?us-ascii?Q?959ze1U9o5LYFv6qYdVzqu8P2kZvy6IkjH46W/lgtKU8LTKibUK1i5V8bxJf?=
 =?us-ascii?Q?fYIjYs1lD2mtpHyqyz9Y5erpjOW2ur93Al6jctxm+RBHrv7aS4l2nqS2GF0i?=
 =?us-ascii?Q?K25HW2NkWC0OeiDvHFs5BeMIEuvmvRamlE/LWrpH+DpNMrPuH/lkYdALBaYm?=
 =?us-ascii?Q?X+gc3HK0qbuWnTm0sMnj8yEbC1SlROOTe3IDVTxevLOD264/P3i0bfrmBnbC?=
 =?us-ascii?Q?xN0RB2OEdfVcr/AgyB2OtxxesF4Hd3xPmka24qO6n2Shi+adWCjVWsGeMRe8?=
 =?us-ascii?Q?3G5CghnMsSGonDjjdQx+ejLJ5loRPe/sq3MeyJVBk3T4JpNcIny5+8ZmCTMt?=
 =?us-ascii?Q?kPIEKGeMp1rSbEUV6dBxS2CIvsIG0i327NrNWEpZoK6pufMseKRjTv0A142s?=
 =?us-ascii?Q?oMAruIVl6WQZCJTfCyJJTnuVvadJzVk/+iqjORMh1foOCEsTn5hy7zeCIi4x?=
 =?us-ascii?Q?Nhpe89WnOnPVi5KRXFtVLh7O+1TUBpYCMFjZEjsy63mGfGFjyhbWBbiuwVS3?=
 =?us-ascii?Q?xxvPrD2PixkKB/WsryS+pgfICNV6m14+QUlBVztIUe1SOrXN1986r9Z0fhS5?=
 =?us-ascii?Q?w7LeqWs/Xr6gwdfQi1pIcynrJaMmZ2LW1CPJ7W1/J+T18NcFflngjW/gBgOH?=
 =?us-ascii?Q?orhQ3RLMubiutkR5Tn7iwQ1ycaS/5pxVrWfKXuMDbAUGrylqQsE7AINn8e0n?=
 =?us-ascii?Q?De/5+tQVZzT8oT5w25vkcKSs6oUXqIuR2SQ+zhH/zbH8ekbqUyId3qW5VrJo?=
 =?us-ascii?Q?rbNANq1+5zdYqIo5fwU/BTRzyQmEC488S0ZElK0ODsjTUsIqWLY3J9mUSiCl?=
 =?us-ascii?Q?zsI4piwTGnOUvNiUGFSfKKaFA3B/lrn2WKqTIQGualXJljChA/dpdhjTfuBZ?=
 =?us-ascii?Q?2zrU38c06GumN3C4+TlBrCKrbbpB1x52Ay/z9By3pVq0Nugb+oHaODSATHoW?=
 =?us-ascii?Q?CluRXRc3Ri/hdmKDi02L9sPYLXci76UhOjrv0PvktnaRshkcFD2Mmvj+SoaA?=
 =?us-ascii?Q?tVujUZ7XWDZu5ICrLpPvtMMhBM9zDot+CuSRqnqZMCpWSsIoordd6gItQoV4?=
 =?us-ascii?Q?hCxOODwgF9ypJr48wvnWwtB3Syf8dh4tsErCSyCdN8haMSjicLYlsjyJ3z/I?=
 =?us-ascii?Q?1OeuhbYly9t4Jhu322ETYfaL7yJrkXJM1RgNUkg7vhtbXdZ17Pz53ie3q25f?=
 =?us-ascii?Q?ru5vWztnu9TTofORYAh7RjCfenq7S+hUPORFE3iD6x6P+Zk3dIRLG/0cy0DW?=
 =?us-ascii?Q?JzK/ct2ZhicvecywWHnaWUxUIIdEHdjVrZfTVdI17kqSIcHIEe+ad2mDB7N6?=
 =?us-ascii?Q?TDbboTpBCqbnkCBO+b+Vg0gbXZIUI9bl2XumY/0mCkDAsw1MLH9vb3BiYh9r?=
 =?us-ascii?Q?qK3Ec48ko1ds7+hyopnSgtEPXpD/sp9czC+LrUy1SdhAbwciMzRLN4Kn1oPi?=
 =?us-ascii?Q?0I0viszs3wQru/W3u/zUv/Yav3aKFaeKuCD70Iv3bUWH0Iq62LL7?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: eb89e095-9900-49bd-89a7-08df5a360fe8
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 23:00:35.2945
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: WplDm2sdEHNJrc9tEzlC71wOe2XV58chIJezASr6SguzrLgq4pZLvdcIlKBZn1XSf0oCohfl3kZ1HXwMUYvS+7o5nKUdDEqYhWwLEOSDSE4ylBfvnoNcKFEjOECunQ4q
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8PR04MB9095

On Thu, Dec 10, 2026 at 08:06:03PM +0000, Lee Jones wrote:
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

>  drivers/dma/amba-pl08x.c | 23 +++++++++++++++++++++++
>  1 file changed, 23 insertions(+)
>
> diff --git a/drivers/dma/amba-pl08x.c b/drivers/dma/amba-pl08x.c
> index e2bc7d5b2f31..060b457366cc 100644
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
> +		if (np) {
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
