Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796314977;
	b=RY3d9gc+3FF2l+425lUvx47ixZaU5PS06/21aupelcmiGQzznacNmZPGqMi2LMNQ8okr
	 5/6pcwu5XZPoU54YGZ+GPGwtrLN5kREhnihrgXF+u0xnt+0iudA5Rcaz06P+ralPKbBxj
	 Mbv2zzC/CYA9sZbI3j4KrTo+OH1R8hh0Aw2RT+dFHfUx27AIcXea5bJLHWrLyBHdjHzca
	 IaWQegdSUFOej0LMJq3M/s3wGetFvrr3jTGyzyYMXmKZo5jetjHRTRLsPj+LLLvXE1cMF
	 XChxMlNR3HnJzZv/5n0xCG4w6WaHJWCi0lT37RAUKcxL1EkWUqrnCJp2woS7VVQwh1A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796314977;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:X-MS-Exchange-Authentication-Results:Received-SPF:
	 Received:Received:Received:Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:CC:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-EOPAttributedMessage:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-OriginatorOrg:X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-Id:
	 X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=tFeMMo3IvfNOtmuQMm0g9Qp79zKPod3wfeExjnuFTT0=;
	b=SKUQEDD0I2CwMm+zvHoFyK0h/XEvCXJ7JJX+ihR5FzEiUUEqcb1qKA2qZifmAAi2BExl
	 aed4fATnnyp4yANb3JTgvR/lqfrhIE9hTQ3RR5ZaFUPYRkr/Lt9j3XBwUETpUmGk9GvFp
	 1t9dMFl/p5p4+qZaVtrezfOgJHZqDAw28Z3VQ9qJ6T6GUB0jIfH07jgX6Qz0ui4QS3L3d
	 kGUmuieTKSs14ygTbRVVt84fD6w88veqKSAdORGV3PN/DlaVjagQwl3wagcCHjb86eSE+
	 /DMzS9viArg0rSPPVth9KZdHUEJGkjQfxNs2sGmC2Z1aTpyIfJ9Wak6yoTesOb/9+uw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b="V1zIaP/E";
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=nG72hZsP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.154.28
Received: from mx0b-0002e601.pphosted.com (mx0b-0002e601.pphosted.com [148.163.154.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 550F4606A322;
	Thu,  3 Dec 2026 16:22:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 550F4606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=V1zIaP/E;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=nG72hZsP
Received: from pps.filterd (m0374956.ppops.net [127.0.0.1])
	by mx0b-0002e601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3FolWa1728727;
	Thu, 3 Dec 2026 10:22:46 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=tFeMMo3IvfNOtmuQMm0g9Qp79zKPod3wfeExjnuFT
	T0=; b=V1zIaP/EoRda485xOuv1iT1u+NMJPQAl9ycHlm/C308e/ZchH54Xl8JZ4
	kbmhQ5AOWCoUOsYFXgjuNYQAXzxLFBpiWzFDoPGIDb39dw2Gny0Pe19jZPGf0hWM
	u0cvl8610m+yxUwAin2vipnkWwhVqZ4RtVeSp5olX+xkKhvLifdTYjhkkQPFwrml
	quwtnYCELcUU583H50mQGbKPlj7h/X8ICPwmimerRYndQn5VJafyj61OclklOIMb
	0zTU5fezug2OpMzrJHLeDEtH50qslYPN6z0nbHSwnQiqYmGo9enVghyFt3e2OIFB
	t/bM/RgH8C24zLwxnR0bP3QXZ6CyA==
Received: from bn1pr04cu002.outbound.protection.outlook.com (mail-eastus2azon11010062.outbound.protection.outlook.com [52.101.56.62])
	by mx0b-0002e601.pphosted.com (PPS) with ESMTPS id 4jay9446cv-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 10:22:46 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=VWuvVqax7vD30PdbTkfE4pmpwiLP+AMMdTVAg7a5aEINZS81iJt8APQ/XxGKDHApmob2KiQgrPL/OoUsptyl7WqrF698dPCg80rBy7TyA+l//YPCO24uU3gOUyDgN186KIHhy9oC1Nam0aUex9TUw0vDmeRFmRGJLWcdkQ522KkaLU6x9Jem7U+7npGXu3eWkWGIxwZ39D6BFlXenRwV2vW9ISYBsFPCvFebRulXlyl4l20vP70Gz7PSCUHBWdRSYxcCyHNcIcHLRNqt6+8VzIkNiiYa2A60h8qexY+UInWHcMBs3R1vs66JPsgPfuloVu5edB9x/t652t5elSNzMw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=tFeMMo3IvfNOtmuQMm0g9Qp79zKPod3wfeExjnuFTT0=;
 b=saSxLduoAOBoYk9INKue6hMbZv9jnzncElyJktYeMT2OneB+Siv69IqjFfU+119AUqNJdisdTp5suj16I5RJ6CNfEt/Z6+RU4uE+8JjH50eMvjTi7fUp5LpOXinWbsPFy2cwYGBlDtyJLWAjeW+9sPlV/jZyn+tx5d+y9qEfgrTObLGe811ceLW4qyJH7gaWHSyc/eQ7sX7/0V5p6Sn1jIA3fdM3sTaM5LuWFkMvGkW+67v9imxd4oA9KbOpRIWTooasLWKnuKcDdkwW3POmbpha0f8ucUIa9u6wvj0/cjORGtJimF/zFBeqPyFEPQ3iRszang8t/nfxT1jPu9IJXw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.21.195) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=tFeMMo3IvfNOtmuQMm0g9Qp79zKPod3wfeExjnuFTT0=;
 b=nG72hZsPDLYOqLWF5qKxRCSLkinQ5hgNhVshOQEuc2WgjSPO+CnQ1AfBhpYjAvA4Ueve2Bsn2a93/EgCh91YehpWaLFAoQfOutfz7Gzg8yuvZ67JYLik+lLrqBqE+UxfE7j2UMzVTJYUHtinZBq48D0o5XRcr5VKvy7C2FVkc/E=
Received: from MW4PR03CA0142.namprd03.prod.outlook.com (2603:10b6:303:8c::27)
 by MN6PR10MB7489.namprd10.prod.outlook.com (2603:10b6:208:478::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Thu, 3 Dec
 2026 16:22:40 +0000
Received: from SJ5PEPF000001D4.namprd05.prod.outlook.com
 (2603:10b6:303:8c:cafe::24) by MW4PR03CA0142.outlook.office365.com
 (2603:10b6:303:8c::27) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.12 via Frontend Transport; Thu, 3
 Dec 2026 16:22:39 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.195) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.21.195 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.195; helo=flwvzet201.ext.ti.com; pr=C
Received: from flwvzet201.ext.ti.com (198.47.21.195) by
 SJ5PEPF000001D4.mail.protection.outlook.com (10.167.242.56) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 3 Dec 2026 16:22:38 +0000
Received: from DFLE215.ent.ti.com (10.64.6.73) by flwvzet201.ext.ti.com
 (10.248.192.32) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Thu, 3 Dec
 2026 10:21:46 -0600
Received: from DFLE204.ent.ti.com (10.64.6.62) by DFLE215.ent.ti.com
 (10.64.6.73) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Thu, 3 Dec
 2026 10:21:46 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DFLE204.ent.ti.com
 (10.64.6.62) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Thu, 3 Dec 2026 10:21:46 -0600
Received: from [10.249.32.128] ([10.249.32.128])
	by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6B3GLjDW3895143;
	Thu, 3 Dec 2026 10:21:45 -0600
Message-ID: <9cbfc4d1-e24f-435e-900d-42909e423665@ti.com>
Date: Thu, 3 Dec 2026 10:21:45 -0600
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
Subject: Re: [PATCH 09/10] clk: keystone: sci-clk: Check allocation failure
 before copying clock array
To: Lee Jones <lee@kernel.org>, Nishanth Menon <nm@ti.com>,
        Tero Kristo
	<kristo@kernel.org>,
        Santosh Shilimkar <ssantosh@kernel.org>,
        Stephen Boyd
	<sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet
	<jbrunet+clk@baylibre.com>,
        "Thomas Richard (TI)"
	<thomas.richard@bootlin.com>,
        <linux-arm-kernel@lists.infradead.org>, <linux-kernel@vger.kernel.org>,
        <linux-clk@vger.kernel.org>
CC: <stable@vger.kernel.org>
References: <20261127192620.3443537-1-lee@kernel.org>
 <20261127192620.3443537-10-lee@kernel.org>
Content-Language: en-US
From: Andrew Davis <afd@ti.com>
In-Reply-To: <20261127192620.3443537-10-lee@kernel.org>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ5PEPF000001D4:EE_|MN6PR10MB7489:EE_
X-MS-Office365-Filtering-Correlation-Id: bb6c7a6c-c64c-4a61-dc3b-08df5159a585
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|82310400026|36860700016|23010399003|1800799024|5023799004|4143699003|6133799003|261009223027099003|921020|18002099003|22082099003|56012099006|10067099003|261026140227099003|261102123227099003|261022115727099003|261028144727099003|261026130827099003|261026135527099003|261026121527099003|261022105027099003|261021121427099003|261021123027099003|261022113327099003|261021130227099003|261022075727099003|261021133027099003|261021135927099003;
X-Microsoft-Antispam-Message-Info:
	GLlLx6j/7ZZT/TNHHhZo3+4W3kybvrxqy7MqWeax9bxd4VMg2ihH36TO/i4qIB4/zW9p7rUDgCnMtXMEkxGlTQEvpnwt1zRAxjn2iKbx6BYvjQULJELjEHR1SbBUllwBKg4MES0AXkxAzoLYobP4hcTUNKEanrrwS37zxgEWXGlcY0/j8sguNy7bjz2upHHuNy/tUhM/49YY/nt60coYee3Pc8KPqRW0RUy24eAA4W2K4NPR1TUCZt+UUttOB9WOQkfMLtPk7aOScn2fPnl5PJRZTL8NWp91+NxzQxLgbj+g58kQey92P0vYa1vQECvYHZt3ZCEuCsoLzAt9cIlg+akiyHllvTP1/uh9yy9IwXWVg91Mb5VXZog0zfzR3pIoH8NhYF7aRa/wgulLX7BhufLPqiPIeY8KDeExK++0tni/6fJHfCFQpaL9yeXGuXewI9MDyG1meRYD3tJcfL9Y0HgqoNwNkLm13HywrLtoh4mCAfcJc6UWQfD2NeCeb3YEov85Nw0x0sgbj5t9WAJvFVjr6X4hNLW0r46kyBOXBE9tRT6/gmDQE+EyPQt0hKK1dvFC0Dpr9yFjZb1AMNzfBhD8w+aZXROySXtbkMiT7mKQnAp7IAy/wyVAJwR39z3nBP3oEQxRBwS/SE6/U6BBj/YF/KNsf2MuXKu0oyVJeJHc7FnAFznOMtaePQwHJfLz
X-Forefront-Antispam-Report:
	CIP:198.47.21.195;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:flwvzet201.ext.ti.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(376014)(7416014)(82310400026)(36860700016)(23010399003)(1800799024)(5023799004)(4143699003)(6133799003)(261009223027099003)(921020)(18002099003)(22082099003)(56012099006)(10067099003)(261026140227099003)(261102123227099003)(261022115727099003)(261028144727099003)(261026130827099003)(261026135527099003)(261026121527099003)(261022105027099003)(261021121427099003)(261021123027099003)(261022113327099003)(261021130227099003)(261022075727099003)(261021133027099003)(261021135927099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	6pLnHwGkuvRrKZg3XyKopf4Fga+6JoQ3XOKwS/zrEDXbV7yFNdIG/8BfpbdHUVy6XCcgmgyHwsu8gkjVE6Rubyycgdhxq6QT0Imj/d9r3CyxPnQbUemzCSXU98XkMq5NbUpfe3wRtMinMt24p6ISutYkxLMRxghWeOlenroTWfiZdQLVp8TpfL+h4ILhZbbqg/fUdzG72YJGXAw1Mij9UIae8GxpzTF7mEL+QY7aFwpEwDDmxc/l9lerxlnwrVIL3DfTEBhTzm/hAhjpnlV9Dv6wDzdB43/aFlrk0Ud4as/6hbf2gd5INhBKSzCXnJvb5nmMNevmo7ySPWn3gsMznekHqJFYWfYwDVj7Y2Bi7jiuPG3rKtGbw/nQSmw6kA03tV/Da5f9vcyAppqRQySs730ggNOaWedsU7gugaPcH9w5c18mjGon0JJpahD8ilHS
X-Exchange-RoutingPolicyChecked:
	EOCiDWZRIQEJowsmx+BuvEXcMIXw4q7l2HfztgOccz/N6Ko6mRTt4PGt5hp/Af9BY8NMn10r0HArYxLjy5XboYtaPh8RqUTCPS1ZdCO6rn3JysqgyH1NclrLltzOzTH/I/DBMSk/WRJZRiTleyknS3JMmf06CBxC0370aIjINRxa8S6WzVQCnBYDNUHaVX1vgoRdPymveRIrWRbguhxaFocXG/uNmDHZ3wS7m0fqclqdg/62fZ03uyHsxRhTdvRKO9D4vknSlF/gACAjBGWttklZZOcjiXeFWFfAg7u2Z7T00Ya3sdvePf0zR9yrTJ+e2mD6yd0253s7nyYAVZbvvQ==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 16:22:38.0020
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: bb6c7a6c-c64c-4a61-dc3b-08df5159a585
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.21.195];Helo=[flwvzet201.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	SJ5PEPF000001D4.namprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN6PR10MB7489
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA2NSBTYWx0ZWRfXx3NDIX3WDDwJ
 CgEQotsiNCLqx54g3mtY5Bdxean6PN8dQyKF+leeFWA23CzlntvDSuv3T/vgAPTbgdSCrAy5ors
 f8NwRnjPQ6OmEui7NWH76jzWcH0m/+g=
X-Proofpoint-ORIG-GUID: ZTq_WBEaIJro5nreRM2QF3GTmjvMcxiG
X-Authority-Analysis: v=2.4 cv=XNil2ghE c=1 sm=1 tr=0 ts=6b119756 cx=c_pps
 a=i7V4Gi3kv8keisB7wl6Q2w==:117 a=tJyPKKxUohctrY4NYmUjkA==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=jwouBfj2j3NM8CExmVVE:22 a=c92rfblmAAAA:8 a=VwQbUJbxAAAA:8 a=sozttTNsAAAA:8
 a=j_8qSCdTpMsAiThaRS8A:9 a=QEXdDO2ut3YA:10 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA2NSBTYWx0ZWRfXztgBSWe7keex
 M/ctxlKF7swH0HA/qzXLtKVs53665zme9LyhbpNkE2TGYZzqW8xxuaA2ZnnxFaaimKa3fTT5Gkc
 ClrrtcmWjPouhpvcLzWE2JTKP/F/R7SelzjTIY/CZ63hCAm/5UtFLkozEBpaae/pgDMuid0SnIm
 2iUFwobIDFl1xymLmlCv2/VOc2Z2SRzC27cX3kyPOaV5AF1sWp2IuWZ6PW941dz5RNp2rOEUodv
 taoL6c5yA82NwUbyETcZYbgl3E8LkvH3ZdmtfAqzYzcUjW4BsLsowIQpHkxTbhsrq4AHZcfcln6
 Qxh/lzdI8x/LpIBfpIAkA7TZdGEOh/Ot0S1MiqDZAiHQuc6xqUXuH5GB0StfxjNCZKqn9VZ6VFt
 7fLqpkBdKiBH+bgM+MazdpzpEfg/QAA18/oCBlXb2F3UR3FH9eSWzRZ3yz9hr0ySZamSv7ekDLN
 BVcalCSzgFTGpKiodTA==
X-Proofpoint-GUID: ZTq_WBEaIJro5nreRM2QF3GTmjvMcxiG
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_04,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 lowpriorityscore=0 priorityscore=1501 malwarescore=0
 impostorscore=0 adultscore=0 clxscore=1011 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030065

On 11/27/26 1:25 PM, Lee Jones wrote:
> ti_sci_scan_clocks_from_fw() calls devm_kmalloc_objs() without checking
> for NULL before passing tmp_clks into memcpy(), and invokes memcpy()
> with a NULL source pointer on the initial iteration when max_clks is
> zero.
> 
> Return -ENOMEM if devm_kmalloc_objs() fails, and only copy and free the
> previous array when max_clks is non-zero.
> 
> Fixes: 3c13933c6033 ("clk: keystone: sci-clk: add support for dynamically probing clocks")
> Closes: https://sashiko.dev/#/bug/linux-4e2ecf16-17f1-4188-880c-c714a1bf588c
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>
> ---

LGTM,

Acked-by: Andrew Davis <afd@ti.com>

Side note though, this function `ti_sci_scan_clocks_from_fw()` is an unused
legacy function that was kept around for possible debugging. Now that AI
is finding bugs in it and causing churn, might be time to just delete the
whole function..

Andrew

>   drivers/clk/keystone/sci-clk.c | 8 ++++++--
>   1 file changed, 6 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/clk/keystone/sci-clk.c b/drivers/clk/keystone/sci-clk.c
> index 967f77900358..4cb1299cd49e 100644
> --- a/drivers/clk/keystone/sci-clk.c
> +++ b/drivers/clk/keystone/sci-clk.c
> @@ -495,9 +495,13 @@ static int ti_sci_scan_clocks_from_fw(struct sci_clk_provider *provider)
>   		if (num_clks == max_clks) {
>   			tmp_clks = devm_kmalloc_objs(dev, sci_clk,
>   						     max_clks + 64);
> -			memcpy(tmp_clks, clks, max_clks * sizeof(sci_clk));
> -			if (max_clks)
> +			if (!tmp_clks)
> +				return -ENOMEM;
> +			if (max_clks) {
> +				memcpy(tmp_clks, clks,
> +				       max_clks * sizeof(sci_clk));
>   				devm_kfree(dev, clks);
> +			}
>   			max_clks += 64;
>   			clks = tmp_clks;
>   		}

