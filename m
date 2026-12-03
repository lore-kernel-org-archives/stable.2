Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796338733;
	b=O4fc0ltprmGdZqY4gchhdnPDrd6PeI6RpPc9hjOgZpVx7EU0hw7M1wZadI2+ukDgSg8+
	 Ijc85WPYa2E00WokfkWOFw3VcSDEu68yjwoOwEnDmmXRE7eXBxpR7evXNOKQ9k42upe0T
	 gpejAUblt2o1moHmVEMYlumdhhUNfYc5K4VVvcZ8t0hM7VOMCwzNoLWkKBvA/PJ/H/Lp/
	 o03zI0XPw8z2g72vO4FA3BAeIZasfMOXvrgc1ObFizfjfT9wNrhjGePc7laR7idYDgOqQ
	 r1fxT/Mv3q4pyPVZpBQtTMaMZECLEk3z16uTEV+TQygFF9pRWjgG9PzWdq6qUKxA9Vw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796338733;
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
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=QwiGlKoXE9N9oXIiMZYLkmTzf2qPGO3+7eLdzfzO/eQ=;
	b=Fa2Rnc8G594SbFkAqtVOPG8bWQN8P0irdg5isXtyazoct0H366S82XF3SrpIDlGTpmVB
	 ut6IWoIaSRxV3obkmxpZtPPCQkYSLqbHQio67rVOjvisAfcDLrnz5k4ukLWG9LEniTIdm
	 QSu4dpMSXiHET3/dWT4/UmyVgf3hx7KJMpKUsmt4LRcOS2WWpoyuGTWtnLxh8IZ37o3tf
	 90HG5WOR6H687m60Cyvryw969+Wo0NLCzLPNefZhi4WFRO20hZ1YyF/+9iKMp/d7fFE1H
	 7IrZTOF6Wb0cXGr0WanD00SOrdrOuTFCa688bAyWnBEPKuYdlf4FOwoK53N8ypCbmQA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=CceiAhcq;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=SQbEjM0j;
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com [148.163.150.75])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C164B606A322;
	Thu,  3 Dec 2026 22:58:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C164B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=CceiAhcq;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=SQbEjM0j
Received: from pps.filterd (m0384305.ppops.net [127.0.0.1])
	by m0384305.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6B3LOvtQ2197079;
	Thu, 3 Dec 2026 16:58:37 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=QwiGlKoXE9N9oXIiMZYLkmTzf2qPGO3+7eLdzfzO/
	eQ=; b=CceiAhcqr+8mjBIPo1B9O5p2S7ox+cLu/FV6GzKNvLLdxsu5rWyCgPBZ0
	bpC+5hqsSMqRCK7xNEdoZWz69QF9mhKv/7lNSFhZ9OxHYQauQLxY5v/00jom/YNz
	OucxPEMzk0PQKdqBAUE/j1TIknRHUAFKAa+PNzozoOM4E2bi0y/VvtAXS7kUjsh2
	fWMZavVPPpZEtg+cUSXMr2YyFApti80W1rUPsqeglChzACgQFpLToMvfk6LtWb/D
	2hHuvVljFJsACazzEEegvtksayUU11bnCHRfyNLLp94jvYfx8/QjvdwQ9m8lyLoZ
	dBQBh1s1a3Z2ZdRfKy4Zk1tusi0Rw==
