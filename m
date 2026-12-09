Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.61
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796830653;
	b=Qsr72Lh1cNCLvpMJCnBtfL+OJvuhrWNgwnV131mi3UjIi8A+8qHM64ZFrrnQ174w0Yex
	 6T24MQcfIpsxjGB626vq1/zKyUE/QgUqm9qJ8P+54xL3KSgGpYDuCeZQ/0RO25i4OCxUX
	 4j9HjJBQMq3EGmpIjjhyC3O0qA5OMkhs5xf4JuI+OhHf4yuFbMGwZr4SbaIOvU+Ez8sAj
	 10bOEVeqFKy3OGpatclNxIOIsEaDjYD12shGUetx4mJocxrtMhrngT/z6I7DfI+TvskRf
	 b14RL+J6yiAAhCYfVI6A8IJWNLx37KRkzQ8cMEm44ZBO9lApjyWRnmRtLQ5gNuZAYvg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796830653;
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
	bh=oiDXaOGL4XmJzM4SrWSJpMZo/1HIOcdTeIRxT3MKuwE=;
	b=QzqFFUD0RQ0IQeK/cNTiQ0xyYQWbqxmeWb/JcGaBAN38d309CechydU+rpOqDWXD0127
	 2klyd+u2U8ePU+EDddq9qEA6GK8REax+YweNMkqVC1IzIc0/NSYdtY0sgvTv+/irQuzmo
	 V+5XQrPxLcRLHgYP9pvamSEcDus2uki9y4JIYidp2mIcbfSovgsgbFi3oqTX9wmSB7PTr
	 gw3LKHhg04ftODe4q+7r5Fm3e7tEMQb9UQ4/MOdRFosHXyeLUcSjfbr9yH5jowUtueEeD
	 bVuCzvk/KTSSUZuoRy8Bz2aM+JjuXUmcdMc1BTC1SGPKTmm/WUA5h6i7nJ2hND4HPXQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=aBedEn8k;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.130.61
Received: from MRWPR03CU001.outbound.protection.outlook.com (mail-francesouthazon11011061.outbound.protection.outlook.com [40.107.130.61])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0B06606A33E;
	Wed,  9 Dec 2026 15:37:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0B06606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=aBedEn8k
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=CCb9MlQc9ejnj1YyYUzhdHHaYlEMjPeqnxx03N5VnJcBE4RWCbZX6EvNvyN3PM9Y2zrUhRWjGurUy+wdQmMRy3lprUnyQGZ0sAA7rfZLntS5tdqBQkF8TJvJ3H9+B24hHRP4w+BwaLnMMDFCOoLU/HN5M1BAp2Bv3iDLOmhp3lcXGIKG+mpL+UrbsT8QzMxXaBM0WwOHjjNePwxieomBQGg5KsObWknKyJrWLrwv/O62bpnCOVx6EfZI9G4g3F1YJAyZbfXnxZA+UBL9bKbhJrAIydFXNDZuWLD0nN9yBxlTKq/KWd4arGG5BFj+/ObKEVt/F34bxWaIck18qAmliQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=oiDXaOGL4XmJzM4SrWSJpMZo/1HIOcdTeIRxT3MKuwE=;
 b=OWEusZBEpMSryZAW52sDBgeZ5v0hWJauR+CJZ9GqPJklB3TJQm/Ewfk43Etzkw+wPB/m2H9y8D0loLkJwSF44iw0mIyyE2Ej6k48N9SrD78tRY7OaFJ5i3ainiCMPFvVPsgQ9xu1QQGh6DDsOB3UeDQHAldx/dORjEmQpBtGmn6A6rl4nbAinkJaybcMDBpzzHVcdCGJNfspmM7rV+trCwIfXRfbttsdzJpjcS83oJhz0YCelYLbSuxKHf4ReDWfaNbJr9MnVBK3naMvhAiLHHXQDqGB6kC+TCC5g/5Bky6l7wTKNnioUULNbaD2XwCqWoPUOBzPQVBtX3/tdOOlXA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=oiDXaOGL4XmJzM4SrWSJpMZo/1HIOcdTeIRxT3MKuwE=;
 b=aBedEn8kUT4v5oXPDEk+mr/EQ7UFwIrodlPdFD4sB1b9HdE6gvZMb7Mg2sv133vCza8rMslp8CjBdG1BnBRuhFFd9moQeD0VlUKVhHHgCalkNH1sxviF/oJa3qn/2oK7D6fR+uYPWzu+2yxPVed/pMib8sTZmLlruuhsceV1S3ChbqW06mdXWMMcXHY9YxjxzAjXQxc2GzG51APYW9w9modXa47nmwb7yp6gNUrdZyry7bHKM1T46P4AjQkc4MNDWI9F0SCHyVGTHV2+BCVnpak3/gr28SjdbWJujbG2ITTAJEE2gjzDHZWCoIdTNv1PsWNONdMegRLJ2vYU6e1h4Q==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by MMZPR04MB606764.eurprd04.prod.outlook.com with HTTP via P2P; Wed, 9 Dec
 2026 15:37:23 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.005; Wed, 9 Dec 2026
 15:37:23 +0000
