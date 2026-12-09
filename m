Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.15
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796821020;
	b=MhsXL2g7D52n5UKYZoHbs68etZV6Remn5DV9w6l/y35GKdm89vkWbXF6c19zhxiSIo25
	 d00wNMRCmG/yrokh3rWJfs9JpJP0TDDlUjarfv3VHIEqkr/cPJLFraLLexEKUozqP21KR
	 tzDpCOTPRc5vN+tUJFHRydCKbVi+SrCWswjOSoCq5WfCBQ3pI3bbXJX7ZhqolmTc/EK3Y
	 nPj9JmEj+/SZQxhxPegDujDvKFLo0P8I1aJT7J6rpVFR4kVtnkVoVvzYklTbxUvqnHJC/
	 GTOOwx2KmvKxKS33G6JnDGO97ehxq+xdwabIhuUdl+BRH7TWTOWkf3dhlB0jDU4Zx/g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796821020;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:Content-Transfer-Encoding:Content-Type:
	 X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=aAS8xaIgjnWDbPGcShkLcBJ4/CKH3hobdiqxtbesd6Q=;
	b=YKj+cXHmkwx9H2LKqic1rNha9ld/iq7xlrRMwOC3uoXHFOPPSsIGB+3+QaJJNTKuFW7U
	 /Fm0rI0TT+9i0tXb9MxptLPhScxDO1Bm4MAhuGF/kN9U/D8jy+zdT7mg5tQhlMrUvUxy1
	 fv9LvUanRvEiJ8N7tX25gniHBrMPQMps8rovTuTvmuWBYZIZGhVaF8D2kF0fkJIUhMtOO
	 rngquE8HCfgclplw9996vlRBqUX/OWNG0i0JJFE7eC3BMq7Y2kLBtJfLSWzvwS3Cmoz8s
	 jJb1dOIvUiGeXGwXNlHBFJb/s2qmDXDHtzhqvC+zxPdukuP1EFXhnmbQrK61ysTQ9lQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=BIKieiZP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.57.15
