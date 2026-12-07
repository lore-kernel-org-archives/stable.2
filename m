Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.43.137
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796617420;
	b=puFTHOic/r5R/h2WpqW6RUP0CkQ9e2KyUaoxDs1Co7W/nMkx9d+FIagByUBzLBDFlZ8m
	 p9Qmk8XZhym0vl/xxDDNBK8qDjoC2s9WKDmrcHF5ploHB8L8iAve9x93FCu8qLy1mD6Qn
	 dK1HyegnFKKPjz3XUx8lclbsBdZ68tTDE6lz8YOkA3JxjelJbJaXqIxS+8Aaa4DC9T8Dw
	 R53DCgtcXU1EXFpaqRydWZbUURwxuRYUh6iUs0FDgSt4mgkHe2d/NCT/UoTtf75B5XRGQ
	 MEfgv6bcGwNdDL3rRbPaeH3hfVNQCOzuSNe8TDKMftXmg3sCLup/vyp6mjFClzRukmw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796617420;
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
	bh=W3xEcSpUjXohaW7w4jQvkJmaLLgudxmsNxv8IGpg3bs=;
	b=K6bc3SLQUy1xpDFoVwtu431XcNeLDShJV0e6PGOzKVI4qFdV9gtKOJLinADrxjkEFTke
	 pQBkfnFnoisDWgdl4VGjZ8Yx5irGZgNtD/KxGO2zkk6Ub19+EcSJBqn8O9Zl/Orcxb2XI
	 hOS8/hfKdaNqetrBvdcvxx0rxQVr9MC2lcovOzKJwTc2ctQEvEeTs48ojnlm0vHSO6hu2
	 lkJijhOFG3LZDfYsL6zyjR1rpDSGGdQV2sAz/AXRD1xXsngxacsXBU9LWeTjwP7gurQCN
	 MoiB2zS8IMaJtbwClcLJxL1QuADcjTo2ugh5fEAdHUf4kpLDn9BpQ/qFTC9jfDueDCw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chipsnmedia.com;
	spf=fail smtp.mailfrom=chipsnmedia.com;
	dkim=pass header.d=chipsnmedia.com header.i=@chipsnmedia.com header.a=rsa-sha256 header.s=selector2 header.b=vWdj7B1c;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.43.137
