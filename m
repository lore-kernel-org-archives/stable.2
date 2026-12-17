Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797518811;
	b=q4VJ7hRo+IiWnRW9oproPW+B+SIOI5rUIi7mmi0uVfYsmNJ4guzG3u25fiwSvOQfkcCs
	 Z/t8nH1zC1A9CkcVjH9d8xDMy13OjbYBDMu4esVe0z7QsgNX08PbINNekLPSj7E/9lNko
	 Ova+hYHLwOwBMpqOwUy9/2m5mB3a0eLGsXky0s+9SvGbQvObmPxLNjWOZWp0ckc++6VgM
	 6dAr9iK06MWjZhIpoNNhJ5PMWsVLGy7Xtex91PWGRc34Tf0C5ugIO+GkUJi4D+6RgOoXf
	 PQW/fOxWztgTJsaLxhFQp42F82wFX7HLCvTqLtgL24WQIdEoOPoRecDkvZ5V2KAvQlQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797518811;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:
	 X-MS-Exchange-MessageSentRepresentingType:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SharedMailbox-RoutingAgent-Processed:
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
	bh=xUQs/fLexi+5YoTIAOAXGo2gF/1AjMHqMHepEXtg6d0=;
	b=XJ5IZ9tbK0nAiwgpe1NVyw3vsW3TGfBgy9egcGxR7sq1pM07+sjm40C3c57AzEO9shS+
	 ZR/3TZzzkfYeoeWRm5vXnlafUkXZHH92uLEGL7NOaBORM81Ah6b08DV08mIK3/gF+4EGe
	 LapD8o1T6FCo4MWiIBhXdKDId6Ov3WcICTciZvio6sEy6vWDggf8YBrTd3u/b8z1exkIF
	 0xVuLC4u9UyC2aTxqWGU0Tep+ZEnsW1lv5ZiqhKXykJPC7j/lJgTN0XKuD8WIiRhDDMd+
	 Wx7udWTd1DuV0P5mIsv2i7pUUjr0Dxa5C3tagrVMgU5t2viT7fKs56YrP/m/DCu54Tw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=cL0jtArm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.45
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazon11011045.outbound.protection.outlook.com [52.101.65.45])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62A48606A31D;
	Thu, 17 Dec 2026 14:46:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62A48606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=cL0jtArm
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jnusBIYLdv9lV8zN7In3Cdoe4A1RsZKyxaOzz+s3TrqBC3n/8LEozVJjzLdXzVlVM8A1BF6QLonHUnnWUYRenQhRJiAZnBxr/nvsLqpnmv0f3MgfyDlzb9lF5ilGMAf4FkQiqJqTFdKseOI46Y95HuWo5M2YQLSyLf4v0iB/0pRNej+aKFt0uuceYnM4AiByySftw1qO7eJXLfjj0feX6ZxUX+rkW6LuxPxf3Ulo4hpytdKC5OSB0pEw9KIT6e+HnvnwBVQcg1ylH4G1ztfJ+8Oi72SV+hFMAQKbhunLnHVVZLin6zVxPi4oYoJ9hxgJP8t4y4QWzvobJ0HNybpA4w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=xUQs/fLexi+5YoTIAOAXGo2gF/1AjMHqMHepEXtg6d0=;
 b=POSBjx2SMW3EPFKoXGZQhYT9bOh2eKux+l198Knvx1tDe0yPHZ0YxiT+03I05X7RzHGz2/1HH1xwWVhzoG+XSUAdzXQN2kVTpDv6nDCq7Pie1lLn4Jh7F6ht+IGDS4v2Askk+BE6BMiWaUABw694Ep0Lc21rOf6l6CDXyMKNTnBumxu+eFDD4S06JDV3hTiqhlMJi5vEHCjvuXgciTwFxFjfofWheofC9rh1Vc8HBFyz5BM0iMqdZPb3raS1cmQFrF7TNE10yd/hBD/8VpA42CUvnrJ4g4OprF59HlaMbZX+XO6lKRJUa5LvuBS6iNYe/Q2FL2TuEgcyg8v4RfNBqQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=xUQs/fLexi+5YoTIAOAXGo2gF/1AjMHqMHepEXtg6d0=;
 b=cL0jtArmNKFm3wXm1duYJVbJ629vxf6tPdpzoenDp2/zUhtkh0EoKhDT6w1WTqDBCrgiHCq+ZvMq/s9Clo6VoaQJI7a1jC23AYPFCspAad7wousO7etpUlfLlLGq+9R/jK3CfaRHIItWcbZS6jHSJswDdaMqlgrI7YX19pyC050P7zvT2X3VVwHAtXGW/ipkaJDcTM5NvQmhB0KNWCAmaFOqkcLyl6y+bPbsZ3CoMD3LRitnsBVY+mPX7Tz0lAQve+OTgzuVCghUTipGlEMo7hEq5CPyoT2M60Y225ZO6L5ZImBN66c2nBXAYB9uibQlKx50qArHYfdBjo5tr6ByAQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from GV2PR04MB12318.eurprd04.prod.outlook.com
 (2603:10a6:150:32b::19) by PR3PR04MB7386.eurprd04.prod.outlook.com with HTTP
 via P2P; Thu, 17 Dec 2026 14:46:45 +0000
