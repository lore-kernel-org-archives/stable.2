Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.192.121
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798044757;
	b=01mzDL88ceAYyX8d6zgir05flsAbD1deX5tbOZluc1WyjYdK/K2KoZjUbXb2dBdZhq1b
	 roM/BJYm73vGCCBItV2mc3+IbcLNYC53kuzSanHfUI9EHGSzSQtdU3o8KzmcsC2lNWbgD
	 ZhOKyIzmPivgPMqAL7eXkmfVhDAiYTVl+o65WeGZjcGtg7x4V3ioSgySVdKpPqH1wHjiG
	 qI5Yj+yXsuZdQclhXh/89Xk0ndKWRALptQ1e/XS3N46En53A8QuRTA8mRrkGcJzE0maI8
	 hf0U8vxzVtqkybJs4bWqxklHR+nvs6SkwXX5lD7Tbg5YPf8VM6sBHWwFsnSdrCfL8AA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798044757;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=SoUD7ailKm0/gOsKV2V1T6s59TExOIjn8XfDYIM3eFE=;
	b=n3MNtuo52Vnu5WVQ3K/aLCE9TCds5JkaaqSh+GtAh9FEQljOr8qfiirXCsJ7Ax/s9W0E
	 qIJBx+uk+npGG6blJWLZnGVkj7hY/y2fK3MP7V5XabV9WXnIDh0+yd57PyHTzqmmyL3dn
	 GbsWjU5UxU7iQn0halodSsC9eSEQxnoPX4VYhCf9t0MAJyt2tD6CcifoGUBBfc+gOcM7h
	 3Bu209H/LZT9NnpxMB7ERXvJAKk39VmaVo0jSpsfaGlnsuxwQ98xyHi5rD9ugAK37qO+l
	 aRFa7nHy/WrmLX2XG7dBSPvFDzgWp/CO+qNfZKjgM8kMJm0zbLhr/GdiG1rJTPVLl6A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=efficios.com;
	spf=pass smtp.mailfrom=efficios.com;
	dkim=pass header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=selector1 header.b=s6y+YDBb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.192.121
Received: from YT5PR01CU002.outbound.protection.outlook.com (mail-canadacentralazon11021121.outbound.protection.outlook.com [40.107.192.121])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73F21606A31A;
	Wed, 23 Dec 2026 16:52:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73F21606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=efficios.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=efficios.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=efficios.com header.i=@efficios.com header.a=rsa-sha256 header.s=selector1 header.b=s6y+YDBb
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QfkhAv5oUViiiqkMHBw/keSNmFRPpva1HdM+JcKhONV+jren0N0jGz0CsKoawHIVBlE6xz2B1MAi7PdUvBLK1KUAjJpmNO5NjO5jIl+pPjna60JvQmLnJuwzWHP5o+UiwO8JpzlFn/L6gcbYi02WRd8r1y76AGzDd+evPLDOkCbWDqN1sNeksFIUnHXFFYODWF9rfpkC14YT8dNpwDsosGgivGDToQkCnm4kXFU6XqjCEek+A1/XTE5o4VN8mRr246/0/7Z9dxHQ9cmo7peA0/B6Xu7n7DPlJOtRGbDRrI+HPU4DvCh981Bz7Wxpds9zWacmfbK89hpCjSLI5WpimQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=SoUD7ailKm0/gOsKV2V1T6s59TExOIjn8XfDYIM3eFE=;
 b=YG3ol5Zv/zn4PKaFkEOixjXLRaO43eVfjpTc9OSCSK6pic7aGFq7WDeh61ONRgllnBrkQqKSopk0isKLYzeKqRjk3sTc6JAN0pMKhJ+n0FY+eysL5YkB0F2wJMMgrxU17zW4KfD5MQwmHo3/g1vwc/sECxU/Ew8PYPUxbUAj7vkboOM01j8ePkO/sqJS0va57uIz1uXTDNoJQ9N552efI+/Aldx+nz5Gtme/R8ZWR3E7oKDn6kIuK8u+qvOezFfwsw9g0WynDeJL+Owe5xreAZi6jJVDX5EbW4CQGmqF9Evo3s3duiEgDhUR6ztQtZ7fo/PNE96w1aqb6FXdd+qzuQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=efficios.com; dmarc=pass action=none header.from=efficios.com;
 dkim=pass header.d=efficios.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=efficios.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=SoUD7ailKm0/gOsKV2V1T6s59TExOIjn8XfDYIM3eFE=;
 b=s6y+YDBb6fQ0Pb+N9mXMGpEMdCqgjx2+1nDc3ZXc/stiAkSJZg1qpK7v4Hc7S8LiglqKsFKSgtLHp/eiSJyI22T4+EyAuzSAuN/992qD3YPLaV5WeFB8Z1utygTtezxAh6yJPtTbZGxFqXcfi5opDHVo9UmhOmZ0bni0hiJ4U+he/5HxiBcIAV+AcfZ8MhLCHn1Z5nhO4j6PU6INg7ObOVZsyDbjWqwF8SIo/FBZL4hXN3UyYBB9b3+3PCKk9AlNKc2EGyWeVJ/4dzozL+REat5I5ICaqo3S2+93nDoG1J3ULosX7Ms/6Lzft45HuoIupZSk6v3olns9qi7KHUcCpw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=efficios.com;
