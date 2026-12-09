Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.6
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796844640;
	b=P/n+7IfppjqfrQqyzaz1nSO4bQgiJxIYf8cPbcTTUP9D2jROmbcqKHdUrGI0PLu3Zd6n
	 FDbHOwSPyXP4qEr60vQI4EzJKVVLLQZjhOZ2SnB2h4ghpFy9U4uYDlxB3XdvRJJLKR4n/
	 QL/m6JPjyiwT9Xb40Q7lFj1FUnV0GRt8t2A3IInS8m1fgA2rJ3xg+rT8kloECRkJXHBvE
	 fXtf39D8FGBjt6ohazZR8nFZyp5bjwaa2k75mxrV0zFJfVFkuDsDP5fC2KPt8Eqv8YLZB
	 dfXYO07Zo1Vr0U9b+KUqa35GNvkRGj63wjBbVtKeVdKn1JxgvHVx1tfLldPyz5fA54Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796844640;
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
	bh=NCYcbaNj6k2UjB7fT2kSSPZaZOHHpVPXR6CPGNwkLfs=;
	b=rPpaTP+tedhVRRjh5Jb7e0FRnBqGe8PgtOGaZ6n6ux1sNynH1zsAYJKS9vngeH2nKsLx
	 ocWNcN+iVzHRX9Ko5E0H42GDyL2beczLEaEVW4VFwtRWw8Xtck+DLi5dhMFARieFr9xrP
	 jfFiJX9ynGRohbS+8W1ZrVl52AgvZw3aSA566KoqZgkKBllIvkg9pejtyMilT0TJPYMeJ
	 scDdKK5mR+LfIGiIlKktSgvmlMCgsE/0/TfuNWreOhYodipoGzz0wyeBo+BLdhTM04JgG
	 PGpjSyGorUPkgAGEUrzfSIC76gSzylsK0G2YnX/JnVL+vzZ0+JScttUDB/EA/BVLLLw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=jaa8pSmi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.6
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazon11011006.outbound.protection.outlook.com [52.101.65.6])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92421606A31D;
	Wed,  9 Dec 2026 19:30:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92421606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=jaa8pSmi
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xiDuyptExLyTlG9Pq8atGrb8MdkJ5aXCKZAeLOvuYhg996S0Ez+kPxCawS1rjRVzHJZPA3KusV9vSI0Ovz3tOv38wLqD4Sdzz9s3qmDGA0rCciq6E0v/VGrafFTTvZErblhaO2gCC7s/Ra29Ee7Q6gJILLw1XAp3VxOPrxblbPolD/rNEu+ufpgimnM5DmvthvV3N+7A9Hz0LhoBZgvF5rLlDsAUH3wycx8AzWKGRWmn9gFk3+6fI3U/g0hhEINEX0vh8ZsxPlZkOo/ldSkecwCOos0pfy81DvLqu1A4nDp6Pes8YnCcEqVlsTgJt756cApaJpLnKAXbb9zV1YfYxA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=NCYcbaNj6k2UjB7fT2kSSPZaZOHHpVPXR6CPGNwkLfs=;
 b=oVldLV1MvUj2g+W9NjM+hNnCEATYMt4tqKv/AMFd/Nq8yX2o+1FRqTcezqlqcGYEnbnRNEjK7W0mXAc4ym/yQdQ2CD3Pn07nilVMJJGPp0yPb2wCREyzKrWeLE5KhS2U7Vi0CHlWRGHdZ6yxFdXwVxv7X2fMTLM5SOAqH08XJEPLb5YhrzLfLRNDZ6no62HS41CO2uP6rfiP99P2aLlpte743S7Fw3F3AjNRXJXzwYMHRcLnHMaBXD5Z4b1tvxxiq8AUqOQr2Hd11NMGfQ7LHJo8KD6EjZDNSmEY/cRBWCxIkWNHs3f3v7mPAoBn5cKfvALi76kYIJE1p8J0Er31/Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=NCYcbaNj6k2UjB7fT2kSSPZaZOHHpVPXR6CPGNwkLfs=;
 b=jaa8pSmiglVmaQ3PyT/nHoTpbQqFrFnyfme6/Q5385+eUFqI7D/i4qmXufqQAht2eSPkZxT+TnWQnemjcB+KYl+ajQJEueL3afpVUGhigBH4H6hNRLxzkFW9589Byf1xPkOCURDhbeq79TnZEUTrnNC9uVxNKTjvNvO1nLNM70qn+udq+hB5/VlGKAqFoEiwo7GoDF8b8ToUrnclsvwtBoqrb9ybcaKZ1kb1eM6SFGvMYUR23m98UoI+cAKFKTIotFlyh1Dzl3OdYll8xFXGnEplugkpddszjN7wCZSpUSH21Yx62K4rVDOPc77HmcsnjKLLCVceJxo+6G6r4ZWwAg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by AM9PR04MB8524.eurprd04.prod.outlook.com with HTTP via P2P; Wed, 9 Dec 2026
 19:30:35 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.005; Wed, 9 Dec 2026
 19:30:35 +0000
