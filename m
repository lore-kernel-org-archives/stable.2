Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796904784;
	b=EvVSc8DCloOw9FOcxaRXwluhE5UDDDjIq8Xh8frYqEFA2AlVcueeTAsCwrDBv07W2Jb5
	 ky/tdlKzLRj569pr3zMcBzayTfppmkDIziH+3KjuTcsenMjza7vAVwkMhZrrPIv2Z1T/w
	 ciZo4eVC4MvbOnHw1Cbxyx7tFKnHH7ijrrTq8/iIJck0rIdO97wXhauNPAB0/vNrkp/ng
	 GQZazsI4Xp3ETjUQHHqSTnwFwO3IlNHtHtGogbGzHcOnK9NKKjGKGxsKqpk/0pcd5W4Eo
	 o8QEUpvYiJaN4TxwQufNg1BY0khf+7ylStyU6MBFyQX9Arl+aA72JaFROK5nuQIJcNg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796904784;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:Content-Transfer-Encoding:Content-Type:
	 X-ClientProxiedBy:MIME-Version:X-MS-TrafficTypeDiagnostic:
	 X-MS-PublicTrafficType:client-request-id:request-id:
	 X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-AtpMessageProperties:X-MS-Exchange-SenderADCheck:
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
	bh=bPxKfiB5mFQ6C+5H6Ee0KgS6NDauA/ZsQWLyeMKsy1k=;
	b=etdnaNNKaKauNGmTv5UPMJX2cPLaSkhbUC0p26RlzNOsLbsMX/NPJ2vlgYV4Dc49zoz1
	 ApRuodNoS9ewLQeZh5rfX0olPrJJxrON0FrKQHiGb6Sn6AtoRV6LrMvgBfedyfzX9vR3i
	 wGErEUJVoW4Z7JAr7mKJcv5RZgAPJClf+3aWcF1KoHGEdDRjtpK6gXQmxlZ0CzZAQH2LC
	 WRSsoMD30bqjaWzbtjQxW3lPwYLJ9DgsPpNjnOyiCrb+UQqymNeq0QDfmjWvg7/nIffFr
	 +Zm6ftXmESooEmTybubmsVaTl7jQweBtnunmgeoodFc9HGLlgwcBq3KCZ+kTaU7vNSw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mt.com;
	spf=fail smtp.mailfrom=mt.com;
	dkim=pass header.d=mt.com header.i=@mt.com header.a=rsa-sha256 header.s=selector2 header.b=OZweMWIJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.70.46
Received: from AS8PR04CU009.outbound.protection.outlook.com (mail-westeuropeazon11011046.outbound.protection.outlook.com [52.101.70.46])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D5D2606A31A;
	Thu, 10 Dec 2026 12:13:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D5D2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mt.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=mt.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mt.com header.i=@mt.com header.a=rsa-sha256 header.s=selector2 header.b=OZweMWIJ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=i4G86CuxBc4/OSrDRpPopba11l8Jbw+0t9Ky7n7cfRZ+ZbZvOJfgNjqZK8+FgXOaosN8oojdGQZtAQ8U7jpfzHAmirWIXrP2CmKyd0TcekGBuEZNCL5yFOXZlWc4OfnRpWlQSW/kmnoHYYRnlQa657Qbx6kOpCXtn7+ZlcOBsXf2UQVnD2FAs2cpyuqy6kRE6wWDOAOQQ1XOyVcFX5fu6ssxGC44mW+2kygN6phhahEgZvyGsUWtwspy6zOoXmHmVkm9SslbuH3FOKKmKjH8VIidkB7xrSS9LcHp/sUQJP3i95t3qLORW55lzzwtcvQDZS19rF5e47mZI/cG5YsG6w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=bPxKfiB5mFQ6C+5H6Ee0KgS6NDauA/ZsQWLyeMKsy1k=;
 b=VMJKbRiCBFXFvofwVwcDGQ5As6eYpHuUhB2fJxJ9xzRsHhw8vqeRwlVstkhGoztnYkbwMyr5JlDCVaEs9O/ID6gWNLkm5rZqPKj7h/q6zwQm7t8Cag1US3JBORoKShSBftPvWA2a5ayEqeOUnWzov+hVcJgWNCwhOsr0EtkrN8lWGWh9UctYOKL9FG0L+REyS3TBO6UF9M43CaLpc6QJQ9+hPbcvw2BJd3XAbWfh21XfoTXWywnS2iYulK1Ks/aszP/3AuQAUxGx+iSZfnifX5xuk/zm+PKiaUQbKsYEY4XtEQX2T9atoiu4QL7VEeNK2fcYAtD3UtkqA26jgRBK6g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=mt.com; dmarc=pass action=none header.from=mt.com; dkim=pass
 header.d=mt.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mt.com; s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=bPxKfiB5mFQ6C+5H6Ee0KgS6NDauA/ZsQWLyeMKsy1k=;
 b=OZweMWIJGSEp21REn4QxGinb+3qN9mOP+FMyhjNyzXJ2SvNFtFzgS3jolZvgGk3i11u6ylfJZp3RG7mddMsHDECf+GOMsPnR5AaEKL8CpyBuoD80DMa2/z18wwPoe+dDSfuyjg/qJaKBimV/K+Zf8FJrqKFB3Go687ZGPAb/35V07WuYq5ZpnnFbBGX+B0IlE3JDsXkQxvlgwU3PM3gpVK2vM6ZOLnuQqoRm5aLpmu/20xy3k/CfFd0p1wiM7ByJkyZ5ElPw6nkZlnmpkubl3ZTmhzX1BJ0kOD9AWY/Jbj+eshR/tbH9NMZ2PyWyCXMsVa3vfnF1srxNTy2rFfmrnA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=mt.com;