Received: from YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:1d0::10) by YQBPR01MB10695.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:c01:75::15) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Wed, 23 Dec
 2026 16:52:32 +0000
Received: from YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
 ([fe80::6b9e:a901:67c5:7ddc]) by YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
 ([fe80::6b9e:a901:67c5:7ddc%6]) with mapi id 15.21.0755.012; Wed, 23 Dec 2026
 16:52:32 +0000
Message-ID: <f8422cad-3d83-4416-b391-292f996da156@efficios.com>
Date: Wed, 23 Dec 2026 11:52:31 -0500
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 08/16] LoongArch: membarrier: Add full memory barrier
 in switch_mm()
To: Huacai Chen <chenhuacai@kernel.org>
Cc: Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>,
 WANG Xuerui <kernel@xen0n.name>, "Paul E. McKenney" <paulmck@kernel.org>,
 loongarch@lists.linux.dev, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
References: <20261127185822.158216-1-mathieu.desnoyers@efficios.com>
 <20261127185822.158216-9-mathieu.desnoyers@efficios.com>
 <CAAhV-H7b5trXwZX6tUMz3DbMAS+vz9xKr0M5Hz0PQc1VsN9vLw@mail.gmail.com>
 <ee333f31-f0c4-40a1-9a85-f58db3263818@efficios.com>
 <CAAhV-H4ybY_k2Erf1AQgOLXn0-MGSW5kosF+K3K2S7vuixtB0Q@mail.gmail.com>
 <054ad46a-46bd-4e04-8479-4bc3b19637fb@efficios.com>
 <CAAhV-H4fKNpx2UXiPXM=rLrgVkcx0zNWLPqArWoKQcRFa06hZg@mail.gmail.com>
