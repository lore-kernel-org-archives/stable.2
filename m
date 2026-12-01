Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.166.238
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796148331;
	b=FK7Y76KuHvlnXxWH9+ZdIoX1DxlkNsxIjCoUR373sqCoRyiEzuwYHJ+6vQy8FUKIUU9O
	 dky/74ZYJDF+8VTUq4Hzm7lS2lYXgwsGbkCpV4Ok9Q1isa88DqfqaLBBqsNAXYQcV0nCf
	 GxyIZc1KI4hX8SsiE7/i6HBaP1WDs7ho9+/SqOVKQKN6SkZPa+4ByPTd1vWxAt20GK+QO
	 9Z6nOeGsFay6bQFrTFnVT6cOEo81EkMVSwNBoCYHLdNpNuoE5eO7a2/odA3qvLA+Lo+7R
	 yotYH+/2O4Kgc6I0aKQZYQfjobe7sGz5sD/mkDCYL91gqPNt6/w+GKMiMtLd+Vne9tA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796148331;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Message-ID:Date:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:Organization:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-LD-Processed:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-OriginatorOrg:X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=XKJOC3VbYH3UQ+r0831lkjFH1HDyl47bhYtdlPyO7f0=;
	b=sf4i/qc5rF3ePuEEzSze3aGywRj7hM+PTZFf5N7Xwst0DIWf2mfXJQt+vTLZV0e5JvvI
	 ihJr+ez6SbFdKRucuJ37uF1E1z0z00rdU7SoNgvHZmksIIkEzK4d7G3e+2aH1D0TjXk2B
	 TBes7mVbEbG8+8m8n1of8rwRS8crUmB/qr8IZFiqM/YC/C1ZR2jB9fKZ6kEmys2E/qsKs
	 L2aaRqO6rpUdAry1oIEzIEwPtb5kJMbmwQBKVsNH+MWx9LhmGqK/K/x1MbFFNpQ0rQOl7
	 IlW/jyG8+MVDQq9XYuLfFdRaNQPqk/05+QQRg2NfX5169wxq3TxAVqw7jfzustC7lwA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=windriver.com;
	spf=pass smtp.mailfrom=windriver.com;
	dkim=pass header.d=windriver.com header.i=@windriver.com header.a=rsa-sha256 header.s=PPS06212021 header.b="COPKr/tK";
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.166.238
Received: from mx0a-0064b401.pphosted.com (mx0a-0064b401.pphosted.com [205.220.166.238])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CA58606A320
	for <stable@vger.kernel.org>; Tue,  1 Dec 2026 18:05:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CA58606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=windriver.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=windriver.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=windriver.com header.i=@windriver.com header.a=rsa-sha256 header.s=PPS06212021 header.b=COPKr/tK
Received: from pps.filterd (m0250809.ppops.net [127.0.0.1])
	by mx0a-0064b401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F7Im12991388;
	Tue, 1 Dec 2026 10:05:11 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=windriver.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	PPS06212021; bh=XKJOC3VbYH3UQ+r0831lkjFH1HDyl47bhYtdlPyO7f0=; b=
	COPKr/tKDESGu8e5ozzEdFphnf/1A7BUVNxZvA2PefyRDwTPlCptewSglHMTs429
	sDl8B2mnf9tJIku7An1Av5+ng6kp/nTxw2AndxV7g/j34sH68RqYihEe7VzDHn4s
	5NSl91hvo469h4qUmau2eA07lxcyw394eIhZ4q5tdg37S0z8cKx0Cn/ODi9O7JGn
	SSg05rp3l0TCp+MqyK1DYio66TjvZE0Vv7zfE00Iizm3ecbOfSG4HJGifc4fV5DF
	yoawdsJ952WdpiR7uVivOEiZAmUu0wjrbEO+0bfBU7qfLwOT3aHmr+Ct+SqjKsjR
	DYO49cxL02IaGzjZsp6z6g==
