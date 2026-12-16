Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.69
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797448268;
	b=YCcWxs7+mQRmw0MzRCYHJHWCSLnXap4RN+ZJPSac4vmNA1DqkqWu2BRrHbM76fAPaK4V
	 PpN0NjsS7AhfrI+jkPeF/e2nQ74XgSRW8boSNIL+c6bUmQjckSe2t4nAOcZzArdDk/56T
	 FzmENix7/raznwt5olyy+gAw+fHaNtosF+rd24joypOBw1PmfR9Y7Zn57Hdm42+BwpdsN
	 Qr/oCHU39/6B735Swp62fgQLVr04r2oFTMdtKwr4RtPHgoMHLs5sq0qr6mMew1x9oHLIE
	 rRybp0+xGpnhjCJmTANsuWEEvcBe4+CYhaM/CNqnFZcDgQlkxCWcwW8DjxGvFospwuA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797448268;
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
	bh=hx3swfEJro1EloxsYjAcXIwiJz4KJNvRcdQc96hoUhI=;
	b=x//m1VrODn3F1ZdHPbqeX7AtG2GeO34fWyXh6PIjCEcNbdxTTONnvnQuWNTwGNA7mb2b
	 DgDSSircZohehnSqecHDX8mnUabL4WQQv4j9TvgYejMbRGbUo5V/J3XAkEXpWXZbgt47H
	 vOsjhxUxbXaw8srvVHpHtIKnlvdMxOT2x79eSuWrGMh3CzSUyyVrp/MF39gV2D9i8G4aE
	 xJhhxEq5Y21ozFy7vEW0xY9+LjU6ylAUWk9PnTVQ2UvMX81YeL8o/SbEdjLsBaLX0d1o/
	 /qYhZJNaZFuSFxQKGJeX1+6KXkaSKV274DE2fBc0AO8Ho8fsJrHztVDeYm7tMT6XaAg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=rjfVUS0K;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.43.69
