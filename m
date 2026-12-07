Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.43.137
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796617421;
	b=sUdaWD3Y4o2H+foGg2g+bOdRKMnBXl37cEs+KrYaNZgrRXChCetu7ZwIHnotByStI2LQ
	 SzvUfQtfTBqO9C8zno0zv3SiX6aSLCjrBOwFma/eE+v3S6P5nxhX6QwrafLF01csqZump
	 0RDP1G3tkwHflHlGq7p2LVWThylhWft9L7U4oNjUMI0JMUYEjTvxbSbfNALJRPGTfJWio
	 w9s/WR6cyVhcxQrMuNW6K6dRvbkhehFUKu3MN2qQ7jLqMyrolIJbh+Vz08kBktl64+ejn
	 M2WZ7yl/BB2dLYHq5ph7OMXfwh4xkwR2HY6jXRjrsf/xWoF8tgLr5szkN4cnPJBsEHw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796617421;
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
	bh=akmE3qw6U0mGuWcN6y/8ywuasn/udOSS9hg9CBpb43I=;
	b=ZtDEC7aKFuv2UGeqiwcNS4//A7JjBeWaePASDlsm7+FXd8Mbj4OcMAPzql9IjDsCXwKJ
	 Gd7aMpDK9+hwKmsCH30sTYL13rpk9tH5lXHm41dwaa5x0kfdhWGmhhZrz4xI+h3/Ryd9M
	 r2RjQ4aTPDhyHEHZbKUCKWoQMUy07YxLdapJkRsvgccZdM/VFOU8B3I6QoU8DzwgzXPy0
	 g107KLjc1lMqyNQEejW0oMFAfQjQbqa/orytKmZVlh8eNhcxut4vG1WPthZfEjS9Nls/2
	 ulnaOBXWEhBYcmZOC3APuApz6MCXLtA+NZEPvlTqoNmP+Nb+QQ6y/DlAeC8RZATWoOw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chipsnmedia.com;
	spf=fail smtp.mailfrom=chipsnmedia.com;
	dkim=pass header.d=chipsnmedia.com header.i=@chipsnmedia.com header.a=rsa-sha256 header.s=selector2 header.b=q6ArNbgV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.43.137