Received: from bl2pr02cu003.outbound.protection.outlook.com (mail-eastusazon11011034.outbound.protection.outlook.com [52.101.52.34])
	by m0384305.ppops.net (PPS) with ESMTPS id 4jbg47rbgv-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 16:58:36 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=rTtCrjhHNJpNeWtdzGVKOfa46LN6uHQc1ijYc1hrBxYDJwvje53TzEWX1rbrYcPc/rY2w0C1ChMzXp7ClWVkL6edQbb6HZO9S5siKrYP4aqNYwS1qVkiTVP2n3LCeIqa2R86a5/h8yoALZ027vxxjgTbBLrAZqy0ys2W7Be0NIKVE5OLv6S4NeTPURly0FAetfHlkH2BXlMyJP5/fpEcCMacpWYFqgxEQp5iu4Ywc0EUIHyaFXjXBiCl8ufyXIuR9q2iN1TppYTDOJVoFFkJFMr7byUHQixhFMFG3eqTzOYhdRDXWQuL1/pBVITcGMXp1lCDzT5ZwHwM6lopXL/MWw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=QwiGlKoXE9N9oXIiMZYLkmTzf2qPGO3+7eLdzfzO/eQ=;
 b=chKAUO6E5ZYTimoYI39ZbBf6WZfx+TXG//t06Hp9Q3iAYcmIGTHIq7+ok/dCsJQQHCJ90UchURJvPlH/tJCFA+mgD6+0hJqgJ1VrQx+1uxqNvF/aTKu0kXoP1bVM32w40IzAKYx3na7k0C3H6eonMW++CHiZLbxnlhca76zBsHr1yC1QlmTrW/1/cUaKE2+pFc8VdcuMuBUvb+SWxsrliwO13b2cR4BgahxnSvyzP/qGHhWW+4mVQrk4jf3jjQZTuWTSEOuyCCIcqjoNhpwgDBHeW6Ir2fM1yf7B+LFhk/N5ch29GK3crEJfwzZMFciwvUqfRHkziCZiopVZF79IXQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.21.194) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=QwiGlKoXE9N9oXIiMZYLkmTzf2qPGO3+7eLdzfzO/eQ=;
 b=SQbEjM0j3NtCr01ougHjtpU4qm5OWdUmyvu8bBMPasi76G3Lk2CVQMYz9+tow+OMeIlnfZASwt2jNA5cVmX7064cNBh7Il+dtGG2lITdKcyRRJXar2y4mQD6P8s+RM46ug8vu8PWqn2ar3SrnXWQMZ4QfcHinYNAo3dhASK2Meg=
Received: from MW4PR04CA0249.namprd04.prod.outlook.com (2603:10b6:303:88::14)
 by CH3PR10MB7308.namprd10.prod.outlook.com (2603:10b6:610:131::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Thu, 3 Dec
 2026 22:58:33 +0000
Received: from MWH0EPF000C618F.namprd02.prod.outlook.com
 (2603:10b6:303:88:cafe::a3) by MW4PR04CA0249.outlook.office365.com
 (2603:10b6:303:88::14) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.12 via Frontend Transport; Thu, 3
 Dec 2026 22:58:33 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.21.194) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.21.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.21.194; helo=flwvzet200.ext.ti.com; pr=C
Received: from flwvzet200.ext.ti.com (198.47.21.194) by
 MWH0EPF000C618F.mail.protection.outlook.com (10.167.249.103) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Thu, 3 Dec 2026 22:58:31 +0000
Received: from DFLE20.ent.ti.com (10.64.6.57) by flwvzet200.ext.ti.com
 (10.248.192.31) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Thu, 3 Dec
 2026 16:57:34 -0600
Received: from DFLE213.ent.ti.com (10.64.6.71) by DFLE20.ent.ti.com
 (10.64.6.57) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Thu, 3 Dec
 2026 16:57:34 -0600
Received: from lelvem-mr06.itg.ti.com (10.180.75.8) by DFLE213.ent.ti.com
 (10.64.6.71) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Thu, 3 Dec 2026 16:57:34 -0600
Received: from [10.249.32.128] ([10.249.32.128])
	by lelvem-mr06.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6B3MvXfG3524198;
	Thu, 3 Dec 2026 16:57:33 -0600
Message-ID: <bd4af234-b747-4b10-8cb8-616408d88024@ti.com>
Date: Thu, 3 Dec 2026 16:57:33 -0600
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
To: Jerome Brunet <jbrunet@baylibre.com>
CC: Lee Jones <lee@kernel.org>, Nishanth Menon <nm@ti.com>,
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
        <linux-clk@vger.kernel.org>, <stable@vger.kernel.org>
References: <20261127192620.3443537-1-lee@kernel.org>
 <20261127192620.3443537-10-lee@kernel.org>
 <9cbfc4d1-e24f-435e-900d-42909e423665@ti.com>
 <179632227333.3916230.7698020620975219390.b4-reply@b4>
