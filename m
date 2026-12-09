Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.64
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796832027;
	b=rngEHdKDaJHm1eqQhxGTDV7gCQ/K2Io2PR/bzl4CGKHGyzhOS5zTke9MzNKwBQgju6HS
	 ikp8jCNapxJmYshYBcrz8qOs6sl7A0oHul8TSH6jPS7xCwR44M2eRyX9mLc03Vz3PlR+p
	 mhCSOSiFh8DLDKaLATovbSYWQBDmQTDL1LMjmeibtxwL24RvMsErcux/4u1MAKS8LxfZH
	 1H9AQJre00OfHrHa7hH/0AvZR1ZnzEtcCK2jj54dL85XDSnB0qTS8CU66WCYosDW4Zd5d
	 8xROpgAVuHofLtl1oDQCOAZpCcECsYm5IOjdbGYKhZiMrvaSejxHSgojUJibp4QZvUg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796832027;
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
	bh=dVvzYpYOZRHxBKUjPlDDk4fhZXj4uCfxcICBRTkEtmM=;
	b=iGdXecwDziKZYxITOmSjUtC+4/uSUhEsuZ668nJMD4IQWYss5vKK4mmyti+G7VO/aQYj
	 VGYq6Z3ylTPKz119Uc1q3fPfCGTBPPflTJJ507JFP+718SDEIZThwoO9QCfyoQOGmWKHx
	 23VbEO3QCp7nZAxcPXVO6q5m6m2GpzYO/Vokyi5/cnbx5bTXed734jXEQVPxk436i9zX7
	 5XpLBUHpfaQRMuUxkDSqOb/+Uw4GxBC9GyOnoMgkDKzhJdasrJnWDVx0QnnEpzZWlWwxt
	 BW+rhgpIy8FPOHRjifeMTAcMlHeROKcXMX3W+lY1MxVMY0Ate1q1WbmHwXJyBc3rXrw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=i8Y4nVbe;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.69.64