Received: from MMZPR03MB835777.eurprd03.prod.outlook.com (2603:10a6:190:32::7)
 by DU0PR03MB9730.eurprd03.prod.outlook.com with HTTP via P2P; Thu, 10 Dec
 2026 12:12:55 +0000
Received: from MMZPR03MB835777.eurprd03.prod.outlook.com
 ([fe80::cd34:342e:3a1c:c570]) by MMZPR03MB835777.eurprd03.prod.outlook.com
 ([fe80::cd34:342e:3a1c:c570%6]) with mapi id 15.21.0688.013; Thu, 10 Dec 2026
 12:12:55 +0000
From: Manuel Traut <manuel.traut@mt.com>
To: linux-kernel@vger.kernel.org
Cc: Manuel Traut <manuel.traut@mt.com>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Kamil Debski <k.debski@samsung.com>,
	linux-media@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] media: coda: remove debugfs entry on coda_open() failure
Date: Thu, 10 Dec 2026 13:12:49 +0100
Message-ID: <20261210121252.1434599-1-manuel.traut@mt.com>
X-Mailer: git-send-email 2.47.3
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: FR5P281CA0055.DEUP281.PROD.OUTLOOK.COM
 (2603:10a6:d10:f0::17) To MMZPR03MB835777.eurprd03.prod.outlook.com
 (2603:10a6:190:32::7)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: MMZPR03MB835777:EE_|DU0PR03MB9730:EE_
