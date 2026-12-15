Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797367046;
	b=BrnHGl54OHoNiVJxQHjyqffsgsFrBNQDTrsFvNBy+q2znxPOUSovlKt4TuXc8DdfMrYo
	 J/U1dpO66JwWncTVlPFe48+wOgqU7d05GUo5RXMcH4l6eFRYrkGCMKn5P8NbzjbAplzbS
	 HHY7gHMwwhqhpTo7c17nQMGUtc+2mCH41FhSGK+WjM1TeXMsPRs6B8i2uOMX6gpZ+rkWa
	 +VX9CTESkkXMXVy351xZ92Lxp+w1CYX4hAUqUosNlm3ONup8ZEMbnd+T9Qs/LjMD+YsJM
	 Nt3C+MB/jMC2kodLpkzEa9fKTKO9d7qFOK83wDDPv6ZahYem3emu2NrOqPpSaagb48Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797367046;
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
	bh=H310oeaBmMW+WkDm0ylIE5lmDNacCA/8Vtj/Qo1dcTc=;
	b=nLf1SpHbcH6hPusQN1HmYyV4dgwnFV8KXluKaqY1omI79HYxjUBJC9Q7to4zMO+/K+vh
	 vLzVqK4Ur2Jiy33SMF66FrJIAxcAqesikhpJhZLluU7leIp/0pdn+CfKUQ9p8ztPE7k60
	 P/fnrzHJNEUXANpgKn933N4vRIdW2t9EOblyFBX46WkEX2Udih2u5VCbLu+iNJHK+Z9E7
	 dT7aKxrgf5O83Ff19nmybfWU1ODpqBe4YskvrwH8/P/YAUaP3za7HPvVPmBgOT+c/GIgc
	 NGke7nB5yC2vCUbb1bKo32hiTgQqJoAoxfeH4D00vE92TcL67veaO2Um7hOdhDnKo1Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=VGKyGlrt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.50
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazon11013050.outbound.protection.outlook.com [52.101.83.50])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7C94606A31D;
	Tue, 15 Dec 2026 20:37:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7C94606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=VGKyGlrt
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=R1pTwCXl48HfnDBzccB9tc8P2BMoNo/5AAjtNOLhuLDL8YxtsitP3HaC0WncR7mNf5yhe9TZrA77bU+JWomaTm3hBs/Q7DdpC5YLfuJ068NBJSfFxZTz1kIPE9mmIqap383E/b7cofz9j51YmyNhUBYn35Q1pkHlnR9UA/vhfVdIZqfAl0vnUjxHBc+5eF10/SsiT9xerXp9J04aJstza7rN4Lm9tMbm6f60P6D1vm1phs4vZdTU5gYqVHEgxFmyGx+fNzdOmokfpbueSfTWOgXir/usLkDIcZPDNtKg+Xl13Ifz68/BTrhbbwaJfDiM4KNZwceaO7+gZJR3xDk6gg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=H310oeaBmMW+WkDm0ylIE5lmDNacCA/8Vtj/Qo1dcTc=;
 b=n8wfz4PUqjULmKBpDsQx1/sjFMTEmWqN//QixxRNtFWNzEe0IZdNCC7jbHm8sK3VtWMWN4GKQN/g0KqggKcz0wn2/5BxDkPpku8z84OGUPnefOsstWCGkqYuVlbTbq20BIoloO3fmzxJca9f1lyXXkIkkb+83gTj9FA7iBdR422HVTZopJGTr9zmWo4X4FIYNmApMyiK9xmix9AaiMDONEtbWMcvl+HmeCtoNG1dx6sfqHfHriHiZaaheHPtfNny6Rc1ooP/lFrXBLk8x0TXNeU5kQIjto9DORR0wury6nqboCvUD3V7+etSCZXAavGYlmryykOWnrTr7p2ru/AcLg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=H310oeaBmMW+WkDm0ylIE5lmDNacCA/8Vtj/Qo1dcTc=;
 b=VGKyGlrt3Gr4SGnt3xIfFJAhWaV6V6NxKK/eHNO/84YqIc0gVKNisbNhClBeW35vwtrBcOhIpb0Y8NdS/65/ABfL44h62PBVJtp6ATvB2ufsDikOBEtOx6RUwfSCr8vsrAQhe2LSwmwzqFaXoK4fwOhUmwoGS+TJhLfVDVLNAPbXvWxY1M/FREIxakk1UTAzm8KJfjntZpefRhf9YraVsdBS/pjgunrWHHTvJPs60ShCVCC4gk93dTBlrqiE+r2gENReufGDOdhu91f6mxISAaHp+r1wuHvh2qKu/qe35pNx/rQz2Gc+qnKD6o2FgF5H+QCzt1WyQX1qpOf4yAx++Q==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by AM7PR04MB6888.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 15 Dec
 2026 20:37:21 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Tue, 15 Dec 2026
 20:37:21 +0000
