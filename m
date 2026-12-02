Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.27
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796221041;
	b=agaor3yGC+UQaFow3vnd2lkDl48zF3W2NA2lCdD7YDS68h6VFFVLpWtbyuxgC3OvJ+r3
	 LE3PHRvU7Rw8Kx/I88aWn9OOPvJjixximvUm5dXlAhNHYK5Z8A1e4gmCRwbsJI47ktnbZ
	 jgGKMZbzP8Cn65JmQSGAUU9NnFjWL+35c2EZJUpGTcGCtATv/1+9CddijzwqUheBv65J/
	 ToWAUcKjDp4QGmBptG8X28tieQF+ckJwNeGNOBpAsFaIML6GK/MOz/vmMebu6jReQ9vaR
	 1Rx05IQgrTpSl7TivgMmYGiYaZQwKSqTD0DZl92tGt+HSp56BXMZQf5BDMrycDnYi7g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796221041;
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
	bh=mVuq1+qlaBxL/ptKhR6eydeGtMkvMDjJCv1PN4b3AJA=;
	b=40lreQduazcYbVPA4j2y8imrpIxRhDm3CSmO0ur8NJYImL1Gu/Kbd4WcdikJaNdfdUOU
	 HknE52cRcjJQIAOQLUTJoTs+l/bYMuHo+PtMwk+0yeHusIPG0qifBZBIz9cJ8fHWN8oYa
	 GA4BXhGERVYv9eyCPoP0v64wTT01PG8Rgh3YtcuJLt9jYAifEVfOTOl7QMh0E3WsTZ676
	 E5FPV2XzfclZNzNl43JsGDkZFa29f5MpGcsx9xkNfTtEntJKb+199zgGNQc1vRv9YsCwP
	 qdw6HgBovOCIBiWrAxhyaBeMk5YP9dm40xIAc/zCKufuYmgLbQoi3474hxHPj41EylA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b="lb/26i7o";
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.27
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazon11013027.outbound.protection.outlook.com [40.107.159.27])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D355606A31A;
	Wed,  2 Dec 2026 14:17:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D355606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=lb/26i7o
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=TYwMfKXrcS9mswoOjd+FEA6BVW9abZA7pM4ytm1/7tybs/3F87FQ1jmb/kykQDzaDdPlCMi0AWmETMJ48+FPJ62bdRxDbAIpCWioXI25gNp5E2WiqmpOU2/5zrE9fhzu+f9ozc4z5HycR7k9wdI0ey69bhuzWZWqdaxl6IuqHds/Ruu2ZjCIGo3LP+BEQCR5UyhC8SkfaRTEGwmca0qDgk+a47dYxj3COjA5zcFdg5z/qeE+IJellGUJgVbi+K6MVdXYYA2Jpiu6lEajbu4kEKuaD+bhzhuQaShMsLgBvHyjv6HTRK+neuAYAkFNaBKLCKG0bSHMxJ37Qq5eOtm32w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=mVuq1+qlaBxL/ptKhR6eydeGtMkvMDjJCv1PN4b3AJA=;
 b=Qz3B1l1LWO5IjROqXIdum6hvw//ftL0GOdhITfBc9iacWoEBwG+lY4MdkVEETaHI37Ipq3X2BD/Ou+NzXI9amJddmp4ddhBtneXqARD3BiW2Mv0SwpySOEl3KLp/MCRuUT+1YzBwyIy5K59TvHeJjyd3pM4gar/7nC+qYeEvxCO4TxuhqQNTvVWkNzX8gf8vLjHs2r3tSxmd9vbM2DzSTLuDCgLtokTY9q2IyPrtunvdYo5zQDFvIYF2gzDCfCW9uB+bIEUa5IOn8II9Nd7CmizLdeubxCrKZg8Si2xnGCShIFoJrJIiZn4C2UG7xbJ+DOnTTwtddfUZQxz8MJNT2Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.59) smtp.rcpttodomain=kernel.org smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=mVuq1+qlaBxL/ptKhR6eydeGtMkvMDjJCv1PN4b3AJA=;
 b=lb/26i7oqnvUMLjvjvtaaKmsDKjOUV6YKPjHGrIIRD55RwP1t9fN3DZQ/u6OgYc0XrFA13FTuvn52mjseY/0k+mxsqylwqGgpy8PLTDnJV5CkukARtzsn4MvrZxmXiQ9eztduyCoUxkwiaMVpTJG7qwWXaNmvR1sGCeXjNWy08s8Mu22DtMR7gTbG3xcvBjNKMXGXzXTyal71ggI2tLtebXDA4Vz5d6WysDC9TDOfdpDOSun4YUx+ok3ogAOqYnrwDlkV+N/OqtY+ZBJ31eRA1xWXljakFefjpFbQbjTyVtPQUrXmdFN4/Pdn4x7Ku1G3E6gwL+KU6DEVUfyMzhgSA==
