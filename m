Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798009276;
	b=JW/I2PPtwM1yBnz/J77A2tPbbxx87pXumdhxSWOR2lpd3ZZ3YG+KA2QXNFGgvDsPMj+6
	 u/OTe7hFjJyNH1hqGgVcJGxEeY/FxQYiNy5d7QmGuloZjl3z5lWCWu7c5Vn9ItFndDcLm
	 2PNVTIRDS7ftsqIYWhDEvYodrtDonQfqEIZC8uoT8boSoan88vY4pZrkyJsDESX7gs25q
	 PpMp6yDIrFclD7m9e139wRIjupRxIGonFbCa0r4zjfuWlY3vpaRiclgG5we30pfad5DaE
	 16GtmuRF5hL8/llip+ZHrji+IQRw6yhSd+lyPFUEDTAtMkTJhGISRwVu4RlCPmxKbqA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798009276;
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
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Chdhe2x6ISeXNYtZrKBl5KFAy6aywWmELiWsA1cmv0U=;
	b=3itrbrUgSPyAGQfhcQNud1UWKoEJTjA9iqZ3cJ/f9nGzdJInTw+CRABfCfV50Qr4VsQK
	 sMM/r4qJqC7YeIjXeTwGBiUwZuBkgf9iocLck0tZUkaKKUPdR3gZQdPTwF2v5nfwVlAv9
	 R7VmfQM4KosVhhhrWM48AOxEeHB1tlZOE+Hn1Tlq33M88XAFDzHXzT0IHLrDNEfqL8jhT
	 Q2YQAG1MuafADErIMrIH0WABssAi8reo9fZAoNYr1P5Ya6i+swWCVWQEmXrbt3xSPxxUb
	 rEtTyCPCT8xppIH3GsiFl7yzFURkL6VpEsaRkKUU1Mr+i/5YAwgya0kcqvu39n/eQ1A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ti.com;
	spf=pass smtp.mailfrom=ti.com;
	dkim=pass header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=NCLGPv7Z;
	dkim=pass header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b="qhnP/+CC";
	arc=pass header.oldest-pass=0 smtp.remote-ip=148.163.150.75
Received: from mx0a-0002e601.pphosted.com (mx0a-0002e601.pphosted.com [148.163.150.75])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF5F8606A689;
	Wed, 23 Dec 2026 07:01:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF5F8606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ti.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ti.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ti.com header.i=@ti.com header.a=rsa-sha256 header.s=proofpoint-05-2026 header.b=NCLGPv7Z;
	dkim=pass (1024-bit key) header.d=ticloud.onmicrosoft.com header.i=@ticloud.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-ticloud-onmicrosoft-com header.b=qhnP/+CC
Received: from pps.filterd (m0384305.ppops.net [127.0.0.1])
	by m0384305.ppops.net (8.18.1.11/8.18.1.11) with ESMTP id 6BN41fpx3273717;
	Wed, 23 Dec 2026 01:01:13 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ti.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	proofpoint-05-2026; bh=Chdhe2x6ISeXNYtZrKBl5KFAy6aywWmELiWsA1cmv
	0U=; b=NCLGPv7ZM5adFi7IgfoSag6Jdcb/4FoF+b35ckTCDMbwZALbPv5DcuWNI
	/ltfRz2WyBdQEnWG/aCi9BH5So8okZt3XNZBR0T9nQGYWRgkY1U0gx3jeQrN156b
	At4KO1izw4JmD5Mcjx85cjqJMZR6I2D1uIvSNXobhdC1avIJ28g5z4R9WU1LzBgx
	rNCvWxG5R+DjFqTF1bEarE+03TGLEjbj+BnZRLOEv6WLOSF5vRC+kt8EwncmVur1
	rf4YQ6GBl2mY7ZFSu5m/9GG4NM0Vd58GImL0tpjR+GC9eCAGQF/tU1iNrcETdVLF
	/Gqxqah3wki2GvtqpY/t1ZdHKbfmA==
