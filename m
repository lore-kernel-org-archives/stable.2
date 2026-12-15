Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.34
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797367421;
	b=v6ZnLtbGPfwBayAN5EulKvQVMfuP/RNY5B6XrtTp9C4/hXhRuO3EKZYHSAqciyLqEXFf
	 LGYpGjcDAm+ViZ0ov3VwXiqzsiIP+frzpvTEeA8Cq9E+jwCSQo7X0E5gBMcGAUwfqSfJh
	 o2/I1+avHLN5nQjGexV42Dg3WX3StnIr18xpKXdrENXiC2/tJLlMCTZWd1jcGg/VhN6Lp
	 kZuUrXREtmpUoavq0Lcy8oaZAv8fnZfFed1PgXY5Nx765ffdVIZZDv3xx6nMmWPlGM6qW
	 v5GC+GMebBBGjCA38E9qS1IsgRVNq0jJK+IEtFjC6RduHdPwP3xPFroujd2zDgHIOgA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797367421;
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
	bh=DuR1vO3h6/a4APrL8J3WZ+ZzFJRgHylgHvSGsmBgUPk=;
	b=lQC9M4znGQ6KELEDZJRZcoN45PrsvRjP2nB2G4bSlGAWJZbOgKz5EVcmdfetvCpQyPTD
	 H6g063ZFjtDuV8WohJtHardrMIw0NRXMkYkPpTK33oyOW9q0HaFr6eTxAtIUjAyrFv4jp
	 1lvp74Rf+nefGqcheHqQI1+q4RJP1rP+k5v4lWqRYpzTO1c+/6RKlwwQ8fKa12aKEJQdA
	 GwlZLZmBKG1U6Ly5k1WdXZvvZxM9Di4n9lRk42akZg8t8y9dE6dOMtixKwiGRyl5filZw
	 ZfdTqH1e9NMfpC8v60hUPoVtRUOfDqDZt7JVEPh1pUE3L7djXOdzSFL8WcY9ConR/tQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=ky13smsJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.34
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazon11013034.outbound.protection.outlook.com [40.107.159.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7820606A31D;
	Tue, 15 Dec 2026 20:43:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7820606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=ky13smsJ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Iqf9Gotzlv2S3OEjb14y+CSrnnssQXXyx+kjsntrOoSkp8IPr9Sns5U+mgErmmsfqE+dSNQanRcfbhwE2x9Qid44FN6aV0JtVg2ExFzEU0TO92Ra5/SP75QvLSVzn3U7j78v3ZRPb3UGpPLUHlp6sk7ncAOhUAXYm4qJhynNrwzRIHdCTynhpHCRZJPe1fnV3mQZegGpU/h+6pjzeNtS+9LmeeXpVZUejs8qX6VgVqj1Azl3z3aA+MoEr+06/XOB9Hx/ICunr8ETLIlqEN8uxmwLmENf99isywjd59MH/wZEmIOd1v26Y8J9qiiy8LQXxQxeRDOWKChBxG1GoNWhJw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=DuR1vO3h6/a4APrL8J3WZ+ZzFJRgHylgHvSGsmBgUPk=;
 b=CE4cLzwc0lQjXV9ohiCuzvDhBeAD+9NTciHGeRT+X6ZPE7gnC6wOaNIn6O1Xny/8JuHsaonqopW9Z3NONBxf48yFn2dtKCblzdSl6iLF0Zormmzz6wtM6Oe8BSe4ELsnciTYqTtJ1MLw3ff+uALn6sba0BoxfYS/nNLrRu7vFg3SNJ5gJXQnS0jQVc0A9HS7kgxVlq/u386BoUBhX3gdhjUVDHsZudiOFAsNsMugIrVhr7jZryMC98RYu5EGLduPKfsykB4JhuMzU5XpuEXx1mjO7OveIyDKP9rN5WdcODiOZxWKZR7dwPUJAyJoLoyAFyQJWGdo9JoGxW1wGz3VVA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=DuR1vO3h6/a4APrL8J3WZ+ZzFJRgHylgHvSGsmBgUPk=;
 b=ky13smsJLS0g83Lxyh0Y6ZLgI+Mtj3UhmsppWm6F6xXsbOSr4MbTsjJiu4pw6EWGFZQCIaNlSyZL10YAWNN517nX5EQ/KxmukviM3ov3Zs91n7MTQRChzDVFwkEozfRQqz+6zaBH0tLNq9wDDlCyIkUHIo3JXYYOQ+0v1uc+BwuvqAWJCZMMQdHu1xx0mYEISzd0iImE10w00OzdlFs2ruRlcoslZbCbQdCIMm6py2GxL5Cx8/qIaNu+68WGRK/nGqnmRvRGHAF0yAsPABEORTLq7LNq9KkUce4Gb2koK+fzhllW5QXIm8i+LMf5WV+TLb0Vn69hHxHc6kCEh5uCGw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by VI1PR04MB9785.eurprd04.prod.outlook.com with HTTP via P2P; Tue, 15 Dec
 2026 20:43:36 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Tue, 15 Dec 2026
 20:43:36 +0000
Date: Tue, 15 Dec 2026 15:43:31 -0500
From: Frank Li <Frank.li@oss.nxp.com>
To: Vinicius Costa Gomes <vinicius.gomes@intel.com>
Cc: Dave Jiang <dave.jiang@intel.com>, Vinod Koul <vkoul@kernel.org>,
	Frank Li <Frank.Li@kernel.org>, Fenghua Yu <fenghuay@nvidia.com>,
	Shuai Xue <xueshuai@linux.alibaba.com>, dmaengine@vger.kernel.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org,
	Zhenzhong Duan <zhenzhong.duan@intel.com>
Subject: Re: [PATCH v2 7/8] dmaengine: idxd: Do not release interrupt handles
 on terminate_all()
Message-ID: <ayGmc9mwi0laxqYr@lizhi-Precision-Tower-5810>
References: <20261125-wt-idxd-fixes-v2-0-25a4691dfb9e@intel.com>
 <20261125-wt-idxd-fixes-v2-7-25a4691dfb9e@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261125-wt-idxd-fixes-v2-7-25a4691dfb9e@intel.com>
X-ClientProxiedBy: CPBP307CA0017.DNKP307.PROD.OUTLOOK.COM
 (2603:10a6:380:2::13) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|VI1PR04MB9785:EE_
X-MS-PublicTrafficType: Email
client-request-id: c9eef18c-5ffc-41ec-ab79-f084fb0a21e7
request-id: 61440fce-b60f-425a-e0fe-08df5aec17bd
X-MS-Office365-Filtering-Correlation-Id: 61440fce-b60f-425a-e0fe-08df5aec17bd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|19092799006|366016|23010399003|1800799024|11063799006|56012099006|4143699003|261009223027099003|22082099003|18002099003|261102123227099003|261021121427099003|261028144727099003|261026140227099003|261022075727099003|261022105027099003|261021135927099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	vCGE8Wpb0lzzgBS+HQC3FqtRa3wIAUpLC0gdGQ1lWBnjXduDG3Kp1rP7QKZgu8ZnqR6JloEu9ev/AObD5nksp/H+ThG/wGgqIJcY46lq0viCfPwyo8CiT2tlFIH9n8yUVDFdtAvT2QCjXyWGZzUISXlzdI/ojdhkNIBOgrUeGM6dExJuYf23qqMjytK3gqvhWRgFConvW3Z2/DYgGwyZeRkAO/mjpameuQQdyBqptru7ZQCPC0r2O0pVt2ffP95nTwAQKsEBR+yQX9F2wQgJ8zutj96OVLYM4YKdH5cqcwDdjofDv7h3gFZoAfPqJzMI567KBAnNBmSKgJ1IpS7I79DWt5fE6unGOltc1DU0FRJmHg6OucR4LuaLYjP8rUxlv46y5jN4xva8EGkIFxok23KdDqvSrLCxVsE0GoawKEixCEAr0E5mpdnBWPPjMqBH6jPIp15nzHhww8gYWTquEemyrmYjCVzTx5yNLY69eyywyP9EcMWgZb1jhNeuvVjg1WUw+jC77EDKRYJKjWdRxavgT2gH4tq0eDvSLSl4YCAHCUGr9zY4wC4KcAxNRO43qGp0uJsjrkIBRSW5Iy/encUMeihpnQYV2QC2nT86hYSpc1t3s+UQ2cq/QyefMRfqag2x7rGeAWSA/ploNQk/NX1LxLtnCYmzlQYI3R0a/68=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(19092799006)(366016)(23010399003)(1800799024)(11063799006)(56012099006)(4143699003)(261009223027099003)(22082099003)(18002099003)(261102123227099003)(261021121427099003)(261028144727099003)(261026140227099003)(261022075727099003)(261022105027099003)(261021135927099003)(261021123027099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?rzEWHVg5W7AHSbd1RnYMHKdp5KpndWyIfFulrSQp13+zVZjx1IQT6JV7Kt+Y?=
 =?us-ascii?Q?mfls9VP46x9UsTBa4k/rU1ygBsqNH85TDMO8shzq+nnovID2vg+nwU03V2Hr?=
 =?us-ascii?Q?yqkWTMTjaG0MtFSlbv5KkSndPUTvlz1NGBmtFuVGW4pdx/6lW5AhG87/fOdK?=
 =?us-ascii?Q?tLq2ykZg37ONhOx92YAsdEU9JcRqGQJj2Eq16OlhsASXsuiiHKYRLo9+MeVX?=
 =?us-ascii?Q?WBWJA8oCXpvAph4ZxYAqMdX1HhCTjaeUkzgXkY35zZiGHw1h32V27cxtRvgq?=
 =?us-ascii?Q?mNsmZzjdjqPWGvZQ/yBPljRGrWQXjhswDmcUZB0V4VF+xUspApw6VM+/7bd9?=
 =?us-ascii?Q?VRsvbZLwVzUwO68C0ilcZ5/qv+f7vekzPMH62oCjiA/EoLwKy0KFjFP8poGk?=
 =?us-ascii?Q?pGvnNqi5i2OjqqOpmD7YJbLVDLIvYWXA5smiGoElaFiRZCu4qOkH5367WFY8?=
 =?us-ascii?Q?Ui6UNCyPirTJ2I9w2h+yehJdeOoJERMyL1512kFLT24+ooZXlXJmxpiGhLpV?=
 =?us-ascii?Q?NlC8uQ43Rhh019w7ReypKkgHH80dPsl7OYFFnMXLLTXRPoRPiCzkF4kTxfko?=
 =?us-ascii?Q?gfowAP68+yeHqVzkesDqw+QJIQdE2astnyZFn9xhtI4JwdDwhDLZlqfIUI8o?=
 =?us-ascii?Q?EKvsE8i0HMEBlhU06IlvsXbv64jS0tNzXx3bfJvpE3ff+jjNzyBCnIGESpeF?=
 =?us-ascii?Q?7Jeh77Z+8RlN16+RKlHwkU38vvJkrjv5fjSxGpIvdDaM8vrKmnuvGCjV4tFU?=
 =?us-ascii?Q?tCS8u5U8Hig8Xkwqm0odqUSZFQSGhaFHG697+K1jyJZK1G+pdulyqaiz4ds3?=
 =?us-ascii?Q?ley0QqWvhkz+X7eLIPjc7oRG7pmtUB/1rJIZ7YnHxS92CqMjORDaN+dzjl2g?=
 =?us-ascii?Q?0G1zKj2dCfdJVsePDbkVhowp7OuZH+flZWoog+ah2/f23sly2M6pSf2XWyDw?=
 =?us-ascii?Q?Z5lAzX4dXTQtCfzyy3tIHwCcaqKAHvq2W/5omhaZ0n4q/ZoKrruiPJyl7AdA?=
 =?us-ascii?Q?oetCtnkAVMKBWV8s/dGfEdGGA4hi7XqLnFTbFiLQ3LovlYnRSgQlZvImB/Ro?=
 =?us-ascii?Q?1f+iXCIq0OcppSXgqWTD16cVQAY5ALvUxMvM0/pQYbjfr9+lv3rKBGq4p8ue?=
 =?us-ascii?Q?nmYtkSvzg8Vrr5Rxq8Kyf0/M2s3FcS3pc+UJlMyeNsMSum3lFbT1iLuU7oah?=
 =?us-ascii?Q?gaDZaH8am70ZcaLYHsPqXPve9KwgPbjTIDZ6FVRLblw+LXcgI1vpnIJ6Um9Z?=
 =?us-ascii?Q?uOSN3f11E3e9ST3ihU06CedpxyljMmyKCgYMv08Q7E2L10YyCwVlOmaaCHTv?=
 =?us-ascii?Q?kubVw4ivpKmd1krg/olh/CEXxJSsrArAuE4xKOTuj9/k5a2ys1AO7L09S+D9?=
 =?us-ascii?Q?6lfUoxMPUc7HJqMEqo20uNeY2Gp0VNGoZIccqTDZUZQxTuAcW2C/QN0FJjnM?=
 =?us-ascii?Q?sAThIB19zl5m+HK/Kgz3cKr+lkGC5VSFU0sVpOkO7hwnFiSwkqk1dJ6fEMEQ?=
 =?us-ascii?Q?7uhSb5FJ1+cE8GvYlvOGnfoyIYBm278Eruxu0opRWuIb+CMADIDi+hst3Xwu?=
 =?us-ascii?Q?OE7a0c4WQBy/rjhy5h+brUx6GnFWjjSLP9DvBXI9/v95/+ngfqt4REWTKaza?=
 =?us-ascii?Q?Kl39M+hVBVuNgF58hbIDFU9rWaMrCRxiVrduAufEsBGreRvAkpj+8+i6p3j4?=
 =?us-ascii?Q?g/q09z+ALuwUXjddCwcG1Tk1+m/1dyFsIangPyVj+NZRPoyujhMfR918f+aQ?=
 =?us-ascii?Q?F6moa9Fkoi9REMGgXSNvLtfLArh2Tr5Htmsg77zxl3YuydPyTZ06?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 61440fce-b60f-425a-e0fe-08df5aec17bd
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 20:43:36.7540
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: V78X+0NWdZwajkFp9S2Tr0bCl+r7rCObH4yjlZZ+Dr8nQkzRCj4U1f7ryOSxoow741nEj8hzzoLMZKZKfUdCEByLET/Y0sX58ApxN0y3YwINxNF6xNdHOFeFe4vjNvVg
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI1PR04MB9785

On Wed, Nov 25, 2026 at 03:49:05PM -0800, Vinicius Costa Gomes wrote:
> idxd_dma_terminate_all() calls idxd_wq_flush_descs(), which also
> releases the WQ's interrupt handle. The WQ stays enabled, but the
> handle is never requested again, so the device fails every later
> descriptor with "Device error 0x19" (invalid interrupt handle).
> dmatest shows it on its second run on a channel.
>
> Move the release to idxd_wq_release_int_handle(), called only from the
> FLR path, which needs both. Skip a handle that is already invalid, as a
> failed refresh after a revoke leaves it.
>
> Fixes: 2a93f5747d0e ("dmaengine: idxd: Flush all pending descriptors")
> Cc: stable@vger.kernel.org # 7.0.x
> Reported-by: Zhenzhong Duan <zhenzhong.duan@intel.com>
> Signed-off-by: Vinicius Costa Gomes <vinicius.gomes@intel.com>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>

>  drivers/dma/idxd/device.c | 15 ++++++++++++++-
>  drivers/dma/idxd/idxd.h   |  1 +
>  drivers/dma/idxd/irq.c    |  1 +
>  3 files changed, 16 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/dma/idxd/device.c b/drivers/dma/idxd/device.c
> index 131138483b87..21a0c32325ea 100644
> --- a/drivers/dma/idxd/device.c
> +++ b/drivers/dma/idxd/device.c
> @@ -1349,6 +1349,16 @@ void idxd_wq_free_irq(struct idxd_wq *wq)
>  }
>
>  void idxd_wq_flush_descs(struct idxd_wq *wq)
> +{
> +	guard(mutex)(&wq->wq_lock);
> +
> +	if (wq->state != IDXD_WQ_ENABLED || wq->type != IDXD_WQT_KERNEL)
> +		return;
> +
> +	idxd_flush_pending_descs(&wq->ie);
> +}
> +
> +void idxd_wq_release_int_handle(struct idxd_wq *wq)
>  {
>  	struct idxd_irq_entry *ie = &wq->ie;
>  	struct idxd_device *idxd = wq->idxd;
> @@ -1358,7 +1368,10 @@ void idxd_wq_flush_descs(struct idxd_wq *wq)
>  	if (wq->state != IDXD_WQ_ENABLED || wq->type != IDXD_WQT_KERNEL)
>  		return;
>
> -	idxd_flush_pending_descs(ie);
> +	/* Revoked and not re-acquired, or released by an earlier FLR */
> +	if (ie->int_handle == INVALID_INT_HANDLE)
> +		return;
> +
>  	if (idxd->request_int_handles)
>  		idxd_device_release_int_handle(idxd, ie->int_handle, IDXD_IRQ_MSIX);
>  	idxd_device_clear_perm_entry(idxd, ie);
> diff --git a/drivers/dma/idxd/idxd.h b/drivers/dma/idxd/idxd.h
> index ce78b9a7c641..f4aed90560e0 100644
> --- a/drivers/dma/idxd/idxd.h
> +++ b/drivers/dma/idxd/idxd.h
> @@ -804,6 +804,7 @@ int idxd_wq_init_percpu_ref(struct idxd_wq *wq);
>  void idxd_wq_free_irq(struct idxd_wq *wq);
>  int idxd_wq_request_irq(struct idxd_wq *wq);
>  void idxd_wq_flush_descs(struct idxd_wq *wq);
> +void idxd_wq_release_int_handle(struct idxd_wq *wq);
>
>  /* submission */
>  int idxd_submit_desc(struct idxd_wq *wq, struct idxd_desc *desc);
> diff --git a/drivers/dma/idxd/irq.c b/drivers/dma/idxd/irq.c
> index 6a25e1fd0e62..26d75d744797 100644
> --- a/drivers/dma/idxd/irq.c
> +++ b/drivers/dma/idxd/irq.c
> @@ -405,6 +405,7 @@ static void idxd_wqs_flush_descs(struct idxd_device *idxd)
>  		struct idxd_wq *wq = idxd->wqs[i];
>
>  		idxd_wq_flush_descs(wq);
> +		idxd_wq_release_int_handle(wq);
>  	}
>  }
>
>
> --
> 2.56.1
>