Received: from MR1P264CA0076.FRAP264.PROD.OUTLOOK.COM (2603:10a6:501:3f::19)
 by GV2PR10MB6115.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:150:7e::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 14:17:12 +0000
Received: from MA3PEPF00000409.eurprd04.prod.outlook.com
 (2603:10a6:501:3f:cafe::4c) by MR1P264CA0076.outlook.office365.com
 (2603:10a6:501:3f::19) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.10 via Frontend Transport; Wed, 2
 Dec 2026 14:17:12 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 MA3PEPF00000409.mail.protection.outlook.com (10.167.241.154) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.662.3 via Frontend Transport; Wed, 2 Dec 2026 14:17:10 +0000
Received: from STKDAG1NODE1.st.com (10.75.128.132) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 2 Dec
 2026 15:18:14 +0100
Received: from [10.48.87.93] (10.48.87.93) by STKDAG1NODE1.st.com
 (10.75.128.132) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 2 Dec
 2026 15:17:07 +0100
Message-ID: <594be3ae-1b5b-4d93-a043-a81494f4ba75@foss.st.com>
Date: Wed, 2 Dec 2026 15:17:06 +0100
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
Subject: Re: [PATCH 5/8] memory: stm32_omm: Avoid division by zero in req2ack
 calculation
To: Lee Jones <lee@kernel.org>, Krzysztof Kozlowski <krzk@kernel.org>, "Maxime
 Coquelin" <mcoquelin.stm32@gmail.com>, Alexandre Torgue
	<alexandre.torgue@foss.st.com>, Christophe Kerello
	<christophe.kerello@foss.st.com>, <linux-kernel@vger.kernel.org>,
	<linux-stm32@st-md-mailman.stormreply.com>,
	<linux-arm-kernel@lists.infradead.org>
CC: <stable@vger.kernel.org>
References: <cover.1796203994.git.lee@kernel.org>
 <407e9b75952f7c3b59a7ded80a8516da9a58ea2a.1796203994.git.lee@kernel.org>
Content-Language: en-US
From: Patrice CHOTARD <patrice.chotard@foss.st.com>
In-Reply-To: <407e9b75952f7c3b59a7ded80a8516da9a58ea2a.1796203994.git.lee@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: STKCAS1NODE1.st.com (10.75.128.134) To STKDAG1NODE1.st.com
 (10.75.128.132)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MA3PEPF00000409:EE_|GV2PR10MB6115:EE_
X-MS-Office365-Filtering-Correlation-Id: 77a99d07-a950-42c4-ed94-08df507ef424
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|82310400026|36860700016|1800799024|23010399003|4143699003|11063799006|6133799003|261009223027099003|18002099003|13003099007|56012099006|10067099003|261021121427099003|261102123227099003|261021123027099003|261022075727099003|22082099003;
X-Microsoft-Antispam-Message-Info:
	OaRBIQnDXHkbdvmVq5xPBNsEbvy36lu6FHBS1eJgzLhH85zrisfgGfbOZxUoNWSMeeEKKYIeOvLyDgC/8opKlmAgSZHnF3SYcEnJGcqKwAw6p4LoasIFpTr9rHNze5jtLjbqhBAa4B8IJ0s88CE1nGoHaiwABMnh9cCejC9EnibFKCVSWJu934ixkm3pqBgkEULEkCDeiui1u1Ju2gNYah846eUmEffmRg6N4Duz90GWhN6brYTVwAIUAZOanx3+jMomDbINaUoSs1f1YocMlRWsV4q+RTcfrGLgdgmApiIHmY3yBh+hp86ev+I5+yZmDp5f2QUiNaRCGEpfOyGVlz6VZl3aIE+EGBwhspDj6VCD5ABuVU6e9fxfo8Nm0vE9QDGeu9gQVDn36J/hFo+kh02ZsLpD8rxhXG1NIsbBHdE7wDJaKc2NogEz50hR43TWVow+Xb/8oSbCWIYGStPKhOqtachLg8jvyIjDf46/FVr7CvdS5yS+ks7sH1bafo/aMlNooO8upmXemr4KStHrBwo7Ktti6rWMIncVe9AMozJG2rtQ9/Zuy+JFzzZW6Zan63Efa48ixwgsfdR0ZXwbExjP8PBEilWNSanT2k0QmbrBNCGYXYvUuTS55STM3oJaQ8fyHoL3T6+jF/fInT06Zw==