Received: from ch5pr02cu005.outbound.protection.outlook.com (mail-northcentralusazon11012061.outbound.protection.outlook.com [40.107.200.61])
	by m0384305.ppops.net (PPS) with ESMTPS id 4jr1yu24fe-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 23 Dec 2026 01:01:12 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=i1A7zDb7Bpc0tQ6n+P0Qnuw0Xogri1lBa312C24qBQHcy89LGlhyShETzKTo7S4LHW6aQ/Fe2rmcQjMz7MKqqayT9qwV8KEacRUwZj5WlQH7mtes9qaY49ZGKXC6pYEHh6VbO8HxY3edyvfxt+YgNNWqFlSQepZHpOYpv3ChSrAGWWtcZoAXqoZVknfo8E6OU1VnUUpbqnf/zO2TAgXKXW7hRQ2wizdqgaVG9o9VgulPy/jgaDueG2KxAENdlU/Rh32TtBWdItvlaxjNRpbapeEXjJzNzRIAe/p+MpH6tqNDlFio6fVu/NkmBZ33UTvlUvg+UHnX4d1JLnxZd3NemA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Chdhe2x6ISeXNYtZrKBl5KFAy6aywWmELiWsA1cmv0U=;
 b=Tz4so5s33vdyC0sf4zpRU8zlXLVYir2UfFUXmZGctWCNYUUnPRdkfsq59pROGmUmKf5F28fFeoXq81cwQcAPiEvHmggMHVknpzwX+Xp+Zfddwif4pt6y2Osc72sZwwQM9SFKGmYs/bQxA3E1cpHJd6YTUZt+NWuXyHOo9N5Bb9AZt/mz+afdv3qF4k28mZgBibVQeoGsg4QwE2ByAigKjTU6AQz6ioZU0sLaMxjrvCSL45MVPhWLqDXvICBEUfgHpfttcSWt/0wXM/k6RvhxtHvU1Lfklo6K4GkvFLHgOwU/eBet5egdMxeZDP4j1/aeNQCOFPXDySSasT/jRY9ioQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 198.47.23.194) smtp.rcpttodomain=vger.kernel.org smtp.mailfrom=ti.com;
 dmarc=pass (p=quarantine sp=none pct=100) action=none header.from=ti.com;
 dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ticloud.onmicrosoft.com; s=selector1-ticloud-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Chdhe2x6ISeXNYtZrKBl5KFAy6aywWmELiWsA1cmv0U=;
 b=qhnP/+CCxPE19lnNVtqHF2g1yjpopkiyWOa4AxVwAN7rFUScCCVK0OZZDCvTAj1gQRU5jdQutMchlQMNF0hLhXqb4vLwWxZ/WGKFpjnytJ2aDUdmgLyZQvBWGHl+7HcIn9pu3gnR+K+tXA18YFuvX4wlIxdETr8O3lVBksdcEDs=
