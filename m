Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=52.101.72.0
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796832191;
	b=Vc5YkhXKHUsum5qqUm2DqK3462hwDtDu+DPe2t82hAWrNHCTp5FRMQRTeoklPq9YS745
	 vtEU5q2oBheftPrWF+Wi9cJFwBlsAnL6upaxg5XGf3K1s5VPsrO44tIoKkLh0YndIzgfm
	 C+FXMxXGWVTOdKHkGWylygmthIJ69Xm6YxpXmAFVbNMPHwqOuIaP3LV8OpoiPrzhMywb2
	 c3tR5c4nnwNEWjHu/xL8ybkcjQjSIAHLMjWGdxMQ6ANjDd1kxml1zIE6TOij1XK17WwLh
	 3tPFdBdw0iV+kIIJLusAhxI72fb0ESoI7yWyvCxhq7Q+bPW5Jqrg9S8KqRM2kcoxKhg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796832191;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:X-ClientProxiedBy:MIME-Version:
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
	bh=vkLFnadIwwFlKwpD7rTEb10PQmFsRm3aFxrtntEaNlA=;
	b=Jg+ovMBIFofPJC41z8A6CxjO0vYb+fIAoII6iIUIvimKcAqCWcsJnCkbzq+CTH/v1AYz
	 YzNtcDl0r979P4GCBKqOnHq6BkUqGhxXE9T2EGUHQben4BsPELiaynKa2Afeq/SaM6cUe
	 n/5Sk/yvOxExPDMnGzYgMsPhiVLQO0E+M8Zssfti+5cSFhcQ5ayGXOV46+2/NxTKH9GmA
	 5gc34LkAFwLV1YRY0RCdEhUBK+/JC45BsXzc9AhKKuRhMLa+ZLfj+Dfiwis2io1+i7QP7
	 hW4CyAVtV9bvdmxtpF2Zl6D3i51IFWWu/5/WpXcShr3jnPBS47NUiuV7ORsyTsE8ZTg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=fail reason="signature verification failed" header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=Ia1CzkK4;
	arc=fail smtp.remote-ip=52.101.72.0
Received: from AM0PR02CU008.outbound.protection.outlook.com (mail-westeuropeazon11013000.outbound.protection.outlook.com [52.101.72.0])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB034606A31D;
	Wed,  9 Dec 2026 16:03:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB034606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=Ia1CzkK4
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=TuEy8zqwO1EiLW+S0MTEc0r5Z87kO31dui36O1uokh+cwbddRrQUOrgF6PJ0l+3r2Mw7i+ePRps1Nx+ecugBXAWqByWJ2S2dZMWqvfXSiOTayZKe5ExOAqMMsmDbDoFSiYOgd2Gt0H7jmCf+P1uJtPK0R9s2qWeUy4+Qk6ZNIGQFItPnICeJudEpa7lXLloEBF+G1V92yo1lF9oPMwnE02hfQlZ3Mmlq0hJRhmNaHWfjh+l6bifsCaKLmqhplkMHJL++Of1uma2SRP6hZ19iDYSlaYws4GJMg9hPiy/N2AHGLQtcesVztO2VK43Do4PV9gTh5m30Aq6bAbG59dQmIA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=KJVVOjrBnFkO72FRzXL6zP6vs8jWA3SpmGgriE3GNsU=;
 b=IP5Ivm/s7EGPUfuIF7i5tbGVG1XZuk3U9txxhTW8BRTpkNx4SuXgXdT/EDFwP9Q1tTqGY/H17J5jw7Ay4KozkKS00pD6j+Dmfhk5T0Yrjyj1Az5XGltTxXVrBEdAFx5lX6bEId6vus60Fl+3XMVXcnWmR55nIMf45gdRDBTGjnAKD15sBWp3p3gKwSWl/1ZggkwD7OXs9apeTcufI9siWjL9hZKYWu7XWSJuGe2LYIfVjlBdP+sPgwE/3MA5dL8y3b9TP/x9iid0bC4GxSSVGMs+Z+07Np/c/YV9DqgrzwbkrtJmq+VtsZDjK3MK3v1sh/6CSmYNSUkNrBOcBpU33w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=KJVVOjrBnFkO72FRzXL6zP6vs8jWA3SpmGgriE3GNsU=;
 b=Ia1CzkK4E0pYpA3yPab4FzC1zErRg/CS3PJwjW3AyyrsSeQH9LR44shkSsYYfH2L9JjdeByirUnknOhYtwX7rMpc+qBrry1myrDAU/I+7omVV2HPShdlpxIvxQ9v2v8w0u9qmBChUsRGg6qplNpKOUg7oG1486SYrTbDZnKJe4BdpSae/FeA3CuARyD68m3ZV+4e6sbzlCw3BwYjKaxn4D/PALomBPnmcmxmCQ5oPptBHXhzfsn0cFh02T69hJToPxtcynDtMK/eIrEpkBTmO9Ngu361vgt3ohdk7+5vY6xWLuPJnTA4NtW/PIoA/mL7QzWSg+l5i8poL7m9UUM91g==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by CPHPR04MB893840.eurprd04.prod.outlook.com with HTTP via P2P; Wed, 9 Dec
 2026 16:03:06 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0709.005; Wed, 9 Dec 2026
 16:03:06 +0000
