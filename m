Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797928230;
	b=Mn3wEjmfW9u6tUB0q/EAzD1flul4vpLU6vxtOPb0QO7L0EHH2EbLTLwd45xJZWoZWRwX
	 GMFPuPT1zusmb1k+EWeueje3bTq+EYJ7KwVmjvfrpVcDRRE42W9nIAY3mbYZaZlIoHAwL
	 skhsIq/ux2cpHhT7qe7/8EGmNjMqCLDd185rYqFAc4BWAI6BJtvt3wOFCr3UuQw49kd+6
	 QZBtS/t4GtNDXH3ukSJCgCoJiXSexKqcpELlVruHDwvRR4xRdbPgcE0ctuXTowSq1tCvd
	 KxCMYDSamOHep7OiipQoHWpwZWXe1v0msmpTyPCUeqjCHaGaZ+aKYbZ+HLO77uVdA9g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797928230;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:MIME-Version:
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
	bh=O1gqyzK3kBuTXNencBVVZEeAYVsbXCtjJruCTDY9Nzg=;
	b=P2ADO4/3Mcf9Ul/VeaKyL80uqUK4AUcmsxMZuiGZUU8fG2TuP9urFLiQIPlbutjdTKgx
	 jdzS3RYUGNZhsi9sDOfEvxTgU8ff8ouKPKUozpYh5JxasQb2DdV650oJlBGVFpLcBXjfd
	 jMgv9/rWGTFa3y7nsTVkzQSg34cwJyOiFgDnKLB2iVp4nH3R0r//iGp8JbB/+Z2B0JeFk
	 YyCZnocsITz16TWGi26ckQ8DOQ+kHAzkh9CvpNBPMgwqaF4uAbY7o3SqJP4MDCZh3D54j
	 QAjmcH5l+x0F2rNFPv1vJrdDoApnL4W/jO01AktSJ5Q/nKK087f9q23CbWxkbtibqEQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=citrix.com;
	spf=pass smtp.mailfrom=citrix.com;
	dkim=pass header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=selector1 header.b=gpErbRTp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.54
Received: from CH4PR04CU002.outbound.protection.outlook.com (mail-northcentralusazon11013054.outbound.protection.outlook.com [40.107.201.54])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D6C9606A31A;
	Tue, 22 Dec 2026 08:30:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D6C9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=citrix.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=citrix.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=citrix.com header.i=@citrix.com header.a=rsa-sha256 header.s=selector1 header.b=gpErbRTp
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ZOfnMXukR9MXXg+p2O5WgbV+70mb9LaFIwZXx75qJT/fjegP8HBjNsCGS5dqSnFFwlRy2v+oGpJ2RgvOCNyTIkdt8U9nIca0vKpf/sdIt1s0sTjXe02hK+9fXUFK5ESmNl9gcW+nMXlLcqsobDLsUxN5+7IKsaQJgOuhcbAMfnmfmtI0hriPhwEW8Hj1+Uj9if+WJITx4LwzMjXnpkprZNaSDDdyK1Mkx10kQJPIs+skuJ9IMjR6WpXbxMQqDnJ781OR4r6ZS4TMpyztAJ3SJSHa6L7v9zeheWZsVLqXOGh2oAF4wNnsaQahRBv0A/OYyqtZeOOSuv2mgihSNnxUpw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=O1gqyzK3kBuTXNencBVVZEeAYVsbXCtjJruCTDY9Nzg=;
 b=IyMx3bESqmKG66QM69nffsC/QkqPwgWFhtNtuMgEemLTuiHVSovZ491YN85Gfs24yt90wHtwj2za+mHz7ZogBoK8q3tfl92Ih5ClsYEEEtbdjq/u3mXfQmwiQy4RGmSzPL4pa1jCA9YSZOxLgu1CW5hhwjLhw2EIM1spU10+UxQqBjNzSI8ftnHjev6e8uHlrvO9nEB3+VUT8Cbsg7iMZL47G7G/eJmyasthR+O8gsaZTdompeWpK+ryUCnJFS1ZSJ3Jfcz2Q+khP00+uVlQgBVjP83ZlCUgYDlQAADajOpj1qYDvBsV8hmLEJXna4vbAdZh6m/Th9LJY6V0inkUbw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=citrix.com; dmarc=pass action=none header.from=citrix.com;
 dkim=pass header.d=citrix.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=citrix.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=O1gqyzK3kBuTXNencBVVZEeAYVsbXCtjJruCTDY9Nzg=;
 b=gpErbRTpYCbwztLWUzf3eXHDKsJ5Zsuw/x8nYtCDrgDV+nmKUnt4QxH2kH93NuXzvBJx9B67eX7qQkiwzM5haMp/4me6HWFoPQ+7RylfWNybtYBKzwhuXbcZhqkIn2IZQBlJwCvBSvYRuidJBoIL+fPSl+WKCaP3la3K4UBymmM=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=citrix.com;