Received: from BN8PR05CU002.outbound.protection.outlook.com (mail-eastus2azon11011015.outbound.protection.outlook.com [52.101.57.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2A3F606A687;
	Wed,  9 Dec 2026 12:56:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2A3F606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=BIKieiZP
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=F2Fxyo73raW6lS9b23370SnChLkBvo70QwrDxhn0TYk7Qx4unnmkrIUodTjTDv3PpxYgsDdLRwTtCaZox4qgihsMxrWp0oxMN/diwzeEqUiYtHSN/Qik7aoKVTl6fLo1fnpa1MtWvN4jvU6zQMFIAmQjLMCvtc6sgE/VVQttPwZFhJp6IMh2NNq/Cs/BsJ+XCkTskcTXPvjA8VXjadfzsecUh5533HPo74K2sXL66t+hS8+K6n3u2iJNdP7xzv+YFQyp8zR2t6BNRQ8LeU+R3fS4yIQr1H1zw1Nw6vfLQfrC1vrFWK5nu6iSC/6tYQLA0vOi6DmF4PqYvVPTQ25LcQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=aAS8xaIgjnWDbPGcShkLcBJ4/CKH3hobdiqxtbesd6Q=;
 b=nNdZmthYAbS0wtuxgdIhoTE8lUHAPg37Sxt8nPng/ffsorMkh72OdvAyjaDvnuxTTN1GYrWMb5O+j5yqbHsG2aydQJB9YoXivUepLRxtVNqSCF8W2bZpBsbO4KNSHmPzgaCHgXagWhUdPRu45ycsnR18xQIFmaMxD4Y5L/yfEpK4iPaBNAeslD0zRYteS41KrcK8w94INBQ1teEDqmRTLJzKa1leRlxH6+Gi864nT0NgGx5G2pL7COZnYm8gc+YQ5OKbI5oMmE3+cVxWYeh2mqJwCSP9SylO7ZHtIreA+b22l54iFxTiBWki9VAVKghJZqNNVg2CMCWAeGmNR511tg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=aAS8xaIgjnWDbPGcShkLcBJ4/CKH3hobdiqxtbesd6Q=;
 b=BIKieiZPTx/KzNfY+BJPlARZKh9uat3ygA4O7kAyPmlQooH9TLGEGnZP/KtUPr7fbYkNjRMvKG1P+qYc+vkz+usk5TL7EqQcrT23teYlpPGgBN+F0ktAkyXa0GzixKbzrBoG07olDmHA3VeRkPVBhZtZOBgrtJBG0zyt1SyL37MObpRD6S6ywpjifPg1ez4z6+zfvDYQ5HLrL+9WtFqWosLxo1hLkUankRoidhHFpw1isDDUB7MreymQyXX5JDniMVcnGI2bqyIveJ6D2KGJbVRPeChOwmUpt0TvVgOt2AoWaTPQUqh/XU54wgMeZ8LCdTfcck3adP5wSsSI51n3Qw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from PH7PR12MB5974.namprd12.prod.outlook.com (2603:10b6:510:1d9::19)
 by IA0PR12MB7675.namprd12.prod.outlook.com (2603:10b6:208:433::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Wed, 9 Dec
 2026 12:56:55 +0000
Received: from PH7PR12MB5974.namprd12.prod.outlook.com
 ([fe80::f5a5:bbc3:e9da:f8a0]) by PH7PR12MB5974.namprd12.prod.outlook.com
 ([fe80::f5a5:bbc3:e9da:f8a0%3]) with mapi id 15.21.0688.011; Wed, 9 Dec 2026
 12:56:54 +0000
From: Adrian Ambrozewicz <aambrozewicz@nvidia.com>
To: netdev@vger.kernel.org
Cc: sam@mendozajonas.com,
	fercerpav@gmail.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	gshan@redhat.com,
	elb12345@hotmail.co.uk,
	yuxiaozhang@google.com,
	michael.bommarito@gmail.com,
	kattamurivamsikrishna17@gmail.com,
	stable@vger.kernel.org
Subject: [PATCH net] net/ncsi: validate table sizes in Get Parameters responses
Date: Wed,  9 Dec 2026 13:56:50 +0100
Message-ID: <20261209125650.3016989-1-aambrozewicz@nvidia.com>
X-Mailer: git-send-email 2.43.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TL2P290CA0008.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:2::11) To PH7PR12MB5974.namprd12.prod.outlook.com
 (2603:10b6:510:1d9::19)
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
X-MS-TrafficTypeDiagnostic: PH7PR12MB5974:EE_|IA0PR12MB7675:EE_
X-MS-Office365-Filtering-Correlation-Id: b262db07-8400-4d66-1da5-08df55f3e691
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|7416014|376014|23010399003|366016|18002099003|261022105027099003|10067099003|261102123227099003|261022113327099003|261021121427099003|261009223027099003|261021130227099003|261021123027099003|261021133027099003|261022115727099003|261022075727099003|261021135927099003|261026135527099003|261026130827099003|261026140227099003|261026121527099003|261028144727099003|56012099006|5023799004|11063799006|6133799003|3023799007|4133799003;
X-Microsoft-Antispam-Message-Info:
	ZThDg2QoMQik0z+i1GkSH3bJYZ7dCjR2ShYzZYHwS/f51BKnIN1lbLJraVu+hup/j29h0zRbqKMvXg9It9XS9FMHjYjA2h3H8G9OSmMOwLSUTim/PDglpR3m7G2S9dIhS6WhvHw/o7/8RlOiowReK/44y46/YvcVVVsE1KzQ/FK+4GgUqgcMu686T0lwa6xk2X5nFsLkf+oQLMJADnZWrr7cioxzjs5tXrS7USt1JpBX0adIPsHebMBYuEnsuZhK606u9afRBq6dB1Bzs6/KZp4CNhceDD7LA3Zhud0l3B0OyWbDk4pDyKcJL5dB7fGF2/ITqCQazp+9Z+eD4MW0W/4POylcFapyj7loweLceGTtBvB3bkQdTO9OuwaZSLTB31X6euezZt6h9Nqwwc7t5QVnGxCVF00dYFG2aACjUURO+SsBafdvudEVF0TLfEQnAVIOnHB3Y3z5NY2fXmYU4nVdMHJjx0+S4ZgJ8QG7U7XsqgZ8l/RXwYCsrB0AlQRFETVbeteLpGocS03d7rNJAwP8k9yiSpEtAl+BoONiV7U9wDVfYOLM0LICXYvN8fOMh6639UGjlRptiv7lqzB5nBf1LFP+cj4ku6WxmC1zOLRzM7I6ek7TjoiRMm9MblYW4w2iRXQR9yc+/+lNz77mfeWP4IzgpxSALPbwXF4Tyi4=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH7PR12MB5974.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(7416014)(376014)(23010399003)(366016)(18002099003)(261022105027099003)(10067099003)(261102123227099003)(261022113327099003)(261021121427099003)(261009223027099003)(261021130227099003)(261021123027099003)(261021133027099003)(261022115727099003)(261022075727099003)(261021135927099003)(261026135527099003)(261026130827099003)(261026140227099003)(261026121527099003)(261028144727099003)(56012099006)(5023799004)(11063799006)(6133799003)(3023799007)(4133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?KWEXOO8rysdV62SNc5VXtsyiLatMBY0lA/rkHWw0dGGKOVTvWXsgbTEYFEVM?=
 =?us-ascii?Q?8Jlc8V76KL2hMyrsSCBDoe2028ce71AE4/TEWwmNPAQByBd3f8+6ISlM2uo2?=
 =?us-ascii?Q?xEof96kt35CyPlUe5ja3FjCVcktxKy9MLs/SoV89camzLfIF0VxVIHXTJtRa?=
 =?us-ascii?Q?/9EV1Fn74gXIZ2aBUIOcQt0iFDPdCmDVI+GXVn+gpjvr0YuwBHnPXTOZtrWL?=
 =?us-ascii?Q?5FNhlio1gEWWdgIodBczDkPELWGOTHWqQ9DwbWT5F6Z4+DA+AiVkqUq6Mfk/?=
 =?us-ascii?Q?OA9WQxqSicBT5pFDLQScelgoADDE/b1YrRWVOuz5btZKyLCWpEnNrXItoLYc?=
 =?us-ascii?Q?FvDF6GkjLnMc+0IbfTPYFI75/GgyUeDBhxnntzO0q9fUZ1RhLaoA0Z0x4ilo?=
 =?us-ascii?Q?UXuK+wErv7rl/0mGm3HzmWMVhVGnaFv1xgANwaUzGZeRGRa6f02ESKLK0Hzm?=
 =?us-ascii?Q?2JeISw7zaI8Qr1EmLZq7fg8++t/QqNl+lmVlJ30AQo4pHje8+32LBiqy5idV?=
 =?us-ascii?Q?CAveAU/mrzLl3jhI/lBNB7O0ut0TM//51eHPnNoUWFSkbRd80y6F6QTkL1aD?=
 =?us-ascii?Q?72EiIOIVXhHDjbyJc22keddJg6lryketsMb1j48ZYp/1r3j22go0yMjx+1k4?=
 =?us-ascii?Q?3n7IzpSWeVwVZtnT+w1X3nsZR3De86RKGtCvmQ3ZR8CzhPEyS6iGj8qTmjJe?=
 =?us-ascii?Q?HMfVCTIYrnzLg6MWcUDRJWOJZaJLznqXy1+7JWBiqaocNdxCSZgJ5QhKeAyA?=
 =?us-ascii?Q?OJL0v4mIdKtFqTqkbqb+ba/YwhetmpQKdFoaiXf3TQZCibN7s4vnGCQaVkQR?=
 =?us-ascii?Q?8imjzRz00Tyn2IaLnIzzsn/cnAsBNL85DjkoJsihDYbVyyRP/S7V86eLvorK?=
 =?us-ascii?Q?1R83fr3nQej44RQPiHrU8K0EixPbvWOcx3eAhNOcfNdcBtYZZ765MERijeQI?=
 =?us-ascii?Q?LtwtvrxAgIo+slTm5kLPF+SteDJ/C18lzkgov3WiTnDcGyrMJEYKX7z/JhFJ?=
 =?us-ascii?Q?8GUmY18O5a/Btw0pWopcxul+fRFlYTjGBO/5pJOKQQsj82gObA28xLMP1zRc?=
 =?us-ascii?Q?DXVbKXgqGCJJBxNT3dJKVy0fxS+iHzmr41qBBfy8itOQg6kpGsyZtVW9Gk0Q?=
 =?us-ascii?Q?6nYLAmSYeKMQ8FCSoNas32C6/CLO7+vNLkLc/eSkm8tPr6N77gyunnuDi9rD?=
 =?us-ascii?Q?I+tDSFIrTzyzWS3Nm/9yGq1GVWmp+IAjyfg89X+JxrolmfDX+S3iB7t1Ld8K?=
 =?us-ascii?Q?ySJavYkil7RFjEaIibeXZBauchbnvGU6ePFa9GDtI0d535YhzZQc3Dcb46rr?=
 =?us-ascii?Q?TrBYYT7F+rElEbdBd45JxNGlMe9dXq/32lm4JeVTZEJWGxZNm67dNjvtrykq?=
 =?us-ascii?Q?ZHo5TitOGf2kiK3fRh0DSIXeTfhqNn43Q/M9BZfr4RZ3BIIP3b7uOEr8BF88?=
 =?us-ascii?Q?QfYhIk67IisPVQ8BxzNXO02FLoN5ozMpPjwq0BGvjMea9sFjdDWM3+19TkNH?=
 =?us-ascii?Q?+RROK9NeDzTQd0KxVSY1VK2IaO//89CeKiVYLfq6zwsQ73Crf1D/1UlKwKhS?=
 =?us-ascii?Q?8KY8zjL0OOk5NuSflOqUTvPU315tOz/tRl1nwDMnGCmNey++95cbaJqslvx8?=
 =?us-ascii?Q?XDDyP07l1CHBUgRuYbN8gJCKKLxL7AAWNWvJ6a6IQkMnM8rokwl6E4DN60D7?=
 =?us-ascii?Q?rVMRFu5LhvSFB7y3aOQngjhp2j2ZIb4WL+DPIBSSLoN3adusH+JpGMbTLyc0?=
 =?us-ascii?Q?CN9tpoq6WQ=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b262db07-8400-4d66-1da5-08df55f3e691
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB5974.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 12:56:54.5206
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 1IYJJO1jqtEFNX4yiBqGy/CwjDRhrF1VwM9uvJI0/INBJ3hQyBNi0qlavaPQJv/0RENmdsXnj2qZttfjsHnd6w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PR12MB7675

ncsi_rsp_handler_gp() copies as many MAC and VLAN entries as a Get
Parameters response claims, unchecked, into tables sized from Get
Capabilities, and one bit per entry into a u64 bitmap. A short
response is read past its end, larger counts write past the tables,
and 64 or more overflow the bitmap into the table pointer after it.
Responses match requests by instance ID only, so any controller can
reach it.

Pull the response and, before changing any state, reject it unless it
holds the fixed part and both tables, Get Capabilities has allocated
the channel's tables, and the counts fit those and the enable flags
(DSP0222 v1.2.1 Tables 95 and 96). Unlike Aamir Ahmed's reviewed but
never reposted v2 [1], cap the counts at the flag widths. As the pull
may free the old head, ncsi_rcv_rsp() logs the handler's type, not the
header's.

Found by Claude Code, an AI coding agent, reading the code.

Unposted KUnit tests added to ncsi-rsp.c trigger a KASAN
slab-out-of-bounds write without this patch and pass with it.
net/ncsi has no selftests.

Fixes: 138635cc27c9 ("net/ncsi: NCSI response packet handler")
Fixes: 062b3e1b6d4f ("net/ncsi: Refactor MAC, VLAN filters")
Cc: stable@vger.kernel.org
Link: https://lore.kernel.org/r/AS8P251MB0001747FE185395C4303F511C8BD2@AS8P251MB0001.EURP251.PROD.OUTLOOK.COM [1]
Signed-off-by: Adrian Ambrozewicz <aambrozewicz@nvidia.com>
---
Prepared with Claude Code, which found the bug, wrote the patch, this
message and the KUnit tests, and ran the testing below. I reviewed the
patch and this message.

Testing: the KUnit tests are not posted; to reach the static handler
they are #included at the end of ncsi-rsp.c. Under ARCH=um with KASAN,
one suite feeds the handler 17 crafted responses and two more send two
each through ncsi_rcv_rsp(), as replies to a driver request and to a
netlink one whose reply cannot be delivered. Each runs once as is and
once with fail_skb_realloc so that every pull moves the skb head.
Without this patch 9 cases fail, two of them through ncsi_rcv_rsp(),
and the 11th handler case crashes the kernel, so the last 6 never run
(a MAC count above the table size is a slab-out-of-bounds write; counts
of 255 crash). With it all 21 pass in both runs, and each of 16 mutants
(a check removed or its bound moved, the reload of rsp or either log
change undone) makes a case fail, KASAN report or the kernel crash.

Not covered here: the checksum read in ncsi_validate_rsp_pkt(), which
runs before any handler, and unsharing the skb before the pull. Yuxiao
Zhang's pending series does both and makes the same log change in
ncsi_rcv_rsp(); after it, that hunk here needs a three-way apply:
https://lore.kernel.org/r/20261202033609.1934503-1-yuxiaozhang@google.com

Earlier patches for this handler, none merged:
https://lore.kernel.org/r/20260422160342.1975093-3-michael.bommarito@gmail.com
https://lore.kernel.org/r/CAANnmVBJ7NCV-SJrFtT9FO3VnaCK3xG5UzNud4xxoicxpY5qCw@mail.gmail.com

 net/ncsi/ncsi-rsp.c | 46 ++++++++++++++++++++++++++++++++++++++-------
 1 file changed, 39 insertions(+), 7 deletions(-)

diff --git a/net/ncsi/ncsi-rsp.c b/net/ncsi/ncsi-rsp.c
index 84cc8ac0ca2f..3187513d62e1 100644
--- a/net/ncsi/ncsi-rsp.c
+++ b/net/ncsi/ncsi-rsp.c
@@ -844,11 +844,16 @@ static int ncsi_rsp_handler_gc(struct ncsi_request *nr)
 	return 0;
 }
 
+/* Get Parameters response payload up to the MAC address table */
+#define NCSI_RSP_GP_FIXED_LEN	(offsetof(struct ncsi_rsp_gp_pkt, mac) - \
+				 sizeof(struct ncsi_pkt_hdr))
+
 static int ncsi_rsp_handler_gp(struct ncsi_request *nr)
 {
 	struct ncsi_channel_vlan_filter *ncvf;
 	struct ncsi_channel_mac_filter *ncmf;
 	struct ncsi_dev_priv *ndp = nr->ndp;
+	unsigned int len, mac_cnt, vlan_cnt;
 	struct ncsi_rsp_gp_pkt *rsp;
 	struct ncsi_channel *nc;
 	unsigned short enable;
@@ -864,6 +869,35 @@ static int ncsi_rsp_handler_gp(struct ncsi_request *nr)
 	if (!nc)
 		return -ENODEV;
 
+	/* Check the fixed part before reading the table sizes, then that the
+	 * tables fit the packet, their enable flags (DSP0222 1.2.1 Tables 95
+	 * and 96) and the tables sized from Get Capabilities.
+	 */
+	len = ntohs(rsp->rsp.common.length);
+	if (len < NCSI_RSP_GP_FIXED_LEN ||
+	    !pskb_may_pull(nr->rsp, sizeof(struct ncsi_pkt_hdr) + len))
+		return -EINVAL;
+
+	/* The pull may have moved the data */
+	rsp = (struct ncsi_rsp_gp_pkt *)skb_network_header(nr->rsp);
+	mac_cnt = rsp->mac_cnt;
+	vlan_cnt = rsp->vlan_cnt;
+	ncmf = &nc->mac_filter;
+	ncvf = &nc->vlan_filter;
+	/* No tables: Get Capabilities has not run, or failed to allocate */
+	if (!ncmf->addrs || !ncvf->vids)
+		return -EINVAL;
+
+	if (mac_cnt > BITS_PER_TYPE(rsp->mac_enable) ||
+	    mac_cnt > ncmf->n_uc + ncmf->n_mc + ncmf->n_mixed ||
+	    vlan_cnt > BITS_PER_TYPE(rsp->vlan_enable) ||
+	    vlan_cnt > ncvf->n_vids)
+		return -ERANGE;
+
+	if (len < NCSI_RSP_GP_FIXED_LEN + mac_cnt * ETH_ALEN +
+		  vlan_cnt * sizeof(__be16))
+		return -EINVAL;
+
 	/* Modes with explicit enabled indications */
 	if (ntohl(rsp->valid_modes) & 0x1) {	/* BC filter mode */
 		nc->modes[NCSI_MODE_BC].enable = 1;
@@ -887,12 +921,11 @@ static int ncsi_rsp_handler_gp(struct ncsi_request *nr)
 	nc->modes[NCSI_MODE_AEN].data[0] = ntohl(rsp->aen_mode);
 
 	/* MAC addresses filter table */
-	pdata = (unsigned char *)rsp + 48;
+	pdata = (unsigned char *)rsp + offsetof(struct ncsi_rsp_gp_pkt, mac);
 	enable = rsp->mac_enable;
-	ncmf = &nc->mac_filter;
 	spin_lock_irqsave(&nc->lock, flags);
 	bitmap = &ncmf->bitmap;
-	for (i = 0; i < rsp->mac_cnt; i++, pdata += 6) {
+	for (i = 0; i < mac_cnt; i++, pdata += 6) {
 		assign_bit(i, bitmap, enable & (0x1 << i));
 
 		memcpy(&ncmf->addrs[i * ETH_ALEN], pdata, ETH_ALEN);
@@ -901,10 +934,9 @@ static int ncsi_rsp_handler_gp(struct ncsi_request *nr)
 
 	/* VLAN filter table */
 	enable = ntohs(rsp->vlan_enable);
-	ncvf = &nc->vlan_filter;
 	bitmap = &ncvf->bitmap;
 	spin_lock_irqsave(&nc->lock, flags);
-	for (i = 0; i < rsp->vlan_cnt; i++, pdata += 2) {
+	for (i = 0; i < vlan_cnt; i++, pdata += 2) {
 		assign_bit(i, bitmap, enable & (0x1 << i));
 
 		ncvf->vids[i] = ntohs(*(__be16 *)pdata);
@@ -1253,7 +1285,7 @@ int ncsi_rcv_rsp(struct sk_buff *skb, struct net_device *dev,
 	if (ret)
 		netdev_err(ndp->ndev.dev,
 			   "NCSI: Handler for packet type 0x%x returned %d\n",
-			   hdr->type, ret);
+			   nrh->type, ret);
 
 out_netlink:
 	if (nr->flags == NCSI_REQ_FLAG_NETLINK_DRIVEN) {
@@ -1261,7 +1293,7 @@ int ncsi_rcv_rsp(struct sk_buff *skb, struct net_device *dev,
 		if (ret) {
 			netdev_err(ndp->ndev.dev,
 				   "NCSI: Netlink handler for packet type 0x%x returned %d\n",
-				   hdr->type, ret);
+				   nrh->type, ret);
 		}
 	}
 

base-commit: 654084d994427e8c77dad06a906f851b4c1759c3
-- 
2.43.0

