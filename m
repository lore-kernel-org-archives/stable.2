Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.42.122
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796617419;
	b=kY3EeTvvG0Ln3CAryBMgH7PXaDo39cG0pGTQFlAUWuK2+WI513J1SmTV50QrOKbIgyYn
	 WRM66wrccbxnDElvMV9EKP79ZneZkdy8EY58DquXpx8ZeVrY5uRPElEnTKmL0MxsE0RaH
	 53HZ5/dmy/XcZI9xK4fClj130Da4mpBH+OkSzx91TGTEKQaIpX0tlKph5sv3Yv1Mdhebk
	 1YT2/PmgWb9sSmoqm9E9+ABNmTxodfKMrKeRByc+v9/EvNVXbvwyoq6nVc9rbG3gv8Nsw
	 6oDKIO9uSiFUCw7tL2VU/Q7kPFQVS7Bf/Z2MIyEMs3Xqcmb+bQ94NQOJxxvcoPaUEeQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796617419;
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
	bh=kOQX0TQiNUzt5gXQ0PVAppbJ61ENVDKbdI+rDHQxY8g=;
	b=t+bX8LLIqaBL0TsGn3xw8pPyan8l49cL85AvBs9ZiTz6RGdjQKPMbkWiLQ79mpOn7Xy7
	 uFwUIEaf3xA2V5sbVDMwTRTvo+dvn0wP+tFCYx0Gdqz0gzfnJ7WQTjUsXqlFepqGbmkGc
	 dJeMP+KWOQwBsHv0EpXW9INHrX24l1v5tLoHzWbG4spvRCcNR4jqd4J6w5bGiS/b4Y6D8
	 mPsoP7jtQwJBP8YdiI7KjcLfPHheRyQlNyop8Noj1UEftNb6TmgJHiBAraPxsyT6REk4a
	 JmcRaSE+ZbY1GWYzFqvVEUIWBD0tfLMq88rg4cQYNWC1GFyfm+z1cMm0nvVuNa0OvUQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chipsnmedia.com;
	spf=fail smtp.mailfrom=chipsnmedia.com;
	dkim=pass header.d=chipsnmedia.com header.i=@chipsnmedia.com header.a=rsa-sha256 header.s=selector2 header.b=eFiSXEtj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.42.122
