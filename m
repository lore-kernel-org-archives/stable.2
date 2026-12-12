Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797077478;
	b=Js6xvcRCImkGtEb12qALKsVT21nkotozvV+7p9/+JQmzrXcIHconQTIkXZ/a/3rvUrht
	 y5PdhXHckktufUvI2yewEnYSBH25dgWGzcHvG2OPdOWLc9l6u9/I3qhKg7p/prrmH4MLz
	 b+FAUFURnDwlMTFbCAAPMoAQD/LlL42gHOaxWTGZeNR/BPjp1ZtteRmd6Zql+HCofiLWZ
	 4wTGJ7GZhIOq0IL7UsF+vcOvV1iniqJfVc2EgkazXSZ9/1z+jswKQwrrTLRQV5mBcxd3K
	 zhrC8BaujpYv16VM07iZtcymd0eSdpileg9FfRrFq7L7HD4z5qSwpUtm+bmCDiun9aQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797077478;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:MIME-Version:
	 X-MS-TrafficTypeDiagnostic:X-MS-PublicTrafficType:client-request-id:
	 request-id:X-MS-Office365-Filtering-Correlation-Id:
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
	bh=jKLzCyUw02pHn8mFrvd6se9w//T3A/jQr0RHBsAk0Jg=;
	b=1FDV9gYD6eh1H2WNIkGMr8aEJFYG4rK+attFrenI5uwxElkt017skrYDxP2btd4zpsvL
	 HBMRLgpepAcgKHOP+6Mr7N8+OYXmARN3g8XrkG8nZWwzJXTTjgzK7ERQqKmErBRNJpqB7
	 2vV67pg15jwdiUwu1FuOuMzwPJA4NoyrtW1kkf84PSgpBarcgK0+ufJsWMp4OWspC+dj+
	 B0pj+ZGmyKGZt9Xg6tCjjrsK4G4kCyf8oOcwpQirzR9HB8yBSpDHOeeyHwFpITlRub6Q/
	 86WeVbH+6xRyDT+fKj054XYltw9cwWlWJElymAsvMUz2GEYVCbTrQRYGbfItGhnhiAg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=N4ofW3c5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.51
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazon11013051.outbound.protection.outlook.com [40.107.162.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8B80606A325;
	Sat, 12 Dec 2026 12:11:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8B80606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=N4ofW3c5
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=B8pDLxzQ0HAYI6X3/IVyBaHPd0wfgM4W5P1B0EBk0t3W9GUuIlbeSctlxy/kEJoUWZeZ/zx3b0P1+tfJNFtXAxM2KkYTslbF0yrAPtDDgp0NcGzJspLS3ViSWAgtASHof1q65tlKA0aF0miAcNUYHiLFhGKVEmgaE28fBmQQzElk6bq/0nDNNlQyVWeZZkOXOXfkkTxKBo6ROeOxAdO7SSwinqUOkFHPYntIEjVWtujJZ2EgdFWXa5OnKx161Zff9/oCuPfvemFGPlP1Qr3jUaKXusiO+xrQJKViP+9tnAmXVwbZk69j82i90u7a47zAyYuJmh23uYV/m1qn27doVA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=jKLzCyUw02pHn8mFrvd6se9w//T3A/jQr0RHBsAk0Jg=;
 b=hWGVTMrWIC+q9XuvbOS2hlzALExcpLOPRku90UhwY8LAu70H+oeiMvIVPWl7BEq4Y7piPNDKgXpAKmhgF+G6P8j+ZF19oCsV8QWeyzaYT9nu8+V/UGMZznvmv16g/MwuTJc4OJUe2rndGsVa2rCwbcoS8U1hv35WP+VBO3+6E+8Q1eNsy5Sxz2WWSeC11OYz/IKvrBF0oo+4jbuDO81M1GNGOWg9q5D0Ptt/v7BNDleMzZWsoh6RaRuSNZQYgy6EJcvbz/BuT5BdtOawqdq8CFlUTW85y+oDd6s/Oz/dd2kFRQjEtDY3SWEQ0Ji2cyGthyXQzvsXBvfCmzZTD6ol3Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=jKLzCyUw02pHn8mFrvd6se9w//T3A/jQr0RHBsAk0Jg=;
 b=N4ofW3c5Ojj30IEktrkByH5BwPy7DKggxf7Wa3K3Ojul3+XlyM2Ma69B4Q4SfOfAfd3t9qlyoR6kw4ZEBbEZR6Tyum8/Zn4tjOvThcxs/rXiQ5iPtcG8HQWJ6GHtdj3vYH4wLGrggapOi3aITgnCpBapRuv224u0c+iL8bTI2frbnUGRDsWxafGVKN9BVEp6sghw3dhkLgeqhFWIcTy9cCwAYbJDt9wOX+n67WwbYf/zeNOGIB7RWn86tWBLuenxt+M8XHAi8RcMm5GueCBiOHF1uFoXAOj14lYKTZaRtghAN2AJmYowpm7kVWC3rQFxFUQFTlLb7Fvn1gcY/2jDUQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from AM8PR04MB7874.eurprd04.prod.outlook.com (2603:10a6:20b:24d::9)
 by AM0PR04MB6915.eurprd04.prod.outlook.com with HTTP via P2P; Sat, 12 Dec
 2026 12:11:13 +0000
Received: from AM8PR04MB7874.eurprd04.prod.outlook.com
 ([fe80::ac38:1699:6f18:c5d9]) by AM8PR04MB7874.eurprd04.prod.outlook.com
 ([fe80::ac38:1699:6f18:c5d9%5]) with mapi id 15.21.0709.009; Sat, 12 Dec 2026
 12:11:13 +0000
From: "Peng Fan (OSS)" <peng.fan@oss.nxp.com>
To: Frieder Schrempf <frieder@fris.de>
Cc: Peng Fan <peng.fan@oss.nxp.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Shawn Guo <shawnguo@kernel.org>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	devicetree@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	Frieder Schrempf <frieder.schrempf@kontron.de>,
	Oualid Derouiche <oualid.derouiche@kontron.de>,
	stable@vger.kernel.org,
	Eberhard Stoll <eberhard.stoll@kontron.de>,
	Peng Fan <peng.fan@nxp.com>
Subject: Re: [PATCH v2 0/5] arm64: dts: imx8mm/imx8mp-kontron: Fixes and improvements
Date: Sat, 12 Dec 2026 20:07:34 +0800
Message-ID: <20261212120735.1641323-1-peng.fan@oss.nxp.com>
X-Mailer: git-send-email 2.51.0
In-Reply-To: <20261210-upstreaming-2026-12-dt-fixups-v2-0-75a389055afc@kontron.com>
References:
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI2PR02CA0018.apcprd02.prod.outlook.com
 (2603:1096:4:194::18) To DBBPR04MB7883.eurprd04.prod.outlook.com
 (2603:10a6:10:1e9::23)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM8PR04MB7874:EE_|AM0PR04MB6915:EE_
X-MS-PublicTrafficType: Email
client-request-id: 0883f2cf-d14f-4943-a6ee-6adede4a34da
request-id: 74104ecb-1ea5-4a5f-48bc-08df584903c7
X-MS-Office365-Filtering-Correlation-Id: 74104ecb-1ea5-4a5f-48bc-08df584903c7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|7416014|19092799006|18002099003|22082099003|10067099003|261009223027099003|261022075727099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	VpEVV058bRJRTQbk6LOImMi0kxmK6se3YLfWnYMijm6RYKwie79Sd469dkQVlT5i+aqfKx5SvqNn2Be3veqfPcLBp/l53SL77f/OAOA2u5+Ieart0Hj3wWTrbPksKYFd1AkAnspYEreawfGDerSjgaZ/xywS/r8pbptKHS/Nl5NzHq8sW3cPxyg6TG5sQ9P3dTyNmadTZNmoh7E+g7F/6ik3W+QusQhMYV8tdw1ldQOfl8OGsfxJ+veBA9gaQSYdXR1fHWOxE7pJ6FUU08TkmiJVxqf8546+zBszF/w6RuofhSJYrx81HyGnP/FlRn6rkYL0f0Rj0gKZbpWLERKeYaNKQ08Y7nCVOHFA/cygAwC2WJnHd9nIQEqkSuyvHI+Scf5TqmrzfF9F/Gfy/wS1l1e+G69QMUntX2crC+Gyll83QFMakJjg4FHMDMuH6uwJPycFzOxfs9hnpvNdqrbgFqomhnYZiIvNOlAZ3gppLN1trX4T6/k8TEWVDTNdlnpQDHhFJknxPYHBcAf0mfVFoC2g5V15JY/oPSRLegv/I1VRj8H5qSKTgfmu90bBXK/ZxAq2FuuKhXUaexjGoJnfRXALM76bhM5oEbbmjEqZw5LXIn2ECpOw81tPtJWCcjLu
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(7416014)(19092799006)(18002099003)(22082099003)(10067099003)(261009223027099003)(261022075727099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?e3CA/QJIo1F7NhGwIB/Rsjrib+Wu2XParHJhnXqLnez5srXsYWvHfyIqQzCN?=
 =?us-ascii?Q?zm3dGGCuxhAawYPLC+pBuwsOGWQXLZ+AQD29HNU/i2bVxzmcTc3vMzN3/hvT?=
 =?us-ascii?Q?fmPob6kKjelAJ60qIM4hZsDpNjP8UXavJfT1dpyWM+34mJAqeRbrI5AMID+B?=
 =?us-ascii?Q?S93WDNlXALME82nGjSEAf7GpxDKAuxgf175Ce3l7p2MbnLQHmUrYlDRuO/Xn?=
 =?us-ascii?Q?3SkNV0oRuepBhZ/YmW+uIQWsTDji33ui+DQ9zuZf0w+e9HG+w0QgJ7Of9jha?=
 =?us-ascii?Q?7wYE7zKlR2Ag68onzwV71Nv84ucqsdpLNdxcUgpzejZW7GefPcFMC8KoEjDO?=
 =?us-ascii?Q?gCn+wxiDVw4ggCZQqwBl9DbJ5iTpQIz69pOPbR90lCNSlVvZN3seVhtybQQN?=
 =?us-ascii?Q?uVLc7BFuDy4cGsKS9tR/9hlDobT6DiH6Xd7XNg/JSCKFEoQti/VyJG6utC1z?=
 =?us-ascii?Q?2Ed0BL9dfZRM/tAVCElcUi3WGLDmYVtPh3UnhLd4q9tMIWRLtDSEPu75iR4z?=
 =?us-ascii?Q?gqG9UxT1kSi8UaMy9yGEhg/1JANtCzXj6ewMFLnGLKBa3ZiMxwr2yGNXD8K7?=
 =?us-ascii?Q?OFvdJuHBHAP3w+3IR813UnHJC2NSx0jkmYwFkL463FWGPVJTbYQKCUa0gKE0?=
 =?us-ascii?Q?WHKK4b1FwsUwI1KGTyvqPgdPjEfiFRYU+kE6HckWobwtQ6O0F1AdvROfrDv+?=
 =?us-ascii?Q?d+kB7ght36PTnk4Mb8DNE+GbCWbSF+G4Ch9Ho7F0tclVU7QN3rex3VFhhZuv?=
 =?us-ascii?Q?GdNd3I0aW/dm6KPo70QFNxTrfDl1DgMicfvfc9AuOlxed30YbsqlYHdUp8au?=
 =?us-ascii?Q?ZweU9LTYynrtdJO6orj88DA6GrM+Odw7rwSDE8pQev1SDXwZvZrl/GRGzQNk?=
 =?us-ascii?Q?iTs/XqdTHMnug8Z8wFto4R2u7Z0mD3+fq1fKWtaFq8m76MH0lt2oWZwto2of?=
 =?us-ascii?Q?G+DNB8lfNLkKYj2ORiZlSyWR8g7ueM52U61Wq6OCULx3YZ8HZ4VJNrVMCpff?=
 =?us-ascii?Q?zMEeAhXyZEiqDLZojKoF6+XljL45YrTQ8VtGuTpUFo6sMQI2ITYAzKPA0UTd?=
 =?us-ascii?Q?rV582M7FkuBLLjoLd40hFUmujed0EId16DLVX0nCRMNi3Zfg5jq6JDzStSIj?=
 =?us-ascii?Q?jOnzoY9BOUuTNqiuLJqdkO9x6nYDd+Xhe2L9Mvp57NPsic2Fsf4PHC9FQvVM?=
 =?us-ascii?Q?D6HaSvdbxJ5w28e6OZsU1jPnVAXOLSfhZODM/tpOW5CVxfF4Tvso8BPO6sC8?=
 =?us-ascii?Q?palRFNyoZ6w8lEQAdmblzM2DYvLCBVnyPwru9uknIhrXin8GHbMkLDz6NcyE?=
 =?us-ascii?Q?SzQuzk6KTme73WyvD6lOITDBfVQK3udPU+8p145bfKDX3UmwyAOrJE0HPiPp?=
 =?us-ascii?Q?D+kz2d878MT2DlJ6Y/7AwNDp1gqIgS1wrOEB28skQjR6OuTPKuRVDpeSe8yA?=
 =?us-ascii?Q?+CnL+WHBKocWazPBt/7wv2WtSxBTqOG39YSVqDcQO0NrpKy9FbI/D7ZVm4/P?=
 =?us-ascii?Q?CuvmtgwBIcPTUid+5OMXfe+P1y6vVGr1Hzoek8i159M4KH5+AAEphikrQSuX?=
 =?us-ascii?Q?mxri//Nz5VgY/4ONP2esYnPir4rVV2kzNpVmAlNJRmM3AJiAEK3DwGWRX1hb?=
 =?us-ascii?Q?kn+unOghvq124Oa1DSfN0SyMN0mGOyknGnrvTOmGqFEH93o9fzOteWuVsfk1?=
 =?us-ascii?Q?SKDb4ftbbOqhP2pJfqIfMd/TjkBVf+JTpoZ9rPxYax2hNveg0PmLfs9oxDpF?=
 =?us-ascii?Q?a+YDuRJrvBzuX9WoidK5PLaIwbCVfSHSt8PH/8FAnxJFwMQ7Scw5?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 74104ecb-1ea5-4a5f-48bc-08df584903c7
X-MS-Exchange-CrossTenant-AuthSource: DBBPR04MB7883.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 12 Dec 2026 12:11:13.4502
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Jiouf9Rf9TV48k7H2+qhjgZtP9X/Hu4Z7csipp0ZDxd/kbCn9POrHC02pVqkrf8Ik8919jKEeWzaBWRtsHILBMvNWTi75b7IMKkEnsVmrPKJl+ZZyf+nY1WNQiEWtCCq
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM0PR04MB6915

On Thu, 10 Dec 2026 15:25:56 +0100 Frieder Schrempf <frieder@fris.de> wrote:

> This series fixes the SPI NOR flash clock frequency on the Kontron
> i.MX8MM SL and OSM-S modules, adds missing GPIO line names for the LTE
> extension board and runs the eMMC at the full 200 MHz in HS400 mode on
> the i.MX8MM and i.MX8MP modules.
> 
> Signed-off-by: Frieder Schrempf <frieder.schrempf@kontron.de>
> ---
> Changes in v2:
> - Patch 3: Add pinmux for LTE_BOOT and LTE_DTR (Sashiko)
> - Patch 4/5: Set USDHC1 clock parent to SYS_PLL1_400M explicitly (Sashiko)
> - Link to v1: https://patch.msgid.link/20261210-upstreaming-2026-12-dt-fixups-v1-0-48b145dd6975@kontron.com
> 
> ---
> Eberhard Stoll (1):
>       arm64: dts: imx8mm-kontron-bl-lte: Extend GPIO descriptions
> 
> Frieder Schrempf (3):
>       arm64: dts: imx8mm-kontron: Fix NOR flash SPI max frequency on OSM-S module
>       arm64: dts: imx8mm-kontron: Run eMMC at 200 MHz in HS400 mode
>       arm64: dts: imx8mp-kontron: Run eMMC at 200 MHz in HS400 mode
> 
> Oualid Derouiche (1):
>       arm64: dts: imx8mm-kontron: Fix NOR flash SPI max frequency on SL module
> 

Reviewed-by: Peng Fan <peng.fan@nxp.com>

For the 400MHz patch, seems others boards might have similar issue (:

Regards
Peng
