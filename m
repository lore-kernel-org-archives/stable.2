Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.55
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796220524;
	b=eZQLcn5vC2JqdEBDTbhAgE85dhx7JdzdgusjmCZsQEDdXG28WeoxFBRFJFEnGnp+SykV
	 PoILIctbRp/5+K6vuelncIp4IdnkZVhuDWetHifUhID9hBTfsSFBMdFOVXpAeApGvK4GJ
	 7YQA+TDCD2szMzcKYXIx25Nx3gk4CjVBbjq++QtWSryb6Y6gW11ELQW6PYuRjhD6AgQrQ
	 V2lbpjC1+gjfYolMGK6a7wINa1snxRA5jLWHIjiR94yPX95M5l1Nojz2G6wBZ1MObNWxN
	 +V6nY8/TOvm4oEX9kYzny8V2se6vJ4ezRBSteySNC6Xv+Jx6Isc1oUHIf7pa5959Fsg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796220524;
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
	bh=h4jTP4clin5JtG0y12mtp0RsvTaMXmGrl4lNXvAPlgM=;
	b=U7iDAwsq0KHReXLHP1kYq/I+Z67r4U+DnEGFx8gANuKIfMWfr0t653XQyYa4oT2gNB7I
	 nkJMuxyMNYcchsqmQkoGxpUf0nO5fAXrX/9SBDI2Gk5UFFWfs2p20XCCpT7Dhf51DZjOA
	 QlDX6C3SOkWC7hPHi2HBfkkX0UdfRaAIu/9UGreyGvxdyQV4pIwZTwzkEASd2tkJrWMab
	 1h+5LJ2+8MjC9Uq0PvhT8hWl537PZ6Y7xMR6/krde29UkIWh7n2VZ9ZnxHF+eX2Dd6APd
	 SDJsMQA9ObdR20R5+CPD0JjWzvGMYrXvmRZo2HsAJRaCDdjVhfuUgjQdTFFH06w/kEA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=Ok4k9iMv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.55
