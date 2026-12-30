Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.26
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798637454;
	b=ZZzEiJVhZgf6AJbTNswmg+JkDAPvPzWBUhAbUczKjfus+Wk667Qx6tVMGUjkxccNSdvm
	 RImyQHTUp7U0UfljlmT9ukL+wNgJplVjUKoY2Lf6trUPXGEnLmzIcmVulrSk8GEJeVDMo
	 HGx8BFrjGmydZ2gKhE6J/oRJUOXB806vzuhV5wqDFhtPp4TXMlyhRWFpUEva5/CoJhBoM
	 AunCB2MD69FYR9393cEjzCALWAf4v+l+4SCCl4ai0aT7p7I6/L0PJD6/EbMVnhoOsQrb3
	 4qo6HRpUIabl6haP+RF/Der7V4DHt0zSDG4aYIRaVrjB8A/oeKPDPCZcDSVv9qKri0g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798637454;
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
	bh=hq6eII/+3qt+KajE8ao/Wkj9fdNJ3nMF6IjAhGr/s5w=;
	b=GGPzz/CkhRt8W2wSDMde19i0eGsHD2HVp3Xz9OY51Pk6nTXZEGaX5RDOZZCt1rVSio28
	 9oCf8vnxGU4narPIzopcpFmb5SRWkj321LFkavd3rPwiwt0MEZ5gaznkci4/zN67EoR9s
	 jo2deSj5Qym2pNhOgvcQcriL55V3tc3+whAVr+O/nGRh6/80usk1p6sgpgRVYUpLzwLoN
	 ChUyJWwuTVgoNUUi9dkK5656Jzzik/+1ls2EjGvUSO4folxkpDLI6PddTZxZHv6cw9lFK
	 MhvFSlKTuQ7Kfs3W2sIgyxXLF/FHIwsN2amO86rgotQBFipbdtPLabU7Rd5JpF5C3zw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=UjzWk717;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.200.26
Received: from CH5PR02CU005.outbound.protection.outlook.com (mail-northcentralusazon11012026.outbound.protection.outlook.com [40.107.200.26])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 386C9606A31F;
	Wed, 30 Dec 2026 13:30:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 386C9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=UjzWk717
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=A9rAqM7Ma1eKLL0jS5t5pcfO/Vp4ahU7/lK4+1n/hiEbUlFS+SR2En+ryrNf/rJhwKnieanDR7xttY+pjznPq29GTQyWdKAGUjSKdHC1+1orP1v8mjCuRaDmnKXIzR9Hvr8fYlrh6ryeahDahqHLrIwkiptS5TJAKPD0UrZ2AovP+OvgflKbXa9eBiwEwpC6InMAMK4QqferIKKJq9lQt09sqFsqifiXakvLlJpty8rAwnn4HCEBX0bZnKW4ZlfSIyVawOsmKjzjxbymgm476ugTaOIjPgBTH5JhHfSda/+D9GRkBjeJCK8LOqen9tXDCeuD2x/A6gbErJxucX61+A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=hq6eII/+3qt+KajE8ao/Wkj9fdNJ3nMF6IjAhGr/s5w=;
 b=VkmrnVnWCiE0bZ9rPFnWx9LgHEBSGmIuIu9D8nM4z8TcPup3CHeTbIBRsVWlbLVVS5Fk7JFiXd7BLFKX6VWEA6Yp8uy9uCrP9rHG660x8rZa/r91MQSAv1od/DSbBtX16wXRJ7EFkCBl/LKuCYujBb6bWToxWpmBcKjIgjUzV7CsZx+JRqplsLTAJdsnv0hs6qUyV0lhwjQL8W+39WsMxjQ4zE/9yvLl8l0G7Xo36A1rKFps+/2mNt3RNwnNQOnxtuAPraGRcWjYMnPxZCa9ygDQ6lSr4+4lsSMWVB1Rm3bENKR2D5mr5eHTfuufr+hDFd8/KrcGI0A9Tq7th4aOhw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=hq6eII/+3qt+KajE8ao/Wkj9fdNJ3nMF6IjAhGr/s5w=;
 b=UjzWk717vr+YPIFT0XvfnIIfzr/UJhfOCJvtVpjNRJ2OAJng8VZxg2cJ2kdzTjmtnswOQPZJm1eYSdEIvK8wHXIbwZDp4RbP89GaZes2OXwg2RoABGnVZrOmcrYbocRCVlNDfxu+N7L3wkbjHAn6YGL43ggQcRLnAYY8yELcF3PHcFvAaiAD5usMxWXjZXyVayb+kB9FgkQpzsI7c2fu8TqwnxkrDGqBXjgAoeLS1Ew57d8KTCYN/s5uRYx/gHSY7V2pDDMk0UpCRXAcTfcDTBUdNVhHkAK6K9KNEDDCKMltdzfTL50pEGkdKqHpCotoebVEl9/RmwT94TcfMt2k1A==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from DM4PR12MB5248.namprd12.prod.outlook.com (2603:10b6:5:39c::15)
 by DM3PR12MB9287.namprd12.prod.outlook.com (2603:10b6:8:1ac::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.8; Wed, 30 Dec
 2026 13:30:42 +0000
Received: from DM4PR12MB5248.namprd12.prod.outlook.com
 ([fe80::92d8:797b:4db0:d385]) by DM4PR12MB5248.namprd12.prod.outlook.com
 ([fe80::92d8:797b:4db0:d385%5]) with mapi id 15.21.0779.008; Wed, 30 Dec 2026
 13:30:42 +0000
Message-ID: <cceecd89-3ebe-46ee-b39d-2afb4cb660c0@nvidia.com>
Date: Wed, 30 Dec 2026 15:30:34 +0200
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net v2 0/3] gre: fix GRO and GSO of packets with a
 checksum