Received: from GV2PR04MB12318.eurprd04.prod.outlook.com
 ([fe80::a498:2b5a:cbdb:d6fa]) by GV2PR04MB12318.eurprd04.prod.outlook.com
 ([fe80::a498:2b5a:cbdb:d6fa%3]) with mapi id 15.21.0688.013; Thu, 17 Dec 2026
 14:46:45 +0000
Date: Thu, 17 Dec 2026 16:46:40 +0200
From: Laurentiu Palcu <laurentiu.palcu@oss.nxp.com>
To: Frank Li <Frank.li@oss.nxp.com>
Cc: Abel Vesa <abelvesa@kernel.org>, Peng Fan <peng.fan@nxp.com>, 
	Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
	Jerome Brunet <jbrunet+clk@baylibre.com>, Frank Li <Frank.Li@nxp.com>, 
	Sascha Hauer <s.hauer@pengutronix.de>, Pengutronix Kernel Team <kernel@pengutronix.de>, 
	Fabio Estevam <festevam@gmail.com>, Miquel Raynal <miquel.raynal@bootlin.com>, 
	stable@vger.kernel.org, linux-clk@vger.kernel.org, imx@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v2 1/3] clk: imx95-blk-ctl: Fix runtime PM and APB clock
 handling on probe errors
Message-ID: <ayPvw2ko3P6E4Ud5@vm>
References: <20261216-imx95-blk-ctl-fixes-v2-0-18223aefa39f@oss.nxp.com>
 <20261216-imx95-blk-ctl-fixes-v2-1-18223aefa39f@oss.nxp.com>
 <ayLeYpNjaq0Qu3Zy@SMW015318>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ayLeYpNjaq0Qu3Zy@SMW015318>
X-ClientProxiedBy: FR2P281CA0158.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:99::11) To GV2PR04MB12318.eurprd04.prod.outlook.com
 (2603:10a6:150:32b::19)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-Exchange-MessageSentRepresentingType: 1