Received: from SJ2PR03CU001.outbound.protection.outlook.com (mail-westusazon11012069.outbound.protection.outlook.com [52.101.43.69])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A2B9606A329;
	Wed, 16 Dec 2026 19:11:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A2B9606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=rjfVUS0K
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Izj/P41WvYuJZNy56w3UFGI3KykTIe+cWvlnETwZYrLwrrjXFNUrt24LMv3PYAewx7CeQ7DpW6zFfhfaqrEM0bbueSt8SiuVzAKrbUpu6m4aTOeuijo+QCyVs8kXZMS3fU7ifjG1u4W3r2YHKslZnKY56RhUOsy0I2Nc8RN9vceFD5AiCqZE9lw81wWVaWszvhc2DwJwafYrRHxP9Pnr9fvG3dm2z65pYiq8hEyONdEEJbJ+dMLLp9R4FlvNoVffZIiNS1Tk0OKVzvO+hu5PwFA2ckZeJCJ+WRLvU4TDzGVs2+AhniwfqaIFX9nE9QvzDrom0BW/1bZFoi0RaPizVw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=hx3swfEJro1EloxsYjAcXIwiJz4KJNvRcdQc96hoUhI=;
 b=G13m1GnRBUK6ZLNPIXw/vYjlRvGgmVzEpI59doAVpRuBblTyakSdKLk4V6qkBxMMVDFVyyQ52ZT41cJtExo2nmB5EMAB4CADh9HopTTf8uuXMZI4+bim9vsVbb9fv0b7e80LwVtcZ1LucxeHvITZkVpIG+BXTZsSQcQ3LdIrLnOR9qR3d9FxtG+GWZaptWyZpA7sFvyZBU/aytI39HpVsGZKqr34lLApQf+cWiG48mfPzGBHYCh59wikLsTh7mgZD7fDHpss/eF2FUFiq+nyIDcty65uT9nv0/9LX/T+Bs3aV/ywcvWbz1ogJvf9jmEvQiYzK6IEyrEdP0BKYNOHOA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=hx3swfEJro1EloxsYjAcXIwiJz4KJNvRcdQc96hoUhI=;
 b=rjfVUS0KNK+5hyXPKsdRdziHID10bIOH/MjvnhidK9+AgAV7m7/ic9gvWert2vG6lIVPUszNg+EE2e0yNsGu2z+8J6TkYA/Xd7rD9jAxU8YDbfqvcF8R6I8Bnkq0CFzofkMoOyp8Byx1myHGlnXaj5zkSLbh8ae7xEEpoD5dN4iRSYeq+4riOQZwExTgheLAatNWvWKRyu5rY5SUaXOxh1kGqP0GSkXPlqYcFF9QSv4ZXGZacG5xB7tTqNk6uloezOkI9tCbp4S/wDgtfFwJmzhWm0Mowj4/7c8PSJj3ePwVRarfwjZwsiJ24EWHI7lrG83gDBncsUKG5c7Io/gwPw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from PH7PR12MB5974.namprd12.prod.outlook.com (2603:10b6:510:1d9::19)
 by CH1PR12MB9576.namprd12.prod.outlook.com (2603:10b6:610:2ad::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 16 Dec
 2026 19:11:03 +0000
Received: from PH7PR12MB5974.namprd12.prod.outlook.com
 ([fe80::f5a5:bbc3:e9da:f8a0]) by PH7PR12MB5974.namprd12.prod.outlook.com
 ([fe80::f5a5:bbc3:e9da:f8a0%6]) with mapi id 15.21.0709.015; Wed, 16 Dec 2026
 19:11:02 +0000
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
	Joel Stanley <joel@jms.id.au>,
	michael.bommarito@gmail.com,
	stable@vger.kernel.org,
	Sashiko <netdev-bot+sashiko@kernel.org>
Subject: [PATCH net v2 2/2] net/ncsi: bound filter indices by the bitmap width
Date: Wed, 16 Dec 2026 20:10:48 +0100
Message-ID: <20261216191048.1672042-3-aambrozewicz@nvidia.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216191048.1672042-1-aambrozewicz@nvidia.com>
References: <20261216191048.1672042-1-aambrozewicz@nvidia.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: TL2P290CA0001.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:2::19) To PH7PR12MB5974.namprd12.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: PH7PR12MB5974:EE_|CH1PR12MB9576:EE_
X-MS-Office365-Filtering-Correlation-Id: 3825b821-7f4b-4206-ebed-08df5ba853ad
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|366016|23010399003|1800799024|56012099006|11063799006|6133799003|3023799007|18002099003|22082099003|261028144727099003|261026121527099003|261026140227099003|261022075727099003|261021123027099003|261102123227099003|261022105027099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	XYDSaylE7JfAY+zj6cc0pvZyiB4M30Aav9WuDx/jDnhQDm9v4tgevIzcmE0+j9nRXF4iH8dh17npUSjAmcvListt9JHPteb4CN0F0b3Ur1WogH8AFQFRv6XorLOW6/39t4OQhpUrxuKDCEEh+nSsN8EIi1a0z4cG+3z/jrc6Nh1c5Y8SOpjUVHSexoHno/2ZXxHIAc+Kiti+kxieCIZoOPCdSuL7VqhOl6Dq0stWU3bwS7txjXyjv71brKQRQeHCsYoqriOGKh9+PpbTQC6hQJAp9nB0GFJ8EwguLYYRh3eIgyot4wu1kaT4cTAVC5lcByJ0L52cM/wtbEGPTY9GyU55SXj89tweDRfkG4srB3L2Dvk1becYLVWGBgeH4UxktxNooyzcLbCr7iPObPbcjoZBEO+CrTc7ze5y1Hc5UtQjtEbGVA5XJjrWnPtuQazFY1gsiMffg+NKApxJcHXMSo5F2ctuC+GyjGXnsNeOSC8H8cKzCKbJhgQOIhcoMhlb4YTBaLyKT4qE6CuMDY4CDN4ut3uCb9ff/Qz3JFaM3DXYUxGP1kEMweUG3X1WkYP9N04X4j8llb6jwO+mM0/SYWFHNjvm3sAmtVDeih7bgRvL7ykLYCFVgAZahC3gJN9OcqU2EM4BYf1ymeeeEmzGdskjxYqGmCPyx8ErPeiT6vw=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:PH7PR12MB5974.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(366016)(23010399003)(1800799024)(56012099006)(11063799006)(6133799003)(3023799007)(18002099003)(22082099003)(261028144727099003)(261026121527099003)(261026140227099003)(261022075727099003)(261021123027099003)(261102123227099003)(261022105027099003)(261021121427099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?Ttuh3E1lnZzpLF/L/Mz0faiEm2+roefwA7KvN6vQs79QZb6lG70nvpoo//ME?=
 =?us-ascii?Q?sW5YcbD8v46xVoiUXZnxENo1npdZr+3iFtkTLo2lTLDRWXM2Q45b5HN4P4M9?=
 =?us-ascii?Q?UuMzI7zoyrgMmGuKRH15DEkEy7sJf2PIgH8GYGSjBtobuWKeA5ibFb7ck7zF?=
 =?us-ascii?Q?X/sOWDtnuWLQ8XoWmxs3HjGj3Xt7ylAtABZWZjHn8oy/QsTxXD7Eo3dgQHLI?=
 =?us-ascii?Q?V0t6VFC9i2esHtkuBN4FdQOeQTM2T4V0xcCO+XXMoLiBQBSI9a4i9XSIxQMy?=
 =?us-ascii?Q?yT1DtcuIKdzk58I8ZT86dKGq4J7cfj2B9AKrAnfZr3jAq/UEiC7WUZkXpE3O?=
 =?us-ascii?Q?CujqTBc6wBekM+vHC/yNiqqqqvM37mlTZdPeKL4Gr/LlBloAR++EfcK0G3Lx?=
 =?us-ascii?Q?oZaNBqqjqGBwichGX1J6pcKuK6YUyXhtWuJ1EqFd3YH7TXKK5+WHR4kg0O/h?=
 =?us-ascii?Q?A4hIr7pT4kUoxRQ4ePgkffqiCEYd6ByG8LS9Y74JCBH2IO+CMm5MbuKVHA9X?=
 =?us-ascii?Q?5GmeCvbKzzwv8MD2NRZ6PHUflhWvqBRwzd8DKI+fNhTGTUjnFtNS8tz7MGW7?=
 =?us-ascii?Q?zRudygAivHZMV2NflhgmvgzNz11UxDv0bYGhHwULxJLU0wI5OrFI+vm7CMfZ?=
 =?us-ascii?Q?YW3d0FgudXyiQq1Qiw7bAQwpE34y+E3KjCSiLVi5P4q5+WzxnEJHAYYxttuS?=
 =?us-ascii?Q?7Jvvy8Y30gbAX5L5oryikfiIUINEzjPB/LCzz8dv1S1pxmc0Hg8OEkyFP6lw?=
 =?us-ascii?Q?lX8vbzrGstD6O9rY4Ajq4+sKrpQg85dNzeXGEHbBDs8snUCBWKbBZG5Ydj7S?=
 =?us-ascii?Q?Uvyn8kcc+3lECW5ma033KT6fOlpWk8N8RIpc+gQS/v796YJC/edfpn5I1ov7?=
 =?us-ascii?Q?3iTCEySFCWuALutdkgeIrRZBPdPCwg/MKg6VLYzJPOnoTqupb6l+D9tWMxfo?=
 =?us-ascii?Q?63pGx8298KQknuP/2X4DUT7J3jfOfKVxIsXmvCmJhdbj3x9WMmHYPxHeqmhJ?=
 =?us-ascii?Q?Q8Oir3Wa9En9+k19l4bEr811uyIeGKI+IpwNv6VKOjkqqh/CgfQhzuhArL2g?=
 =?us-ascii?Q?EGX5i0i38CopV4wZSEPLf4RhZGTqtpYKouF2l7x5R343UILG1ca8IoHKzWAY?=
 =?us-ascii?Q?h1jtKC1U4PTY+Puu5h6IlPhRFK05ia5HfJFDmrNg3hcxQ7Qc6Pa+JOjp4FKd?=
 =?us-ascii?Q?uv6+VmLG1CjL4jbh7bs71QZuIfjHcb2DgMpL8xDtdjW1QJK4Qf0BqHQpZjCl?=
 =?us-ascii?Q?TtpGw3VOahpVxu8yBI3XJpIK2oAZw4CSaXrPqQYQj5wE4IMQGhA5XuZe01zL?=
 =?us-ascii?Q?E76zmp7TMIDelxT+RawGEgXiO8sksxHbzAcOihDJRZjIszX8aMmMSDKZFiTk?=
 =?us-ascii?Q?DyNhiK2o81cQy/yODSIdJ0geB/SVA+h9PHNoyRhJgQCbypWNldYop2OtR/LV?=
 =?us-ascii?Q?GibOPSGBJmtDI+21gqGGgoOHb66/A0xDm0PPTwUiLYbyAv7k+MbslbPHVX9/?=
 =?us-ascii?Q?jMkxsGI17QTmYaFkaIEX9fXn7gCtSrkf221hxR+CYMmINprf7dDH7EnUiLtf?=
 =?us-ascii?Q?TPRqukNQ82uJ1l21+o6QcnJp7+wOdaH0BrrQogR6WYHsQxynAzrnFZoS3iEI?=
 =?us-ascii?Q?l+SfzA/1eQof/E1JdpIJhesM89wPB+Qdb0Fnhq2Rt1jiLLdARxHgNStTBKR7?=
 =?us-ascii?Q?1JOr21Ke8+YzztwVaK0Hj7gHpS0aU4qgXCUIS8cgfWf6v1fsp0/c99h9NfTX?=
 =?us-ascii?Q?eetlMmHKRg=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3825b821-7f4b-4206-ebed-08df5ba853ad
X-MS-Exchange-CrossTenant-AuthSource: PH7PR12MB5974.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 19:11:02.7902
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: yqQL27Rdzy9ajh7laUdnXIr3AEOhHOzx/kPaD4Qby3LblAFT5mJBSO/H+EP9gDl7PYpCqQCvCIu05HiUfrRpFQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH1PR12MB9576

Get Capabilities stores the controller's VLAN and MAC filter counts, up to
255 each, but each table is tracked in one u64 bitmap followed by the
table pointer. clear_one_vid(), set_one_vid() and the Set VLAN Filter and
Set MAC Address responses index the bitmap up to those counts, so past
bit 63 they flip pointer bits and store through the result. As responses
match requests by instance ID only, a Set MAC Address response to any
command takes its index from that command.

Use at most 64 VLAN filters, with a warning, and reject a Set MAC Address
response for an index past the bitmap. DSP0222 allows at most 15 VLAN and
8 MAC filters, so compliant controllers are not affected. This needs
the previous patch, which rejects a Get Parameters VLAN count larger
than the table.

Reproduced with Claude Code in QEMU, without kernel changes, against an
emulated controller reporting 255 VLAN filters: the first configuration
oopses, and completes with this patch. net/ncsi has no selftests.

Fixes: 062b3e1b6d4f ("net/ncsi: Refactor MAC, VLAN filters")
Cc: stable@vger.kernel.org # needs adjustments for <= 7.3
Reported-by: Sashiko <netdev-bot+sashiko@kernel.org>
Closes: https://lore.kernel.org/r/179717027905.3136.17962750747770288452@kernel.org
Signed-off-by: Adrian Ambrozewicz <aambrozewicz@nvidia.com>
---
Prepared with Claude Code, which wrote the patch, this message, the
emulated controller and the tests below and ran them. I reviewed the
patch and this message.

Not posted: KUnit tests under ARCH=um with KASAN feed Get Capabilities
15, 64, 65 and 255 VLAN filters, and Set VLAN Filter and Set MAC Address
responses for index 64 and 65. Without this patch 65 and 255 are kept
and index 65 moves the table pointer by one; KASAN stays silent, as the
store still lands inside the table. With this patch they pass, but
without patch 1 Get Parameters for 65 VLAN filters after Get
Capabilities 65 writes past the table (KASAN); with both it is
rejected. In QEMU (romulus-bmc) the unpatched kernel sends Set VLAN
Filter selectors up to 89 before the oops; patched, it clears 64
filters after one warning. 15 and 64 run as without it.

The same two bounds were in an unmerged series by Michael Bommarito:
https://lore.kernel.org/r/20260422160342.1975093-3-michael.bommarito@gmail.com

Stable trees need patch 1 first, and the Get Capabilities hunk redone
by hand: before v7.4-rc2 the table is allocated with kcalloc()
(0af298e62e5c), and before v7.4-rc6 the Channel Count clamp
(c37dc36c4bfb) is not there.

 net/ncsi/ncsi-rsp.c | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/net/ncsi/ncsi-rsp.c b/net/ncsi/ncsi-rsp.c
index 3187513d62e1..3e410ba6864a 100644
--- a/net/ncsi/ncsi-rsp.c
+++ b/net/ncsi/ncsi-rsp.c
@@ -474,7 +474,8 @@ static int ncsi_rsp_handler_sma(struct ncsi_request *nr)
 	bitmap = &ncf->bitmap;
 
 	if (cmd->index == 0 ||
-	    cmd->index > ncf->n_uc + ncf->n_mc + ncf->n_mixed)
+	    cmd->index > ncf->n_uc + ncf->n_mc + ncf->n_mixed ||
+	    cmd->index > BITS_PER_TYPE(ncf->bitmap))
 		return -ERANGE;
 
 	index = (cmd->index - 1) * ETH_ALEN;