To: James Sawyer <james@jamessawyer.co.uk>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>,
 Alice Mikityanska <alice.kernel@fastmail.im>,
 Danish Khateeb <danishkhateeb03@gmail.com>
Cc: Alexander Duyck <alexanderduyck@fb.com>,
 Brad Fitzpatrick <bradfitz@tailscale.com>, netdev@vger.kernel.org,
 stable@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>
References: <20261229-gre-gro-csum-v2-0-5ce71096ac65@jamessawyer.co.uk>
From: Gal Pressman <gal@nvidia.com>
Content-Language: en-US
In-Reply-To: <20261229-gre-gro-csum-v2-0-5ce71096ac65@jamessawyer.co.uk>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: TL2P290CA0029.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:3::19) To DM4PR12MB5248.namprd12.prod.outlook.com
 (2603:10b6:5:39c::15)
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
X-MS-TrafficTypeDiagnostic: DM4PR12MB5248:EE_|DM3PR12MB9287:EE_
X-MS-Office365-Filtering-Correlation-Id: ff6a1c36-5a67-46e0-8e93-08df667919c2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|366016|7416014|376014|261223233116899003|22082099003|18002099003|10067099003|261022105027099003|261022075727099003|261021135927099003|261026140227099003|261009223027099003|261028144727099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info:
	Z9MgLJDHVkcySCk35noJok2QPOhogTRo90KzZf+VGB3/XK+gyWYJ6nXjbf0igToctgsCaIfqhVIqsdET23EBxv232TOxCKlsLkR27hAPPATT3Jg3F/zLB1+AIzd8N/oktIiwbn3fGVgbMAxMIYQ8f4B89Omx2S62BMVNQcLv9PUNw5SaewukGHrYCT5ZAOkT2h7NKKAt9TERQKhF2TvDA1FnK6p5RtFbzTuXIsZOwXlsp9g//v+KWGj8oXmwVC6ydmON6fC9tr/p1vzn4hBRwA7NFXEDDzGiFJGvKlx1Bja5awDwWcQLbNuhn1vMyG2aJppSQqKXjm6sPWARrkHUzMd0lFYjU494HJStQzLpj472FHgTGfB/7SzmW53bn/gbfHwfqqLvtK3s1QSdnbLfJ+/IuI0JO2/H7+BNHUXLxDWFSavYZmWdThNw3ze06Zhv4I8Fcrmhyq6qPwHJY7X76sU/o+MDmonJWODscB+6QK5118c+rCh+qVCwLwDjMCOUn6K6x/4Q0eNcNpt3wIYl/bzcmEJT+b8P5Pqx8m3W3cYw+c1uJ9ByzvH1Rp/hcvT+5NvTk72/4URLKmR2mGjDg19Sop3JZQYCQB0zrbQeLGWSzPMkr5yGcnUSjHytRJh6BRTVTaXQbU/HukLCgcCmj7VvrIELUxzK5589M5F4sdI=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:DM4PR12MB5248.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(7416014)(376014)(261223233116899003)(22082099003)(18002099003)(10067099003)(261022105027099003)(261022075727099003)(261021135927099003)(261026140227099003)(261009223027099003)(261028144727099003)(56012099006)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?Q2Q4ZkpLZUZhZzZpRE9SWVdjWVNaQVhIS2JDTkdZUXZxUm1IejR0STlwVXNt?=
 =?utf-8?B?NnF3a2ZSNDlPa1BUdElwSWlPS1FmZ1lmWWZXa0pWNTE3b2NzRVRTTW5Oc2Jt?=
 =?utf-8?B?MXR4WkZZdWs4Y08xLzdFbmFPNnFyU05XRit6cWhqeFBnQmd1RXZycUVneXht?=
 =?utf-8?B?SzRLUUlIbHJWU2hMU2hDRFNtb0RkbFlrVU8yVCswL2w3bEVjSk9pNWg3eXRR?=
 =?utf-8?B?YTlneW5FWkNQUlB5VlhFdG9Xc0NCZU5nSE5PSWNxMTMycmw0czlyNytBVFNm?=
 =?utf-8?B?N2dEYlllUHpDUGoydzFJd2ZBc0xCVUtsdW5OQW9qMlBJaGN4dnlCSlJ5d0ta?=
 =?utf-8?B?MDQvcHJ4b0FiWXF4SUFJN0hMVm1yaTVYb3Jtb2VVbzFZOWdFRUgvZ00yZHZp?=
 =?utf-8?B?ZW1CRnc0QitqSmZ4OVFGV3NkRFlqTWNTNHdkVG1RNkNhbnhKV3VCWWtJRFpk?=
 =?utf-8?B?UklTcGIyN1dndVFjb25SVDVvNWRibEF2K3h2REVtMDRoM0RxYUFXV05hWHRB?=
 =?utf-8?B?MnRMaU5TM1k4SUtMd3RZeFJDVmovWEYzRGhxS3FkbFpoaFJnQWEwaU1YVytv?=
 =?utf-8?B?elczelJxQ3Z4NlRRaFQvUDZpQTd0Y2RCTHNJWlcvYXNzNFYrN0liYkFmRWpu?=
 =?utf-8?B?TEVrb1JiWkVhM1FHY250OGxDMTBNSENUQWhQeG1NZHZIV3hRaGI3a2xKZGxt?=
 =?utf-8?B?aFp2YlNSY2F1UHdkZVUra0dPV0FkcTN5b0FZTUtDL1VGUVRtM1F5Q0JBRmV5?=
 =?utf-8?B?OTZvcFdNbnVlbVl2ekNEMklOMXNVcG5CSFIxRjJGU0c1RXI4ZUNGdW1EWkJ0?=
 =?utf-8?B?TXc1VEhyMVRXWmtkRmd0TFYxZ0lRWW93RXRwTUtRajgyd1o2Yng0OURxdFp2?=
 =?utf-8?B?bHJ5ZVpLSjBIUkhKR2VrNTZNcjFrRUg3alBqdzhEZ1JMTENRbzVwZlJ4QVNW?=
 =?utf-8?B?WThxanZhUGxIelg0QXBiQWtQMWtEcWJWRzlkMnRNVXFiY0hMSXVnV3VxMXhI?=
 =?utf-8?B?bUpyTytJS0F3RlBidDdVVk1qVXkwTzVxbS9YOTRkd1FubXQ4QitxV2VvVGEy?=
 =?utf-8?B?eUJsdW5sM0V4V0dsVWdNS1E4cy9jMnlkbmRZOVpiV1dFenJYRWlrenVIbmNB?=
 =?utf-8?B?UXRNZWtKc3NTK2pxZG01aGtJbTNwemIrUTlVbHVPeHRvWWV0UlVEcmRYSzJn?=
 =?utf-8?B?RG5sVjZiM1JGS281U2NEQmVDc2FnaXRVcDQxeGIvN05Ubm9CMGxwbWRDQmNO?=
 =?utf-8?B?YUx4WjJXd09kZ3BQOTlSWTZEbzR0YktDcVFVV2syY0JrU0R4V3BwK0l5VGtt?=
 =?utf-8?B?Qk1uSnVIUjNzclVVRjErRHUyT1hNQ1hocWtqS2lTMENGczVyREZ5a0NMbVhX?=
 =?utf-8?B?WlViMEU3d1kweHpxUlFPSmRsUUxWL2Z2NHN4M3FKeXFJM1lVUTN2bVVDVWc1?=
 =?utf-8?B?VXJnRUdJK29NMHdNTjZ1MWRlZnFPMUFoT0ZrelVodWxMVkkrREV1c0FSc0Fh?=
 =?utf-8?B?aXkwZUg0MjM0YklTK0p5ZTJrM281Y0ZtSDkrNnFnMkhJUVF6VGo0a2ZtSUNL?=
 =?utf-8?B?K1p4TUR3RnI4TFg4NzF1K1RuZzRsZEFibEdkRGwvaUd0K3FSR1A3b1ZMcUFp?=
 =?utf-8?B?aG9BT3VJRk9sOXMvN09tbUU5dTdsUExKRWFsZ0tZczduaXJZMVo1N1NBMFdh?=
 =?utf-8?B?S0plYlhPdWNHcHhWZk93aitTYTdnWHRBeEhmWTdPa3NWY1VKZklHbHJaa0sr?=
 =?utf-8?B?cTBJUWJ1czFRQjVsRTFNMFBYNXFDTGhob2dNaHpFc2FQY0dTVnVRNENSREhy?=
 =?utf-8?B?amc3YWc2d2xUQk5wSkRlNzQvQWZUQ3BWRXZOYS9Bcm1vb1VZNDYrYU1wOGZI?=
 =?utf-8?B?MW1zTktHZVlDSmFPUDdWMldUNGNGY0Q3bFVkb05oeG9JZ3dYbEZFcVZ1OFJK?=
 =?utf-8?B?MTNJQWF4VVFIOFRFOCtaZElJUnFUbDV2clNvNU5NUkh4a2EwVE0zUDhSTm4w?=
 =?utf-8?B?cktlMk5ScGVVZ3J1dXRKR29JN3ZMelpJQmlMUkxDVjhMSDJHL0ZLWmtkUzdN?=
 =?utf-8?B?UmdaYnkrWXdEV05xR0FnNjd4TUIwZlVzK3FPTFdlSkN0WTlqdVNiaVRydFV2?=
 =?utf-8?B?VmJiY3pzZDVjanZORXNnbVJWTzNrNGNaQ0RpSXp0blB0OEZLUTVhYzNGZFA1?=
 =?utf-8?B?WE5tbDVocE0wc3JBc0hCRkxKWmhJVjJzbjlWOFhqREVOSmc5RTNIS2syZTVh?=
 =?utf-8?B?bHFnMW5rNXJscWNrSWY1bXFvTlBTTHdYQmY1YjRZU1MwT0xibXhkSWUvcTVZ?=
 =?utf-8?Q?vr0/vynuDXEHaxN2aF?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ff6a1c36-5a67-46e0-8e93-08df667919c2