Date: Wed, 9 Dec 2026 09:37:12 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Stefan Ghetu <stefan.ghetu@nxp.com>
Cc: Borislav Petkov <bp@alien8.de>, Tony Luck <tony.luck@intel.com>,
	linux-edac@vger.kernel.org, Sherry Sun <sherry.sun@nxp.com>,
	Peng Fan <peng.fan@nxp.com>, Frank Li <Frank.Li@nxp.com>,
	Ye Li <ye.li@nxp.com>, LnxRevLi@nxp.com, imx@lists.linux.dev,
	stable@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] EDAC/layerscape: Allow building the driver for i.MX9
Message-ID: <axl1qGFQT5ssqZp_@SMW015318>
References: <20261209150235.325472-1-stefan.ghetu@nxp.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261209150235.325472-1-stefan.ghetu@nxp.com>
X-ClientProxiedBy: PH0PR07CA0069.namprd07.prod.outlook.com
 (2603:10b6:510:f::14) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|MMZPR04MB606764:EE_
X-MS-PublicTrafficType: Email
client-request-id: b2ae2637-74d0-43ad-97d9-b3cdc589129b
request-id: 8619f15d-6b76-40e5-af45-08df560a51b9
X-MS-Office365-Filtering-Correlation-Id: 8619f15d-6b76-40e5-af45-08df560a51b9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|19092799006|18002099003|22082099003|10067099003|56012099006|261026121527099003|261021121427099003|261102123227099003|261021123027099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	eX6F7s+FoOs9BaxpOvEaOhnJbkgOXz6m6KyvrvNXjwP8kQMPMhk29A8r3zxvMAHwNQj3NEvEBInP3yqgGtuhe16JjWE2QwivacCAnTa57Mv8Y6+GMXK7rCG7VAZ6XOpF2H5tXxrU930NJfr3c2ZOn963+QUUMOSie82YSZFU0TuMiJg7E0k0l/uZmBOf8Wl8a1UwJVC3k0TvDXJNY2lrFjiNfGg5XOwD/6CTr3c6fJlE2AYtMtPabytXd2j0/LZUOgDMxGXzyQSUwu17k5HnmctJu+1Rys33hXSwIes5p6M3I84kB3ytojVMeO4DwxHHDCGUmOpxTr6PR9coKgWX9pxh/+X3XfZ4pLQxO7hHv70qMGbxIB7m1EEDpkiR+z8hzXvnon3TKrZVuJTcYvlWEFrGOKUfuYirn5LSVIzK+JcZgHa4Fy7kUxSDV884FXNT3Xx62VGDdNx/h6BEGgwi7HJXmMcDToeE88rjWz7yoAOOT/XTLq85Exr82jeqyX9UC4YNBtHFocgTyFh7Ya/E0zrfDC8hG7z3G6Rqo5nDThHTmctT/UEPEbEXRHggfVFyj9m+kgVz8BMIVD3Y0TXInnrnxfKD53t1ud5grcpNzdzCThIxKmVEGHTmpZ6YfRVU0Srk8azKUG49B7Bta3rxmFpDctX9dtzvYPVJG8671Ys=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(19092799006)(18002099003)(22082099003)(10067099003)(56012099006)(261026121527099003)(261021121427099003)(261102123227099003)(261021123027099003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?K05pJ7EfHepSD3JB7xRsRQLWn9U0VG9zXl3VCpNRbk3Hu5UQ14UQ5A2C3jKI?=
 =?us-ascii?Q?npvBdGJPe3S+kj4wwDfTIvtsAJ+Wv6ipLC64+l48majhK4z2tj9mZ+HDrJ7P?=
 =?us-ascii?Q?Qwhzz3VTMuCVO1Q3XitaPnHbHCYFdRLHiAeOW9749VcvC9APGcRvBmuG6GBj?=
 =?us-ascii?Q?vCnBaQFfX/OmbQdlbCVm9gJgq+9yxk6SF8yy4RtFJ9BEoLoLYdHUbfzoI7Lj?=
 =?us-ascii?Q?H+A8J6y2lePTAlMeV49CReJ+vp+YIqhb4VAi2VGRV7inXOu9R8rpVw3sPp9n?=
 =?us-ascii?Q?ZwWJkMzQ6H3aX0C1wQhIhV9dOEYoMZmiRdyXCCwcw6OKauHZVRqWqq4k7WNC?=
 =?us-ascii?Q?rL++a+S4BEOIehuz4nuGa61INgwSIs1Bpe/n+a4j8as/TyEMJn/FhpJ8lX/B?=
 =?us-ascii?Q?x5E13elJ4IQvdpnmxpquCdsS07V+L+MkQuepcz+WkGHjPAJWuUfQyjlPSImK?=
 =?us-ascii?Q?mzZfwuqJca01d0VIHSKWs+TTkwlvseCi64syofLqrKg79jW4RBhe0OG6b+DH?=
 =?us-ascii?Q?kfpvgYxsEHudDJIDl1gq4zhesRr0SMKr4GzgNKl0+uWm5id+9YHXETuyl0JP?=
 =?us-ascii?Q?1Tzggwd1dYE6oDcGq7BsONbjxCblqW4AKmaZ2JbTw48omxVtdb7lmRsRckKx?=
 =?us-ascii?Q?gHO2okxewWS+lyUVPmbhE4sfaUrFR5BJ6FlNFsSo3VKeb4xFhXHuqE6RB8WZ?=
 =?us-ascii?Q?Rtc0fDJW0o6EGtS0EK5z6t+nA0+Wq5yRuCYu1aGDkEaY1/ics4sQAZLgC4wN?=
 =?us-ascii?Q?rFuCgg/Jq8GLCmds/1UtmvNRPX0r1/FHotTaf1dBDtPp3WpP64Ritb9RlXmf?=
 =?us-ascii?Q?3fmW16JvvbkniX458lUMafwn70uRcZQfzi9DVlk22RXMtBTy2mvVF0bTQygy?=
 =?us-ascii?Q?+ubGvRN7T3z5utBRsFiZGsHLpiVj9PsGmP7H1LEWQPG7yaEYVz8DsIlHxKhQ?=
 =?us-ascii?Q?+EC6JyDNVs+5xwq8vj/biBdOTykkMVagSRZ1AAiwle+sOROiyE9OQVEF4z0X?=
 =?us-ascii?Q?r2TUFlULopWVn4SuWIALVyPptQBwMc+SOgudD1Q6cKc8R+jHIpVQ/hmpvsi7?=
 =?us-ascii?Q?OOIi/wDE/dRf1PKr0sAmOiUWeAxxPf7JG0GptyrEseWFgtxtb6z5GkR+Py9N?=
 =?us-ascii?Q?Yh58q6MFJO230Q+5a69Bnwv8TJJEVa7dFHVgufGZKwdxFJyctwfRUemeEF92?=
 =?us-ascii?Q?ohCPLAGDOxWXZ0KbBefB6nErCyihEIdExd6NB+/k6+pjIAiL+PMLaAwtSikw?=
 =?us-ascii?Q?eNNaDDq5PBmcWK2d01jNl5L1dg0aODnzlybWFbVorrIpfSTX6lmjDvpSCXqt?=
 =?us-ascii?Q?h8YUghfSOJIWncX9gNPKbEUWg0GUlD5hb0lIaCRNGdahynooapbXhSWyHkZ1?=
 =?us-ascii?Q?rzSOox6E6VsRkUdhFXPyIYtOeRhb3KB3Crzohbo8oPdzsNrIZQdX4SAmJ31O?=
 =?us-ascii?Q?KgZXapmsFXatKQtBHs1kAbrXotYwxhe/a7/wLZOhZD5mHmJS3qJ337mhSP69?=
 =?us-ascii?Q?P2C7euzC+C8XLA89BiqF177KshuQyV436z247bfLvRtcR7ToHvOgJUIPPVbp?=
 =?us-ascii?Q?qFMVezZ/diOYqFCUjgYwPS945hqDkOjOsHXhZFS8k+bQf17wzAa4RyEfawpj?=
 =?us-ascii?Q?HvBYpodV7lLYwHSDh+OWoeaNFZhknB1I03ZmX8iSDyUYId5Mf0xpT8L2eGsY?=
 =?us-ascii?Q?8YZgj45e2+j4nIHLdd8ZvwFrbjCsQ+mKd1V/lOzA8HS9EtWJX4VXcZlE3X3+?=
 =?us-ascii?Q?E7EtKHdKmUQTm3fJRi+lv5UuKneV1gfb04WyRxDgqPMl+przF2s/?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8619f15d-6b76-40e5-af45-08df560a51b9
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 15:37:23.3115
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 5Rb0oUk7K6SEBvfm0PVVH+9kVMEe/5yY/3yWTdLUUaab6FIfxS2FV3amQIrNULyktYeHKx3HICO/pQI8AwwEqkQQnqVnrpVSaGTJZRPzm+vdfdqCOB2qIrLEtCArDude
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MMZPR04MB606764

On Wed, Dec 09, 2026 at 05:02:35PM +0200, Stefan Ghetu wrote:
> From: Sherry Sun <sherry.sun@nxp.com>
>
> Commit ddb8a8a022b9 ("EDAC/fsl_ddr: Add support for i.MX9 DDR
> controller") added the "nxp,imx9-memory-controller" compatible to the
> layerscape EDAC driver, but EDAC_LAYERSCAPE still depends only on
> ARCH_LAYERSCAPE || SOC_LS1021A. A kernel configured for i.MX platforms
> only (ARCH_MXC without ARCH_LAYERSCAPE) therefore cannot enable the
> driver, even though it supports the i.MX9 DDR controller.
>
> Add ARCH_MXC to the dependency list, as done for EDAC_SYNOPSYS and
> FSL_IMX9_DDR_PMU.
>
> Fixes: ddb8a8a022b9 ("EDAC/fsl_ddr: Add support for i.MX9 DDR controller")
> Signed-off-by: Sherry Sun <sherry.sun@nxp.com>
> Signed-off-by: Stefan Ghetu <stefan.ghetu@nxp.com>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>

> Changes in v2:
> - Depend on ARCH_MXC instead of SOC_IMX9, to avoid COMPILE_TEST
>   enabling EDAC_LAYERSCAPE alongside EDAC_MPC85XX on PowerPC and to
>   not tie the driver to the tristate SOC_IMX9 option (Sashiko review)
> - Add Fixes tag (Sashiko review)
>
>  drivers/edac/Kconfig | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/drivers/edac/Kconfig b/drivers/edac/Kconfig
> index 4c70729..82f90c8 100644
> --- a/drivers/edac/Kconfig
> +++ b/drivers/edac/Kconfig
> @@ -322,7 +322,7 @@ config EDAC_MPC85XX
>
>  config EDAC_LAYERSCAPE
>  	tristate "Freescale Layerscape DDR"
> -	depends on ARCH_LAYERSCAPE || SOC_LS1021A
> +	depends on ARCH_LAYERSCAPE || SOC_LS1021A || ARCH_MXC
>  	help
>  	  Support for error detection and correction on Freescale memory
>  	  controllers on Layerscape SoCs.
> --
> 2.53.0
>
>