Received: from SEVP216CU002.outbound.protection.outlook.com (mail-koreacentralazon11022137.outbound.protection.outlook.com [40.107.43.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A165E606A6A8;
	Mon,  7 Dec 2026 04:23:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A165E606A6A8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chipsnmedia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=chipsnmedia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=chipsnmedia.com header.i=@chipsnmedia.com header.a=rsa-sha256 header.s=selector2 header.b=q6ArNbgV
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=bUXGrWHp2saA/9gmu4A/uumyff6xpvydbBRKw+xww2Fz/nYRw9ANr1o0L07Yz8irAGccRuPtAkHpPKipSN+f39+t/41nTK4XuOHuJMPNe4ho57LwD1SQ7sguTEYm2QpG7VpOn7GThEdytWPGLKZTHmKWHePpc1Yc6VotiBtVnPwU4RKJ9HfbY81M1E280WMSrq6SZb+8dTa+PEBymwETCeG4YwwynO3WwCAysHmJvVYdziaLaa6JrOsBzsvo4WXLMd69/Pv4GNtw9TMT59HEWWZiho8QES1fzrhBioTvl9roCP/xMqXhUFiRb8fAucng3uJ59xNSv41w4nyvWIIMHQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=akmE3qw6U0mGuWcN6y/8ywuasn/udOSS9hg9CBpb43I=;
 b=CKuV0WyuCA8gwWbSqCn3//UpPmDzPkCoz8ffrRpLZ8I+gW2r1slZswY0PYPPti9EYCnEkj19BGPh0wz2RCMB1/Ft7gV6p7zfFbUAwqY5qHoE916kNDoJ566UcaDNIqPO4jRFbpQQnUD3N3Mr6LNWILiPVO4EbsZZJF+B/XhfdK2aOV4tIfQh3t42ufTlEcUm+89PYGwf4EVZAK1XrVHvPl82FkWdMjFcUKRWqsLaQfqXoaZ0YQahemCq9N6CnzUKhWQwcMIBn4EeOdv/GNhwcz4aDZrbctPgY+1eOocVzmUD3hNcXkhaKKhgqVqEls6YPPwjrpGm1K47/RaQBeU9mA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=chipsnmedia.com; dmarc=pass action=none
 header.from=chipsnmedia.com; dkim=pass header.d=chipsnmedia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=chipsnmedia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=akmE3qw6U0mGuWcN6y/8ywuasn/udOSS9hg9CBpb43I=;
 b=q6ArNbgVptzRlnrM0PklkhI1YF3k65FiUusgiw90e82WLNOw56ohZG+pooNAYQRYoGCbp1sfaW15mdOexIMBojn9/B3612u6XDuUD4I6nlpTC7T7ceM4UIRC9Hb90AU/i+FolcpoBAeOQwV5oBeTGGGbJKfo902rCjBEBe3GpT5J10F5kQFn5lzmzK/An7SDZWp+JWurleS1MD8wnbM02Fa4V8h7YhmCvVTZh8tVdMHhcn6bRm8UZXOCeAJJMEFRvkVHIBtsgrjtlzF3WUF33mAwgpyH+itU8U8+zLwmrYfgdxXm5zaAAX1ORMGcyTz1QM2K2+bNeEb0t7I7F9Jvmg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=chipsnmedia.com;
Received: from SLXP216MB1148.KORP216.PROD.OUTLOOK.COM (2603:1096:101:f::14) by
 PU4P216MB1291.KORP216.PROD.OUTLOOK.COM (2603:1096:301:a2::14) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.15; Mon, 7 Dec 2026 04:23:36 +0000
Received: from SLXP216MB1148.KORP216.PROD.OUTLOOK.COM
 ([fe80::8f6c:834c:6cef:7be]) by SLXP216MB1148.KORP216.PROD.OUTLOOK.COM
 ([fe80::8f6c:834c:6cef:7be%5]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 04:23:36 +0000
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
Subject: [PATCH v3 7/9] media: chips-media: wave5: stamp decoded pictures from a decode-order queue
Date: Mon,  7 Dec 2026 13:23:21 +0900
Message-Id: <20261207042323.4374-8-jackson.lee@chipsnmedia.com>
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
X-MS-TrafficTypeDiagnostic: SLXP216MB1148:EE_|PU4P216MB1291:EE_
X-MS-Office365-Filtering-Correlation-Id: 81a6d5d6-c160-4680-21f7-08df5419dc64
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|52116014|376014|23010399003|366016|22082099003|18002099003|38350700014|10067099003|261102124527099003|261102123227099003|56012099006|261026121527099003|261026140227099003|261028144727099003|261022075727099003|261022105027099003|261021121427099003|261021135927099003|261021123027099003|261009223027099003|5023799004|3023799007;
X-Microsoft-Antispam-Message-Info:
	MQY1fYjyfZaIPngQJU/qklA7a2lq0ClknREdMQhSlCpDPJLIPBmgR5ME7yOWN8O8zbgtiedR2UZl1JpwKJgeaSgkxCKI9cK9VPGWJgTNNGHUxrrDam0zmSnLEabJf45y/KuMrYxF1cQheRIH7Wkev5TM8dU2mFzMRnA5k6H+y1W1/RDcenl64qj2m16RPM8MqFkMrEp30XkF5jiCvnQ4EsVnbAzV+3phF0shGU4tRRiGDiZRZ2HbPOhCcvy7NfVo8pfz0OtGIDvXgcU6V9ecXrkmkRlY2LnLW45tzhpNb/5GzYguVhvzCDcpEQAp2PfoeMeWgU0lR67rkPNGzr5G1lkYXJoIe7R9sbM79umczl8QJC0b5HijGfpmsRmlbiVcvQa6+8zCe4FlrgfwLIVTahPMaslNjgMRLcjeVXp/4To7Cfjb9JoKLFI7k+rFxSKT7daGYjrZNjpoUS76yqT54XiF3AAL3cJPXE1HCa5n5Ok8SFXW0GFnw5busFz6+KJAsYJjIwsXFYYXQTZ0EOgFv1pnxJDbJPYCsIJrcjnQ4k8eP6A/hhwm/tTUzDALN0UyfpxuVH/gBlgeT2PDAN8kxzYC+FFErbOhAkrNSr140CSFtsTTKTO31pIILrsI/J7gGZFXV8KRF8Rpu6qyhAJw7rSngYXbri2lYLQsGB+tvRGrX2AUMGcGxXIWbKkiqk6IsgF5lV1obD/fhswRr/RGKw==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SLXP216MB1148.KORP216.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(52116014)(376014)(23010399003)(366016)(22082099003)(18002099003)(38350700014)(10067099003)(261102124527099003)(261102123227099003)(56012099006)(261026121527099003)(261026140227099003)(261028144727099003)(261022075727099003)(261022105027099003)(261021121427099003)(261021135927099003)(261021123027099003)(261009223027099003)(5023799004)(3023799007);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?xLmPTrZphQIqvNUqW0Xn95l/IpcbEbC4PFFgZgaF2m4GmqT7uahH/pK/ebMw?=
 =?us-ascii?Q?3oJQ5vdycf3tumYZEyvZVWwfuY1+3uHua3FUr7CyqMc4/AlRNzUkQsABOGt/?=
 =?us-ascii?Q?v5qqeMC7iCzyYmfYZNttB5l+Lwgm4GfXO3Y5wHAttKRY7TQdjRi1A9Y5pFb6?=
 =?us-ascii?Q?3Dg9Lx2y65lUECJ7tVsCGORWMyuBpitmYsd3nsnOlpL0cOuZKLxba6UXLCE6?=
 =?us-ascii?Q?2HOpGJzw8rqXYyevp+6vXTJNEYBef8vi9IKQoLXwx+spM4QiMezmpDPda72R?=
 =?us-ascii?Q?jpOhGCAWljS8O3Hp1rfM7FKv9OFLyLyfTUNpin2fwwcHV77VWBqGp414Ek8T?=
 =?us-ascii?Q?c53ZAg/B8khrGY/KyWaz04/p6lfP6bhqd5+f3da/xqbilrkUkuZHuFGY54WS?=
 =?us-ascii?Q?Ma2MV1IdNDcW5mdawfOK+VFE92E2l1QEEbObvrN+UPYsfm9TA3jdwHvxTIIM?=
 =?us-ascii?Q?nd3Bjq4usN7/XU8XUkfuk4WKU4d7kX9WHmONW80bzDYqLpL6/S1S4USB4Pai?=
 =?us-ascii?Q?dKZfj9pG4KLE3HhccdO/vPeEvwNOekfQgUlv6hYzp+u4CKe5OEwHRSy2ps6j?=
 =?us-ascii?Q?cC7KxgvKntYOF3lSdgFktTlfZoJTsBE0tOjei5UIHH9/jTTyxfsAIOmRNwBe?=
 =?us-ascii?Q?2IcNYkP6zPAHDd7738KZo5knJn2kIGP/vKOiNp56M3bZc6++vJUm5U6t/49A?=
 =?us-ascii?Q?aa1K/Q2TmDlSeX+be00pHYiJtZiGBs9GhLjvvvPq5dZ1sEC4jX7jIzjIVsDL?=
 =?us-ascii?Q?YK9+Ex6AsGmW5CmB0lw6UmVPgpDad90lpRnze3GZFbLxreOkBAZjzZA4eWG4?=
 =?us-ascii?Q?sN0N23xAa2L6UgKy2GuV9+cY2w/2ep//l0bq1MonsNEG0IxWmAHSq4pUVz3B?=
 =?us-ascii?Q?B41VRDmW07G4fSgMQZ8+12rSEshE5b10msbERnLJMPArjcBOxJufDMvB0V3L?=
 =?us-ascii?Q?JHI6X1pPeYBIzz6OwmqAgUcIfgUSnPGGi5h1T4LrvmiSrHTob97laR0aytcP?=
 =?us-ascii?Q?wd9/3RTWmG8qXF0skeaFHLtS5Bw1uHwJPK3YN0wG/R1eFxAnuo8DSUyhc/JE?=
 =?us-ascii?Q?4TMLOcnDE+aYyf4r1ITFSPcjUi5cs3s+80dqukdx0YHmAL34s0PNOkhrqgtJ?=
 =?us-ascii?Q?Wh9LV/D4REAFctXsvRN4I+tJ5VLumSyscN6/HrjKusR5jqsHFYlUORuTKxzJ?=
 =?us-ascii?Q?7qDVFa8f/b4t/GDA48hWrCOsyG7hm6IUbCEIER6r1bGsO52yo2gWpqH5J3ZP?=
 =?us-ascii?Q?7t4OSqnehrtv/+mFkmK3F4dLKDXiJulaq109rfomNWhOQm0y8udAXLc6Roer?=
 =?us-ascii?Q?KnbqY/HYUZ8Jyd81Xm5m+/7j/1Rmw8J8RxjP3RZBMWljLJQ7YMFKT/iebJpG?=
 =?us-ascii?Q?Y5oAGg50Txefjrk154ZAgV+Mp4Km+JSnATvepsm1QnD+n181Pk/ze9pYY6Mu?=
 =?us-ascii?Q?5UqlF2n/qjWuStmnVZUlOQg5zg3X3ByCdUAzvcYQjijQx4zNQ0PQwnGgcaNq?=
 =?us-ascii?Q?SWjSaW44EvwRAeuOrgI0NO8Yk79lAIyCDCx9nNj5RqF5ybF/4mE4T9AaJosj?=
 =?us-ascii?Q?9fZs5SmSfAyE5Tveer1leMzkeTR+5gVAK9G9+Zobzay90eQzs20AZtKiR+hQ?=
 =?us-ascii?Q?cY6f1Hv+vTZeoAPBSi4FKP1EeLzyUGj2ihJF+gE137TTeJ/Poy/x168TaKlZ?=
 =?us-ascii?Q?gkR5o37v40iZ3fBo1fyY0iFMkZZ0RHWaS8kruWdKkgQmvP4EtpdH8fOY+eSQ?=
 =?us-ascii?Q?ZKVo2b/2OGcbskwiz7YB2R5PjR+UC68=3D?=
X-OriginatorOrg: chipsnmedia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 81a6d5d6-c160-4680-21f7-08df5419dc64
X-MS-Exchange-CrossTenant-AuthSource: SLXP216MB1148.KORP216.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 04:23:35.9500
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4d70c8e9-142b-4389-b7f2-fa8a3c68c467
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: kUF2bx7TcFoW2tr0+N5KI3J9kuKLTx71bIJnmiKddt4NHrX9T+6//R+40yf/HXoyZAD5uHslf/pDcQe8ohgoH9xy48BmJSvxYgRRGy3/+RU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PU4P216MB1291

From: Jackson Lee <jackson.lee@chipsnmedia.com>

The VPU takes more than one picture command at a time, so one completion
can report a read pointer that has already passed several access units.
wave5_handle_src_buffer() then completes several source buffers in a
single call, and inst->timestamp keeps only the last of them, so every
earlier timestamp is overwritten before any picture is stamped with it.

Userspace carries its frame number in that timestamp. A number that
never comes back leaves its frame pending forever; GStreamer reports it
as "Too old frames, bug in decoder" once a hundred have accumulated.

Queue the timestamps in decode order and take one per decoded picture.

Fixes: 9707a6254a8a ("media: chips-media: wave5: Add the v4l2 layer")
Cc: stable@vger.kernel.org
Tested-by: Brandon Brnich <b-brnich@ti.com>
Signed-off-by: Jackson Lee <jackson.lee@chipsnmedia.com>
Signed-off-by: Nas Chung <nas.chung@chipsnmedia.com>
---
 .../chips-media/wave5/wave5-vpu-dec.c         | 69 ++++++++++++++++++-
 .../platform/chips-media/wave5/wave5-vpuapi.h | 10 +++
 2 files changed, 78 insertions(+), 1 deletion(-)

diff --git a/drivers/media/platform/chips-media/wave5/wave5-vpu-dec.c b/drivers/media/platform/chips-media/wave5/wave5-vpu-dec.c
index 0160eba2d95f..de16d3252856 100644
--- a/drivers/media/platform/chips-media/wave5/wave5-vpu-dec.c
+++ b/drivers/media/platform/chips-media/wave5/wave5-vpu-dec.c
@@ -200,6 +200,59 @@ static bool wave5_last_src_buffer_consumed(struct v4l2_m2m_ctx *m2m_ctx)
 	return vpu_buf->consumed;
 }
 
+/*
+ * The decode-order timestamp queue.
+ *
+ * GStreamer carries its frame number in tv_sec of the OUTPUT timestamp and
+ * reads it back off the CAPTURE buffer, so every source buffer's timestamp has
+ * to reach exactly one decoded picture.
+ *
+ * A scalar cannot do that. The VPU accepts more than one picture command at a
+ * time, so a single completion can report a read pointer that has already
+ * passed several access units; wave5_handle_src_buffer() then completes
+ * several source buffers in one call, and all but the last timestamp is
+ * overwritten before any picture is stamped with it. That number never comes
+ * back, and the frame it belongs to is left pending in userspace forever --
+ * observed as GStreamer's "Too old frames, bug in decoder" warning once a
+ * hundred of them have piled up.
+ *
+ * Queue them instead. Picture completions arrive in decode order, which is the
+ * order the source buffers were consumed in.
+ */
+static void wave5_ts_reset(struct vpu_instance *inst)
+{
+	inst->time_stamp.head = 0;
+	inst->time_stamp.tail = 0;
+}
+
+static void wave5_ts_push(struct vpu_instance *inst, u64 ts)
+{
+	int next = (inst->time_stamp.head + 1) % MAX_TIMESTAMP_CIR_BUF;
+
+	/*
+	 * Full means pictures are not being reported for the data we feed, so
+	 * the oldest entry has nothing left to claim it. Drop it rather than
+	 * refuse the new one, which would shift every timestamp from here on.
+	 */
+	if (next == inst->time_stamp.tail)
+		inst->time_stamp.tail = (inst->time_stamp.tail + 1) %
+					MAX_TIMESTAMP_CIR_BUF;
+
+	inst->time_stamp.buf[inst->time_stamp.head] = ts;
+	inst->time_stamp.head = next;
+}
+
+static bool wave5_ts_pop(struct vpu_instance *inst, u64 *ts)
+{
+	if (inst->time_stamp.head == inst->time_stamp.tail)
+		return false;
+
+	*ts = inst->time_stamp.buf[inst->time_stamp.tail];
+	inst->time_stamp.tail = (inst->time_stamp.tail + 1) %
+				MAX_TIMESTAMP_CIR_BUF;
+	return true;
+}
+
 static void wave5_handle_src_buffer(struct vpu_instance *inst, dma_addr_t rd_ptr)
 {
 	struct v4l2_m2m_ctx *m2m_ctx = inst->v4l2_fh.m2m_ctx;
@@ -232,6 +285,7 @@ static void wave5_handle_src_buffer(struct vpu_instance *inst, dma_addr_t rd_ptr
 			__func__, src_buf->vb2_buf.index);
 		src_buf = v4l2_m2m_src_buf_remove(m2m_ctx);
 		inst->timestamp = src_buf->vb2_buf.timestamp;
+		wave5_ts_push(inst, src_buf->vb2_buf.timestamp);
 		v4l2_m2m_buf_done(src_buf, VB2_BUF_STATE_DONE);
 		consumed_bytes -= src_size;
 
@@ -421,8 +475,18 @@ static void wave5_vpu_dec_finish_decode(struct vpu_instance *inst)
 		struct vb2_buffer *vb = vb2_get_buffer(dst_vq,
 						       dec_info.index_frame_decoded);
 		if (vb) {
+			u64 ts;
+
 			dec_buf = to_vb2_v4l2_buffer(vb);
-			dec_buf->vb2_buf.timestamp = inst->timestamp;
+			/*
+			 * Empty means this picture came out of data that was
+			 * already accounted for. Fall back to the last timestamp
+			 * seen rather than leave the buffer unstamped.
+			 */
+			if (!wave5_ts_pop(inst, &ts))
+				ts = inst->timestamp;
+
+			dec_buf->vb2_buf.timestamp = ts;
 		} else {
 			dev_warn(inst->dev->dev, "%s: invalid decoded frame index %i",
 				 __func__, dec_info.index_frame_decoded);
@@ -1534,6 +1598,9 @@ static int streamoff_output(struct vb2_queue *q)
 	 */
 	inst->remaining_consumed_bytes = 0;
 
+	/* The queued timestamps belong to those buffers as well. */
+	wave5_ts_reset(inst);
+
 	if (v4l2_m2m_has_stopped(m2m_ctx)) {
 		unsigned long flags;
 
diff --git a/drivers/media/platform/chips-media/wave5/wave5-vpuapi.h b/drivers/media/platform/chips-media/wave5/wave5-vpuapi.h
index 28df7f19c459..d916acce462d 100644
--- a/drivers/media/platform/chips-media/wave5/wave5-vpuapi.h
+++ b/drivers/media/platform/chips-media/wave5/wave5-vpuapi.h
@@ -781,6 +781,15 @@ struct vpu_instance_ops {
 	void (*finish_process)(struct vpu_instance *inst);
 };
 
+#define MAX_TIMESTAMP_CIR_BUF	30
+
+/* OUTPUT timestamps in decode order, one per consumed source buffer */
+struct timestamp_circ_buf {
+	u64 buf[MAX_TIMESTAMP_CIR_BUF];
+	int head;
+	int tail;
+};
+
 struct vpu_instance {
 	struct list_head list;
 	struct v4l2_fh v4l2_fh;
@@ -817,6 +826,7 @@ struct vpu_instance {
 	struct list_head avail_dst_bufs;
 	struct v4l2_rect conf_win;
 	u64 timestamp;
+	struct timestamp_circ_buf time_stamp;
 	enum frame_buffer_format output_format;
 	bool cbcr_interleave;
 	bool nv21;
-- 
2.43.0