Date: Tue, 15 Dec 2026 15:37:15 -0500
From: Frank Li <Frank.li@oss.nxp.com>
To: Vinicius Costa Gomes <vinicius.gomes@intel.com>
Cc: Dave Jiang <dave.jiang@intel.com>, Vinod Koul <vkoul@kernel.org>,
	Frank Li <Frank.Li@kernel.org>, Fenghua Yu <fenghuay@nvidia.com>,
	Shuai Xue <xueshuai@linux.alibaba.com>, dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org, Steve Wahl <steve.wahl@hpe.com>,
	stable@vger.kernel.org, Jingyi Li <jinli@purestorage.com>
Subject: Re: [PATCH v2 1/8] dmaengine: idxd: Do not call destroy_workqueue()
 with null idxd->wq
Message-ID: <ayGk-yWXOrie1I1D@lizhi-Precision-Tower-5810>
References: <20261125-wt-idxd-fixes-v2-0-25a4691dfb9e@intel.com>
 <20261125-wt-idxd-fixes-v2-1-25a4691dfb9e@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261125-wt-idxd-fixes-v2-1-25a4691dfb9e@intel.com>
X-ClientProxiedBy: CPBP307CA0001.DNKP307.PROD.OUTLOOK.COM
 (2603:10a6:380:1::11) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|AM7PR04MB6888:EE_