Received: from SLXP216CU001.outbound.protection.outlook.com (mail-koreacentralazon11021122.outbound.protection.outlook.com [40.107.42.122])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 637F0606A685;
	Mon,  7 Dec 2026 04:23:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 637F0606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chipsnmedia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=chipsnmedia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=chipsnmedia.com header.i=@chipsnmedia.com header.a=rsa-sha256 header.s=selector2 header.b=eFiSXEtj
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=sKIhccMtHtTWODJDWnnxotTkiY/UsrETriEWeQMHfK1S+kH8zwxeAglnKWxcB6oL9ghKVaQWR2QpagdONQiWReXFu0hdsrg0tbiT7txyFBdE4DGJ8RY07yZLnY/gHcOSgOrFLL7s4P3YP1h/iN3dgfiDOWGaakldoO7rckHCBMx5DOm97XN46hhxUk/f/aG9i8Gkydcg3Q6RbYbQ+7C8W27nQFvK+bcm8oAoyTCka6w8ezIP8O2jj6TnbCP6L7NefLfTxiFwMu432oWnkrWMiG+afL6M7dp80zF9Exi7MwlyI3YleqX3K1wNHHAZAXLCPzhm+qP5VRKd6lLdT7Hh6A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kOQX0TQiNUzt5gXQ0PVAppbJ61ENVDKbdI+rDHQxY8g=;
 b=sc4O6dFU9MWZjoyCD2RK+ZbIUCsg8mZUqLZDd+hiHj7qUx2Xl8mzlMXudVeJhpc+okRHyc7x+dkLLQls/1r0zX5ufYJ8C7ikc+ne1GHLWiZ6rMLM1KUwyp1BIv8fyNViTiUgQNnp1LrUa7uZlWkFftM/cUGTygMDBE75F+tVrUPphLhpoX6BaljmWa9CfzWFsSaqX+sLuNrPjZEiatbJG5eitD7TCpihRzfqMAztpmbe4v+HYC/k7I8XQJrg7DlkgRl+9essM9ASZmJuYaDVp5O4BDUb5Gil0+59DLW0ZftSmB2MSaohgN/ML/litqLcTuIwja1QiCLR9vbTFNVjYw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=chipsnmedia.com; dmarc=pass action=none
 header.from=chipsnmedia.com; dkim=pass header.d=chipsnmedia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=chipsnmedia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=kOQX0TQiNUzt5gXQ0PVAppbJ61ENVDKbdI+rDHQxY8g=;
 b=eFiSXEtjCmIuykJPcVRGYEYxZFbyS6S4v0hRcIoD7cHZKLNmERHPt//QyZ0VZfWcCdivGFCmBbPn94XPlbwQIuKuWaTaFf8v9B/hr6zSsx45O660PxL29/1XFOYPZEwPxYD9zMLREVOAI/ErcwZ3ixRdHlC6YuOY/mrbFPpkk0dgm2/nP9c2ux3AvtLJyvOFTRhdw6QQ0jcx4zme02/MgMxhYRKRTnN66POJEqSho+Fr/X2Ubo1ljB/VebJeDeDIcU9ajzTmXSNlr4t3zp9ypHFmFKM7hHbTiQcWje9wTUuc1Ahy9YmtfNIYWQR+2plAoFTMWugx9wbNebRJysIpmw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=chipsnmedia.com;
Received: from SLXP216MB1148.KORP216.PROD.OUTLOOK.COM (2603:1096:101:f::14) by
 SEWP216MB2978.KORP216.PROD.OUTLOOK.COM (2603:1096:101:29a::14) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.15; Mon, 7 Dec 2026 04:23:33 +0000