Date: Wed, 9 Dec 2026 10:02:53 -0600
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
	stable@vger.kernel.org
Subject: Re: [PATCH v4 5/8] of: property: fw_devlink: Follow PWM nexus maps
Message-ID: <axl7rRoq_1F_doHI@SMW015318>
References: <20261209-fw-devlink-nexus-ready-v4-0-f3b591e01f1e@toradex.com>
 <20261209-fw-devlink-nexus-ready-v4-5-f3b591e01f1e@toradex.com>
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261209-fw-devlink-nexus-ready-v4-5-f3b591e01f1e@toradex.com>
X-ClientProxiedBy: CPCP307CA0004.DNKP307.PROD.OUTLOOK.COM (2603:10a6:380::17)
 To MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|CPHPR04MB893840:EE_
X-MS-PublicTrafficType: Email
client-request-id: 998908f5-9788-4af4-ae44-f0962f7119fe
request-id: 57d85a23-cb0a-4cdd-0800-08df560de938
X-MS-Office365-Filtering-Correlation-Id: 57d85a23-cb0a-4cdd-0800-08df560de938
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|23010399003|366016|1800799024|7416014|376014|11063799006|4143699003|261009223027099003|18002099003|22082099003|56012099006|261021121427099003|261021123027099003|261102123227099003|261026140227099003|261028144727099003|10067099003|261026121527099003|261022105027099003|261022075727099003;
X-Microsoft-Antispam-Message-Info:
	oc5CDC+uDfNCa0W+riE+jyddWh3Zo5RoBWmuigGgDVMnI54Ozd4qIGfYGRdxudxqTH7HkvZOvDSgyx3MuLfDVo9plIh+X2AFbNHvOYPhcteIXLqYcTrYebj1x3rd1/Qm4qI8f3VqO8bjq5psW1zfvNNj0Vjkw7BbgJQf3w7SSsvCel26a1VfGOtmVcS9966szEoWejlxnuoCKJJ9a+Pq2YnoJpCYgp46SuO8vLP1X7HhRjX5RZ4Q1hgKO5u5r3K8RnellTW8LwNKdrOFrxf3csM0TXX8nMI8kzqpzCGqjZ7OZsn+J5EPLxe/qUo/CtqVqEaH2YLt32vol4MFde/1l2GjtqZ21Z87cKOXWM1I1/cIIEL9qd5H9OOejhAMy2TZfXX2IuSBwRkcSCARynbIVUx2OAzLI/BTQGW5F4gnGH6ku8j7euH3v47odyireNNzsKLfOEO7KXNRRpVF2tWuvJJzgleAlAL/T5AIux2ezi4e+e9o6Ya+82LZkeiP2rZDwMUuNcYcCO+W3iiDbYgHrsuUkteBfGMwzrTG+NTkbG79tEC5nYhTiasBAO3O7bpLrSO/nP+mw9CcV0ibbw+2MxDhcfzVHuzpfT5erUhOvlZbGxPYgxP5/TN1vNC1mYqY
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(23010399003)(366016)(1800799024)(7416014)(376014)(11063799006)(4143699003)(261009223027099003)(18002099003)(22082099003)(56012099006)(261021121427099003)(261021123027099003)(261102123227099003)(261026140227099003)(261028144727099003)(10067099003)(261026121527099003)(261022105027099003)(261022075727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?iso-8859-1?Q?QKoKCJu3VHY5zMyymMRsFr1+BItLmm7z+xuV8vFnX5D/1sAAkp9LsQxOKw?=
 =?iso-8859-1?Q?88V/swpN2F75wnIWx5/J2Ttb2L4t8pEsCa0UWALhrbUls7rtViS0NON83T?=
 =?iso-8859-1?Q?6gXK3pt3m0xWnT+9G4O2VL/Nqt/wMABf4G3JNXV0El1zGx03tDG5VPtWY8?=
 =?iso-8859-1?Q?ajxtJMFA+hvMMUolCig0z8P4udfgWIsrYzQzuowKeRST0Hjif81rPtQdfC?=
 =?iso-8859-1?Q?yjZ9HjFzfxV7xHpEXklibY/OJe7opOK7/fUNuJgk08W/7NOuoswl3LemxD?=
 =?iso-8859-1?Q?rMSU5NLZtsej4YRLVIQgvcIdQ5kwLPonMM1S1XU39Hj8kPbaMxdXVGEK7b?=
 =?iso-8859-1?Q?y3NvyaYKnqmHs4j8/6OOVZkgmPWDmW3jnge39LsMjJTKTT9xSXPGx9gFug?=
 =?iso-8859-1?Q?EGLZSrlRL6RVzsHGbavkrXvSfaXPZ2KWr9cyZkt9Tn0ncKXOvyaafSZiIc?=
 =?iso-8859-1?Q?IFdGqJD7cHBMyhVHe1ocHc+b6nPSwvY9Zi+r9N8LaT9YQfFYjfh5OKTJZ9?=
 =?iso-8859-1?Q?KsASJzRgOWzPP3UX+r/gfc2ynKT9NXCVMU4HKcU3JHeQv5wzQowVHc24eF?=
 =?iso-8859-1?Q?/IHWFc8plhAeS9z//567rp2kexNHOao34sLZSKl7jrpr30TvyaVCemI5HG?=
 =?iso-8859-1?Q?JBdZJUMTgXzDAq0AYYW2mpQzBwH9q6gr1stzP7o0wpLYf8ezvVGCRMBNCj?=
 =?iso-8859-1?Q?TprdJufKyaFYn1PNTP8xmT7Ue8YeSsZ+FhB2Rtplqq33Jxurk4q9SZgYXu?=
 =?iso-8859-1?Q?zpeNKSh6y2wPoIEFxbSkoWg2Wsy1n6ssI+HUhjZ90rw1sJFYVstWjVXsUM?=
 =?iso-8859-1?Q?hFiWPWJl4sGXCZ9ffF9OtJuJo96AOT28VD0bOPUsrda28Si7qU4T6qUYK7?=
 =?iso-8859-1?Q?iLIh8bJ9evfvDyeZ8aVUNYigHDbRUwQccAD0uzQxp5tg/pNglT427HelzI?=
 =?iso-8859-1?Q?jsnosVUc7g4FbXvj9uAJ+5pS1oyDtdRSDhYcwQ5WsPK2uvpPnokdmzhMRB?=
 =?iso-8859-1?Q?rHNKS3/HmqR9QS4Bf+GDbaJxwVZJIvAyAGwA9o+cWjv+ON/CgzNKLJCuBj?=
 =?iso-8859-1?Q?gfv3vMOoW9jdMs0lqS1sdbVW/71FBpd1P9daCCLkSSiWT0km7NOzAouJj8?=
 =?iso-8859-1?Q?/oR5mtWT4GFbPYStRIegLM8tv827YXGgxJPsJ0h0mfeVBM/AO6GUp+RsnA?=
 =?iso-8859-1?Q?jU2P6rcUVKLdt3jcCk4Xfw9pxGVM26kBJQAbWJ3Tmz3v7hdNcVXg3aELZN?=
 =?iso-8859-1?Q?vOCpvE2R6q1KQ1dkrSpeZ8Gk/wz2Dhq15cmVbZgKKwN8vNIExylYO69bKB?=
 =?iso-8859-1?Q?C23RTSVPQxlY0D/k899UN+wO9wZ31a1MmIkoFZqZKzGnOtXLPibv5Z7w8i?=
 =?iso-8859-1?Q?P3GP9ER1tkk0e/6pz8yEwmpdLI0KIiV6MEmuRxVGADcnq+xEyPoekf+WB9?=
 =?iso-8859-1?Q?9f1KzFfQeUUw5VTOuHVGIO/eAJZOwxTEfIrLvkLIgSEff4kSk6huXpDI+w?=
 =?iso-8859-1?Q?ydusNlrb8grnM2F5p8VLKO6EDAYFToDuDQ2bthRgAZiOz8qce1t6374Viw?=
 =?iso-8859-1?Q?F0EHWNy9tZAmRsy2Wh9qLZxCtEJs6Kf0JKs5iC9JwgzuKstYmANdVsDrT1?=
 =?iso-8859-1?Q?bqmhvWmPCLCLbDrZzXnxVhOxggFY2kG27Q9tToUNtk7LbuegZbEDBidkJ5?=
 =?iso-8859-1?Q?ec0dq5SSK6Kfb7XCiZIqbjYMC06BFZzWXYfKeR9X/0pmkhHOLOELP8a3L3?=
 =?iso-8859-1?Q?5GjZP2h4fNU/6bpaehNErJgmIxAgijMg0XL+OcIH9qkrqclUlkrknEk0C6?=
 =?iso-8859-1?Q?MW0Mz2HZgLXYnVpuZXIDEn/BwytkSolRYsbEu1trNBf6Ns42W/6q?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 57d85a23-cb0a-4cdd-0800-08df560de938
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 16:03:05.9987
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 5p9gJrRPMMRqcZBfF2pdLMNvWgbdxiQH+owSQH9h3PXS9LXY3liSxLSBJwJkoghfGbez0U2SEOgA8caoZei+LqCxAckH16JiVft26cNwUnyPTOfan5ozwJ6yM1C6Edei
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CPHPR04MB893840

On Wed, Dec 09, 2026 at 11:24:20AM +0100, Ernest Van Hoecke wrote:
> From: Ernest Van Hoecke <ernest.vanhoecke@toradex.com>
>
> PWM consumers use of_parse_phandle_with_args_map() to resolve specifiers
> through pwm-map properties. fw_devlink instead parses the pwms property
> as a direct phandle reference, so it records the nexus node as the
> supplier rather than the mapped PWM provider.
>
> A nexus is a translation node, not the PWM provider, and need not be
> populated as a device. The resulting fwnode link can therefore remain
> unresolved and indefinitely defer the consumer while
> device_links_check_suppliers() waits for the nexus.
>
> Use the map-aware parser for pwms so fw_devlink resolves the same
> provider as the PWM consumer API. Direct PWM references continue to work
> because the map-aware parser returns the original provider when no
> pwm-map property is present.
>
> Fixes: e71e46a6f19c ("pwm: Add support for pwm nexus dt bindings")
> Reported-by: Leonardo Costa <leonardo.costa@toradex.com>
> Link: https://lore.kernel.org/all/juuc4af7ndbajcl7gzf4tg5qz2q2j5tt3rvql4jbauradujrre@gc5nbdhhixaf/
> Tested-by: Leonardo Costa <leonardo.costa@toradex.com>
> Cc: stable@vger.kernel.org
> Reviewed-by: Herve Codina <herve.codina@bootlin.com>
> Acked-by: Uwe Kleine-König <ukleinek@kernel.org>
> Reviewed-by: Saravana Kannan <saravanak@kernel.org>
> Signed-off-by: Ernest Van Hoecke <ernest.vanhoecke@toradex.com>
> ---

Reviewed-by: Frank Li <Frank.Li@nxp.com>

> v4: Rename DEFINE_SIMPLE_NEXUS_PROP() to DEFINE_SIMPLE_MAP_PROP()
>     (Saravana)
> ---
>  drivers/of/property.c | 11 ++++++++++-
>  1 file changed, 10 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/of/property.c b/drivers/of/property.c
> index 34609b8339a4..7b1bbc04ec1c 100644
> --- a/drivers/of/property.c
> +++ b/drivers/of/property.c
> @@ -1331,6 +1331,15 @@ static struct device_node *parse_##fname(struct device_node *np,	  \
>  	return parse_prop_cells(np, prop_name, index, name, cells);	  \
>  }
>
> +#define DEFINE_SIMPLE_MAP_PROP(fname, name, stem)			  \
> +static struct device_node *parse_##fname(struct device_node *np,	  \
> +					const char *prop_name, int index) \
> +{									  \
> +	if (strcmp(prop_name, name))					  \
> +		return NULL;						  \
> +	return parse_map_prop(np, prop_name, index, stem);		  \
> +}
> +
>  /**
>   * parse_suffix_prop_cells - Suffix property parsing function for suppliers
>   *
> @@ -1426,7 +1435,7 @@ DEFINE_SIMPLE_PROP(extcon, "extcon", NULL)
>  DEFINE_SIMPLE_PROP(nvmem_cells, "nvmem-cells", "#nvmem-cell-cells")
>  DEFINE_SIMPLE_PROP(phys, "phys", "#phy-cells")
>  DEFINE_SIMPLE_PROP(wakeup_parent, "wakeup-parent", NULL)
> -DEFINE_SIMPLE_PROP(pwms, "pwms", "#pwm-cells")
> +DEFINE_SIMPLE_MAP_PROP(pwms, "pwms", "pwm")
>  DEFINE_SIMPLE_PROP(resets, "resets", "#reset-cells")
>  DEFINE_SIMPLE_PROP(leds, "leds", NULL)
>  DEFINE_SIMPLE_PROP(backlight, "backlight", NULL)
>
> --
> 2.43.0
>
