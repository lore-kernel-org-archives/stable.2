Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.16
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798485782;
	b=F2pfg3UkyCVyABjG3wv2IJhVDenq58cm4T8vlC37Wf8TPA4XQmsgKehZxR4N67m8hLHo
	 5ItuXda8gBuOHkPe1TaQcs6OlhG/K3qWY3FndgAdwGAwPdOKpKrOEq7tPgvBc8GjEKBmG
	 eY0Yq4WUXU1Gu0ThePnHsyF1XpOEFcup1b9TDdghaSDuHKQ2SJH1VcMJDbvPRhECvigLQ
	 //PdtBeuFtKZ6TjE0MD1dzhJzEvQ7GYiRJucUTDtwEqwoTFCxL3toXPkIG8+Pgp3hact/
	 xoMKBTwSGgByOdFiB9nRFlrsEtHJKFMBnP2GQxSod55KCIqhH7/RCP8HYfOxAAgZG4Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798485782;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:Content-Type:Content-Transfer-Encoding:
	 X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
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
	bh=eBtQEm8WPL/+xyyHclL23vqiRs2stVMS163fGoONo10=;
	b=OFM8GHrrvP6iMPCHUa8XmvvVmCN/tZeu+HtR+KlTCVqToSmumMlLLYsFjDGCwRRBonI1
	 a67O9r4c62VwGSmdladBzwAXSKmItKKYfrGaJUmymwsRCvJhst7nVDMvMU9Rm01+s6Jof
	 fjfDYONoh2th1c0dfer4ioFEALfIpFosW7YX13Fs/SVn+hpMo2vYeSnoX8vnbpirsJs43
	 y5dh8Y4KJyi0Qssly0W6SKt/gF5M+k2am2mPl2D1hoGFgw9kJRyo31RViVhJVJR7m57Uz
	 R55Q6jcyzGirJSVkGfMloQFMyvLF6jSXkUN1cuFvq6vUIRvFSTO5aj/ch9Hl4o/WIxA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nxp.com;
	spf=pass smtp.mailfrom=nxp.com;
	dkim=pass header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=UP5bDOds;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.162.16