X-MS-PublicTrafficType: Email
client-request-id: fea4d137-01e8-4fd0-8b45-c93bfc69194e
request-id: 9292c387-1d2b-4d09-47f6-08df56b6ec11
X-MS-Office365-Filtering-Correlation-Id: 9292c387-1d2b-4d09-47f6-08df56b6ec11
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|19092799006|55112099003|18002099003|10067099003|261022105027099003|261021121427099003|261021123027099003|261009223027099003|261102123227099003|261102130727099003|261028144727099003|261026121527099003|261026140227099003|56012099006;
X-Microsoft-Antispam-Message-Info:
	NzY3OG6e6mz1nZvLSdTTlWebGhAA816gdJr09XRNEx55Biyv9/wkbSTEo4qqz8YadYdqvSR2Y6QeQRMUkgc6xTm9TAlyk21zEaHKKIA9qjUKZAyMYo8Gry8vzNs2dMYEehTMftvnAb804RhYLSkDjui/9n6ydp0e3KPallpgMLie4gzJ0HKoIzi1/9iFqUGRE/ATY5TSWDHDTGHVUkDFauHXa210omHoHi2+vnj6Pfm+z+AzaCwlilTiSER+jK+NDjgX9YhZohclCFbfw3gD3eM1nHOVdOlpvWrhpIN22/hp/tLCmMUAcBKR91l/fHau5wB2sHGHM1Zn3/B6EVzYnbiNKp5unGSQ85eIPakfTgCKL+nXwBsTxg77FcE3F5+IYWtoTBad9USJI1tRGnUGUIliARX2UJwQnfRMFnn4RjfQHIvwCL6U0xDQCKqdnFn1V8DVVE4nqwQQ08eXhHJzUteCorRC0x8M6CsRWoIazd5Q5cvS+OSiY0JNJ01sSRFPDKFXZweNZYaSGkwhFFmecMWzHCbZY5EBIaFnVcWsxbRBinAghIdRhaJMDMc0Y2YiEYBXmS8pU/rcuODXQPXiMMz9Fn8y+BNc+TrR5YiW0Y4UnQ7w1Tze/cpqn8oc6b/oizS/nxPyzRydyqP2cEBc/+k5Qsb4TmHb17WX9puSFZc=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(19092799006)(55112099003)(18002099003)(10067099003)(261022105027099003)(261021121427099003)(261021123027099003)(261009223027099003)(261102123227099003)(261102130727099003)(261028144727099003)(261026121527099003)(261026140227099003)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?ZgYvfbJIlYEAvBK90VEuwtqe1wOXn9lGLOt0ZIU27X4GF16FzAeNBkqyz79e?=
 =?us-ascii?Q?fzSvOpl49PTlauNDN54riiQdY//mOZ7L8PXXcDIED/IfUqCPnzYreZscdqVh?=
 =?us-ascii?Q?uiC61ruE6SYVC8YXc02AS6CeV9mHQwawA588U7Q1IJSdV/IsQ4dnb5kLUFM+?=
 =?us-ascii?Q?V3V8oWIAIdkiWxY5ZRG5pkKR3yte2p7knE5uPW6pKtQ/KYcaS6PsaqNiSnm/?=
 =?us-ascii?Q?x2z6mX9pJSGyfPWR3/qtny0SOvtv1y/15STKMKrLLgTOOv7OQ74N/dx7kpPr?=
 =?us-ascii?Q?P78ZoYSXgFK1px0hGg3P36zBsIXak5Vf8It+HGWyhiocAamJ5ScfjnVm86gK?=
 =?us-ascii?Q?oEl5BIhJEYTXtICMaSL9sFONeeJQx/HdzOFP9S8a3UnHS+8kzUTI85IlS7jc?=
 =?us-ascii?Q?vlhW1JoYNnI31S43nFMHi/FTJLlqXEX11JG47PJSyf7BajcysHt4gfPGwOwK?=
 =?us-ascii?Q?myJGvQGnx8ZiuhhpdFn5G1GsUBXRwyq4oaiE2jyWWlu5sEJrg9OTAU/VywcJ?=
 =?us-ascii?Q?FCOXgMjF2CKp1oeV718wLa7GVX87RWnZ0Zw4ou7P20MlkXl09/8A269emvRs?=
 =?us-ascii?Q?5KlfeAogRb4biRIlVC28cxd4cgBOmhf+HsiZpF3bFRNZ2gctiwAP8hi8nThH?=
 =?us-ascii?Q?tOWWddD1SJxP3ZCV1FQPASeYgy9HolHYrmKkiQtaDRwG9jUS3YLJLzDq9VRb?=
 =?us-ascii?Q?EZCTiGd1chlHSOTT4uBeCpdKeBfvsYOoiZYES8e2sI0Q302zeUGJ72lrsu+a?=
 =?us-ascii?Q?twC8LJxzMwOob+a2D+UZB18jtyEtoaZi7+AddFnkmg9M4E/TKnhPeBZV2ICa?=
 =?us-ascii?Q?mf7c3oAdrAAv8r8ARR+Ele92Wg3IvZspn3Yo3mNJiOnj+DfF8md5266SJw58?=
 =?us-ascii?Q?kZMNeSgaXGS8Ap+JyzA2QSeSthECjYvron1BDsyw9nkS8+3QpZrHfZe5Xrno?=
 =?us-ascii?Q?H6UjRjg0eeKlr3zqXjNd2cXnsat/s33UVZIg11VL5K/krXFkP1RhQtgd9mhA?=
 =?us-ascii?Q?hRs+fgxCsqS+xWxBTfPQ0P1cbTmbu3zEkUCjIQLGoDpR8RiCHv63VOVyACTr?=
 =?us-ascii?Q?r/zR0TRIg4PGEH5ezU0OWR7gOTIneLOCYi0T4aYc84Udj/xwqj1urz8Uik03?=
 =?us-ascii?Q?GuWJIEsqYzUuzxAxJpFxaMzq4jakfk41xXr8m5AmNKKlB7aNRzlL8KWvphIB?=
 =?us-ascii?Q?dKIwzQQwS1iBTuNBTI6SIHqmunS+LGloEoCfwZ4/eR45Y3YNdJhOgNO/jkoQ?=
 =?us-ascii?Q?0mdpMxld9pnR6JAQLBXRbmNeDjJf32CyG/bnVGL2NDuFI51jVZc4J8Taw7ny?=
 =?us-ascii?Q?ef513p6o/mZSMsQCB0VoUFW6GbFo2UjipXrsLRWoj9/PARyllrCY4ShI3et4?=
 =?us-ascii?Q?JK0hfZt3Zx/7NXMcxUCTCeAE1dEX12RpeoFwEla8B9Ybz0BdKhQhYt59UIC3?=
 =?us-ascii?Q?IYN6QK+Q5owCmKrF24l0HBZPuMmB9s3dQ6X7MOOBV8F/5tqbLE5GRfd0eNDq?=
 =?us-ascii?Q?MHRQfy0WynDDu9NpT0tGtlDEYPzrWmi7p8VGH21lWjzhH1QxnbC5PbmIjk6c?=
 =?us-ascii?Q?M8aeoWG7qkRG/qFI3+1ArJRkP2CWyYjo9b68YJbxj3nkSVBuaKhT2CutkNoO?=
 =?us-ascii?Q?Rxqy6OKROl9WRxMwHxDGD8L4cnX7ELth9tvNahU6HQy8jps3aT+QO/uE2avg?=
 =?us-ascii?Q?jRhRATlT5kt4yh7b37eH/MRXiUz9Ugn7J9nChP7V/zurR+O+xmwcTAtbEVYs?=
 =?us-ascii?Q?bBgnsS3XKw=3D=3D?=
