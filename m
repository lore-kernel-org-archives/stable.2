Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797428910;
	b=2BrJ4yjITV6EZv0QC1i0bVkFFJ5vUXIp2Wue4EngBGZo7Fo30hpoecT+TFtM4YxcC7VL
	 Q+1W+DcvINLbMefJqzeXUaWWd6fFckW11TzgH7Uw1YmKVFej/ymGMwnXcMaSOJFtB3FQo
	 +N204uzxZ4qQYu0nyr4Pc5M92auuGQVqfjwgxzTOof9U/7oaiRZG15IU41m3OE2S+i2Yf
	 /7BYFzXjechaabDpiKIDOc4Fqdw9E8QxGMvaTLU+zf19/NfDr4qKiqwoLOllI9SS1leVL
	 PBjZYsJnAsl9iOtN4dQd1ESyTIJLVaOHR//id0E5iYRrmBX/rRbMvR5wFtfOfP58xNw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797428910;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:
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
	bh=FVqn9Zo9Y6XE6JZ45n5WrW4Lmr9ioh2WK8tchNvU4jA=;
	b=iaNfFX6Yhu+g+zLPIKlVEiB6v2p61Qq8lDCytm6c7dAf5ffQIXyz9MfLQ3H01hoIjPME
	 KvGileULLNUsDMNAebAtc4/sEL+QJCmdQKyNr9SHsTkJXAYiHv+hY5Qjq9jy1MtotOt4o
	 uN3JM33RUbaYkpRQfB81+vYYxOeXO1BejmFQCgMsYSnvUVNeFGOU9GswnBU7jGCIxLl7K
	 aaO0vvjN3ku4TJXp5M80nCDekNRxIxD2jZW5YRih4A+2Bxg0ms126V8V1aCuyI2rfve+F
	 UgjAcqVcGLoXob+p2SbbQhE6duiiu2r+2VkTlCNvdjY1DnftC5fy39vdxn1nqylDyFQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=nRrtPptL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.32