From: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Content-Language: en-US
In-Reply-To: <CAAhV-H4fKNpx2UXiPXM=rLrgVkcx0zNWLPqArWoKQcRFa06hZg@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: YQZPR01CA0190.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:c01:8b::17) To YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:1d0::10)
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
X-MS-TrafficTypeDiagnostic: YT6PR01MB491026:EE_|YQBPR01MB10695:EE_
X-MS-Office365-Filtering-Correlation-Id: d102c725-78d2-4bda-de8d-08df6115230a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|22082099003|18002099003|10067099003|261021121427099003|261021123027099003|261028144727099003|261102123227099003|261022105027099003|261026121527099003|261026140227099003|6133799003|56012099006|4143699003;
X-Microsoft-Antispam-Message-Info:
	iddFeVVGv6h7AFFxKQNoWa/rr86SVn8LNZWj88is2dSTl85N9Dx2RU8DgphZsNumM6sGG9Lr6KmsyYGrJDHR2CijMISBAYWRwIgDEkptcdq9VkmYbQ4kZzFYWJKBcjEqZyVIsmKUGbSZIeOHfjRxM69dHLgfHASFV2NL7RkjMq3vdhG7boubRF0GnPR4DPSEB2CkTqu36DOsdJwkoRoTET23DgG0WqGpLK63Pq+BYiy1YOj7BvtRt1AUAeofekh5OV9+snBKxxa4pQTmOf+0V5NSouaYzB1z7ihJEZsn26jCICuU58uX3qLGkR7HhhOzU6xuFr9ycuB9exnrk39ZE/Cfn5v4ByC6OvKD00HMHGpE92I9q35+89FzeSE+YzO/645Mfa+9J/8Wu/u9sFdAu0PGD84p3D02kTfJ8msn1g94XjtcP+FYdyWsp7unnXRceop9TWgkGWSprDOqhBfJXf3DwDRojjPIYvSwYmeRHmY6oP2idZ27S8u763r3VJ557teVvnHxESLvUnbBa1+F4SHNmaQM4j9PCS5ox0fB/b/cy2idYAxNs9DATfH5MLtaDvP/ojdaPgB/x6UIexIfoOzavlXelJNOvutqMl0KNsg=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(22082099003)(18002099003)(10067099003)(261021121427099003)(261021123027099003)(261028144727099003)(261102123227099003)(261022105027099003)(261026121527099003)(261026140227099003)(6133799003)(56012099006)(4143699003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?NHo4cUNvcDVBV2pZV0g5MGJOd3FJSjhKL1ZXYS9HUnhsb3E5NzBPVnQyTk9Y?=
 =?utf-8?B?WkJXQ3pkUDNKUEczU1BaNFBEZHpNcE4wWWRhK3RJbkhYaWRqbHlPQUt2YVQx?=
 =?utf-8?B?ZjF3clBUUnlEMWJOT1JhbWMvTnAvZzNOL0FtcEd5WE1DcUhtQWhib0o3Z3VS?=
 =?utf-8?B?Zkpxenlobnc5bEszUHl0cjN0ZkpSSjQxMHZZZkJGYXRQUkRlQ0RKd3dHNlBI?=
 =?utf-8?B?Q1VDTDI0NEU4TytqUUpudUwveFhvcnhNaDZCellkUzZQYytrN3djb1E3NnBI?=
 =?utf-8?B?YzdMSkYxckNUcENQWHkxRHRNK3NZczlqaE80RFE1dDljbFFNbDJaalV3YVlM?=
 =?utf-8?B?RU43OFpIdzJXLzA5RzJHcTBJdFV6Z3NzSlZUZjFNMnhXU1hBRGc3SHp1Z09F?=
 =?utf-8?B?aXBaRENqU2w4NUpYN1pLaHhSMENvbURyU2IrMjg3VWFJc2lXeEhnd1ZHYzlk?=
 =?utf-8?B?R2t4UkRJMU9reEd2WTFRbFdKMWJacUZkY1RLbGo1UHVCaHg2b1pvd2s0VFpq?=
 =?utf-8?B?T1F6ZzhzSzVrY2FEbFZpREsxelJ5bTI0ZmRFZjczd0R2WXJ0L0p2RTdZQWNE?=
 =?utf-8?B?TlF1K2JuQXpiajJjZHBJSEUwMExTZkowL3I4c0NXNmhSNWRuV1Q1c3p1Q0ZJ?=
 =?utf-8?B?WmFPRDcwa2NqYWRBSWI0QVhua1FMd05Oa3FLQm96T056WEQ5Y2xjNGJLV3VI?=
 =?utf-8?B?cnBtWjBxR1lMTjd6bXBCOEJvYXZJQ0NLZFB4bUVuYkRFMVF4TitYVVdWdlZs?=
 =?utf-8?B?aWpFaXkrNGFMT0JYczg3UG41UUF5NnE0dElLMSs1WWZLaWtGdGZORHZ1SDJW?=
 =?utf-8?B?M3dFVUhnQ3VTNld1UlZiSjN5R1JhSngwSEZBRmNVYStTOHUzcGxuZlRVc0ph?=
 =?utf-8?B?d09vaElTaUd2MzVUY05xRGJJRnNrNjVQY29VVk5vOXVzOUVYbkF0dmVUVk9l?=
 =?utf-8?B?UnlZclRURDlaTFdLKzEyY0RtSHRhTGxCOElMMVAxb2ZsUHd4OUR4VUprR2hn?=
 =?utf-8?B?N0JuVTR3VFNPOTcveXU1eWJJWXhVamZUYUwyb3BjM1ZINEhOKzBvc09ESTYy?=
 =?utf-8?B?Y1ArUU5GUnAra3hOOTFFeXVzNFRyZ3laTGMyNVNNdlJLUGtFS2xIQS96TEJ4?=
 =?utf-8?B?RFNRbUFucEl6Qi9QcVIyRDYzTTFVb1k2SnJkNmJ6MWZNUDNOTlRlZUFNcW5B?=
 =?utf-8?B?OGtiZzRndjVqeHEzTHRvR21YN08xN1ZybERKbVBQRHVQNmdzd2VRdzZpUkp1?=
 =?utf-8?B?YThUT0xVVzNNZ2xDaFIxenMrbEdGa1F1SGRZcTQ4SGgxZWdtUjNjRnJUbFJs?=
 =?utf-8?B?M2lWakRjT3pnSnErbFBzVC8xSytxWHljcGNYZE55RXlBRmE4Q0ZnT2ZkT3ZJ?=
 =?utf-8?B?OGlTRjVMNWpyaWxQdHN5MlpKSTRVbldSQmxTRTFEb1NIaXE3cHhGT2tnZHBv?=
 =?utf-8?B?YWYxQ3BQaFNwbll6NHg3cXVxdXhOY2pKeWdwRTZKUjNSbmM1S3phS2ZCNC9y?=
 =?utf-8?B?SEJINnNtRmViMWYvVmNPVmRUc2VBQkZPTHk4bDRRWS9DKzhyR3IrOXoxbjdz?=
 =?utf-8?B?cVJhNGoybG9ScEFxMDRrUGFobExXVktabzFxVG0xa1Z5UEZObEpwdSs0OVJQ?=
 =?utf-8?B?VEVPTEcwbG1ETDg3STEyaUc4WTk2THh0bmtNVEhBM0hMMW1sWnpPTTcyQjhW?=
 =?utf-8?B?b2Z4WXhyT0F0Q2wzNkd4WGNMNzZES3piNFRXOHVlaGtaVFlnSzNtOVlWT1pu?=
 =?utf-8?B?TkpBbmc2d3ErczNyOG83c3I4b0JLR1pMZTJwMzNoYmZzT3RqZjBDTzU4V0Vn?=
 =?utf-8?B?eWZ0RlhwZmJxUnZNYXhmWEVydFVoNEJRZExSUTE3WDNYaTdhRkNldFU0ekx5?=
 =?utf-8?B?UmVZSFBCZ3l5RlNRRlpwSTc1THhUQVV1eisrVnY3WE5DYllsTkxHYWcvNUxB?=
 =?utf-8?B?a25FeGE4V2p2NGYvV2NSMTVUdEZBMnpiZS8yVjVURFdkdHN0QVgwa1ozSk0w?=
 =?utf-8?B?R3g3emhxbmVvQkdYazVZZjJLSi95QWFaNS94VDU0MHRiM3ViZFFuWGZxeWp2?=
 =?utf-8?B?REJhTDRKa2VVK3Azd05UVGZhT1k0aGNmbG1SQThVL2dSWGh2TFRyc0QyMVJT?=
 =?utf-8?B?K1NOY1lldS9aMnlRMGdYOEtrWFMvQTJGSU5OOHhDMXZPVmEyd0dnTHRWNE9s?=
 =?utf-8?B?Rk9HMkxHZzVoVEU3M3dWS1V2UmFKV2FlRXdjMlpYc3hEK25wTld0eDhKMFZj?=
 =?utf-8?B?bkJPdjZ4UFZIN2hsQjEzbTYxK0pzQmVTWnlNNmdHSFl4a0c2RmVGTDUrckhj?=
 =?utf-8?B?eXgrSGwwUkxVN25ORG1YY1ZMYkl6NWJqeCttVmo4am1vV2p6aG5rOUt5OVJK?=
 =?utf-8?Q?AT00xmDu4SdfZj1M=3D?=
X-OriginatorOrg: efficios.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d102c725-78d2-4bda-de8d-08df6115230a
X-MS-Exchange-CrossTenant-AuthSource: YT6PR01MB491026.CANPRD01.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 16:52:32.0926
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4f278736-4ab6-415c-957e-1f55336bd31e
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: TduX1rZtMvmHX/AUmktOkxw/oZV+PnSr7dU8DuC7440bkU99R5M1/pHsKegjJkbmgSxIp9ObqNiGDPJ2Z6Obwh2xcy/emaiKnPZVjLcBSMo=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: YQBPR01MB10695

Hi Huacai,

On 2026-12-23, Huacai Chen wrote:
> From deeper discussion with chip designers, I was told that a real
> "ibar 0" makes previous stores visible to other CPUs, but the "ibar
> effect" of CSR write is a little weaker (order locally but not visible
> to other CPUs). But I still think it is enough, because we have a
> finish_task() after switch_mm_irqs_off().