X-OriginatorOrg: mt.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 9292c387-1d2b-4d09-47f6-08df56b6ec11
X-MS-Exchange-CrossTenant-AuthSource: MMZPR03MB835777.eurprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 12:12:55.5335
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: fb4c0aee-6cd2-482f-a1a5-717e7c02496b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: mBRQeaqUyOBGF0fD+F6TW/TeWKeSV+6Uqon6T0HmuSVTzpl5R9sKfvaI6ECIn7fgEhDITGMNXqEH40G1atmE6A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DU0PR03MB9730

coda_open() creates a per-context debugfs directory right after
allocating the context index, but the error paths that jump to
err_pm_get only free the context and never remove that directory.
coda_release() does remove it, but release is only reached when open
succeeds, so every failed open leaks the dentry, its inode, and the
debugfs mount reference taken by debugfs_create_dir().

The leaked directory also keeps the "contextN" name occupied. Since the
index is returned to the ida, a later open can be assigned the same
index, and debugfs_create_dir() then fails with -EEXIST. That context
ends up without a debugfs directory for its whole lifetime, so its
auxiliary buffers are no longer exported.

Remove the directory in the error path, in reverse order of creation.

Fixes: f61c0b148cb4 ("[media] coda: export auxiliary buffers via debugfs")
Signed-off-by: Manuel Traut <manuel.traut@mt.com>
---
 drivers/media/platform/chips-media/coda/coda-common.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/media/platform/chips-media/coda/coda-common.c b/drivers/media/platform/chips-media/coda/coda-common.c
index 3fe33c4dc6ea7..7edd717112812 100644
--- a/drivers/media/platform/chips-media/coda/coda-common.c
+++ b/drivers/media/platform/chips-media/coda/coda-common.c
@@ -2723,6 +2723,7 @@ static int coda_open(struct file *file)
 err_pm_get:
 	v4l2_fh_del(&ctx->fh, file);
 	v4l2_fh_exit(&ctx->fh);
+	debugfs_remove_recursive(ctx->debugfs_entry);
 err_coda_name_init:
 	ida_free(&dev->ida, ctx->idx);
 err_coda_max:
-- 
2.47.3

