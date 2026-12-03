Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.149.25
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796297463;
	b=Y8U5loRrX6/WvmH6510jVh/hYltWQ4avBQpHpHmptKz2dJ7Bl1igFzVZMl+BsNEJaqoe
	 ikTwRaSOi7gadlj5imh0CX9hZmXzA4dpybfcNCAvBsKxbhR7jCK9DI6WQ2woUlmvJemtE
	 OMXCr7wH8HjH/aJx2nUeUT7r0STTikobnKSu9PbLutuLYdJcwoAtO5AlxrOWG0XrJWZyb
	 lslciXfE3wXvSkzMN0pt3Phr94fhTXItVDUHKHj0oPrFREMFG6iLk2gHbaG3C60bhKyXa
	 2K89HWvWb7pKJi3sX5rkYNGuwy+lBf+pHXtrLCLO3BVElv3Ix4hHG55a8uNV829ZhHw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796297463;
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
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Reason;
	bh=wYCrOWkQY8yrajJQFpu/1iWb/GZ57t4rGkTxAFnL3tA=;
	b=sbcvqcdz1ukc279Zr7NGJrCLO9JfTC3gvxIiSQzvsVS1GZqy9RoM3gdZB0dDtR9O3+9F
	 8FnqA7XCObwbg8Tia8lKPqr9v4N2ZkcmF14P10y4Zisg8B2NcuKvRKGm6ikujYnKdVfxH
	 oTMywTOKyjxko/uWndwkBR9SNzZLo7EpdqlTFqyQpS4/N0cXEWPHpXplL2R18nXAzrYwN
	 X2/EM96GtkArEbVC/auh5OkU9Gzs4dA+0YBJVHg7xlPaHshgI5b+1wYOt53YBGyZBtBuu
	 cb10hvG4sKkjbr8GVBcYv83eSILDB0xqQ1CGZBsLlJR5z0JYnHaoBB2RTSKs5Oir9jw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=opensource.cirrus.com;
	spf=pass smtp.mailfrom=opensource.cirrus.com;
	dkim=pass header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=iYDklDRh;
	dkim=pass header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b="qNV0N1/p";
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.149.25
Received: from mx0b-001ae601.pphosted.com (mx0a-001ae601.pphosted.com [67.231.149.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0ABC0606A322;
	Thu,  3 Dec 2026 11:31:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0ABC0606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=iYDklDRh;
	dkim=pass (1024-bit key) header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=qNV0N1/p
Received: from pps.filterd (m0077473.ppops.net [127.0.0.1])
	by mx0a-001ae601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AtWCY3490233;
	Thu, 3 Dec 2026 05:30:58 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cirrus.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=PODMain02222019; bh=wYCrOWkQY8yrajJQFp
	u/1iWb/GZ57t4rGkTxAFnL3tA=; b=iYDklDRhWfMZpc/UeEBDwOBLutgIPdWZgm
	Pgg+hRfWa7Bgw9kU2TVqG93j3GhIVM0cHmwc6K6G/kbzJyQWVl1AL10f/XN0DevC
	UnJJlIvhWhjosv+FfKuy3eblGNHsNvW6QQvs0r+P2aLL0FZA03eY/ZjUnZIdibwN
	SVrDxhXCinDAmvUpAmd6NEtSDCnbJ/AQmQ9tkCcC5LfKTtx1FBWJHf75mBwaI2x2
	OymcEVHefA+9B73Ce65UffAqzSfsKnxYb5DcGV4jTEQVQroFr/pwC2a4op6c4CRC
	Cv/SbxcBHHtiDSwa0t6cLxecNVg/pzbhVslddIO9i1AxLmP7ahBg==
Received: from bn8pr05cu002.outbound.protection.outlook.com (mail-eastus2azon11021133.outbound.protection.outlook.com [52.101.57.133])
	by mx0a-001ae601.pphosted.com (PPS) with ESMTPS id 4ja81vjan9-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 05:30:57 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=eNQgaqwGxqLLlS0kbMrTOtuHr2lfMAArCPC5VJWiKWN3ckcKmDRcNXvBmy8SNxSelXBsrXaOr1+gIEGwk6wxNCBxIP+WIE1PtxQiza86U+tjA++7uBy6o3ZTs7K/dXyk1FmIWJqJ0qCV9isdwJ2i3D6O0pjD5av+nSNcxHXIKOh7WohnxUyhfUhEp8kjGsm2MrWjk0HoAGyCosD+IKy5nfXWZAADmO4vQBeJbaO4PmCxdZgLDR6npGvYr/0FRqaeSNVtzqY0TPAqHlcl1q7RA/Gt8hADxNUjSQiqy81Gy/dM2CfBL62/PNeYN09wDbHgUhffMTcbwYzh7URKNl/v/w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=wYCrOWkQY8yrajJQFpu/1iWb/GZ57t4rGkTxAFnL3tA=;
 b=S7R1Vp5OfdzzE34x6aGgREmQ0K//f3GRZYO06LMwqduWDlyZBK0MF/0mfVlRkNHqm5IIqMdOPxwe8z4MmwY/S3yXLEXaY6+2SKtqCDm+UmZes6wUFPVDY/sZt7tfCakhJxmgQzbQjOHKknPEf1xlXKucogXMlkiIgV4ugkOk1gnJsXeGyDfpQlDnWs34Dm1LFNpEq2/VhydGenz6pMnbp9Bguj8mjz0wN1krdpDvcgH8nFJtK1tbvpbZBFiRegbystWqZTe+XgcA2aL+4jfLSCJhs6c68GxRWJLEgxoe/fXK0g80xHHqDNq3CHwPauOZVPyDA2Vwa2dIKz4O8YFyHg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=softfail (sender ip
 is 84.19.233.75) smtp.rcpttodomain=chromium.org
 smtp.mailfrom=opensource.cirrus.com; dmarc=fail (p=reject sp=reject pct=100)
 action=oreject header.from=opensource.cirrus.com; dkim=none (message not
 signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=cirrus4.onmicrosoft.com; s=selector2-cirrus4-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=wYCrOWkQY8yrajJQFpu/1iWb/GZ57t4rGkTxAFnL3tA=;
 b=qNV0N1/pyy18zYDaGVGrFLSzpcRNpVcnsGPxty10tyOfpi3GhxHvlfBu3gZmGlRhhUlRsV+WD77ck6WMftfQHqqb2WyrLHDUUTddzdwVVYKlyYzC3Am809keYvx5+67mLBFuSA6HDaVaNWRNnPKnERk2KtlQxjTIy7m3pZ4/488=
Received: from SJ0PR03CA0388.namprd03.prod.outlook.com (2603:10b6:a03:3a1::33)
 by CH9PR19MB9442.namprd19.prod.outlook.com (2603:10b6:610:2e3::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Thu, 3 Dec
 2026 11:28:27 +0000
Received: from SJ1PEPF0000231D.namprd03.prod.outlook.com
 (2603:10b6:a03:3a1:cafe::7) by SJ0PR03CA0388.outlook.office365.com
 (2603:10b6:a03:3a1::33) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.12 via Frontend Transport; Thu, 3
 Dec 2026 11:28:27 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=softfail (sender
 IP is 84.19.233.75) smtp.mailfrom=opensource.cirrus.com; dkim=none (message
 not signed) header.d=none;dmarc=fail action=oreject
 header.from=opensource.cirrus.com;
Received-SPF: SoftFail (protection.outlook.com: domain of transitioning
 opensource.cirrus.com discourages use of 84.19.233.75 as permitted sender)
Received: from edirelay1.ad.cirrus.com (84.19.233.75) by
 SJ1PEPF0000231D.mail.protection.outlook.com (10.167.242.234) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Thu, 3 Dec 2026 11:28:26 +0000
Received: from ediswmail9.ad.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by edirelay1.ad.cirrus.com (Postfix) with ESMTPS id 960B7406540;
	Thu,  3 Dec 2026 11:28:24 +0000 (UTC)
Received: from opensource.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by ediswmail9.ad.cirrus.com (Postfix) with ESMTPSA id 8585182026C;
	Thu,  3 Dec 2026 11:28:24 +0000 (UTC)
Date: Thu, 3 Dec 2026 11:28:23 +0000
From: Charles Keepax <ckeepax@opensource.cirrus.com>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: Linus Walleij <linusw@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>,
        Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
        Benson Leung <bleung@chromium.org>,
        Guenter Roeck <groeck@chromium.org>,
        Stephen Boyd <swboyd@chromium.org>, patches@opensource.cirrus.com,
        linux-gpio@vger.kernel.org, chrome-platform@lists.linux.dev,
        stable@vger.kernel.org
Subject: Re: [PATCH 1/6] gpio: arizona: Fix firmware node reference count
 underflow
Message-ID: <axFSVwLuSJg5Ne/x@opensource.cirrus.com>
References: <20261202-gpio-arizona-fwnode-fix-v1-0-3899179bf9d1@gmail.com>
 <20261202-gpio-arizona-fwnode-fix-v1-1-3899179bf9d1@gmail.com>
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
In-Reply-To: <20261202-gpio-arizona-fwnode-fix-v1-1-3899179bf9d1@gmail.com>
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SJ1PEPF0000231D:EE_|CH9PR19MB9442:EE_
X-MS-Office365-Filtering-Correlation-Id: 6ee69193-bf52-466e-030a-08df51308c85
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|23010399003|61400799027|36860700016|376014|7416014|11063799006|4143699003|261009223027099003|22082099003|18002099003|16102099003|10067099003|56012099006|261022105027099003|261022075727099003|261028144727099003|261026121527099003|261026140227099003;
X-Microsoft-Antispam-Message-Info:
	2GgySoFW2srCuZabIayKCKXAelwXfac2x4bX1NfUB8Li75UeAuEmB7SAOErR8gzl+gBiLHqHSsxGl5Jaj0HtlefZAK4kLU6K9hJeD3kWe7XaGg85RZnDJ630YAW/HJz5iPCVpn1yqCykZb9Ev07z3T2voR0wvRPod5Sywh7tjwkVxOGQHChMYeQrT3ww6e3H7tZBPPNvDpezRW9eu5L6n+rtjiuaj90ImF5bskvKZm3oDwTebr7bQic6gH/T1JMMFhct4Kmn0gj3mjInWwbhAMKF3+0rPh6wgAsnbAiD/EjEHA/UK4/LZ8AN4ekCogJ/VRN9qcwbSCY9Ew/8haj2EVf8tjoTkHpiw94oliQsgarc7kNBEL4bKuL0pMoP2Vq+i3Sipyq+zq0Tc5NpsS46VEX+M6l5Y6wxwf3kdbA1ZHydbIcSpdhvTFmHTtU14oKjKPj9kw/aRQ/hlRlTYylEwaEshOfBgAKRYXMdNQoZk/0UXBlkDj6UjiP4gFz0syUBnJgBkEg/yk9R/b87zquaiWKoa2dvZyp5aVE+mJPlSLU0oHwG44RLQu8k+6vRJjJ3M11efXa+aQ2XRfCMpS6OXrHYI8HRt7LxA2HogcHf/sNVf+bz9w91ic1n92+0thrJn2jxmz9MMGD3+DJU8xn/X/PXvEaa9DLPTRjmifhQMpskvyqCmo/WofWl2ooHSPFcBhRfS3Q6zBdPPqubKLgugg==
X-Forefront-Antispam-Report:
	CIP:84.19.233.75;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:edirelay1.ad.cirrus.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(82310400026)(23010399003)(61400799027)(36860700016)(376014)(7416014)(11063799006)(4143699003)(261009223027099003)(22082099003)(18002099003)(16102099003)(10067099003)(56012099006)(261022105027099003)(261022075727099003)(261028144727099003)(261026121527099003)(261026140227099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	YfmH7ofTgyL7FJ1v1tyXdg7GBjVqUYPgmP6OacV+4GxHIUZEUib+gFyvp643GpMlMZHz59t7pdJEs9v3FPJLuclwK/dPL8ltvoqJDMIco305wFt242naTu6GxVhBMRxupv5+k5vVVjLD2ccaH7xA/YjqDXWa98f71ulic4XC/xVq4ZSsxPjXYL2K6JbrC5sGS0ng+F7xroOjo0Skopnv7cSS/YNQnI0SxkGux2iCDKV/1SUADqoZ8dvMm9mi4HTk31ezXFPTYhzFBCd5+RPynGY2e0k92W2WRr8AQ83UXopl4wo6e4vOGSR8nyciQ9S3rX6vwP65XfjwhouOhadjql0vkuMdw+CNuQBN6pVJ5sbAHundKLaJja2JBr5C6TO0IFJgi0pNwFeh0gu1JHs+lJp5DKhMeShI1rKMwh3oqVXdL5qPMNjTdLRaAlBhtjgp
X-Exchange-RoutingPolicyChecked:
	BKzlN2ieLn8oBAm3ft7UCe4SHHAE/vFjc0mcnv4FSCMTW/tu974i3Fqwn3w03i8VeQDNVByANTqauNl+Ysnv6wBNiNSwSJALY1+HnyIWvmWQUx+dHqL5cLlrKFbGHJ844DMoE7Jh2GDJFWQUwMX4RL1Q5/sw9M/iPM3lu6FkzAz7c836jB33BuZYOk45VoWO7a/CvPfc3ivy50vxFfQr0qfTUyEth9hUTgGwtzfcgRNwjru3D6Wrh4B1S0lBEQoRubx7oWGZiEigGUDPPg2Nf3Yiy639VdbzFyt4k0WeO41SKdm4ActLS7NwxFg2oyBLa7mg7KULSQqHw9/iE5XLPQ==
X-OriginatorOrg: opensource.cirrus.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 11:28:26.4545
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 6ee69193-bf52-466e-030a-08df51308c85
X-MS-Exchange-CrossTenant-Id: bec09025-e5bc-40d1-a355-8e955c307de8
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=bec09025-e5bc-40d1-a355-8e955c307de8;Ip=[84.19.233.75];Helo=[edirelay1.ad.cirrus.com]
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TreatMessagesAsInternal-SJ1PEPF0000231D.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH9PR19MB9442
X-Proofpoint-GUID: C5oq9A2hizsSHKVKKmHamD7COGaeSn0R
X-Proofpoint-ORIG-GUID: C5oq9A2hizsSHKVKKmHamD7COGaeSn0R
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0NSBTYWx0ZWRfX5IJSGz9xrlJh
 e1QKvBOclLdFQJ8upR4AsHZmCJbyAUSdA7ZjGQFJVFTbKvEBNaQEpCMJxpyU62/T1jOzmYRXrFO
 gFNxJ1J695hYqjY0qlKT6I2EPEe2XZc=
X-Authority-Analysis: v=2.4 cv=L7+I0OT8 c=1 sm=1 tr=0 ts=6b1152f1 cx=c_pps
 a=EJv/EIs7sVlNY2qgxPh4EQ==:117 a=h1hSm8JtM9GN1ddwPAif2w==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s63m1ICgrNkA:10 a=RWc_ulEos4gA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=iX4cTi3TZMoOKdANLEfx:22 a=Dj2-6B8FqX4mGL0U3gbX:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=w1d2syhTAAAA:8 a=I-16gi9tQXVJybUoeoYA:9
 a=CjuIK1q_8ugA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0NSBTYWx0ZWRfX5BWAkhDR6ODX
 9kOBfrxdvIzhOW8fY2xdqd/x0HT4g09ESU2zEjNNwX0Qfqr2rfoguH9PO3T5/aRBQn1/x4V+XhO
 Ii8i1MwRawENBcXhFeMaced6m4gt79OEuu5y4ck7V7Ai8xOsTzWEzggjTYqFxrw20zAf5uuVYNw
 vU3YOrB9D3CtDbVVKYPW0g6n44Pd0FdSK6ljJJB3nd/qaFmfZOwFBF/EFgW/WdC1r5pHZvMk06P
 WPLKwaNcHrCBv2SoRfduUWI60jgrmAmh1QL8GE7kMxoRE3X+s18nlD1fjSdOGZrSKDqwzv6OyYO
 7hjmSF+wAwcpVl2N8CN18dPff06vEsK59pBS4KueE8GIPhaUyeIEd44u8qjlymvLgfvnGdeDWT4
 bfSP2w6Y4VYguYchm6unbp+zEbBCjL15scKWoVu353Mjv4Z3MYHRE79V7g5Wr7hTNWlfYHyF2tq
 GvPrTdVOYKO0U3fKvRw==
X-Proofpoint-Spam-Reason: safe

On Wed, Dec 02, 2026 at 10:45:46PM -0800, Dmitry Torokhov wrote:
> arizona_gpio_probe() attaches the parent MFD device's firmware node to
> the child platform device using device_set_node() without taking a
> reference. On teardown, platform_device_release() drops a firmware node
> reference and removes any attached software node, underflowing the
> parent's reference count and prematurely tearing down a parent software
> node.
> 
> Pass the parent device's firmware node directly via gpio_chip.fwnode
> while keeping the platform device as the GPIO chip parent for runtime
> PM. This avoids mutating the registered platform device during probe,
> preventing re-probe reference leaks and platform_device_set_fwnode()
> warnings on software or secondary nodes while remaining backportable to
> older stable kernels.
> 
> Fixes: 6dbe6c07f94f ("gpio: Propagate firmware node from a parent device")
> Cc: stable@vger.kernel.org
> Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
> ---

Reviewed-by: Charles Keepax <ckeepax@opensource.cirrus.com>

Thanks,
Charles