Received: from AS8PR04CU009.outbound.protection.outlook.com (mail-westeuropeazon11011055.outbound.protection.outlook.com [52.101.70.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BC7F606A683;
	Wed,  2 Dec 2026 14:08:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BC7F606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=Ok4k9iMv
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=IEk9xXZ9cjD/VrQyYhcw1+9i9KodmWNp8SjL26xzRbNIX5UeP3fD3CbF8EfHq5P/NNlvTU+GSk9N6LAhz5510L0k4AusYyE405RK/2C1ckrTjjHnuIB0e1N5bfK0zV5zfSW9wJNf+EWiD8TJcwxYTCcdn3gtYa54NzZjwmno6RRwp/lHYs2HLwJN7NH8v2fIZvxaL6lzCJrJYLKH7i2krnNt9glYVMNEupZsY5QDM4eJp7ZycnIfTAUBkBiKtaCe0906GhgW8x9RRWVtOiZ5AlDHjxrXOkipoMv9/9MqDaoHnVkbBrENEN5GdACqm3WnQ7PPirA0dUJ4V80tjU/qZA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=h4jTP4clin5JtG0y12mtp0RsvTaMXmGrl4lNXvAPlgM=;
 b=b6AVFghsZDwsoLavxS9m88vQIUqj8KtUZDInSuQpAAn+K02rutCfI6etPU7aZIAsrnJdoEfMzKcbAHiEMlxPuz4Eq5Ga94BL18Vls4nuwqsLD0DO4ib1GdEpC8I7ybsNnLdJlqbTv3X5CdsKmawBqqi3Sc/6njMvBXh8jjN4phyvkqHSQh6ZhlN++A8rJOhKMJiretHy6buZffZiF37whfeqHkRuCB/lKYT7Tmpm/sVydtEMKQlbpNJQDl1gupPP0aQUP42WtXfsd3TQo/AtxbYs0S4zlzvyb2jcZJ2YeQ7p9OMuYNcOyH91QxvTfkTWPHsNCDatwc7/Ujw+llMu4w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.59) smtp.rcpttodomain=kernel.org smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=h4jTP4clin5JtG0y12mtp0RsvTaMXmGrl4lNXvAPlgM=;
 b=Ok4k9iMvqBYyX9ddU+tG5BRYJbUm1zELN4huAkZRslc3o2sweBxzvGUieLQRQ/BcQCjQelol6t81yZkWn36jdbvaGuGKPxhkWMxq3zPP909RMb2We3xVgsS0qK9I5rOLJdOwNdF3eXbJN5Sy0VAE8Wh6UvSfY54hqUIcTS5iVIfM7eH5XEPKf5IT+JsqReIswsjdxcxotI04BaIZ/UgRNd7BvleVS1HWiITO5QlafyxrGOil5nQZNb+loS3s+mLL1/OlxTWU8n6nZw33eBcvl2O+ESn0jClSglPKyz9MbCSYcc5aRjUxeATpt60h7JNX/kRnGuvUjfHgxiCdi1dzqw==
Received: from LN2PEPF0002025F.GBRP265.PROD.OUTLOOK.COM (2603:10a6:608:1::569)
 by GV2PR10MB6574.EURPRD10.PROD.OUTLOOK.COM (2603:10a6:150:b5::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 14:08:39 +0000
Received: from ZR1PEPF0000E6B3.eurprd05.prod.outlook.com (2603:10a6:918::15a)
 by LN2PEPF0002025F.outlook.office365.com (2603:10a6:608:1::569) with
 Microsoft SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id
 15.21.688.10 via Frontend Transport; Wed, 2 Dec 2026 14:08:39 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 ZR1PEPF0000E6B3.mail.protection.outlook.com (10.167.241.90) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.5 via Frontend Transport; Wed, 2 Dec 2026 14:08:39 +0000
Received: from STKDAG1NODE1.st.com (10.75.128.132) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 2 Dec
 2026 15:09:45 +0100
Received: from [10.48.87.93] (10.48.87.93) by STKDAG1NODE1.st.com
 (10.75.128.132) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Wed, 2 Dec
 2026 15:08:38 +0100
Message-ID: <08505260-64d9-439a-bcf9-c673f45a2587@foss.st.com>
Date: Wed, 2 Dec 2026 15:08:36 +0100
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
Subject: Re: [PATCH 4/8] memory: stm32_omm: Fix double FIELD_PREP() and clamp
 for REQ2ACK
To: Lee Jones <lee@kernel.org>, Krzysztof Kozlowski <krzk@kernel.org>, "Maxime
 Coquelin" <mcoquelin.stm32@gmail.com>, Alexandre Torgue
	<alexandre.torgue@foss.st.com>, Christophe Kerello
	<christophe.kerello@foss.st.com>, <linux-kernel@vger.kernel.org>,
	<linux-stm32@st-md-mailman.stormreply.com>,
	<linux-arm-kernel@lists.infradead.org>
CC: <stable@vger.kernel.org>
References: <cover.1796203994.git.lee@kernel.org>
 <7fe1628eee5eebf1cd584af822dfd423aadd2083.1796203994.git.lee@kernel.org>
Content-Language: en-US
From: Patrice CHOTARD <patrice.chotard@foss.st.com>
In-Reply-To: <7fe1628eee5eebf1cd584af822dfd423aadd2083.1796203994.git.lee@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: STKCAS1NODE1.st.com (10.75.128.134) To STKDAG1NODE1.st.com
 (10.75.128.132)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: ZR1PEPF0000E6B3:EE_|GV2PR10MB6574:EE_
X-MS-Office365-Filtering-Correlation-Id: d83e6d3d-ece6-4638-c699-08df507dc375
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|23010399003|1800799024|82310400026|376014|10067099003|56012099006|261021123027099003|261102123227099003|261021121427099003|261028144727099003|261026140227099003|261022105027099003|261022075727099003|261009223027099003|22082099003|18002099003|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info:
	32bRcJMp3M1zZ3FO3Irn8mK8/JGJzlekhrrP2I0S6qKbjHmJEZ+sAI41OzhGVkeYhXTnv6xr+A6lOR/tCfvYqaDk+cGCtv5smeYY0qqKu7LobHXwRZMj47nEQpoFH2rkXA69zXrDhLOnVOFDo/Yr6cP45WcicmeAcnBg1dHZetsgFqBCaKeYZwHJlvvr3wywqNCLG5LniZcqY19PXiUKiRpam55EWv4IV+/9I52AQTwDlD8lKOiwyCKY7VOGPump95YOz8QJRfu68nTIqcWJI2ZGLJPQaEU+KguuzIU5eGGSnsGMSiHVYbHKA0TqebmrtQEl87FVABGBpQUgCQBuwb1egpqmprpj2Wbd95SByQMWV/sz1V4/pStKl5Jxuiy1lcZFAnOK/7/w3nMYC+yKZqNhvB4RiC355/55WvfqDV9pam5YyxcQc/bs78t7M5qqvI64RdhV4m67UOtdRzjaVQXc3s8FHW2s5Zhfel5Y5wGjhYLkm5M9oMd0mqJHI9j3kLuxam8kNcqLDLbSeCyEeMz0E2dF2C74Jid8CwgK7hKfw1thEbrI9zRC+saqJgiR2PhRfZLPjn7hb2sZ2gkrN+DJRIgWfAkfaqQUNNwdLaKSjevo4ryU05DFWdSD3pG0urMHQh8NcQFAtiTGWPYpEA==
X-Forefront-Antispam-Report:
	CIP:164.130.1.59;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(1800799024)(82310400026)(376014)(10067099003)(56012099006)(261021123027099003)(261102123227099003)(261021121427099003)(261028144727099003)(261026140227099003)(261022105027099003)(261022075727099003)(261009223027099003)(22082099003)(18002099003)(4143699003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	7JI3qj1jzm+ouGc5PYVCtQk6T21C3cPfJdM42yDiMMj5XEWybXpck94P68bWQJyrGRWkcZhSGV3H1jSAg6mUShcSpGjIFelWdCJx6Nz53E8YdhhPUwhtDIgn0G/eCNcy383p5+KlXYaA2HU9rv6SXrhytxOHHgpbN6u09BmRy5Tt/AHQ61EL3ciDyJQpj00DwyfRtLovBb+8yo7hdnYi6+mVvFYUPZm2Upu1V0Mncbavl0zk5o+zh9A566LDdCrUTaZw9QWDCtz+38MSeFThKGOcoybIkUq3CYPASA6canWLwKavHEQUnrAPn0skE9vSoyaWfrqWatuRmol/5mhNCREfeQkyjPB+OoWF5q+pSdMfcLFDTLo+9/agJ7Q1IsWPRf+x3fQGMY72YSGsVb+7f8Vx5L1Mo8+R4vlRs+Nh1MdKbsMqz/pNIkhio31bTi7B
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 14:08:39.0010
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: d83e6d3d-ece6-4638-c699-08df507dc375
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.59];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	ZR1PEPF0000E6B3.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GV2PR10MB6574



On 12/2/26 10:33, Lee Jones wrote:
> stm32_omm_configure() applies FIELD_PREP(CR_REQ2ACK_MASK, req2ack)
> twice in succession.  The first call shifts the value into bits 23:16
> leaving bits 7:0 zero, so the second FIELD_PREP() always masks and
> writes zero into OMM_CR.  In addition, CR_REQ2ACK_MASK is an 8-bit
> field (maximum value 255), so clamping req2ack to 256 overflows the
> field mask.
> 
> Drop the redundant FIELD_PREP() call and clamp req2ack against
> FIELD_MAX(CR_REQ2ACK_MASK).
> 
> Fixes: 8181d061dcff ("memory: Add STM32 Octo Memory Manager driver")
> Closes: https://sashiko.dev/#/bug/linux-92be9e12-b6dd-44b3-8d8a-00635a3c1527
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>
> ---
>  drivers/memory/stm32_omm.c | 6 ++----
>  1 file changed, 2 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/memory/stm32_omm.c b/drivers/memory/stm32_omm.c
> index 5ff63870421f..588e67bb1cc9 100644
> --- a/drivers/memory/stm32_omm.c
> +++ b/drivers/memory/stm32_omm.c
> @@ -240,12 +240,10 @@ static int stm32_omm_configure(struct device *dev)
>  			if (!ret && req2ack) {
>  				req2ack = DIV_ROUND_UP(req2ack, NSEC_PER_SEC / clk_rate_max) - 1;
>  
> -				if (req2ack > 256)
> -					req2ack = 256;
> +				if (req2ack > FIELD_MAX(CR_REQ2ACK_MASK))
> +					req2ack = FIELD_MAX(CR_REQ2ACK_MASK);
>  			}
>  
> -			req2ack = FIELD_PREP(CR_REQ2ACK_MASK, req2ack);
> -
>  			omm->cr &= ~CR_REQ2ACK_MASK;
>  			omm->cr |= FIELD_PREP(CR_REQ2ACK_MASK, req2ack);
>  
Hi Lee

Reviewed-by: Patrice Chotard <patrice.chotard@foss.st.com>

Thanks
Patrice