Received: from BLAP220CA0009.NAMP220.PROD.OUTLOOK.COM (2603:10b6:208:32c::14)
 by IA4PR10MB8636.namprd10.prod.outlook.com (2603:10b6:208:568::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.12; Wed, 23 Dec
 2026 07:01:09 +0000
Received: from BN2PEPF0000A990.namprd04.prod.outlook.com
 (2603:10b6:208:32c:cafe::6c) by BLAP220CA0009.outlook.office365.com
 (2603:10b6:208:32c::14) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.11 via Frontend Transport; Wed,
 23 Dec 2026 07:01:09 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=pass (sender IP
 is 198.47.23.194) smtp.mailfrom=ti.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=ti.com;
Received-SPF: Pass (protection.outlook.com: domain of ti.com designates
 198.47.23.194 as permitted sender) receiver=protection.outlook.com;
 client-ip=198.47.23.194; helo=lewvzet200.ext.ti.com; pr=C
Received: from lewvzet200.ext.ti.com (198.47.23.194) by
 BN2PEPF0000A990.mail.protection.outlook.com (10.167.248.137) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.13 via Frontend Transport; Wed, 23 Dec 2026 07:01:09 +0000
Received: from DLEE212.ent.ti.com (157.170.170.114) by lewvzet200.ext.ti.com
 (10.4.14.103) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 23 Dec
 2026 01:00:48 -0600
Received: from DLEE203.ent.ti.com (157.170.170.78) by DLEE212.ent.ti.com
 (157.170.170.114) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45; Wed, 23 Dec
 2026 01:00:48 -0600
Received: from lelvem-mr05.itg.ti.com (10.180.75.9) by DLEE203.ent.ti.com
 (157.170.170.78) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.45 via Frontend
 Transport; Wed, 23 Dec 2026 01:00:48 -0600
Received: from [10.24.51.219] (abhilash-hp.dhcp.ti.com [10.24.51.219])
	by lelvem-mr05.itg.ti.com (8.18.1/8.18.1) with ESMTP id 6BN70jtb1436659;
	Wed, 23 Dec 2026 01:00:46 -0600
Message-ID: <cbe0c7ba-d2d0-4504-bded-34af5235d57a@ti.com>
Date: Wed, 23 Dec 2026 12:30:45 +0530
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
Subject: Re: [PATCH] media: ti: vpe: fix runtime PM usage count leak in
 vip_probe()
To: Yige Jiang <yigejiang86@gmail.com>
CC: Mauro Carvalho Chehab <mchehab@kernel.org>, <linux-media@vger.kernel.org>,
        Xuanzhe Yu <xuanzheyu6@gmail.com>, <stable@vger.kernel.org>
References: <20261208051059.18446-1-yigejiang86@gmail.com>
Content-Language: en-US
From: Yemike Abhilash Chandra <y-abhilashchandra@ti.com>
In-Reply-To: <20261208051059.18446-1-yigejiang86@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN2PEPF0000A990:EE_|IA4PR10MB8636:EE_
X-MS-Office365-Filtering-Correlation-Id: 5622f4d1-154e-42f6-d193-08df60c2859d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|23010399003|1800799024|82310400026|376014|56012099006|5023799004|18002099003|22082099003|261102123227099003|261028144727099003|261022075727099003|261009223027099003|261022105027099003|261026140227099003|261021121427099003|10067099003|261021123027099003;
X-Microsoft-Antispam-Message-Info:
	jR1kPnndIvCFpM69LABasz92lL25GzyNRB1TfLR/PgrK0tp92GKmObz5zfQvNxLLNohqfOXo7ant55AygfslAj35ggZZ8kc0VWWejI4I0vJF+2r7ygMPpQqkNQO+O01RPx3rCI7xeHr7GbFrbtoTceh/Z0IHB/rUZQvk4f/PcqcpSwv7mEN9z6gjvlj2MhMibCXo75gIedsQr26NNEI3Piae9oxiIhr/GpYtJcSPWdiQ4x8/J0BBpAl9eKl+NVrab6OezMhKwDwD+PPb/Ytkz3RXT/s/X5sG1LDFWjvSTNNjs5r9vMOkJ+67bCPJRXiTL63fLsNamK19QcybLwXLr1xaIVTaWLLPIre4VA++B2AqX2dwFGY90xnUzdHmgWJT8I0SwAhUffvsj0oZCm289b4V3Zhd+MaNw76nBiDZ9tWgJ2WQ/l00RtGrsWSd2dpIhgTJHM77z/72ulzZ176E8gZ7BBIFdi4crxwv97WkD38pqealQuovOPm40hNGpZH9UujgyiiIriAce1OLr5VIvkXe51HlRJ9uLDudWBYqz9lrfNG1IZM/wAnbkiKvcON3dEugAl9KeziNX8GZGMCF8d1JIIa4wy1dHeQxLI5jtRE9+qTFVuuqtCJckQwMuwLRY5qhkCcuZfxca3r//zR98DXIaEAwWWxFkp19NdpSxfqIIOKNC+y42K19ezDI0cjxsFetpiAvh6fhttUkx9h2ww==
X-Forefront-Antispam-Report:
	CIP:198.47.23.194;CTRY:US;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:lewvzet200.ext.ti.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(23010399003)(1800799024)(82310400026)(376014)(56012099006)(5023799004)(18002099003)(22082099003)(261102123227099003)(261028144727099003)(261022075727099003)(261009223027099003)(261022105027099003)(261026140227099003)(261021121427099003)(10067099003)(261021123027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	mB74zLFa5KD63ZzXJLuhMHTsiR/rislCeWgn9vVZ7CtR1hHTaioUUO2WAAzVd4mKMfgzJYBmXWb/MJz8Kq9kPYr4do7NO4saFY21d9uE23vZX5MUD7QETXAo787Us/FvOe3bqQtcy1LXirjgBNF/eMTLiYx/fNa03z2BxTT2z92387EE6gv/raoDjDdXl+a9i3wuPTLAGPK8uiLSfsEDJy/jVWeoMqiGpYeP+Akvehse9jEUz5QeR62jE2Giqbrrw8oJNFxjRPIqYIAmNUTERz93VvOdg2jWZw7WGbL0YF1pEbOHCL5G+6nfbuV/flZ3RzjdtNnGJoWvSqZVe564Wc/gTUMcf2GgwpZznTPVewnB2BKPD1NoUjITB/wrnP4MwHhAi4kqlzWokPspg25HLAspkvIv1uWO8Rq+w8sjdXWtPTbthb4Wcm3wgbmf32rf
X-Exchange-RoutingPolicyChecked:
	CyT5hwS42aaENXBIiGlWXB2vGpWexVQEveEvkR6OtqAUJYUJGi4OBSrRyrD3x83A9K40Nxar28DUGwmhhy01Lq4iuQaVptolzFhy3ChaspddWBt/ltIKF8i2R8fmZr66NIUukezbuugorUXrVD4pBKJ+J1GXx1Tf/3wnQJ/6EA07IPpOm8QDvgFjN1W7Mq6QWtVjeIT8YvOvvrQROid4P2iqf87YnZxOc8qUsmccCMg0HdXRkV8Np7b24BqB0+UjGIs9gcssw+b/jy7vIT7h8RGVY3U+KAQlqtWfvcvZCIU9XT8nBoDUmLnUWlkYHRdGwtKUbG119a//Fba/A8CIGQ==
X-OriginatorOrg: ti.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 07:01:09.0312
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 5622f4d1-154e-42f6-d193-08df60c2859d
X-MS-Exchange-CrossTenant-Id: e5b49634-450b-4709-8abb-1e2b19b982b7
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=e5b49634-450b-4709-8abb-1e2b19b982b7;Ip=[198.47.23.194];Helo=[lewvzet200.ext.ti.com]
X-MS-Exchange-CrossTenant-AuthSource:
	BN2PEPF0000A990.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA4PR10MB8636
X-Authority-Analysis: v=2.4 cv=RZQFmFtv c=1 sm=1 tr=0 ts=6b2b71b8 cx=c_pps
 a=1c0oZQ8MA7sDNsoFSDv1iA==:117 a=WotqVVQAdb04rnGuttW3Kw==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s63m1ICgrNkA:10 a=AlMIdn_sM9wA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=Z8NIEmU8O1QQgoT56wFK:22 a=taLDd7a_hP9WKsMzeGRc:22 a=VwQbUJbxAAAA:8
 a=pGLkceISAAAA:8 a=59sjTh4fq7c-u2jdZ3AA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAyNSBTYWx0ZWRfX9EPq0xXBrRmA
 YBtoqCJOmwcWBkk2o0IE3FWSHc36L6Dzzmzqj81rnpVko5ySiUdv36pQ92CPGU24dYBWnNJH0uE
 tnuZ+/pOA73Hn1kj18QtcnZZDxZv/ks=
X-Proofpoint-GUID: c5et_MfzL1ieiS48Ba9qiKJ-qrNYXUqo
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAyNSBTYWx0ZWRfX45DXjSCOs72J
 V4O34WAbtteqXrVljQrd48H9vOb24pnpzD1pEizyc2GQfhV6fedAut+GTUiQyGLe6o3nN9EFK8+
 ZUKGPPYL4H1IaAspUveXzNLmwy85/1Sg4KRU/N+X+gQV0Q7eXYFwGeOl49lWQhIau+cJOnAuP+1
 6uXJBa/1R0rjmSQNnaDYN/CFiqZB0OO2+SAK1/GutiDF6X6rYwtibwztRz0dV/fRofEM+TG8mWd
 vKPAnAZgs0qQrB+9yKaZumis6AkjmWo8HlwFWrlbNHxDTxP1Gdw9yB4kqXb4RWd7oVMkoNQBU9t
 f9/tBk2CZHo8qWPp3s89uaSxyfHkBykQ1G41/DXla720Y4E6abY7QzAvqtg+mSekhwi2DfrJxsT
 Qd0YzRjHEKJWZsDOAn2whE0Pu9jriz3jDIuQtJacRd6ZzmHyuqPayC9nNGDN8P6pMx1CAssnNQI
 0fRwiUTjmOzZGTV4vag==
X-Proofpoint-ORIG-GUID: c5et_MfzL1ieiS48Ba9qiKJ-qrNYXUqo
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_02,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 spamscore=0 bulkscore=0 priorityscore=1501 lowpriorityscore=0
 impostorscore=0 phishscore=0 suspectscore=0 clxscore=1011 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230025

Hi Yige,

On 08/12/26 10:40, Yige Jiang wrote:
> pm_runtime_get_sync() raises the device's usage count even when the
> resume fails. On that failure vip_probe() jumps to err_runtime_disable,
> which skips the pm_runtime_put_sync() under err_runtime_put, so the
> usage count stays raised after the failed probe and the device can no
> longer be runtime suspended if the driver is bound again later.
> 
> Use pm_runtime_resume_and_get(), which drops the usage count itself when
> the resume fails.
> 
> This was found by an LLM-assisted static analysis tool under
> development. It was not reproduced, as no DRA7 hardware was available;
> the change was only compile-tested.
> 

These details should go below the tearline and not as part of the
commit message. Please fix your get_maintainer as well.

Thanks and Regards,
Yemike Abhilash Chandra

> Fixes: fc2873aa4a21 ("media: ti: vpe: Add the VIP driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
> ---
> 
> Notes:
>     How this was made: the bug was found by an LLM-assisted static analysis
>     tool under development; the patch and changelog were drafted with an AI
>     coding assistant, and I have reviewed them.
>     
>     Testing: compile-tested on arm64 against v7.4-rc6 (292ac9b693fa) with
>     W=1, no new warnings. Not run on hardware.
> 
>  drivers/media/platform/ti/vpe/vip.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/media/platform/ti/vpe/vip.c b/drivers/media/platform/ti/vpe/vip.c
> index 9f71cf0ffa6a..a5fa27ed8cb2 100644
> --- a/drivers/media/platform/ti/vpe/vip.c
> +++ b/drivers/media/platform/ti/vpe/vip.c
> @@ -3587,7 +3587,7 @@ static int vip_probe(struct platform_device *pdev)
>  
>  	pm_runtime_enable(&pdev->dev);
>  
> -	ret = pm_runtime_get_sync(&pdev->dev);
> +	ret = pm_runtime_resume_and_get(&pdev->dev);
>  	if (ret < 0)
>  		goto err_runtime_disable;
>  
> 
> base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364