Received: from PA4PR04CU001.outbound.protection.outlook.com (mail-francecentralazon11013016.outbound.protection.outlook.com [40.107.162.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9EBC606A31F;
	Mon, 28 Dec 2026 19:23:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9EBC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nxp.com header.i=@nxp.com header.a=rsa-sha256 header.s=selector1 header.b=UP5bDOds
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=c2wam0b2LMw9QAnpHhADjHbGi9PePxVLd7Zu7tGFeuFsZCGnJmqC21MWztyzCDkAP8GZIVsNH2swxhNAAkZ9B5y3pojTWoKj2Audjzy2RZXXd1vZAdkhX5FgerX0yKLvkjUCgLvZYOmDJpSjK9D6vZDb3di3PrOiOM1dMF1RM31t/9+BYUPhvPjjjV3VOddYA+SW55irGnlClXdqS2DEarpDwZLRxuHtqMpDfzpYuX0zyNzYP17FRgv9nt7oIfztZIzsYF90RO/djVDTaLkJPux54ifoH73d0XiScMq1JCnx+o8OSENjB2rNfnqWmdOJk/EXP50dzbrkq+qV616Jqg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=eBtQEm8WPL/+xyyHclL23vqiRs2stVMS163fGoONo10=;
 b=B4od0DGhtWEIU+GujuL7xUWCW2SNPmjmM78GuN/1LEoQX+fO1Ftzo9sJGKkpPWrFvhSy+/aG0eCCgGqHtxf/ockene6n4n9zIXYwjNmPMcJnyac3M8/6mBEWV3FHc2ENCjZKr4C/G2FE9QTD871hZoDH0Snoef0PL26N/NHFIfVpSK0eeS9MclNhFzz68nlP8MFOuAJazj7VGroO/6QllvQ3MpS8L/sfXd7m8vZh3wOzpe3R0pTY1YnGgcuCQIQyWLLa094GsrOxUehZ8MboY7WA4egDNWbmvlUxWdvfvUmOuzDsMpCUqulubUZkjJXMMN1AeL/94CvwCQildy1B2Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nxp.com; dmarc=pass action=none header.from=nxp.com; dkim=pass
 header.d=nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nxp.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=eBtQEm8WPL/+xyyHclL23vqiRs2stVMS163fGoONo10=;
 b=UP5bDOdsshR44hZyIIs2AuDJswDH8LFlBjfn3Mgb6D5WhC4J3qP1rF6Qf+FYqA0w+WwEHzDivbhpU7r8ilIESf7hmcFfr0/C4TC0rTTfuA9Iv3G5QvrzEl6Adc9k9CNQCAy6GbHp5jC2Ev6hOOFC4tuJ5irqelo9MLlVKzMVyY0EGAMvst2i1maCKARMicG9fE5K5KMCJ/Qe0KL0CAK3N8wXksGH+A/06EcfhKiCuqnvNRQOoFAyXDLOLiUDJZTMrta95k9mDYUvaoM/DL+KfSqmK8upvoNcX/CpcS3qX2ZrDABGW+k7OK46vqsIowbAf9Zb7FvhNOVOBQ0iLaMAWA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nxp.com;
Received: from AM6PR04MB4472.eurprd04.prod.outlook.com (2603:10a6:20b:23::20)
 by GV2PR04MB12433.eurprd04.prod.outlook.com with HTTP via P2P; Mon, 28 Dec
 2026 19:22:55 +0000
Received: from AM6PR04MB4472.eurprd04.prod.outlook.com
 ([fe80::aed9:e8b9:c352:9ba0]) by AM6PR04MB4472.eurprd04.prod.outlook.com
 ([fe80::aed9:e8b9:c352:9ba0%4]) with mapi id 15.21.0755.013; Mon, 28 Dec 2026
 19:22:55 +0000
From: =?UTF-8?q?=C8=98tefan=20Ghe=C8=9Bu?= <stefan.ghetu@nxp.com>
To: Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Peng Fan <peng.fan@nxp.com>,
	Laurentiu Mihalcea <laurentiu.mihalcea@nxp.com>,
	Daniel Baluta <daniel.baluta@nxp.com>,
	devicetree@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	LnxRevLi@nxp.com,
	=?UTF-8?q?=C8=98tefan=20Ghe=C8=9Bu?= <stefan.ghetu@nxp.com>,
	stable@vger.kernel.org
Subject: [PATCH] arm64: dts: imx95-19x19-evk-sof: disable the CM7 remoteproc
Date: Mon, 28 Dec 2026 21:22:46 +0200
Message-ID: <20261228192246.25921-1-stefan.ghetu@nxp.com>
X-Mailer: git-send-email 2.53.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: AS4PR10CA0005.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:20b:5dc::13) To AM6PR04MB4472.eurprd04.prod.outlook.com
 (2603:10a6:20b:23::20)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: AM6PR04MB4472:EE_|GV2PR04MB12433:EE_
X-MS-PublicTrafficType: Email
client-request-id: 94591e3a-8cd7-4cc4-b21d-2939b95ca54c
request-id: 9666f071-cf1f-485b-6b53-08df6517f919
X-MS-Office365-Filtering-Correlation-Id: 9666f071-cf1f-485b-6b53-08df6517f919
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|19092799006|261223233116899003|23010399003|366016|7416014|376014|1800799024|56012099006|11063799006|261009223027099003|18002099003|261102123227099003|261026140227099003|261028144727099003|261022105027099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	uGpqKl0AvPSLAK0CXVxAVop3eHv80bX7Qkwse9QcXA6BBQOgU8GTKzmA6uDlDDnm1OHPs2V62cCk4ghx+8hJkjWgny470Ep3aKZihL0Z8FRkloabp35tLlXoP8DmQQ9ZBzA15sur7ua/ApjwyiFrw/REtW2MmuWL+OOoHBIvIVFM2Bbo19+guNv91O8AE09pvvABW2BkjM6WM1XpLVtO/5hxqwXysmxV/RjNF9SlLiiZBepOHSLy9zT54kT2sNURBOun5pC4bfRFQDFTeb+A/V3EDTMJW0ov9FTHBEpQgH4U6CDyMuDzXZTkIEA1cF/0piYM3m3l/K7HLMfQz2lf86F8feeCG+WVCUHp25uJbtGcTz6cVXYDs+vWoqtMn3KI5hE4ev1vxzanh20bXrnW6gK+jxiVZ8Ay9bn1o5hsMoen5lB9nE5CckGDlurCPXTgpzo5uLtP5+Nzd6ef5/zYfFk8pai/h8nZejaxGsZ8Ig7yIkVuCpJRMV3iBK6MYD4oXk3B/IttbJlTxTYMBsxtivGVogCkSD2z0ylKpqtHD0uwZETqvW1YJ1xVayt3ELNXvPuLjCnJPGVM8xe5LYf5lExHgTDgwxnBRf6Jyq3CNd1QImu4fB/FSgOf03I8x8FcBv+BGE+t8cxjnGr/yZYFvIlSBCbohwcp17fumgZOwKc=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(19092799006)(261223233116899003)(23010399003)(366016)(7416014)(376014)(1800799024)(56012099006)(11063799006)(261009223027099003)(18002099003)(261102123227099003)(261026140227099003)(261028144727099003)(261022105027099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?czNnWDlhYkpKQkhTK0MyNzcvbTBwamRwUXJkSExrOUxsRkphVjNPSWpRTHRq?=
 =?utf-8?B?aFBKb0JVTmF5REQwMkpQZDBjVWdpSGgwZXZhcFQ1TGFiU0xyajFCTDNiV2Rj?=
 =?utf-8?B?QnJvck40R1JHSHQ1UmtxajdrQlVKK2VUaTRnbm90a1hIZllNYmxWYnVlLzZL?=
 =?utf-8?B?cFl4b09KVUdOaU1ndmlBY1crOFAvbXNsMzVSZ3FENW0vYW5KMDBESncwNTY4?=
 =?utf-8?B?bllJTGpoUjI3MVVwbzJNU0FSNVNSa3VDTGRBdkJ6ZGU0QUhqalNlZEJsbnVr?=
 =?utf-8?B?NEFVUUJJbnlSVlFQa2VGaThvVzZNZWJvNmplMUxoOVVSS0k0ZFo5RFhMMzZC?=
 =?utf-8?B?TEdXTGtvK213TlZlSm1IeG9hRGRiRXRadEQzUzFCZEw5a1dudDd3Wko0aU9r?=
 =?utf-8?B?NFNWUjdQdEc2L2o1Rjd0WnE0YmVYRC9BWkhKUzVCRUNuazk0bldneEd2Nmhp?=
 =?utf-8?B?N202U2xubDYvUjdzUUkwL2VnOG8yTVhGaE9JMGgycnY4eDZLNFRuaUx5N1JP?=
 =?utf-8?B?N2NST1NzYlJCMFNuWlk2bGZ5OWkwWEc4b3IvRW02TXZMVkxhcVllZmZFQ0Mz?=
 =?utf-8?B?QnpvWmdzTGprNDJYTE1pYmhZLzZJbXdrQnUrbGlpSlFJeVhsQ0loeEIyeDdl?=
 =?utf-8?B?dUpwbXJKNWZaSURWSm1jWlhMQmVGS2k4UUQxK21XdXNaSVE3N0EvZTZpMW5n?=
 =?utf-8?B?NGJCTWlXOFNTUHNFdFpLaDlhcTFLbSsxZCttYXUrVk8vb0drampUNWMzeXZJ?=
 =?utf-8?B?Z2JhK05rVTRVSkhnQU1UY0tuU3dudEF2VHphbnZqa2FRSVRtOUNIejhLMmxT?=
 =?utf-8?B?ZUpCZEo2NnVaYnkyQm5nSTlxc2pLc3R1LytpUDVPeGN6U3hhMW82RDE2aEpk?=
 =?utf-8?B?VkYzYVgwZjc3UTBkckFKS3lLdHFDY3h1QjQvMWZ5dFpLYWFkL3cyNmcwWm90?=
 =?utf-8?B?MVJZQXJ6YW1GL3l5M0svd2pDbW5hbHdOK1JONE5TdXFibWVyZi9jejJ3UEo3?=
 =?utf-8?B?eVQ5aTNzTm9jc2RWU3lzektwbHlYRUtnMkZXSTVUN0NPcmg4K1k3MDNCSFlw?=
 =?utf-8?B?c0N4eFYrVTlkY2lOYi8vbEZKQ1VsY240QnRnTElURGpZL3NKaFVaMnp1N3hI?=
 =?utf-8?B?dFhWS1R2ejJDY1RpeVcrOXR6YzhOc3ZMTXlDUDhGOHYzbXRoZDMrRTRTN3Va?=
 =?utf-8?B?VmtubE1kRVFHdi9yLzFjVEJjUGxHYTlwNkgrd0k0b3NHZXROSnp4WkEzQkIy?=
 =?utf-8?B?STlKQkI1cWZrdzgyNkFkRi92VmVaSTVZUGVJUjFpTUJ1eGtRV1hCNU5QYy9T?=
 =?utf-8?B?LzFDSXBKbUJzZmFiY1lDckhETGVqVHFXTzgyc1ZqOXdKY2t0MEhyTHlzcmMw?=
 =?utf-8?B?UWcxUFF0Nkx2VUpFZjFHbE9JTldIQnp6MGJTVnphTHc0ZUUzdUYyRldEWkJN?=
 =?utf-8?B?NC93OHZnL2MzVFFsK0wyKy9FclQ4eUtWZlYvTmlocy8xS1RtWUwvbHM4M3Zm?=
 =?utf-8?B?Si9nMm9BTmJla3ZNU3BHWmNBdE9Fbno4MWsvRm95U3dnTXFCd2pmM0I0MHhX?=
 =?utf-8?B?Y040ZEhVM0dFaCt2U2FEK3Qvc0tobk50UFhBRHZKNzM1a0I3NWFDeStZVTFO?=
 =?utf-8?B?RHZ1eW1vTXFhRWRWdnFuSXFNUFVhdXlFWkF6SWMrL29ZQUtQOGJkWWJtaG0w?=
 =?utf-8?B?SkpyTVFZRWEzb1ZpbWlPZk9oR3pCb0FpQ1RLYnZ1bVZyZDBuSm5EeU9SMXN3?=
 =?utf-8?B?cWlWMDM2Q1hlR2pvVUJ1WC9MZ3VibVFma2Y0UEFmbTlJUGFEaGJOcDF5bEF0?=
 =?utf-8?B?UENRQXBReFZDeEo4UE9RODhXUXVFcTE4dTVnYkJzcDFpaG1ha2syWit2aC9q?=
 =?utf-8?B?aXB6M0R1WVBGU0FTdTRxVUttc1pFVXcyS2I2cnZseXV3WUozUUE3NERyVFFV?=
 =?utf-8?B?d1c1OU96ZFBIMTdDVEMySmRMNHNndVo4YWJYVG1CS2xNc0JwKy8xRXdrc1RY?=
 =?utf-8?B?SllZdFFFK0ZqRFZ4K1pmVkVWODZkeTM4cE5xK2YvS29PN3g4ZW9NWG5qYnBL?=
 =?utf-8?B?bHFxYmlwWWhpQ2Z3YXNaUnBGYkErYWJwNEdTeFNzNW1NazJ2TzFpbm9mR3N4?=
 =?utf-8?B?TWQ3RU53TVgwSnBha3R5ak1yY1Izb3Z2K2pUcjJ6d2t3aVBHT3RMTEVkd3dG?=
 =?utf-8?B?WDlMd3gxZW1Ed0UwOTh4T2Z1YVR6Y0dhakhBa3QrKyt5Ym54cHM2QW5WUzBr?=
 =?utf-8?B?VkZBamtqWHRmUU9JbGtLOXFXaVRNRjBGcXh2K1RVbm1aVzhYRVpCbVVRV0ZO?=
 =?utf-8?B?YUtvVm1WU3RVcGdueVJJK0JrK1JDK3BLc2JSaFpySkZQemI5TU5jZz09?=
X-OriginatorOrg: nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9666f071-cf1f-485b-6b53-08df6517f919
X-MS-Exchange-CrossTenant-AuthSource: AM6PR04MB4472.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 19:22:55.1023
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: tx4Q78vwV7DhaMd+Z+GpMoZ5Yq3eJhfrKemc4Xnr+oA8ODFzeE59UkNSELAgt8Jf3LJig5WrOD8sw1YxrWG5sw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV2PR04MB12433

SOF runs on the Cortex-M7, and its node covers the memory at 0x80000000.
The board now also has a remoteproc node for the same core, which claims
that memory first, so the SOF driver fails to probe:

  sof-audio-of-imx9 80000000.cm7-cpu: error -EBUSY: can't request region for resource [mem 0x80000000-0x860fffff]
  sof-audio-of-imx9 80000000.cm7-cpu: failed to probe DSP -16

Disable the remoteproc node in the SOF device tree.

Fixes: db8398bb31d7 ("arm64: dts: imx95-19x19-evk: Add CM7 node and related memory nodes")
Cc: stable@vger.kernel.org
Signed-off-by: Ștefan Ghețu <stefan.ghetu@nxp.com>
---
 arch/arm64/boot/dts/freescale/imx95-19x19-evk-sof.dts | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/arch/arm64/boot/dts/freescale/imx95-19x19-evk-sof.dts b/arch/arm64/boot/dts/freescale/imx95-19x19-evk-sof.dts
index 264703f6eef64..f82be89631fb8 100644
--- a/arch/arm64/boot/dts/freescale/imx95-19x19-evk-sof.dts
+++ b/arch/arm64/boot/dts/freescale/imx95-19x19-evk-sof.dts
@@ -48,6 +48,11 @@ sof-sound {
 			  "IN1R", "Headset Mic";
 	};
 
+	/* the CM7 and its memory are used by SOF */
+	remoteproc-cm7 {
+		status = "disabled";
+	};
+
 	sound-wm8962 {
 		status = "disabled";
 	};
-- 
2.53.0