Received: from SLXP216MB1148.KORP216.PROD.OUTLOOK.COM
 ([fe80::8f6c:834c:6cef:7be]) by SLXP216MB1148.KORP216.PROD.OUTLOOK.COM
 ([fe80::8f6c:834c:6cef:7be%5]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 04:23:33 +0000
From: "Jackson.lee" <jackson.lee@chipsnmedia.com>
To: mchehab@kernel.org,
	hverkuil-cisco@xs4all.nl,
	nicolas.dufresne@collabora.com,
	bob.beckett@collabora.com
Cc: linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	jackson.lee@chipsnmedia.com,
	lafley.kim@chipsnmedia.com,
	b-brnich@ti.com,
	hverkuil@xs4all.nl,
	nas.chung@chipsnmedia.com,
	stable@vger.kernel.org
Subject: [PATCH v3 3/9] media: chips-media: wave5: wait before retrying a refused flush
Date: Mon,  7 Dec 2026 13:23:17 +0900
Message-Id: <20261207042323.4374-4-jackson.lee@chipsnmedia.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261207042323.4374-1-jackson.lee@chipsnmedia.com>
References: <20261207042323.4374-1-jackson.lee@chipsnmedia.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SE2P216CA0148.KORP216.PROD.OUTLOOK.COM
 (2603:1096:101:2c1::14) To SLXP216MB1148.KORP216.PROD.OUTLOOK.COM
 (2603:1096:101:f::14)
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
X-MS-TrafficTypeDiagnostic: SLXP216MB1148:EE_|SEWP216MB2978:EE_
X-MS-Office365-Filtering-Correlation-Id: 31f7b600-a98b-4dac-1103-08df5419daf2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|23010399003|52116014|376014|22082099003|18002099003|38350700014|10067099003|56012099006|261021123027099003|261026121527099003|261102123227099003|261021135927099003|261022075727099003|261028144727099003|261026140227099003|261021121427099003|261022105027099003|261009223027099003|3023799007;
X-Microsoft-Antispam-Message-Info:
	coS57TvQ895FT4RY3Gk5FQ1VfWtOjVPkPu86uV4RfsX6U/ByIiBMDch5Rb8zEU8Ayom8ZWgN5Dh+uWxM/Ud8xHTuKXLVtvuQlJNNKKlqtIai+PIjBOXQASEaOaYVvrvEu/oeydH1s/oMU3JetUzVMZ5syk8YZfmIX+SDa3S+pl28TdEZ4UIK7L2eJvDiGECrBTueF/p7Wy7dmlfTw/D++P+y9VrNis9Umrox8hq/Zu78a75qwMP87OdCD5N4Cdj/ZQLV9lAgsjAMIs44/2GdlMggNEzpo/vxWnrC8rj6lyWmdJHlXxPcebRo05HVedsKzV5PISAtFGpIAbmbgLQwmIwymJJVrB/u++B2iI4S1bK2yun7miTUR2EPPumV+1t+dphDTmRm/Cr5gml8mnmKWaEGWWwsjUw7WPQS7+EIJsjhEFNXARUVE9ENm2FwtWYMlgLX8igW35mbipqRfk+bZp2dujt2gLpX/srP/d0Mv/Popgy1z/UfVgvLqgslyzmaF/CNWvzafrYfuwkhRV4vKRwHssC2dB87zBVd5qvNF5VDqPOoWIXf4arte8Fx5YK+lVyyMuwCiyayjEktnjZSbY5fKa7mZ6KtCPxQUUl/HexUy3MD+F2YLq7xj9HRiM9Hv1ylcHZe4E60wzHiCW5nsXVZWPVypo5gb17z17Y90oviCH6WWHY8qacKga/g8MLp2wtxUtK9dfuShUbeLGFcPNigC7JtY67uZrVK/nqNg+A=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SLXP216MB1148.KORP216.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(52116014)(376014)(22082099003)(18002099003)(38350700014)(10067099003)(56012099006)(261021123027099003)(261026121527099003)(261102123227099003)(261021135927099003)(261022075727099003)(261028144727099003)(261026140227099003)(261021121427099003)(261022105027099003)(261009223027099003)(3023799007);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?v2bBthPGyXXRUVCqZsLo4IpB3XLnWu2boIg6Hr8wQZFUYdXv0VhUVyIe7/2Y?=
 =?us-ascii?Q?mOqfS8W6wL5/rBAWB5qXB/Ch93O+u0woGFncxiTydQHwn2fGloc7gHO8KeHs?=
 =?us-ascii?Q?7NnijiPDGNWk6sdeAbgXeHlYAc68QNSL3d70qzM/oSRm9HA3ZobjGVMmv0Mf?=
 =?us-ascii?Q?opESOUiZwmJuun0pv1CBQ3z924MOJDA1D1pLBkXhLsWQ+ql1pjOb7sxrWp4Y?=
 =?us-ascii?Q?Uwzec3qEXeh9MzRp2fj8FVbcka1Ivesxc/eI8+MSvey2r/QVMyRt7jQgTSqF?=
 =?us-ascii?Q?bF+pR5nAQFiK52Jy4wWdGBVwdkxVqMBoIC0N9pimH1LllSxXegixCk0pfBHK?=
 =?us-ascii?Q?+zg5qGJQbKTzRY7jL9JR1dElhFv+nh5p86WeiIBYu6AIc/kbuaYu5e4luydJ?=
 =?us-ascii?Q?NsMUsWzg72yYfBrjpc16uvclGCEUCL8HyCn2zuraKk+A4eXSND3LXIL90KnF?=
 =?us-ascii?Q?z9MYKXuP3d+U209YHBVJc9T5b//U5gqQvJawM3XWduNTIt58SCKBakUOMsJC?=
 =?us-ascii?Q?5vDqi2pqHvdrYo690oaSrcZfVnnVFgrWOgEdM0wmDwY+yHE7cXUgrkFVpIE/?=
 =?us-ascii?Q?J26H4fzdMPgouf+jLBXSIlRLj/ccmf59j2mlxEp7D2vcj5ugjrlyxLl9yZmz?=
 =?us-ascii?Q?AfjtZ0oL82SgLJmPi87QsuRtuJ1dfjiQ+oiyiQRW3i1a0nYgHM+30yOnjc8o?=
 =?us-ascii?Q?hKZLx+kdQYYGKKUY0MOs7Uk7Nv6XxFCcgdVuOn+vU3zJLOU1FLoWX/Dq3lMH?=
 =?us-ascii?Q?3eChRyuN/ds5Gmv1sBLq68SAfJRP7wNU6vRU6TH2dIU5A4koXpJgjjM8/8qT?=
 =?us-ascii?Q?xJnBfna3bUUvxTaZTstJQ5x0FmGnAZPBmypQdVFD/hqNrc4yQKwoGdnDGhg9?=
 =?us-ascii?Q?v8XAJyJZlsum7dskt0OgpJ6j+pnxyjFDyE/bgMJ471gWopOyPH5Z4vdbjKcm?=
 =?us-ascii?Q?EPIAeOofoifY/MTf3Z1+3b6LGjoZoiYJ5sfwF0lHOcB/fS9XzDGo5dtL1s37?=
 =?us-ascii?Q?oQxer1h/hQ3t5cLiuyRJS2k7DeU9GM0OOUFcT+3pAMMxnWYi/+60sM+8ynwW?=
 =?us-ascii?Q?QcgcnRWYcJTzL581OU5aR37+QCvHx+K91cI0bdtxaXqmeG9tlCSjl5Yn0odQ?=
 =?us-ascii?Q?THR3l5pp+ugfJprlbqbHPJOuH7CTPy6N68qIPltkilwhcDi0jVfWCsaVOW/Z?=
 =?us-ascii?Q?ujVSRfEktainXN/jZsEaaZkd/ook0gqJVdVbN5FUhX5tG5MlwBZLuQKQ3DDq?=
 =?us-ascii?Q?clBXFvCC8XcrhFilkmA4m7XGhwsdWz7AosAjPftogq9+lNnG2PlWGVVgya+I?=
 =?us-ascii?Q?qWlNMiG1ObNoY8KaCKNlnh8TiMtx4gUbJiXLCwKNn9cx5cD5MI2fgArjTxoS?=
 =?us-ascii?Q?pj9l2cxyrgp7a5zmDuxf7M71ioRtOj6wrrgp3Yfi4MOUIdOnX/afR62bP3Gf?=
 =?us-ascii?Q?Q+6bN5F84iPpS8V3G5UYwq51x0jE3YclQdX9+4hJdkQSN+Gaba9htiMQsl84?=
 =?us-ascii?Q?9iQkrBxbaB5zyK8l3vkFO62DgqylqPno3+yd4RuvITEMaOy2Ky7odqEnh/3X?=
 =?us-ascii?Q?HGRfA9B3ATiMtjwxwrKEfLqrUjq3gZr6tJxc0/5SQK1G9o9g9Az7VCsQ7oo1?=
 =?us-ascii?Q?X4ptScnbKGHBB3e+8f7iTOIVkAjqBSMy9HEuzjGnyHWqoJJylS9meFXy3535?=
 =?us-ascii?Q?v1ntZdVffiJwpSHWH8XLgJX02Dt3vfcMHbGGuixFuOdddOWRXgeEdYIT7qej?=
 =?us-ascii?Q?dvJTpib+UdcemJYbNY/9CqZ5srvsBgk=3D?=
X-OriginatorOrg: chipsnmedia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 31f7b600-a98b-4dac-1103-08df5419daf2
X-MS-Exchange-CrossTenant-AuthSource: SLXP216MB1148.KORP216.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 04:23:33.5713
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4d70c8e9-142b-4389-b7f2-fa8a3c68c467
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: AMbxFSUAgwrI8OKORjl8DQVbFUFCOVSSwc0xNlIDi+pqxQ4YGOMpSdqlRYZ31CGiXMCDMJfyROmq6IZJxItsscVgVscUsqjD9wDgalj2jGo=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SEWP216MB2978

From: Jackson Lee <jackson.lee@chipsnmedia.com>

wave5_vpu_flush_instance() repeats FLUSH until it is accepted but never
waits between attempts, so the whole retry budget is spent in a few hundred
microseconds - far less than a large frame takes to decode. A flush issued
while a picture is in flight is refused every time and gives up:

  Flush of DECODER instance with id: 0 timed out!

streamoff_output() then returns -ETIMEDOUT without resetting the ring
buffer and the instance never decodes again.

Sleep 1-2 ms between attempts, and only use dec_info when the call that
filled it succeeded: otherwise index_frame_display would set a display flag
on an arbitrary frame buffer. With a flushing seek every 500 ms the decoder
stopped after 519 frames before this change and ran past 2072 with it.

Fixes: 45d1a2b93277 ("media: chips-media: wave5: Add vpuapi layer")
Fixes: a2c75e964e51 ("media: chips-media: wave5: Fix a hang after seeking")
Cc: stable@vger.kernel.org
Tested-by: Brandon Brnich <b-brnich@ti.com>
Signed-off-by: Jackson Lee <jackson.lee@chipsnmedia.com>
Signed-off-by: Nas Chung <nas.chung@chipsnmedia.com>
Reviewed-by: Nicolas Dufresne <nicolas.dufresne@collabora.com>
---
 .../platform/chips-media/wave5/wave5-vpuapi.c  | 18 ++++++++++++++++--
 1 file changed, 16 insertions(+), 2 deletions(-)

diff --git a/drivers/media/platform/chips-media/wave5/wave5-vpuapi.c b/drivers/media/platform/chips-media/wave5/wave5-vpuapi.c
index 4c1842f02c88..e3cf1d99e510 100644
--- a/drivers/media/platform/chips-media/wave5/wave5-vpuapi.c
+++ b/drivers/media/platform/chips-media/wave5/wave5-vpuapi.c
@@ -78,13 +78,27 @@ int wave5_vpu_flush_instance(struct vpu_instance *inst)
 			return -ETIMEDOUT;
 		} else if (ret == -EBUSY) {
 			struct dec_output_info dec_info;
+			int info_ret;
 
 			mutex_unlock(&inst->dev->hw_lock);
-			wave5_vpu_dec_get_output_info(inst, &dec_info);
+			info_ret = wave5_vpu_dec_get_output_info(inst, &dec_info);
+			if (info_ret) {
+				/*
+				 * A flush is refused while a picture is still
+				 * being decoded, and there is no result to
+				 * collect yet either. Retrying straight away
+				 * spends the whole retry budget in microseconds,
+				 * far less than a large frame takes to decode, so
+				 * the flush times out and streamoff_output() bails
+				 * out before resetting the ring buffer. Give the
+				 * decode time to land instead.
+				 */
+				usleep_range(1000, 2000);
+			}
 			mutex_ret = mutex_lock_interruptible(&inst->dev->hw_lock);
 			if (mutex_ret)
 				return mutex_ret;
-			if (dec_info.index_frame_display >= 0) {
+			if (!info_ret && dec_info.index_frame_display >= 0) {
 				mutex_unlock(&inst->dev->hw_lock);
 				wave5_vpu_dec_set_disp_flag(inst, dec_info.index_frame_display);
 				mutex_ret = mutex_lock_interruptible(&inst->dev->hw_lock);
-- 
2.43.0