X-MS-PublicTrafficType: Email
client-request-id: 5033258a-3779-4914-ae11-0787165f82d6
request-id: 9abf6f6f-e878-4024-ff13-08df5aeb37e0
X-MS-Office365-Filtering-Correlation-Id: 9abf6f6f-e878-4024-ff13-08df5aeb37e0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|7416014|376014|23010399003|19092799006|22082099003|18002099003|10067099003|261021123027099003|261021135927099003|261022075727099003|261021121427099003|261102123227099003|261009223027099003|6133799003|4143699003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info:
	ikzYVvkiLLTFMGWTFYFF62lkPK28eNumCLZ3NgpmO8Y4KJ7P73oKDFmh+egUagsOd/jXc6U/jTFl0QevYgq6CPY0uda8J5ka8y5Pjips4hgh/t2xhfGk9nlJURB7be1FDOYTnw6qpr6scf44loT5VbGCHFeel8hcm7R6v+58pnB1JoWfgldZFx6MZZDxPrnT7HpZ97IM6vAFn7Y8maM1MP5TGV1fjIyqumcwQKKlQtMmM1bMq9+iWi7HF6O/8Kl5rYhuXLM1iQmiDNE++Fe8QRrRyo0bmhJvY40qU/8jbUsR7gojINcvWFOct9K44ETXTpOnDvcG1PMIZa9DIniypHSM8zc00abtR37y7Ian/6Pp9tezGj/PvI8cWIKWBt8jJ3H3z30YKfC/kI59ShO5CyQ44Sm1R0FYIT4xr1p8j0CgEM5wR6o5lu+++bDpuQebgU3/RHA372IZjgiqONcUuFGflKjaIw+F/aTBCQLOEWMdfDhi92WGQ3UQojDm1Y73KJUoAxBLv4hzq2lxyw/+o0WAwhS4S7IJuZV/IbMd37+HYv+rBx8oUBafdoFORbgb8HKDd1uVFyiH2V6tD3pypAsLWb9rxhGTa0y+kOVU2n8IPsvuomqwjaDhAxb1oyX0zNWpYPP9N/IUPGHO+AmIYlo9YwzE1DGBmSxUhoypTAw=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(7416014)(376014)(23010399003)(19092799006)(22082099003)(18002099003)(10067099003)(261021123027099003)(261021135927099003)(261022075727099003)(261021121427099003)(261102123227099003)(261009223027099003)(6133799003)(4143699003)(11063799006)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?N0RbrmsYvh1Lg3fy37x7JARt9O6SzYXUvs2EJaQfdnXMQoyRsp4kmryo6l/j?=
 =?us-ascii?Q?1k6UXyA/rXZhzeJUo0w0Rl5bWJMsXnrWX3kPhrp7Ksvq6yT191QQ9BF7qs+b?=
 =?us-ascii?Q?3/UdFgSX8vOBAbjH0IYx6/7vgKRq4L4maKfaLRtHOkWM2mmhxkmUZyiX5B7T?=
 =?us-ascii?Q?/WLHzUm2qUNtAO2LAuy0Om5ZKvyOXXe0s+NvSU02EvmviB9ymJABw8cCI8wF?=
 =?us-ascii?Q?+Ja3D8VZIkkuH3FfTjqjUBpHWghkX7AqAU9LRJpREKU26bvgSpEuONeUySpz?=
 =?us-ascii?Q?/nkgFfcsRYpnRo7NN+5e1JHgZkAUeTYI+Qdb3hlK8p2KFao4lVUHdbO/CSv7?=
 =?us-ascii?Q?qPWJ/9VDaHKxLB4I+ArvErig3o5i83CnvK1VoWo7Tg0V6pz6lXBWnj5VB+ny?=
 =?us-ascii?Q?O18PZkuLVkw60z99kkAVJ6VuU3VyfHAOWJfMHqX9bMZ+i0VjOyA6RDcnXBIz?=
 =?us-ascii?Q?mOVfC0Hy3guvjNHpYgCBFQBDrpKgG0Rz4CK3WMZJQEu4medYEzfYKD7XpiiX?=
 =?us-ascii?Q?FWbGydyQrzZGghX2fSk2uC9++PhntRScRoQARYLXjOwww82ehs6Z4PO4wCdW?=
 =?us-ascii?Q?3uM0UqNtPcit9s2BK5KJHDxUe9cU+3YGTD0BC8OVVhAKP0tLl/lTlac9+1nx?=
 =?us-ascii?Q?LhSJgVM2+jPlAfEYRvbl4xmFYspdjCipTFj9McmbiWB+85BTk+ovZe1hhtr4?=
 =?us-ascii?Q?oe8578v/qDlzYR0RSiv/4ljn5fPbjs4puw3Zt6Y7LvAK8kh0nb44FgZoOrGG?=
 =?us-ascii?Q?h47lIasY7VekooDIZOFh3al2LwwugjLqK6lkUs72oRuBDBJQWSq2x6D2So5S?=
 =?us-ascii?Q?sEglAJAMa/O4EyOKvR/ZxneKRA9W0PseuDdf7K58Ui6rE0gAvpLG0Uo0mPke?=
 =?us-ascii?Q?Xn7ebIX3U21SIeeOOssgJevQ5gpsymOPqsAxWJkfgc7bX2Y84KYBLaep9Q/8?=
 =?us-ascii?Q?DB+Y4Awj1WhGTzyIkO+2Qy34fwmVw1BMS0YmPqksJAA9wnQuH7HiGdbvSfH6?=
 =?us-ascii?Q?okeeTf0XvJ1H89cfqMj4U+3cNptSisyFxH4g3TZXvlaLLxdHLhis/661Ipry?=
 =?us-ascii?Q?UqwykLN7X8iDDnC9FtPWoHXRKaabmAYUSiMkDkPXpEUlaXO00brEb3RCB4EZ?=
 =?us-ascii?Q?CJ+HONs5LpfDgKslLJNI83Qk4n9rqKoS+NqKuD1dcQ56RyM3JqSCWh6LvcDU?=
 =?us-ascii?Q?1mLStZfZMzLFTK1p2PelBME/rw5XAXavc5crEGRLCI6qTzwmNHmwUFEwAEBo?=
 =?us-ascii?Q?gQ8BGDjeWwxTuwuDvcXiggSOhIrIXGsNffBFwH7ek8rdqqquA3O1F9ZOaXvr?=
 =?us-ascii?Q?Lm26Urjb4CiM8tnUmd64eihIA0/qrIPLaW+WMwGe5osDmmGn8xCtwinKqe1G?=
 =?us-ascii?Q?NihavnkUzkXE7Rc3Ncem1jB6SWeriTKy8zYMl09RNpQcCY4PaqqyY2r2g6pA?=
 =?us-ascii?Q?urVMBr+kHMN3TUxNk7JGZM4JQoPR6Mx6WU5GuHm8IB7MX2dDwUfob3ZODwIW?=
 =?us-ascii?Q?CFJbHS3Qgna25BRPyWfdalcSURs3W4VTnQ4JzX7qm82DRXtGyoN/svSYkH6o?=
 =?us-ascii?Q?1TeSm/5/qZ8u+c/OyekNU+ibw/JZY+ZykrU07+C/i3IZlx2SM+WiFUhSWeoI?=
 =?us-ascii?Q?cJ8ATYMgc1Eu+Os3ABhQCsWnrgptOCJwpl3yzwwVmGo1YjZ1mdcn9MoFEqv7?=
 =?us-ascii?Q?qKF1+q4nDEe/92zZu+ZSacEySIwclX1vlfI2wygSpy0ous/ECYth7Z5SY5gK?=
 =?us-ascii?Q?3e/hE5maooEZ0XDRPVHmrCkOAXl/2WNdbmDRALU+xro49oqkPPQj?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9abf6f6f-e878-4024-ff13-08df5aeb37e0
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 20:37:21.2124
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: EmJIGbQyqSrBEASqCieefQo56kD3ETLOmNW1dbztXrL1UL3gGcgSgpGveqEOA4p3KxHacQhQKb6li2qHLUJ+E/npKRsNuNA9hib0LGcyK2+jJfH5ZKy3pbzWaEy+tV9h
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM7PR04MB6888