Received: from ph7pr06cu001.outbound.protection.outlook.com (mail-westus3azon11020102.outbound.protection.outlook.com [52.101.201.102])
	by mx0a-0064b401.pphosted.com (PPS) with ESMTPS id 4j7ybhvwdy-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 01 Dec 2026 10:05:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tPKlMLidIfIpMwNbivXI34e3JVPWMP9QtvVYuUWM/Zf3AQ9h4wWEYwWmOPGuWr/AJcr8ql/RhtgrU8h4Fd0vKkc6yrSiX4QW2PJgb4qoD3w/6xTvgwNOzTtN9SDbmV2p+Z7Op/cceVfwYjLXt8IA8S1/92wr1mp7dTxawprTbcFdqIJu7w7EmQJCV55Hcavr8HxjR9+GSGQVohF4ua7gZTlYsyNqJzeUJJ3q6PcehasjushCRzsbQ2twvQH9NFmfkJP2I97dJGJ8fwgwrrsZQ2bnteMH7y+vA7XU/Nq4PzOnqksUg/4PWAlTUwT+UPJYo33zDe+H1aMOsHVMjMShVg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=XKJOC3VbYH3UQ+r0831lkjFH1HDyl47bhYtdlPyO7f0=;
 b=LOu7qSv1C9bDzD19rxrAYKmY69lkrxVbWI29Qx9Qap8GF1f+/vqKaA3ATcJ4kdA3WgDuxknDPJaKZp6F5NRaRb7OFTeH+2s1Z6kBS7dUY6EQYps0hXwXMxjij+iIbBw+5jpD44ZIFbcGQo6X/XnImRgNYZVcJTxmUElUWDDc7AyKOWlPZOc1CmQMPPAWEggLWE5/Os9CI4uL+axw2BOM7idHwFKvpqQB+Dwo/r5BANmcv51UjuQ+Ig5iTh2gkns2oSp94Ez3C0JRxAHYWnqgvYLLZEHkqPBviB4lVhypdRIdWDusGOjhUOBW5PYgRvux+bSH9REYJ0w+zu12h49ntw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=windriver.com; dmarc=pass action=none
 header.from=windriver.com; dkim=pass header.d=windriver.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=windriver.com;