Received: from BL0PR03CU003.outbound.protection.outlook.com (mail-eastusazon11012032.outbound.protection.outlook.com [52.101.53.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C36F1606A683
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 13:48:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C36F1606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=nRrtPptL
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=T7iuwiJGjEOBiTnIhii1+7jDroJULid1O8BLXnZT/MZQiTHaJXMOiBD+Jy7V+WSPBVGJFp/nVV9+om10VAz6zCraLwlag3wt+L3LIikETkLkG9buEyJQrDKncVp5hmbtd8Zy87Z4bXniZ0yjNyLXnC7Fe95eenuyACFzz35C9kihGWCHPOHFUBRAr+eTvtCD0jcGWEcFvfp4KMgRDEAouWyTByapQLw9+frS+DXw3jViT3Q/lpT9S/FbrBvPhnP3FUxnRQ/QGkEHhgqV3n5d72ip7IRjnC9MRlnY4VOAeZslioJYOd+m4wtKpbLYIcaR7RLu7z/k2kPWDHa6yO+m2Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=FVqn9Zo9Y6XE6JZ45n5WrW4Lmr9ioh2WK8tchNvU4jA=;
 b=rlOWObE9QVuNi/K3rh/M4nXIwiEzLo+zvyl30OGv4jl9HjJoDY/6CFFY6EE7HULGrMRqR5/rm9nfxLFQiNm73xpTtf6AJndiCdknZWoafDK7HyD4wLUCIf4b8FpYOkXaMPX7az89ZBkz8HBKqZ22OyS8ecUlg7Y3AJ6j9QEEKathIrlWQ/voMAkzgWKJ9MPScr2cxOUZpl611fGcLhCy/AZ1KE5HNU5a/d7TaMsae1WY0vumxdWlaWd3BL+SvLPAvOv95xV004eWkJtunQOLXIWmhFPqx8Aeqey6sH0yvvrMbJNezk1CkR5kH1fmIi/kA5WZjFX05/1z1uF0zfnNyg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=FVqn9Zo9Y6XE6JZ45n5WrW4Lmr9ioh2WK8tchNvU4jA=;
 b=nRrtPptLPJmq16AuG14KBZ4mW3owHzuAlbrUojwtwukc0oytn5/Dz/UTiWNx/cRPBDt1T6H/H6S5oTPNaCE8v93nYJkGVfYzblzqveXX6lnAZCiVycdSLmBXaNdMH/ZJjdf/d9dgW2slLcQ26UOxXrR8/CMrsFWY29qIs7SHA3IchToldAX52v/fWbZqfdwXGNJikCf57iYncxWl+bjAp/ne0xLR0d0kOXAoJos8e46pwyVMUx5Z5yR+NsfuCYCoQHBqMdC7b981Db7lO/GHovB95RBJjWDBrP3GyrBDKVfoWlPRwKDyjhrIqjO/3CEb00q5lcuwnGlcISLRd8Xkag==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from PH7PR12MB5974.namprd12.prod.outlook.com (2603:10b6:510:1d9::19)
 by PH7PR12MB6444.namprd12.prod.outlook.com (2603:10b6:510:1f8::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Wed, 16 Dec
 2026 13:48:25 +0000
Received: from PH7PR12MB5974.namprd12.prod.outlook.com
 ([fe80::f5a5:bbc3:e9da:f8a0]) by PH7PR12MB5974.namprd12.prod.outlook.com
 ([fe80::f5a5:bbc3:e9da:f8a0%6]) with mapi id 15.21.0709.015; Wed, 16 Dec 2026
 13:48:25 +0000
From: Adrian Ambrozewicz <aambrozewicz@nvidia.com>
To: Sasha Levin <sashal@kernel.org>
Cc: stable@vger.kernel.org,
	Kent Gibson <warthog618@gmail.com>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: Re: [PATCH 6.6.y] gpiolib: cdev: don't sleep in the SRCU read section in read()
Date: Wed, 16 Dec 2026 14:48:21 +0100
Message-ID: <20261216134820.2266274-2-aambrozewicz@nvidia.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261215220920.3101314-1-sashal@kernel.org>
References: <2026121501-naturist-voting-01b0@gregkh> <20261215220920.3101314-1-sashal@kernel.org>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TL2P290CA0019.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:3::14) To PH7PR12MB5974.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: PH7PR12MB5974:EE_|PH7PR12MB6444:EE_
X-MS-Office365-Filtering-Correlation-Id: 6c746b6a-18e2-42a9-0af2-08df5b7b41cb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|366016|376014|4143699003|56012099006|11063799006|18002099003|22082099003|261022105027099003|261026121527099003|261026140227099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	pB/azenBl8oLVuFvLO6/dELvG8qvr7TrALnfILwtab5sUkxXdVfRlFcCO97APcy4JRnB68RHdc4Mn3vjVwrsuChvZoRfv+CHBElf7WwzbYP1ENhJA/B3T/a0n6OEQZOJhTHYUfkuLfwrEHMnbe9fTjMwNGISS4raCFC6VKMHxRj9GZjjZvGkBCEZQABpZXC62ag38EiLADhAJ0lg4LmzfSEoVt8Y4DhKLBsLP+IcIJe2qpzAh8z/3GuXwdCQKv1nrfyechzbXZ5eA+3J+O82WdhVHrlVtS1N4G+Dcr1H1Wz4lJqx7YfqmIxFhFkik0hROBLF/nrYxghpX+Wg1WqHcMXFWZvYX6zlvwItmPlmLs6OkeLfbICsSeAaUywZ1VS3BK7NRkmklsTCUPUKX1ptiHWIYMLxrvWaULy/w7BYQbZ3aeyFyA0NcuveJ9DrJn+Y4uIQvhs6ve/jNdNspxD8Aq4ZlWUnlgpe3fGgG4OQAOZ5/ragu+XAqDUN21StSeziRXXAs+64TAZ5nndmO1GnUjWo5WyGnAFu4KDXNsvORLS+qrfxZSQm1nTTpxVpFPDAeJ6So7ocXbHmAiO3KY2NMTz8VllTTRHmr6Hkb3OaYcgmgO/KumWzib2WNuSAxfLTueteJB19QKGpyn4fQduHwNpOmqsnYXZC1bLygRIgMqY=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH7PR12MB5974.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(4143699003)(56012099006)(11063799006)(18002099003)(22082099003)(261022105027099003)(261026121527099003)(261026140227099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?7WcJU9D9sBF/TzS76BQeHTW5c2EhMqNUQ+rVVUIn2Ld27IScMfpsf6coi/9N?=
 =?us-ascii?Q?JvuPM0Xcxhw3k/DHlrEjflCJjyG6S2H6zoclsoA9IusC31+EbmAzFsL1L/qx?=
 =?us-ascii?Q?Ii/LlfPXA80JcvJNawyOCYnKsZ9cmc8YKnTtX2HyTwoVLnJpJXPazmIOd5AA?=
 =?us-ascii?Q?Jh7TpPl7T1bUE1LfsFbbMaBe0ndj2OWNS/vDFZuNd8lODYjqFt1utt0YQk4h?=
 =?us-ascii?Q?yZLAh7RxZGaK6hpQh/92YEfWVfaBhfNlDMjoeU04LA1q+IpEot6rnGiBh7Hq?=
 =?us-ascii?Q?Q5r2rJyOaa8Qq760+FkvTmpzWDVqAB27YzqdabO9BAHnOiJbJb1c3Bg8w64L?=
 =?us-ascii?Q?eKcUKKzGevoYROIAfOhgBqdutIS5Rvnk/cp6cgbCMT/VVsv+2Rn2658N+a9f?=
 =?us-ascii?Q?Rf+MaKWPhrwrUF9H0h55lisdOdFXkzb9MlDWmoEKclvWbRPLJFD19Lkejte3?=
 =?us-ascii?Q?m7K1Pm0hABSaaJNehkqULpaybt+JOu7FOeVJQD9ewUo5t7yWIJXc17uRVP1D?=
 =?us-ascii?Q?iV+V5ocJCMsgdDNdWwEjvv326o2hcjZ5IJe5cTfRuJeIztRHgKLNamHs1GpK?=
 =?us-ascii?Q?qCLbzExR/X4DwQV9tQT0+RsTvBOYvwIBufgo24aYV1n20xQ0ZYKtjY8btopr?=
 =?us-ascii?Q?UQTKJjmy8defFYX89NzdWEfxY5lbxxemYyCfv5SsrWiNEv8WeJhe4gdUxs7k?=
 =?us-ascii?Q?SOheaKy8HJtqbRj0UMdHg7l+7zliPyTCd+pkhCxLKTTJDJSZnA88KTqY+McP?=
 =?us-ascii?Q?wDAPaTP4+/96M3kzXcF21vrwLoyM/1OWRR/bHc3DmTc7R9+NGIkGYp+3dHXC?=
 =?us-ascii?Q?bjxVjKHXk6ZzUDVH8ZlgI8fc4F02LmStg8jX/p7r8wcm/FDSFCwr3BcSQx8U?=
 =?us-ascii?Q?0z99tJVwByR7tVJEi8crvGKt8iPJPLD/s9NyaEiX+rsBiuws1Ni3JOQYAeq4?=
 =?us-ascii?Q?/qYcGWx8BpUrSYBdqHS820YZlUgZb7JqY2halG3R51/yniaruAL/UTVnIE6D?=
 =?us-ascii?Q?Y3MteTN530ZMymhNy8y+8bbSforgXyWpUTN3ok0BQwtyMCwO9fFbPf2r65q6?=
 =?us-ascii?Q?qjlw+kkzfG+u0K1Gpj6XF58fhyXt1/LKSlE6gNL6PXihgob4SjiTtSXMbcbM?=
 =?us-ascii?Q?SCSa+Zr4WsjGhCQGTIW4ULK+sw9jNPV26MRU4V0S3By7mdcxtvY8kqaS+bpa?=
 =?us-ascii?Q?QB/GbnNm1sc6+ksW1sRSsc1OW8yWwcDoNAcPF6oENEssmbEEBlGT09eVnERh?=
 =?us-ascii?Q?lojqzq3e3XDqvZ4X6ov3mUKimsfGRBE0V6e5Dp1zAkuMxax46+5EAHAi5WyO?=
 =?us-ascii?Q?yU2PjX/bMhuerXdHC02TGvIeNfJYMN5jFmTB/6Dc71mBk44yekxMljvCrWfi?=
 =?us-ascii?Q?reuw7uHgLtouGMpNPsuytvW7oxibt92Fst1TKb1HZlDzndAnqzcAsG+3eCBP?=
 =?us-ascii?Q?Z7Y3VyB1HZOxKtSmYcFDI4siM+ttynJFrELOGS+vj+bEHjmbR+el2UX3t+E3?=
 =?us-ascii?Q?sS2Atf19tUghdZXrSKRK+lB/gnOYtvhuK47tzyEBTDY6u6DEBmyhQwAfZWIa?=
 =?us-ascii?Q?nvStL7isM1KzrVbyPR4xTReD05+DX4TLv6htzwpUOJgulxQebAbPquJwsN61?=
 =?us-ascii?Q?vWqJe+z39lNrTKmGHBxBhWXHRMYmap/0B3u7ZeEeyMopToi0om1Z+3sxSj6I?=
 =?us-ascii?Q?viYElLd46KuC84HC0BRoObe+Q09npWXxhPxVLx7AtqaxnBPGaTORjb3y5Yc0?=
 =?us-ascii?Q?S+ixT9o6xQ=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6c746b6a-18e2-42a9-0af2-08df5b7b41cb
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB5974.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 13:48:25.4281
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: +s+hai1aUlWIyrCMCXZopIszixl5trxC83cX7O3fDPB7Dp9JAwN7UdfIWcGbVB0XHbYle3vPbBykOw0Goir+AA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR12MB6444

Hi Sasha,

Thanks for the backport, but it does not build on 6.6:

> +	scoped_guard(srcu, &gdev->srcu) {
> +		if (!READ_ONCE(gdev->chip))
> +			return -ENODEV;
> +	}

struct gpio_device has no srcu member there. In 6.6, call_read_locked()
holds gdev->sem for reading while the reader waits for an event, and
gpiochip_remove() takes it for writing: the same hang in a different
form. 6.1 has the same code.

With gdev->sem in place of SRCU, your patch should be all that 6.6
needs: the unregister notifier already wakes the readers once
gdev->chip is NULL. 6.1 lacks that notifier, so there the readers also
need a wake-up.

I can send both, but with the holidays only in a couple of weeks.
Would you rather carry it? If not, please drop this backport for now.

Thanks,
Adrian
