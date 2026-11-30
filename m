Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.166.238
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796068678;
	b=1H3p1heu9DWaplWWkFyTF1YOxRYZOlM4bxIkaFIuRZgaPE0q1jZOFh+o+cA+v20cNW0n
	 vAJ3t4/yjqLutNUfFlG3PXnfGi5e5Jr3Iyq33LGw0YS/vziGz7oVvGiuQmMqQqoDn5TdJ
	 AMm8wTCOg5uHxCmHunBXte3lJ62F7LkqV+Er0Y0i/90fD5OUi3Xda5WihEh8Lg7Z88ILm
	 eNyPkWDkUgYLsHa/92mq2kki8FWTy5K/NdZU/SrLbMWA8so5rbSHn5mFNnXeCSZkKjnZM
	 /b3/VRHhu826o6rqxD1l36ygGQd01SHA7R695ww+lV+Fo6/G92zWPADsyVZGqeWCmqw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796068678;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:From:
	 To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-LD-Processed:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-OriginatorOrg:X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ma2yL2JCL3srbHAR+XBjA3G2WhUHs6yQexmU5qpg/Yc=;
	b=cDV9DUIRNdT4OByXwToOossIOdL8ngYZPPUTyZbl+qRPicqYQWLq/4f+bJeklzNDox8m
	 tL21xcBBKgZ/cJu/4AEqLu/Jsd92OpXDsmA/kb3TUWmrgLw7BF+i7YkOWb5xOPtP45e71
	 TSN0FsYZejXi6lKeF+6Si9jmeSE0yeVjAsB7XILAtHjBh7EwvbC4W/n6FiMlTlq6lzQ4y
	 FbS3CZkSpqVABoVPhC0e5laEAnDxvToaZq/OUoIkq8Il8DKJ5NIJjn7UeKF47PkYG5fSs
	 IEKYlx1Y50GtUU7FH0BhAiYtZ7mgyXkqnVJtmVMppmjwHb3DS4/84OPGQqn5EC8xyFQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=windriver.com;
	spf=pass smtp.mailfrom=windriver.com;
	dkim=pass header.d=windriver.com header.i=@windriver.com header.a=rsa-sha256 header.s=PPS06212021 header.b=DJl5lZrp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.166.238
Received: from mx0a-0064b401.pphosted.com (mx0a-0064b401.pphosted.com [205.220.166.238])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B4AD606A325
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 19:57:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B4AD606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=windriver.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=windriver.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=windriver.com header.i=@windriver.com header.a=rsa-sha256 header.s=PPS06212021 header.b=DJl5lZrp
Received: from pps.filterd (m0250810.ppops.net [127.0.0.1])
	by mx0a-0064b401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUHm5Rs317933;
	Mon, 30 Nov 2026 11:57:44 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=windriver.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	PPS06212021; bh=ma2yL2JCL3srbHAR+XBjA3G2WhUHs6yQexmU5qpg/Yc=; b=
	DJl5lZrp5dXcIrneY7k8PFgtN64kehx/xOosQZdO3pDAY4Tey4GoEEUrap28i7NA
	A8pjeX5mhGArbcZ9KR89YuMn3ZhAMKJPCne/SVgSQXDfquMzxVLdM5qwepXmzC8R
	BPwZr5yOGSO4FIw6xrABSo90yX2fMpd249Tn663fWAmmDFvPykw3rGAt1MV8bR5F
	i4FhJOYcXJc5feezOdLSMFGMQ+5vjQ4esBP2V5gRPH6ulowdE1p43fVAur2COm0j
	xrB2CHMraJvAPS1R0LdwkwymHjo+SqCBrQVyvjqiZIVgCuiATE2PF3PEixTZ49ur
	OTTs6kS4EDDMB3ECS8nwFA==
