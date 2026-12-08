Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.149.25
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796724972;
	b=EsKmF7CATTGlRLRH0Cgd+YRUpRtJEGag7SJIqLrFqR8QDVmiqSjLy7nRoRcMjnDcp4L/
	 fJPJiluDwNPINCOQdaPEw2i7lI5EM9kJIFpxyicVMObWvEq7OTgLFUxlI0Y7LYuEyHvX+
	 Mo2gQ5FKdQ6wdRbQk8F1L1M4WXOKkd8sxQJ32wj5Gw2wciHZHiBln+fPjaI2hkCvRNo12
	 H43nniSYsOXEPeMjDjnAy+JLw0ofiHg43nDvVkp45Oac+zgWSq9Yv4VOEGO4hEtIPABbI
	 zJOS/IM7ECUqvVDGesHMarFX3sFayXDVn7W4VnZ/DFLD/LEWPKIkJnNh8Rx1woYAIJg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796724972;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 Received:Received:X-MS-Exchange-Authentication-Results:Received-SPF:
	 Received:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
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
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Reason;
	bh=HVPUvsdY5N9E4BM3qgD8kwOktZW8k7jUfKKL+eRQhbo=;
	b=IFww3zypLP6A55egKwBDtBAkeQSXAAJhMDG2i75TCL89iedtVMsThwH1bbeE8A0iO+Lj
	 J/4+VvvFrXmWds1z++ylFpdEUNzrXJ58VxR5F5kAZJu8BHfjGeRc28fqgEqLA6pG/x+xt
	 2dnh8Ox3S200bFZ8xOT31kSsiSymkxAu1oei5VDSGYsKLWHeBXJPrSnUZTWzUFC+91uJm
	 Wsc8szj+W7Bff3sFfkOH1xms6KfHYlzreMYXTBJL7uBpJcH7dTOFf3eFWApZah/B/b2/m
	 LvNbooOhI2b/9/4kSdpWwjo5mgFnipzxVVjOsaGhOtexN3LX6mFiayxuKUtxvK3AL0w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=opensource.cirrus.com;
	spf=pass smtp.mailfrom=opensource.cirrus.com;
	dkim=pass header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=GXg8CT2V;
	dkim=pass header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=rR9DmCld;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.149.25
