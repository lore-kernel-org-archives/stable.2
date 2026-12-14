Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.70
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797260639;
	b=pmKMbSWnER3PD30HEsymtmCFb/1SrZ3Ps1tzRGjiBdLo/zOd9iVr98y2a7OCFsUDg4wP
	 hCPVId/9Ms6QvhaFbkM7tV+jmUBau5CcnrmkJrcD8ftrI/khaImtHBYauaH3Mux8k0Yw7
	 OSPg+zPZwvq8d8nP8k/feKby/kTFtTeAtmjk2tcqj+rYE+yEXMxS0j7rynQYdSwVdOgoL
	 /LbTkOjo0OHY8JPIsj1a3CrsaboOu19yRG3UzJMRCsygxg9uasPKEsou7rDVO1MHE4AVa
	 dOfbFn8FXnUrf+XjWP0M1KVvzsw8LT753TRJz5OPJZc/5k5U4Whk71FpEnsktuTSXiA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260639;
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
	bh=kD6Rz9Gos/E+Kz5nJUljOrPtKzKHSgBaZ7ucSHKnf1o=;
	b=4IeKpkF+xX31QMb7elxK8Z0TY3lEkzXAINAZf3TG1F/in3piL2pgMbrHE5liEdShXSM0
	 ckpDz3n98FML8LOsyuCGVl9gky3CaQn4HgsBaChxoF7nS22puAQ0aK2Ye7bAe8hx5Jpqy
	 +i+uimfsO/F55sVmzG1mQNrfWx8vhOpdf1gdLAv2SXzIIZkee/bkaQFD0Xs2lakWaj4N+
	 FmvlXBkckdtBwyAxL9RK+bM+/EKUfYRkI1RMEYmhVc3Nzz6rb2XnC62Elb789DLxCnE0+
	 AKFY55mKefYCaEYnk29eSS943amloG9fQ4zJpoH29bp9G69BCTmjLHNoYLrzyy8SWcg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=lWoI+mK8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.66.70
Received: from DUZPR83CU001.outbound.protection.outlook.com (mail-northeuropeazon11012070.outbound.protection.outlook.com [52.101.66.70])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77581606A32E;
	Mon, 14 Dec 2026 15:03:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77581606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=lWoI+mK8
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=e/h0Px5gn2iKbcUg4n5A0foa3SQphIi7Wie+JRGrrnZ02TjP6e53cg7d2HSU6iaivJy/Le5RA/pT3wXIzh0MbubZtyU+9sUuYsH7psFm3lr/EZ7lv3Lu6jYj/F6M1lPz8iKjlmiV1NLKgnTD5JJqrD0W60FcRK8tWc91cYmF9sw/3F7GiK7yuW0zCS72J/XieUUEdMkX3L/aOyJv7icLErKrXw7Wsl1T4/wuPLISWhiiDIqosUn3135b7ZRnLxTUnd0lvEqsUHfvL/iY1InCDv1aprjSSwqiUEjZgMX/E2umrVnoXtpzgSCQH1/dEHkHls4LFW6JSiq4XsGYcXfM+w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kD6Rz9Gos/E+Kz5nJUljOrPtKzKHSgBaZ7ucSHKnf1o=;
 b=JD0bxWBR5mejlkVYZskVc2pj4U9C9G0RsRs00J9clgfX5XlAORGisnim2u3BEzf0G+Pc1hAvjdG+CWTD486UoH3ELvIxsVOf1Za1gniHQOFBoS6oS84B+hkLyUrkSRbGh3pRd8zdwX0tqyEqM3YcekzEpLbuBmMi4acWEW/5jWc9UtPE2jgznqQBjF/IfFzRhH0ORiv+HQHIiTmLVHczxbOsN65Trt2UrQEGWtblpAXt7RrxRI6ZqoS0WbDMNKhBvXK6iCfTsBVkj6jApumoxQtqRgfo5Tx3afKqtduOENHFa2AmzUQjj6QqseXR53OSWVjSOsmZSdIxFvDjiyU6Ag==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=kD6Rz9Gos/E+Kz5nJUljOrPtKzKHSgBaZ7ucSHKnf1o=;
 b=lWoI+mK87Lf4aUPbgMtzcU8lwoNIKb+fY2rftEqANZSvtdWRhEpvPu/Ljm5lpFyXzRoD1sM2IBBmZA2rzZNn7FHysZFmPZF0gEQOqIj36hpAzLMz0gX2aXtVpuSqB1Jx/3mHdNwJbTFH1sbKbEka8/iW//KLJuJdW7jXrzLcyIEeTVB08/dBv3dtOj4J2R5Iel6sIYFrVew+mXuwngAjXqf3GKttz3DUlkV5eqHb5bqm9ANB/IUUwyvffyPvmNvhSVdGRT5kzKsSiklmY/LfMWEiICorYCS1nQ+krfEeXzb564oris06wWv4fWf5fPwkwgHf0kASegAMObbanvI5fQ==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by AM9PR04MB8988.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 14 Dec
 2026 15:03:54 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 15:03:54 +0000
