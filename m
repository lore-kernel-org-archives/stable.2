Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.152.168
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796297350;
	b=rlP7iuypKfceW0yPJ3iXC3hW870eV1onaCS/6+xykMwIe0UulS/eTYKSnY+KiHRtGEjk
	 MsH8SvEn5p9tsEnvyfOMhsA6Zt0Z8uAAgyNGCgLzG6dBDTD4TM/z4sn+Tr+0aXl8RoCgn
	 0DRq0kFDtXo6+Hh3wdLp8pWXZ7ambfANPgsY6v9vgaPIEH34n+0eCzXuB/FRJXk1KS/pW
	 xeQismsc+JrNe2mhVErsFhbDP3kioKFVZ80PHIx75Yyrm0SBbO4+wnzzITpe56VdudxQD
	 ijCrYud+7lufZW0F5sY1SSpZubWoTuRGHRE/aOOcznnv6eBz2T+MZQceeE1GE2IF7QA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796297350;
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
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Reason;
	bh=n6EcMIgeu/rUEETyU8g+Gi8FuvzRYr+idBfF8AT22yQ=;
	b=ZJUfgdmods1jtuI4nR+ev1QKMeUwH5zwi2h0AL+lEbw5zHxFzNCuWt+80ZzqEXTkPm6J
	 SA08DdoecPzXfLXB2eIoYDJWvTL3VQSEeYf2DmK6EcSSiXXsB741ikGyWcOQ0pwx/dBe/
	 e6yZXbzTO+Tpn0xXOHKiT9zI7uqSKzkDirYvi8pPKCE3k7Zg2mYxFnej19+mQdfkJEah4
	 kA6NSD9b6X/5JZN/QNEjh3Ebgtkz2O6XUTinGoCej8xsBjQfVZdFehqwUmp9VNKm82hla
	 nWsTWdxP3q6kTB3xjORk4HjndM5AUqlgtBlXvihpjjzfGOXjBqgS24dBTlA7E58ZO/A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=opensource.cirrus.com;
	spf=pass smtp.mailfrom=opensource.cirrus.com;
	dkim=pass header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=R1lZ83TW;
	dkim=pass header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=TqTzxp9f;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.152.168
Received: from mx0b-001ae601.pphosted.com (mx0b-001ae601.pphosted.com [67.231.152.168])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0650606A322;
	Thu,  3 Dec 2026 11:29:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0650606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=opensource.cirrus.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cirrus.com header.i=@cirrus.com header.a=rsa-sha256 header.s=PODMain02222019 header.b=R1lZ83TW;
	dkim=pass (1024-bit key) header.d=cirrus4.onmicrosoft.com header.i=@cirrus4.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-cirrus4-onmicrosoft-com header.b=TqTzxp9f
Received: from pps.filterd (m0077474.ppops.net [127.0.0.1])
	by mx0b-001ae601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B39QEfU2666858;
	Thu, 3 Dec 2026 05:28:59 -0600
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=cirrus.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=PODMain02222019; bh=n6EcMIgeu/rUEETyU8
	g+Gi8FuvzRYr+idBfF8AT22yQ=; b=R1lZ83TWS0BBBANwcXLLj4reVS4H/gg8Vw
	Ol0GlBjdy3zgF4U7vlOCgKzRdte26xJoBERvtZ5dtXv5wQJi8WY45dmNdWJBZ5PM
	+TWbDLaPPNAvKpU48ZJNmXg+iG+Ae53V6c/Am9O1aTGYeP0qfXChADNuVwPHJphy
	rFTzkG+LCb+hUk7zz5w/Y+Chw7hBA+YgzLxLIH1HwlQC58IbTOL5veMxz1lmjJ/L
	twzZ586bkdFW0PGi3ZM5VL7Hjw39ItEVFgFnMeevHgWtTAaearqUZymrRW2HInsH
	TctqArmEUl/nMx1eliyyyYNufAp1Na7QvDNak3FfdN4WijsbuGUA==