Received: from SEVP216CU002.outbound.protection.outlook.com (mail-koreacentralazon11022137.outbound.protection.outlook.com [40.107.43.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE775606A68E;
	Mon,  7 Dec 2026 04:23:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE775606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chipsnmedia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=chipsnmedia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=chipsnmedia.com header.i=@chipsnmedia.com header.a=rsa-sha256 header.s=selector2 header.b=vWdj7B1c
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=xxYVulnMHCDYo7SAu0FO2XsEjcnxhzsfc399lD4dLgAnu/Pz9bStTOu04hEQtm/J2US4q3SXTMjBM+NgjdJbaNsJ/HCbtMVRCOQK4ZgkAPeDedb8d83xlfv0mzf/kPHK/TSWS1lq9IOQahfvdl9yqb9tCaVLZflTx8BynsShCh9h4o+VmNjNxFqVL/z+YoSfU4LAF2Szmz6f1utK55bBIk+Kjdil/QiukQUk0bjZJviP3tT9PUGHOV2BhTnnOYvZhu+xuTuI2aZJalGEuD9p/Gm+JhzXIscSI6F+6Tse+GYOLdw0cY6Dwr+XZ4vUVx4lXMFq/w6lykO3QUQGboXGmQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=W3xEcSpUjXohaW7w4jQvkJmaLLgudxmsNxv8IGpg3bs=;
 b=tLAM0KhJ00SiOZPlF4iiMidvn8j6POvl84WPVcE2ReYTDfBPGayXK+mREgYUn4JLBsQORgh4bNSlzRLC4fVenIJldQOcZG6/oyFukJXIkX4LwKf0FblbtNfLnKeEMyLvF29g3+4VXThtBYXR6vH7vyW9qxKWSKooGhRamckgt4J+58UdiyRepHSM3LJrQxKRmqNzuQbpIGuogx3jKYPK6372Jo/gJZ2zAuzGL4waNCIQMgIlZGAp/9M6zA20+imNJXq88K/OmBsqUdE4FxuUU7gM9HBqAxGCxqkh/K4SJmprA1M8+fLUlPXcSdcRxtwfKwa4t4de0is0iaXgqZnhgA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=chipsnmedia.com; dmarc=pass action=none
 header.from=chipsnmedia.com; dkim=pass header.d=chipsnmedia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=chipsnmedia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=W3xEcSpUjXohaW7w4jQvkJmaLLgudxmsNxv8IGpg3bs=;
 b=vWdj7B1cyzuQXYBmfmXNyyWIausZ5kKn6eJ84ZP+qQnXCyxZlOqbNUlmFUcBGsBbHdjdoZyImS5XvUAI9yTDKysDILLmupnhYU4d6BrjzQ4QKEFQgsevANKPPootpD75QPL7odrYn2WhAX9AgYH7mItMT01+mllNkeHXog1je2k8NKWmgVhQBKMCR5V02L73uJopXbtNnyVQAltKAxc6FTvAnZpmOYoVYVzI0lZY5KJaYN9It9JG+pm1WODBlKcGvhmmWF64IZtSQgn+ciJfEcNhLoCvUDv1rEuIgvLTLcjf1xqBaGEsRhhzbAGxa2/azpT/G8vjpliTYuUTxobIVg==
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
Subject: [PATCH v3 6/9] media: chips-media: wave5: decode only when the ring holds unclaimed bitstream
Date: Mon,  7 Dec 2026 13:23:20 +0900
Message-Id: <20261207042323.4374-7-jackson.lee@chipsnmedia.com>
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
X-MS-Office365-Filtering-Correlation-Id: 19f05d9a-a8f4-49e5-8688-08df5419dc1a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|52116014|376014|23010399003|366016|22082099003|18002099003|38350700014|10067099003|261102123227099003|56012099006|261026121527099003|261026140227099003|261028144727099003|261022075727099003|261022105027099003|261021121427099003|261021123027099003|261009223327099003|261009221727099003|261009221227099003|261009220027099003|261009223027099003|5023799004|3023799007;
X-Microsoft-Antispam-Message-Info:
	A9ro06cbN40WLolt+Uch2kzCzkfRwW7vcVsUq5XebgzytFflqZ2TsGeBT9hQ8glgsnkfu5cA7baMxmL/q5vFzmpNN/Jj/UKZeUhdGwkI/uKDkKtxUMhaWMVgznuNptrLLiqpkQY2AimP2YWiKZssdMrFHm/iarqka1Zf02oZJsiFmfbiMTWXsjqXLjGm9DJ8sEiD80VX635z6SGuCkELszVT5/hfIhxvEVK0hhxFIULRaq+6k398/gyJsCP/RGGN+DHobhbKdJuAZHqZwhsCi2bbJmJNU1Mh2tw/3rQRx2I9S2Hb96Rio+cbF1phc+mQLrB1Z1S14ipUTQpO1k7vCKTC4+tV48EIk2++NjAGq2ONZB5bSm4vsEp/pvTbD3ltHI9+FlesGiAe+fa1U0tvH8j0SvwIZsJiDaTL4firx10UMWBBwZMYurlvEjDs8RS21/bvfMeOIJZ1zzf7Ltq8WhNmy59CH+Z7tcMORSQdd3bJ5Igx8gYIQ22fS7Y36IhTQEfgXAnTLFsfRnHUMCC5CVbuVr6UaD57bkQ/R2Rzc58E4slmQI5iwjNkGoaE1TLyi+mEpDiYj1+Ma6kvIGbFWNrv3yYQVfevhNaflWzdZ2RYVUN1YQ407Etethm+iXZhNNCHNBUfkoC2wJC4tPEzd1MYK/Tpj3pAqcQieRgx/P3GCQh0imvtTJ/kWw3/SbIxLC2L0/WfbZzMRpyNrLnvBISLgCcU3Xc4F0UGi+gw71s=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SLXP216MB1148.KORP216.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(52116014)(376014)(23010399003)(366016)(22082099003)(18002099003)(38350700014)(10067099003)(261102123227099003)(56012099006)(261026121527099003)(261026140227099003)(261028144727099003)(261022075727099003)(261022105027099003)(261021121427099003)(261021123027099003)(261009223327099003)(261009221727099003)(261009221227099003)(261009220027099003)(261009223027099003)(5023799004)(3023799007);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?PqYigsYY+vjtcsxpk8uRzF/ZaM8273W3mf2MUSNhRJJfo4tNa/0x2ehoqPiV?=
 =?us-ascii?Q?xFYoqI0lSSlmtuNQr0okHaUWKIU0Jc28CsfB2QyqkGn3pxMntH9s+JP0gW8p?=
 =?us-ascii?Q?N8qIGZrw4g7xzneM+YT+IXV4DrhX+tH3VPHoUP+CM69aAn/+Nik2GkNvHAYB?=
 =?us-ascii?Q?bKj9b5ZWKaCGvWKvAK3ReJrdHFkARY9YihJF2QW7jU5Ecykch78zI7njpC07?=
 =?us-ascii?Q?2b9ZP4899kj0MDVXwX7mQbjLlJ1h7SzgYi04boCinBjQsEpT5/l5NNdSgpCO?=
 =?us-ascii?Q?QJcNT3N5Dy92RZqBlwGby+If0nUFntnbDp1lWLVlTJMcTF9DCxK7OXTm7j79?=
 =?us-ascii?Q?Chg1L7KCN8ykWmWUiWw43OVYxJqNe3DiOPzsMKy77aKBYQZN5q3OaeLcm522?=
 =?us-ascii?Q?joH80yyzTAOUS85WR+YngBOWpnGz5ao1fJojwfnQCkAQxbzFasFsNPIwViBM?=
 =?us-ascii?Q?8NpnAhPIkdh8RJ/Op3fVC0i6jgFcaqMqWBSezh5rL9dFiz+z41+hdPqZfIg4?=
 =?us-ascii?Q?f9LI25OOCIaa2XXhA3B+JiO8z8vEcfPVQreleqnQnPYL/M+kX1jbsV7g+dwf?=
 =?us-ascii?Q?lgcqbFxeThKCM8imjpVxjZMHwmSoLfb2hwsixn7yIaioF2eL9pYLxvi3WjXm?=
 =?us-ascii?Q?ah2OMnoGv0EYjLqCdfO0Ou5ARZe++U/2t4aSsWQOBjFbC+tJcv73xa3KZqGS?=
 =?us-ascii?Q?pEtIGjHy5Y4DCi9Fq8FeOxgbWpwAwMbhGjqWV27mts9vULibMt0EyXTx9Kgf?=
 =?us-ascii?Q?u+GRaJlIuSmZrTECHSG4k+//bLHSKbbzHuu+jRmVwXNsJHP3F6iGfGiv48jh?=
 =?us-ascii?Q?pCdHFMvjjHzlPAm/6Qd0qRtTOtMRZuMpZajacXPRh1KFVNmQi2fceqQ9fSB/?=
 =?us-ascii?Q?hDPSX5lqfqZfBR0gBGtQSPBtqhmHFGK4JjJ9fcTn8vYPn5n+qBmICAk7kTRW?=
 =?us-ascii?Q?TSVUnmwWOSeFfHXYOXBOL2pK6+89HLh1jq+jfpVGe/7f0O+0SjnKMb2aIUdx?=
 =?us-ascii?Q?08+UEyBWoDSevkXOjisswKTG0sAn9WT5B9mqewhaKJau5GBTNxQrIUpNMaMi?=
 =?us-ascii?Q?rKlFFDrxCyz8RNYFpOflHRZs6FkSeng2G/3e2M47ppet7E+qQnB4A18g8Juc?=
 =?us-ascii?Q?IXRtSM6fbJKqAHGZcald+JwVjkmscOyHmo1WOw6WozWBYdoUMyew1Y4cXYY/?=
 =?us-ascii?Q?GXnR1nKnOz+ttnqiEcbjrGoFsbQr/N5GHpJReJ8j5rQjBQEg21ADhaoNeWgn?=
 =?us-ascii?Q?0XOSRhVTPTN2JMVQ24QS11Gvk/cEljjzI0UOE94EHr0jFinLt7xlqa2ZfD8j?=
 =?us-ascii?Q?xSGSS9Rebok/L2TQFiJFkcLnOb/vQebR5FPIrFAd00gNObM70+T1cWgXAkl6?=
 =?us-ascii?Q?6zX5mooSDAHNP7F2vuT935YAxwmG/Eutf5ZWFfvK4maQBdfiQU5lJfiuKqKV?=
 =?us-ascii?Q?cKlthLqa2PEQ1/FH5G2JNONseSsPy4enhdvtb/QjM0lO12kEDmT9RHIbqZ3M?=
 =?us-ascii?Q?XUzNkRA1D8OBmG2BeuFLko4/2LNqCl4suFIuSKUls+5V+5odzfz90ogC7v9v?=
 =?us-ascii?Q?HwqRCRTRbH0ORxeVu4nHerKUL2AdbAyHsLFen+nwHSaPmSr8NtRcFpuPNvzK?=
 =?us-ascii?Q?l2uspGxUWoGnfSPsFWotYfTR+R7SJNJgKcMpD7h+wcF1tHdPk/mDKl8LsYK0?=
 =?us-ascii?Q?SaOroSTr5XITkdYbAdghecizafWqLsgG5iK3k0dQYgSMuZyKsOPuAArSkjXu?=
 =?us-ascii?Q?HQdyWuGMK4JlUSpSZ/lWYS311uKbf9M=3D?=
X-OriginatorOrg: chipsnmedia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 19f05d9a-a8f4-49e5-8688-08df5419dc1a
X-MS-Exchange-CrossTenant-AuthSource: SLXP216MB1148.KORP216.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 04:23:35.5356
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4d70c8e9-142b-4389-b7f2-fa8a3c68c467
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: E7bl/hFTSiRseJlaDTrqJ+x8/GbY2ri3XxpS4evJ0f4QaPEOHstzrlQ2PI/izMPKATCI0XjVeQ0nlNrdOvcrfVjGW0SntP1I9DXJoEpw1YI=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PU4P216MB1291

From: Jackson Lee <jackson.lee@chipsnmedia.com>

device_run() decides whether to issue a DEC_PIC by comparing the instance
queue count against the number of OUTPUT buffers held. Those two count
unrelated things and diverge routinely with interrupt timing, so commands
go out against an empty ring buffer, or duplicate one already in flight,
corrupting the decoded output and producing display results the driver is
not expecting.

Decide on the real state instead: decode only when the ring still holds
bitstream and no queued command will consume it.

That can leave an instance idle with data still buffered. If the in-flight
command completes without freeing an OUTPUT buffer, nothing re-runs
device_run() and a client that has queued every buffer it owns cannot
restart it. Re-check on a 100 ms timer, which a normal wait outruns.

release() disables that timer rather than cancelling it: a device_run()
still executing at close can re-arm it until v4l2_m2m_ctx_release() has
waited for that run, and a cancelled timer would then fire on the freed
instance.

Fixes: 8c5a74a24cbb ("media: chips-media: wave5: avoid skipping device_run while VPU has work")
Cc: stable@vger.kernel.org
Signed-off-by: Jackson Lee <jackson.lee@chipsnmedia.com>
Signed-off-by: Nas Chung <nas.chung@chipsnmedia.com>
---
 .../chips-media/wave5/wave5-vpu-dec.c         | 67 +++++++++++++++++--
 .../platform/chips-media/wave5/wave5-vpuapi.h |  2 +
 2 files changed, 65 insertions(+), 4 deletions(-)

diff --git a/drivers/media/platform/chips-media/wave5/wave5-vpu-dec.c b/drivers/media/platform/chips-media/wave5/wave5-vpu-dec.c
index 2ebe3668ad12..0160eba2d95f 100644
--- a/drivers/media/platform/chips-media/wave5/wave5-vpu-dec.c
+++ b/drivers/media/platform/chips-media/wave5/wave5-vpu-dec.c
@@ -1624,6 +1624,7 @@ static void wave5_vpu_dec_stop_streaming(struct vb2_queue *q)
 	else
 		streamoff_capture(q);
 
+	cancel_delayed_work_sync(&inst->unstall_work);
 	inst->empty_queue = false;
 	inst->sent_eos = false;
 	pm_runtime_put_autosuspend(inst->dev->dev);
@@ -1704,6 +1705,31 @@ static bool wave5_is_draining_or_eos(struct vpu_instance *inst)
 	return m2m_ctx->is_draining || inst->eos;
 }
 
+/*
+ * How long an instance may sit idle with bitstream still buffered before it is
+ * assumed stuck. A normal wait -- including one instance queued behind others on
+ * a shared VPU -- clears in a few milliseconds, so this never fires for it.
+ */
+#define WAVE5_UNSTALL_DELAY_MS 100
+
+static void wave5_vpu_dec_unstall_work(struct work_struct *work)
+{
+	struct vpu_instance *inst = container_of(to_delayed_work(work),
+						 struct vpu_instance, unstall_work);
+
+	/*
+	 * Someone already made progress, or the instance is no longer running a
+	 * picture. Poking the scheduler for an instance that is tearing down
+	 * would queue a job against a context that is about to be freed.
+	 */
+	if (!inst->empty_queue || inst->state != VPU_INST_STATE_PIC_RUN)
+		return;
+
+	dev_dbg(inst->dev->dev, "%s: restarting a stalled instance\n", __func__);
+	inst->empty_queue = false;
+	v4l2_m2m_try_schedule(inst->v4l2_fh.m2m_ctx);
+}
+
 static void wave5_vpu_dec_device_run(void *priv)
 {
 	struct vpu_instance *inst = priv;
@@ -1723,14 +1749,32 @@ static void wave5_vpu_dec_device_run(void *priv)
 		if (ret < 0) {
 			dev_warn(inst->dev->dev, "Filling ring buffer failed\n");
 			goto finish_job_and_return;
-		} else if (!inst->eos &&
-				inst->queuing_num == 0 &&
-				inst->state == VPU_INST_STATE_PIC_RUN) {
+		} else if (!inst->eos && inst->state == VPU_INST_STATE_PIC_RUN) {
+			struct dec_info *dec_info = &inst->codec_info->dec_info;
+			bool ring_has_data;
+
 			wave5_vpu_dec_give_command(inst, DEC_GET_QUEUE_STATUS, &q_status);
-			if (q_status.instance_queue_count == v4l2_m2m_num_src_bufs_ready(m2m_ctx)) {
+			ring_has_data = dec_info->stream_rd_ptr != dec_info->stream_wr_ptr;
+
+			/*
+			 * Nothing new to feed, so stop here and wait -- unless the
+			 * ring still holds bitstream that no queued command will
+			 * consume. Decoding an empty ring, or redoing what an
+			 * in-flight command will take, corrupts the output.
+			 */
+			if (q_status.instance_queue_count || !ring_has_data) {
 				dev_dbg(inst->dev->dev, "%s: no bitstream, skip\n",
 					__func__);
 				inst->empty_queue = true;
+				/*
+				 * Stopping with data left over relies on the
+				 * in-flight command to bring us back. If it ends
+				 * without freeing an OUTPUT buffer, a client that
+				 * holds them all cannot queue one to restart us.
+				 */
+				if (ring_has_data)
+					mod_delayed_work(system_percpu_wq, &inst->unstall_work,
+							 msecs_to_jiffies(WAVE5_UNSTALL_DELAY_MS));
 				goto finish_job_and_return;
 			}
 		}
@@ -1972,6 +2016,7 @@ static int wave5_vpu_open_dec(struct file *filp)
 	mutex_init(&inst->feed_lock);
 	mutex_init(&inst->run_lock);
 	INIT_LIST_HEAD(&inst->avail_src_bufs);
+	INIT_DELAYED_WORK(&inst->unstall_work, wave5_vpu_dec_unstall_work);
 
 	inst->codec_info = kzalloc_obj(*inst->codec_info);
 	if (!inst->codec_info) {
@@ -2066,6 +2111,20 @@ static int wave5_vpu_open_dec(struct file *filp)
 
 static int wave5_vpu_dec_release(struct file *filp)
 {
+	struct vpu_instance *inst = file_to_vpu_inst(filp);
+
+	/*
+	 * The unstall timer dereferences both m2m_ctx and inst, which
+	 * wave5_vpu_release_device() frees. stop_streaming() disarms it for a
+	 * streaming instance; make sure nothing is left pending on any other path.
+	 *
+	 * Disable it rather than cancel it: a device_run() still executing
+	 * here can re-arm it until v4l2_m2m_ctx_release() below has waited for
+	 * that run, and a cancelled timer would then fire on the freed
+	 * instance. The instance is never reused, so it is never re-enabled.
+	 */
+	disable_delayed_work_sync(&inst->unstall_work);
+
 	return wave5_vpu_release_device(filp, wave5_vpu_dec_close, "decoder");
 }
 
diff --git a/drivers/media/platform/chips-media/wave5/wave5-vpuapi.h b/drivers/media/platform/chips-media/wave5/wave5-vpuapi.h
index c9294ba06fbe..28df7f19c459 100644
--- a/drivers/media/platform/chips-media/wave5/wave5-vpuapi.h
+++ b/drivers/media/platform/chips-media/wave5/wave5-vpuapi.h
@@ -9,6 +9,7 @@
 #define VPUAPI_H_INCLUDED
 
 #include <linux/kfifo.h>
+#include <linux/workqueue.h>
 #include <linux/idr.h>
 #include <linux/genalloc.h>
 #include <media/v4l2-device.h>
@@ -828,6 +829,7 @@ struct vpu_instance {
 	bool empty_queue;
 	unsigned long job_flags; /* bit 0: a device_run() job is ours to finish */
 	struct mutex run_lock; /* held across device_run(); job_abort() waits on it */
+	struct delayed_work unstall_work; /* releases a stale empty_queue park */
 	struct vpu_buf bitstream_vbuf;
 	dma_addr_t last_rd_ptr;
 	size_t remaining_consumed_bytes;
-- 
2.43.0