Received: from ch1pr05cu001.outbound.protection.outlook.com (mail-northcentralusazon11020077.outbound.protection.outlook.com [52.101.193.77])
	by mx0a-0064b401.pphosted.com (PPS) with ESMTPS id 4j7u45339d-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 30 Nov 2026 11:57:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=D2Y8APLZr15ujL1LYix5B+NUjHfsyaxU7uEA1M81vELnl1qxaWTLQA9CU2U1aGQ++3IYu8XSWmzbaGhuV3Onqm+Q0hG9zs+dif7BzaPl0pjhvGMui03/9Lx9PNbKARRDWz2DpCq1TwYtW3cdS/2bF54SwWFDbKxTX62KXKKofm4uKEz4b4zCSDGYrhhShD8OBzWClV8uNSrw8fB7cLSdxY+SFnJiZGC71BxaXtzIQUc0XbZgh4iIgAkzvMiFnzDSR+zpOzzSpZzIJId1H1kRf7joI+GbMkQHtA2wIdeoCs8bzs6nNwEi7w343uft/03UrqPJ2vMZBAek+g9Kj6Y5xg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ma2yL2JCL3srbHAR+XBjA3G2WhUHs6yQexmU5qpg/Yc=;
 b=OUJI+Wrp2J+cAQiNa1V44ZCN8Wce0nhviXMACj9mmRZLwp1d57ylJjaOyoo3cNpE6bJ857ju4NCVWG02in9ayUuVqyWAcBvsRxzBUkR91ggobPbW6UUwpOAf0qAY8NUmTrdCW5R1eoTYOHPn/8XkqaAyZs+4WcaWVexYm8JJtJ9UmrrqnhfUSrzhCxFyMvBwxosHEa/RFPRleuElRUGN3HEIbTdkw5oE3Lxu8djRMosZCFA7xryfHsh+ESboiVimEipF0AHeUoWSBG+5VVV/zqK5OVY1gK0qCJ3FeJ6OjvolyJ2J+U1+2w78j6KIJ/bKBGaBtzYWzJMEaA+zSP66ew==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=windriver.com; dmarc=pass action=none
 header.from=windriver.com; dkim=pass header.d=windriver.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=windriver.com;
Received: from DSM1PF4FC338516.namprd11.prod.outlook.com
 (2603:10b6:f:fc02::147) by DS4PR11MB292207.namprd11.prod.outlook.com
 (2603:10b6:8:4bf::12) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Mon, 30 Nov
 2026 19:57:41 +0000