X-MS-TrafficTypeDiagnostic: GV2PR04MB12318:EE_|PR3PR04MB7386:EE_
X-MS-PublicTrafficType: Email
client-request-id: acadbf5a-2005-4474-83a9-017f9d1ccc3d
request-id: ea4ce17d-8c07-4f63-80cf-08df5c4c923a
X-MS-Office365-Filtering-Correlation-Id: ea4ce17d-8c07-4f63-80cf-08df5c4c923a
X-MS-Exchange-SharedMailbox-RoutingAgent-Processed: True
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|19092799006|23010399003|7416014|366016|1800799024|4143699003|11063799006|56012099006|6133799003|261009221727099003|261009220027099003|261009223027099003|261009221227099003|261009223327099003|22082099003|18002099003|261102123227099003|261026140227099003|261021121427099003|261021123027099003|261026121527099003|261022105027099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	7gyCum8PU81TqHbd6dCnuOht6O5zHRqCWXYQjNjEnIHNGOdYGscFaiSvmuM2uQg3dE0UymdDKpDRS/MncNpqNSRL6fh8PawGvkOIJy1kgm73JRj/2036jxccQEyjyaFfY07LU5VFCXxoaMF/MawqzmY6vUM9546yigg7o1Lltb71SH50ZImLTIuPcs+dbBvDes5oqBSfKr6uIYfMoWmUFE7H92T8AMSHU50Su09lIijEWF/KMkYcYkBPoRVv1d1iXToQ7RsJW4sBxJ5OgduMqXDfq64eTe+nEt63t27Y9o+bfwbxd9w9wR629YDLs5L5dHiTCTrrylwoyLrvGTYCqGAu9B9f66GpD9tVos/Eoz/tdY8gAB4hDiFdhOlmJuzpZ+d7SZjeQuLxHaiYUjOZbvYSedwsEPPAUKoR1hJQOwYDY0exeYR50AF3oRFRvwRcqbDs6qVaoEEZHkSR9kM4A+yl4Qz6n1Zx13ki0LD0ISLMstocT3h0Fs1y+PExqgUjohE5tYLTZh6LtBKE7Hah1AW3dDdvJAmMzpMjCD1OCUruOWRpKFG3+CWKGi+jrBF0i/7LKmnzoOBx/ZlJQXaSlJMWBLte222/LhmIQtY3M2yy1RN+NefUTaL4B5Sjv38ufY4LUGwdVpO6VjZPDL2M4qSHMoNSLdfpwe0JHi32HHQ=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(376014)(19092799006)(23010399003)(7416014)(366016)(1800799024)(4143699003)(11063799006)(56012099006)(6133799003)(261009221727099003)(261009220027099003)(261009223027099003)(261009221227099003)(261009223327099003)(22082099003)(18002099003)(261102123227099003)(261026140227099003)(261021121427099003)(261021123027099003)(261026121527099003)(261022105027099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?dgsPM3WvrDhh0A21N5nQVbH6t+Hq7AoW7U+qilMRXqWc0SidZZaLEhLpqoNr?=
 =?us-ascii?Q?kp1TZ8vE2TBgejR5vSgTc1Vv79EL1hhJPrR5FR7hoUT4u7VzCJ7dFC3QflxD?=
 =?us-ascii?Q?Mb1NXbpac6sXi91RTnoW4qALwnZbEQTCjLJfIIrCCkp9fLxpWMIU81qzMw5g?=
 =?us-ascii?Q?//T+IIzcqqg9tJBtwwDYm4RilR8gpylJzZ18mEpbOP7iKTYqvN53T7qkJ2bP?=
 =?us-ascii?Q?qbsGbRpAl2yrMI6l4Nmv5hI/hFuCLgtX7qooS1SuUAEj7wmFV/YWU+LE6qvK?=
 =?us-ascii?Q?GDhN9ZJ1yy3cMty9SzBZO5JKekSlGor5bI4rkvfTTfrkdbbyf+LVUopZSbCw?=
 =?us-ascii?Q?ZGx4uHJusavDYnN9N3U+pPU816fZY16W756xF87I6XlhcsK0AtJuI3suHJdL?=
 =?us-ascii?Q?9oNhJd3PBoNH3OEIjIhqc7toVafkT4mNQBfpetB2AOIgt9sWFsIcoMe/fQBB?=
 =?us-ascii?Q?UvrooxS/oo25M6cFHczkPZU5WmjsrMxh7iIO6WNAJp42bnfvkCYbJs/DVcDM?=
 =?us-ascii?Q?nJXukzZoUI2M9lDEK8+tjyBxNnDcs4e2iAK09K1D7V+VETpta45Qim2qXbcU?=
 =?us-ascii?Q?z91y0FS+AV2pil1A6rStMlkTlpl9XbKU6xPpIz5/K5t5Cg5LNyDhy2VU5ifs?=
 =?us-ascii?Q?EnCgMvHZsEEyRQHyB5YETWSPLn7S7rXLH4oMVx50OcJVcIM8shW1/RjYR4n8?=
 =?us-ascii?Q?HicfBsQHnlbe4fHAzlE7omqxLwzj757Tdt2uuFMie0AEhUUIAJZqZoF3Yx2j?=
 =?us-ascii?Q?N1hhZg6IPe59bax7z/SIAXI/j/HidDoW8Iz4qskYVwbvQSvrKZKwrYyBsBo+?=
 =?us-ascii?Q?L+DeSvQ6bhYZoAZHjK9Rv7JV0UdnlhNoVSMlokLY8MsGPiZlAi/SOuTj39pG?=
 =?us-ascii?Q?gLxX5bnRG6oeDw01RrHwgqLVU3Vkg53ZDAU1sASml7debOUEZKSPXBCPit1b?=
 =?us-ascii?Q?jGI1jHPuQx8lcL8kbakYR/Ny0QWE3nAN99ZA+OzQOHFNJ+ZpafRphj50WzLF?=
 =?us-ascii?Q?mBAXHeB52sfItC4JObO81md5H3kn4t6g6VY56Kkr8AJ1kJIUBDcJmgB5Grrz?=
 =?us-ascii?Q?oxPC2VTtytn8OXYfgF64Ne9xsQJW+6JpDwTCN7QMhi57VpwdS9dX+OQPTJak?=
 =?us-ascii?Q?aoK0mEpFzriCLfou6mEvoWxG+OPFESFf0jaDVLgKn5oQTLSC/z+nYxfmwUo2?=
 =?us-ascii?Q?AL1dDM4bumiH5dnVraAahFN6uqIx/cpEjt6vSWRqZK7L3XftC9TIx83w3cNE?=
 =?us-ascii?Q?Y4xfzc6ec7ycyovS4sMxDVbQooMMSWEH2HX1Et8BoH5flR+mZAalRoGQbnrU?=
 =?us-ascii?Q?nxJjjshkP0aL0tnvaW1SQi2lNZyn1aMgdGxDdSckdRKvr78t3rBpcGFUm1f9?=
 =?us-ascii?Q?7DH7eoZ97EKxIle+fNqP6jsc5O5QBFwKH0av1+LUiDqn3bhLm4867pilX0qG?=
 =?us-ascii?Q?0ShS/TZPhqn0he3jDxrr0NLcDNvTfHt6yNUOeXTRaiXTQBNAMjUx0HKIz4Ga?=
 =?us-ascii?Q?eL8Tb4m8onIit/HdVYy5TMyUqbDvl1q3/k8yVpOz5bSTxs5kk+pkQb6tWpCu?=
 =?us-ascii?Q?e7dSKfxH9Q9SdlXUvGz0d2Mi0X+anYYFkrKbySa8DWy3IbdJ9R47QL5XLpLJ?=
 =?us-ascii?Q?ZyFry+mqEc1wRttu2xaLe/QTe2DJgeFXlJNSgv+1elw9dlCL/IhnxDrhGv1a?=
 =?us-ascii?Q?oiQjuHG+RwaY1EdW6J6P0/GELXndualzpUsZRRnBSPJu7NkIRh6Fj4ijw6DG?=
 =?us-ascii?Q?A1q5eLLOmFC32y3Z2H55+DWyd9rK4GU=3D?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ea4ce17d-8c07-4f63-80cf-08df5c4c923a
X-MS-Exchange-CrossTenant-AuthSource: GV2PR04MB12318.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 14:46:45.2629
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: d3fHDhxrrhMYlq2TPcEeZFS1XU0tjE3ddoW8cKHEIyfNWogp2ttdpxkj+IwknthUx2LHlGLYGNAMQ4GBFX+xGw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PR3PR04MB7386

Hi Frank,

On Wed, Dec 16, 2026 at 12:54:26PM -0600, Frank Li wrote:
> On Wed, Dec 16, 2026 at 09:23:27AM +0000, Laurentiu Palcu wrote:
> > imx95_bc_probe() prepares and enables the APB clock first, but none of
> > its error paths release it: a failed devm_kzalloc_flex(), a failed
> > devm_of_platform_populate() for instances without match data, and every
> > path to the cleanup label return with the clock still prepared and
> > enabled. The cleanup path also leaks the runtime PM usage count taken by
> > pm_runtime_resume_and_get().
> >
> > The return value of pm_runtime_resume_and_get() is ignored as well. If
> > it fails, it has already dropped the usage count, so the
> > pm_runtime_put_sync() at the end of probe triggers a "Runtime PM usage
> > count underflow!" warning.
> >
> > Dropping the usage count in the cleanup path is not enough: the runtime
> > resume in probe takes a second APB clock enable, which is only released
> > if the device runtime suspends again. It doesn't if runtime PM was
> > forbidden through power/control before the driver bound, or if a child
> > is still active, and after the failed probe the device is marked
> > suspended without the runtime suspend callback running.
> >
> > Mark the device active with pm_runtime_set_active() before enabling
> > runtime PM instead, so that the APB clock enable taken by probe is the
> > one of the active state and the runtime resume callback doesn't run in
> > probe. The PM domain is powered on when it is attached, and genpd sees
> > the device as active, so it stays on while the clocks are registered, as
> > required by commit b08217a25721 ("clk: imx95-blk-ctl: Fix synchronous
> > abort"). On errors, disable runtime PM before marking the device
> > suspended and releasing the clock, so that no runtime PM callback can
> > run in between. As runtime PM is disabled explicitly, enable it with
> > pm_runtime_enable() instead of devm_pm_runtime_enable(), which would
> > disable it a second time. The driver has no .remove callback and can't be
> > unbound cleanly anyway, as it never unregisters its clocks. Release the
> > APB clock on all other error paths as well.
> >
> > Fixes: 5224b189462f ("clk: imx: add i.MX95 BLK CTL clk driver")
> > Fixes: b08217a25721 ("clk: imx95-blk-ctl: Fix synchronous abort")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Laurentiu Palcu <laurentiu.palcu@oss.nxp.com>
> > ---
> >  drivers/clk/imx/clk-imx95-blk-ctl.c | 39 +++++++++++++++++++++++++++----------
> >  1 file changed, 29 insertions(+), 10 deletions(-)
> >
> > diff --git a/drivers/clk/imx/clk-imx95-blk-ctl.c b/drivers/clk/imx/clk-imx95-blk-ctl.c
> > index 84b6609343b15..c81a3cc0bde3b 100644
> > --- a/drivers/clk/imx/clk-imx95-blk-ctl.c
> > +++ b/drivers/clk/imx/clk-imx95-blk-ctl.c
> > @@ -394,17 +394,29 @@ static int imx95_bc_probe(struct platform_device *pdev)
> >  	}
> >
> >  	bc->pdata = of_device_get_match_data(dev);
> > -	if (!bc->pdata)
> > -		return devm_of_platform_populate(dev);
> > +	if (!bc->pdata) {
> > +		ret = devm_of_platform_populate(dev);
> > +		if (ret)
> > +			goto disable_apb;
> > +
> > +		return 0;
> > +	}
> >
> >  	clk_hw_data = devm_kzalloc_flex(dev, *clk_hw_data, hws,
> >  					bc->pdata->num_clks);
> > -	if (!clk_hw_data)
> > -		return -ENOMEM;
> > +	if (!clk_hw_data) {
> > +		ret = -ENOMEM;
> > +		goto disable_apb;
> > +	}
> >
> >  	if (bc->pdata->rpm_enabled) {
> > -		devm_pm_runtime_enable(&pdev->dev);
> > -		pm_runtime_resume_and_get(&pdev->dev);
> > +		/* The APB clock enabled above belongs to the active state */
> > +		ret = pm_runtime_set_active(dev);
> > +		if (ret)
> > +			goto disable_apb;
> > +
> > +		pm_runtime_get_noresume(dev);
> > +		pm_runtime_enable(dev);
> 
> why not use devm_pm_runtime_set_active_enabled()?

Because the rest of probe is unwound manually (APB clock, clk_hw
registrations, provider), so using devm_pm_runtime_set_active_enabled()
would run pm_runtime_disable()/set_suspended() only after the error path
has already disabled the APB clock, i.e. the status/clock mismatch this
patch fixes.

But, provided Miguel's reply on v1 2/2, it appears the deadlock issue
will be fixed in the clock core. So, I could either send a v3 with only
1/3 (with remaining Sashiko comment addressed) and 3/3 or drop this
series completely. The probe issues might be worth having upstream
though...

> 
> Frank
> 
> >  	}
> >
> >  	clk_hw_data->num = bc->pdata->num_clks;
> > @@ -448,10 +460,8 @@ static int imx95_bc_probe(struct platform_device *pdev)
> >  		goto cleanup;
> >  	}
> >
> > -	if (pm_runtime_enabled(bc->dev)) {
> > -		pm_runtime_put_sync(&pdev->dev);
> > -		clk_disable_unprepare(bc->clk_apb);
> > -	}
> > +	if (bc->pdata->rpm_enabled)
> > +		pm_runtime_put_sync(dev);
> >
> >  	return 0;
> >
> > @@ -462,6 +472,15 @@ static int imx95_bc_probe(struct platform_device *pdev)
> >  		clk_hw_unregister(hws[i]);
> >  	}
> >
> > +	if (bc->pdata->rpm_enabled) {
> > +		pm_runtime_disable(dev);
> > +		pm_runtime_set_suspended(dev);
> > +		pm_runtime_put_noidle(dev);
> > +	}
> > +
> > +disable_apb:
> > +	clk_disable_unprepare(bc->clk_apb);
> > +
> >  	return ret;
> >  }
> >
> >
> > --
> > 2.53.0
> >

-- 
Thanks,
Laurentiu
