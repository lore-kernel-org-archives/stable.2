Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.17
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796049531;
	b=Qabrhl7EsmcnV+Rizoh9dh8mlJjt8hMAIrHyPhKZ1tC+B0XaBSmvag60hSKeNNiqvMVO
	 apSXnRsN77UK3fXP2VleXFOFbVBaE5H2LgKqAZWxJKS0ZFYmoeawp8VFRBpj/WCVyJqBF
	 Gkp/+siD+HwuuYZQBDWaA3woO892KN7vW6wG3Lwfi81WTRdPnvYT7WgYO8TUt3mhFbZyR
	 VzjpJQ4M2nspanTfkgRaDGu9hgk4RvYHhNptluqnygoiYLgZHOOOKxjecU3I7ILeKTVJn
	 14Xm2EzZIiwR00SS5klZgJAESYI6mB77Apj90eRC0mfTgVKYUcF4r4IIMNiKHCwqpWw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796049531;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Received:Received:Received:Date:From:To:CC:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-EOPAttributedMessage:X-MS-PublicTrafficType:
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
	bh=9y8crK7Eron6p8ZUjsb1tRHoWGfj6ni9mdFOl4Xxik0=;
	b=UqDUKq5iXW0pgOeDEIq1gLtOvhgevERE23SGKpVMY9kpYKEzeFlvdtlQmR0gFUObUz3c
	 NJgHJiid6kTnmx1YExHPox6xwTLGcxXxPzK239zjP1GsL/F2GFSz8KjgXzr5cRFBena4t
	 uO5zjciCYANlBwQh/DMDNYFI+6JsTpEA3BQYVANnRPAvz9OPIoiy0/VK+syBcQjl7TKzt
	 AIEOhmCKDimx5W2sowaLmz/mpHPVDQFmMOiAN27EnQWxBaZfj4tqY7WUky/ynIFJze75q
	 KJuMqWAPVvWQhMbMl24pwFjjmdfsy0lntIrJTMLRUER/aQF2QlcrfJAyK+eqsJ5EOsg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=axis.com;
	spf=pass smtp.mailfrom=axis.com;
	dkim=pass header.d=axis.com header.i=@axis.com header.a=rsa-sha256 header.s=selector1 header.b=DMtfTfC1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.83.17