Received: from DSM1PF4FC338516.namprd11.prod.outlook.com
 ([fe80::8797:4dca:b2a:cffb]) by DSM1PF4FC338516.namprd11.prod.outlook.com
 ([fe80::8797:4dca:b2a:cffb%4]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 19:57:41 +0000
From: =?UTF-8?q?Juhandr=C3=A9=20Knoetze?= <juhandre.knoetze@windriver.com>
To: dmitriy.korovkin@windriver.com
Cc: lpd-eng-osc@windriver.com, juhandre.knoetze@windriver.com,
        "Cen Zhang (Microsoft Security FORGE Labs)" <cenzhang@linux.microsoft.com>,
        Xiang Mei <xmei5@asu.edu>, AutonomousCodeSecurity@microsoft.com,
        stable@vger.kernel.org, Namjae Jeon <linkinjeon@kernel.org>,
        Sasha Levin <sashal@kernel.org>
Subject: [PATCH v5.15.y 1/1] ksmbd: fix tree connection use-after-free in smb2_tree_connect()
Date: Mon, 30 Nov 2026 14:57:29 -0500
Message-ID: <20261130195729.262623-2-juhandre.knoetze@windriver.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261130195729.262623-1-juhandre.knoetze@windriver.com>
References: <20261130195729.262623-1-juhandre.knoetze@windriver.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: YQBP288CA0016.CANP288.PROD.OUTLOOK.COM
 (2603:10b6:c01:6a::15) To DSM1PF4FC338516.namprd11.prod.outlook.com
 (2603:10b6:f:fc02::147)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DSM1PF4FC338516:EE_|DS4PR11MB292207:EE_
X-MS-Office365-Filtering-Correlation-Id: ea156276-9631-453e-ff01-08df4f1c30fe
X-LD-Processed: 8ddb2873-a1ad-4a18-ae4e-4644631433be,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|52116014|376014|38350700014|10067099003|56012099006|261026140227099003|261026121527099003|261028144727099003|261021123027099003|261021121427099003|261022105027099003|261022075727099003|261102124527099003|261102123227099003|261009223027099003|22082099003|18002099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info:
	EgsKYejJrC0FPHF4Av7VchDIpAAHE3hHYetBEMCEjJrI1svfEwUgbDEzcfVFSQBDDTpywFNcBWE7mbAJvlD65SMCaWNuEaTBSr78n19yXPiVmCKM0mfxxd8ubJqbgg0bekskTY3MJTB7IjB9ohSutVGjWwxmn7GUUZTwazOzjpiBn1KAFrR5z4HlCPhZOALNGkJ5U0MrT8wQoQgIjBCEi2StVYb+R5LU9hlXqCT5/sYVrcFjLfxj1don9K+RUUqhw1Jka62ON3h4r5pf1QAH62N7JzGahxwbZKcmhjKgJU38DNnMUSagC6KVx2Al6l/MlzdSft/bs1VTLTWVPEiu6Kvu6ipa343XSQqLmfQBuOIhCjvJXCpFCkmnWbL8PTomh80L5plp8Ywq0p1Yeq/7h6EihYp1bGYIfx0JDnDoDIyA/e4YB7yJTy8PeQ6mNJNvKrDA/KNkzE7FA+cGsG8d1DBofsE7LIpn65Gc3DoHhTg+1EpJGPd3bqJilNWbtVv37+j+pAQyyUyrYNVMvUMSynmrPpfAVa5OBJ7hM8yKRfsXbIgGp2cgt5ulRggk9XE4g1+oC7jgC593azpZ5H9Fa4ofsuUMOAjEZNRQ/mAxcqvFEmxZgfthOTYULTRd4WMmMcVj/by/DHm2AcFOX3Gb2RXTiYRYwxwuxut/iD2E7l9Rhaf41fgkrH5TL7JtbpI0bW4SfHHJTgWBVlytHsAfYA==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DSM1PF4FC338516.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(52116014)(376014)(38350700014)(10067099003)(56012099006)(261026140227099003)(261026121527099003)(261028144727099003)(261021123027099003)(261021121427099003)(261022105027099003)(261022075727099003)(261102124527099003)(261102123227099003)(261009223027099003)(22082099003)(18002099003)(11063799006)(6133799003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?WmxHZXBiUzl2Ri9FU3Bhb3UvcVgxNFBOdWgzVmloYnlET2dnaXVLWkI4SlZM?=
 =?utf-8?B?OGxnSVVkSG9aY093ajdBTUt3RW04SFljckVmbUtuSUs1Y1c3MlVvQkR5K0Vu?=
 =?utf-8?B?akRHYTExVTdUYUMvUkV3Z2ZXUksxUGc2cFdIVlU3SVYxcGlCNzhEQTRzSFhp?=
 =?utf-8?B?MEc1RUMrREIzck9XRHowTVB5ckEwNkdZWnh2UEVSUWM1WWllWE5ZVFhsVWZR?=
 =?utf-8?B?NkZSdjFiNVZnMUZoTkpSTDRSNDFmajIrQnB0eFp4NTZ4cXI0MkprdjgvL2ZE?=
 =?utf-8?B?eU1OdS9yNHlJVmF1UWtmYmxTUGd5M3RUSk9XOHlqRjE3V2NqSzRUYjBIM0NM?=
 =?utf-8?B?V3ZXaU5KajRCTDJxd1UzSnNNc2pWQ3pmNlVqWnJ2Z3RpUXpaOEVTSFRWeFJU?=
 =?utf-8?B?NkxWUzh2UHd6UFdhQjNIRWM2aE4wMDRXeDZJWHIvUmlacEl5RkhRTTJRSUx1?=
 =?utf-8?B?Ulgyd0pSQ3UyVWYwMnl0U2hRdUlmdElKbTl3ajNPSHhZU0RyRDdxbkdJUHdz?=
 =?utf-8?B?bFhvR1VMREpROVJBd0RQbXd0SGJnZ2tKTlZHc2owbGhZYUNVcWY0VUQ4NHpV?=
 =?utf-8?B?cTF2K3VhRnFWenJMWC94RWREWGozVE1XTnlJRkEwQWt2ZDIvV0pobEZqTDZP?=
 =?utf-8?B?ZTgxb05SVDVxOEVKMDZXYURYZEkzcWovWHd5SXlWcVBCMVVBK2tSRVNvSmRI?=
 =?utf-8?B?enhUemZqTmlFKzc3ZUYxZ0gzUXVaYmNwUWhUd2I1a1RYSVh0L3l5QUZud2JH?=
 =?utf-8?B?MU5oeWFWRUxETC9Ra2t6TXcyeWo3N3dUektCY1RSaEQ0YW91Zy9yS3RCNkNC?=
 =?utf-8?B?cHdnMXFFakpVMlBrS0tXWHdWOHVmWXUycHAvdnVDb1R4SXE2Zm55dUhZQk5C?=
 =?utf-8?B?MEdkQ25DSEZvbDROYzltQnNmN0U0MC92c25lelNCNEk5cG5nSnIvQ3VYUVg1?=
 =?utf-8?B?S1Eycy9oRnNGdHNiZ0NZV0VnNm05blRIYnFkYWJHUUt3cnYxMjJiaHUzVE9P?=
 =?utf-8?B?WjFtdlVwWFYwRVR3NTdpaERHdTcvSHFIWTZUMlZXNjhEQi96TkhLT1ZIZ21i?=
 =?utf-8?B?VmRSSnR2Z2JBVE9XRFRDMjBQa2RxWjdNN1gvbDQ0OEdPbjFvcXVNeG5iK0M1?=
 =?utf-8?B?RXRiRzUrTURtb1NxWUtvTGxXeG5rM1Zob05ZeGJSYVNFMU8yQlZ1ZGFjZDcy?=
 =?utf-8?B?YmM0dGRULzVIdzVycXJyMVorek9CcVhPUWh4MmREekN2YjA2ZVZWSDF1U1Yr?=
 =?utf-8?B?enhJdkM5ZzRacEY2WDBnNHByMTVxNENFZWNtQmNNK1VVR3NHYm8xa2hlS2Jk?=
 =?utf-8?B?TmtVeEx5b0lXY1VDSHN5WU1WeWMzdEhDem5NUWFkM0cyNUthTE84N1ExWGhy?=
 =?utf-8?B?QkcrQ29aT0hxc3lLbXVuMWJDdGxLSjUvNVp3WEtvNnJhd3prR1VWNUFIRTR5?=
 =?utf-8?B?VVJCMFJzOGg5amtEdXFxRmVuR2pZcFYxV25SMUhEenRHZkdvWDlkMnRjdUFy?=
 =?utf-8?B?SnRsUitJSWxEQlJhTGlYODZxYml4WG93QzBMVk5NUGxvT2Y3R1o0YlJGODgw?=
 =?utf-8?B?REJ3SXhRdnRQcmZOaHJoVE5scTlGTnViaWk5RnBDMWtTZnpVZnAzQTFUamZm?=
 =?utf-8?B?WDhpTGRPL215aTdZMWN6T3hueml0MmJ2MXZNR0ovaGlnWE5UNFFxTStXQnBs?=
 =?utf-8?B?VW54bmdLMmJOUUxUcit1aU90L1VIZ2R5dVh5MTVCRUVnc05ndTB5RWhtQmFU?=
 =?utf-8?B?VGRrVzFzaTQyTkVMYnFSTlB4eFY0V2RmUlZZVWdITlRLclRWMm9QckdBMlRT?=
 =?utf-8?B?eVRVZitIVk1LS0MwUkw4RHBNUkxndWpEVmNSSWVWSWo3Wm9lcU1tYmJnak91?=
 =?utf-8?B?angwRVZkbjFwaGtKODQ4MjJ6VmgxeXZRQUs2eVJRMldFMk5FejVJU3hFcndE?=
 =?utf-8?B?UlV5SlA2c2lMSThub3QwMTdQVjV6TENHMFliK0hYT1ZuU1doMVlFSUVnNE9v?=
 =?utf-8?B?bHIvUUcxdWFvMjJmVVVXcEFIa2FSemt5Wmd0R282YlZRMCtSdFhqNnMxbG9O?=
 =?utf-8?B?YTVoRWVNaWpsVWVFeTlJRzVQKzJMUTVCbmxUWDNrZmx4UDBTRnBUWW1lWFlx?=
 =?utf-8?B?RGFXSkwxRE1KbE83RDVIRVJsR2YzUlk2NVc0NGtFblZCWTJLT2tUR1JTRWth?=
 =?utf-8?B?ZVc0eDRXTk5pN09zaldZcnNPRzQzdFRKU0Q2d0pvejdRdEZYRm40Zm1QdExN?=
 =?utf-8?B?R3M4VFRyWDYrTElUK0pTdmlSWGNyb1FVLzQwZFRscFpIUzVGRzN4UkFmQXFy?=
 =?utf-8?B?NXVROXBWOEVqeXFCUEFpeWxaYlVzZy9BZWpDb3c2alM1TEhudkRSQis1dUIy?=
 =?utf-8?Q?KNC0tYTqFoN9VHKo=3D?=
X-Exchange-RoutingPolicyChecked:
	btaxVK+L1Ws2ejqtyAY4XLVGo9wurPB7WFTYtFtK9GkJrmesO5KICQfBjA2HOycMjjm5HJEA3AZuZIUFBRK/PzM0tlXbxXwnYvEeO3xv/SEYN2BY9nB/xMpTCWnV+W5OevzpOrg1SvhhGVRCdCVw3+3gIwfC8Eu235DzvxnZVs/OG/yH+YX4j+8yOj9hNInMyD8LpRXzaUUNuss8gl6pfOJO+8hmTfcR2M91s5uMYUnH/JE1WikPHO9zSBSv4hZEPLqyDc0idk12i7MBAfmV6PbC6vowsyfxyLySpksRc6ISLHuatKDcrg8sduEUisug0Be6dzAvFI/C73aGrBBHbw==
X-OriginatorOrg: windriver.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ea156276-9631-453e-ff01-08df4f1c30fe
X-MS-Exchange-CrossTenant-AuthSource: DSM1PF4FC338516.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 19:57:41.0763
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 8ddb2873-a1ad-4a18-ae4e-4644631433be
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: YfmXRzbitWzu1/vn/1ciiuea5K1m8VBSZoSQdJybH5fMksUMAF2z6N+wNvwqBmoqTrKmtUMYTdZQ+zlWdQhQ5KQ2NWuTB9Wpa2JVr0gBZUY=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS4PR11MB292207
X-Proofpoint-GUID: 2LJjWYqTgH25S_5C6cMZpz6-CARwm4L6
X-Proofpoint-ORIG-GUID: 2LJjWYqTgH25S_5C6cMZpz6-CARwm4L6
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA3OSBTYWx0ZWRfX/Lskz6IcKaEe
 uXua8U9RwLH8vXhlraKBIHFDD7KlXp3eS/3844e6jxjfKizAmmDDhlOVaEGEv+V+U9LGqjl6ni2
 yTrzbJPoplyG9a0FD2GfhIzMiQMn1Kt+70WBvOCW2twDUAfz8FAW
X-Authority-Analysis: v=2.4 cv=NqBE4MdJ c=1 sm=1 tr=0 ts=6b0dd538 cx=c_pps
 a=0f5ZEuiVSdGWuY0eyBan/w==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=M51BFTxLslgA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=bi6dqmuHe4P4UrxVR6um:22 a=HK-ge7EqtdluswH-FwHe:22
 a=yMhMjlubAAAA:8 a=VwQbUJbxAAAA:8 a=t7CeM3EgAAAA:8 a=SwuZNGzf_wbJJ37oRG8A:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10 a=FdTzh2GWekK77mhwV6Dw:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA3OSBTYWx0ZWRfX1VKbW/a88lxj
 VIwns0T1gYIG5LBAflzwHFnunK+hVb/L2s/ZDxbcKgFDMffpITXYhOS070LfjcSJ3G0rPY8wCBB
 TTJos+ztVE9w7icgBnvo63WzloJurFCyOz1rusPrL6catSXf23LYYHxC54OLNBRj3QrIlw272zh
 Bov215NowmfArSUwJNQP2cH+4PjONCfxmyK1imztm/IiCx2kMm8oeHNBPRVV8GWxuFKI2/b23NH
 44ePKzeAb6JQdLk+XMtHSOLJqasUNzFuie4ZgVtXINj4OJl12Mh5yFQ8cUkF5xZAgDNrkOLOdfO
 3PctTqC4Twp4mKrKNCp2CH+FoqtsoU/FIIo+i7rxEghBrL6+cxGdENEZyz8hTx3g21SXwnkpu6v
 khrXNEnH7dv0IKtCMRViCNWyXcZh7LV15xhHJt0j7hJbCclNIeb7HjqWyzOfDhFzG7BStA9tG2F
 ZeEnMlVkVw7B/QCKohA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 clxscore=1011 phishscore=0 lowpriorityscore=0 bulkscore=0
 priorityscore=1501 impostorscore=0 adultscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300079

From: "Cen Zhang (Microsoft Security FORGE Labs)" <cenzhang@linux.microsoft.com>

[ Upstream commit b5ec6c462aab1062cf5d1e667ba7c6442f737055 ]

ksmbd_tree_conn_connect() publishes a new tree connection in
sess->tree_conns with a single reference and returns its pointer to
smb2_tree_connect(). The handler continues to initialize the object and
build the response after publication. A concurrent session logoff can
erase the connection and drop that reference, freeing the object while
the handler still uses it.

BUG: KASAN: slab-use-after-free in smb2_tree_connect+0xe3d/0xf90
  smb2_tree_connect (fs/smb/server/smb2pdu.c:2872)
  handle_ksmbd_work
  process_one_work
  worker_thread
  kthread

After xa_store() succeeds, take a second reference before releasing
tree_conns_lock. The original reference belongs to the xarray entry and
the second belongs to the creating smb2_tree_connect() handler.

Keep the references balanced in every path:

- On normal exit or an error after publication, smb2_tree_connect()
  drops its creator reference. Error cleanup also calls
  ksmbd_tree_conn_disconnect(), which drops the xarray reference only if
  it removes the exact entry.
- SMB2 TREE_DISCONNECT uses the same helper to remove the entry and drop
  its xarray reference. The request's existing lookup reference remains
  owned by the request and is released by the existing cleanup.
- Session LOGOFF removes each entry and drops its xarray reference. If
  it wins the race, later cleanup sees that the entry is gone and does
  not drop that reference again.

To enforce this ownership, claim the disconnected state and erase the
exact entry atomically under tree_conns_lock. This guarantees one drop
for the xarray reference and one drop by each in-flight user, regardless
of which teardown path wins. If logoff removes the entry before
initialization completes, fail the connect instead of marking the
detached object TREE_CONNECTED.

Fixes: 33b235a6e6eb ("ksmbd: fix race condition between tree conn lookup and disconnect")
Reported-by: Xiang Mei (Microsoft) <xmei5@asu.edu>
Cc: AutonomousCodeSecurity@microsoft.com
Cc: stable@vger.kernel.org
Signed-off-by: Cen Zhang (Microsoft Security FORGE Labs) <cenzhang@linux.microsoft.com>
Signed-off-by: Namjae Jeon <linkinjeon@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Juhandré Knoetze <juhandre.knoetze@windriver.com>
---
 fs/ksmbd/mgmt/tree_connect.c | 28 ++++++++++++----------------
 fs/ksmbd/smb2pdu.c           | 34 +++++++++++++++++++---------------
 2 files changed, 31 insertions(+), 31 deletions(-)

diff --git a/fs/ksmbd/mgmt/tree_connect.c b/fs/ksmbd/mgmt/tree_connect.c
index 0b6847f04fcc..367f980c5d00 100644
--- a/fs/ksmbd/mgmt/tree_connect.c
+++ b/fs/ksmbd/mgmt/tree_connect.c
@@ -75,7 +75,7 @@ ksmbd_tree_conn_connect(struct ksmbd_conn *conn, struct ksmbd_session *sess,
 	tree_conn->share_conf = sc;
 	tree_conn->t_state = TREE_NEW;
 	status.tree_conn = tree_conn;
-	atomic_set(&tree_conn->refcount, 1);
+	atomic_set(&tree_conn->refcount, 2);
 
 	ret = xa_err(xa_store(&sess->tree_conns, tree_conn->id, tree_conn,
 			      GFP_KERNEL));
@@ -97,8 +97,10 @@ ksmbd_tree_conn_connect(struct ksmbd_conn *conn, struct ksmbd_session *sess,
 
 void ksmbd_tree_connect_put(struct ksmbd_tree_connect *tcon)
 {
-	if (atomic_dec_and_test(&tcon->refcount))
+	if (atomic_dec_and_test(&tcon->refcount)) {
+		ksmbd_share_config_put(tcon->share_conf);
 		kfree(tcon);
+	}
 }
 
 int ksmbd_tree_conn_disconnect(struct ksmbd_session *sess,
@@ -107,14 +109,18 @@ int ksmbd_tree_conn_disconnect(struct ksmbd_session *sess,
 	int ret;
 
 	write_lock(&sess->tree_conns_lock);
+	if (tree_conn->t_state == TREE_DISCONNECTED ||
+	    xa_load(&sess->tree_conns, tree_conn->id) != tree_conn) {
+		write_unlock(&sess->tree_conns_lock);
+		return -ENOENT;
+	}
+	tree_conn->t_state = TREE_DISCONNECTED;
 	xa_erase(&sess->tree_conns, tree_conn->id);
 	write_unlock(&sess->tree_conns_lock);
 
 	ret = ksmbd_ipc_tree_disconnect_request(sess->id, tree_conn->id);
 	ksmbd_release_tree_conn_id(sess, tree_conn->id);
-	ksmbd_share_config_put(tree_conn->share_conf);
-	if (atomic_dec_and_test(&tree_conn->refcount))
-		kfree(tree_conn);
+	ksmbd_tree_connect_put(tree_conn);
 	return ret;
 }
 
@@ -145,18 +151,8 @@ int ksmbd_tree_conn_session_logoff(struct ksmbd_session *sess)
 	if (!sess)
 		return -EINVAL;
 
-	xa_for_each(&sess->tree_conns, id, tc) {
-		write_lock(&sess->tree_conns_lock);
-		if (tc->t_state == TREE_DISCONNECTED) {
-			write_unlock(&sess->tree_conns_lock);
-			ret = -ENOENT;
-			continue;
-		}
-		tc->t_state = TREE_DISCONNECTED;
-		write_unlock(&sess->tree_conns_lock);
-
+	xa_for_each(&sess->tree_conns, id, tc)
 		ret |= ksmbd_tree_conn_disconnect(sess, tc);
-	}
 	xa_destroy(&sess->tree_conns);
 	return ret;
 }
diff --git a/fs/ksmbd/smb2pdu.c b/fs/ksmbd/smb2pdu.c
index a3b4b09d2281..73c32856d4d1 100644
--- a/fs/ksmbd/smb2pdu.c
+++ b/fs/ksmbd/smb2pdu.c
@@ -2011,6 +2011,7 @@ int smb2_tree_connect(struct ksmbd_work *work)
 	struct ksmbd_session *sess = work->sess;
 	char *treename = NULL, *name = NULL;
 	struct ksmbd_tree_conn_status status;
+	struct ksmbd_tree_connect *tree_conn = NULL;
 	struct ksmbd_share_config *share;
 	int rc = -EINVAL;
 
@@ -2035,9 +2036,10 @@ int smb2_tree_connect(struct ksmbd_work *work)
 		    name, treename);
 
 	status = ksmbd_tree_conn_connect(conn, sess, name);
-	if (status.ret == KSMBD_TREE_CONN_STATUS_OK)
+	if (status.ret == KSMBD_TREE_CONN_STATUS_OK) {
+		tree_conn = status.tree_conn;
 		rsp->hdr.Id.SyncId.TreeId = cpu_to_le32(status.tree_conn->id);
-	else
+	} else
 		goto out_err1;
 
 	share = status.tree_conn->share_conf;
@@ -2069,8 +2071,13 @@ int smb2_tree_connect(struct ksmbd_work *work)
 		status.tree_conn->posix_extensions = true;
 
 	write_lock(&sess->tree_conns_lock);
-	status.tree_conn->t_state = TREE_CONNECTED;
+	if (status.tree_conn->t_state == TREE_DISCONNECTED)
+		status.ret = KSMBD_TREE_CONN_STATUS_ERROR;
+	else
+		status.tree_conn->t_state = TREE_CONNECTED;
 	write_unlock(&sess->tree_conns_lock);
+	if (status.ret != KSMBD_TREE_CONN_STATUS_OK)
+		goto out_err1;
 	rsp->StructureSize = cpu_to_le16(16);
 out_err1:
 	rsp->Capabilities = 0;
@@ -2079,8 +2086,13 @@ int smb2_tree_connect(struct ksmbd_work *work)
 	rsp->ShareFlags = SMB2_SHAREFLAG_MANUAL_CACHING;
 
 	rc = ksmbd_iov_pin_rsp(work, rsp, sizeof(struct smb2_tree_connect_rsp));
-	if (rc)
+	if (rc) {
+		if (status.ret == KSMBD_TREE_CONN_STATUS_OK) {
+			ksmbd_tree_conn_disconnect(sess, status.tree_conn);
+			status.tree_conn = NULL;
+		}
 		status.ret = KSMBD_TREE_CONN_STATUS_NOMEM;
+	}
 
 	if (!IS_ERR(treename))
 		kfree(treename);
@@ -2116,6 +2128,9 @@ int smb2_tree_connect(struct ksmbd_work *work)
 	if (status.ret != KSMBD_TREE_CONN_STATUS_OK)
 		smb2_set_err_rsp(work);
 
+	if (tree_conn)
+		ksmbd_tree_connect_put(tree_conn);
+
 	return rc;
 }
 
@@ -2210,17 +2225,6 @@ int smb2_tree_disconnect(struct ksmbd_work *work)
 
 	ksmbd_close_tree_conn_fds(work);
 
-	write_lock(&sess->tree_conns_lock);
-	if (tcon->t_state == TREE_DISCONNECTED) {
-		write_unlock(&sess->tree_conns_lock);
-		rsp->hdr.Status = STATUS_NETWORK_NAME_DELETED;
-		err = -ENOENT;
-		goto err_out;
-	}
-
-	tcon->t_state = TREE_DISCONNECTED;
-	write_unlock(&sess->tree_conns_lock);
-
 	err = ksmbd_tree_conn_disconnect(sess, tcon);
 	if (err) {
 		rsp->hdr.Status = STATUS_NETWORK_NAME_DELETED;
-- 
2.43.0