Date: Wed, 9 Dec 2026 13:30:24 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Rob Herring <robh@kernel.org>
Cc: Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>, Shawn Guo <shawnguo@kernel.org>,
	sashiko-bot@kernel.org, stable@vger.kernel.org,
	devicetree@vger.kernel.org, imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] ARM: dts: nxp/imx6: Fix imx6qdl pico dwarf and nymph
 includes
Message-ID: <axmsUEEBn5whTl0x@SMW015318>
References: <20261109161812.3629546-1-robh@kernel.org>
 <20261209192411.GD3758839-robh@kernel.org>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261209192411.GD3758839-robh@kernel.org>
X-ClientProxiedBy: PH7P221CA0069.NAMP221.PROD.OUTLOOK.COM
 (2603:10b6:510:328::27) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|AM9PR04MB8524:EE_
X-MS-PublicTrafficType: Email
client-request-id: 981ec619-2708-4560-91b8-37b2b8e19634
request-id: b8091c73-c2cd-42d5-d08e-08df562ae5ce
X-MS-Office365-Filtering-Correlation-Id: b8091c73-c2cd-42d5-d08e-08df562ae5ce
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|23010399003|366016|376014|1800799024|19092799006|10067099003|261021123027099003|56012099006|261102123227099003|261009223027099003|261022075727099003|261021121427099003|18002099003|22082099003|11063799006|4143699003|3023799007;
X-Microsoft-Antispam-Message-Info:
	X0tmBGn8a2IvYcWYhVPUhoacIz1IwmsjV9kfcXcJr1T0t+Jp87cKlhaecNCjhwBNXAy67vWBhO8lRlu2TaQCabLb3NOzkXCxwRHvodLRzw+1FjaCmJLgq6yc1fQWIZ5Z7PpBJlYfJFGgI2W8q7dty4rX3QV8ltuGZy20BAzsrlE8kyrbXmBmt1ngRicR/4qkXMxWD2/fTOQq0cuQmD56F+kKYS1x3LYHsm4Q7W+GKjy4SUCudg+ofwTDelTa8gZzFAH9GQKIgrrbDf0LdOroqVr41CPBkCNu/u5u7KmnlQ/3kazb6AsNi73LCDPqQSyLpzacXt+9M2CwdjuUhbWbZTKmkWfEFxr36xoiwSKoEXIUgnpY/xlMoqeckQaYZRaGqWG6aXWvVdWWxZHgrgMkktYskmV9dTeCqn7HXExZuEzQK8FuxkFQ70RxR0IgyXu1rQ0ZbwpDRX5IX1dzYDgPSJKSKVJ56BAzLqTAoWqAhx7Rbbj9Atk+aTVjmX5zqZkfVV140SeLB5ZnT40/Gp0pDiH50RgnUtZotkPDWTLMSnhhl/IyX3vUGjI+0tIz21TIEJsI5sPzHzyfk4RSbbv+qchkV/D9l57iJk3ujqkEzfc8qB7n7M0sUc1YiAqQGOOr
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(7416014)(23010399003)(366016)(376014)(1800799024)(19092799006)(10067099003)(261021123027099003)(56012099006)(261102123227099003)(261009223027099003)(261022075727099003)(261021121427099003)(18002099003)(22082099003)(11063799006)(4143699003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?yQUInI1L0L/8Rzkv2uvkSVj+IfzzSXQgCiqUz453g/6Q4P2FVFF5stmDeznb?=
 =?us-ascii?Q?dID/ZSlrCY12hq3LKqnpRjh1OpVNSoLGAT5rmW8hVKaOB0appf/iitg04R0d?=
 =?us-ascii?Q?GXz2rjVVx4n19YIYF1IdbDMYxgN6HXu8BeM3kH1fVbXEOZQgEeK8j3sgv7S3?=
 =?us-ascii?Q?mmw8+k1WcANQb7PWXJu3ZjGSQqIzKxN+gW2if2VOLycNpRm3DWtBkopKqRtd?=
 =?us-ascii?Q?BUqVUu+j2s2P5YuVM6ULVTwkZg8t/QbL2mTV1DKid8MeaytdLmcBeL2UBGtz?=
 =?us-ascii?Q?1o7ZjjlzLZKEwC/W2aZoCnjOiPmeCsfeI7TI9ApN6YZUkoG+wZSnqGb5UG0h?=
 =?us-ascii?Q?jFDtu+byH9whHsNvzE+hNP9FJOU1x2yPmhge8VFbpLamEqUmS9IMBkRODaZ3?=
 =?us-ascii?Q?Z5EH9L0TgaYKlarfKD0x42Pz+UV61ZT+lQDVUnsJq1lC6s+XOt66slq5X0Qq?=
 =?us-ascii?Q?7S1cZIHJA/7n1il81Ag+Aafw7I5CFrfrt9B4PXlLA2C5+G9T8sH3DrFd/Tmi?=
 =?us-ascii?Q?jCKR+6Ip49c2mJT8eslJvCwfI0HDWqsqj1kBIBo8ylaclV2jF1D8U+6Kk+va?=
 =?us-ascii?Q?sT67CAl0S2yQ/1eFmFsVW5IA1LRY6sBneRU+qIYYlmG4OB9ohj2+pvRpqma/?=
 =?us-ascii?Q?yg5Dz7Tb0Su23gxXo58aE8xOvpPB4IMfdUlgZH+Othz4/kaA00cRnyHDLf1k?=
 =?us-ascii?Q?aH/T+USCHH0X8g79SouJmzPKiUcu5fe5p+97q1nvrgF8LEuQKPqxf8mgqKJF?=
 =?us-ascii?Q?GGX6g+yx45n/xHJomQ4+WqPqNDNRus93iJs/g7GVK2VmK7lCt5KvNMsb7Rzf?=
 =?us-ascii?Q?KaNtp6GnOVYagZQEAzSzTbqwIS0CSCboQnJqpdrR43mxaKeloS0gaEcixtAn?=
 =?us-ascii?Q?nW2wyzV7z/8WW17fL6dWvZ0JiQx2fIvmKmEcYX1cV/8ksJkNN86Xc7Jq/KE+?=
 =?us-ascii?Q?Tw4ZogqcPTV2x4UkvJZF9zdGK/fgH+gYGkv1UGT8/ycv5sUn7X20fx30IDy8?=
 =?us-ascii?Q?6l1gWFZbZYeJgqi4bvSOnsUqm3yrggi38eqUSCA8bdKLBds0DsJYovEls5St?=
 =?us-ascii?Q?OF+X+/8/QIrBCW1evLlQ2rQyDJHc1t5JJdxLlnpcZsfHXU8UN0/ku5lBybVz?=
 =?us-ascii?Q?xq+WxyxjBbliexj/UxeHun5I1Z9Hba2Mvx9FpzbDOFA1T8yZ2ExVRbcLKLrM?=
 =?us-ascii?Q?daG5ebUuB1D9RInpeG9Jo1iEqPw1y8d7OfUbS3n2RtAH2p/47sAlKAJHaooH?=
 =?us-ascii?Q?FJQQE49+yswBVUoxSKZhrdFYHNoT8wAVRCAEDeOvLP6hfWK9goFl55IJ/6eV?=
 =?us-ascii?Q?Kc+sPPsWvR9NUgw1iOUFLymCWI5+60UH3wtIkKSLWeSnpU4UCIIP3M54c2J6?=
 =?us-ascii?Q?ie05U6thwb+u1W6vYwU4JyZNXheuw1rvgSu64hwDQOw/OgfliFI8enEimC/J?=
 =?us-ascii?Q?RrwcvIpls/uuUP3IAOAHPJoi1lguMj4bbSg1yucswEJE0NClyLpwB6FILtTt?=
 =?us-ascii?Q?CDkXhaDAmKRo/erC1EWlr5mr/IWZhre2KjQJQi8CFYEokjWNvlAI9dpopkhs?=
 =?us-ascii?Q?R7qPaq5VnntuF6I8xhIBXIE54oQiWudjZI00f2SZtxcJFTgrqyzTVHyBAstG?=
 =?us-ascii?Q?rKskQ/G1kjQshnKKB5EW4LsAsp1M+DLE3f2/RLRiglhkiMlKSxJ1HhoOIGAE?=
 =?us-ascii?Q?S9b5tX/hY62jFK3l45UzgBovEljohgAPj4Dr0ltuuIZ5SE+Js8imWOpqGS5a?=
 =?us-ascii?Q?OALZwQvGbjDVZ572esUBW7ifBVjB3H7AD8w0x2w0lh4Yic/KNAZM?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b8091c73-c2cd-42d5-d08e-08df562ae5ce
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 19:30:35.6545
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 8/ZBA8Qhej5VDja/AiEn3arJVOtkDJvmnmlv2NcNABU49viiCIViZ5+SLm/ea1YGoX7Lz358dyN/m0sjLO9LZ5YOHygYcyraeErLmcp/gIgKGi7g2wmTraoZ5Cf1F7s6
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM9PR04MB8524

On Wed, Dec 09, 2026 at 01:24:11PM -0600, Rob Herring wrote:
> On Mon, Nov 09, 2026 at 10:18:09AM -0600, Rob Herring (Arm) wrote:
> > The imx6q/dl pico dwarf and nymph boards appear to have a copy-n-paste
> > error including the imx6qdl-pico-pi.dtsi by mistake. The
> > imx6qdl-pico-dwarf.dtsi and imx6qdl-pico-nymph.dtsi were otherwise unused.
> >
> > Fixing the typos introduces some DT schema warnings, so fix them. The
> > supplies for MPL3115 are a guess based on other dwarf variants.
> >
> > Reported-by: sashiko-bot@kernel.org
> > Link: https://lore.kernel.org/all/sashiko-outbox-199279@kernel.org
> > Fixes: 98670a0bb0ef ("ARM: dts: imx6qdl: Add imx6qdl-pico support")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Rob Herring (Arm) <robh@kernel.org>
> > ---
> >  arch/arm/boot/dts/nxp/imx/imx6dl-pico-dwarf.dts   | 2 +-
> >  arch/arm/boot/dts/nxp/imx/imx6dl-pico-nymph.dts   | 2 +-
> >  arch/arm/boot/dts/nxp/imx/imx6q-pico-dwarf.dts    | 2 +-
> >  arch/arm/boot/dts/nxp/imx/imx6q-pico-nymph.dts    | 2 +-
> >  arch/arm/boot/dts/nxp/imx/imx6qdl-pico-dwarf.dtsi | 3 +++
> >  arch/arm/boot/dts/nxp/imx/imx6qdl-pico-nymph.dtsi | 1 +
> >  6 files changed, 8 insertions(+), 4 deletions(-)
>
> Ping!

Sorry, I miss understand your "give up"

Frank

>
> >
> > diff --git a/arch/arm/boot/dts/nxp/imx/imx6dl-pico-dwarf.dts b/arch/arm/boot/dts/nxp/imx/imx6dl-pico-dwarf.dts
> > index d85b15a8c127..dd8ce2df876c 100644
> > --- a/arch/arm/boot/dts/nxp/imx/imx6dl-pico-dwarf.dts
> > +++ b/arch/arm/boot/dts/nxp/imx/imx6dl-pico-dwarf.dts
> > @@ -9,7 +9,7 @@
> >  /dts-v1/;
> >
> >  #include "imx6dl.dtsi"
> > -#include "imx6qdl-pico-pi.dtsi"
> > +#include "imx6qdl-pico-dwarf.dtsi"
> >
> >  / {
> >  	model = "TechNexion PICO-IMX6 DualLite/Solo Board and Dwarf baseboard";
> > diff --git a/arch/arm/boot/dts/nxp/imx/imx6dl-pico-nymph.dts b/arch/arm/boot/dts/nxp/imx/imx6dl-pico-nymph.dts
> > index 32ccfc5d41ce..4ce0d0d0756c 100644
> > --- a/arch/arm/boot/dts/nxp/imx/imx6dl-pico-nymph.dts
> > +++ b/arch/arm/boot/dts/nxp/imx/imx6dl-pico-nymph.dts
> > @@ -9,7 +9,7 @@
> >  /dts-v1/;
> >
> >  #include "imx6dl.dtsi"
> > -#include "imx6qdl-pico-pi.dtsi"
> > +#include "imx6qdl-pico-nymph.dtsi"
> >
> >  / {
> >  	model = "TechNexion PICO-IMX6 DualLite/Solo Board and Nymph baseboard";
> > diff --git a/arch/arm/boot/dts/nxp/imx/imx6q-pico-dwarf.dts b/arch/arm/boot/dts/nxp/imx/imx6q-pico-dwarf.dts
> > index 479a63ed42af..5e1f8b79593d 100644
> > --- a/arch/arm/boot/dts/nxp/imx/imx6q-pico-dwarf.dts
> > +++ b/arch/arm/boot/dts/nxp/imx/imx6q-pico-dwarf.dts
> > @@ -9,7 +9,7 @@
> >  /dts-v1/;
> >
> >  #include "imx6q.dtsi"
> > -#include "imx6qdl-pico-pi.dtsi"
> > +#include "imx6qdl-pico-dwarf.dtsi"
> >
> >  / {
> >  	model = "TechNexion PICO-IMX6 Quad Board and Dwarf baseboard";
> > diff --git a/arch/arm/boot/dts/nxp/imx/imx6q-pico-nymph.dts b/arch/arm/boot/dts/nxp/imx/imx6q-pico-nymph.dts
> > index e8ad4c12b263..d688b5bb6c6a 100644
> > --- a/arch/arm/boot/dts/nxp/imx/imx6q-pico-nymph.dts
> > +++ b/arch/arm/boot/dts/nxp/imx/imx6q-pico-nymph.dts
> > @@ -9,7 +9,7 @@
> >  /dts-v1/;
> >
> >  #include "imx6q.dtsi"
> > -#include "imx6qdl-pico-pi.dtsi"
> > +#include "imx6qdl-pico-nymph.dtsi"
> >
> >  / {
> >  	model = "TechNexion PICO-IMX6 Quad Board and Nymph baseboard";
> > diff --git a/arch/arm/boot/dts/nxp/imx/imx6qdl-pico-dwarf.dtsi b/arch/arm/boot/dts/nxp/imx/imx6qdl-pico-dwarf.dtsi
> > index 3a968782e854..feaadacfe7ff 100644
> > --- a/arch/arm/boot/dts/nxp/imx/imx6qdl-pico-dwarf.dtsi
> > +++ b/arch/arm/boot/dts/nxp/imx/imx6qdl-pico-dwarf.dtsi
> > @@ -22,6 +22,8 @@ &i2c1 {
> >  	mpl3115@60 {
> >  		compatible = "fsl,mpl3115";
> >  		reg = <0x60>;
> > +		vdd-supply = <&reg_3p3v>;
> > +		vddio-supply = <&reg_3p3v>;
> >  	};
> >  };
> >
> > @@ -31,6 +33,7 @@ io-expander@25 {
> >  		reg = <0x25>;
> >  		gpio-controller;
> >  		#gpio-cells = <2>;
> > +		interrupt-controller;
> >  		#interrupt-cells = <2>;
> >  	};
> >
> > diff --git a/arch/arm/boot/dts/nxp/imx/imx6qdl-pico-nymph.dtsi b/arch/arm/boot/dts/nxp/imx/imx6qdl-pico-nymph.dtsi
> > index 3d56a4216448..a13f4d49c05d 100644
> > --- a/arch/arm/boot/dts/nxp/imx/imx6qdl-pico-nymph.dtsi
> > +++ b/arch/arm/boot/dts/nxp/imx/imx6qdl-pico-nymph.dtsi
> > @@ -30,6 +30,7 @@ io-expander@25 {
> >  		reg = <0x25>;
> >  		gpio-controller;
> >  		#gpio-cells = <2>;
> > +		interrupt-controller;
> >  		#interrupt-cells = <2>;
> >  	};
> >  };
> > --
> > 2.53.0
> >
>