Content-Language: en-US
From: Andrew Davis <afd@ti.com>
In-Reply-To: <179632227333.3916230.7698020620975219390.b4-reply@b4>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: 7bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MWH0EPF000C618F:EE_|CH3PR10MB7308:EE_
X-MS-Office365-Filtering-Correlation-Id: de69f442-d91e-4f94-cec7-08df5190f397
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|36860700016|7416014|376014|82310400026|18002099003|22082099003|10067099003|56012099006|261026135527099003|261022105027099003|261021121427099003|261028144727099003|261102123227099003|261021123027099003|261022115727099003|261026140227099003|261021133027099003|261021135927099003|261026121527099003|261021130227099003|261026130827099003|261022113327099003|261022075727099003|261009223027099003|5023799004|4143699003|6133799003|13003099007;
X-Microsoft-Antispam-Message-Info:
	XOrxBMAzazWi+z7BStRNxwThUureIsm11xepPHEOXa7xOxfuq5lPZ56pz0LVSAelbRnnM3s9+CEJbVbG4Ov3R7r6bIe1qAv7MqGz5bD+xAtdnJYfsF19LGEayZJLKH+Ncly9O4nBjRsEvYvaM8DcZJtGGAFSQUw93fDYkhT3/RGC1gx9QH5KQFl5+f3jpmDOuts5G5IFZoorw4G/FWnphHFb5ncp9qnpR9rGI8GRt7/Q1dfmevdQ61fC4W9kBqinUMPQLzeOywZBfdSKmGfNA81rIuiMjKZYLcwmKbUdFpl9HZfqZ8mhfP3cmF4h/Hw5OleOKWkv8xbAODCbaA8d1xr1TsVYSaoXR2ANF3+WW8d2Cwd1MK5qMM0X7eVchxUtD0gHaZ4M9ycEmzjaBco7e2mKf/83LWz6xQnjwbSrDvpvvBEXT1IMRA9O4p9aRf/4/IODmJBqNrHora7Zo5goDPveI8MrTMLyhxRKad2bmfK2LPWzfMlyZINR8NHbXEAgwZxC7txmU90uWoaO8GoiZWuGFICuVJ7axO7X7LVe8W7ftnJY/7dvJDTAuWFeCkwzOdhx8q9yliI1OYkvxzI7s1vBGgAHsDf1e78CArSy8Wclpk5EIvWkWB0h/nRVTlzJlXr0Lc3FevZA7grilVZgXw==