X-MS-Exchange-CrossTenant-AuthSource: DM4PR12MB5248.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Dec 2026 13:30:42.0833
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: VUJ1xwe1mhp/I327tWanILlE5bOUi7VIH46zI3WfxRvef+8wepYk/g/mA4kGEI1F
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM3PR12MB9287

On 29/12/2026 16:43, James Sawyer wrote:> Patch 2 is v1 of this series.
Sashiko pointed out that it breaks forwarded
> UDP on NICs with NETIF_F_GSO_GRE_CSUM in gso_partial_features, such as ice
> and mlx5. The cause is in gre_gso_segment(), and patch 1 fixes it first.
> Patch 3 fixes a separate bug in the GRO flow check.
> 
> Note for stable: patch 2 needs patch 1 on kernels that have commit
> 5f17ae0f595a ("udp: gso: Fix handling checksum in __udp_gso_segment").
> With rx-gro-list it also needs commit ab5b219a7340 ("net: gso: fall back
> to skb_segment when fraglist cannot satisfy checksum"), for which I found
> backports to 6.1 and later only.
> 
> Tested in VMs on v7.4. Partial GSO was tested with a dummy device that
> advertises the features of ice, not on real hardware, and I did not check
> the inner UDP checksum that such hardware produces.
Hello James,

Will this work conflict with Danish's?

https://lore.kernel.org/netdev/20261230131954.127319-1-danishkhateeb03@gmail.com/
