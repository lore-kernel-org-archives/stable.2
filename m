Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.9
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796049521;
	b=GK3ULTG6ehzuANRw1oANiEijaIeE4pWhvhvMlL5YBXiFZbAqLaKQY/fg9jcKHvk/QFHW
	 HI08zcjFH7xDB+gE+ZQLyKnCnaGGWz0L3/yfFXUValn9jaom1yvRhO5ey3c/uwpmShrFd
	 zn5H8EnRJcR1GS+BO4HpPUyqYFYn2h37VWpyfWobLCOO+FghMOm72Ujuqd5RPPNcsrACI
	 p7sE54nQKgLlhc1eCU7WtfBMuI8ajE4hSp8nlrR6hy2+hOX6DDy0lxYSRfhIyWeZP2yw3
	 /8swZU0GYT9tZ05zuXAxvZPc/Z9PjIPKNDHfxXHhrdt65fnRRSsDI1EONEzPyTgFnAQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796049521;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Received:Received:Date:From:To:CC:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=rk+EaGLEcPv2dcBxrMnprSgUn5q5bdDrbAU60IDLzVc=;
	b=cQu5iS4g5OBeQwYlboNIRFjQ9TD6lN4iwXmqx5xo2bnqqqc4dQe4kJzJ+38QOUl2Sss+
	 3wZhTvH/OoXv0Y0xYgjCMtpexTnY6QAGAf1TnlKe+GgEH/fncobTlLlcoFwK+vlJMOpwl
	 wIrA5VcE6e/pOIzP0JSM3YDFwmVWzbXFaZL9Plm+fz2GmoWQUlAcpSSI63Sohj0v7lGIl
	 2wBQwX1mBiQ5SZFnzbIFujienryrtjFeGbOB2Sh5wsVbs9/BmrSMkWYoXo6Aenphx+8kB
	 zy25p600wrE/Bt+QoIU7T0Z2OUWElkzTeYtj3pOqiUn8fOAB5Cz/LI0tXxvBSauVMvQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=axis.com;
	spf=pass smtp.mailfrom=axis.com;
	dkim=pass header.d=axis.com header.i=@axis.com header.a=rsa-sha256 header.s=selector1 header.b=G3mdRImk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.9
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazon11013009.outbound.protection.outlook.com [52.101.83.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED66B606A33A;
	Mon, 30 Nov 2026 14:38:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED66B606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=axis.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=axis.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=axis.com header.i=@axis.com header.a=rsa-sha256 header.s=selector1 header.b=G3mdRImk
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=eULQaodNBz/2M3iPL7R6WAmbFrK5ZMNZ1OMkycyZ5ihhvlW7AaDxKWx9XIv34tm3pi3h3xbXiGRQUQ1ULcl/zVN0EHRLERqNJBMU/8asN7dt7HWGL1qCieKQIRtq9sKggaibKUh69xLRVBvVQ7GMlj9XEbkYOWPINstTv7e05EtTbVKwOyd5c0QU5Y+hrZXl9N2F+t9p+4kSlJ3C8dG5Q0Ua3YAVbDcleEpuIi7Rb1W54/MpdhsyRO1/rLnsb1Cm9NYMzDak6O3r155qqYugi8CW8qFndLG4mrqD52DZm/HJ0J4OfGfFeghtlP1u6IzLVlr+ISju1WpeYLxH3qwL4g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=rk+EaGLEcPv2dcBxrMnprSgUn5q5bdDrbAU60IDLzVc=;
 b=sLcTsyoU4SV3RqiXOaFE3J2BpiB7A4vRMN4XgeRvFQrLRTkD1cShz/k9YNlzXpGgUkfmpfIwA1uCmzQ1mb+ZHc8dgxJvLlur8TGv5KKD+SwsUdJqtrkzXIE8FWOrJE194ELKHIl6dslWxrnQGMa9drrjBKR1O34e255ZI0dc5EuldyYY9XJTCN0wyLoHtibyk6asOSyMGPv1pcpViJXM9E189dleQfsvo8fhaybYQAEwcrJQ5bz0AQrKC6H9yJCctOnAKH6kAn6wrDzehy7j3wYgQtSgOwoMh7YVSow4QJzPCqHjKvDn1rH5dXxxVRXDQrljtcDMYI/tHaYcm1ARhw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 195.60.68.100) smtp.rcpttodomain=baylibre.com smtp.mailfrom=axis.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=axis.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axis.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=rk+EaGLEcPv2dcBxrMnprSgUn5q5bdDrbAU60IDLzVc=;
 b=G3mdRImk4P9OHCIKbLRs6Q6cl2k6K8lfxgSbQXj3l3OF9lVcMzx8maF/y6copEgtd+KaDb+bV5MKG51cd7dewnhxwDXBxU51qiRgiieFEtrLD/3S/kGyIpM1eiuDCiZYtqKiXQdT5uQBvU3DVcumoY/HHPmLRZBNu/uMhCB0RFc=