Received: from SJ2PR11MB7547.namprd11.prod.outlook.com (2603:10b6:a03:4cd::22)
 by PH0PR11MB7709.namprd11.prod.outlook.com (2603:10b6:510:296::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Tue, 1 Dec
 2026 18:04:58 +0000
Received: from SJ2PR11MB7547.namprd11.prod.outlook.com
 ([fe80::75e4:2202:1768:6ca3]) by SJ2PR11MB7547.namprd11.prod.outlook.com
 ([fe80::75e4:2202:1768:6ca3%4]) with mapi id 15.21.0662.007; Tue, 1 Dec 2026
 18:04:56 +0000
Message-ID: <f1a4ed60-1735-46f2-870f-bffb1730c237@windriver.com>
Date: Tue, 1 Dec 2026 13:04:53 -0500
User-Agent: Betterbird (Linux)
Subject: Re: [PATCH v5.15.y 1/1] ksmbd: fix tree connection use-after-free in
 smb2_tree_connect()
To: =?UTF-8?Q?Juhandr=C3=A9_Knoetze?= <juhandre.knoetze@windriver.com>
Cc: lpd-eng-osc@windriver.com,
        "Cen Zhang (Microsoft Security FORGE Labs)" <cenzhang@linux.microsoft.com>,
        Xiang Mei <xmei5@asu.edu>, AutonomousCodeSecurity@microsoft.com,
        stable@vger.kernel.org, Namjae Jeon <linkinjeon@kernel.org>,
        Sasha Levin <sashal@kernel.org>
References: <20261130195729.262623-1-juhandre.knoetze@windriver.com>
 <20261130195729.262623-2-juhandre.knoetze@windriver.com>
Content-Language: en-US
From: Dmitriy Korovkin <dmitriy.korovkin@windriver.com>
Organization: Wind River Systems
In-Reply-To: <20261130195729.262623-2-juhandre.knoetze@windriver.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: YT4PR01CA0206.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:ad::16) To SJ2PR11MB7547.namprd11.prod.outlook.com
 (2603:10b6:a03:4cd::22)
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
X-MS-TrafficTypeDiagnostic: SJ2PR11MB7547:EE_|PH0PR11MB7709:EE_
X-MS-Office365-Filtering-Correlation-Id: ac71a462-14f0-4b16-c35e-08df4fd59b5d
X-LD-Processed: 8ddb2873-a1ad-4a18-ae4e-4644631433be,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|366016|1800799024|23010399003|11063799006|4143699003|6133799003|261009223027099003|18002099003|22082099003|56012099006|10067099003|261028144727099003|261026121527099003|261102124527099003|261026140227099003|261022105027099003|261021121427099003|261022075727099003|261102123227099003|261021123027099003;
X-Microsoft-Antispam-Message-Info:
	Ojxgdxb0p9DDRDMJiimIkc5dAfmUONViaO/qEbA8whFvNfRvrMnb7aazV9KysKaJF5ZvulNj+3K+LR0PoAVBNC5UVlAxH+bSbpoNcoT/Pn5Ppfbn242Z/2LgaeLGu4+BvvqgSUlxN84pw45S06b9aGI8i/x1PKPNHLZ3sEfTzEvKEpHvVQCON6riRlXfwZmYgjzKQfvGeUJT6rg9Z2ab/kXGMWHbCFioV13WcLRnUk9ZLwHMu5LgGsRzOKX1pLxkXBrMIUIEKJ7RUTpst2NLNBi+jXDqYlwsO5s2uJqB+C8OS6pQdj1isNgoP/kzDajxDP0IywTS+u05p7sbUfhYWDJKV5KDTal0sc3L+D8Yu3pIMliu+slz2tNBangOA712ec1nawTeiYO+OeF4h/4nVHsUdra15QyVSb5yUpWMKJpfuOjyGQd+KiTHGKM4JmtNGJnu/Up7zWBrnEqGHO+S03/JHIKLGp1+zPcYeiRa4aomNIrRUrclICzLQTkmJhRasqP/CgCaKEWANkDZdpROCnFnWmAvmyG8l8W2FJf9NFPMY5+mvSUThdp3KWCSE8XVi07aC3JIowJmqLYwx49I5zeUXvM/iAA8TLHVw/Yz72j8hUZOAVogyQ1VPVGEHm1t/w9nzNZKOaydeNHUs+bZG7ktEGg/cQxNn77tWvyWBR0=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ2PR11MB7547.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(1800799024)(23010399003)(11063799006)(4143699003)(6133799003)(261009223027099003)(18002099003)(22082099003)(56012099006)(10067099003)(261028144727099003)(261026121527099003)(261102124527099003)(261026140227099003)(261022105027099003)(261021121427099003)(261022075727099003)(261102123227099003)(261021123027099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?aER4QnNGeCszRTEyRjMvS25POUhKREJVM0hodVdBekdlU0MvZVJBYkM0eUZu?=
 =?utf-8?B?ZTQ1ZGpBL2grSWJxN3Z1TlJHU3p2Y3JrOVFRSGY2RFFWcDRkUnBxZGhyRkdM?=
 =?utf-8?B?aGh6V1NMTWRROS9PbHY4K3lQaUIvSnNNcFZvSmVORXNzOWlSWDlPUklIdWxP?=
 =?utf-8?B?NHd6VnFOYVBoc091VVFCUjduSVlMUDZEUWFyQ2F4L05FdHBQQWdoS0IySlkv?=
 =?utf-8?B?S1hGb1oxcm5XWFAxN1JWMVJ5OFpUeGl3eFcxYWZvK3ZmSTl6UG1GKzdNbmRX?=
 =?utf-8?B?WlB4RERZWjB3Q1dLWmp2dFgvd2FQaDRNQitzZmdnZnF4VVZzaXVESlZSbDdS?=
 =?utf-8?B?cm5pSlpBbG0wU3NPbzNUWlFENnBqUU00YlNUUXVZbkpuQ3FjbURsVXMwckgy?=
 =?utf-8?B?TEtQc0ZiVmJEM2N6UWpSQ0plcnExZEQ3RjZwckpnWDRsaHN5ZS9ESUdacTZ3?=
 =?utf-8?B?UjVibVhpTVJWWnkxNFVIcFhZOXI3ZUlwd1g1MUVHa3NaU0wvcVJhN20zRm53?=
 =?utf-8?B?c2xlRDhGcTNUaFh0SmFWN1JBRW9sYUFNMHRIdkdDdThoWHhzQkVWTU5SdzRj?=
 =?utf-8?B?UWZFZU1SOWJSb3ZJVllXWGUwSTlaeFEyMzd3S05aUk8vREpseklKNzg5T24x?=
 =?utf-8?B?dUhkdGFUakRCZk9MV0o0aExwTHhXbEduQlBmTmx0aEdCVDNzL0ozT3B6bm5X?=
 =?utf-8?B?WkMrV0c0dGpqRzhkcXR2aWtISzM5Zk1LQUF6MnR6WjhoM3NHd2p3cGx5R25O?=
 =?utf-8?B?N1FodmlFYk42VjllMlJsNkdNb0VNZDFjTUxhTTdMOW5NQkt3TDc2NEZzdGE3?=
 =?utf-8?B?K3hIMWtIZ2w3bW1Bc0htc0toTEJNQUdvOUxUakIraHRHMVNzSFVNMC9HZytR?=
 =?utf-8?B?Qm9PWlM5RWF2YzJkdlZPK3ZGa1g1SUowZFY5TkJtVENIQjV3K29uaXFWM0Vj?=
 =?utf-8?B?ZnR1QU44MVJsNTZmY2c0NUU4cFM5d083WDJVcmFRc0RvYW5maGtIK3dVZFZx?=
 =?utf-8?B?VVZVb2dlcEdKRWs3Z1g5R2dOWmxDTWh5RnFtK05pckJ0UmFDeE1ydkRyeCtm?=
 =?utf-8?B?U3NzSmtvME9DRW9oQS9ia2NLR2N5eXhGbGpQbHBZb0dkSFMyM01jWjIzbCsr?=
 =?utf-8?B?Nkdaa2x2U2JybWhqNEdmb0dCSmdtL1crcGpSSEFqdEZTMDNiWDlyVE5NV2tH?=
 =?utf-8?B?T2IwYTVZWUFlbThiNll0VjFZOHoxdm9JSjRRTysyV2p3Q215ZWY4c0YwV0x5?=
 =?utf-8?B?eGNXbWJvK3luaDltVWxzdWNaOHJMKy84NmJmZENLZW1ZZGkwWS9ZaDhXaGNF?=
 =?utf-8?B?UE9WMDNrZ3QzTVplOTdWUjFjWkpNTi9Za1BTTVVudmQwQW1IK2R2Tjg1eEg2?=
 =?utf-8?B?R0VLRG5lWWxLalBPbTl0OWFUQ2p2QTcxYWlJWmM4QStDQnpHWUQ0ZTdBSW92?=
 =?utf-8?B?RHhnT1BJMVlOVUZOTHgxcE5Fck0vZkZ6UG5TajVPaU9UVnE4YTcwSFprd2Jw?=
 =?utf-8?B?NVNNL3YrYXNYWFhid1NRQi9MSkVVTHltaUV2L3dpbElZUkFpb1RTNENnR01Q?=
 =?utf-8?B?MGxlWUNWdjVsSkdLR0xUOWNqR05jZTdEUG1Hd3RYMzZtNGdlYVBjaGRRd0I4?=
 =?utf-8?B?VnhnR1RJdzdlaGtYNGxGQU5aUm9pSnJaS2dXYml6YVBGa1JULytmdythTFRy?=
 =?utf-8?B?RVpqVXJ1NUhnNTNhTHVudjB4Q3NRT0p5cG85L1VPR3Uxa1Evb1UwR1FnWm5F?=
 =?utf-8?B?YjM0VzA2MTNmYlV0bXJDN0FKbis2YStzYThVc1ljV055WElrTVplWEoxR1M5?=
 =?utf-8?B?L0dSTmdJVGFxTGRMTUJFUjBpQVF6NjJtTTU2dlAwUzltaC9PeU85Tk53Q2tN?=
 =?utf-8?B?RVdkZ1JQbjg3S0VYVHBacDVXckEvSnVWMWVKWVJUajNqMVE0bmc0VEhXQ3Zu?=
 =?utf-8?B?MFpxMUViNkpJY0ZyWjBtcjNzcXZRUmJKQ0xqQWI1djFIS1dWdzBrOVRXRE5X?=
 =?utf-8?B?REJuemtWTXgyTW55M1FycWJpdFpXY3NETUdYbTlwakJKMGFLb1BsN1FPRE50?=
 =?utf-8?B?d2dvUW53Y1hyNVljam1QM2FOaVRSRGVGYlZsUENUSi9DeU1RbGZlb1dCdGxy?=
 =?utf-8?B?NTZRU1ZJc0J1ZURucmVqY290bXhoMy9ZT0pNRnV0UjlwbENrVUNCdFR6cUpj?=
 =?utf-8?B?bUN1N2wrVmZrS3lwYmF5VVBQUm44WFp4ZUxjSWp0WjNYdUduYmp6b09wYlBl?=
 =?utf-8?B?cGVnWFVTdlQxUFBKTnlqTmtIelZxRUdWcHJwMm5hSy9zbE9obkhuMWNPaGp4?=
 =?utf-8?B?WUxyMnFJS0xsNlhhSFI4UG91b1R3a3cxaTkzcHN4eEJJZ2FPalpJRmtJVDNr?=
 =?utf-8?Q?HEfO7Y5of0AiDl1A=3D?=
X-Exchange-RoutingPolicyChecked:
	VYJ70rquR4p1chbGQqF08sqw0BmAS0VSjEldacvCeCsVodsl9hDWdzta7dSEjgYSBQIhFQfEckszfmZLLx6SRjyR04iPqgkoQH494ZMTZ67BthYfF07mXJ74yjSUzDHyZJIL1IbpkZNmruT0wZnZj2JTdYgoL/xXMjT5/fGia4IdoQxGCfb5FY7HSRl3HR3cuJqIaC7tpDqTKucLd0Trd6IbzeqRUx07mZP/YHVhkG60/rZVXCeOFAz5GdxzP01PS9F2muaGHbwCPJOINggH182kxAPdd8uqwFzG/4I70ZrQ9WxirHm8XTJQwEO8lzvvu2IIUHrFifUFJb471VE7kQ==
X-OriginatorOrg: windriver.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ac71a462-14f0-4b16-c35e-08df4fd59b5d
X-MS-Exchange-CrossTenant-AuthSource: SJ2PR11MB7547.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 18:04:56.4931
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 8ddb2873-a1ad-4a18-ae4e-4644631433be
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: JrvcBhVyQfXpm1e6ydQwO/L7WZrZd8FrodBfYQSHpo/6upMfqOqODlwuIvAe3lGrA1zCv1w0QHjdeXdxdSJ27Pul8Y6g6aRgcxrprzrNT2Y=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR11MB7709
X-Authority-Analysis: v=2.4 cv=TbEDJhQh c=1 sm=1 tr=0 ts=6b0f0c57 cx=c_pps
 a=5886/XAhn54D+t2DuUGJPw==:117 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19
 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19
 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=bi6dqmuHe4P4UrxVR6um:22 a=iKiJcTA2PjBS6x5JeXcw:22
 a=yMhMjlubAAAA:8 a=VwQbUJbxAAAA:8 a=t7CeM3EgAAAA:8 a=oM5k_oWBwbFFOMDl-sEA:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10 a=FdTzh2GWekK77mhwV6Dw:22
X-Proofpoint-ORIG-GUID: fLHWoqSylLFgSaRz_VRUavVhJ7ynaikj
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA3MSBTYWx0ZWRfX0D04ElhrmIka
 N+uBzO1ogxktk4jAIMROWWQsmd9n6HtC7S6xkIVwAI589czyDAp6JVXlm1zaxnaAD/8uu1+pzNi
 owCgBi1qjzY8oibuSGZquznyIKh4NjiNCgkflhI1TPWnhcfSZAvy0L/Db058bBLlLPgpsvcLLAh
 7r62qipj/PRVJPotKYN9vLMTxm9P0Fik8q/8Z2wL/2FEIszYXSu6y985IWIjHWxUabhvoNKBaqe
 rmi6Tsjoa7UoPlGaGZg469wy1R8i2HDXVKv+iK3DmblslyidPiCWp+ZM61ToUlFGdvpwP+t8iTx
 LHFNeZ2URx3ixUisZLPQ5epVDTSgMxWBGxeAUysWfr90UZgtnbNDVs8ZNZbrFPsRwySpp3HY5aY
 GVSxKKpVIgE13XS35jOxT4G78i4gR0N6QF4mPiLVUGTubaznyDbggk75YtCRo0Ztgct32UEDbs3
 s3sb6Oy5g4zMGRKYNOg==
X-Proofpoint-GUID: fLHWoqSylLFgSaRz_VRUavVhJ7ynaikj
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA3MSBTYWx0ZWRfX2+0XjEqUHrGW
 eQVCf2fSEufDQNxYhcFk9tmNt+UOYYgh+GhRfJFuGUGxZ1MGKOOHE657kjqH8en/F6YHcgFEWhZ
 Fq5kv9tntlZ51ki0+QAHYtdBsFK6qoOXoAzmvsxClPnid2rKsOsg
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 priorityscore=1501 bulkscore=0 adultscore=0
 suspectscore=0 clxscore=1011 malwarescore=0 lowpriorityscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010071

GK, merged.

Thank you.

Dmitriy Korovkin

On 2026-11-30 14:57, Juhandré Knoetze wrote:
> From: "Cen Zhang (Microsoft Security FORGE Labs)" <cenzhang@linux.microsoft.com>
> 
> [ Upstream commit b5ec6c462aab1062cf5d1e667ba7c6442f737055 ]
> 
> ksmbd_tree_conn_connect() publishes a new tree connection in
> sess->tree_conns with a single reference and returns its pointer to
> smb2_tree_connect(). The handler continues to initialize the object and
> build the response after publication. A concurrent session logoff can
> erase the connection and drop that reference, freeing the object while
> the handler still uses it.
> 
> BUG: KASAN: slab-use-after-free in smb2_tree_connect+0xe3d/0xf90
>    smb2_tree_connect (fs/smb/server/smb2pdu.c:2872)
>    handle_ksmbd_work
>    process_one_work
>    worker_thread
>    kthread
> 
> After xa_store() succeeds, take a second reference before releasing
> tree_conns_lock. The original reference belongs to the xarray entry and
> the second belongs to the creating smb2_tree_connect() handler.
> 
> Keep the references balanced in every path:
> 
> - On normal exit or an error after publication, smb2_tree_connect()
>    drops its creator reference. Error cleanup also calls
>    ksmbd_tree_conn_disconnect(), which drops the xarray reference only if
>    it removes the exact entry.
> - SMB2 TREE_DISCONNECT uses the same helper to remove the entry and drop
>    its xarray reference. The request's existing lookup reference remains
>    owned by the request and is released by the existing cleanup.
> - Session LOGOFF removes each entry and drops its xarray reference. If
>    it wins the race, later cleanup sees that the entry is gone and does
>    not drop that reference again.
> 
> To enforce this ownership, claim the disconnected state and erase the
> exact entry atomically under tree_conns_lock. This guarantees one drop
> for the xarray reference and one drop by each in-flight user, regardless
> of which teardown path wins. If logoff removes the entry before
> initialization completes, fail the connect instead of marking the
> detached object TREE_CONNECTED.
> 
> Fixes: 33b235a6e6eb ("ksmbd: fix race condition between tree conn lookup and disconnect")
> Reported-by: Xiang Mei (Microsoft) <xmei5@asu.edu>
> Cc: AutonomousCodeSecurity@microsoft.com
> Cc: stable@vger.kernel.org
> Signed-off-by: Cen Zhang (Microsoft Security FORGE Labs) <cenzhang@linux.microsoft.com>
> Signed-off-by: Namjae Jeon <linkinjeon@kernel.org>
> Signed-off-by: Sasha Levin <sashal@kernel.org>
> Signed-off-by: Juhandré Knoetze <juhandre.knoetze@windriver.com>
> ---
>   fs/ksmbd/mgmt/tree_connect.c | 28 ++++++++++++----------------
>   fs/ksmbd/smb2pdu.c           | 34 +++++++++++++++++++---------------
>   2 files changed, 31 insertions(+), 31 deletions(-)
> 
> diff --git a/fs/ksmbd/mgmt/tree_connect.c b/fs/ksmbd/mgmt/tree_connect.c
> index 0b6847f04fcc..367f980c5d00 100644
> --- a/fs/ksmbd/mgmt/tree_connect.c
> +++ b/fs/ksmbd/mgmt/tree_connect.c
> @@ -75,7 +75,7 @@ ksmbd_tree_conn_connect(struct ksmbd_conn *conn, struct ksmbd_session *sess,
>   	tree_conn->share_conf = sc;
>   	tree_conn->t_state = TREE_NEW;
>   	status.tree_conn = tree_conn;
> -	atomic_set(&tree_conn->refcount, 1);
> +	atomic_set(&tree_conn->refcount, 2);
>   
>   	ret = xa_err(xa_store(&sess->tree_conns, tree_conn->id, tree_conn,
>   			      GFP_KERNEL));
> @@ -97,8 +97,10 @@ ksmbd_tree_conn_connect(struct ksmbd_conn *conn, struct ksmbd_session *sess,
>   
>   void ksmbd_tree_connect_put(struct ksmbd_tree_connect *tcon)
>   {
> -	if (atomic_dec_and_test(&tcon->refcount))
> +	if (atomic_dec_and_test(&tcon->refcount)) {
> +		ksmbd_share_config_put(tcon->share_conf);
>   		kfree(tcon);
> +	}
>   }
>   
>   int ksmbd_tree_conn_disconnect(struct ksmbd_session *sess,
> @@ -107,14 +109,18 @@ int ksmbd_tree_conn_disconnect(struct ksmbd_session *sess,
>   	int ret;
>   
>   	write_lock(&sess->tree_conns_lock);
> +	if (tree_conn->t_state == TREE_DISCONNECTED ||
> +	    xa_load(&sess->tree_conns, tree_conn->id) != tree_conn) {
> +		write_unlock(&sess->tree_conns_lock);
> +		return -ENOENT;
> +	}
> +	tree_conn->t_state = TREE_DISCONNECTED;
>   	xa_erase(&sess->tree_conns, tree_conn->id);
>   	write_unlock(&sess->tree_conns_lock);
>   
>   	ret = ksmbd_ipc_tree_disconnect_request(sess->id, tree_conn->id);
>   	ksmbd_release_tree_conn_id(sess, tree_conn->id);
> -	ksmbd_share_config_put(tree_conn->share_conf);
> -	if (atomic_dec_and_test(&tree_conn->refcount))
> -		kfree(tree_conn);
> +	ksmbd_tree_connect_put(tree_conn);
>   	return ret;
>   }
>   
> @@ -145,18 +151,8 @@ int ksmbd_tree_conn_session_logoff(struct ksmbd_session *sess)
>   	if (!sess)
>   		return -EINVAL;
>   
> -	xa_for_each(&sess->tree_conns, id, tc) {
> -		write_lock(&sess->tree_conns_lock);
> -		if (tc->t_state == TREE_DISCONNECTED) {
> -			write_unlock(&sess->tree_conns_lock);
> -			ret = -ENOENT;
> -			continue;
> -		}
> -		tc->t_state = TREE_DISCONNECTED;
> -		write_unlock(&sess->tree_conns_lock);
> -
> +	xa_for_each(&sess->tree_conns, id, tc)
>   		ret |= ksmbd_tree_conn_disconnect(sess, tc);
> -	}
>   	xa_destroy(&sess->tree_conns);
>   	return ret;
>   }
> diff --git a/fs/ksmbd/smb2pdu.c b/fs/ksmbd/smb2pdu.c
> index a3b4b09d2281..73c32856d4d1 100644
> --- a/fs/ksmbd/smb2pdu.c
> +++ b/fs/ksmbd/smb2pdu.c
> @@ -2011,6 +2011,7 @@ int smb2_tree_connect(struct ksmbd_work *work)
>   	struct ksmbd_session *sess = work->sess;
>   	char *treename = NULL, *name = NULL;
>   	struct ksmbd_tree_conn_status status;
> +	struct ksmbd_tree_connect *tree_conn = NULL;
>   	struct ksmbd_share_config *share;
>   	int rc = -EINVAL;
>   
> @@ -2035,9 +2036,10 @@ int smb2_tree_connect(struct ksmbd_work *work)
>   		    name, treename);
>   
>   	status = ksmbd_tree_conn_connect(conn, sess, name);
> -	if (status.ret == KSMBD_TREE_CONN_STATUS_OK)
> +	if (status.ret == KSMBD_TREE_CONN_STATUS_OK) {
> +		tree_conn = status.tree_conn;
>   		rsp->hdr.Id.SyncId.TreeId = cpu_to_le32(status.tree_conn->id);
> -	else
> +	} else
>   		goto out_err1;
>   
>   	share = status.tree_conn->share_conf;
> @@ -2069,8 +2071,13 @@ int smb2_tree_connect(struct ksmbd_work *work)
>   		status.tree_conn->posix_extensions = true;
>   
>   	write_lock(&sess->tree_conns_lock);
> -	status.tree_conn->t_state = TREE_CONNECTED;
> +	if (status.tree_conn->t_state == TREE_DISCONNECTED)
> +		status.ret = KSMBD_TREE_CONN_STATUS_ERROR;
> +	else
> +		status.tree_conn->t_state = TREE_CONNECTED;
>   	write_unlock(&sess->tree_conns_lock);
> +	if (status.ret != KSMBD_TREE_CONN_STATUS_OK)
> +		goto out_err1;
>   	rsp->StructureSize = cpu_to_le16(16);
>   out_err1:
>   	rsp->Capabilities = 0;
> @@ -2079,8 +2086,13 @@ int smb2_tree_connect(struct ksmbd_work *work)
>   	rsp->ShareFlags = SMB2_SHAREFLAG_MANUAL_CACHING;
>   
>   	rc = ksmbd_iov_pin_rsp(work, rsp, sizeof(struct smb2_tree_connect_rsp));
> -	if (rc)
> +	if (rc) {
> +		if (status.ret == KSMBD_TREE_CONN_STATUS_OK) {
> +			ksmbd_tree_conn_disconnect(sess, status.tree_conn);
> +			status.tree_conn = NULL;
> +		}
>   		status.ret = KSMBD_TREE_CONN_STATUS_NOMEM;
> +	}
>   
>   	if (!IS_ERR(treename))
>   		kfree(treename);
> @@ -2116,6 +2128,9 @@ int smb2_tree_connect(struct ksmbd_work *work)
>   	if (status.ret != KSMBD_TREE_CONN_STATUS_OK)
>   		smb2_set_err_rsp(work);
>   
> +	if (tree_conn)
> +		ksmbd_tree_connect_put(tree_conn);
> +
>   	return rc;
>   }
>   
> @@ -2210,17 +2225,6 @@ int smb2_tree_disconnect(struct ksmbd_work *work)
>   
>   	ksmbd_close_tree_conn_fds(work);
>   
> -	write_lock(&sess->tree_conns_lock);
> -	if (tcon->t_state == TREE_DISCONNECTED) {
> -		write_unlock(&sess->tree_conns_lock);
> -		rsp->hdr.Status = STATUS_NETWORK_NAME_DELETED;
> -		err = -ENOENT;
> -		goto err_out;
> -	}
> -
> -	tcon->t_state = TREE_DISCONNECTED;
> -	write_unlock(&sess->tree_conns_lock);
> -
>   	err = ksmbd_tree_conn_disconnect(sess, tcon);
>   	if (err) {
>   		rsp->hdr.Status = STATUS_NETWORK_NAME_DELETED;

