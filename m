Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.43.137
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796617419;
	b=lVM/p4qzpwrOAA8yuiG6xkbDX1pjXRDlgfRPPHCq/TMfNsbOY+M8njEzQwwbLHcNDqhi
	 ftslY8Pro31CE/15b9iNGnnGNt8W1lptM5U8bWW/1oRnKcgsw8ZzkQUUOIOj8cMc3oeTB
	 Iftj+MxeUDMk+xWc63pdYcs5y6fkPRi3mWzUJf12zW5ZZPKMbACc6ODh1CeQXdl7HbGnW
	 mVfR09ilBB0gpkPYxe0FvSpoezOLbF1/A4nNRbbGaBVsqR8BI17IUB1jSAT4RlcN1yl81
	 3No4u/jdxIerwb9fot2LuVdZ478f9oc0AjtyHWAwYmxMUEGGSQ9g8PUxe2nVA0ysHqg==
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
	bh=j3AB61fDrZl3Qk+yJBzAv2dvuysj29eLejYVRrCZUV0=;
	b=WaDkJX5Bf+swVVokaUnxB9INYnRQK0z0gvf93Hk6s7/ZNKKCNOlId/9yspdBBa/eYgDd
	 XoMVJXNejjpUnhZjV6kliPT5U8zhMqDiQ46CfHXk5VuLDBbqlWFmKH5+4wySWNK7zEaBF
	 GvbxnmPcx4EFaCLUfKPVOxrZgED4NJQavXDwhY6WsL+Q001/BEiLw4BnGvBuvwfCwZYCI
	 mbiP0pF+wp/anFgfsy2YaxFphpC2w/EVFfltMXrpU8OW+nhHpcHQsa3D3lHWp7OyI4J+Q
	 CL/y+s5FzM4swu7IA7IDppjUTVz0wefF4GP1LpKEPp1DfByvirqmzSgRXIv9EjNSdEg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chipsnmedia.com;
	spf=fail smtp.mailfrom=chipsnmedia.com;
	dkim=pass header.d=chipsnmedia.com header.i=@chipsnmedia.com header.a=rsa-sha256 header.s=selector2 header.b=DuprheYy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.43.137
