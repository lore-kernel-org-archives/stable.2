Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797858559;
	b=e01Pb4D7jxCNThFpbOFLhmTIdfDLe1hqrhs/g9JTWSvWUgoWxFro8RZinglNCrXTBLVL
	 hS8nQ5eHNwdD33paqbmZPmHCtSOOyM6Wbc6hj/1I3pa0Bf6mwsSv9r6Mcl2T4WNe1btrr
	 bv0cCSRDdpzJpoyv4U+IMEStqPI6vecfdIOOfLkSjQP8F9vWpXFwssECefQUudYS8rUXT
	 fIjYWbuDTCB1WG9lqc8p8uuGC5f8r1rLe8IEp7RGltwc8CO0HZ3phTxHTlUNsNmij3rp0
	 rWwXA+mM1hpKpnDm5hjViFUiEqifLld+lrPNf244chmCtHPHnVUlO0IIqTc94QeijwA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797858559;
	h=DMARC-Filter:DKIM-Signature:Received:Received:
	 X-MS-Exchange-Authentication-Results:Received-SPF:Received:Received:
	 Received:Received:From:Subject:Date:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 CC:X-Mailer:X-EOPAttributedMessage:X-MS-PublicTrafficType:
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
	bh=Cmi3u2fruxG+4TWTxcTSuk167TSW7sVW7dDKl1aYGCA=;
	b=rFnoq+Gc9t/C4OmkpDK0z8vo39uPwubIsGNzm3v11FBWCLORbw2VO2Scx/1R+BORqgs4
	 AU4iRcOczoNGudtB+7YxrSyThEFylGkPxYVUPWYG5UsQrH8+PFe9pkIQSnUOGCbhgDltY
	 N3DeBMzHSrvdyvqIdJrAPNaG+6jbw/fvdDItjFMYfVi9+sgOYxcb5oIy+Y1fiS416Gje+
	 adpEXM8MTBZY3DNWKM0/lt3LSm2bTADp39AYFpzU27PqLNi3SuxXSeLu5hLs4c9+Pp4b8
	 hUg/9IF6lrwszDPQHvNbqEuKhkV6r9Nr5/Il5gZzUXiY33LggbFgvMhOke+0PoZ8IoA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=bjGGLwFH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.46
Received: from BN8PR05CU002.outbound.protection.outlook.com (mail-eastus2azon11011046.outbound.protection.outlook.com [52.101.57.46])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1218E606A31A;
	Mon, 21 Dec 2026 13:09:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1218E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=bjGGLwFH
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ABKUOZztXrUhHw+9x8UIMKlKnPoyOhkfPGh8urqIkZ7J9ucx2ZLTN3N+XDY/C9GaixT7K76p+B/qRiWhXqVBa28eElm4Y0eL/Drxi1CukxuxT3qnhirpa7ztNPAc7ix3IQiTwqTIL8mipBwTrYh8MG1PmfgNhhM9F3LaBk49VyAElyXba+6qaAaxmKB4YhVAWLm2bUf3b8JFmezES5akRsYxu2cy1mwBCpzD4WUWeYsmJH4bivQItYxD6rCzmpmWDO039hvaNNtNRz0ZklqddslwfWHlh4sBLfp1RSxpR00hGJ7EYXra4ogpZonBjHgcpwzonfuTV+XZo/nTlvco9g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Cmi3u2fruxG+4TWTxcTSuk167TSW7sVW7dDKl1aYGCA=;
 b=y+Kyk+OU/XryzS5RghfxTcmQbzubZiE0+3pLFqvqme9Z5TBcCCLrnsXuCOaIofg2VCX7xP71nd9cVG2CEUQIkl1Qgj91rh2u78jYxwr/9vVo6L0trjtpFKIQLYWbh29Mc7UlfJGbRgD7j5UzKQCE/WjVyjdaxMYaKMcr4589AtkyDLjrNim/OVBEZtVfyw0v5zxSV8JeNSBJEC8dBRYVpjaAPJ119SZJMuoMp88Amrj/+W5RZ3xq0/tLVYzEvV3HQ8UQk8zYg5CgMAqVRz9QSoUUUyG48FzOxgFoBl6k/CVtUHwx2JV7fx9Ws1E+1E8+FgEhf1Z4AuyAqg+nmiW+jA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 165.204.84.17) smtp.rcpttodomain=nxp.com smtp.mailfrom=amd.com; dmarc=pass
 (p=quarantine sp=quarantine pct=100) action=none header.from=amd.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Cmi3u2fruxG+4TWTxcTSuk167TSW7sVW7dDKl1aYGCA=;
 b=bjGGLwFHrxHcvT53v7PQEsjejJvLETNtdrADWP/bCcxtzOSsQRDIdUtf8isxKKLl+JkSkO2WVAdhXS14i6rDQH8mcGh6XwY/h4oocMf5fUQKQX0KvTEb5pPV2A2L1HcHxVIG3P1h9koIp0u2xYukE9Q3n32kTDHXLbZ2CYAsvf0=