Date: Mon, 14 Dec 2026 09:03:46 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Laurentiu Palcu <laurentiu.palcu@oss.nxp.com>
Cc: Abel Vesa <abelvesa@kernel.org>, Peng Fan <peng.fan@nxp.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>, stable@vger.kernel.org,
	linux-clk@vger.kernel.org, imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/2] clk: imx95-blk-ctl: Fix runtime PM and APB clock
 handling on probe errors
Message-ID: <ayAFUulRJIt4VAib@SMW015318>
References: <20261214-imx95-blk-ctl-fixes-v1-0-7470d3fd7879@oss.nxp.com>
 <20261214-imx95-blk-ctl-fixes-v1-1-7470d3fd7879@oss.nxp.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261214-imx95-blk-ctl-fixes-v1-1-7470d3fd7879@oss.nxp.com>
X-ClientProxiedBy: CPH2EPF00000139.DNKP307.PROD.OUTLOOK.COM
 (2603:10a6:388::615) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|AM9PR04MB8988:EE_
X-MS-PublicTrafficType: Email
client-request-id: 396f3f3c-49fc-412e-8001-57edb43cea1f
request-id: 9640d1dc-1cfb-40f9-9448-08df59f37880
X-MS-Office365-Filtering-Correlation-Id: 9640d1dc-1cfb-40f9-9448-08df59f37880
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|19092799006|7416014|18002099003|22082099003|10067099003|261022105027099003|261021121427099003|261021123027099003|261026140227099003|261028144727099003|261102123227099003|261009223027099003|6133799003|56012099006|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info:
	EL+pBNcGonup1HKxpOXS3t/oxlYAtbw3Aw+PETZNZ19Nnk7D9kEfjGoJ3QuLagwQ7YNyyFR0FhECsM5ypwcAWa0H3y69QG7PcB7T6E/D1FpfKWqzfuQ1k8tC5IJNrSTipUc/dUdJTXi4N/9y3s+oZI/T0iLbndY5Ulj8ulyi0PM6gUOB48lQf2dwps+/pI2ePSlmA2sx+OJ9OuLGg3K8ZpNE7OyrgY/DLQ3gVeUQptVzyHJGWfO+yxvwpn91Ej8LhAy1uLA5dPk8OAQ3IAYlrO2AAQjmmsdPBn5w6aUt1xT7WbJRDcX1T6/yDdMdZeHbLsRRFRDqzi7X0OHIHDA93QOtLBoIjIEv2M2h1OaPY0hftsRh9jOULxdjB5CET1UqDgZg/wVj6Eiz6xFiT8htsZRPz7bursanehz/9j8acyFRBdLFQFIqdl+dtyZBtwNmWYLIlaOHmGBjaQQIe3qbZxcNP2tHLvtbShkcRWcYarW23l/cz6uHx1gJjBUVx207qPnTTidYACA3yUQvKQbeE3ToJLoKNm2yRc/YqbvhUr+7T/9R1vr3Vv2CZVSoKHPOH/s9bv0sUlL6xitTXW0Unkj9iybn1cfYqokfSymxb70cRNf0OCUgGnxE+ToiODfZz6Zpf/4FecZ3klF1zGKigxZTPqOWpEbbq+JZGzfq7M8=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(19092799006)(7416014)(18002099003)(22082099003)(10067099003)(261022105027099003)(261021121427099003)(261021123027099003)(261026140227099003)(261028144727099003)(261102123227099003)(261009223027099003)(6133799003)(56012099006)(11063799006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?Xr2fjefkxdSUq8gq2iGMdqBn0Rl4KnenLn6JBxkolqH2DbIQMSep7gKGT/6g?=
 =?us-ascii?Q?nqBjFFLRePcQ1Ihvy3kmye8cc4OSJwCZHCcVysKlxYIg5eYXjHxWGxWiDYO3?=
 =?us-ascii?Q?aD5AO5ywPlEIydp9BQFG66q3F7fXJCL36uBkUNIyvX0k95x6hF3z8gdTVyoh?=
 =?us-ascii?Q?SQ3xbsP3c4mI6oOReje6n4+lswYBz0Fi50NTnfiZC3tKHHrJ1Uu80VVdXgkV?=
 =?us-ascii?Q?wwl3ZrZhZoC1MfH9WYtEnM+eDfklI2ScwhIaC4LhX33vgOPvj0O4Jcns/G+D?=
 =?us-ascii?Q?ODJSG03d7PtydOnICN1HK4FUcoxHGdlq4gqfHy7deHx1NnzzCOBsqKSlsQ1m?=
 =?us-ascii?Q?o+tMg7mvZHoBMJ8gcEsday+tBfB6xg2SaU/T8Ol8xA0LVTbIER27hTQvqT3R?=
 =?us-ascii?Q?cAptaInc9YBrUK+CFPAnftQwQOkYAK3vFRa4Z+rjlUy6CnC59It20u0w7T0o?=
 =?us-ascii?Q?Hls39M6RrV05LIMFvkVApcP1IfhhtOHyC7cYj69QPMY9vcxbeleFeGSLSg4u?=
 =?us-ascii?Q?jqzExmGbKYoP34s6hYS87RGP+Qd70mq91+bzo64EQF1+lXdWWsvfDC8PxMwT?=
 =?us-ascii?Q?mZwxh3GlBdl/n9yPj6zXPWlJVwhxCxtEk/JkIMrUWJQAO+6UVPCQf+jmTzyg?=
 =?us-ascii?Q?b1k9jJFl3wujUMPhrhHBkKhzdlptyAwU7HVKObF/NOlUtnY0/NZEro+Pogkf?=
 =?us-ascii?Q?RappkdTnKV1cUmPR1rHkQDKoyJcxkUpprY6OZTvsPn5/NBuumIccMXWZ0tlb?=
 =?us-ascii?Q?NASNqX0Vi3MbgtMmj/cgUOo3qsPICKeSo9a/sFLsN5nOfyBfSK/AWfW7s+sF?=
 =?us-ascii?Q?KQdLAFv7ytoDOCK51fskhgqJV18Mg8klZfER+/9GB+z3scoO7AulSW4E60TO?=
 =?us-ascii?Q?kJ9P2GZYPhlJZRez2EJzCHavl94mEbaqojCyKoh4LHELWirxMuc+x0BTVZaH?=
 =?us-ascii?Q?oYXd8Dxd5zXAGLA+6UrMBSfd2gRH8Eoff35/bdK+JGh3IkkLPRdTe2FsSF2T?=
 =?us-ascii?Q?15W0ICtcpu2EB6K5BOEFIeNUBaiEy2g8uMXk+ioxEvLJw8MbsDSfQAyT+Qct?=
 =?us-ascii?Q?m3TpMoYciUgBB1/JNpyp1sumTcGDnmaiRfNTx9MsqMGEeMt/ocDWIjyzlERQ?=
 =?us-ascii?Q?e/UnXkS/S2qWkLI2awg16GWyxrSZB3xOHUFH+Y3xJk4sRpUIRlSgbfh+jaMv?=
 =?us-ascii?Q?jozSagX5x4J9QGCndebyH2BRK8nToBiFmnyLzMZxyuycpmkC8K+iDMO0g2gh?=
 =?us-ascii?Q?KZd+xR5hj2DXE6oLECgrSDiPVkFbDrP/03tcLGv/sK8rahCUDBbsKyabFE5L?=
 =?us-ascii?Q?RW8007tINFUu/476AsZOpFQqUykRz5GBkMQHRtamW5PpotANtmYWOMMjCeuP?=
 =?us-ascii?Q?73slTu0SQBjkGbCJNn+AXrILyNQSu8wMM3BKBNpoeAFyvc+0hgGGlaICpWyq?=
 =?us-ascii?Q?2aqw9mS8fFF0+/tQ+e3XIgvpEumkjWIiC6qzacI8Q9kzlB9z3rSOzsJP9Rg8?=
 =?us-ascii?Q?lMChrhR2+cu0yhem8KtPOG2lfsG4MMVtbpUOctHsDC+fszvW6sTh6cTh2T9H?=
 =?us-ascii?Q?pP/HBpl8RgRn4BQHJ3+BgBONiBx0XwitmUh6NqcbJ83wQhh7rUwtSUqFUoNL?=
 =?us-ascii?Q?eOlVc9+Ulg9rCF3CY3Jz1uTF0niRAlOB1FcuYQCSfpylHF1vrIT0Po/NNIXa?=
 =?us-ascii?Q?El3nhntzMVQzSuUhxpfzaHE8WHaLdADhWd3Umx04hp66BT94kqXaNezanlsp?=
 =?us-ascii?Q?RxfgPTFvMnrSvYGyP8M690kSWrahqePtgPsUXCr89zrMSKDFfjUA?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9640d1dc-1cfb-40f9-9448-08df59f37880
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 15:03:54.6018
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: EjCCjmKGxPY+iTQtty+eqbbZBv7wkScsZDtwM6ZIUUDe63FpQT8AqQOmHMVOYlkwntKl4p1N4bwp/Vg5fy4Q3hUzPDz9vCqQJj9/rhbmS3XOUWPzdS4ycPuRK+kKxx1o
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AM9PR04MB8988

On Mon, Dec 14, 2026 at 02:49:26PM +0000, Laurentiu Palcu wrote:
> imx95_bc_probe() prepares and enables the APB clock first, but none of
> its error paths release it: a failed devm_kzalloc_flex(), a failed
> devm_of_platform_populate() for instances without match data, and every
> path to the cleanup label return with the clock still prepared and
> enabled. The cleanup path also leaks the runtime PM usage count taken by
> pm_runtime_resume_and_get().
>
> The return values of devm_pm_runtime_enable() and
> pm_runtime_resume_and_get() are ignored as well. If the latter fails, it
> has already dropped the usage count, so the pm_runtime_put_sync() at the
> end of probe triggers a "Runtime PM usage count underflow!" warning. If
> devm_pm_runtime_enable() fails to add its devres action, runtime PM is
> disabled again and the device silently probes without it.
>
> Check both return values, drop the runtime PM reference in the cleanup
> path and disable and unprepare the APB clock on all error paths.
>
> Fixes: 5224b189462f ("clk: imx: add i.MX95 BLK CTL clk driver")
> Fixes: b08217a25721 ("clk: imx95-blk-ctl: Fix synchronous abort")
> Cc: stable@vger.kernel.org
> Signed-off-by: Laurentiu Palcu <laurentiu.palcu@oss.nxp.com>
> ---
>  drivers/clk/imx/clk-imx95-blk-ctl.c | 28 ++++++++++++++++++++++------
>  1 file changed, 22 insertions(+), 6 deletions(-)
>
> diff --git a/drivers/clk/imx/clk-imx95-blk-ctl.c b/drivers/clk/imx/clk-imx95-blk-ctl.c
> index 84b6609343b15..d377273f2b6d2 100644
> --- a/drivers/clk/imx/clk-imx95-blk-ctl.c
> +++ b/drivers/clk/imx/clk-imx95-blk-ctl.c
> @@ -394,17 +394,28 @@ static int imx95_bc_probe(struct platform_device *pdev)
>  	}
>
>  	bc->pdata = of_device_get_match_data(dev);
> -	if (!bc->pdata)
> -		return devm_of_platform_populate(dev);
> +	if (!bc->pdata) {
> +		ret = devm_of_platform_populate(dev);
> +		if (ret)
> +			clk_disable_unprepare(bc->clk_apb)i;

You already use goto

goto disable_apb

Frank
> +		return ret;
> +	}
>
>  	clk_hw_data = devm_kzalloc_flex(dev, *clk_hw_data, hws,
>  					bc->pdata->num_clks);
> -	if (!clk_hw_data)
> -		return -ENOMEM;
> +	if (!clk_hw_data) {
> +		ret = -ENOMEM;
> +		goto disable_apb;
> +	}
>
>  	if (bc->pdata->rpm_enabled) {
> -		devm_pm_runtime_enable(&pdev->dev);
> -		pm_runtime_resume_and_get(&pdev->dev);
> +		ret = devm_pm_runtime_enable(&pdev->dev);
> +		if (ret)
> +			goto disable_apb;
> +
> +		ret = pm_runtime_resume_and_get(&pdev->dev);
> +		if (ret)
> +			goto disable_apb;
>  	}
>
>  	clk_hw_data->num = bc->pdata->num_clks;
> @@ -462,6 +473,11 @@ static int imx95_bc_probe(struct platform_device *pdev)
>  		clk_hw_unregister(hws[i]);
>  	}
>
> +	if (pm_runtime_enabled(bc->dev))
> +		pm_runtime_put_sync(&pdev->dev);
> +disable_apb:
> +	clk_disable_unprepare(bc->clk_apb);
> +
>  	return ret;
>  }
>
>
> --
> 2.53.0
>
