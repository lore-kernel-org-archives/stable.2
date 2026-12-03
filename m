Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.35
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796292989;
	b=YjJ6L9xIFPuz2nOwlbK2g4i9FoKaHiZovULVmDJjNhhmLZ4HHUtRFcMKkXVKHxAWodR9
	 Z52fod7uo0vscCeoj/oZb+moSONYLKOnz5kCeTaj2bR2WeItObFVCxcsg2C/d09nn++yy
	 RnRGm7Lcws9VgakuZE2TkohdADMeFaxPlzq5WGeGoB6qiLuOV+0owhuSqHoKhPqMdJ5nI
	 ugx6EJ25mdVKT7g7tdHAduL1detrvXT9kXzw64hKhi7xIyDzcxKa1gDYw4tkZ2cMz93KO
	 Prnda5SsFQX6rHek5IYFMoaSApTceBqDt3VHlPe5IjFQKoUMh1S9puGqDrqncwxsYbw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796292989;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:CC:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Originating-IP:X-ClientProxiedBy:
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
	bh=DKfXftcRDw1DnZy5AwoBRqgKR0/Syijn8KCNgPLhQI4=;
	b=Twh7MRqjdcpy9Y11IKa1Mdet4/vOcVhLHCHIJMwoZETjX3zcbnMVg1bfD9R2IEYa58j5
	 06yL2PBG0YOgw9KhE9OYy3Z/SSwast3JtQHue0igvX4mhvdfz+5hd/FPS1m0TJCBiBTcM
	 u96LpoPEnejlZhQW6zRcuZwZSe0w0hf5aFoxaARj30J2HHzICGle4kzCUpZohcjtNFIf4
	 XGlpBEPanKhMAkLrQoAIo1qRbszHx0n6MQzLPXxj59ciweKDp6JTpkmg9oxsblIOi2mwE
	 ukvtGYKCGSd3OKop69K/rT7Fy3kM7/G0z9ALSw37nFRyaLnCiuC8O5vo1BSBAzQ30Kg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=CVYGdkMF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.35
Received: from AS8PR04CU009.outbound.protection.outlook.com (mail-westeuropeazon11011035.outbound.protection.outlook.com [52.101.70.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96E40606A334;
	Thu,  3 Dec 2026 10:16:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96E40606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=CVYGdkMF
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=o/fKf9f+bKLE0sO/kqd9mi0YzsHuIkq/DxFQlxwjLnd/642rybFYoOX+YCQycfJzhrUDii4gXUqFX/zwmHewZDZdGD7K1EaidXLejLE11kJtkfBhxgWrWYAZ0OrP6X0BM+EPrx4ZoPhNN1OUu3qU7wgVL7blH5gKRePkCrS2D7NabNN80CT9QR2DgormH1+JUxhEiK1b7YVYnzAp4R0IcwunhNz+2O3iSj8eRm5zazdZnr1pqoMsxZE8RB0u36E27DgkFs5xzel+dX+b1kh/oI6P3XWitlz+ZnnVYGPQVXTtThYp+m/yKk4Ujx6TAiPLWrujp8OEfGT9gub3tkYwkA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=DKfXftcRDw1DnZy5AwoBRqgKR0/Syijn8KCNgPLhQI4=;
 b=vpHYiC5MTDXEQ+z8HGl7OC08lFF4hb/qHfeFyQmBFowpzpFve1k0EkUhSLawq2Y93ra1uoggJATUYX9UPjh/jr3plaIkYRHNqF0OQm8hdovzLI0vO2twV9CoRy5O2PdOcwhbjdR8v+tUrTmBn3AUFSeQbv3NQlPYDmDP6oYXVGeqX7UYhDBgZuqGg0WdLmtNMwdSmtNVeeq/EHgox4Nj9XRnZmTXSRlHjol9hwR3d7h2sZBWneVbimcTWa1r1A4ST3tDD0epwQN64PW4H0OA+tG3rvOauXrSLI6P/JnKN4SH8lwMK1/btcsa+Oh395jew/Qfo+S/jbp9qubH/1IRSg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.59) smtp.rcpttodomain=kernel.org smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=DKfXftcRDw1DnZy5AwoBRqgKR0/Syijn8KCNgPLhQI4=;
 b=CVYGdkMFvS52L45Le98kZrIAxUyb/au78l/SejJmepwQ4va80MFfMynb5T0X0HRdj7ITggFd9Iw2vQuhpriEp9B9b6XfkHG+tukjEXGRHXO9tbn2tOdOm22LVCKjabyz8f2jy1D5DZtJcuzgQEZUmI2LXdZL0M6bnhKwO1NwoqO1V7Nel/KyTwgsWD1sgjBtASm3faWaGiQ4qgOzTGgDqJARkYSnfqN+OYozK5I+6veRMRVJjIezvI/eiG8ukfkixGeEX/sRJ3eliHaZiTrCx/VjSsTaet/cyVRP3JMk+zMlLy3L2BesytkvFoWQtX/N3XJnqFbHurkeYmwZI5xIAg==
Received: from GV2PEPF00046828.SWEP280.PROD.OUTLOOK.COM
 (2603:10a6:158:400::335) by DU0PR10MB7141.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:10:44f::12) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.9; Thu, 3 Dec 2026
 10:16:23 +0000
