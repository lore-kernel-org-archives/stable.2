Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.64
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796068825;
	b=t8bba+aLPTS/rPs0SiZltK/sUsvl2tSyOeMmLePHgkmfbXK+1dyfV6wHV/KtTLPJwcBj
	 wFsC2qpuzGXGyJeOscdk7sGeDdAZu6ybMmn60/1FiTBfct3Daim5scBBA/3oE7zEle9Xl
	 OHL+mndxrBJjVfVEjaRqEH/DH7aHw6pNblGo4Bjx2gzqNI0WDO0cBAbELs6KuJcEFwbXP
	 c89OlWZjdsoNEA6QbEfYoxBO0NIWNYX9DNqAXAzoGLqwJQ9o5B/64h3DzRl9uU93JJPwO
	 HJhAY/NJT3hZWQW1IYF4WBp2+O/PCf9xIkaTGiySQLr9pZAmmf2LnaAhHpzXYqxAIOA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796068825;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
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
	bh=F5jzneqNELRMV/K/uoBog/H7a1FCqSTgTAviUygXxVg=;
	b=CM+cSUPCrNgPBXOspi6Uw+UDyodeiiUn8ZiW9CSPBQbQ9SxGxxB8k9wzU8hn3tlsdo49
	 Z4hqCEtwkj4oObkWunOBWfnYtvBT3ZPI41HxVnXUh/V1tVDO+cJLfLDhBVHliQX7hfCPf
	 tqC0I04Um6DVL1E7n0zdxRBPU0y+yjp45xqCoqcH0Z2+yG4LoIs94NxJQ5yGk+ve7cBM/
	 yUa4Pjn9yXZT4Kd5Cgz1MVve9fSEm1P0WuBgFW0c8jc101d6AOLsfz6DnHdV73bxX0mtz
	 G/YZ7dl1bm4zIJPeWOxQRRORgaTLVMA12upGPySM9ONEzekT67oWOO+FK/YR40hh3Bw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.nxp.com;
	spf=pass smtp.mailfrom=oss.nxp.com;
	dkim=pass header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=V9EqsRgf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.159.64