Received: from LVXPR03MB989161.namprd03.prod.outlook.com
 (2603:10b6:408:37e::6) by CO1PR03MB5668.namprd03.prod.outlook.com
 (2603:10b6:303:6e::15) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 08:30:26 +0000
Received: from LVXPR03MB989161.namprd03.prod.outlook.com
 ([fe80::f728:f8a9:4e0c:d902]) by LVXPR03MB989161.namprd03.prod.outlook.com
 ([fe80::f728:f8a9:4e0c:d902%6]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 08:30:26 +0000
From: chunjie.zhu@citrix.com
To: lin.liu01@citrix.com
Cc: boris.ostrovsky@oracle.com,
	jgross@suse.com,
	linux-kernel@vger.kernel.org,
	oleksandr_tyshchenko@epam.com,
	sstabellini@kernel.org,
	stable@vger.kernel.org,
	xen-devel@lists.xenproject.org,
	Chunjie Zhu <chunjie.zhu@citrix.com>
Subject: Re: [PATCH RESEND] xenbus: Avoid shutdown deadlock on requests to a stopped xenstored
Date: Tue, 22 Dec 2026 16:30:15 +0800
Message-Id: <20261222083015.113261-1-chunjie.zhu@citrix.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <a368cd6b9650eef4012311007ca9ca2b706ed6f0.1797589060.git.lin.liu01@citrix.com>
References: <a368cd6b9650eef4012311007ca9ca2b706ed6f0.1797589060.git.lin.liu01@citrix.com>
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain
X-ClientProxiedBy: SI3PR01CA0012.apcprd01.prod.exchangelabs.com
 (2603:1096:4:296::11) To LVXPR03MB989161.namprd03.prod.outlook.com
 (2603:10b6:408:37e::6)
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
X-MS-TrafficTypeDiagnostic: LVXPR03MB989161:EE_|CO1PR03MB5668:EE_
X-MS-Office365-Filtering-Correlation-Id: 2a5c8f32-e5b2-4e4c-1923-08df6005d446
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|23010399003|366016|1800799024|10067099003|261026140227099003|261022105027099003|261028144727099003|261026121527099003|56012099006|11063799006|18002099003|22082099003;
X-Microsoft-Antispam-Message-Info:
	e1ZD3Vbyjw93SRZOtcppq+rJhEf/ag8PM7MYeNSqMVclTRB3FKB00/Q+XtWLg6+/g6Ark7q8WIFc+duH6ZlO2TsPrgFjLXXtg1UuXqcqG3/4oiYRb3NG+nFLxPFaj5svQxJ4DdztXHoAo8zasNQ19iCyswrlEuXngmkC2piQRieNC3dHR43pxgF2rwNopHRK6hOkrAAjxpsa1/0YFmSzPZQd7MmyqplWKlJ5bkqRh0XVimscoN/GviaqeCGoBTni7jnN2+3DbRz1OFdnBUyfYEzx68i36FEvI+76uL8/hGHN4X4yAsa99xo0D2+rWS2OyuJS2ZkvACZ1c17ObEFI8rNkJs+m5cosY2HJfCHwn9SeQBwk9qQJpc6XzWhUsZIyJXVJAa6BIS3lad6eY4OCQhL9TAmxo8JcD2qGa53OTd/vN4OAGNYK1u1l3d6RoIt9F5cbxroPFYZONRaMbCvMmNFezLTDYP2bK0eV+NvaiLRhRInAY63xoqYIv+jtqxvCdSqfo74hzoTUgi6drK5zC7d951jPATJTh0f1Tyl2HG6JviZKvCBwtRakmxcn6TFofGTvrG08XpVxlNzfbaGBDi4VIqUyKXWW/cSeXDyNs3JMbcKrmSqFHj7Fuzy+PFM9m21H+Y1yBEFRCgnniF8bH96a4WLjJc7pUKU0gyfX3iY=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:LVXPR03MB989161.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(10067099003)(261026140227099003)(261022105027099003)(261028144727099003)(261026121527099003)(56012099006)(11063799006)(18002099003)(22082099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?Rar8NyV+JqcnSYDP2aLuN9rak5eupgbJoVCnllyIumXxxHkS35mKwS94M70g?=
 =?us-ascii?Q?gMr5X4b9bL3tiTbetEkVXmaQTGSwslv2KoBCXNxA6CHBNJSA04PElKGsqEsC?=
 =?us-ascii?Q?5MwDCm4AuxXFRK50oYC/7YereA5CGkIMw8fTHwf4QwCgEif0TQ7kc/ttHAgG?=
 =?us-ascii?Q?5KnUwXS9ylH2DzYrv0RqFAOf30xnsMcpv1RZ8ogQuuYWls8hb5aJ5nWp6zDY?=
 =?us-ascii?Q?BfVupHze7uFF1QU3YCXINuu1F97CQfFCtO3knmcBcF94P+7cbYx77qsbRdAJ?=
 =?us-ascii?Q?85slDNsCobLER9k6XYPAnnuI9Z2CMSqtZQ/X/G50hFAfxCsnnksZ0LFWms08?=
 =?us-ascii?Q?uWFgZx7JUxVcXdGNVNpOChnl4oC60LGzIRKDxQDpPVFFNhvZIWhkNS67I1KQ?=
 =?us-ascii?Q?CXzVhNvF6G7a8qRw3EuSWLDklXL7dvIpAvlLsQaTZXALtHOw4CJCOS3gxlst?=
 =?us-ascii?Q?EB3FoMSKlFGrqGQDzcQDm4/Bhir3Z1zosLnPG7AQY2tedMrQCyrZ7hJBgpTl?=
 =?us-ascii?Q?bbcxwL/ir2H4wvmw9mNaQVxuMANY6nx7GCjgxMeD1Qmc805ay/7gwiTdUYq3?=
 =?us-ascii?Q?56vtNyE+sYMkkPuQ23LOd0Rlgi5/6sDS8yQDAIeY/DMQaE9sAqO4XG/0r7JF?=
 =?us-ascii?Q?0nq8cQGNFI2RUjneV3cZ41M6zu9UKpXLZZOuSHiZDjaqNUetoTF6n+22CxpD?=
 =?us-ascii?Q?/A7poy0WfWQnfXmDwNIQQMQDjfmLXzAOJ7sDyu54xFOZtIibacutDwWVgUv5?=
 =?us-ascii?Q?3uETFpVGF37qLN4iMGJAxSZFDQvlGGIRZLAW2tfW7yAlm4gGaqs7EViSEUOY?=
 =?us-ascii?Q?bs8Ko3MpI+8IhWW4BmApZoVBR9sTrnnRa5AN8WZcLtxSKIECjH04tiwoaMat?=
 =?us-ascii?Q?0cA+hyinZFrwg8qPFgixJ/xs50P4iTc5TaJ0uI537jwM4X8ZSFWQjCh0GV9i?=
 =?us-ascii?Q?ODRgwDECdcvzQdg4RsAhRwJwfF6P8fNACxv2IMuZKJwb4p/LQMPxSNR63W7H?=
 =?us-ascii?Q?lgmWjeEavu7GB8zKwd/SWeCQxU0538E0TAB4OODdE0+1fYkQrdhd1f95QPz8?=
 =?us-ascii?Q?TlwqYebE7rHkAs3bOW+KjfbnevYTBEyrx5WFHAHIJWOhtcCpd+YLF1uHtl2O?=
 =?us-ascii?Q?0qS9BSQ6GvlirvcEW4XcqSBZvPhYRf+fccxcquSU3UwSDayOcfo3+wpeZe3V?=
 =?us-ascii?Q?v7j/cyBC7Nq7Dg1oF3pKf86GcP2X6urKsml/jWAKY5DRhtt0q5ZAAyQuprf8?=
 =?us-ascii?Q?lSid5altF5o3vQSEtVsdAYm381ZxVaGiJlYxR3mr2gnvl3CAtYBQsdetk6yv?=
 =?us-ascii?Q?/wybulEcyHACuzWEXXWHdETwmj7MN2KGMRLrVho3ajhq4q02Gd+7L2SQpVAp?=
 =?us-ascii?Q?6aRT6bb4iWzqTje4hDE7MPDyhM0nuHElxhXzvXTRngZ4J0Ybww7iZbtZ9HOG?=
 =?us-ascii?Q?19jgF8D/pnx4bPXM1o/6pIn+rV7mBOmaXlgq9v6euu11vZvQ80+07TsOxpPR?=
 =?us-ascii?Q?x89dZl4GpmSSqsf2aqM2cMiFmjR5cPu0orQu250FQo3KveHl0Qv56DRgvIvK?=
 =?us-ascii?Q?bpQhVI4GshU40ez/ffF2q9CjznBvDuauBfxQBIBvhMjpryJWJc64XaQezEdq?=
 =?us-ascii?Q?sKxLIBcYEKCPvsKxSEoK74N3jN7Tkd7jA/ntZGK3YiE7/fJXjmOsr/9QS+L7?=
 =?us-ascii?Q?fn3US1HSMKQdZqRjBokl4yKmFfCJm0kyj6eT/Vew78w4l1KhPBDP5kQjgJ9g?=
 =?us-ascii?Q?XzmaKGYMVw=3D=3D?=
X-OriginatorOrg: citrix.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2a5c8f32-e5b2-4e4c-1923-08df6005d446
X-MS-Exchange-CrossTenant-AuthSource: LVXPR03MB989161.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 08:30:26.3323
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 335836de-42ef-43a2-b145-348c2ee9ca5b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 19sGROYC6Mb8BUghgOvthmr2JzSa2+TH3R3UStkOn2C+fSlzFX2Y0HMsQUvXyy8fabvR/BmAnIdIE8YifnUegQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CO1PR03MB5668

From: Chunjie Zhu <chunjie.zhu@citrix.com>=0D=0D

On Fri, Dec 18, 2026 at 10:22:20AM +0000, Lin Liu wrote:=0D=0D
> +/* Set by the reboot notifier: a local xenstored may never reply again. =
*/=0D=0D
> +static bool xs_shutting_down;=0D=0D
=0D=0D
Nit: this could be __read_mostly. It is written only once, when dom0=0D
starts to reboot, halt or power off: kernel_restart_prepare() and=0D
kernel_shutdown_prepare() run the reboot notifier chain, and=0D
xs_reboot_notify() sets it there. Until then it is never written,=0D
while xenbus_ok() reads it via test_reply() and read_reply() for=0D
every xenstore request in a dom0 with a local xenstored.=0D
xenbus_client.c already does the same for ring_ops.=0D
=0D=0D
  static bool xs_shutting_down __read_mostly;=0D=0D
=0D=0D