Received: from SEVP216CU002.outbound.protection.outlook.com (mail-koreacentralazon11022137.outbound.protection.outlook.com [40.107.43.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 032BB606A33E;
	Mon,  7 Dec 2026 04:23:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 032BB606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chipsnmedia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=chipsnmedia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=chipsnmedia.com header.i=@chipsnmedia.com header.a=rsa-sha256 header.s=selector2 header.b=DuprheYy
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=I+nfxzt7RRacR1UzM5Vmcur4gvtn1J/c2zN18Hc+kQydWUBh/OsaEMISDC9NFPvs+lQvXu26Rd3QKfGbsKzlCrvxj16eDA8BdIrZufSBIDdfSFG5a7FSgqyg4jcMvUlPwAfwr2hptz98dfwCT524zMExk0xVEIaO1qGGoxuWiJHWW1172siEFWRKQ8PiUJKTeghozjHClAeYqnW+o84miWoMjU91Z+7IgDKium0eYQsi/sXWU5uU+kr/pQIdRAune6I1LMzS9kpySJPrk9AyiJ4m9JsWhrFvYqQYDrlFdD2ASICRRCWF1W1G/k05iUnk6oq6QyY9PtMNRfkAmcfGBA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=j3AB61fDrZl3Qk+yJBzAv2dvuysj29eLejYVRrCZUV0=;
 b=C/vOESsv4VC/YDGtmnXyANf39M4LU5HQSRxs0wXZWvew10wTlyabS76zcSfXDoBoh9b5V3Nt/lc0sLreqiu4q+EmlogoIHFag0CXP68oVkBPUcpcNKrEe+/X8FSv6xXMPDJm99O3tf50IputaH1thV3rJQV6z9nFhUnu0yLCyYJVGbC4cix3FzHizLi5yXc9dl0nlcTvL2XkjbkRBQ3Xduq+RrpJfSgpecemc3cT7PKNKY+TrKYfCHhEwL1oVS9lMjCM8z7QJHE4xbk6nhJ5/6/38oURSs/6489/8IskkMsnP4siOfrWjbgplyUplKU6M4l0thYtOgtcrfZpYCAITw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=chipsnmedia.com; dmarc=pass action=none
 header.from=chipsnmedia.com; dkim=pass header.d=chipsnmedia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=chipsnmedia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=j3AB61fDrZl3Qk+yJBzAv2dvuysj29eLejYVRrCZUV0=;
 b=DuprheYyR4EGXB8vFA7GD8XpA4jmUpBMvX8TyrLEJsOCAHP4pq+bTjaFT0vfEVjJiv2eEnwuLo35l62jyeZQUFYtnwjTccHQGABZvMKyZtZiKJPIGxEsZ9sMQtkQ+MQaztwRvbZgobfgt/Nd0vytxwggcch1jn9F4I5kzPrDdkQn/3fv+YFiaeXeR3vJm+ItYH9AYQ+WwVgftjDcM7E3WUm5QM1cJzkmkhlNiXcvWdgaH4uh6JfCdSrKxLdN8pKal5mFgq9Aj+eFXp7GrQN7t0pmZpoLZHcXCu8ustfijKeytjeQoibRbzD7J0sv3j4BRqXfWA6gI3r0WfiqrZHhiA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=chipsnmedia.com;
Received: from SLXP216MB1148.KORP216.PROD.OUTLOOK.COM (2603:1096:101:f::14) by
 PU4P216MB1291.KORP216.PROD.OUTLOOK.COM (2603:1096:301:a2::14) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.15; Mon, 7 Dec 2026 04:23:35 +0000
Received: from SLXP216MB1148.KORP216.PROD.OUTLOOK.COM
 ([fe80::8f6c:834c:6cef:7be]) by SLXP216MB1148.KORP216.PROD.OUTLOOK.COM
 ([fe80::8f6c:834c:6cef:7be%5]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 04:23:35 +0000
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
Subject: [PATCH v3 5/9] media: chips-media: wave5: finish a job only once
Date: Mon,  7 Dec 2026 13:23:19 +0900
Message-Id: <20261207042323.4374-6-jackson.lee@chipsnmedia.com>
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
X-MS-Office365-Filtering-Correlation-Id: adec0da5-abe6-4efc-9fd0-08df5419dbc1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|52116014|376014|23010399003|366016|22082099003|18002099003|261102125427099003|38350700014|10067099003|261102123227099003|56012099006|261022113327099003|261026121527099003|261026140227099003|261028144727099003|261022105027099003|261021121427099003|261021123027099003|261009221227099003|261009223027099003|5023799004|3023799007;
X-Microsoft-Antispam-Message-Info:
	h/3VWO1OuM8fxJ0NHqSi/iCRkvOPrOx3NlFAUHmoCpzqgDElThNmv4asqi92AFhYry2sidZ7bdU44JWq/WGHkfTkEgxpM6T/c1hD9XfZOMcXANcxF/vNSW0jCDTYRxbs7wkEz9/gpe2d5yVbh7carmFC3eIpcUZw9SAjHzz3hcCpUrzv80sipjYfCwmG2JbDVnZIJm3eqk5NTbBh66U3uULlEqaHSjCXelLRl6kYrEXYPFiNRrHniCFYg8tLJbrTEUUwTRuPHKBxBpXhEL4wR0szzbClQz2qPj4tlwLBiFArocJJWCMdUeod9InilYG7rdf8YKFaHqPTFs90iPNGuGk0393GOOLnG+b2KeVZLuhoKoOHw5IVxkJYy8rL2znfLE0WnjSCItHPd8NIDnzy/pu/OIjojF2cS6/wAOrnWmumPreWU8tNI5UsG9VOM6QcUcs710UtVj7hGzfkgn9kbJUrvl8vZNTlUJ6w44FrtpyfYXO75nFeuzVTdUGxGAWHguKBpvuxLQqiA8cisx/w6JsXuvVRlS8Wg+3G2CzpQB9B7VhwfVqXKf0cyJ9BUbAl4KSrZi+VhvadqLoir3fGAuWCCfnWAjxOeVRKXqnRlYZ3+X+k16a54pkGjfFZ/H4td0EWRt9uM8UM33sc5rd7OIwhD0AYQiuv1uUc2QdO1xXa6uDnkix41UyMtUF07loA+qpbRFv85IvUfJdfMMU/qA==
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SLXP216MB1148.KORP216.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(52116014)(376014)(23010399003)(366016)(22082099003)(18002099003)(261102125427099003)(38350700014)(10067099003)(261102123227099003)(56012099006)(261022113327099003)(261026121527099003)(261026140227099003)(261028144727099003)(261022105027099003)(261021121427099003)(261021123027099003)(261009221227099003)(261009223027099003)(5023799004)(3023799007);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?U+PoX7ah+MYaWBrxjLP43SaCWxkwg2tM8IVncW7QprvM/L80fPe2v2k2xA8d?=
 =?us-ascii?Q?fZYsozWMuUHYUdV0sdHofRTFnrmUCKZyzDCyiZIRjKeogu0tP7Z88SNLfqOa?=
 =?us-ascii?Q?ZhM1gKn+VHoFTk8LKXl79iY5GClzYd6Flr62UZ5nPhjIDr6BDlyc9iIYiPoY?=
 =?us-ascii?Q?1e9+H81ZUvaJAtS7Mttxuw0xIaU+nU1xV37k/FPAgmfqSJsG1epzlux6r3mN?=
 =?us-ascii?Q?eVdDbLOHYaiibwIauxf7aZyXl2A9cnnYlCcmNzujRgkQbEmxyJP+gY/LzWVG?=
 =?us-ascii?Q?sv29U7824pif8Q6oqGvYQtr7A0ZCUy3xlitrY6apl/Ttc1PcmqXTwUX8VMoU?=
 =?us-ascii?Q?jkWRUpX6WiHYnl2JUuXPkQvmkJf64wR0w/MukPLhrgJWDte99J+RoMYtgxff?=
 =?us-ascii?Q?YimzcsZn3b/4jRCRRDATf66Exyeto+QH1zwqZrrAT0Qgr+lTiVBy2QML1Clo?=
 =?us-ascii?Q?QrvYiCHSnXD/XnyGbsFjxrGnO7bwrhOm8A8YqptUmTdSBOhJrVNUog8ne/FU?=
 =?us-ascii?Q?eYC8Yg7ESU4NoBwU143Tx13CzZBXCE73EhkxRgLYu1bSpjXR/ny4Valad1//?=
 =?us-ascii?Q?RA6hmk2I26NoWibTKePu7kGEju0c3CPUvk32V/pEe0BqPpXxMrf+/roK6Gd3?=
 =?us-ascii?Q?TDRYhhbDV2rBBMloU+cKctbvceYVlgvOvjCr+VRqp/WEAS9vdu7s0lUP3TVM?=
 =?us-ascii?Q?okvkdil6Tf21yUNkFeVvtXU27Iqp7L2svN6n4dNBpNjv2W0oXPqQSI2VFenp?=
 =?us-ascii?Q?CpvxUExYPPeuYzKFokcL1hL++2QOQ5OU4H1T+TXeJ3ziyHcpzuqmY1bSkw71?=
 =?us-ascii?Q?TgZmNceqXGhFUVrD+f1psqH/mepryaYbJQ41FR0Fkq687eNdTAcf8TBB/XT1?=
 =?us-ascii?Q?x6CtQTUY5fHZTGJusimmFbiIH/vJ5O3nGe3YYpHB2SfSau5pQ2dxflwTc9vO?=
 =?us-ascii?Q?ZvPuvXbCIVUactEb7Q1ZNL8h0M+G8EV5+fK6iD9E/4pkZ5UufQd+fyNGtR6A?=
 =?us-ascii?Q?/oU+t1LBOSsYmSevKqtG0PUjJ6edVffTKDZ/O9tFuFyNb5fhCzg+40C2vYmq?=
 =?us-ascii?Q?Zhr8WuEs0FLohUGlhIbr0cnOhm1nAdS5EIX+JgsE26UnzVIUO3mmDj/vIrXk?=
 =?us-ascii?Q?2Xgd0NazLPh5m5Qf+0zLKDKj4HsQjvEvfdTPuEMBrtyMDgDmm5PvjMgCiaOG?=
 =?us-ascii?Q?fLH9WVtimeaXGhrQ62Ai36IQweH3FBGuwjsUb7LfTh9pf9HaekUshWlMVdo/?=
 =?us-ascii?Q?lvrcdLAfd/5HfSc4gcMoQLJ1Jdasa0WIb2rilGfMzRiOHdZwW/ThKsegXvK2?=
 =?us-ascii?Q?wVb6W/6ZsyMfUQ7ZWiPeyLrFwhLQpzml2x474KN+lmcOTloURmgEfsxMkRCp?=
 =?us-ascii?Q?qc7gwapMfl3Y4klzQw7QzmjLLOn3ajnTntf466LR7hmt2cPLQdkgTtA9B5VP?=
 =?us-ascii?Q?WDyM4fQK46c8H2ZG3k1WI6sNH4PqOOZrvA3BWoUTK1oMRrgVZrfLkoPSOzqC?=
 =?us-ascii?Q?jbFq8tNaEuAK66zZxV7ds6c1SZzNXMAhR29fS+1cuzJmtc/rxdlKWz2AHANz?=
 =?us-ascii?Q?uD5K9bfLZXVkpa8kOwM0eifxEnl/wowuaJnPw/RqvHLVWPFdjT/UvWOft0v6?=
 =?us-ascii?Q?kfkiP+pKOdAfZ9Bad5ebSKz8LwhJx2EE+lR76zwX6UBZPPkGRw6A4GhoRY6t?=
 =?us-ascii?Q?T1y4arM3uN9tVyZBdfER64nsHEyZa9KUBiaIauuJyjqBv3+YNqjmRGgLD2yF?=
 =?us-ascii?Q?Zn3erWODN0h1Ci+l1eKdPtBp6AcNZLU=3D?=
X-OriginatorOrg: chipsnmedia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: adec0da5-abe6-4efc-9fd0-08df5419dbc1
X-MS-Exchange-CrossTenant-AuthSource: SLXP216MB1148.KORP216.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 04:23:35.0849
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4d70c8e9-142b-4389-b7f2-fa8a3c68c467
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: voAjFxSL4CYLy/0tXMsYonwc0Bml0AjSGCS1JZvkGTA6ZdIcY7X8j2ozQ0HdYsTDPC0Ke2IEUAdIz8Az7nVSZVx3hTYiOwWibtn9Lw2HjOE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PU4P216MB1291

From: Jackson Lee <jackson.lee@chipsnmedia.com>

v4l2_m2m_job_finish() checks that the context owns the current job, but
not which job it is, so a second finish from the same context clears
m2m_dev->curr_ctx all the same. v4l2_m2m_try_run() picks the next job
under job_spinlock, drops it, and only then reads curr_ctx again to hand
its priv to device_run(). A stray finish landing in that window makes
that read return NULL and the decoder oopses:

  Unable to handle kernel NULL pointer dereference at virtual address
  0000000000000358
  Workqueue: events v4l2_m2m_device_run_work [v4l2_mem2mem]
  pc : v4l2_m2m_try_run+0x78/0x140 [v4l2_mem2mem]

The decoder finishes jobs from seven places: device_run() itself, the
completion IRQ, and job_abort(). None of them tracked whether a job was
still outstanding, so the same job was finished twice whenever the IRQ
and device_run() both reached the end. Instrumenting the call sites over
150 s of a three-stream run counted 63 finishes with no job to finish,
two of them a plain double finish.

Take ownership of the slot once per device_run() and let only the winner
call in; whoever loses the race now returns without touching the shared
state. Also compare v4l2_m2m_get_curr_priv() against this instance rather
than testing it for NULL, which let one instance finish another's job.

job_abort() must not end a job that device_run() is still running or is
about to run. v4l2_m2m_try_run() sets TRANS_RUNNING before it calls
device_run(), so v4l2_m2m_cancel_job() can get there first, and a finish
from job_abort() then releases cancel_job()'s wait early: try_run()
reads a curr_ctx that is already NULL, or release() frees the instance
under device_run(). Hold a per-instance run_lock across device_run() and
take it in job_abort(), which then finishes through the same ownership
check. The only job left for it to end is one device_run() handed over
to the DEC_PIC completion after EOS; device_run() finishes every other
one itself. job_abort() no longer returns early on a failed state
switch, so that held job is still ended and streamoff cannot hang on it.

start_decode() no longer finishes the job when it fails: device_run()
does that on its way out, as for any run that queued no DEC_PIC.

Fixes: a176ac5e701f ("media: chips-media: wave5: Improve performance of decoder")
Cc: stable@vger.kernel.org
Signed-off-by: Jackson Lee <jackson.lee@chipsnmedia.com>
Signed-off-by: Nas Chung <nas.chung@chipsnmedia.com>
---
 .../chips-media/wave5/wave5-vpu-dec.c         | 93 ++++++++++++++-----
 .../platform/chips-media/wave5/wave5-vpuapi.c |  1 +
 .../platform/chips-media/wave5/wave5-vpuapi.h |  2 +
 3 files changed, 72 insertions(+), 24 deletions(-)

diff --git a/drivers/media/platform/chips-media/wave5/wave5-vpu-dec.c b/drivers/media/platform/chips-media/wave5/wave5-vpu-dec.c
index a9b3d8c38490..2ebe3668ad12 100644
--- a/drivers/media/platform/chips-media/wave5/wave5-vpu-dec.c
+++ b/drivers/media/platform/chips-media/wave5/wave5-vpu-dec.c
@@ -102,6 +102,29 @@ static const struct vpu_format dec_fmt_list[FMT_TYPES][MAX_FMTS] = {
 	}
 };
 
+/* bit in vpu_instance.job_flags */
+#define WAVE5_JOB_RUNNING	0
+
+/*
+ * Hand the shared job slot back, exactly once per device_run().
+ *
+ * v4l2_m2m_job_finish() only checks that the *context* owns the current job,
+ * not which job it is, so a second finish from the same context clears
+ * m2m_dev->curr_ctx -- and it may do so for the job v4l2_m2m_try_run() has just
+ * put there and is about to hand to device_run(), which then dereferences NULL.
+ *
+ * device_run(), the completion IRQ and job_abort() all reach for this and any
+ * of them may get there first, so ownership is taken atomically and only the
+ * winner calls in.
+ */
+static void wave5_dec_finish_job(struct vpu_instance *inst)
+{
+	if (!test_and_clear_bit(WAVE5_JOB_RUNNING, &inst->job_flags))
+		return;
+
+	v4l2_m2m_job_finish(inst->v4l2_m2m_dev, inst->v4l2_fh.m2m_ctx);
+}
+
 /*
  * Make sure that the state switch is allowed and add logging for debugging
  * purposes
@@ -245,8 +268,7 @@ static int start_decode(struct vpu_instance *inst, u32 *fail_res)
 		mutex_unlock(&inst->feed_lock);
 		set_instance_state(inst, VPU_INST_STATE_STOP);
 
-		dev_dbg(inst->dev->dev, "%s: pic run failed / finish job", __func__);
-		v4l2_m2m_job_finish(inst->v4l2_m2m_dev, m2m_ctx);
+		dev_dbg(inst->dev->dev, "%s: pic run failed", __func__);
 	}
 
 	return ret;
@@ -375,7 +397,7 @@ static void wave5_vpu_dec_finish_decode(struct vpu_instance *inst)
 	ret = wave5_vpu_dec_get_output_info(inst, &dec_info);
 	if (ret) {
 		dev_dbg(inst->dev->dev, "%s: could not get output info.", __func__);
-		v4l2_m2m_job_finish(inst->v4l2_m2m_dev, m2m_ctx);
+		wave5_dec_finish_job(inst);
 		return;
 	}
 
@@ -388,7 +410,7 @@ static void wave5_vpu_dec_finish_decode(struct vpu_instance *inst)
 
 	if (!vb2_is_streaming(dst_vq)) {
 		dev_dbg(inst->dev->dev, "%s: capture is not streaming..", __func__);
-		v4l2_m2m_job_finish(inst->v4l2_m2m_dev, m2m_ctx);
+		wave5_dec_finish_job(inst);
 		return;
 	}
 
@@ -469,13 +491,13 @@ static void wave5_vpu_dec_finish_decode(struct vpu_instance *inst)
 	}
 
 	if (inst->sent_eos &&
-	    v4l2_m2m_get_curr_priv(inst->v4l2_m2m_dev)) {
+	    v4l2_m2m_get_curr_priv(inst->v4l2_m2m_dev) == inst) {
 		struct queue_status_info q_status;
 
 		wave5_vpu_dec_give_command(inst, DEC_GET_QUEUE_STATUS, &q_status);
 		if (q_status.report_queue_count == 0 &&
 		    q_status.instance_queue_count == 0)
-			v4l2_m2m_job_finish(inst->v4l2_m2m_dev, m2m_ctx);
+			wave5_dec_finish_job(inst);
 	}
 
 	if (inst->queuing_fail) {
@@ -1691,6 +1713,9 @@ static void wave5_vpu_dec_device_run(void *priv)
 	int ret = 0;
 	bool cmd_issued = false;
 
+	mutex_lock(&inst->run_lock);
+	set_bit(WAVE5_JOB_RUNNING, &inst->job_flags);
+
 	dev_dbg(inst->dev->dev, "%s: Fill the ring buffer with new bitstream data", __func__);
 	pm_runtime_resume_and_get(inst->dev->dev);
 	if (!inst->retry) {
@@ -1815,36 +1840,55 @@ static void wave5_vpu_dec_device_run(void *priv)
 	 * stalling every instance sharing the VPU.
 	 */
 	if (!inst->sent_eos || !cmd_issued)
-		v4l2_m2m_job_finish(inst->v4l2_m2m_dev, m2m_ctx);
+		wave5_dec_finish_job(inst);
+	mutex_unlock(&inst->run_lock);
 }
 
 static void wave5_vpu_dec_job_abort(void *priv)
 {
 	struct vpu_instance *inst = priv;
-	struct v4l2_m2m_ctx *m2m_ctx = inst->v4l2_fh.m2m_ctx;
 	int ret;
 
-	ret = set_instance_state(inst, VPU_INST_STATE_STOP);
-	if (ret)
-		return;
-
 	/*
-	 * job_abort() runs from the STREAMOFF path and may be called while the
-	 * device is runtime suspended. Setting the EOS flag talks to the
-	 * firmware (send_firmware_command() accesses VPU registers), so the
-	 * device must be resumed first; otherwise the register access faults
-	 * with an asynchronous SError.
+	 * v4l2_m2m_cancel_job() calls this while the context owns the running
+	 * job and then sleeps until a finish clears TRANS_RUNNING. Ending the
+	 * job from here while device_run() is still executing -- or is about
+	 * to be entered, v4l2_m2m_try_run() having set TRANS_RUNNING already --
+	 * releases that wait early: try_run() then reads a curr_ctx that is
+	 * already NULL, or release() frees the instance under device_run().
+	 * So wait for device_run() to return first.
 	 */
-	pm_runtime_resume_and_get(inst->dev->dev);
+	mutex_lock(&inst->run_lock);
 
-	ret = wave5_vpu_dec_set_eos_on_firmware(inst);
-	if (ret)
-		dev_warn(inst->dev->dev,
-			 "Setting EOS for the bitstream, fail: %d\n", ret);
+	ret = set_instance_state(inst, VPU_INST_STATE_STOP);
 
-	pm_runtime_put_autosuspend(inst->dev->dev);
+	if (!ret) {
+		/*
+		 * job_abort() runs from the STREAMOFF path and may be called while the
+		 * device is runtime suspended. Setting the EOS flag talks to the
+		 * firmware (send_firmware_command() accesses VPU registers), so the
+		 * device must be resumed first; otherwise the register access faults
+		 * with an asynchronous SError.
+		 */
+		pm_runtime_resume_and_get(inst->dev->dev);
 
-	v4l2_m2m_job_finish(inst->v4l2_m2m_dev, m2m_ctx);
+		ret = wave5_vpu_dec_set_eos_on_firmware(inst);
+		if (ret)
+			dev_warn(inst->dev->dev,
+				 "Setting EOS for the bitstream, fail: %d\n", ret);
+
+		pm_runtime_put_autosuspend(inst->dev->dev);
+	}
+
+	/*
+	 * With device_run() out of the way, the job is either already finished,
+	 * still to be run -- device_run() then finds the instance stopped,
+	 * issues nothing and finishes it itself -- or held for a DEC_PIC
+	 * completion after EOS. Only the last one is left for us: end it now
+	 * rather than leave streamoff or release() waiting on that IRQ.
+	 */
+	wave5_dec_finish_job(inst);
+	mutex_unlock(&inst->run_lock);
 }
 
 static int wave5_vpu_dec_job_ready(void *priv)
@@ -1926,6 +1970,7 @@ static int wave5_vpu_open_dec(struct file *filp)
 
 	spin_lock_init(&inst->state_spinlock);
 	mutex_init(&inst->feed_lock);
+	mutex_init(&inst->run_lock);
 	INIT_LIST_HEAD(&inst->avail_src_bufs);
 
 	inst->codec_info = kzalloc_obj(*inst->codec_info);
diff --git a/drivers/media/platform/chips-media/wave5/wave5-vpuapi.c b/drivers/media/platform/chips-media/wave5/wave5-vpuapi.c
index e3cf1d99e510..9926e898a75c 100644
--- a/drivers/media/platform/chips-media/wave5/wave5-vpuapi.c
+++ b/drivers/media/platform/chips-media/wave5/wave5-vpuapi.c
@@ -286,6 +286,7 @@ int wave5_vpu_dec_close(struct vpu_instance *inst, u32 *fail_res)
 	wave5_vdi_free_dma_memory(vpu_dev, &p_dec_info->vb_task);
 
 	mutex_destroy(&inst->feed_lock);
+	mutex_destroy(&inst->run_lock);
 
 unlock_and_return:
 	mutex_unlock(&vpu_dev->hw_lock);
diff --git a/drivers/media/platform/chips-media/wave5/wave5-vpuapi.h b/drivers/media/platform/chips-media/wave5/wave5-vpuapi.h
index 7b08fef58217..c9294ba06fbe 100644
--- a/drivers/media/platform/chips-media/wave5/wave5-vpuapi.h
+++ b/drivers/media/platform/chips-media/wave5/wave5-vpuapi.h
@@ -826,6 +826,8 @@ struct vpu_instance {
 	struct mutex feed_lock; /* lock for feeding bitstream buffers */
 	bool queuing_fail; /* if there is the queuing failure */
 	bool empty_queue;
+	unsigned long job_flags; /* bit 0: a device_run() job is ours to finish */
+	struct mutex run_lock; /* held across device_run(); job_abort() waits on it */
 	struct vpu_buf bitstream_vbuf;
 	dma_addr_t last_rd_ptr;
 	size_t remaining_consumed_bytes;
-- 
2.43.0