On Wed, Nov 25, 2026 at 03:48:59PM -0800, Vinicius Costa Gomes wrote:
> From: Steve Wahl <steve.wahl@hpe.com>
>
> Error paths within idxd_pci_probe_alloc() and related functions end up
> calling destroy_workqueue() with a null pointer, from
> idxd_conf_device_release() via put_device(), because that allocation has
> not yet occurred when the error is hit.
>
> This was encountered running in a kexec'd kdump kernel with reduced
> resources, causing the "Device is HALTED!" branch in
> idxd_device_init_reset() to be taken.
>
> In idxd_conf_device_release(), check that the workqueue has been
> allocated before trying to destroy it.
>
> Fixes: 3d33de353b1f ("dmaengine: idxd: Fix not releasing workqueue on .release()")
> Cc: stable@vger.kernel.org
> Signed-off-by: Steve Wahl <steve.wahl@hpe.com>
> Tested-by: Jingyi Li <jinli@purestorage.com>
> Reviewed-by: Dave Jiang <dave.jiang@intel.com>
> Signed-off-by: Vinicius Costa Gomes <vinicius.gomes@intel.com>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>

>  drivers/dma/idxd/sysfs.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/dma/idxd/sysfs.c b/drivers/dma/idxd/sysfs.c
> index 6d251095c350..d5ffc641c856 100644
> --- a/drivers/dma/idxd/sysfs.c
> +++ b/drivers/dma/idxd/sysfs.c
> @@ -1836,7 +1836,8 @@ static void idxd_conf_device_release(struct device *dev)
>  {
>  	struct idxd_device *idxd = confdev_to_idxd(dev);
>
> -	destroy_workqueue(idxd->wq);
> +	if (idxd->wq)
> +		destroy_workqueue(idxd->wq);
>  	kfree(idxd->groups);
>  	bitmap_free(idxd->wq_enable_map);
>  	kfree(idxd->wqs);
>
> --
> 2.56.1
>