Received: from GVXPR05CU001.outbound.protection.outlook.com (mail-swedencentralazon11013017.outbound.protection.outlook.com [52.101.83.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FAC6606A69C;
	Mon, 30 Nov 2026 14:38:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FAC6606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=axis.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=axis.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=axis.com header.i=@axis.com header.a=rsa-sha256 header.s=selector1 header.b=DMtfTfC1
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=BfRhcCpcVqU/R08lWsqet6t2j7xoGrZvwf5vr9H2F4lENCwHDnnpSQhtfER69OJkHrM6Kn5dJRfOTTt9CIh4tR1IiGyHNH0X42+/jPkN1I2bH+P/QlUkItrcmnC4mCWKo4pX+qdzo/Ilfmvk3D0JmcO3nquIEwsGMB92coVicRKNm24h8B/rbYZ29nASqWtn1XBa259kDPyMX0bKaIn1g5yGnaPUqGcUSKbt6iXP3R8onX3+aUs2dGGxw9xk8RfO969vlDsLk3f0PLOLJPjIsvfGqjLGjBDEIpt/odvFiaYNV/+aIGEhMcYvptB/QrWFSdlmapiTlWmDCOXL94zV+g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9y8crK7Eron6p8ZUjsb1tRHoWGfj6ni9mdFOl4Xxik0=;
 b=isSkrVYmVtYXgPJ7aUnWAGQUlROASlYVuOaYrNDhDD3KpKdm8ZnCgi8Hh+ACn9tl+b7eG8DIKN62gPItEnFZABfSWC/nTyErOur3NavNy7MnEcbL2nCKirloKZjEN+iVgt1Ds3Uitvr1/CT0lTAVPOxsrGn2fFbKDAedzWFoF43saDCSn+FgPRtzW6BD7H190Ko3u7Udf4LaDuv22KRCHRkDmIgmbbFyu4VG4vH2HuLd5+odwuyq62r99NqrblSkITQuFHMMu4oZl1p1zL0A25EZ0zD439dDgZTI/5wv34mghUqgIU/rvjJBopXG2zHXFEuxEH+0GuPHCixnJ6//zg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 195.60.68.100) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=axis.com;
 dmarc=pass (p=none sp=none pct=100) action=none header.from=axis.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axis.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=9y8crK7Eron6p8ZUjsb1tRHoWGfj6ni9mdFOl4Xxik0=;
 b=DMtfTfC11e/aOdW6HdSb/QHjWNo30IG4QH9pXrdHJnYGUUWjJe41ZmqslM2RJ3o8qNZ4c5mTkKV1kD5AurVtJCn4mTHRHpGZ9CTGWuEzyIp60PYyE4kMjmIAMq7boH/9lXNTNJnpJlU0IrVGiasYwHyEC2DFga37ztoUXL6ANEI=
Received: from AS9PR05CA0075.eurprd05.prod.outlook.com (2603:10a6:20b:499::35)
 by PAXPR02MB7358.eurprd02.prod.outlook.com (2603:10a6:102:1cd::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 14:38:44 +0000
Received: from AM1PEPF000C1ADB.eurprd02.prod.outlook.com
 (2603:10a6:20b:499:cafe::8e) by AS9PR05CA0075.outlook.office365.com
 (2603:10a6:20b:499::35) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.662.12 via Frontend Transport; Mon,
 30 Nov 2026 14:38:44 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 195.60.68.100) smtp.mailfrom=axis.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=axis.com;
Received-SPF: Pass (protection.outlook.com: domain of axis.com designates
 195.60.68.100 as permitted sender) receiver=protection.outlook.com;
 client-ip=195.60.68.100; helo=mail.axis.com; pr=C
Received: from mail.axis.com (195.60.68.100) by
 AM1PEPF000C1ADB.mail.protection.outlook.com (10.167.242.106) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Mon, 30 Nov 2026 14:38:44 +0000
Received: from SE-MAILARCH01W.axis.com (10.20.40.15) by se-mail10w.axis.com
 (10.20.40.10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.2.1748.39; Mon, 30 Nov
 2026 15:38:43 +0100
Received: from se-mail11w.axis.com (10.20.40.11) by SE-MAILARCH01W.axis.com
 (10.20.40.15) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.1.2507.61; Mon, 30 Nov
 2026 15:38:43 +0100
Received: from se-intmail02x.se.axis.com (10.4.0.28) by se-mail11w.axis.com
 (10.20.40.11) with Microsoft SMTP Server id 15.2.1748.39 via Frontend
 Transport; Mon, 30 Nov 2026 15:38:43 +0100
Received: from pc55637-2337.se.axis.com (pc55637-2337.se.axis.com [10.88.4.11])
	by se-intmail02x.se.axis.com (Postfix) with ESMTP id 9FF34F02;
	Mon, 30 Nov 2026 15:38:43 +0100 (CET)
Received: by pc55637-2337.se.axis.com (Postfix, from userid 363)
	id 98C346035BDE; Mon, 30 Nov 2026 15:38:43 +0100 (CET)
Date: Mon, 30 Nov 2026 15:38:43 +0100
From: Jesper Nilsson <jesper.nilsson@axis.com>
To: Lee Jones <lee@kernel.org>
CC: Jesper Nilsson <jesper.nilsson@axis.com>, Lars Persson
	<lars.persson@axis.com>, Krzysztof Kozlowski <krzk@kernel.org>, "Sylwester
 Nawrocki" <s.nawrocki@samsung.com>, Chanwoo Choi <cw00.choi@samsung.com>,
	Peter Griffin <peter.griffin@linaro.org>, Alim Akhtar
	<alim.akhtar@samsung.com>, Stephen Boyd <sboyd@kernel.org>, Brian Masney
	<bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, "GyoungBo
 Min" <mingyoungbo@coasia.com>, Ravi Patel <ravi.patel@samsung.com>,
	<linux-arm-kernel@lists.infradead.org>, <linux-samsung-soc@vger.kernel.org>,
	<linux-arm-kernel@axis.com>, <linux-clk@vger.kernel.org>,
	<linux-kernel@vger.kernel.org>, <stable@vger.kernel.org>
Subject: Re: [PATCH 04/12] clk: samsung: artpec9: Terminate PLL rate tables
 with sentinels
Message-ID: <aw2Kc0LnBw-99bH4@axis.com>
References: <20261127180416.3277544-1-lee@kernel.org>
 <20261127180416.3277544-5-lee@kernel.org>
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
In-Reply-To: <20261127180416.3277544-5-lee@kernel.org>
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AM1PEPF000C1ADB:EE_|PAXPR02MB7358:EE_
X-MS-Office365-Filtering-Correlation-Id: 71b41921-2a52-4497-147a-08df4eefa2c4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|1800799024|23010399003|30052699003|82310400026|7416014|376014|10067099003|56012099006|261028144727099003|261026121527099003|261026140227099003|261022105027099003|261009223027099003|18002099003|22082099003|11063799006|4143699003|13003099007;
X-Microsoft-Antispam-Message-Info:
	T/79Ut4kWUKccCMRAbez+Qf3/Lxmenvf+KMYgsBj7hOtHEKeTw0gg9EobGrb2jMHxUSwboTkaCzwSaU2XJaZo+Lxfm1klPmrOzlSJA65Qc0bswQOmt1bod4lXFOHK/GZV37eD97eJQZcMUtCfIKb3e7OZVBdaJcyHv77MEUvhX45QTA+DVQ/eBCA8dkRZVBf1B3NE9T0kGYnn7z2ZNDrsQzN4S1WsvrJx1N7xvjTxYjow55vPsMjJh6m+Os4NAku1RTkBW7fa3h7AeplNRlwdU+114KMZq0N9ExOv1KHTHhQ56eKTGIiy+lFRr74fAidnSYQGRZeAPBKvSTr5lM7GnHYJ33Ijh5CeWJ2sRj4123VwVcwW6x9giwliqnV+uNVDFymlbRE2XFU+l9SvnMqYsWrz/WyDL54pMTiY1Ib/sybmB7oTIqawiMHGTn8mkp8fjAmw3Ke5uTRSbNBgvggTlvvEGpZl+8egF71aZ8haEn6ELJP7eyJ+uw4GexwVtcoKYdijvwIVpZ8QDu3JT5YuzAJITubI/G6jmnzPzvb7N8G7HGGmlPJ0mT9pUWn5VH/KIOzal3EFotOeYRdVIe2n3wsZA2gEDdy9HnOANStx2ENNfCf83sMlouG1nKXqKb232OS4paqjF4ZBhdr4t+H+f8A96oh2VtXrWvep0OwgCp9ol9BWfVJCxHMmXdVZOwmajWFQRAhFUulPgqTpQeKbw==
X-Forefront-Antispam-Report:
	CIP:195.60.68.100;CTRY:SE;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.axis.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(1800799024)(23010399003)(30052699003)(82310400026)(7416014)(376014)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261026140227099003)(261022105027099003)(261009223027099003)(18002099003)(22082099003)(11063799006)(4143699003)(13003099007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	TIUw4Va26mcp/zDQuQp/kkTP5i/9Y2sW2CA/FAXYF6TuzFo1p2+bksnNJWoTX3ApMwGd5vHciAGLVbAfKZuG2EsEJhtQAgTT4F52VuZZRIclu2G3uI6vmsckwaxKrKd6BH8ENiHtvxlTN34/JlruBVwgM7D5OjV45pUfxeClmmZnlg69H3AiB54WKd5dVuaRIwGj/ZcaWLH/nH4wXwgZQvYHj6deqppmRvxRkPTRgsmkF9btSDHxLXIwMvnJTzfL76oIS2uOsCv2vRAbA5KG07CONjcZaLYmuXu5/ecLfyverXs5wOsPXU/kqAnW7ZW7IVGmwmyTviOQCM1iZTP+p36PsUZ3wNiYFsKjAHgwZgvk0uL4VSh89jcetoZREua+hPVK29cZhj+TUKC9OY0RluXmY/brALqJrR5cpS3F1kewdHJl/NejnOjrYrzxXZQZ
X-OriginatorOrg: axis.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 14:38:44.4387
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 71b41921-2a52-4497-147a-08df4eefa2c4
X-MS-Exchange-CrossTenant-Id: 78703d3c-b907-432f-b066-88f7af9ca3af
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=78703d3c-b907-432f-b066-88f7af9ca3af;Ip=[195.60.68.100];Helo=[mail.axis.com]
X-MS-Exchange-CrossTenant-AuthSource:
	AM1PEPF000C1ADB.eurprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PAXPR02MB7358

On Fri, Nov 27, 2026 at 06:03:12PM +0000, Lee Jones wrote
> [Some people who received this message don't often get email from lee@kernel.org. Learn why this is important at https://aka.ms/LearnAboutSenderIdentification ]
> 
> _samsung_clk_register_pll() sizes each PLL rate table by scanning until
> it encounters an entry with .rate == 0, then copies the counted entries
> into pll->rate_table.  However, artpec9_pll_audio_rates,
> artpec9_pll_cpucl_rates, and artpec9_pll_fsys1_rates all omit a
> terminating zero sentinel, causing out-of-bounds reads into adjacent
> read-only data and populating pll->rate_table with bogus entries.
> 
> Append a sentinel entry to each of the 3 PLL rate tables.
> 
> Fixes: 85cc5be65b82 ("clk: samsung: artpec-9: Add initial clock support for ARTPEC-9 SoC")
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>

Acked-by: Jesper Nilsson <jesper.nilsson@axis.com>

/^JN - Jesper Nilsson
-- 
               Jesper Nilsson -- jesper.nilsson@axis.com