Received: from WA1PEPF000099D3.eurprd04.prod.outlook.com (2603:10a6:1d8::16b)
 by GV2PEPF00046828.outlook.office365.com (2603:10a6:158:400::335) with
 Microsoft SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id
 15.21.688.12 via Frontend Transport; Thu, 3 Dec 2026 10:16:23 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 WA1PEPF000099D3.mail.protection.outlook.com (10.167.242.27) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 3 Dec 2026 10:16:22 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 3 Dec
 2026 11:17:29 +0100
Received: from [10.48.87.100] (10.48.87.100) by STKDAG1NODE2.st.com
 (10.75.128.133) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Thu, 3 Dec
 2026 11:16:21 +0100
Message-ID: <d1cef501-5eda-4b9a-b14b-3bcc3183fb97@foss.st.com>
Date: Thu, 3 Dec 2026 11:16:21 +0100
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 10/10] nvmem: stm32: Avoid OP-TEE session leak on
 unaligned writes
To: Lee Jones <lee@kernel.org>
CC: <linux-kernel@vger.kernel.org>, <stable@vger.kernel.org>, Alexandre Torgue
	<alexandre.torgue@foss.st.com>, Etienne Carriere
	<etienne.carriere@linaro.org>, Greg Kroah-Hartman
	<gregkh@linuxfoundation.org>, <linux-arm-kernel@lists.infradead.org>,
	<linux-stm32@st-md-mailman.stormreply.com>, Maxime Coquelin
	<mcoquelin.stm32@gmail.com>, Srinivas Kandagatla <srini@kernel.org>
References: <cover.1796286324.git.lee@kernel.org>
 <f53e9d28b35c2d6d6564d651a87074e602aa7223.1796286324.git.lee@kernel.org>
Content-Language: en-US
From: Patrick DELAUNAY <patrick.delaunay@foss.st.com>
In-Reply-To: <f53e9d28b35c2d6d6564d651a87074e602aa7223.1796286324.git.lee@kernel.org>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: STKCAS1NODE1.st.com (10.75.128.134) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: WA1PEPF000099D3:EE_|DU0PR10MB7141:EE_
X-MS-Office365-Filtering-Correlation-Id: 05a73fd3-6360-423c-21d4-08df51267b25
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|376014|36860700016|82310400026|23010399003|261028144727099003|10067099003|56012099006|261021121427099003|261021123027099003|261022105027099003|261009223027099003|261026140227099003|261102123227099003|18002099003|22082099003|11063799006|4143699003|13003099007;
X-Microsoft-Antispam-Message-Info:
	32T2Z3tukBzCvgp5UhD+eThAypBq6S8R1A8bzIWg2AcAI3JuZCaOs18OxXjnHkf6G+SrdKDR35wVU83HzTBWTjks6L3NKL6hfmjWPOwVtR+X46PXLD73jz2B9LLMnNy7OIaz8EmEJ3FEr+FGN+7+AceCwgCGAojPWXIXjx/U7/56LssSDXOQgFMZoVLgXVzSyNH6GNGMOXhVdxmcvHCacSY9W2GQES5tnplOq0DrkgsSnZzhodPkDFKhDXx9JKDQ3kcu2l6/3y+/hB8kNeuIvs2ehcv1cI+/zwO5oPp8u7Gk8A68k051eFtVzeqq7+nwV04IMbPTo1y8I9iUe0UaZl8aE42bE8ySUYL+jS7w+u4kggwK0qI2d7Rl9WwV71XkvVx3vIbqYOq/ZNvdS6SQjuh90fQsQr2Q02QCvhHBIgsEeRlRDmnmnyPSUjpLw73c/BHqvH7cAP4+uYdzlEhQPZ1rHo2SeXW75nyVah1niNwVLS/3yhWIvEPRrturfqVH+2CCPQ+Wwll1IrNk+nl39TKeWqfwlTS0I8YNaLMTF8m5IdbYiYh93h1oSAAjSe1AZuysczivRDiEYiInTlegPtndJAYPs2OOqKmwrK+3Lddxbr3nMDMYiXw9m8wpkh7kJSUFnhuELsV5y5GmRcQekA==
