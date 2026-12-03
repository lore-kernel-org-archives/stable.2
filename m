Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796320137;
	b=cma929ikpHdomDEFWS6D/6VPP14az2Kho9T6eA7DaSwmKi/CFs+YVWWLZxyhLkaCl2Vn
	 OOTbPfB/uErh+Rdrn0HxvJOg3iyPbTcT3GniY0jSow3XttEkGlKO1i37R3Bzl/GlCm0A6
	 sIAtlrJC26dACtovSFcmF1rJKnMi4uegsi4bEqIqlYG0c60PD4L1XGRCr/y5h8h8W3U9y
	 S21IVtitkdENTStOhyHBI4SnAjsnb0AS03MhNxvtxndXarUpx1BICposPaJQLi7EETklL
	 orhttPcNDLMCIKd3LRzuaoS6rJZZhPvbQdU5i0dpGGNN/c3UHAQeDz34EF+j10Ac2nA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796320137;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:Cc:Subject:
	 Message-ID:References:Content-Type:Content-Disposition:In-Reply-To:
	 X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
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
	bh=u6PNm2UD4lKy20oY3rh3o/YWRCuCl9J0C5Gp2jAS1RI=;
	b=W/aldqqFIooCFAhque0czdVdMU9bAkHm+rnb06yeEOj6yYfFbTUGl/LUM3Qgu6weSswa
	 7TpI2O5M6o94RzoXNjVvzEwVUyzoMNIgZLWF6lj4pb7skOtcqzKT2nEVVUnSBXMcV3GDn
	 Ihiush4Nituoo/ZrqnSqO9THMWEQAC4EVqeXd9wVTF//obYDzyBGeUbuHilWaY+NzRwj9
	 ZGjrD09TpLEm9ELZS+MQLn/hjgovV0NyYkuFlnST881b6BoXaE8+5hWyqCXN5h3xOlvGG
	 kfn+sqLMC04/GRnuMEHfsimQfzzTeUUy611SbgCh6C24JY9po2aMmAC58bg5+98+oDQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b="VoW5n/lc";
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.11
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazon11011011.outbound.protection.outlook.com [40.107.130.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7979B606A322;
	Thu,  3 Dec 2026 17:48:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7979B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=VoW5n/lc
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Ej2o4UU0QplnQiixw7ruqmkoyl5F+NzRBi6vT/YtOAINd5OnAefYRecSiSBu6A2cQHRFPhWOkMLHZmAHcKchqhQxogvpc77FW73KUxUnTn/kVsCvIc2kmWYYoLxNTsG5YbEjyzkDA22FL2gBRSVh8dYTlsUivWbW7cekDfDkM5dnlxcN0P7PFzhl87lupxmLugYJDrspLG0Oj2ZtmUYvbAXzoWGDpjvT+nUVwFlFF+cOPdQesZRKdfII5TWeaHepihicmxW2XDQxjbFQENkTq/oJq+3x0LVnPmkPAa5KittHkLsGddY3OItWeUiZobXNdzS7J/HVPm3tQVkLjALjsA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=u6PNm2UD4lKy20oY3rh3o/YWRCuCl9J0C5Gp2jAS1RI=;
 b=Irfp4FoYVrY2Au2n00yho52iaONrkUS36BuX8O6PlS8N5Rng+Er6XQ987IrIxbp4mv049pVed+1HwAoglZrXqHE6iWrFAKCdJL5TRwIE5YQX6Ok6am7L6M6+qblVVGYR379IQkTDkHwJvEsKFt5OhESz4LAIL8ghJS4yF5pZNO66ARWjAhLw2UKdV69pwvqI8NmXRGbc11uKALey46xnhLH5Fa/xqckYh4YqCHRYE6qrY9KmCu6fbDYNaniwQk81WqCI1WmxHC6GTXN7OdoSwxkz5xUmfoCNGLSDy4hGu3HiXF9WxJX4cTFnigO1sh693WQpkzIVGRhZVasEPWE96w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=u6PNm2UD4lKy20oY3rh3o/YWRCuCl9J0C5Gp2jAS1RI=;
 b=VoW5n/lcHs3xp3KAYrNlPn5p5vsaQRJ+IawUHwfkvLwwfBCoHQEyvng7fmUcXqke/A65pLZ24fbhbpF6MD9d1ztf0JzV/TpHFixHL0kGsDvIwawC3EQTk+uUcSzFYWe9dtNGrPbsDMJyYKrEOkq3B8n7pHoedY23mdmzwLr/Xt3ETrIxzKteAfioiniEPQ09TpDzMR20NllkADFp60kVgzpb15smvL4QjnacSsxWZKA9kUxlKo9Nxy5oMylDdt+e3Uxi5f/UMuHO62gTQJ4WoDNV0WL5Za+FHrcPy6eLujgsFawQZwXrwQ9YyN6jEBLWW3ms+YRVmZMYJq1Q9X1Jeg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by VI2PR04MB10764.eurprd04.prod.outlook.com (2603:10a6:800:271::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 17:48:53 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 17:48:53 +0000
Date: Thu, 3 Dec 2026 11:48:46 -0600
From: Frank Li <Frank.li@oss.nxp.com>
Cc: Vinod Koul <vkoul@kernel.org>, dmaengine@vger.kernel.org,
	Vinicius Costa Gomes <vinicius.gomes@intel.com>,
	Dave Jiang <dave.jiang@intel.com>, Frank Li <Frank.Li@kernel.org>,
	Fenghua Yu <fenghuay@nvidia.com>, Dan Williams <djbw@kernel.org>,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org,
	Frank Li <Frank.Li@nxp.com>
Subject: Re: [PATCH v2 04/10] dmaengine: idxd: refuse a memcpy longer than
 the WQ max transfer size
Message-ID: <axGrfhjZ3tUwQ_JI@SMW015318>
References: <20261130194721.1900266-1-daniel1.byrne@intel.com>
 <20261130194721.1900266-5-daniel1.byrne@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261130194721.1900266-5-daniel1.byrne@intel.com>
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
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|VI2PR04MB10764:EE_
X-MS-Office365-Filtering-Correlation-Id: 0fc778b6-092d-497b-50dd-08df5165b200
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|1800799024|366016|23010399003|376014|4143699003|18002099003|22082099003|56012099006|261022105027099003|11063799006|10067099003|261026130827099003|261022115727099003|261026121527099003|261026140227099003|261102123227099003|261022075727099003|261026135527099003|261021123027099003|261021121427099003|261021130227099003|261021133027099003|261028144727099003|261022113327099003|261021135927099003;
X-Microsoft-Antispam-Message-Info:
	HFwe6P4jtQJt36e3D07qSxlXVa/dVDEtaCPSMu7YCuHpilFST8o0qyvYie5JjuayPuI0animFBE4OQjGDjEIBAFKd/HgJ/YddMimpsZvqP70MyhPdD1dveUUvvgZn9xL+AGayxBxkZhI//9aGRNRfFAUQAy/nqP1UZCK+2fC02HLNKtLnvYYt3fLspF/FFPeta6r5E7GvEeSJOVQ0r7NiAq2lDFZeB1ZCmLBCKgIfbpfTfu3TfS27Mq50yP/RkeTnNXjBq9W+1GOIdSTlLZSP3uqDbVEikVKoAO7SoaUlL0zOuzzEONVtjPrFU2Kpg9VKHdtorGMFub+xJihI6Il+Zil/ErAGh9dtN7hy6AcvJFpyqQSbMKqYe1LQKqbHWl4Vm/PDcaugwXzUuUHQ7RAUMdjCiNiiekoh1hPPW093xqS9i9wth5c91tAajR7wckmo4AM1209Uj+dFwTANAZp+9LlOcS+yjCnC+DSl5HnR7M55WwTmXhLvmWmOgDggAGqFxDBfgtbvyiLqAFZNWNLe31FWaKr8Nb5K0NdMZHuTwhm4/DszhYTNuyCSPH8WrOErDQ6cCEQoYZoSgmKWfuzdfw+f3x6b903fcg0jCw7pnhVdA6fpQsVt6NinzFzWwHgoXeH9/JM3Z+TDdqOI7D96Y5Gec8dcBYkBsi3Q14/FvQ=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MI3PR04MB12438.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(1800799024)(366016)(23010399003)(376014)(4143699003)(18002099003)(22082099003)(56012099006)(261022105027099003)(11063799006)(10067099003)(261026130827099003)(261022115727099003)(261026121527099003)(261026140227099003)(261102123227099003)(261022075727099003)(261026135527099003)(261021123027099003)(261021121427099003)(261021130227099003)(261021133027099003)(261028144727099003)(261022113327099003)(261021135927099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?zdgXrWGegt/epAaxfwVzgZjEqLrZGjZDpW7iRJ5fOYLSANuQ4BiieL/PKkev?=
 =?us-ascii?Q?ziyEyOGsOb8KRcmAzTME62MRVVhMnwD21pyTMRZkjS66eNzoh24Go4TPdk9V?=
 =?us-ascii?Q?ZrI1ewZjghPCn7fj+ACeCBCfDS5kZXqNXRs5k4Xi0Bt58DFNIozdZeg3WQ4o?=
 =?us-ascii?Q?M9/vrQxH6AWq2yAL37BC14ZskjYcgdAMgQ5pcrdebkvtlJvMWyiaycx9sYye?=
 =?us-ascii?Q?v7DTBpccO5OWbar5q8VI1qag66gWGH4o56ynKI+2Kq5acpiyuNv4sCX9vK9E?=
 =?us-ascii?Q?VTEKZoujmgRXaSbRX9AMsl5ou13jiKNj1srXe1CB6iLEnv31BSgwePqxNCwR?=
 =?us-ascii?Q?lANWI/GoyO4uRDJE9koYmPLL6kHvuM+ja92/R8vV5JJkHo6lkfQTcln4vFXE?=
 =?us-ascii?Q?JPTP8P5xUUun0wbOQFiNNIXVN0ZSPPEtMGje/HW1aEWbR3DVcy7CrjU6V7xn?=
 =?us-ascii?Q?yyFTbHPHa3lgx03m3CUo9t4ccgHkh6kQpxMTAsjaRy+qd+3VCGra3ZqeiBZa?=
 =?us-ascii?Q?U5s9B23+gYwwmly9CEVguQ4wz/yngI1RcYr3S2VziVyuA9SkxK7qRPOyC0+c?=
 =?us-ascii?Q?a8SluGV0Y5Axkp4bnBGyylm6qFlwmPBBYi0zO/erGNsTNh8nbeIizj4/PqrH?=
 =?us-ascii?Q?0jX6W4JJeLXiLMyoT0MTK+XPl9WCKPN3Ip412uuKBdCE9AeHg8XSkKINdiCm?=
 =?us-ascii?Q?IL2ShRfBr1PwxMa2smXnnMyyvpSTzz0xhi/5e0hD7bxaF4njxHLszUfrWd87?=
 =?us-ascii?Q?EWCxpCAy9U8RADCTYqJ1mK5INgUUDq624sd19jmdG/BqvEU1HgqXpDwAhBk6?=
 =?us-ascii?Q?Heg7yvvFy7z1Q06c83iU3fipHJ6g+uBopxqD6KiAHUIqFTZXJ2WosfVjk3OU?=
 =?us-ascii?Q?YNvzRGmFVIoKGEn4hyR/9NO81OzbZ3MXQP1Yi2xgyLq0BQ+oJ0/4Omq9O2oa?=
 =?us-ascii?Q?85o3nBegvRNuqVKOjfeEQsqs4HbJZ65AxyBGyBW6toWhmcueLSTQslkLl5Lh?=
 =?us-ascii?Q?ocSY5jW2SCIgSr3+WCQMsJQduescVI1X8mJolV59bBSSm3utN+scLenAPq8K?=
 =?us-ascii?Q?JeWOqmHdcj/5zCSNRR6grihGGeW/+U+OgKjQAIlJjA1IxzVRIcJBU1hibECB?=
 =?us-ascii?Q?nO6tS/AYi+fJcT6Wtl0xsf8gnwnbKYdDi+pu29NEhxzDYSA4CZHNZ0zfsiWA?=
 =?us-ascii?Q?F3mrTBslLMefVp6NNKK7a5NqKGZWK9u1ea0Uyu15/fg+VNyFbjSSbAUm7mM0?=
 =?us-ascii?Q?7GMjh6Lb0q/JeOGm4wFVvI/cbxm0Inpy/NTbBK4XmLgjNOTSxdP9H3baWfL/?=
 =?us-ascii?Q?fvx9XY2dGN2rdU+jx+iNgbn7UaRXZgVYyt8kCErpXj/WbJEjHq3eVEcAVz50?=
 =?us-ascii?Q?+uwIm2ge6tNOU02crcUoBX+raHxikFUoB1hAMC8GOMjodf4D7GE7I/QNaaEf?=
 =?us-ascii?Q?H9bKZXs5/sbEJxe+O969Px7Jb93QivNu1r/VCF9KbbApHyVc8eiWM6AJuxfP?=
 =?us-ascii?Q?Xgv6Q0NJHYfLxYOOMePVMCC/WLJtMX5OiDPLz8kj9V8MkziOUubZm625R4yL?=
 =?us-ascii?Q?N8WGUoJ8MfH3Qi1GY4seAZQseNYpCRj8vyJo5CHjMH3HPoKS9w+HtV6APcVF?=
 =?us-ascii?Q?lQzb6NjK8pK29zaTpimUQF+SbCx6V0djsTrT6vI3DyiGPaaLbfBs6TOx+lQ8?=
 =?us-ascii?Q?oAMCHuSLe8RANbaHKijn3GsYeQSBqavaECT+MZ+/yEVMciXmJgLRdS0DUz/4?=
 =?us-ascii?Q?VFkPjJRp0LgyiIHOlLso5JLioqep31fDFBb9QdANM3XbYdqzx0JG?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0fc778b6-092d-497b-50dd-08df5165b200
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 17:48:53.1869
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: uByyX6Tr+ObGnQ4IsDD1nw1wNIaWZavkJJXfNnBSyv+2vyNUCzLiv2+tz1V4piJyEHmP8mLVDg+fOOXFMPJtXch6/DwoQ7aH4nVMGtvdyQ/88iZuStFj4HgxELWGzNvu
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI2PR04MB10764

On Mon, Nov 30, 2026 at 11:47:15AM -0800, Daniel Byrne wrote:
> idxd_dma_submit_memcpy() checks the length only against the device limit
> from GENCAP. Since commit d7aad5550eca ("dmaengine: idxd: add support
> for configurable max wq xfer size"), WQCFG is programmed with the work
> queue's own max_transfer_size instead, and that is the limit the
> hardware enforces. Since commit 92452a72ebdf ("dmaengine: idxd: set
> defaults for wq configs"), that limit defaults to 2 MiB.
>
> A copy longer than the work queue's limit is therefore accepted at prep
> time and then fails in hardware with DSA_COMP_XFER_ERANGE. A client that
> sets only tx->callback cannot see that error, so the copy looks
> complete. Also check the work queue's limit, so that prep returns NULL
> and the caller can fall back.
>
> On Granite Rapids DSA 2.0 with the default 2 MiB work queue limit and a
> device limit of 2 GiB, dmatest with norandom=1 and test_buf_size=4194304
> reports a data error for every copy on v7.2. The destination is never
> written, yet each copy completes. With this change the same test fails
> at prep, and copies of 1 MiB and 2 MiB pass as before.
>
> Fixes: d7aad5550eca ("dmaengine: idxd: add support for configurable max wq xfer size")
> Cc: stable@vger.kernel.org # 5.10+
> Signed-off-by: Daniel Byrne <daniel1.byrne@intel.com>
> Reviewed-by: Frank Li <Frank.Li@nxp.com>

when respin, put your s-of-b last.

Frank

> ---
> v2: code unchanged; Reviewed-by from Frank Li added; the message names
> the test device as Granite Rapids DSA 2.0.
>
>  drivers/dma/idxd/dma.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/dma/idxd/dma.c b/drivers/dma/idxd/dma.c
> index 9937b671f637..c116416e10e5 100644
> --- a/drivers/dma/idxd/dma.c
> +++ b/drivers/dma/idxd/dma.c
> @@ -115,7 +115,8 @@ idxd_dma_submit_memcpy(struct dma_chan *c, dma_addr_t dma_dest,
>  	if (wq->state != IDXD_WQ_ENABLED)
>  		return NULL;
>
> -	if (len > idxd->max_xfer_bytes)
> +	/* The work queue's configured limit is what the hardware enforces. */
> +	if (len > idxd->max_xfer_bytes || len > wq->max_xfer_bytes)
>  		return NULL;
>
>  	op_flag_setup(flags, &desc_flags);
> --
> 2.43.0
>