Received: from CH5PR02CA0022.namprd02.prod.outlook.com (2603:10b6:610:1ed::8)
 by CY8PR12MB8411.namprd12.prod.outlook.com (2603:10b6:930:6e::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Mon, 21 Dec
 2026 13:09:15 +0000
Received: from CH2PEPF000166C9.namprd04.prod.outlook.com
 (2603:10b6:610:1ed:cafe::39) by CH5PR02CA0022.outlook.office365.com
 (2603:10b6:610:1ed::8) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Mon,
 21 Dec 2026 13:09:15 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 165.204.84.17) smtp.mailfrom=amd.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=amd.com;
Received-SPF: Pass (protection.outlook.com: domain of amd.com designates
 165.204.84.17 as permitted sender) receiver=protection.outlook.com;
 client-ip=165.204.84.17; helo=satlexmb10.amd.com; pr=C
Received: from satlexmb10.amd.com (165.204.84.17) by
 CH2PEPF000166C9.mail.protection.outlook.com (10.167.244.232) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.6 via Frontend Transport; Mon, 21 Dec 2026 13:09:15 +0000
Received: from SATLEXMB11.amd.com (10.181.35.170) by satlexmb10.amd.com
 (10.181.42.219) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 21 Dec
 2026 07:09:11 -0600
Received: from Satlexmb09.amd.com (10.181.42.218) by SATLEXMB11.amd.com
 (10.181.35.170) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.17; Mon, 21 Dec
 2026 05:09:09 -0800
Received: from xhdshubhraj40.xilinx.com (10.180.168.240) by Satlexmb09.amd.com
 (10.181.42.218) with Microsoft SMTP Server id 15.2.2562.57 via Frontend
 Transport; Mon, 21 Dec 2026 07:09:06 -0600
From: Shubham Patil <shubhamsanjay.patil@amd.com>
Subject: [PATCH 0/2] i3c: dw: handle responses that do not belong to the
 current transfer
Date: Mon, 21 Dec 2026 18:39:02 +0530
Message-ID: <20261221-msft_tid_crash-v1-0-a1a62a0a3c2d@amd.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAO4kKWsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI0Mz3dzitJL4ksyU+OSixOIMXVMzixSLVJOkZINkMyWgpoKi1LTMCrC
 B0bG1tQCmGyJWYAAAAA==
X-Change-ID: 20261216-msft_tid_crash-568d8e4bc0c6
To: Alexandre Belloni <alexandre.belloni@bootlin.com>, Frank Li
	<Frank.Li@nxp.com>
CC: <linux-i3c@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
	<stable@vger.kernel.org>, Maoyi Xie <maoyixie.tju@gmail.com>, Vitor Soares
	<vitor.soares@synopsys.com>, <meaganlloyd@linux.microsoft.com>,
	<git@amd.com>, Shubham Patil <shubhamsanjay.patil@amd.com>
X-Mailer: b4 0.14.2
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH2PEPF000166C9:EE_|CY8PR12MB8411:EE_
X-MS-Office365-Filtering-Correlation-Id: 9dfea565-ae74-4b6a-a866-08df5f639d31
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|82310400026|23010399003|1800799024|376014|56012099006|11063799006|18002099003|261102123227099003|261026121527099003|261028144727099003|261021123027099003|261009221727099003|261009223027099003|261022105027099003|261021121427099003|261009220027099003|261009221227099003|261009223327099003|10067099003|261026140227099003;
X-Microsoft-Antispam-Message-Info:
	rCXFQ30XnjAmhGOpD1gEEkVuVSNZe9wMDMT1wi8wc8UvV5MISmIbthWXVZSqPV+8XMoDJQ8Z3o0JEieIROz69dXdsw42158kdxBiQJrO0hCCr1Oz46g7C/rOQVaetM/aMGNINEmwDETa3FMKvbvbM9TOIEtuZk5yDzX5ugmgixnxONa8jv5SmTGfBEnOrUsg0bXf+m3GsbjYUa8A7y7BOF5oy5gvyhks2gtDMLo9rByBi0Z9aFXtdy84o4MX0uI1iRJtEkzt1uqxLYpdWQP+dxJ1UKbXch3QtIQs4BfSWaqlpuP2LP4y41IY0h5VRVMRTHCETp9rjLJcfvU19dtUMhnbqf5Pc9vhCUGQ43Lohf7gfi+DmJQR7Oa+WLL5tjOwNmkOJ3qvLwUIGXBtZRTURMP4YTTWMljtD7gTqTN+DW0nFb6YgHlk1xykn1lT5hRwivs6yjKh2P5ixOLkajbd7cefMItIXV9GPGtCxtMH6i9HzcH+bhGxB6u48fsecERiFMc9GAbIPnMr8WAxgYbXVfH26ZXxy5tCM+nVeR82LBH9CpqpReImhtMVv6/wUmImM2L7bdG//qp+M3Qd9S3/qMJ53H5jvpgis6XE+H2s8M1YrpU2RT5Muv+qBcpNQjgnLWICIxb+6BT0mvK0JTg+pg==