X-Forefront-Antispam-Report:
	CIP:198.47.21.194;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:flwvzet200.ext.ti.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(36860700016)(7416014)(376014)(82310400026)(18002099003)(22082099003)(10067099003)(56012099006)(261026135527099003)(261022105027099003)(261021121427099003)(261028144727099003)(261102123227099003)(261021123027099003)(261022115727099003)(261026140227099003)(261021133027099003)(261021135927099003)(261026121527099003)(261021130227099003)(261026130827099003)(261022113327099003)(261022075727099003)(261009223027099003)(5023799004)(4143699003)(6133799003)(13003099007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	jTpSsybaRXuH2M2dXlv0EM9yf2bhw47BaTORxYK2kEKtVA3La9akOe8OXZJ8OxR4UU+8jy4PJ7v3kKSEhEsF3SVvqGMzPtEAs7LAOlV1sDevzVu8/YJh5pBzhEpQseZDIlwDyV/5hsNzgXgRoMevsT2iel9hVY9Iat50kUzCoSO4m8fHK/EYx5i0IavsOQ9a8Vk4NUHAe/QlaZBSJNdbdsH8xjyBsX6DTtAKD4L4uD2vmzg2PmHkcbPiY9gQUflTmfux+fZAsfUTt9uD5WcwsyhJQRwdiY7445tlrdTGkiRZB16MEnnrY6WZSWIA43QHcbYspWX3WQSvjJgCpmcod6ZUAERj0YZP9o/vTJtruI5Jdg3BbGafQ81mQq3MMSU3OhPFjPDHhCOvmJku31DFiEL+51NcTPIa9VFsqFKV2+FSjUB6Ve13gmZZ8Nzwv8aR
X-Exchange-RoutingPolicyChecked:
	n48J0pN7V2DxknttcoMnRTVL/EM5NMSFhq+CAevGUE9TEsIHvwQJac3kv1mDM9199loLewUrl6Z7vFtL+5OwiJHrnEvORFaMtaYF/fqDSQ3aBF0Vhxz1oEl6owIUQTGzkuS9pKi/j5SdAArIWQPQEhkPtl8UVC35I/qXDRT83uDT5N3M0vlLcFRXjoGJ2FwpxRxsW5Tkn4SMHbTKEAhZ+0nkpJa1f6qP6CBFvCkgPWNOl9OMTZFc3VVU83AJm8743RH68xlPHGrci1shy0j7XOBrGnob077usRA/jOFX49V8t7J+OBF8KuNy+9IEt5mECh95lOaQ2/HaUke/pCVTgQ==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 22:58:31.2553
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: de69f442-d91e-4f94-cec7-08df5190f397
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.21.194];Helo=[flwvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	MWH0EPF000C618F.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR10MB7308
X-Authority-Analysis: v=2.4 cv=FNKOVOos c=1 sm=1 tr=0 ts=6b11f41d cx=c_pps
 a=8o+REoaIO3XrXU6fRoneHA==:117 a=iwqwCZQqcuTv3JOpYdM7/Q==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22 a=Z8NIEmU8O1QQgoT56wFK:22
 a=taLDd7a_hP9WKsMzeGRc:22 a=c92rfblmAAAA:8 a=VwQbUJbxAAAA:8 a=sozttTNsAAAA:8
 a=JwvsbLBV7wTpttK7_RUA:9 a=QEXdDO2ut3YA:10 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-ORIG-GUID: SFSpOd9HzEd-Kq_YSSeB6InVFho906Qy
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA5MSBTYWx0ZWRfX+gRLg18nhu6j
 vlQA+lwRpHHDY899205XhMm1Q03LxBpilHcmljIq2OSsa0EFVgI0s4gmN+LeDfrr9M7VFZzkrL3
 7splXBfCKqythWsFOyGbdcQvGBq3G6ZmsRJPubW+4RacAhGOUZ43HDoeuv8lWp0Irr6j6gYUT3J
 uAjIxZ7zZSVYZSBwnLbB8cwip3zyaXO4jhzAfZEJzkLsoXg2zDq8zCYuxsxsH94mzNWcgu4rT96
 +0PIlLbcw1OMbtlXJ3CEKoJAcn2579XFz3h3I+C/Lz7tJYxB7Lf27dJhlXaa9vhzLUmhDPtyXi1
 89968V2ZqnIJ4NHyvRPutkTwolI6dWVvxjF3Ps2BhnRgwGFCuNa7GNWaGur/geX6BBz9zhvqdjz
 Lj2j/f4WKt98uVSZRU/KW/3ZePTYqIjBP8rxchPibP3+WqLucQH+ASqaQm1m9qg1nwNwGgo8pkY
 H+rvH7KAn24C659pZBg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA5MSBTYWx0ZWRfX4+EtNQEtSngy
 YEIlYyjRXN7aZJdV2b95KGI8c45gCrd7SBPcgl1Ao2C6Zm3S4ux657zKFXbbEn/0ZvZEf8cNl31
 4B/epxGHdQ8I72c139Iec4cmPOo8M+g=
X-Proofpoint-GUID: SFSpOd9HzEd-Kq_YSSeB6InVFho906Qy
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_05,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 bulkscore=0 adultscore=0 phishscore=0
 clxscore=1011 spamscore=0 malwarescore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612010000 definitions=main-2612030091

On 12/3/26 12:24 PM, Jerome Brunet wrote:
> On 2026-12-03 10:21 -0600, Andrew Davis wrote:
>> On 11/27/26 1:25 PM, Lee Jones wrote:
>>> ti_sci_scan_clocks_from_fw() calls devm_kmalloc_objs() without checking
>>> for NULL before passing tmp_clks into memcpy(), and invokes memcpy()
>>> with a NULL source pointer on the initial iteration when max_clks is
>>> zero.
>>>
>>> Return -ENOMEM if devm_kmalloc_objs() fails, and only copy and free the
>>> previous array when max_clks is non-zero.
>>>
>>> Fixes: 3c13933c6033 ("clk: keystone: sci-clk: add support for dynamically probing clocks")
>>> Closes: https://sashiko.dev/#/bug/linux-4e2ecf16-17f1-4188-880c-c714a1bf588c
>>> Cc: stable@vger.kernel.org
>>> Signed-off-by: Lee Jones <lee@kernel.org>
>>> ---
>>
>> LGTM,
>>
>> Acked-by: Andrew Davis <afd@ti.com>
>>
>> Side note though, this function `ti_sci_scan_clocks_from_fw()` is an unused
>> legacy function that was kept around for possible debugging. Now that AI
>> is finding bugs in it and causing churn, might be time to just delete the
>> whole function..
> 
> Please submit this change. This is something we can't figure out without your
> help. Thanks
> 

Sure thing, done: https://lore.kernel.org/all/20261203224910.861331-1-afd@ti.com/

Andrew
