Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.4
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796636896;
	b=a01RsGqLXrOhJk7Jwu1DJvdlb65Jsq4OS7HI/YOJS1ZJui0Uzn4jazWqz6ogjOqF2enE
	 ach18bpYEko4BZKO6Zy6L6NPARzlkzvsMeBkT1BJ5WBsW2Is7nQbH9947m3iZ3bBJT1M+
	 vpRkotCzgMT0eNPZ7IauDpS1ftrH3v15ZDRnykPMdvbwOucNEdKCvc3/j+bJ/P38dTe28
	 QoeM61gQ1Y2JCSs7V62viXo8GCoTg4oBEIobbry2/UNSjYDOWJgIp21mNxdXyCKOFE2nQ
	 1e45oNgg4lKyj5qe0aEHOE//GkZEGmtEjBc3mmTid8x7ij1oIaB0zX2JbZ2RhnbbHQg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796636896;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Date:From:To:CC:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-Disclaimer:
	 X-Originating-IP:X-ClientProxiedBy:X-EOPAttributedMessage:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=8H8LEhufSKoermhIETm8nZsjHieH2CVdDoV8sn+l5rQ=;
	b=gSsx3xG+aqQv8xdtlx8/TrDqsx8sBxQ1hKiUtekYJR8BcbCIB+WrWl5Izc8zRDngwfyp
	 SAu0/s4sGzm57YZokch/cV5xbhFmM2oe+O9O1MaXF8p3N41Mn3ji+pHhWdRjmlIAeFEk7
	 LpAc2YR+4G+HIc7V8YFmRiG9fDMKFVC1cvM8oHdu0rCokexDH+Cny7pdwY8uAAYYzQ4kd
	 oJU8eo54nxw+aTl2fLBYJbqiQLLm0eLlYLdWORm5UejdhC8VQnqAtvixMfwaQBLbV/FOn
	 cgSkVArwaKJzTBAkj7pewdXwdbkNrIroPJ4X2wiSgELF+rK1cn640e2fFBAvMYCTEwQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foss.st.com;
	spf=pass smtp.mailfrom=foss.st.com;
	dkim=pass header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=mgWDcMAb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.4
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazon11013004.outbound.protection.outlook.com [40.107.159.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FE95606A322;
	Mon,  7 Dec 2026 09:48:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FE95606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foss.st.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foss.st.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=foss.st.com header.i=@foss.st.com header.a=rsa-sha256 header.s=selector2 header.b=mgWDcMAb
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xtXMWJCpvAjgZzD+DYZyR4IsAUxkCafCmKziqT3nsDM9ZUA7EF68/COSj1CVevqoSvOLq2iux+WOHfiQWjVOOERcIztrEJljRBccDlDD+rT81vjxp78mZsOmLwHuKPDYDnKQDBswQUSVr9WAqNLDNonYsl+OULjvrxF5e6iNLjfVthkpVBBl286ew2bVp1eJMMYwb32z6DyGkGOcfEyQ7GT94Ujm9ME4pSH9lfM0X4ZH/ATq4BAeOi2K1H7F1qYFc11SuFN/6INzdFcZb5gTAvxXsuOoqvZ5irGGGeG4bKVNKNAmL9yErXNj2HOEclKCPfZV3SelpDMjnnBXwbAq2Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=8H8LEhufSKoermhIETm8nZsjHieH2CVdDoV8sn+l5rQ=;
 b=CaaAiyLQEUCmbr58yTI+rxRk+Zs4oTjbwUKYe5vvTQzfWmoq4A3UxKzo0TlV5MkwBj6vBrqPoymuiMINDAaA8o5p+WwUlD19+e3MAvpgGghtWxpf2UFAHkG0zieCIs7S+x9tDa3JMTPKkc9g/yCTUkFIRpqAVgf8+EcylHrDIUhLi+/W2JNwT3sERcl95BAEgAgtOzuauev+MJFFRLqNd022cFPCMrUVcWxkc+QC6b/Wg3tSbmI9Gki6stqagW0iMcREjrlnnU49PCekmEWx94BW2zYY8t7DTDIwFrf+TxR/YtxqNgn3Y7xeWIPXj1C7zqfq9obMo+xZkDwT78x0jg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=fail (sender ip is
 164.130.1.59) smtp.rcpttodomain=kernel.org smtp.mailfrom=foss.st.com;
 dmarc=fail (p=none sp=none pct=100) action=none header.from=foss.st.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foss.st.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=8H8LEhufSKoermhIETm8nZsjHieH2CVdDoV8sn+l5rQ=;
 b=mgWDcMAbi0GFIK2hxUsxtro+NozRpXiniAK2ZdovIxSpZMmNRIOjthIgQIRGUFoUKJ3T8gb7/y8qqkITmda9YMPm+fOVStVNzbE8kUwcNAnsIw+gnryjFi79JK2nfVTo9vh2Cy4m9+9TBhQG6NOxa9yDUQuoITrGJrljEcmS452mOROE4ueAoIjE+xMU8XObhoMoN5u/3HzfJm2Nv6i0so4JzDzk3kmbLfQdr74GwVkNZ42AUc5uC6t9EXaGuRgLQjJQBUXzcX4KpIX4mHehq2E1y7h2W91fA4HCSkQWpeE7CX2oYjf0Cn+1tNmbVsWMHExYH0eLKHe41IEzVOIT8g==
Received: from AS9PR01CA0006.eurprd01.prod.exchangelabs.com
 (2603:10a6:20b:540::9) by CPHPR10MB665820.EURPRD10.PROD.OUTLOOK.COM
 (2603:10a6:380:106::9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Mon, 7 Dec 2026
 09:48:09 +0000
Received: from AMS1EPF0000008D.eurprd05.prod.outlook.com
 (2603:10a6:20b:540:cafe::7a) by AS9PR01CA0006.outlook.office365.com
 (2603:10a6:20b:540::9) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.15 via Frontend Transport; Mon, 7
 Dec 2026 09:48:09 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=fail (sender IP
 is 164.130.1.59) smtp.mailfrom=foss.st.com; dkim=none (message not signed)
 header.d=none;dmarc=fail action=none header.from=foss.st.com;
Received-SPF: Fail (protection.outlook.com: domain of foss.st.com does not
 designate 164.130.1.59 as permitted sender) receiver=protection.outlook.com;
 client-ip=164.130.1.59; helo=smtpO365.st.com;
Received: from smtpO365.st.com (164.130.1.59) by
 AMS1EPF0000008D.mail.protection.outlook.com (10.167.242.84) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Mon, 7 Dec 2026 09:48:09 +0000
Received: from STKDAG1NODE2.st.com (10.75.128.133) by smtpo365.st.com
 (10.250.44.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.56; Mon, 7 Dec
 2026 10:49:17 +0100
Received: from gnbcxd0016.gnb.st.com.gnb.st.com (10.130.77.119) by
 STKDAG1NODE2.st.com (10.75.128.133) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Mon, 7 Dec 2026 10:48:08 +0100
Date: Mon, 7 Dec 2026 10:48:05 +0100
From: Alain Volmat <alain.volmat@foss.st.com>
To: Lee Jones <lee@kernel.org>
CC: Pierre-Yves MORDRET <pierre-yves.mordret@foss.st.com>, Andi Shyti
	<andi.shyti@kernel.org>, Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>, Cedric Madianga
	<cedric.madianga@gmail.com>, Wolfram Sang <wsa+renesas@sang-engineering.com>,
	<linux-i2c@vger.kernel.org>, <linux-stm32@st-md-mailman.stormreply.com>,
	<linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
	<stable@vger.kernel.org>
Subject: Re: [PATCH 06/10] i2c: stm32f7: Allocate smbus_buf separately for
 DMA safety
Message-ID: <axaA1RjeeWkChOkT@gnbcxd0016.gnb.st.com.gnb.st.com>
References: <20261203183214.1939736-1-lee@kernel.org>
 <20261203183214.1939736-7-lee@kernel.org>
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
In-Reply-To: <20261203183214.1939736-7-lee@kernel.org>
X-Disclaimer: ce message est personnel / this message is private
X-ClientProxiedBy: STKCAS1NODE1.st.com (10.75.128.134) To STKDAG1NODE2.st.com
 (10.75.128.133)
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: AMS1EPF0000008D:EE_|CPHPR10MB665820:EE_
X-MS-Office365-Filtering-Correlation-Id: 593e6c2e-4b41-4a2f-4e5e-08df54473365
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|36860700016|82310400026|23010399003|7416014|376014|22082099003|18002099003|10067099003|56012099006|261026140227099003|261028144727099003|261022075727099003|261022105027099003|261021121427099003|261021123027099003|261102123227099003|261009223027099003|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info:
	GEL+ecwOAh6gXw5bidBjo/fFJIL7YcJ5sK3Av3EpbPcDW2Lt3U50u/gvgfSTKOLE4VBbqaexjg1kb/t8YZLRQq/XeGZHEdsBDUNXMQBJyTRnVnGAL8cXdToix7eY+fMvb4I28NzifJusHRprngg+H9YXXXFRbVM7YtEy68buT0KBFdIMXq6LMmMvSEfzMdOubAtwYuWFN+tydgY2hRqKa8o3ySfPdB8JLk3Qt5uY7/B7oPqCZaeUeDkrUuALyspKvnSQpT+06vtH0RlImJ4nlAT/a0Zjc9gPj136kbHwgNuYVN7b5DI834J3ar5zHLSJdDl5LtVnzyDtBmoDdtjH/xf+mnMU4OCIIScEwLmwhEtpqtvyE83bLmKuUM/0HCGEc6yVHJlWe20PAs83W1u9iePT4cndHVMepgNLrG4mompDxSAiFhzv7vMOyUUDPRhGCJnb4EJw+Vn/3zkG/1wmZ7io7m9dA2sa+T9MkS/vovyaqxtGumHQssYLswVDGSvBbKjjFVyVnN9ocqlSyZTzPucSnflM+FtqpzGKDyn3+qpwRK7KwqT2Tgx2NfNKYP+Wo14awLjHHByWNbYOYlI59wejDXrBYBNOUA9vcr/TgUGoY8OapjJruSp4jp3b1xVlLUvoIreB5Dxvpt2JLSa5EA==
X-Forefront-Antispam-Report:
	CIP:164.130.1.59;CTRY:IT;LANG:en;SCL:1;SRV:;IPV:CAL;SFV:NSPM;H:smtpO365.st.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(1800799024)(36860700016)(82310400026)(23010399003)(7416014)(376014)(22082099003)(18002099003)(10067099003)(56012099006)(261026140227099003)(261028144727099003)(261022075727099003)(261022105027099003)(261021121427099003)(261021123027099003)(261102123227099003)(261009223027099003)(4143699003)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	ZW65Q83uFKWldhe5ntMfk+jXZfoGtpTodqkk3ybcOtF6lzv5scjnzUNygAbH1+sOSC5bvksPiyi6JKXwmOP+4P0EB1+OSyJ2t9z0iWTJghduazrwnTcouDOX8A2kDpqxKfcYdDRkI2D+6Sdw+MRjZ5K+503EWXXaHO1JI7dGlPwMzpXP0Yz/DQiZqsoS5WZvtVcmMSPIrqYXrJ61udc1DQStQzQiYY9qKWsG+yue88as2x90zJVTL4Y6vTq5Yy+2wEAKDB6ifkCNlwkBqJCnI6McYaxxfXFRKKisd+gCoUH2cksMKU7oHeutvcevJAU9wYymTAJcSjWprbkDmrRcsVKZDJ1IczLEI/SDxIhWUqO0VXtC0e9mlo7JvQXgNsxnX2SP1NJpuZOXknK6yYZhtSmEwPnRxrpkmigAyLyoGlDmddj8mtK/aggY+PoIafYN
X-OriginatorOrg: foss.st.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 09:48:09.0826
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 593e6c2e-4b41-4a2f-4e5e-08df54473365
X-MS-Exchange-CrossTenant-Id: 75e027c9-20d5-47d5-b82f-77d7cd041e8f
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=75e027c9-20d5-47d5-b82f-77d7cd041e8f;Ip=[164.130.1.59];Helo=[smtpO365.st.com]
X-MS-Exchange-CrossTenant-AuthSource:
	AMS1EPF0000008D.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CPHPR10MB665820

Hi,

thanks for the patch.

On Thu, Dec 03, 2026 at 06:31:10PM +0000, Lee Jones wrote:
> smbus_buf is embedded directly inside struct stm32f7_i2c_msg (and thus
> struct stm32f7_i2c_dev), sharing a CPU cacheline with adjacent driver
> state.  Passing it to dma_map_single() on non-coherent ARM/ARM64 SoCs
> can corrupt adjacent fields during cache invalidation or corrupt DMA
> data via concurrent CPU writes.
> 
> Allocate smbus_buf separately with devm_kzalloc() during probe so it is
> isolated in its own DMA-safe allocation.
> 
> Fixes: 7ecc8cfde553 ("i2c: i2c-stm32f7: Add DMA support")
> Closes: https://sashiko.dev/#/bug/linux-0de0fdd3-8e61-4777-a456-ad4761a2207c
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>
> ---
>  drivers/i2c/busses/i2c-stm32f7.c | 8 +++++++-
>  1 file changed, 7 insertions(+), 1 deletion(-)

Reviewed-by: Alain Volmat <alain.volmat@foss.st.com>

Regards,
Alain
