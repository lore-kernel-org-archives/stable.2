Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.43.137
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796617421;
	b=awqfaR+vOa2BAnddMOWJzEn1YfpwCWNoUhkkQ/p/aAVDrMJ3JlJEEEPxdDWeGWFY2AfM
	 cW/B3wIAdBkwWRw1QU1zkJPkny6JM2UbqdxWFh4thtpblLFUfSq6XUBGGpWqhICvcFpOY
	 s+PARgg7zUlcYH/IqSoOzM3SvdE/m/SsE5/Dz7iocCUNNa9OIL1SVT4qI2YaGI5Nc2ILS
	 BkZgBk4lIvs0CvVTt1V1+oIxNXQaKliKJwkZu2wDIV7/cQ0zgR0Jdw4SNGtvKWEpA6u10
	 yRkk6rP4KG5GgmUMTqGXVTafF3hOI3CapidRFegfWE6zLABXHKJdiWJPVmaOoCz34lQ==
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
	bh=HZMjQZHU7k1/BMYtyv3OmDy9iR6ZjSlIO39ewAVen6s=;
	b=vEqyqRLJm602mifMtPqmGuyl0RHhARQXMNnNgr9M4Su/bbm7TlU0/j9Ota9rVzgkimUe
	 b6Dt2+y77LUTZLXf23RZTRLPd16bjhJZ2yIqxsomrni3eYdk5yQ/1A3IWO51aa/1k/+mB
	 3SNefdG49FtkfbNYC3MkZ6k77J8rbVszvRI2/6udtoduYniZMK7ImVS88xkIYtEcg7frv
	 KRynx4rNiFPqpfSPzu3uKdTjmBSOu/Oao7kDivnCpnq7znLbmIFBvn2dTwZiT41HdUKr3
	 DJCQUPmIjy4pkQK888mV+AJ/vhL4UYmJ3jQVABrx/BINUgj8awbfoZg44ocAV1Cn/+g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chipsnmedia.com;
	spf=fail smtp.mailfrom=chipsnmedia.com;
	dkim=pass header.d=chipsnmedia.com header.i=@chipsnmedia.com header.a=rsa-sha256 header.s=selector2 header.b=TrpMjAOd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.43.137