Received: from AM0PR83CU005.outbound.protection.outlook.com (mail-westeuropeazon11010064.outbound.protection.outlook.com [52.101.69.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5AAE606A32D;
	Wed,  9 Dec 2026 16:00:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5AAE606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=i8Y4nVbe
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=d4rkgqO/iPE8675yUoL7fqOl3mL7STTD/c86TgQ6JDYXDpvLUVB7tnmclmhm9FQLUGuQqRa+eyGglu4NMa1ybJUwf5T4goeibBJqfzN8QVWol3gybMyAsTEWuAXmx7OZ594SGWuQ4vSrLC8fDlb0GJxYxLdubLl63y2rlfociISk0d0qAXNw6wm00I7F8967C/6Usbqq6dXXJltLb+VcudnxqoEDivGIyjX9t8YV9f0XpA3V56WMiG7PomGpVnMfGCdTtxFiKGiyelLsj+LJkI/t2kq4hcI+Zurymddinpu5/gSIiSc/NEcUw9OWd6oFwA623I3U8xI1+4yyvqZ7rg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=dVvzYpYOZRHxBKUjPlDDk4fhZXj4uCfxcICBRTkEtmM=;
 b=ekDU5bq6QnPPoKU+rShpnwpE+5Yt8q23+DM2zgV7YgFtWqHIHNfNHiCVmh+hQLs72PMdbmKysOB7R3yCzVaOYh/cdUHQoA6OL5+/XFg5oRSDAGgrtjvxduFXcGm0PAyIJpTLVVmshp4PmRrY1NJDyFD6DWdX1RuOBdc3PnqUzFqSJnJG/9BV2H4J7aH/FA+XXrQUG6n/mz3dtX5zmwfN29msGP8QHt22oniQK2bCswtCiPNTZbldj8WAbi+oSdY9WQOKcRp7QxpFWQSNlsXqmdMVNZGNeQc3T2Uuy4fJjofuCaUOCYIeo1mW0lYLi633MW1uLZh/G9vu5D/tF2acwg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=dVvzYpYOZRHxBKUjPlDDk4fhZXj4uCfxcICBRTkEtmM=;
 b=i8Y4nVbe8xFPH2eZsHDLHFi30ocOXdqnuwYMHTtAtL1yX7b8+TI7p51W+hhLbtPp+/+wp75ObD+qfn+fH0aHPpD3POzg9+5EU217cIy4cYR+Y2/w1+HRm/6PbEOk+EWJJRSCBYYpbiKE1JYaR92FVr9TKTPw218Auds++ev+LbZ1hnHiAYeIoku06oseOOrbsoJ1LzmiCkqzEducFlcdsq5P8aznD8zhkwdLcDEimGVvaxeZ+ir1pZD/0CTEFVUXpDMtm6U7OpjyCp93K4NEAAjcBwHy9Ex7dqnSZhu8CT2uB6f0WCxj6XswM2Qd4l4ymIvh3BZpsCTgE+YoH6g0Zw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by VI0PR04MB10662.eurprd04.prod.outlook.com with HTTP via P2P; Wed, 9 Dec
 2026 16:00:22 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.005; Wed, 9 Dec 2026
 16:00:22 +0000
Date: Wed, 9 Dec 2026 10:00:10 -0600
From: Frank Li <Frank.li@oss.nxp.com>
To: Ernest Van Hoecke <ernestvanhoecke@gmail.com>
Cc: Rob Herring <robh@kernel.org>, Saravana Kannan <saravanak@kernel.org>,
	"Miquel Raynal (Schneider Electric)" <miquel.raynal@bootlin.com>,
	Kieran Bingham <kieran.bingham@ideasonboard.com>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney@redhat.com>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Uwe =?iso-8859-1?Q?Kleine-K=F6nig?= <ukleinek@kernel.org>,
	Herve Codina <herve.codina@bootlin.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Geert Uytterhoeven <geert@linux-m68k.org>,
	Leonardo Costa <leonardo.costa@toradex.com>,
	Frieder Schrempf <frieder.schrempf@kontron.de>,
	devicetree@vger.kernel.org, linux-clk@vger.kernel.org,
	linux-gpio@vger.kernel.org, linux-pwm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ernest Van Hoecke <ernest.vanhoecke@toradex.com>,
	stable@vger.kernel.org,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: Re: [PATCH v4 2/8] of: property: fw_devlink: Follow GPIO nexus maps
Message-ID: <axl7CnoPO_HZjXj4@SMW015318>
References: <20261209-fw-devlink-nexus-ready-v4-0-f3b591e01f1e@toradex.com>
 <20261209-fw-devlink-nexus-ready-v4-2-f3b591e01f1e@toradex.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261209-fw-devlink-nexus-ready-v4-2-f3b591e01f1e@toradex.com>
X-ClientProxiedBy: CPAP307CA0006.DNKP307.PROD.OUTLOOK.COM
 (2603:10a6:380:3::14) To MI3PR04MB12438.eurprd04.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|VI0PR04MB10662:EE_
X-MS-PublicTrafficType: Email
client-request-id: ce18818d-d2bc-4a5e-9eda-6369ee6e1335
request-id: a9741590-64d5-49c1-d7bc-08df560d87a2
X-MS-Office365-Filtering-Correlation-Id: a9741590-64d5-49c1-d7bc-08df560d87a2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|23010399003|366016|1800799024|376014|7416014|11063799006|4143699003|56012099006|18002099003|6133799003|22082099003|260925021911599003|261026121527099003|260925022911599003|260925021311599003|261022075727099003|261022105027099003|261028144727099003|261026140227099003|10067099003|261021123027099003|261102123227099003|261009223027099003|261021121427099003;
X-Microsoft-Antispam-Message-Info:
	cnUbkDzttZVGa0ZbNL/heelHHs7NF6xMxz+Zr6WzNeRTKjsd2/E6I9Dee/unCfeehEU0hyjCG05ZhFoFwfVd+0wHSfDaWeOB/F2EWzF0SNi7vvsZ+tfWiPys+VaeA0m3RxppmuKn6fjmMbPbWi3bezmvqPkNBsxO/ORdT3yGeOFKIJU9oJMNsHDR5bIS/YclIc78BhkNxcq9oled3qXwSl6K0VgPXiAdsfxlszXHOCUruuNDa0tg2GUv/JGi7BLDXsoE/9vvXDJ4rlwjrh0/4JR85VwfnaVKEfY9zZWxBtVhyTd+IrAHuOlQQvLfEIkFrEcwM5txEbTx3fFLeJObI5CGY4DmrjQNvTI5jtfhzxVGhknfrObHbbe8Q38gLE1ZcKFvpB5yf2XCRAQQX6k8k0TQxMEdydKnytpJSzrTijawR6biwTdyoKDhTzUGh1TSlKNBzYritPMCjhOfrRjMm/527LDX7uVMu0CCiMTPUt5FwiPUIV72G/1lza0u1NXf/cpAR+WB8sXR3Jc7ryAs5TFOJBeKZysSZc+Tr1k10T5VzRumShrcOeeXKiSOp1ZPpMxI4ut/Oast8ugy/qoEoMfDM4bGB29mYRMq01RtbRo=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(23010399003)(366016)(1800799024)(376014)(7416014)(11063799006)(4143699003)(56012099006)(18002099003)(6133799003)(22082099003)(260925021911599003)(261026121527099003)(260925022911599003)(260925021311599003)(261022075727099003)(261022105027099003)(261028144727099003)(261026140227099003)(10067099003)(261021123027099003)(261102123227099003)(261009223027099003)(261021121427099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?VeqK+EHi/2G/mjs6QP1tDqVHOC6ibuUgUTMNqhrCd1NGz5QR8EW3/4wzWtE6?=
 =?us-ascii?Q?NIkpIxudOYUuItvKLcD5RsKE5Bv7TJV4PqxR7HfAW9czmDQA608/C0lvcdlZ?=
 =?us-ascii?Q?b+OrqD8i/5yN+TXjpTgzNSfNvWETLlCGYfC8Bkr6V/P0uUCsvX6wj1Kg1i94?=
 =?us-ascii?Q?S1mRjpa3uhOFKRGVOgWxCJp4G8sQWQjqcTf60u4DGc6sQOwWsyue8+6aLt0l?=
 =?us-ascii?Q?lTMB4Wta0C1e6poEJUz4EtOqBjrAfSTdqbFwFDtU4YBEEMq9q+WZ0taHQ62y?=
 =?us-ascii?Q?eArqXWjfXpryKhtdfYbfCxwzk/zQWqlZF7Ylg+g/surO0zDK1CI2tYgpRRmm?=
 =?us-ascii?Q?wGaOdYQ/gbMlYwuYAFNlfst2/YdEekkkj3Sf3dNo7I32BHkJ6KBKK6evFwx1?=
 =?us-ascii?Q?sEsGpIqG+WyQLJ7QMdC1eIUmuIf65a317uLiXOrerJT3zUfN0Y5sQj135pLI?=
 =?us-ascii?Q?sAywHqEsOo/ZMqyJhMEe7bMeterE7OX52xqgI24Qfr/m3g/DkVpK2FfAV+iC?=
 =?us-ascii?Q?0KABXQcyoOXmBtCMFMpzBeXi8dN7+yz0aS92l6H1Ip9TBV4xaApvSSSCoMGW?=
 =?us-ascii?Q?sdEg3lf7+t+Yud+100OAeKayXTwz09jYNbqtSciPeXwyEoSig+qoNCUxg3Bg?=
 =?us-ascii?Q?sY6hWBH9o8BRgr5cqFmjkt7eDf15kZBKNffN81oZAnJW2xn0D+nECA/5QlMT?=
 =?us-ascii?Q?FzDFUKT97Mg70GkC55fRoqWhfPszEet1NgxJQxqJ7nNr399zRg3HEgjoiVT5?=
 =?us-ascii?Q?LBqEiM/ajeK/dszvjSJYQRE9dGluPaoBykog2YGR/VYc5DP91Lef0FNdCc5x?=
 =?us-ascii?Q?9pprRER2RAMndsOCwKf/H+gRoqNRfivAlMZzc1Jjr2O7d0izqXGNAIMdCRuj?=
 =?us-ascii?Q?TRIKxFG5KnzeMvJHITKhQRMAntZf01OSNJXsksZvkUVFIyCcIv5jhijAA+Rt?=
 =?us-ascii?Q?G+JEWlQpk1uYkjsVAFLvg/Ca7eC3a6THEwA8tb+acP2zACkV9gWxGMW0f3Qc?=
 =?us-ascii?Q?1FF3o/s5J/HhL3GIcK3ZPn+DaYXaiTy81dhnx9N8K2YltnrpyGVxHAYHjLKg?=
 =?us-ascii?Q?UG8GWvi9VSIrAI9ffUUI0Dc55uH1kZ45kVFuLqzbZFwcU/XgRQpYeepHdthR?=
 =?us-ascii?Q?wb4KjuBxRmmfhCylgGGiPo4jxRgYXgw9qu5BAxWamkQNRAv73Rew758BIl04?=
 =?us-ascii?Q?R3NwNqpXjxN0gnhD9fm3V5UE3fIdof68Qq6Tq/iW5Xj6JAWSpO/5tOE/+VLF?=
 =?us-ascii?Q?1oxTOoCgic/h/IguMtTl3c6jBjWSEkTaI/2hnbqvgvuD9kFru7camcY+IJft?=
 =?us-ascii?Q?2QsWBbQYjgNWanhycoUARy17577EAaO6uOx+WfVBWXecKniJ7e1vfquDgFYU?=
 =?us-ascii?Q?6u+5EWKEvodFcBKkscoAV0zJTME+6Pg85zLv9ikgiQNXs3lmr6ly8vv0HuGH?=
 =?us-ascii?Q?99JiiGuax8bd720lbJGoauiTaVNHOMDOgCfgBQgwT78Y4oD+QufVGKmxQ34N?=
 =?us-ascii?Q?Njn0Wd/WxxtuXML/BbP4caSWk+Cm02iuwFLNa1vFTaI2sUKklnvXSiTgqhTv?=
 =?us-ascii?Q?XZI+FLX3/jxC1y72TjreTyAECJGA3+QpnmTIYH4JCF6j292sr1Rj4gf6k1yP?=
 =?us-ascii?Q?a68ZysnjM7KzGWnVRtjasbRTJ64Ga+/gObrOvCGg6XGjGB5LVUpJV3HAcQJM?=
 =?us-ascii?Q?xZ6bcra/JAeUCIa3Ovfklu14TBPcD3A35NWxpfL5B07XjVwbqk5Q7XBYQGxv?=
 =?us-ascii?Q?G8YBaK4DjrPJYItDu3TEUux9H+YyRi8wIW9aZLfJqReWmBVQ53id?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a9741590-64d5-49c1-d7bc-08df560d87a2
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 16:00:22.2986
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: oHu7PDAG0kZHJ+CT7vRY9DzuFPOOdY1FPHMVpoTOCl/WU11nv5GX/kjDC+i5NLgWKmLgE/zBrhjo6ZxffjgN8GZYlaKs0XpNy+paVriLfDHuovTaRhCwTPWjOVEERDL2
X-MS-Exchange-Transport-CrossTenantHeadersStamped: VI0PR04MB10662

On Wed, Dec 09, 2026 at 11:24:17AM +0100, Ernest Van Hoecke wrote:
> From: Ernest Van Hoecke <ernest.vanhoecke@toradex.com>
>
> GPIO consumers use of_parse_phandle_with_args_map() to resolve
> specifiers through gpio-map properties. fw_devlink instead parses GPIO
> properties as direct phandle references, so it records the nexus node as
> the supplier rather than the mapped GPIO provider.
>
> A nexus is a translation node, not the GPIO provider, and need not be
> populated as a device. The resulting fwnode link can therefore remain
> unresolved and indefinitely defer the consumer while
> device_links_check_suppliers() waits for the nexus.
>
> Use the map-aware parser for all supported GPIO property spellings. This
> makes fw_devlink resolve the same provider as the GPIO consumer API.
> Direct GPIO references continue to work because the map-aware parser
> returns the original provider when no gpio-map property is present.
>
> Fixes: 7f00be96f125 ("of: property: Add device link support for interrupt-parent, dmas and -gpio(s)")
> Reported-by: Leonardo Costa <leonardo.costa@toradex.com>
> Link: https://lore.kernel.org/all/juuc4af7ndbajcl7gzf4tg5qz2q2j5tt3rvql4jbauradujrre@gc5nbdhhixaf/
> Tested-by: Leonardo Costa <leonardo.costa@toradex.com>
> Cc: stable@vger.kernel.org
> Reviewed-by: Linus Walleij <linusw@kernel.org>
> Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> Reviewed-by: Herve Codina <herve.codina@bootlin.com>
> Reviewed-by: Saravana Kannan <saravanak@kernel.org>
> Signed-off-by: Ernest Van Hoecke <ernest.vanhoecke@toradex.com>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>

> v4: Rename the helpers to DEFINE_SUFFIX_MAP_PROP() and parse_map_prop()
>     (Saravana)
> ---
>  drivers/of/property.c | 38 ++++++++++++++++++++++++++++----------
>  1 file changed, 28 insertions(+), 10 deletions(-)
>
> diff --git a/drivers/of/property.c b/drivers/of/property.c
> index 51db25cbcd4e..3237361704d6 100644
> --- a/drivers/of/property.c
> +++ b/drivers/of/property.c
> @@ -1311,6 +1311,19 @@ static struct device_node *parse_prop_cells(struct device_node *np,
>  	return sup_args.np;
>  }
>
> +static struct device_node *parse_map_prop(struct device_node *np,
> +					  const char *prop_name, int index,
> +					  const char *stem_name)
> +{
> +	struct of_phandle_args sup_args;
> +
> +	if (of_parse_phandle_with_args_map(np, prop_name, stem_name, index,
> +					   &sup_args))
> +		return NULL;
> +
> +	return sup_args.np;
> +}
> +
>  #define DEFINE_SIMPLE_PROP(fname, name, cells)				  \
>  static struct device_node *parse_##fname(struct device_node *np,	  \
>  					const char *prop_name, int index) \
> @@ -1361,6 +1374,15 @@ static struct device_node *parse_##fname(struct device_node *np,	     \
>  	return parse_suffix_prop_cells(np, prop_name, index, suffix, cells); \
>  }
>
> +#define DEFINE_SUFFIX_MAP_PROP(fname, suffix, stem)			     \
> +static struct device_node *parse_##fname(struct device_node *np,	     \
> +					const char *prop_name, int index)    \
> +{									     \
> +	if (!strends(prop_name, suffix))				     \
> +		return NULL;						     \
> +	return parse_map_prop(np, prop_name, index, stem);		     \
> +}
> +
>  /**
>   * struct supplier_bindings - Property parsing functions for suppliers
>   *
> @@ -1416,7 +1438,7 @@ DEFINE_SIMPLE_PROP(pses, "pses", "#pse-cells")
>  DEFINE_SIMPLE_PROP(power_supplies, "power-supplies", NULL)
>  DEFINE_SIMPLE_PROP(mmc_pwrseq, "mmc-pwrseq", NULL)
>  DEFINE_SUFFIX_PROP(regulators, "-supply", NULL)
> -DEFINE_SUFFIX_PROP(gpio, "-gpio", "#gpio-cells")
> +DEFINE_SUFFIX_MAP_PROP(gpio, "-gpio", "gpio")
>
>  static struct device_node *parse_pinctrl_n(struct device_node *np,
>  					   const char *prop_name, int index)
> @@ -1436,8 +1458,10 @@ static struct device_node *parse_gpios(struct device_node *np,
>  	if (strends(prop_name, ",nr-gpios"))
>  		return NULL;
>
> -	return parse_suffix_prop_cells(np, prop_name, index, "-gpios",
> -				       "#gpio-cells");
> +	if (!strends(prop_name, "-gpios"))
> +		return NULL;
> +
> +	return parse_map_prop(np, prop_name, index, "gpio");
>  }
>
>  static struct device_node *parse_iommu_maps(struct device_node *np,
> @@ -1452,8 +1476,6 @@ static struct device_node *parse_iommu_maps(struct device_node *np,
>  static struct device_node *parse_gpio_compat(struct device_node *np,
>  					     const char *prop_name, int index)
>  {
> -	struct of_phandle_args sup_args;
> -
>  	if (strcmp(prop_name, "gpio") && strcmp(prop_name, "gpios"))
>  		return NULL;
>
> @@ -1464,11 +1486,7 @@ static struct device_node *parse_gpio_compat(struct device_node *np,
>  	if (of_property_read_bool(np, "gpio-hog"))
>  		return NULL;
>
> -	if (of_parse_phandle_with_args(np, prop_name, "#gpio-cells", index,
> -				       &sup_args))
> -		return NULL;
> -
> -	return sup_args.np;
> +	return parse_map_prop(np, prop_name, index, "gpio");
>  }
>
>  static struct device_node *parse_i2c_parent(struct device_node *np,
>
> --
> 2.43.0
>