X-Forefront-Antispam-Report:
	CIP:164.130.1.59;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(1800799024)(376014)(36860700016)(82310400026)(23010399003)(261028144727099003)(10067099003)(56012099006)(261021121427099003)(261021123027099003)(261022105027099003)(261009223027099003)(261026140227099003)(261102123227099003)(18002099003)(22082099003)(11063799006)(4143699003)(13003099007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	JqHxnKUFQjueQg2O/W6YuQrypEYbwPCnY/MUEfy0/nJWB6XkVKceo2mB7shl9JJujiOKeozMTmySHLsETzxBMJ9HFfjXvSR3g2KCjP5BYVIQkqlI64AZkym58dY58wlmLBUkn8QwZENgKEj+gZwc5nXse5HAQ5H4BKmnRc3vwRreYHn4MrySgrFAdRr675X5zsATYtfMnGepBT+BT+mFSoTaaoTU9d1Mgc+JuBTwBDJfQ7AlPu++UFUyq6RZ52Aq1U18jw9QeeMM+0AAXefcu5GN+HljJmX6L26CSVHEQxx/oC1PfaUSrYatg0GALNJuo2fm7EFMNkVjWyA8F87j0z0BL8Ho5XU1KeLZb2MMg2A0SCoQQYrPj38eE0qfgf5ZmiA1JKE3CMZXIPJqO5t8WL0djg07AfeCnIX8nozbtS6j83FfFNJIwwXjBQbdDJ1/
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 10:16:22.5453
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 05a73fd3-6360-423c-21d4-08df51267b25
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.59];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	WA1PEPF000099D3.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU0PR10MB7141

Hi,

On 12/3/26 09:26, Lee Jones wrote:
> stm32_bsec_optee_ta_write() opens a TEE session via
> stm32_bsec_ta_open_session() before validating that offset and bytes
> are 4-byte aligned.  Because the parent NVMEM device registers with
> word_size and stride set to 1, an unaligned write reaches this function
> and returns -EINVAL directly without closing the opened TEE session.
>
> Validate offset and bytes alignment before opening the OP-TEE session.
>
> Fixes: 6a0bc3522e74 ("nvmem: stm32: add OP-TEE support for STM32MP13x")
> Closes: https://sashiko.dev/#/bug/linux-b95e4408-6d2d-4b55-a422-f96cba011647
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>
> ---
>
> Cc: Alexandre Torgue <alexandre.torgue@foss.st.com>
> Cc: Etienne Carriere <etienne.carriere@linaro.org>
> Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
> Cc: linux-arm-kernel@lists.infradead.org
> Cc: linux-stm32@st-md-mailman.stormreply.com
> Cc: Maxime Coquelin <mcoquelin.stm32@gmail.com>
> Cc: Patrick Delaunay <patrick.delaunay@foss.st.com>
> Cc: Srinivas Kandagatla <srini@kernel.org>
>
>   drivers/nvmem/stm32-bsec-optee-ta.c | 8 ++++----
>   1 file changed, 4 insertions(+), 4 deletions(-)
>
> diff --git a/drivers/nvmem/stm32-bsec-optee-ta.c b/drivers/nvmem/stm32-bsec-optee-ta.c
> index f89ce791dd12..7ffeaa4258a1 100644
> --- a/drivers/nvmem/stm32-bsec-optee-ta.c
> +++ b/drivers/nvmem/stm32-bsec-optee-ta.c
> @@ -211,14 +211,14 @@ int stm32_bsec_optee_ta_write(struct tee_context *ctx, unsigned int lower,
>   	int ret;
>   	u32 session_id;
>   
> -	ret = stm32_bsec_ta_open_session(ctx, &session_id);
> -	if (ret)
> -		return ret;
> -
>   	/* Allow only writing complete 32-bits aligned words */
>   	if ((bytes % 4) || (offset % 4))
>   		return -EINVAL;
>   
> +	ret = stm32_bsec_ta_open_session(ctx, &session_id);
> +	if (ret)
> +		return ret;
> +
>   	memset(&arg, 0, sizeof(arg));
>   	memset(&param, 0, sizeof(param));
>   


Reviewed-by: Patrick Delaunay <patrick.delaunay@foss.st.com>


Thanks
Patrick