Thank you for asking the chip designers. This is the answer I needed.

I think finish_task() is not enough on Loongson-3A6000 or newer.
membarrier needs the store to rq->curr to be visible to the other CPUs
before a later user-space load executes. finish_task() is an
smp_store_release(), which is "dbar 0b10010" and then a store. This
barrier does not order earlier stores with later loads.

Here is an example. x and y are user-space variables, initially 0.
Threads S and T belong to the same process. S calls an expedited
membarrier command on CPU 0. CPU 1 runs a thread of another process,
then switches to T:

  CPU 0 (thread S)               CPU 1
  ----------------               -----
                                 rq->curr = T
                                   (not yet visible to CPU 0)
                                 CSR writes
                                 finish_task()
                                   dbar 0b10010
                                   prev->on_cpu = 0
                                 return to user-space, T runs:
                                   y = 1  (not yet visible to CPU 0)
                                   load x -> 0
  x = 1
  membarrier()
    smp_mb()
    load rq->curr -> previous thread
      other process: no IPI to CPU 1
    smp_mb()
  load y -> 0
                                 the stores become visible to CPU 0

Both loads return 0. membarrier() must prevent this result.

The Linux kernel memory model also allows this result. Patch 13 has
the test: sched-in-release.litmus. I also added the release store of
the runqueue unlock which follows finish_task(). The result is the
same. These tests leave out the CSR writes, because the model has no
barrier which orders only locally.

> Manual modifications need a long time, but it can be written down in
> the kernel code.

Thank you, but this is no longer needed. With the smp_mb(), membarrier
does not rely on the CSR writes. So I will not add the comment in
atomic_update_pgd_asid().

> KVM guest writes its own PGDL/ASID, the behavior is the same in the guest.

Thank you, this answers my question about KVM guests.

Planned for the next version:

- Keep the smp_mb() in this patch.
- Say in the commit message that the CSR writes order locally only, and
  cite your mail.

Did I miss something which makes the store to rq->curr visible before
the return to user-space? If not, would you ack this patch with the
smp_mb()?

Thanks,

Mathieu


-- 
Mathieu Desnoyers
EfficiOS Inc.
https://www.efficios.com