Received: from SEVP216CU002.outbound.protection.outlook.com (mail-koreacentralazon11022137.outbound.protection.outlook.com [40.107.43.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DF8F606A6B5;
	Mon,  7 Dec 2026 04:23:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DF8F606A6B5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chipsnmedia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=chipsnmedia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=chipsnmedia.com header.i=@chipsnmedia.com header.a=rsa-sha256 header.s=selector2 header.b=TrpMjAOd
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=e5J2Jvk4IN1FFsEG8Bd1RBLis7HzAnfJDvH9FAhM3zX+KTBe651nmgMQqq4aKClSDpEOwlZ6awK5wqb/s6e0Q4roI84rBLiJQ8Wry81N8ZBG3xVgz/WqsHD8pC4DFebVd9IlJrj2pc9OPOIr66bjzoDlzyOi1s9Tt8X4m7r+DVgjS7wNZgd68oZokkW4z9VdVYfpSpkJYwVfFc6teZPZKn89DQ9JjdPhYyqlhdrfe798pAdsfab9lo72JteqdWnomD1RYv/xeETB/mANzWESDet6OnNC6pweLha/xRYf6u/v6YexUVh8g2cbLTLI6nYsuxdPVa8BdnccGnSB9ES/MQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=HZMjQZHU7k1/BMYtyv3OmDy9iR6ZjSlIO39ewAVen6s=;
 b=VVfUy+gYCpurGbDg9umn0VRqphTjL2qOAYdq39PJw5DdP7EqLJtjXj6s91kZNCbJ9EWtba2BuodC/s3L/CLusPT/Y2ES3Fa4kr0OVpPNPF3FIkT24dQHEy1tCppoGL48F/ohsthLTWI64DHfJLgET3MiwL8S5kWmHTFJwNk9sa3eObOp0IrFTI3COs09ihZhdxfafoHKcEzDLQrye31OEAXGatRCZz2f+twL87laDgidGbZab0Sffl27tREgcCKycCJPwyFj4zYJhVHIYNqNhLYOr4UfjSJdzolWE0ogjMFktnvF3hRr3RZk6PcVIzVkSdrfRPuCEgLsgq6M7sv61g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=chipsnmedia.com; dmarc=pass action=none
 header.from=chipsnmedia.com; dkim=pass header.d=chipsnmedia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=chipsnmedia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=HZMjQZHU7k1/BMYtyv3OmDy9iR6ZjSlIO39ewAVen6s=;
 b=TrpMjAOdKNhXsenQVAlatZEr18nRv/0Z74JEhFvI/vjC+v3grdUcTv2uu4cvz9mUaTCeBo1FNx5ORkol/xJ7hfY80ZTUGDZ/qNBG+V8/dmtPycOG6Ri7PRjMHsZYNSrvs4zDryWkB+6//1NEaCzXF+eFxMSYuwYgBUAcJ1hhbX0/D0cheUB7RqocL05V626rKziO5Z6BSC7qV+miWousAAhjXmGJt+TDl/kdmF5lpjVXeW3KkNbqwET9ckgKtKrALV4mrFQCPZiyvqURwbCMjqnn0OSqj9i2KQxDasmUsdXbs/VMvepWnM6s3XbKlJxYBO8bQgFl8FDX22rv/U/ldw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=chipsnmedia.com;
Received: from SLXP216MB1148.KORP216.PROD.OUTLOOK.COM (2603:1096:101:f::14) by
 PU4P216MB1291.KORP216.PROD.OUTLOOK.COM (2603:1096:301:a2::14) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.15; Mon, 7 Dec 2026 04:23:37 +0000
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
Subject: [PATCH v3 8/9] media: chips-media: wave5: restore the display flags after a flush
Date: Mon,  7 Dec 2026 13:23:22 +0900
Message-Id: <20261207042323.4374-9-jackson.lee@chipsnmedia.com>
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
X-MS-Office365-Filtering-Correlation-Id: 8b95564a-985f-4ae3-d339-08df5419dca3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|52116014|376014|23010399003|366016|22082099003|18002099003|38350700014|10067099003|261102123227099003|56012099006|261026121527099003|261026140227099003|261022115727099003|261028144727099003|261022075727099003|261022105027099003|261021121427099003|261021123027099003|261009223027099003|3023799007;
X-Microsoft-Antispam-Message-Info:
	wZInq993pao/FrUicVsVx08pJsYjPmAzzSazufQr3hrqd1q2loJWamHSrWWPRlqcNmtDQtqh9wy3aXf85sbo0Dik/rZ9C/XzDsEAPeH4GXWJbKKxLPgOLVgo4S8rqbda/ERbJ5W8B+KlslpU3Da0ypbLLkMne9yJSNyzULeHzO7g+YbD4cg1z+TpyptFIjtNN7FimuG/Tf1IV1/ETmaD9MKMQv79K8DUemhTf8QTcdMMjM1dmOO2Mhrq+k0432Vc7zWnRHuc18GhZUzdXc81U3syfzFFrxOyyMS3Kkq5E1s2tCe49Y1zcUKJVwaA3uq14GgZkI0hje9WqnEh/33mxgLDl5k5ziTyw1pHYUZLw/FtZkDS6zn5FQMfqH5IaWs3/kH339E8/3N9rU3H22KzhgXI+fSLQ82O+dFChp/xQZi2jHMlQalDWqCSrk+HRwutxt4FINSEKLNdeTG/+jcDGLa+NCoO2ICkwZqUZn/PDxBVdRNe1Ja5FsmNneppFzMglbXfjMNAnAFwt9GgoO2Qep95jEzG908vHZMJRbQ5I+m3ZYupTlr9DtQq8NrF3YPcBvCyHZW1Zog26pd11IIJbZVed92H90+i7DrgAreANqJ1yZTdZrMY/X1jACXLizVT689Z8XesKj5yvzSuIu5RasHVIVYhlqRa+RlgLdhMSEC3CEeCBpbA8BjvsdmrV5ST47w04xcJK9LfuWkdYmwA5w==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SLXP216MB1148.KORP216.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(52116014)(376014)(23010399003)(366016)(22082099003)(18002099003)(38350700014)(10067099003)(261102123227099003)(56012099006)(261026121527099003)(261026140227099003)(261022115727099003)(261028144727099003)(261022075727099003)(261022105027099003)(261021121427099003)(261021123027099003)(261009223027099003)(3023799007);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?YaprEkUqR7LmIbcLj40QFaZDNvk4riv+cp07GIWY0bYLeVH+uqUlfvXM+vt3?=
 =?us-ascii?Q?LLOQZ7CGwIXB/uGt4tHa8NZahC1DCakY0mKL5kRQbeL7j0HWFmOcOMIsUHy4?=
 =?us-ascii?Q?hVsS73NqzD9FyVivkmHisVX0KEHTxLGUal4l65CqNzbmI8ljyIirGGGuTcYN?=
 =?us-ascii?Q?FBP7fVzjO4IPdABqSxBqusK4uF8VXdRYIRkItKJZmaaDTBV2RmFaJOoWetXb?=
 =?us-ascii?Q?z/gOrl9YhtSuoTS6ePVeysKSu7jTkLcqmzNXP3+irVNfQCCqcZfybNaTwqi1?=
 =?us-ascii?Q?0zmlv9EzM4NLhmfAVUNQdhKUHYB2PWPEFkz5J6bZT4QDCrNc72mtfr2CYOsi?=
 =?us-ascii?Q?aTnCndrfCZVbusBVxFUvWzGfhPTxQ0beioKZUXRiKkh9Mov5VMoxqPSI2GsF?=
 =?us-ascii?Q?GB9B53qZwVimZ4zFbg367c6eZfs8frp6mQTySCaTKbXZb4gNcT/ie2jucVD9?=
 =?us-ascii?Q?At8P/ygE9qWFwd1XhIP6UFOU+ANY6MGGYKGHrIIGHvVzjx8k1W0cZ+p5/vrG?=
 =?us-ascii?Q?0h/8huhBs4xj3Rm9rjaNpADeYRS4NGWhEFSwa5uZVVU+4zL4ER3SqDYALRND?=
 =?us-ascii?Q?AS23qN5VqxsZKwynBEfWCUo+elZm3zOT29qDNNz/q2leIAvpMg4XT948KZnz?=
 =?us-ascii?Q?zs8owcUoiovIDcoaR1ZmToOFHvGauZhsbQ8wK7vs5vcKOO2YM8/ftRGMuAR2?=
 =?us-ascii?Q?PhJqsRXjIDCFew4dOhps6Be9wmmVf7820zcl+KJetSOJ5j6yY42fv+DoZj56?=
 =?us-ascii?Q?QMePnQzfhaGHpa/HVfENmQaxhvMLbdUtX0ZAGzgchLJkgiOZF8PwX5/X1Zzi?=
 =?us-ascii?Q?o8BU4WLtbTWWQZX+LgzhKkWtYe7MK77tESiIRfn29TzKdKUAt/yqaUeyDZtJ?=
 =?us-ascii?Q?d0x2d+m26KkJXX8N46qQXoeOzleN8PSiezEoP5nPi7EionBUTPz4Kk8Fh5VY?=
 =?us-ascii?Q?BRIim+wUdqIFAeoe2PrcgjWV0XqxP0YZYM9TlvVTlt27ykMzmR0Sl8AJrN9I?=
 =?us-ascii?Q?nr/q/4FxUgBeKT1UbVvdimcDlzGq1uz6xrcTGnqsQzmmRwDe22Pd2X9ti7oV?=
 =?us-ascii?Q?x84kDy1otvVQ+kY87ZHl89UXJHXvVddTpSZrHhG/lc1wtTomlroF1QIE+ArA?=
 =?us-ascii?Q?G4r3s+4QkOpLXuEhRd8olxpYjuMYPhy8MteGBWaWFygVJUjkHGvx905KnFr4?=
 =?us-ascii?Q?1pQnbNMScx9pZRJy9Fnurn3T/Kx0L8FALj2wktnR4coVL2QMfRRgtR6Wtcu1?=
 =?us-ascii?Q?87hx+9tfly+nZxTnDh3Ve6A627b4gdDaJUQTPEVICjKpR8djuM/dQ1xuCiax?=
 =?us-ascii?Q?0n9exrfMc0bWJ1enBmXcAozhS5leilEtPRcjfeM8u2aY9pg8+n1ZAkIWSOax?=
 =?us-ascii?Q?5WQYAjisoyqZtpnBvWlybGiV6eqz8q4RhwNnxMfUBhY/5vQcSSrS5U958KyD?=
 =?us-ascii?Q?IcgDvFbSPRQL0ych6viSmj7D8TceUuCt9kfO85E5JDRRL0BTWRXl+MerAUXQ?=
 =?us-ascii?Q?qqRbHCdkErXhBtuT2kPPO2DQrfYLvCCt7scmWsG3a3ckf7nIV0puLAZ66r2F?=
 =?us-ascii?Q?zvjeqU0WZ97xQn1ZnNA60wgjiKkvbwa27+HsN+38NdQoRgiuKtvL0RITrVEj?=
 =?us-ascii?Q?QEVNRF9dtPGrd8OUjhRABjugkWCVs4OIpPTyb/VyqB+h0lPOGstrxENzcl7o?=
 =?us-ascii?Q?Olc2gtq98GgvDDfmKh2R1j3q4CFApQ4u7kwKg0K+fykc3tJnbC2+bvnLKzJY?=
 =?us-ascii?Q?aIStX4z3QS7e9yeJoYj2iwV0f/y+heI=3D?=
X-OriginatorOrg: chipsnmedia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8b95564a-985f-4ae3-d339-08df5419dca3
X-MS-Exchange-CrossTenant-AuthSource: SLXP216MB1148.KORP216.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 04:23:36.3973
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4d70c8e9-142b-4389-b7f2-fa8a3c68c467
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Xstc9OKvkz1CqIxBxorql1aXdFekfgGhSO5VaOQ8R5Z9eW5CB27I9jH9SnEosZFzRG3jDAFjU8vdgXV7v84askQ3KRAYt7e0NVoxghDVn9U=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PU4P216MB1291

From: Jackson Lee <jackson.lee@chipsnmedia.com>

Flushing an instance clears the display flags, so every frame buffer looks
free again -- including the ones userspace is still holding.
streamoff_output() marks only the buffers that happen to be queued when it
runs, and userspace clears those as it re-queues them, so the buffers it
kept end up unmarked.

The next pictures are then decoded straight into buffers the application
owns. finish_decode() cannot find them in the queue and warns:

  wave5_vpu_dec_finish_decode: invalid display frame index N

A trace of the flags across a seek shows it plainly: at streamoff the flags
are 0x73, only the two queued buffers are marked again, userspace re-queues
five of seven buffers and the flags reach 0 -- and the two it kept are
decoded into 8 and 12 ms later.

Re-establish the flags once the flush is done, from the buffers' own
states: mark every buffer that is not queued in the driver and clear only
the ones that are.

Derive that from the vb2 buffers rather than from the m2m ready queue. The
earlier per-buffer loops walked that list with v4l2_m2m_for_each_dst_buf(),
which takes no lock, while the interrupt thread unlinks entries from it in
v4l2_m2m_dst_buf_remove_by_idx(); walking it here oopsed on a poisoned list
pointer:

  Unable to handle kernel paging request at virtual address
  deacfffffffffcd8
  pc : streamoff_output+0xe4/0x294 [wave5]
  Call trace:
   streamoff_output+0xe4/0x294 [wave5]
   wave5_vpu_dec_stop_streaming+0x244/0x2b4 [wave5]
   __vb2_queue_cancel+0x30/0x278 [videobuf2_common]

Indexing the vb2 queue directly avoids the list entirely.

With a flushing seek every 2 s for 180 s through glimagesink, three runs
each: 4, 4, 4 of those warnings before and 0, 0, 0 after, with no oops.

Fixes: 9707a6254a8a ("media: chips-media: wave5: Add the v4l2 layer")
Cc: stable@vger.kernel.org
Signed-off-by: Jackson Lee <jackson.lee@chipsnmedia.com>
Signed-off-by: Nas Chung <nas.chung@chipsnmedia.com>
---
 .../chips-media/wave5/wave5-vpu-dec.c         | 64 ++++++++++++++-----
 1 file changed, 47 insertions(+), 17 deletions(-)

diff --git a/drivers/media/platform/chips-media/wave5/wave5-vpu-dec.c b/drivers/media/platform/chips-media/wave5/wave5-vpu-dec.c
index de16d3252856..1fc61c6a4488 100644
--- a/drivers/media/platform/chips-media/wave5/wave5-vpu-dec.c
+++ b/drivers/media/platform/chips-media/wave5/wave5-vpu-dec.c
@@ -1087,6 +1087,43 @@ static int wave5_vpu_dec_queue_setup(struct vb2_queue *q, unsigned int *num_buff
 	return 0;
 }
 
+/*
+ * Let the VPU decode only into the CAPTURE buffers queued in the driver
+ * (VB2_BUF_STATE_ACTIVE) and mark all the others as in use, or mark every
+ * buffer if @mark_all is set.
+ *
+ * Walk the vb2 queue rather than the m2m ready list: the interrupt thread
+ * removes entries from that list and v4l2_m2m_for_each_dst_buf() takes no
+ * lock.
+ */
+static void wave5_dec_sync_disp_flags(struct vpu_instance *inst, bool mark_all)
+{
+	struct v4l2_m2m_ctx *m2m_ctx = inst->v4l2_fh.m2m_ctx;
+	struct vb2_queue *dst_vq = v4l2_m2m_get_dst_vq(m2m_ctx);
+	unsigned int i;
+
+	for (i = 0; i < vb2_get_num_buffers(dst_vq); i++) {
+		struct vb2_buffer *vb = vb2_get_buffer(dst_vq, i);
+		bool queued_in_driver;
+		int ret;
+
+		if (!vb)
+			continue;
+
+		queued_in_driver = !mark_all &&
+				   vb->state == VB2_BUF_STATE_ACTIVE;
+
+		if (queued_in_driver)
+			ret = wave5_vpu_dec_clr_disp_flag(inst, vb->index);
+		else
+			ret = wave5_vpu_dec_set_disp_flag(inst, vb->index);
+		if (ret)
+			dev_dbg(inst->dev->dev,
+				"%s: %s display flag of buf index: %u, fail: %d\n",
+				__func__, queued_in_driver ? "Clearing" : "Setting", i, ret);
+	}
+}
+
 static int wave5_prepare_fb(struct vpu_instance *inst)
 {
 	int linear_num;
@@ -1547,7 +1584,6 @@ static int streamoff_output(struct vb2_queue *q)
 	int ret;
 	dma_addr_t new_rd_ptr;
 	struct dec_output_info dec_info;
-	unsigned int i;
 	struct vpu_src_buffer *vpu_buf, *tmp;
 
 	inst->retry = false;
@@ -1556,14 +1592,6 @@ static int streamoff_output(struct vb2_queue *q)
 	list_for_each_entry_safe(vpu_buf, tmp, &inst->avail_src_bufs, list)
 		list_del_init(&vpu_buf->list);
 
-	for (i = 0; i < v4l2_m2m_num_dst_bufs_ready(m2m_ctx); i++) {
-		ret = wave5_vpu_dec_set_disp_flag(inst, i);
-		if (ret)
-			dev_dbg(inst->dev->dev,
-				"%s: Setting display flag of buf index: %u, fail: %d\n",
-				__func__, i, ret);
-	}
-
 	while ((buf = v4l2_m2m_src_buf_remove(m2m_ctx))) {
 		dev_dbg(inst->dev->dev, "%s: (Multiplanar) buf type %4u | index %4u\n",
 			__func__, buf->vb2_buf.type, buf->vb2_buf.index);
@@ -1580,6 +1608,9 @@ static int streamoff_output(struct vb2_queue *q)
 	if (ret)
 		return ret;
 
+	/* The flush clears the display flags, so set them again. */
+	wave5_dec_sync_disp_flags(inst, false);
+
 	/* Reset the ring buffer information */
 	new_rd_ptr = wave5_vpu_dec_get_rd_ptr(inst);
 	inst->last_rd_ptr = new_rd_ptr;
@@ -1620,16 +1651,15 @@ static int streamoff_capture(struct vb2_queue *q)
 	struct vpu_instance *inst = vb2_get_drv_priv(q);
 	struct v4l2_m2m_ctx *m2m_ctx = inst->v4l2_fh.m2m_ctx;
 	struct vb2_v4l2_buffer *buf;
-	unsigned int i;
 	int ret = 0;
 
-	for (i = 0; i < v4l2_m2m_num_dst_bufs_ready(m2m_ctx); i++) {
-		ret = wave5_vpu_dec_set_disp_flag(inst, i);
-		if (ret)
-			dev_dbg(inst->dev->dev,
-				"%s: Setting display flag of buf index: %u, fail: %d\n",
-				__func__, i, ret);
-	}
+	/*
+	 * Every CAPTURE buffer is about to go back to userspace, so none of them
+	 * may be decoded into until it is queued again. wave5_prepare_fb() only
+	 * re-establishes the flags on the INIT_SEQ -> PIC_RUN transition, which a
+	 * plain streamoff/streamon of this queue does not go through.
+	 */
+	wave5_dec_sync_disp_flags(inst, true);
 
 	while ((buf = v4l2_m2m_dst_buf_remove(m2m_ctx))) {
 		u32 plane;
-- 
2.43.0