X-Forefront-Antispam-Report:
	CIP:165.204.84.17;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:satlexmb10.amd.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(82310400026)(23010399003)(1800799024)(376014)(56012099006)(11063799006)(18002099003)(261102123227099003)(261026121527099003)(261028144727099003)(261021123027099003)(261009221727099003)(261009223027099003)(261022105027099003)(261021121427099003)(261009220027099003)(261009221227099003)(261009223327099003)(10067099003)(261026140227099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	vNeotA+aJSsXAQ6+XtskOMvJz9Ce0fWrZSaFUZNE4wV1Kl5Ku5FeVAp/HXFNeerY7EbNVOPGbttIFpL14jgIoWdqw/T5FDQjiJmH3XmNe8/8+zS+Ys/nLbd8gm2vpVogH7Q5chXa5LQL/tWrR2G8t8xTwkq5VPEFYhlTyVD7NNP2qGe3GnbDm4XSMj1R/vQlWTB+PkSzbt0+fI/t2d3ga5bxxUtnlkhHH9kJdYqGcd0upfoKB7CcupnUY+P6xhF0A6vTloNux6V2oxbbkwpuJG10M8YTHf8CUjAXoOJY8Y42y7nKyMru8fh2Tn82NlmKz7pGgD0wvfFsPw1F/Eb4a6lIXEtOQ63Gc+/Bn8xIDplTLY5IxoEkLDwa5XasbTjpfw0ahnBvgK7z9yI/nlBQlQEmL2mAeztvPovW6mtzTq78+2xwKFu8sR+G1OtIJlml
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 13:09:15.3263
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 9dfea565-ae74-4b6a-a866-08df5f639d31
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=3dd8961f-e488-4e60-8e11-a82d994e183d;Ip=[165.204.84.17];Helo=[satlexmb10.amd.com]
X-MS-Exchange-CrossTenant-AuthSource:
	CH2PEPF000166C9.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR12MB8411

The DesignWare I3C master driver uses the TID of each response to find
the command it belongs to. A transfer abandoned by the timeout path can
leave a response behind, and the driver then handles that response as
part of a later transfer. On an affected system this caused an
out-of-bounds access in the interrupt handler.

Maoyi Xie's recent fixes reject responses with an out-of-range TID or
length. This series builds on commit c117307d6000 ("i3c: dw: check the
response TID against the command count") [1] and commit 054cf01295ea
("i3c: dw: check the response data length against the receive buffer") [2].

Patch 1 discards the RX FIFO data of a rejected out-of-range response,
so the next response in the same batch does not read it as its own.

Patch 2 handles responses left by an abandoned transfer. It discards
responses already queued when a transfer starts, and responses that
arrive while no transfer is running. Without the second part, the
response-ready interrupt stays asserted and the handler runs in a loop.
It also resumes the controller after the queue reset on the timeout
path, as the interrupt error path already does.

[1]
https://lore.kernel.org/all/20261124081839.3890375-1-maoyixie.tju@gmail.com/

[2]
https://lore.kernel.org/all/20261124081839.3890375-2-maoyixie.tju@gmail.com/

To: Alexandre Belloni <alexandre.belloni@bootlin.com>
To: Frank Li <Frank.Li@nxp.com>
Cc: linux-i3c@lists.infradead.org
Cc: linux-kernel@vger.kernel.org
Cc: stable@vger.kernel.org
Cc: Maoyi Xie <maoyixie.tju@gmail.com>
Cc: Vitor Soares <vitor.soares@synopsys.com>
Cc: meaganlloyd@linux.microsoft.com
Cc: git@amd.com

Signed-off-by: Shubham Patil <shubhamsanjay.patil@amd.com>
---
Shubham Patil (2):
      i3c: dw: drain RX FIFO data for out-of-range response TIDs
      i3c: dw: discard stale responses left by an abandoned transfer

 drivers/i3c/master/dw-i3c-master.c | 64 ++++++++++++++++++++++++++++++++------
 1 file changed, 54 insertions(+), 10 deletions(-)
---
base-commit: 4fdd9e7d00509d3916f005f1d465763627a60ec2
change-id: 20261216-msft_tid_crash-568d8e4bc0c6

Best regards,
-- 
Shubham Patil <shubhamsanjay.patil@amd.com>