Received: from AS4P251CA0013.EURP251.PROD.OUTLOOK.COM (2603:10a6:20b:5d2::18)
 by AS8PR02MB9091.eurprd02.prod.outlook.com (2603:10a6:20b:5b7::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.7; Mon, 30 Nov
 2026 14:38:34 +0000
Received: from AM1PEPF000C1AD9.eurprd02.prod.outlook.com
 (2603:10a6:20b:5d2:cafe::73) by AS4P251CA0013.outlook.office365.com
 (2603:10a6:20b:5d2::18) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.13 via Frontend Transport; Mon,
 30 Nov 2026 14:38:33 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 195.60.68.100) smtp.mailfrom=axis.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=axis.com;
Received-SPF: Pass (protection.outlook.com: domain of axis.com designates
 195.60.68.100 as permitted sender) receiver=protection.outlook.com;
 client-ip=195.60.68.100; helo=mail.axis.com; pr=C
Received: from mail.axis.com (195.60.68.100) by
 AM1PEPF000C1AD9.mail.protection.outlook.com (10.167.242.104) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Mon, 30 Nov 2026 14:38:33 +0000
Received: from se-mail10w.axis.com (10.20.40.10) by se-mail10w.axis.com
 (10.20.40.10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.1748.39; Mon, 30 Nov
 2026 15:38:32 +0100
Received: from se-intmail01x.se.axis.com (10.4.0.28) by se-mail10w.axis.com
 (10.20.40.10) with Microsoft SMTP Server id 15.2.1748.39 via Frontend
 Transport; Mon, 30 Nov 2026 15:38:32 +0100
Received: from pc55637-2337.se.axis.com (pc55637-2337.se.axis.com [10.88.4.11])
	by se-intmail01x.se.axis.com (Postfix) with ESMTP id B9A7312D9;
	Mon, 30 Nov 2026 15:38:32 +0100 (CET)
Received: by pc55637-2337.se.axis.com (Postfix, from userid 363)
	id B4B286035BDE; Mon, 30 Nov 2026 15:38:32 +0100 (CET)
Date: Mon, 30 Nov 2026 15:38:32 +0100
From: Jesper Nilsson <jesper.nilsson@axis.com>
To: Lee Jones <lee@kernel.org>
CC: Jesper Nilsson <jesper.nilsson@axis.com>, Lars Persson
	<lars.persson@axis.com>, Krzysztof Kozlowski <krzk@kernel.org>, "Sylwester
 Nawrocki" <s.nawrocki@samsung.com>, Chanwoo Choi <cw00.choi@samsung.com>,
	Peter Griffin <peter.griffin@linaro.org>, Alim Akhtar
	<alim.akhtar@samsung.com>, Stephen Boyd <sboyd@kernel.org>, Brian Masney
	<bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, "SeonGu
 Kang" <ksk4725@coasia.com>, Ravi Patel <ravi.patel@samsung.com>, Varada
 Pavani <v.pavani@samsung.com>, Hakyeong Kim <hgkim05@coasia.com>,
	<linux-arm-kernel@lists.infradead.org>, <linux-samsung-soc@vger.kernel.org>,
	<linux-arm-kernel@axis.com>, <linux-clk@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, <stable@vger.kernel.org>
Subject: Re: [PATCH 03/12] clk: samsung: artpec8: Terminate PLL rate table
 with sentinel
Message-ID: <aw2KaLEpGqxEpBzb@axis.com>
References: <20261127180416.3277544-1-lee@kernel.org>
 <20261127180416.3277544-4-lee@kernel.org>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Disposition: inline
In-Reply-To: <20261127180416.3277544-4-lee@kernel.org>
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AM1PEPF000C1AD9:EE_|AS8PR02MB9091:EE_
X-MS-Office365-Filtering-Correlation-Id: 99b93c5e-b871-466a-a6b3-08df4eef9c7b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|7416014|30052699003|23010399003|36860700016|82310400026|10067099003|11063799006|4143699003|261026121527099003|56012099006|261009223027099003|261028144727099003|261022105027099003|261026140227099003|22082099003|18002099003|13003099007;
X-Microsoft-Antispam-Message-Info:
	9sT604wTq9MlRfEHd4YTTUk7gIcONTv7v8AUjXu3LfwnqjTxjB1UEhoTO4sr5gx6hPkav8CEFnui+xGA8LdTysu/zaAhGHGrv00ndXOEZk/5+BCHzKyBcTY4d5sgLiMkTFn8tPnPvOP0cpzta43yuG4d6I2jZ1brjI8uma4wpGeh3sp07GXf8X8ncPYznWtkGXNZgy9syvHTwoPdl2Xdbl11R1HZiwHoVHHp/TgD7g0qqVRGebr65B7EDkLluNVocNKWkGfin57yJ7WPmKMInLQF0Ia8rvfedyTMTR3jytc9anTLtiXJ9h9ja/ByAz/RncNItsrsHZ1RuuyfanVEvz9nCqbkRW7v5YZ4Eyq4rWtDz8psRn3kQPPXEqkuI2zNmWZaF/khFDuHf9N6RAO7bMu1eiGXuRHXlsOBVQ0jA/wOhoCVMA5O4oNYIqzwWy9SZ8TI04yc/TiaBdgFHzeuRihtcTKfle5lQBb4RRt6IZ7WCsP6SJ/uLbzyVajPraEbPENnY21p6zUdXNf1ZoowEVF0Vkr2SLxrNR9Q9SlhsLsCwn68MNYctJAoCkAzvMe/4D2WKTz0n4Uw6VIjih3oq3pHQ8L0qAZpYSBJHpuYV0u/WE6DqD4qzNT6eG2p0U2BLi6rGGmR/fnd1G2yfisDwcYmwTq8sb5VFOSUKrH6XQXMTXhTPF9nLRRR87E3aKJ4WU80BAiM1kIigqSYHyWHEw==
X-Forefront-Antispam-Report:
	CIP:195.60.68.100;CTRY:SE;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.axis.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(1800799024)(7416014)(30052699003)(23010399003)(36860700016)(82310400026)(10067099003)(11063799006)(4143699003)(261026121527099003)(56012099006)(261009223027099003)(261028144727099003)(261022105027099003)(261026140227099003)(22082099003)(18002099003)(13003099007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	LD3uQqkWhlL6L0xcibIe9c+tUg3HOAaquqvQBQec/wabQyzvVOzZ4sRSzJfp5CUjmZq9ywg83oBVwbP9IzsnzhAVAKvbXVv5a3N26zUYGE9V1uE+QqcHmAMCwm2M+ev6Gh23HYMeKFKyW7rHI1hJ7+yOfJ0nobJTNd3yNQOXqEkQcAaYvabirdyNQhlAkmZdg7cXPtkko8rdu2K328wGmu3u/Q3IzxFgP5kbcUW6RW3ecokqpe85Dqsn2oFXDOjAk0phory85adsjimLJ5LuVf/i651nRPVE6Y7Mx2dF9idgRZ53NJOrtJz6YLGM3u//SmkVg/l71eqDTv36l0Mmz9j8m49KTVdQ8ggSyNRnOpJ9VMYYn3TrkIU6ilxLwsmJ7Ty8TuL7eBNvUJhmaHXKXCLYhdUREDHaqB7OlH+8ViLI2NsR9ULdyEu1VZmJ/dEK
X-OriginatorOrg: axis.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 14:38:33.8998
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 99b93c5e-b871-466a-a6b3-08df4eef9c7b
X-MS-Exchange-CrossTenant-Id: 78703d3c-b907-432f-b066-88f7af9ca3af
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=78703d3c-b907-432f-b066-88f7af9ca3af;Ip=[195.60.68.100];Helo=[mail.axis.com]
X-MS-Exchange-CrossTenant-AuthSource:
	AM1PEPF000C1AD9.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: AS8PR02MB9091

On Fri, Nov 27, 2026 at 06:03:11PM +0000, Lee Jones wrote
> [Some people who received this message don't often get email from lee@kernel.org. Learn why this is important at https://aka.ms/LearnAboutSenderIdentification ]
> 
> _samsung_clk_register_pll() sizes each PLL rate table by scanning until
> it encounters an entry with .rate == 0, then copies the counted entries
> into pll->rate_table.  However, artpec8_pll_audio_rates omits a
> terminating zero sentinel, causing out-of-bounds reads into adjacent
> read-only data and populating pll->rate_table with bogus entries.
> 
> Append a sentinel entry to artpec8_pll_audio_rates.
> 
> Fixes: bd5336e3f704 ("clk: samsung: artpec-8: Add initial clock support for ARTPEC-8 SoC")
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>

Acked-by: Jesper Nilsson <jesper.nilsson@axis.com>

/^JN - Jesper Nilsson
-- 
               Jesper Nilsson -- jesper.nilsson@axis.com