Received: from OSPPR02CU001.outbound.protection.outlook.com (mail-norwayeastazon11013064.outbound.protection.outlook.com [40.107.159.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A14C9606A327;
	Mon, 30 Nov 2026 20:00:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A14C9606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.nxp.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=NXP1.onmicrosoft.com header.i=@NXP1.onmicrosoft.com header.a=rsa-sha256 header.s=selector1-NXP1-onmicrosoft-com header.b=V9EqsRgf
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=cHwEl0snd7NV+fBzv9/US+ZYHVjut0O2ajdiefrGJ9zhJI1cMedlGafAKD8shAyTx05Gw8Nl1XotVv0MQD7pTcFM0OLjPOQBeyz3j1hNwi81gz3fTBwYPcm/+UT8y7vjzUVso/yAmFFRC2roFzq7TtXdUNhP759b4apQt6LWmPvZjwuy+XKqj5vOeixnFh8ewJ/v485KqWuUKFRY2ya+YfGiAj7gNCvVggFPEPCX3NozLWbLb3wh+/i5ZlUd1auWEKp6h9OHFdA82LIDDeCJaUiEllKBx1Q2XyXV1bnjKqot4Z/EqIlJQfKsJn7cQYQGkuwIuOKCnkffN9l55qva7w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=F5jzneqNELRMV/K/uoBog/H7a1FCqSTgTAviUygXxVg=;
 b=Q8mY2/8AwZe1/yB55T7ojk9wS09ieOwR25E3Kjs1S/26CrDRqMZb5BNbZi1gvC42MIOZ7CjLP0qj39TavKbT/4UlQSWIHx9KBXZglBbjZZqiKx11gZdtCVw0E3Dwk5ncvzMK2SoUr84mqkorCDIiwAipwzOW/8QDnBtUof9njgZe+hntSf1pP1z/kNZLxyzsU0OmGYVFqT4jxY1AYwDGVtrITbVjr3GkonJ5tp7NQ3oiom5uqbG/9rbbgM0zZgJ2xf3EBK9sWdbi/uP/xm6LBfxl5C9Q2DgC/xh5ABD8IZwvKtc2Qu+jO/vb7jIszSgNaPzD+HImknm+8MqOC/r5Zw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oss.nxp.com; dmarc=pass action=none header.from=oss.nxp.com;
 dkim=pass header.d=oss.nxp.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=NXP1.onmicrosoft.com;
 s=selector1-NXP1-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=F5jzneqNELRMV/K/uoBog/H7a1FCqSTgTAviUygXxVg=;
 b=V9EqsRgf8AzsS3EJYX+m8hxce41jVsbBM7qHE12WKrVrCkmVwavEUXNGuVmUnHPDgyGRB+cKcsKvkjRUKnk6gOeHU7WShYE2O7JlxWTJOaL8SDTl3hqAbHqav67PZ0l7p2GvltYTLV07ThO4d9sES9EhrVN9AStZUAinFMSRQ2R+lgDFUz8bcBSV5GsDGtrzcCLLmpL0JUn5S+7Jz6401jZZdS+oHNhmCK9ykCJFKZoHr3CPjrfbVwpZLUott2dOfiFPduNy37mkFxllHUP2fI9K/x0zGWfjLYZY/v/CwAwNOQqK2rNllSmZPrDViC9AzIj9qhwiVcLQXgC+JmyXWg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oss.nxp.com;
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com (2603:10a6:290:76::14)
 by DBBPR04MB7609.eurprd04.prod.outlook.com (2603:10a6:10:1f7::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 20:00:21 +0000
Received: from MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b]) by MI3PR04MB12438.eurprd04.prod.outlook.com
 ([fe80::c715:c32:8bb1:b70b%4]) with mapi id 15.21.0662.012; Mon, 30 Nov 2026
 20:00:20 +0000
From: Frank.Li@oss.nxp.com
To: robh@kernel.org,
	Daniel Baluta <daniel.baluta@nxp.com>
Cc: Frank Li <Frank.Li@nxp.com>,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	s.hauer@pengutronix.de,
	kernel@pengutronix.de,
	festevam@gmail.com,
	aisheng.dong@nxp.com,
	shengjiu.wang@nxp.com,
	linusw@kernel.org,
	devicetree@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	Gustavo Arambula <gustavo.arambula@nxp.com>,
	stable@vger.kernel.org
Subject: Re: [PATCH] arm64: dts: imx8mn: Fix SAI3_RXD_PDM_BIT_STREAM1 input select value
Date: Mon, 30 Nov 2026 15:00:12 -0500
Message-ID: <179606880957.2105099.14836946015573107288.b4-ty@b4>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261125093127.1353451-1-daniel.baluta@nxp.com>
References: <20261125093127.1353451-1-daniel.baluta@nxp.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: PH7P220CA0063.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:510:32c::30) To MI3PR04MB12438.eurprd04.prod.outlook.com
 (2603:10a6:290:76::14)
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
X-MS-TrafficTypeDiagnostic: MI3PR04MB12438:EE_|DBBPR04MB7609:EE_
X-MS-Office365-Filtering-Correlation-Id: 37a978d5-266c-4978-f167-08df4f1c9044
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|19092799006|366016|23010399003|1800799024|11063799006|261009223027099003|22082099003|18002099003|10067099003|56012099006|261021121427099003|261028144727099003|261026140227099003|261102123227099003|261022105027099003;
X-Microsoft-Antispam-Message-Info:
	MdNIUilhIit2O7N7EYJdmXHqQ3fmsr+/9Fh4+hGc0NOHxstHVRP76u2R/W46eUHl8gcOpZWNKkP/UtUZAGXyBLagW9mocFIdXcZnYcMA4qiVlJtH73pjBG8VSfp1z5+egmudWOaiBjXwWWfPX72gEsmjGsEKac7leyI1llA6ojWqaYUMkS6XkRNhiKFiQ2dpbNJ0WYmWeRM7hXbZmT+EGhrqULWDlQQ3kFMjgoBBLEYR8wQHAnxEGM1FXnW5osTioz7Q4VYED3V2hdu/933v+u+4IzqODN4cHKp+ZLxQFTyKxW2RQ4DY1wXhIQsU4OK158n6OAJ9MhODvTa7gi1DgCn6b6uCOjcjiONDYpSzFxvEZqXRTKYbBIamZyE+6IwEjcq1Gt1M8K0oWLNnW70JgjpWxFM9Mqd51zBQ/c6c5BgC2j/BmGuH9Kbf+ss/iaOHqU5obK+BxBzREjtC/tnAlyXNNBXZFVhdHwnZauF/TRCJdYrLu6cnY/HI8HN5I8ieUqcvJRWaePeYy+UntM5uPblJyiCozojmjcgyqd6btklXJBY1SnqxlTHI5nDhfOSGOqpbAQgSXIp4APVqlsSSdskXgcoznNeDWd62DzoNFOrIBceark2yyJ/DA+5p66+SlvP8zsOmj8HstsXCFwcf3JkMbOCcKinSPU3wAUJWLVo=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:MI3PR04MB12438.eurprd04.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(19092799006)(366016)(23010399003)(1800799024)(11063799006)(261009223027099003)(22082099003)(18002099003)(10067099003)(56012099006)(261021121427099003)(261028144727099003)(261026140227099003)(261102123227099003)(261022105027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?dnRmeDJidzZ1b3hleGhtSjVmSWJXSkp6dGszMTRqTEs1WVpoNkUvTEFteGZF?=
 =?utf-8?B?cmhZY2I5c214cmpTa3FRRmZEQzB2dm9YM3FveHNJN1ZNeERGa1dObVpXRCtS?=
 =?utf-8?B?N3NxalFaTGdlRWczZm1ETk5PN0ZJQVd2TmpuZ1d1WEprMWQ4dlZSOUxCUTVG?=
 =?utf-8?B?cU9HbTdrcHpBOFZuZldvZ2lQMTh1cERDUDZubzlubm94aG54ZC8wZjNoVElD?=
 =?utf-8?B?aksybkZ6RUVXZ1dXdDV0WVVwakVNcjVVNld5N1pwaU00ZjMzTDhYZ3AwbGJ2?=
 =?utf-8?B?WDZvZm1SNHUwMXgwRkorU1VCeVY3TXdDRm5XNHk2OTVrazVDWU5Gb2t4eDBw?=
 =?utf-8?B?aExZMERvdXRxbHBhSEwwNlJaTlkwUCtZMi9tMHpycmdRMjc1cDlaNHpwNG9I?=
 =?utf-8?B?Tmo1Yk56S2dReWlwUGFpZExkYTZneFByNmUwSEx6YmJKTk02WWlNcjdNQ1da?=
 =?utf-8?B?blVpVVlRcEdFdVMrcGZzbnA3cFIrbStSb2Z4VkZoNjIxdld6MDJBL0hDNjll?=
 =?utf-8?B?TzBlV2tabVdwU0hDdGZCRjFDSzFBOXlodXNpWUJSQnE2ekkzb2Z4REJTUTBQ?=
 =?utf-8?B?WkozYzJGY3RXampTdlZaRmpMK0xuKzF3R1R0MXp1eFM1QVNQeGpzcDJzUnk0?=
 =?utf-8?B?bHg4YktiUTVmZEZqaGtGSUllS3piVmVYN0dHSXEybDFwc3MydmtBc0FSQTFD?=
 =?utf-8?B?ejlaRzRycmRDNC9xb04wckFyMUJlaGVaUFBZY3FxVDBkb21FMDEyRTNzdUtG?=
 =?utf-8?B?UEZDTGM1UVZEYm9PNXlDbnF0RnVvbnREU0N6dWxOcVlLVnRpL0k4N3VCT24x?=
 =?utf-8?B?SEo2ZGFPY2xZejIxZzF6RWxydjQzOEJHSUo2NE1zb0JPWUZ2V2lLT1M0d0g0?=
 =?utf-8?B?M0RPalRIV25jUCtuZjJjQXdrVWFuMGZrcGc2aXovYWZiRmlDdWZoM0pKZDVB?=
 =?utf-8?B?Y3hDcjNnVHhPUUFWeGZJTXdwSk1XZmhPTGpNK3lOYVgwM2g0SldHcW1HNHVI?=
 =?utf-8?B?L2M5QURYeU5Bb2ZWd0EzMDJvNTdCanlnbFRCT1hLSGgxL0RJY05uSFM1c2hP?=
 =?utf-8?B?bkpoY3RqVXJTVDd0VlFDT3E0dWtqUWZIaWc4K054ZUU3RDYyZVZmSUVFZ0M2?=
 =?utf-8?B?bzhGUlYrQmxXeGZvWCtvM0dCTzJoOHlVOVMzQWhOMEIzUnYwT29NQ2wyVWp4?=
 =?utf-8?B?U0xJY0M1Zlp0M28rNnhVb2tsODRza0w3N0xzWVhCV2tnTU94ak1MMHRqU0py?=
 =?utf-8?B?K1lZaXh0ZVlLNXRxSW4xV3R5VC8rWnJTZVRCWXdCTzRkZklUZDJtbDdjSkxE?=
 =?utf-8?B?ejJ3am5WWjg2U1JjbHRlbUxKQU80aW5mZ0dqRVJnRktpRUdSR2h2QVpZeU1H?=
 =?utf-8?B?U01mVWVYdFYwZG9iOVV0elNHWVoyNzFBSFNOQ0VWcUtTbUF4RmRCcUNGYUYx?=
 =?utf-8?B?aVRwa1FzZk1hRFBJSHVYd0pESkdrS2UvMGpyejYxeE1VVjMwZzUrT2JraGhV?=
 =?utf-8?B?MnRPL1RZclk5Tzd6bmdDY2VVc3ptWEUwOEgzQm1pZzVIejdVY1pRZ2E3RjRa?=
 =?utf-8?B?a0VHdzE1by81eHJueTRzVGwya2NRL2diRDIwZVR0dlYvWFlCa25BY2pFaSsx?=
 =?utf-8?B?N09DNHkzWERPUlVEV09UcFdyNU9IRFdaVVB5QVlCaU9FVG42RmlFeSt5UW4z?=
 =?utf-8?B?WUdUdHBFdnVqb0ZlRnJJK2lvaTQyUkVjMlYwY1BhL25FTERXTzRmNFBtL2la?=
 =?utf-8?B?cjZONjd0bldUbEtRRUhqTkt3NUpKYnBhMzdpdUxSYytlNHpHZzh4bzZSanli?=
 =?utf-8?B?cmprYkRzUG9OWVBjWitxL0tzNU9oRy9nTFV2VEQ1MitjNXNoUXZoV1ZUcEh4?=
 =?utf-8?B?Q3BGT3hBcVNsMUpoNHcwQmxpOWE3LzFCV1owS3lYczdTa1ROUko5dnBEdkxU?=
 =?utf-8?B?Mjg4ZUc1VnY5Ri83ZUtKbnJlUENkYlVBSjNpb1NVUUlBL0dHTE40cmJ5Yy9q?=
 =?utf-8?B?eHBPcW5ISEh0b2ErbmVDWWdna29vR1Q1UVZkRWVqYUNiMFo0aEtJMThMdUM5?=
 =?utf-8?B?eE5PdFUrU3pwWGRQZjhxV3Vwb3Z6SFVMcEszUWdaSXYzY0wxUnhhS1dtRWx3?=
 =?utf-8?B?Q2JLcTZWd3pCNGdQRkZVQjFlRGRJUjNiQzdmaWNsVlFFNnV0K2dmVmN3SXNY?=
 =?utf-8?B?NjY5SDYyK2FoVXErSkd1L0pXRUdZRVJnTlF5UnM0QVZLbXJpM3Fmdy9PNWhr?=
 =?utf-8?B?Wk53ZmRLYndCM3A2c3ZHVWtxdFhSTXIzWmdIcUJ3Sk5uUXNOano4RlFUWWNB?=
 =?utf-8?B?dmpYRTJsRzhIclJUZG13Ty9TK3c3U05Ibkc3ZCt2ZWVhSDUwT1VqV21qNG4z?=
 =?utf-8?Q?N4JbmA6mkGNeLo61/QwhYi6ePb8gv8QeEdFgS?=
X-OriginatorOrg: oss.nxp.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 37a978d5-266c-4978-f167-08df4f1c9044
X-MS-Exchange-CrossTenant-AuthSource: MI3PR04MB12438.eurprd04.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 20:00:20.8831
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 686ea1d3-bc2b-4c6f-a92c-d99c5c301635
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: /KUEt/XiHS3kK2y+Hni/0HrgnbszyKJbcgQIju0TpPPSDoLi4Wfg12nJ+3Rh7Obs9Oe96tsGJHlsSHA6Dd9tKGR+nfas+ghHh4FXdbzoBWtXG4DjJe+PlzYSiwcdYL8v
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DBBPR04MB7609

From: Frank Li <Frank.Li@nxp.com>


On Wed, 25 Nov 2026 11:31:27 +0200, Daniel Baluta wrote:
> The daisy chain input select value for SAI3_RXD_PDM_BIT_STREAM1 is
> 0x10, which looks like a decimal 10 written as hex. The other pads
> for the same input register (0x538) use values 0x0 to 0x9, so the
> correct value for SAI3_RXD is 0xA.
> 
> Fix it so that PDM bit stream 1 can be routed from the SAI3_RXD pad.
> 
> [...]

Applied, thanks!

[1/1] arm64: dts: imx8mn: Fix SAI3_RXD_PDM_BIT_STREAM1 input select value
      commit: 4fd36177c1281252290436f27a034d4473aa2744

Best regards,
-- 
Frank Li <Frank.Li@nxp.com>
