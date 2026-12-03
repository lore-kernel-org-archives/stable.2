Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.21
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796317845;
	b=cVM2BkEmHWpZW+BmiQfJl48mGlYJnkp7lUtbbipcVRg2MXfCP4UMeERETJyt3ERco8K0
	 jUoDUqdm3HMpbc+bGrbXy1kgfORRa7XbkbiMlAChuHkMyz3agBJXoCUE9Yv3AyR6l+VUj
	 hq6x22EGc4Pv8Uh+VOpRlgyEekONRx79ONMzA0sZPpKCnTgI3s1xg6gpfKdbll4FJAypS
	 T0hzYa/SFLIjuQ/VgKgahuxAn4mDYLggsa+z2JU4p8xE5ce5kcmS7m8HY/rNd8vpZdwU3
	 0KUMfSYujqd5WGlsJPkD4g9BVkQfsKLx/OvPIonKP0C8dOeaHlsBrpGQHeN1KMlJYCA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796317845;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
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
	bh=Xaa7IEGwVDIUb5hJfv8Ijx7YNzEhKI0UnU/Z8+A3ZGk=;
	b=mcNVs4e2BJJ9fTq7uY2EKzu7q8IS/J0ysw23Hf3gQ7jthMpsnebCnKA7zziXWlTNwU7b
	 0JrymLJaEzh5IWVDBS4/rDtJxf1SX4phvf5Cv7mDLgjDfxBq48vToVTjEtgVLAqhKczzz
	 Qo687AhcOnGmmhpyT9M7QiUc2fn/tbrKW4u6Wbsw+HWuczd90Locrp9bsgn5GeFrVLVof
	 ukc1qZKhyJb5sIEYkvV5j6M6mT6eMApAxvGklhHcXMzrctLMUsDavCBrgvKzyBmPNB5Hm
	 KW/VdxefeCHNkgl6JfSvbj1ONiQz8rfqxUMQgGnTtI7bZZBUQRwbl4wEbr7vyhpIOew==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=wOcXgvXC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.21
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazon11013021.outbound.protection.outlook.com [40.107.159.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB63F606A32D;
	Thu,  3 Dec 2026 17:10:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB63F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=wOcXgvXC
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=eJEQM11N1uT1rjaA8Cy2NkFf4gBZw5Y2oktHJtUWKnBfXiYJ3w4puuWrFCMAVCOyWXdbmbwVeRZU2O6qmaNuAzE6h/b+GL1K3CH7zw05G2qn3uBYERL6vicck4tyo4fRLEVl6XYLd979IReqPFOsWgYXURkvJUYFZYFYjZNDMF5VBBAVdRkdcCvrmHLmxEJaXISHbPrCpDSNv66I4EwpTyZNRynv11g7BLFbJUFcX7TvSptfbhOA0W4ytXndBuiMDVdA6OAemnoKRuy2e/D4qw89WfF7n9k5x2TpEg+q0f3fh6929li/6v36V3ZKOXBWRFqbuRO5Hghw3P6rhDld7g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Xaa7IEGwVDIUb5hJfv8Ijx7YNzEhKI0UnU/Z8+A3ZGk=;
 b=RIusLfsgMaR0qocKAZvaRfZYeOS1x5a4YOTEdkX08G3C8vMtqb5YM46ZCrNI7fs0ptKig9wDM+WciCTNx+OnKkeDOH41MxAZPOL8TxpfJxZX/XlK+TpPJYckxLcr3JiH8vf8GvDMiDqjI99mdMOrSYJ+jE7ii8VUhBWT+JcWjVAm1e8WeCamQm4INLa5EwFk/qtY6Ap46rKmBGnFrW3ARQE71WaPqqIhjhifW14qbHteCrQeQqYqjbvaVG/je1I2rwKNwCGB5k2nEDS9bqS7T+9mT594cPbk8pKkVMHNkwMrMAA/v7ADZ4AEfdtGjMhL3Y/CcVoRgE2RNGOijwynMg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Xaa7IEGwVDIUb5hJfv8Ijx7YNzEhKI0UnU/Z8+A3ZGk=;
 b=wOcXgvXCYc+5DPtXNOcayWN0SvUE5+OXC3k4u7glcHiAjMzw8ODN8AVLVQQZY4e0yx1oHGGbYgfGfx8x4hQjCR1cppg32RZwi/nI2ytgeCi687ZEM5kVH7K1LTO79IJf/gIfh85a3snj0ju73KrLcgclHsTXdgQjraCYU8sBA96VCzm3pQ+6KYzx33laRAaaM+/ycLB1hldveOCzmtvNc9vWNwDYXsXWosckdKbOz4dIqZ7oy9SnvM1cdhs3Yco5Kaj1nf5fAYtF35c2hb2ob6KOZJQiLbAwdsnL9zWK3iDjAn1R78lyzXrsmzSvaOvH4cA4jN612hk+ji7/3sWrog==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by GV2PR04MB12296.eurprd04.prod.outlook.com (2603:10a6:150:320::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 17:10:41 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 17:10:41 +0000
Date: Thu, 3 Dec 2026 11:10:31 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Yige Jiang <yigejiang86@gmail.com>
Cc: Eugeniy Paltsev <Eugeniy.Paltsev@synopsys.com>,
	Vinod Koul <vkoul@kernel.org>, Frank Li <Frank.Li@kernel.org>,
	dmaengine@vger.kernel.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] dmaengine: dw-axi-dmac: Fix channel unregistration on
 remove
Message-ID: <axGih9WWVJHyeLHk@SMW015318>
References: <20261203032057.d20d61d8715f.dw-axi-dmac@gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261203032057.d20d61d8715f.dw-axi-dmac@gmail.com>
X-ClientProxiedBy: PH5P222CA0006.NAMP222.PROD.OUTLOOK.COM
 (2603:10b6:510:34b::6) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|GV2PR04MB12296:EE_
X-MS-Office365-Filtering-Correlation-Id: 04b66e69-35a4-460c-d601-08df51605bd7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|19092799006|366016|376014|56012099006|261028144727099003|260925021311599003|260925021911599003|260925022911599003|261102123227099003|261021121427099003|261022105027099003|261026140227099003|261022075727099003|261021123027099003|10067099003|261009223027099003|22082099003|18002099003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info:
	Mc1h96Rb17fNGQbClOE/cXCy00OChKqFQ9WxNGKlDpDatutoaUBPSUCorqYLQ9EXCXfwX634BInHpI+gqBgXYgCBnXNTUDbimpymvC3uo1UyQfsKPWLIif8oQT0c0ZwQQFq9v5nW0NmVwBPegD1UoSzw1fCsOijDTHGmFL/QfkuWtGcFhUh8BTztpauCkJBJGN1EScJlnIFX3SK/8fcER0omVBlOLeTUpeoEE+E6k0ZxzuOj6I4aZ2b9gvgbymFWCGbGd09tnB1na9qwPK5FO4lpdYE9sdtuz+aKpm6Vbd5Dk7wLI6H7XaAbyahcQEf3lDD5FnPOPj/YhCWsQ5XmdfbqUBzd3LX0ce7UnCWLAAlJDi4QuU/ebBfSFlUFOEsZRgk4c9IShIjSTJefdj84UkuhnHftiabTlQ9dFCopxekWT9ldpAars/WlCaO4yMCwtpT4T3tOX/R5CA5yfC1P24RP0ylbavDpHKhJLFnjn7maA27xkItMckzjS+uP3syx1ERW2n8JM9f7H9twwgdvexuolL/ZnPDq5YcPwbOvl9mekUDKrPCn/wvUac7D9q2Hk4eRkFLSFdWsystTbDyOba3brwKdmMWpoBj8JMkn3RJW9Rr7bTUeV0NKIAem8J+w
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MI3PR04MB12438.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(19092799006)(366016)(376014)(56012099006)(261028144727099003)(260925021311599003)(260925021911599003)(260925022911599003)(261102123227099003)(261021121427099003)(261022105027099003)(261026140227099003)(261022075727099003)(261021123027099003)(10067099003)(261009223027099003)(22082099003)(18002099003)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?gDNE4aHJZxhImCtz8GfHc+Bn7cy/p29xLOFakiH+DIMFAm5T/ZnGjqhcKXTU?=
 =?us-ascii?Q?ToCmkJ+N8XjOqTFshuQtEy2+jWrLFd6h4C3M3JvzRUvy/1tN8czxKEvJ2W1F?=
 =?us-ascii?Q?zTPtLQIB76OmN0pPNN0NyZY51NRsk0qbuwG2ebpZNsg02PA8levlJiKta2jx?=
 =?us-ascii?Q?VNoBjtk5oRl17g6OdN1rK0qtb+SUkptHrwNh4GWOIWau6IspH0CbaEFH6+GC?=
 =?us-ascii?Q?iaoiwZ/5dPHkDHYp2GySH4gDhsrsvAFL0lugJzk5yjPARGN7ww4KrXPWznBf?=
 =?us-ascii?Q?AC0Exnh5FmRopWbE7BdExy/FPAzoWy/EoDFHYz4znGGSbpn+NqLL9RvDUelu?=
 =?us-ascii?Q?9jolyoVRopOSIpF4ywLi2HuJ7c0ci3v89OBBdrXGeU4UdshQJ5VjV4mIi8bn?=
 =?us-ascii?Q?zjmvNVA78zbvzCotIzGZ+JlNs3enKfETmwUSwEWKJToa7Q9S4HB8fpfJcueG?=
 =?us-ascii?Q?nWUy8ElP5HCO2IY5H9wu1ku0tndmURBDshIQSllh02P8Z1XfvZ0eP0G+KCLj?=
 =?us-ascii?Q?f1zUY43IM5oPVvaOGJ3+BYnnO3GOG/nq+FYq4kj8VzGaNrKXOfQwgB5NnT1I?=
 =?us-ascii?Q?ceUOEZCK4D3ZtmNi+CF6jtCKX3QRi1FrdM8SIFUxffJjOhCvT0kagOvs1K4V?=
 =?us-ascii?Q?+vFAofYqFfAN6CKi5KRajLwBNFlJIpInqK9Z8C9R4yBbjyMPt7Ji9bke6q40?=
 =?us-ascii?Q?5HhoQU0vwjkNvwgS54oRuq1A+X3WO0uQ6kofToIOih9TSBBlWlYkn8+wI0Gy?=
 =?us-ascii?Q?mjCNeHMm6kfNM7C8j7eMzbKmgYoHkh8/bY9f/iNoGrbZOtSojppQFySG01bc?=
 =?us-ascii?Q?wREMtvImjDauq436Bgi8naTYaiMYEVW5g1wmsYBDzbg18YVP9N+N6CNE0jUQ?=
 =?us-ascii?Q?yE1VWjKGdmJkyYtB/K7zZjdfQXDjdb5PXpSuR2Ii2mVUT0Hc58S5spdqisC+?=
 =?us-ascii?Q?57iRHz4QujQVlSZDNwBz3X/dt6rEGjDUqeGqJDn+IxMWnVK7ta2I+s8PS1yE?=
 =?us-ascii?Q?jRIn+AdAh4TbCdSCCyVMONj5OjgFMFcOPzROgRIzc9ONIv+aPoPKJb70vI2Z?=
 =?us-ascii?Q?fxiuSY+yDVFoMnng/t1LRwNnBII0adCG8lVlNaj1NbCPQhGwKrkWb7SlYsT3?=
 =?us-ascii?Q?bOOrNPu9aG+A+aB0GXmZ6ecQ5qJoOfM9RXDBC/ut5SF7caNK9OQyt8SWjjZ2?=
 =?us-ascii?Q?B9r301sxhJqgHeP+Q5cW64nVPtYq7O5CMfhJJLS+sth+duAgLiXxsTqEm5+U?=
 =?us-ascii?Q?vlkmbtSw8i3ZY/lp7j858OOaIxtotd/4X4cRaG8Orbazg7uMJOUHIdeDNgbE?=
 =?us-ascii?Q?KnjYTBWnPLfZAO4dOTRz6YLU3ucjTKHQSzI9FWaq7s1uA/glgAOlgWgOuNoW?=
 =?us-ascii?Q?aSD/LMQ5FcuTRzuFz2x4+7+xm23g6QvgjelQGSC5KeuaFISLvRbBsbZUnOA0?=
 =?us-ascii?Q?poMeYXxjkXFeZLfVC8Et3pOR1cy3ZLTFOy4ThnHv/zBwtIsksBQKDTPZo52a?=
 =?us-ascii?Q?3KLWqItMIttZxcwvzx/6Cma8QwepSN7ndiMOFMOZhuEC5tR2RCn2J/sjZBhs?=
 =?us-ascii?Q?U+JORe3OowJU41ua8d1tuSiIpAYMLCFAF+y5c/PnlS2J8KIXYu/FPWNW5WYU?=
 =?us-ascii?Q?utCT5BlptKDmcHGU4A6eALxgFTx9tKawPI+zpuazjyUhO4rb8Y0xhxtiraKf?=
 =?us-ascii?Q?aQmPnxbuiI0U1VDivE4IUG2ja8qA/EJTm0RSAkSOMljr8Ame2UUt4f5WERy8?=
 =?us-ascii?Q?oVd+Hlht0gI3bX9gyn0Q4SNeH4OO39X0eGsCOkFYhwSb9JCTdQyp?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 04b66e69-35a4-460c-d601-08df51605bd7
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 17:10:41.1815
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ztrw9wBhrCE0Ux8Gs/vv7/nYMT+W82hVey4LhcVoDOJJ9+1OnB5u2VXPsx5hEPlmsGOxA+sMtcqL2L31lP2eUc8DY4SjkCGyLTWLCEdJySuU2am/ECfA+OEMkqUPvDE1
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV2PR04MB12296

On Thu, Dec 03, 2026 at 02:28:00PM +0800, Yige Jiang wrote:
> dw_remove() deletes every channel from dw->dma.channels. The managed
> dma_async_device_unregister() subsequently walks that list to unregister
> the channel devices. It finds none, leaving the dma<N>chan<M> devices
> registered and their chan_dev->chan pointers uncleared.
>
> Devres then frees dw->chan[], which embeds each dma_chan. Reading the
> remaining channel devices' sysfs attributes can dereference freed
> memory. The channel devices and their per-CPU counters also leak. The
> list was already emptied too early before the conversion to managed
> DMA device registration.
>
> Keep the channels on the list and only kill their tasklets in remove.
> The interrupts have already been freed, so they cannot schedule more
> tasklets. The managed unregister can then clear chan_dev->chan and
> unregister the channel devices before the channel array is freed.
>
> Fixes: 1fe20f1b8454 ("dmaengine: Introduce DW AXI DMAC driver")
> Cc: stable@vger.kernel.org
> Link: https://lore.kernel.org/all/20260727211146.D154F1F00A3A@smtp.kernel.org/
> Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
> ---

Can you combine similar fixes of the same subsystem to one patch series
next time.

Reviewed-by: Frank Li <Frank.Li@nxp.com>

> Based on dmaengine next as merged in next-20261201.
> Compile-tested on next-20261104: arm64, GCC 14.2.0, W=1,
> CONFIG_DW_AXI_DMAC=y and CONFIG_COMPILE_TEST=y.
> Baseline and patched objects built without warnings.
> The code changes are the same as in that build.
> No hardware or runtime test was performed.
>
>  drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c | 7 ++-----
>  1 file changed, 2 insertions(+), 5 deletions(-)
>
> diff --git a/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c b/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c
> index 7520c78f55ccf69294fdbc055d683469cf8c3078..cf8c4403d7ddae3bd0f3028098346e9a0a526d33 100644
> --- a/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c
> +++ b/drivers/dma/dw-axi-dmac/dw-axi-dmac-platform.c
> @@ -1630,7 +1630,7 @@ static void dw_remove(struct platform_device *pdev)
>  {
>  	struct axi_dma_chip *chip = platform_get_drvdata(pdev);
>  	struct dw_axi_dma *dw = chip->dw;
> -	struct axi_dma_chan *chan, *_chan;
> +	struct axi_dma_chan *chan;
>  	u32 i;
>  	int ret;
>
> @@ -1655,11 +1655,8 @@ static void dw_remove(struct platform_device *pdev)
>
>  	of_dma_controller_free(chip->dev->of_node);
>
> -	list_for_each_entry_safe(chan, _chan, &dw->dma.channels,
> -				 vc.chan.device_node) {
> -		list_del(&chan->vc.chan.device_node);
> +	list_for_each_entry(chan, &dw->dma.channels, vc.chan.device_node)
>  		tasklet_kill(&chan->vc.task);
> -	}
>  }
>
>  static const struct dev_pm_ops dw_axi_dma_pm_ops = {
>
> base-commit: 2e02fb103be058cf8b2fb24112a74a2715e090f0