Received: from mx0b-001ae601.pphosted.com (mx0a-001ae601.pphosted.com [67.231.149.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54472606A31D;
	Tue,  8 Dec 2026 10:16:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54472606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=GXg8CT2V;
	dkim=pass (1024-bit key, unprotected) header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=rR9DmCld
Received: from pps.filterd (m0077473.ppops.net [127.0.0.1])
	by mx0a-001ae601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B89hLIE2214752;
	Tue, 8 Dec 2026 04:15:53 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cirrus.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=PODMain02222019; bh=HVPUvsdY5N9E4BM3qg
	D8kwOktZW8k7jUfKKL+eRQhbo=; b=GXg8CT2Vr4HqAVFqXujyBSSswKMsuNVZEC
	pIOrjIqfv5hm9CDdEn8UJtKZ1U+5gZWeiW13UCqWWsdKqLCw+Sq1pLxSlrY4TlGZ
	BHdUlt0JnshAR2P3sYFNxGFuJJKTrl4FrAPfbEoaM9Ebxzwq/TlhkkTeW+EePk2P
	8XX6ib1ldEogqfJRSsBF6LlumQF88COilyL7t3d09j9Rml7MdgfnGwfavS4ISCt9
	zX7gvh77JXvBVEZD1YyNFX4VkLGisKL924ohEgNTTweXPkHrrjHKX/f2YPu3soao
	1JZ9ysQyxrVSIx9HlD+8d5Rk4SmrrPl0e7AmIZIZu+lVUUS55bLw==
Received: from ph7pr06cu001.outbound.protection.outlook.com (mail-westus3azon11020137.outbound.protection.outlook.com [52.101.201.137])
	by mx0a-001ae601.pphosted.com (PPS) with ESMTPS id 4jcgwb3w0d-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 04:15:52 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vuyONSt/izpz3ABBz9NxSRVu3sf4f/wujQTsNU38siV2tuO60MRUt+YAmSTz5VkQOcBCPeM1Eo6l8c50l264wnjGsPTgeeE/y7NNuLUJzsvHGlZAhbkjviVKBXSvr3fBGtH0G4qahQs8hKlB4eSbsRemxlZgtSR//PF2bPx9q669f4STWBthmyK1qHUpojeRayAzJeRCFwJLTPx6+DZhV6e/g4+6baJqKJ8EQREVRn+yRy79qp17zk8eURuvYvJYT1RHDsstq+phmhRcPYrl0LCs5sPfEuIL+tx+BQy9dZXVIlRrS5VPZGWd7u39YjUOjP1R+JCBnro8DdpSDdppPw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=HVPUvsdY5N9E4BM3qgD8kwOktZW8k7jUfKKL+eRQhbo=;
 b=GMj6zdOusmo7esc/49iEOfdRs9Ts8Jf9ng27KWx5CSTbvY/MP5A4WJ7DE5KAstw8oJ/IieBLrF7bFBZ2Yf9Ir03AvVPV15YvA3A4OVh5JVCSUx0csl4GUaKvCRzG4NykOJ7BDDapnH2ggURYkHCKefhIPFPNl+cI4WxlAwcVwN260uS/wQj0jIjSdeLb80XS+CAvhqkfbjj2dDEUKkr7QI0QeGT+FfRoe96X4NestGwE2GfFqTm8/OI2Q9JyvavsIBfwBeUkJtbRA75DIvirUc1ciDoN5D+j2oW+l4Wuz4rys/8yyjVNi9PQP+6iDz+5OLRLxzTtl4Ad85ztQbBdcg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=softfail (sender ip
 is 84.19.233.75) smtp.rcpttodomain=cirrus.com
 smtp.mailfrom=opensource.cirrus.com; dmarc=fail (p=reject sp=reject pct=100)
 action=oreject header.from=opensource.cirrus.com; dkim=none (message not
 signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=cirrus4.onmicrosoft.com; s=selector2-cirrus4-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=HVPUvsdY5N9E4BM3qgD8kwOktZW8k7jUfKKL+eRQhbo=;
 b=rR9DmCldZ5x9DzVvCUXPvX/HG8ETfRoQuBInouWzvyT/IvpFSVd/65SS0Vnm5eQD7fSTssykMtDfORhlzscdMt+EoA/rP8ggGDhxkZ6OP+blJb6OKYG8WZg5UPqp46y3WkYhu76cjS1rVhdM6JEHUI6D43WSfeJNhGq2TYQiKGI=
Received: from SJ0PR05CA0067.namprd05.prod.outlook.com (2603:10b6:a03:332::12)
 by MN2PR19MB4046.namprd19.prod.outlook.com (2603:10b6:208:1e7::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 10:15:46 +0000
Received: from SJ1PEPF00002326.namprd03.prod.outlook.com
 (2603:10b6:a03:332:cafe::1c) by SJ0PR05CA0067.outlook.office365.com
 (2603:10b6:a03:332::12) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.4 via Frontend Transport; Tue, 8
 Dec 2026 10:15:45 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=softfail (sender
 IP is 84.19.233.75) smtp.mailfrom=opensource.cirrus.com; dkim=none (message
 not signed) header.d=none;dmarc=fail action=oreject
 header.from=opensource.cirrus.com;
Received-SPF: SoftFail (protection.outlook.com: domain of transitioning
 opensource.cirrus.com discourages use of 84.19.233.75 as permitted sender)
Received: from edirelay1.ad.cirrus.com (84.19.233.75) by
 SJ1PEPF00002326.mail.protection.outlook.com (10.167.242.89) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Tue, 8 Dec 2026 10:15:45 +0000
Received: from ediswmail9.ad.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by edirelay1.ad.cirrus.com (Postfix) with ESMTPS id 24FF6406543;
	Tue,  8 Dec 2026 10:15:44 +0000 (UTC)
Received: from opensource.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by ediswmail9.ad.cirrus.com (Postfix) with ESMTPSA id 09540820273;
	Tue,  8 Dec 2026 10:15:44 +0000 (UTC)
Date: Tue, 8 Dec 2026 10:15:42 +0000
From: Charles Keepax <ckeepax@opensource.cirrus.com>
To: Yige Jiang <yigejiang86@gmail.com>
Cc: Mark Brown <broonie@kernel.org>,
        Maciej Strozek <mstrozek@opensource.cirrus.com>,
        Liam Girdwood <lgirdwood@gmail.com>,
        Bard Liao <yung-chuan.liao@linux.intel.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
        Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
        linux-sound@vger.kernel.org, patches@opensource.cirrus.com,
        Xuanzhe Yu <xuanzheyu6@gmail.com>, stable@vger.kernel.org
Subject: Re: [PATCH] ASoC: SDCA: keep runtime PM balanced in
 fdl_owner_handler()
Message-ID: <axfYzjJztZ4WWabn@opensource.cirrus.com>
References: <20261208051105.18560-1-yigejiang86@gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261208051105.18560-1-yigejiang86@gmail.com>
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ1PEPF00002326:EE_|MN2PR19MB4046:EE_
X-MS-Office365-Filtering-Correlation-Id: ffcd7485-dd3d-4db3-26e6-08df55143943
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|36860700016|61400799027|23010399003|7416014|376014|82310400026|16102099003|22082099003|18002099003|10067099003|56012099006|261102123227099003|261022075727099003|261021121427099003|261028144727099003|261026140227099003|261026121527099003|261022105027099003|11063799006;
X-Microsoft-Antispam-Message-Info:
	9Fki2sn/5V9PO0gTBCHeV88CIWScz9nstsSXcBau0k/+sK7FzNGnRTLNAs7/nNRFzKayVoIdRQLB+ifA91lHRvQDvvGFEoW55s5dBvEEV/eTEKbyKg0KEqD5X1xOvU8T3dQGu0clIBY7maZyl8zViILpVclb/mXmEw7QRBO+vVNwatl7om1uIi2kFnGaBU8J4H82FDjkagqi2qfYhnJua3FDrgcMapu7IGYx8xKvQedY7AtEBTR3m2fozV/62HE1vKuKePrDaB6D9sbwDtq1CMkYXFlXMOwhnrq2XtlFGfXYIR8vja2M5JmQyuML5Gv25WHpYub8dEG7OFn+O2mjzpNRFPn26G5PLilcWYWthcFNpMimP6sqSzsC3kpVFbyiGuFioXYemgZHqoJnwbW0hRv9BSg7d4SQJ76RTRxtiPmak/+udg2ZY7CBPfQuN09RvjCP1xK3ILuQturQeElW3nFpNj8w+T/v7+bMYahUD50s53UqdFlCWBeabCLoj2kPmBqVpUgufzScXf8/7tmYFzv0RrsR2grPhthx79Pri/biwrSvuSutWoa4VJlMJObbF4C5bGW0otDFgR6aBAulXjdBiDimAa7+rAJ/hf4pr0nUaOUgXteRgctsKaQiFBz4PquWOr0nHPurS5Co2+DNTgrqHzjzdXnrBHXuphcI8U6HCcslWXwFpsJ0lbmB7UMRmWiJKCuCqriS0iZWaoGTfg==
X-Forefront-Antispam-Report:
	CIP:84.19.233.75;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:edirelay1.ad.cirrus.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(36860700016)(61400799027)(23010399003)(7416014)(376014)(82310400026)(16102099003)(22082099003)(18002099003)(10067099003)(56012099006)(261102123227099003)(261022075727099003)(261021121427099003)(261028144727099003)(261026140227099003)(261026121527099003)(261022105027099003)(11063799006);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	gN4EMFuOsiQ70wdPhFogtwW7il20ZDeOoswy6om4AYFvXCEWgYtOCz3kUykAgl1x5WGcvkA1p9XAMWVZzEpWCbj21hAx9mMOfx0NVevH2HW0xRgmZAo9PS6v+OHgCO0shQ6dqLafP5BfT6guP3q8UazvXY66+vEHmHj12vEnvNhqttDgZWCjrJwffb/jwc1s4p3ia2kJK1dupcuUFBP3oNYPdYD11Yb10U3Mo/Nt2FoUuiLRMSnkEZV5Pm/Hf1IPX9j5taM6F2irgg0919JinvLRpvpWojhCsy3PI0pPDuryRZ+xksyvXZfKfYRozaSGhKJRheEUjinoX4Gu5b+/L7MFPksjIY4cWeNgVgYUjp/ofxF9Hc9O75tXWaeym7GL24SsBFhjIxScyyOV48t5gBVN7wRZTB9wjOPhAhVGY+EoG2HbR3eGi3Wconnf6oRU
X-Exchange-RoutingPolicyChecked:
	BCbcWM89k/fAETu3kXZuTVDiXGu9V3xYsTLyRLG37cJd1IGtcSkGMVtd2Gs9OQrSk47oF/HIeeFfB/6ni9i20ZyVEtkCoi8mGiRBIpVspKtgjqrI2d9ElLAje7ciN37jtphVNKfnMY3uvL/PwaeDREKP2dHk8yGcAK2teAVq29Hu5Z74+pcjNSEwh9upgVvsasOTnxHZRy75lRRGuTt6IU9SBp5eU9uHuAaWBVKaVtDO4+hiZ5d8v10hWW1R/sh+Y+nFNMUfV6zYX/vW0ghzypFvKVhxUmRP01ebOFGboETLQY0WhahSOp4cJW/7fAW4lqbYWv1bgI1AOMo2U2GQoQ==
X-OriginatorOrg: opensource.cirrus.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 10:15:45.5033
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: ffcd7485-dd3d-4db3-26e6-08df55143943
X-MS-Exchange-CrossTenant-Id: bec09025-e5bc-40d1-a355-8e955c307de8
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=bec09025-e5bc-40d1-a355-8e955c307de8;Ip=[84.19.233.75];Helo=[edirelay1.ad.cirrus.com]
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TreatMessagesAsInternal-SJ1PEPF00002326.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN2PR19MB4046
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzMyBTYWx0ZWRfX1BDgEHu6qemw
 mzmeubL1gIXOrh6K/gZ3N4eHc8r4ziZ+hSY6cfNRsu51XHEfOxE2Sk66Lsmg5gYln011s3tVne2
 dl5hL5Q/OLZyo+XHw/THXYhKPdqrLHg=
X-Proofpoint-GUID: K68BRlh9sWEi_qTsUxUk1Fz_MLsdUv6A
X-Proofpoint-ORIG-GUID: K68BRlh9sWEi_qTsUxUk1Fz_MLsdUv6A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzMyBTYWx0ZWRfXzX2irwDK34wy
 yUIcm5dpUTm+Nx9d3g8zWir73/nY7C7XuQYDMP7DRG6Qoey9p6d7auDtidmxLFukP1r8FUgs8//
 qMzTP+WVu3GZiKpePcjD2iN4raj18arbBfzQmO0I+qpcH7j1dzDrlt+OmRpnle4tjNYL9D+vsvx
 MamjStZWHVBn8ev1UDIMQiJyhZ2eyTOGluNTjTRJjykJ7BEkriDCa+lYR7lc6U9SU1N6tJn9Jou
 U3TKFZPyOMHNA3VmgGI6ux6Hy/osAUk19xkvPtevNsbR59bcPBkr4n008NllJplPO9r6BPR+/Z1
 hAoaakIgDLPfxD0b5kyxZ/s+Uf5WxNom6vTJm5tXsP2rhzrjHEjmRvVaraNQMm8TCSieHvpj/fz
 gO3yj/VdJjeRH7KT41mU7ZrxmJZkdH35SrQWOa9AqlozUERPwDeJiwVmahJWqrZelHKIaGO9bFc
 MVxZfObWUTU0cdIos/Q==
X-Authority-Analysis: v=2.4 cv=UbTE26SN c=1 sm=1 tr=0 ts=6b17d8d8 cx=c_pps
 a=m7gYBUTXKXNlxA7KPONIMQ==:117 a=h1hSm8JtM9GN1ddwPAif2w==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10 a=RWc_ulEos4gA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=iX4cTi3TZMoOKdANLEfx:22 a=Dj2-6B8FqX4mGL0U3gbX:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=w1d2syhTAAAA:8 a=kPfrQ55cU44loCA2sBUA:9
 a=CjuIK1q_8ugA:10
X-Proofpoint-Spam-Reason: safe

On Tue, Dec 08, 2026 at 01:11:05PM +0800, Yige Jiang wrote:
> fdl_owner_handler() takes a runtime PM reference only when no system PM
> transition is in progress, so that file download can also run from the
> system resume path. It evaluates no_pm_in_progress() once before
> pm_runtime_get_sync() and again before pm_runtime_put(), with
> sdca_fdl_process(), which can block for a long time, in between. If a
> system suspend starts, or a system resume completes, while
> sdca_fdl_process() is running, the two checks disagree: the reference is
> either leaked, or dropped without having been taken, releasing a
> reference the handler does not own.
> 
> Evaluate the condition once and use the result for both the get and the
> put.
> 
> This was found by an LLM-assisted static analysis tool under
> development. The race was not reproduced, as no SDCA hardware was
> available; the change was only compile-tested.
> 
> Fixes: ffd7e8a10111 ("ASoC: SDCA: Device boot into the system suspend process")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
> ---

Reviewed-by: Charles Keepax <ckeepax@opensource.cirrus.com>
Tested-by: Charles Keepax <ckeepax@opensource.cirrus.com>

Thanks,
Charles