@@ -790,6 +791,7 @@ static int ncsi_rsp_handler_gc(struct ncsi_request *nr)
 	struct ncsi_dev_priv *ndp = nr->ndp;
 	struct ncsi_channel *nc;
 	struct ncsi_package *np;
+	unsigned int vlan_cnt;
 	size_t size;
 
 	/* Find the channel */
@@ -820,15 +822,25 @@ static int ncsi_rsp_handler_gc(struct ncsi_request *nr)
 	nc->mac_filter.n_mc = rsp->mc_cnt;
 	nc->mac_filter.n_mixed = rsp->mixed_cnt;
 
+	/* One u64 bitmap tracks the VLAN filters; DSP0222 allows 15 */
+	vlan_cnt = rsp->vlan_cnt;
+	if (vlan_cnt > BITS_PER_TYPE(nc->vlan_filter.bitmap)) {
+		netdev_warn(ndp->ndev.dev,
+			    "NCSI: Channel %u reports %u VLAN filters, using %zu\n",
+			    nc->id, vlan_cnt,
+			    BITS_PER_TYPE(nc->vlan_filter.bitmap));
+		vlan_cnt = BITS_PER_TYPE(nc->vlan_filter.bitmap);
+	}
+
 	nc->vlan_filter.vids = kzalloc_objs(*nc->vlan_filter.vids,
-					    rsp->vlan_cnt, GFP_ATOMIC);
+					    vlan_cnt, GFP_ATOMIC);
 	if (!nc->vlan_filter.vids)
 		return -ENOMEM;
 	/* Set VLAN filters active so they are cleared in the first
 	 * configuration state
 	 */
 	nc->vlan_filter.bitmap = U64_MAX;
-	nc->vlan_filter.n_vids = rsp->vlan_cnt;
+	nc->vlan_filter.n_vids = vlan_cnt;
 	/* Channel Count bounds the per-channel walks in ncsi-manage.c, and
 	 * the channel ID is only 5 bits wide with 0x1f reserved. A controller
 	 * that answered on this channel has at least one channel, so keep
-- 
2.43.0