X-Forefront-Antispam-Report:
	CIP:164.130.1.59;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(376014)(82310400026)(36860700016)(1800799024)(23010399003)(4143699003)(11063799006)(6133799003)(261009223027099003)(18002099003)(13003099007)(56012099006)(10067099003)(261021121427099003)(261102123227099003)(261021123027099003)(261022075727099003)(22082099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	lBR+A5P0s1SVU3yg3AeHxruJJUwDL+1fTE/Ev9pBI3GpF9/uCdek3phTy/8mH9v0S8yLJvTxoD06p2ZUjKGgjxwYXY2vEPGHKAWU0QUWEwldRJclZDKjQ1V5zXXjZGCvZQCLISRI9lFl6Vb/h3bHkuX4Dq67Mq+biLmwY56L62SK7roubSH2KYKglJMeW2GvkK6jIsMPLqlpEwMFFBGglPScu46loWLu2QRTvavlhblZK9h1ojQs2b5+lC1Rfxt2smodc8ib9l+WC9F1IonWH1ozcfgSzzfwD1VLUKc7RfnL+JRPOCTuLLVVaKfwrTkcWA+CgaO04Bs2XKgeitVGRba89+OavnqUL9WofSarlIZy/C0XC2M5kH9TEMlcMukcxwimzZRX+p6nK3ndG4ubeuwMEpXGcxF250yBx/nM9OViqifFoQJqfzktzmHrsp63
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 14:17:10.0910
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 77a99d07-a950-42c4-ed94-08df507ef424
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.59];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MA3PEPF00000409.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV2PR10MB6115



On 12/2/26 10:33, Lee Jones wrote:
> stm32_omm_configure() converts st,omm-req2ack-ns into clock cycles via
> DIV_ROUND_UP(req2ack, NSEC_PER_SEC / clk_rate_max) - 1.  If
> clk_rate_max exceeds NSEC_PER_SEC (1 GHz), NSEC_PER_SEC / clk_rate_max
> evaluates to zero and triggers a division by zero.  For lower rates,
> truncating the clock period to an integer number of nanoseconds also
> loses precision.
> 
> Compute the cycle count directly in 64-bit arithmetic using
> mul_u64_u64_div_u64_roundup() before subtracting one and clamping to
> FIELD_MAX(CR_REQ2ACK_MASK).
> 
> Fixes: 8181d061dcff ("memory: Add STM32 Octo Memory Manager driver")
> Closes: https://sashiko.dev/#/bug/linux-18fbeb54-8161-4b1a-a1b9-1556a0bf7999
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>
> ---
>  drivers/memory/stm32_omm.c | 9 ++++++---
>  1 file changed, 6 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/memory/stm32_omm.c b/drivers/memory/stm32_omm.c
> index 588e67bb1cc9..c6f605531239 100644
> --- a/drivers/memory/stm32_omm.c
> +++ b/drivers/memory/stm32_omm.c
> @@ -8,7 +8,9 @@
>  #include <linux/bus/stm32_firewall_device.h>
>  #include <linux/clk.h>
>  #include <linux/err.h>
> +#include <linux/math64.h>
>  #include <linux/mfd/syscon.h>
> +#include <linux/minmax.h>
>  #include <linux/module.h>
>  #include <linux/of_address.h>
>  #include <linux/of_platform.h>
> @@ -238,10 +240,11 @@ static int stm32_omm_configure(struct device *dev)
>  			ret = of_property_read_u32(dev->of_node, "st,omm-req2ack-ns",
>  						   &req2ack);
>  			if (!ret && req2ack) {
> -				req2ack = DIV_ROUND_UP(req2ack, NSEC_PER_SEC / clk_rate_max) - 1;
> +				u64 cycles;
>  
> -				if (req2ack > FIELD_MAX(CR_REQ2ACK_MASK))
> -					req2ack = FIELD_MAX(CR_REQ2ACK_MASK);
> +				cycles = mul_u64_u64_div_u64_roundup(req2ack, clk_rate_max,
> +								     NSEC_PER_SEC);
> +				req2ack = min_t(u64, cycles - 1, FIELD_MAX(CR_REQ2ACK_MASK));
>  			}
>  
>  			omm->cr &= ~CR_REQ2ACK_MASK;


Hi Lee

Reviewed-by: Patrice Chotard <patrice.chotard@foss.st.com>

Thanks
Patrice