Received: from ch1pr05cu001.outbound.protection.outlook.com (mail-northcentralusazon11020085.outbound.protection.outlook.com [52.101.193.85])
	by mx0b-001ae601.pphosted.com (PPS) with ESMTPS id 4ja81fjhgb-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Thu, 03 Dec 2026 05:28:58 -0600 (CST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=iLxsvY9AzUr2ZgnocdmUaGFAfD463ImxGhjbh8uXVbXVKAPVDV/Yxtvw6HnZnkckB2TI8/O6kA777Bf8nXnsndlB8LPPw6gFZJmuV62kUrBkJjDfk60kRPEAYh47IpN5InPmoddakcm9TaDZEZ7faVL062Ti4gkDS21GtUax7Y9MrYmOvSz3T5lc74AIfPLQ5bc8vMwmpFBgS6W4K3wjEoT3qk5jx5u6/11P57dWQKC7fsy+1b/wewejdzLgsFs8DmFKQQbEqHyvwLgIHfAQfrl8AuyGja14SBDdzym0E8h5pCE8qaC76Sf7B+uvZwCTF28Oit42/4AkSELZ8nVUqg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=n6EcMIgeu/rUEETyU8g+Gi8FuvzRYr+idBfF8AT22yQ=;
 b=CMMYvo+9nv5MYhdamxA2UBs6dDOiOVxwLymVBdZdKgzrtDTTTFxu4VqN+hYiZZ+3xqCyuOffUBzE0VlQKn7PUCR7xktq+8R+FLsAJ+WPPwBO3dmawtHKbSbE3bbB60b8n9N2MoxNDJ0XcQ7CYsiBeSVnDiy3okmuCdful2vrUEUZHngEzmov7QdA0uHc2NQHWLXIQWT1PPu0L5zsal/rrv8DSAEpcMjwf6FDNfI1gn4zRNSwekSQj1xKpJeORMm4I35zRm89ua020MNMiki5BoLjiJzU9P0KIunu+h+LtSn5qCR9F1a7PE8o9gsrLSph0bhUsTiS/GItlkfRXEeq7w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=softfail (sender ip
 is 84.19.233.75) smtp.rcpttodomain=chromium.org
 smtp.mailfrom=opensource.cirrus.com; dmarc=fail (p=reject sp=reject pct=100)
 action=oreject header.from=opensource.cirrus.com; dkim=none (message not
 signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=cirrus4.onmicrosoft.com; s=selector2-cirrus4-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=n6EcMIgeu/rUEETyU8g+Gi8FuvzRYr+idBfF8AT22yQ=;
 b=TqTzxp9fZTQCjrDP6m4q/kXgkME6QB73rNQbmAMXZGk5YSGCJrXn5onrzg3VqrY1HqtfxRTQA/xdLQmJwZ6Uj672kETS8XvXT35+U7/8CrD9RTGjf7joaecxMgdnAUAyECGAeFIuREU6+RClsi8A0wG64CzTQhGK2Dp2jr+WOJE=
Received: from CH0P223CA0013.NAMP223.PROD.OUTLOOK.COM (2603:10b6:610:116::30)
 by LY0PR19MB297037.namprd19.prod.outlook.com (2603:10b6:404:223::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Thu, 3 Dec
 2026 11:28:54 +0000
Received: from CH2PEPF000166C0.namprd04.prod.outlook.com
 (2603:10b6:610:116:cafe::58) by CH0P223CA0013.outlook.office365.com
 (2603:10b6:610:116::30) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.12 via Frontend Transport; Thu, 3
 Dec 2026 11:28:54 +0000
X-MS-Exchange-Authentication-Results: mx.microsoft.com 1; spf=softfail (sender
 IP is 84.19.233.75) smtp.mailfrom=opensource.cirrus.com; dkim=none (message
 not signed) header.d=none;dmarc=fail action=oreject
 header.from=opensource.cirrus.com;
Received-SPF: SoftFail (protection.outlook.com: domain of transitioning
 opensource.cirrus.com discourages use of 84.19.233.75 as permitted sender)
Received: from edirelay1.ad.cirrus.com (84.19.233.75) by
 CH2PEPF000166C0.mail.protection.outlook.com (10.167.252.10) with Microsoft
 SMTP Server (version=TLS1_3, cipher=TLS_AES_256_GCM_SHA384) id 15.21.709.6
 via Frontend Transport; Thu, 3 Dec 2026 11:28:52 +0000
Received: from ediswmail9.ad.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by edirelay1.ad.cirrus.com (Postfix) with ESMTPS id 07759406540;
	Thu,  3 Dec 2026 11:28:52 +0000 (UTC)
Received: from opensource.cirrus.com (ediswmail9.ad.cirrus.com [198.61.86.93])
	by ediswmail9.ad.cirrus.com (Postfix) with ESMTPSA id E9EE882026C;
	Thu,  3 Dec 2026 11:28:51 +0000 (UTC)
Date: Thu, 3 Dec 2026 11:28:50 +0000
From: Charles Keepax <ckeepax@opensource.cirrus.com>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: Linus Walleij <linusw@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>,
        Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
        Benson Leung <bleung@chromium.org>,
        Guenter Roeck <groeck@chromium.org>,
        Stephen Boyd <swboyd@chromium.org>, patches@opensource.cirrus.com,
        linux-gpio@vger.kernel.org, chrome-platform@lists.linux.dev,
        stable@vger.kernel.org
Subject: Re: [PATCH 5/6] gpio: wm831x: Fix firmware node reference count
 underflow
Message-ID: <axFScjriSoa94Xty@opensource.cirrus.com>
References: <20261202-gpio-arizona-fwnode-fix-v1-0-3899179bf9d1@gmail.com>
 <20261202-gpio-arizona-fwnode-fix-v1-5-3899179bf9d1@gmail.com>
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
In-Reply-To: <20261202-gpio-arizona-fwnode-fix-v1-5-3899179bf9d1@gmail.com>
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH2PEPF000166C0:EE_|LY0PR19MB297037:EE_
X-MS-Office365-Filtering-Correlation-Id: 27f1c4c0-06b3-424b-117a-08df51309c4a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|82310400026|23010399003|61400799027|36860700016|376014|7416014|11063799006|4143699003|261009223027099003|22082099003|18002099003|16102099003|10067099003|56012099006|261022105027099003|261022075727099003|261028144727099003|261026121527099003|261026140227099003;
X-Microsoft-Antispam-Message-Info:
	+iQ4bCNDzQoBI4NSSgeJXyQCCP/55vrzxPaIpWuoKcC+dt81jaH+40VyrqLsAT09WZXxTuP6hSRyV0nhIfvBfPO2O8ArtKFZih1v4WYqIParLAaPe8vHiM3JkRp+QFtSdYrLVEwCNQjFUxBQFJ6Cb8U/haJHSIPA8MHqRxk689VUCzRu4/kARh/r5SfXHypl+yiwDdVPL9J0fWzWTyNLp6zNBingow/pbQBv13H5h5YCJ38TDnlIbcOBaQ3U4xsE/Ca8yBo1Sh5/DhSdzoHtSTh0/7T0t/ZhcatEWm0zB6AfKlffVbRZ9DIBIY681Nx4VgQM3KYfQgU8qN3D/q0+HHB/ETHWHpHW4Fcswb2zvAcrldI0gYk9CoAfsh7/hTHQpl6OpJujJZZw/N4KcuqkG58B1dUQP1aOk03uGlmyldCM2RhPRI+r07VPAr/e3C5pDGF2MFgg+ANGmNeyqHfhrR3FaA5RmZMgiq8uGnDsKTXNmY5pu50H/PHdU7uf3p2G98QQNX/HJwp68KoB0ZToerDXLmF3NJFWT9csCQHQykqwPp86YAQnTgI/GAIbEz9QLO5L9qYhHMncHgkLHyrV+Eg0VY8hNAiBhL3RB32sl54N1mRKWhFFWCWibDcnyI6gheW5sX8MvH0eDMKs81/1CgPH98950Jhrz7Uyy/2zfUCJqM//ZPOc2tWpmy5MYSSkqAJVMSykADBpjdjd0lUYmw==
X-Forefront-Antispam-Report:
	CIP:84.19.233.75;CTRY:GB;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:edirelay1.ad.cirrus.com;PTR:ErrorRetry;CAT:NONE;SFS:(13230040)(82310400026)(23010399003)(61400799027)(36860700016)(376014)(7416014)(11063799006)(4143699003)(261009223027099003)(22082099003)(18002099003)(16102099003)(10067099003)(56012099006)(261022105027099003)(261022075727099003)(261028144727099003)(261026121527099003)(261026140227099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	LMSr0TN/jYPq1msmnUYjIGMNqWnpMoxlIj3EtFe2xAbJLaHEWOJmpZcqOAb5h9Nhu7t6ajDk7kKxO2d96PSP30AtSR0tawciUyQCEQrXF89d5PLt3QbvKpNhnin20K/msUltiM3fzjlJSVVeZ53lOYhsH1cxA7CoyIajN2EHNfT9uuL5uMdxSpxWidN5bNRfShUegEatoW1pKJhtymvjKTO5NbxYGAi5pTnvqSFBwq4+QkiebTAuU2mQdt0DvbnKaDiNti10tbV6UL54VQk+97KnEqpBVbipOOBLo3R8Z9m44S0tfj0C/VGdAj9nIN5n3t8mI0+nOwsOFM8n8pL6v8ELdcumCE17uZVklqDcV3CBQmlWwV9Soj0LyctJMctot8r+jR/CTm+qIFK0L49P9wdNOZbWJsPYbgaFrJ4jQNbCTZgVyeK2BTB8IPRyoVR6
X-Exchange-RoutingPolicyChecked:
	b1R+So7FbG7O8LVlHmWMQi/x4AJ9Kk2YQOXMeXPjOTnGDuKpQlPbih2PTHUi/F4uzu5aAz5zI8H46VeUZQZYA1qXl/qQoJHG//Vcg8nxbc+vQMO2VuyHQrrSd9prtEycMGL80Ev0AFvZI51DfRftcyHHFl7WU9EfPbnQcDckYj64J0/aDWIKLAe4VHgiXBXgupYQWu/6Fo3BSvrbO9LWk6SnDlVEWclqommDheVg7A2UGETeIaQkHKU+IIsSrVJGEQeJcBjAx6B6gUDdxy/ftwPB+dC9hi7DaJhPwQ0Pxcmr53FJ+1mJjx9/IUmfnfta8KiyM5epklgHI0psEiXC9g==
X-OriginatorOrg: opensource.cirrus.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 11:28:52.9917
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: 27f1c4c0-06b3-424b-117a-08df51309c4a
X-MS-Exchange-CrossTenant-Id: bec09025-e5bc-40d1-a355-8e955c307de8
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=bec09025-e5bc-40d1-a355-8e955c307de8;Ip=[84.19.233.75];Helo=[edirelay1.ad.cirrus.com]
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: TreatMessagesAsInternal-CH2PEPF000166C0.namprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LY0PR19MB297037
X-Proofpoint-GUID: j9ZXq6tHX238RSwI0p91bfULk9Htbe1c
X-Proofpoint-ORIG-GUID: j9ZXq6tHX238RSwI0p91bfULk9Htbe1c
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0NSBTYWx0ZWRfX5Qf7sNyRDvj5
 LMwTuXuIKuxe8eP2KkuxgeEoXudhOV+wZbgYxUbXJdN/O0YCItK/r2qpUneiud4OxaW6gitP65P
 MnomrnLFe6nz0wRHqkMMvRY9fbAWKtU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0NSBTYWx0ZWRfX1imoUE4NhKJt
 5CGQWsV54D52Ma0JtN2MK6nPH9W+uVd/IUAZLB7h4DlTxhnAnP9obpe2ENvDWWgilqip9VV/Ulc
 Rw42peyob9TtVOfqv7FOvlKIuf980zZ3WIs4YxIR8/Da17Xp1ztf2NSYUOhUNUpbDp7XcFdpWlI
 YN2eCrm9uqde4atwc7iFMcZdXF31l7jVdf7J8tOqHZ6WQZkQZwccWZP8J7xE9/tdyYLEGenOh96
 ZpuVuk5jmOov1C7mK2fJMKuOIFsapCrnRZWd2yTuVuFHpk4TMCcFxFP2jK4ekKLZ35FI1ZdkqKC
 gw5tCRmFOIsCz/IG/gxzoKZMZTTRC4fxLicvmeJXObo3gFkQ9la47iaKuirvZoy7ecPxdjGdXYp
 RESHn7EcZqfBW8kBndBrDCZhSkpqkrjH0FOpjV1f7UfUreawTreVFkxSj5Luye6lswshHm4Em3s
 uqfM6awZqxMCSwd5dhw==
X-Authority-Analysis: v=2.4 cv=S7xMU4sP c=1 sm=1 tr=0 ts=6b11527a cx=c_pps
 a=wRTyfpdww9+IwBZk8xkLjA==:117 a=h1hSm8JtM9GN1ddwPAif2w==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=RWc_ulEos4gA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=iX4cTi3TZMoOKdANLEfx:22 a=KfkQE9S9VqCBgivYGm0O:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=w1d2syhTAAAA:8 a=I-16gi9tQXVJybUoeoYA:9
 a=CjuIK1q_8ugA:10
X-Proofpoint-Spam-Reason: safe

On Wed, Dec 02, 2026 at 10:45:50PM -0800, Dmitry Torokhov wrote:
> wm831x_gpio_probe() attaches the parent MFD device's firmware node to
> the child platform device using device_set_node() without taking a
> reference. On teardown, platform_device_release() drops a firmware node
> reference and removes any attached software node, underflowing the
> parent's reference count and prematurely tearing down a parent software
> node.
> 
> Pass the parent device's firmware node directly via gpio_chip.fwnode
> while keeping the platform device as the GPIO chip parent. This avoids
> mutating the registered platform device during probe, preventing
> re-probe reference leaks and platform_device_set_fwnode() warnings on
> software or secondary nodes while remaining backportable to older stable
> kernels.
> 
> Fixes: 6dbe6c07f94f ("gpio: Propagate firmware node from a parent device")
> Cc: stable@vger.kernel.org
> Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
> ---

Reviewed-by: Charles Keepax <ckeepax@opensource.cirrus.com>

Thanks,
Charles
