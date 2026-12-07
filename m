Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796625296;
	b=LSzRO4wvZBFagd22yjytxHPnUQUzitpIL2oo+AB2ZNNYi46XylNZiNmaAfcBy+ffAO9/
	 hSvO2RgXnLXeBeGz8Rb9TbokOpracOVKmUFaL60i4yA+NJfFko0V/wODv5s5FyOh7KsZR
	 VJlrSasUf13DgFwl/MCncJxDM3w6T7SUdBv9xmVajRSUsYMEAWtPaJw53bl2rPW5+lmW0
	 PiJMjE4LCKtRYMuyF59bs2lCgi+51Tje1Fb1io6/oLgK69zUQD38j1wpP9lMgyVNfrSKw
	 Sxy83clKI0U7EcE/zkvgVi7KubBijUHWcROWbud4B7BSVKGLxYTI9Ltn8couRf+qcOw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796625296;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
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
	bh=bzBjC46TCYjBCAMOKf3R9T49m8E2aQ2DLgfT1bn4hCQ=;
	b=EWHfRVOPG77tW9XVsewc3yNJ2opsLDxFZ3fSrmU8why7zc0Vs4sj+ysV6xpwXSbOoUr5
	 3gUkF0gRT0pVy5uBOJShU4NTdxbgz7xM6gomRx5/Pqib1gsvzkTOU7UWSbsj75Wl+iMPb
	 xQWM9Rxw+7myc+L9mIR/HppcfNICVkd0b7+dmWJKUK+/zBoumzs4WCgJfQwHEyVrsUTg9
	 qag56fOLDuqMzpBf+dlXUhNwJVXeu8dGCsmntYwIdc2KceLNFxHhS9Rax9jxwEopQX92o
	 GUxWooTj8fB1VNmLmG20ZhBRWjKza71fBAQ2xGk+sY5akKoT+0ZmGAP0UycIe3NqtzQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=altera.com;
	spf=pass smtp.mailfrom=altera.com;
	dkim=pass header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b=vIW81ceL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.201.32
Received: from CY3PR05CU001.outbound.protection.outlook.com (mail-westcentralusazon11013032.outbound.protection.outlook.com [40.93.201.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63350606A31D;
	Mon,  7 Dec 2026 06:34:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63350606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=altera.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=altera.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=altera.com header.i=@altera.com header.a=rsa-sha256 header.s=selector2 header.b=vIW81ceL
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=f7oAey1I3OxbWn2Xyv+p+MFKSDkyi8keXtCNnPIb4+xBK1yYAkcZHv0BIdHZ4RCda9UYadJeCXpx3PJypAOxEJGT6tGE/fyi7FRdAfPL0MDrXtFnFRHnFiHp1l/ze/ng1fZWJWBDHFNwHusO1plkw6mgsOhQCWmkAqWYdiT9Msfk3npP2I+xs+4+pVT6EUceoovPumO6vxR4xvaKhXqazSSYwJ+ExoMTH8S+Q82tlWUFvQMfSClOgouWTbtMSQWTCGUT41MYRsiofmWjoD/MYPQkiKDP2DwtNbXScTblrXVGF4gFUkg8wuQvUnh7ZX5MIMsHiMp6A5IqPM9/2Oy5JQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=bzBjC46TCYjBCAMOKf3R9T49m8E2aQ2DLgfT1bn4hCQ=;
 b=Nk0yZx+M6wpBVg6uY4QbwasKBclUgoDXu0s8mZOkm2m6qcVYzkobEW3HyLHvCf0vKYrBsEt2Gp7ZY7nrr7/5eVjRQrwRLTtYKNMgxCTb0UahWa00GMZJG9kfJ03g1Aon8CCK6sws6VfZAO1LAK6ksuLJ6RGqI5BpFOZW5YIbcnEhCddoLKqfJgbGHoUsF7VyDM/IW7fChrKGqRnK38w3ZzXNUSOEXDp6J+Vz6RjxWE5ws6Kqk2hYPbdsntcNC4Q1rCOnO+1SJCXPusZtgGq5SBQsfl3IByMManWbnFRb8BayUcELuorMZ5nfVyDhlTs8EJoQTUcVmwVxjGHo84NR5g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=altera.com; dmarc=pass action=none header.from=altera.com;
 dkim=pass header.d=altera.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=altera.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=bzBjC46TCYjBCAMOKf3R9T49m8E2aQ2DLgfT1bn4hCQ=;
 b=vIW81ceL881Gka6ZqDQDg2WTZvFYEwev0vGKNrkQnL90XlL8s1Z2k09UPAF+Ysb6jLuT2x5bg9hMPmTmotY92hFXcDCXUxbKvjG4LDt7UJHjJojuajdBeVvsXJgfzYNIs10nTWQHQeCHixOOWHbKZ7ReM8Mjfoj+vIvoec2oPpz29w6Ad6jj0iDLCxgsckx20SloOpmy+ZlMiYE2rKwPQT5BhD5nDJCKZA7qSU+egDFnX1+wTpbZM/P/YT/iC9nOArXxC8AEL85dTHEbsw8miHwlV49mwdTG+vlDve7XPP5b+6i3NtlBlS+5tej9poBgid7SXU+vMVolQXBW96Nz+w==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=altera.com;
Received: from SJ0PR03MB6581.namprd03.prod.outlook.com (2603:10b6:a03:393::12)
 by CH2PR03MB5271.namprd03.prod.outlook.com (2603:10b6:610:95::24) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 06:34:52 +0000
Received: from SJ0PR03MB6581.namprd03.prod.outlook.com
 ([fe80::e335:b86:cf59:8b80]) by SJ0PR03MB6581.namprd03.prod.outlook.com
 ([fe80::e335:b86:cf59:8b80%5]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 06:34:52 +0000
From: Adrian Ng Ho Yin <adrian.ho.yin.ng@altera.com>
To: linux-kernel@vger.kernel.org,
	dinguyen@kernel.org
Cc: adrian.ho.yin.ng@altera.com,
	stable@vger.kernel.org
Subject: [PATCH v2] firmware: stratix10-svc: bound FPGA buffer claim polling
Date: Mon,  7 Dec 2026 14:34:40 +0800
Message-ID: <20261207063440.2849794-1-adrian.ho.yin.ng@altera.com>
X-Mailer: git-send-email 2.49.GIT
In-Reply-To: <20261023075320.1881400-1-adrian.ho.yin.ng@altera.com>
References: <20261023075320.1881400-1-adrian.ho.yin.ng@altera.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SI1PR02CA0017.apcprd02.prod.outlook.com
 (2603:1096:4:1f4::10) To SJ0PR03MB6581.namprd03.prod.outlook.com
 (2603:10b6:a03:393::12)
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
X-MS-TrafficTypeDiagnostic: SJ0PR03MB6581:EE_|CH2PR03MB5271:EE_
X-MS-Office365-Filtering-Correlation-Id: 71077180-dbc5-462e-64d4-08df542c32f5
X-MS-Exchange-AtpMessageProperties: SA
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|366016|23010399003|376014|22082099003|55112099003|18002099003|56012099006|261026121527099003|261026140227099003|261028144727099003|261022075727099003|261022105027099003|261021123027099003|261021121427099003|261102123227099003|10067099003|261009223027099003|11063799006|5023799004|6133799003;
X-Microsoft-Antispam-Message-Info:
	rdU1plZAd4lPFBlhPJ8W0/FzjdF05S/uq/HQSXHxaScd3NuPdd2+t0cW9yYpb2mMmY6WZ9wOib7XD2vn6thzur9SvdVQgoCBYl3p7aAmT77poQO/PsJlGZnKIUWN5Qy7tTbdlJCKEwdLByUu2iJg03ISwhMcaGe2lHRiTHVp0vVHviJo8D9j9TgQ6oo2MfEzNfuDyouDdZSfthqv6gEq1M6y6bvknhPKeE7V8uZFuCl9LiOQL/79/y/DqYHlPDY3Zi4qBfYlOxH3PvNkNomg/4hcP4V6g4KbExKXFstonFbaRIPH1PvJ4R1xN6K2ZLDnX+ChUuGc81/d8he47Ba2CS4tq6gir5nCngKJDq8IMByWEzUl4AT+zcIZKkOQaUoIv74HXgxR8oZrm/tzpTuYACAFXRdmqSOwwczieKZFZs92mb09uFX0ayuhO0YZGp6cuFFqK5h5vQNAjZIk75SjXwJ7+b8SpcDZ6KoJnMiS+WJ0fzzwfaQSz4bvbi1zOqBwuLGgnbhgqFuUtUCzAxoWpOOZiEuDRg9fyqpLvxK8L0wK4CrDDD+AU6QnTRkqn0T444O47iAdOdMh223sUFp0EuLBsITRcWEO4LIbTj9Fo2TrbXPFLzbro2ZBkxKpYYZNodrPdTH3upoeinZRQ7LrmcyKfoMdNF3c7dxu4OYebO0=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SJ0PR03MB6581.namprd03.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(22082099003)(55112099003)(18002099003)(56012099006)(261026121527099003)(261026140227099003)(261028144727099003)(261022075727099003)(261022105027099003)(261021123027099003)(261021121427099003)(261102123227099003)(10067099003)(261009223027099003)(11063799006)(5023799004)(6133799003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?h7Pc7A0tHc+ZHoSL9wD/WpQf9DTYYl8ezKBXQCR06bAlxwDe4esEz5Gpe308?=
 =?us-ascii?Q?IVYLVHacG0CAGvqGtUoTDwkL/E5Extz4R5T+ZVXCrUQuychM6aKyXAZVXBkz?=
 =?us-ascii?Q?4GygkNcrH9XaPp08kpqbTMbNeuDtH/q+a0TZlO3fylWP7bSGUHEzkBuRO51x?=
 =?us-ascii?Q?d6yCEpIKu8TzSBUnrQTyuynHJMJe+A9nY6falghGyGpMiuEdy9trbhsNK8C2?=
 =?us-ascii?Q?8GFhFaZ3lcgDE2DDxXfeR60CwxcHEcDWzmuY0rrWIOX2wKRoxr8WPvCXvhdm?=
 =?us-ascii?Q?TKcWnOHS1EwPBzElaRylDZSW5FEJreI+rTuoeMcuMOeR/9p3T6HxJPiSz7I1?=
 =?us-ascii?Q?CEcnH38BjoDTpF5nbtMFbctDkZxcYp4jhczYT4mDpP0vP5K/BHlOc9gDAa9N?=
 =?us-ascii?Q?bOo42Wy51CBpi4HBLhPYUtvGcXfw8pg9X/7rxzIpWCfYINGTP9+3+jSKeWOW?=
 =?us-ascii?Q?K3wXYn9/JLnoYlHosWjfMVmV+OPGt2CuXpQNDKqthk34Uu/Fk7YcER4ts5w0?=
 =?us-ascii?Q?kCc340GWIIM6fAq7hcLYdPkxMCgv9GhPNwnozX7LEoBWhdhuW5v+s91N8qRa?=
 =?us-ascii?Q?/ztESa4dWJTDAadMhylqse3aeAqxg/UUDX2fTVmSR3CqCR2Uuz5++NKS4BhQ?=
 =?us-ascii?Q?ICA8IK3coYJJzgKk5d5Q1YKKTjMM9FZYYW4wkI0EJ/bXEbkYe1WgUrUUenUp?=
 =?us-ascii?Q?BFHB8JGECJrTckYzDJav1eSpeePbYxDjCD2juyK/iArdfWL8AXwlY0IaYyxr?=
 =?us-ascii?Q?tYooyL+ce9tHO4Sq0pxxVAsEm+imQqUl/JTyz8qwONXSkb3aMRR5mW3Q8q58?=
 =?us-ascii?Q?iLwL4MnC43ZlaPNLXSkz/K3ivyXhVfSEbkhMiaVc3mFj/1Hc5Bkx7Ejr7Twr?=
 =?us-ascii?Q?Qgb79kkQKfOgBkml5Q/WpCfRLgDB1A8NeaWzbMZ3pXAsAsv0oq4mBcwizqdd?=
 =?us-ascii?Q?0L95qAPN0Y3ACOxyv+IJJTdijC84/qw5ESADNnDZUUMwMFwFDk3v4GVqMshz?=
 =?us-ascii?Q?TDRdAHO8KDNrv+cl4GjLhKONxYipLPeUhBs87YD90CBpHWI/SmPcXnxlVXf1?=
 =?us-ascii?Q?B5pcawlz5qznOt4WQbb+qxOUQiaRoMxDtm3b3GLcBHH+oq4+WzU8bxtl0cPQ?=
 =?us-ascii?Q?3A4Vb/GLFHCLO9kFmQuMs3VykCVEr1CK8xgaESWmDD/DWDcClVIaGcEJ6F44?=
 =?us-ascii?Q?Dr+AD5AjvnoO2QoyWbhfDWVdHKuP9NvhLgPe4fTEU1K3gPlGmH0OHA/xckbg?=
 =?us-ascii?Q?+GqjzpIjHOl8yadFwQ1nG4BXZR0L+xbolS6eaI5WwMoBBrxo5FtW80bGmvsi?=
 =?us-ascii?Q?/NeFICxx9rU8l6n00ZWvgR8o1OeOxuOKPwROu2q/DrTMtYfbjWR/eZjA6gF7?=
 =?us-ascii?Q?9lhAwXhQdaBDQn+gPuyTESshrIUtInIYW0umfi8vxYR5JDyoP8CMI6aaWeSX?=
 =?us-ascii?Q?/e/xxbh2CNIDm82O9fH+gOiwWB7FTCQ8M3QfU2xKihMgn2+mFKNb/jE40JYH?=
 =?us-ascii?Q?ReEb1Y8vPXdH1GFnydguuGHSUrr4C4qht6FwFtmzwxfhWxge+ZH4MVJUdsKH?=
 =?us-ascii?Q?pI9IcaNguCGUgAo/NiyKpkE9aaKlbMoetfeoQM3iB3ZdPW8hboidHWYqYGg2?=
 =?us-ascii?Q?tBFe1gLEI5yiP6vPzTIr7g0DFvMu1VlbVvIoJXSBLIC2T3Au64EphpP/Q6FC?=
 =?us-ascii?Q?3s1jIRi/+/hyYWEz5ObbymwMdMHiw0qHtAkiOTMbuaxL7QWvd6GsFGrMgIqQ?=
 =?us-ascii?Q?mn8i/8axNZs3Rf0IWIAOQAHWgdAxW5I=3D?=
X-OriginatorOrg: altera.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 71077180-dbc5-462e-64d4-08df542c32f5
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR03MB6581.namprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 06:34:52.2285
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: fbd72e03-d4a5-4110-adce-614d51f2077a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: LgEAWKxOdITq40NUq3tt3D+kEffUmowyXl9GLsOTWt7Rydmlf27QmaW+zQHwNF11jizQRfKXkr1NOVOmbR/hQjXrB25TIteVaeUK2/p+s1k=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH2PR03MB5271

svc_thread_cmd_data_claim() polls INTEL_SIP_SMC_FPGA_CONFIG_COMPLETED_WRITE
for as long as the secure world returns OK or BUSY. The secure world
returns BUSY whenever submitted buffers are still outstanding and no
completion has arrived from the SDM. When the SDM stops processing a
corrupted bitstream, those completions never arrive, so the service
thread spins on the SMC forever without sleeping or checking
kthread_should_stop().

The FPGA manager then times out waiting for its buffers and calls
stratix10_svc_done(), whose kthread_stop() never returns. The overlay
apply that started the configuration blocks with the device tree
mutex held, and other tasks that need it hang behind it.

FPGA_CONFIG_DATA_CLAIM_TIMEOUT_MS was meant to bound the claim, but it
only took effect for statuses other than OK and BUSY, where it served as
a two second sleep on a completion that is never signalled before
returning without informing the client.

Fail the claim with SVC_STATUS_ERROR when no buffer has been returned
for FPGA_CONFIG_DATA_CLAIM_TIMEOUT_MS or when the secure world returns
any status other than OK or BUSY, and sleep between BUSY polls instead
of spinning. Stop polling without a callback when the thread is asked to
stop: the client has already given up on the request, and a late
callback would leave stale status for its next one. Drop the now unused
complete_status completion.

Fixes: 7ca5ce896524 ("firmware: add Intel Stratix10 service layer driver")
Cc: stable@vger.kernel.org
Signed-off-by: Adrian Ng Ho Yin <adrian.ho.yin.ng@altera.com>
---
 drivers/firmware/stratix10-svc.c | 57 +++++++++++++++++++++-----------
 1 file changed, 37 insertions(+), 20 deletions(-)

diff --git a/drivers/firmware/stratix10-svc.c b/drivers/firmware/stratix10-svc.c
index 88391ea161ed..2079f938f0b9 100644
--- a/drivers/firmware/stratix10-svc.c
+++ b/drivers/firmware/stratix10-svc.c
@@ -39,9 +39,9 @@
  *
  * SVC_NUM_CHANNEL - number of channel supported by service layer driver
  *
- * FPGA_CONFIG_DATA_CLAIM_TIMEOUT_MS - claim back the submitted buffer(s)
- * from the secure world for FPGA manager to reuse, or to free the buffer(s)
- * when all bit-stream data had be send.
+ * FPGA_CONFIG_DATA_CLAIM_TIMEOUT_MS - maximum time without a returned buffer
+ * while claiming back the submitted buffer(s) from the secure world, after
+ * which the claim is failed with SVC_STATUS_ERROR.
  *
  * FPGA_CONFIG_STATUS_TIMEOUT_SEC - overall poll budget for FPGA
  * configuration / service completion status. Service layer returns
@@ -346,7 +346,6 @@ struct stratix10_svc_chan {
  * @num_active_client: number of active service client
  * @node: list management
  * @genpool: memory pool pointing to the memory region
- * @complete_status: state for completion
  * @invoke_fn: function to issue secure monitor call or hypervisor call
  * @svc: manages the list of client svc drivers
  * @sdm_lock: only allows a single command single response to SDM
@@ -372,7 +371,6 @@ struct stratix10_svc_controller {
 	int num_active_client;
 	struct list_head node;
 	struct gen_pool *genpool;
-	struct completion complete_status;
 	svc_invoke_fn *invoke_fn;
 	struct stratix10_svc *svc;
 	struct mutex sdm_lock;
@@ -422,16 +420,22 @@ static void *svc_pa_to_va(unsigned long addr)
  *
  * Claim back the submitted buffers from the secure world and pass buffer
  * back to service client (FPGA manager, etc) for reuse.
+ *
+ * The secure world reports BUSY for as long as submitted buffers are
+ * outstanding, including after the SDM has stopped processing a bad
+ * bitstream. Give up when no buffer has been returned for
+ * FPGA_CONFIG_DATA_CLAIM_TIMEOUT_MS, or on any other status, and report
+ * SVC_STATUS_ERROR so that the client does not wait for buffers that will
+ * never come back. Stop polling without a report if the thread is asked to
+ * stop.
  */
 static void svc_thread_cmd_data_claim(struct stratix10_svc_controller *ctrl,
 				      struct stratix10_svc_data *p_data,
 				      struct stratix10_svc_cb_data *cb_data)
 {
+	unsigned long timeout = msecs_to_jiffies(FPGA_CONFIG_DATA_CLAIM_TIMEOUT_MS);
+	unsigned long deadline = jiffies + timeout;
 	struct arm_smccc_res res;
-	unsigned long timeout;
-
-	reinit_completion(&ctrl->complete_status);
-	timeout = msecs_to_jiffies(FPGA_CONFIG_DATA_CLAIM_TIMEOUT_MS);
 
 	pr_debug("%s: claim back the submitted buffer\n", __func__);
 	do {
@@ -439,10 +443,8 @@ static void svc_thread_cmd_data_claim(struct stratix10_svc_controller *ctrl,
 				0, 0, 0, 0, 0, 0, 0, &res);
 
 		if (res.a0 == INTEL_SIP_SMC_STATUS_OK) {
-			if (!res.a1) {
-				complete(&ctrl->complete_status);
-				break;
-			}
+			if (!res.a1)
+				return;
 			cb_data->status = BIT(SVC_STATUS_BUFFER_DONE);
 			/*
 			 * The firmware COMPLETED_WRITE response returns the
@@ -457,13 +459,29 @@ static void svc_thread_cmd_data_claim(struct stratix10_svc_controller *ctrl,
 					  svc_pa_to_va(res.a3 + ctrl->dma_addr_offset) : NULL;
 			p_data->chan->scl->receive_cb(p_data->chan->scl,
 						      cb_data);
-		} else {
-			pr_debug("%s: secure world busy, polling again\n",
-				 __func__);
+			deadline = jiffies + timeout;
+			continue;
 		}
-	} while (res.a0 == INTEL_SIP_SMC_STATUS_OK ||
-		 res.a0 == INTEL_SIP_SMC_STATUS_BUSY ||
-		 wait_for_completion_timeout(&ctrl->complete_status, timeout));
+
+		if (res.a0 != INTEL_SIP_SMC_STATUS_BUSY)
+			break;
+
+		usleep_range(1000, 2000);
+	} while (time_before(jiffies, deadline) && !kthread_should_stop());
+
+	/*
+	 * The client stops this thread only after it has given up on the
+	 * request, so a callback now would leave stale status behind.
+	 */
+	if (kthread_should_stop())
+		return;
+
+	pr_err("%s: buffer claim failed, status 0x%lx\n", __func__, res.a0);
+	cb_data->status = BIT(SVC_STATUS_ERROR);
+	cb_data->kaddr1 = NULL;
+	cb_data->kaddr2 = NULL;
+	cb_data->kaddr3 = NULL;
+	p_data->chan->scl->receive_cb(p_data->chan->scl, cb_data);
 }
 
 /**
@@ -2429,7 +2447,6 @@ static int stratix10_svc_drv_probe(struct platform_device *pdev)
 	controller->use_dma_mem = use_dma_mem;
 	controller->dma_addr_offset = use_dma_mem ? SVC_SDM_DMA_ADDR_OFFSET : 0;
 	INIT_LIST_HEAD(&controller->node);
-	init_completion(&controller->complete_status);
 
 	if (use_dma_mem) {
 		ret = devm_add_action_or_reset(dev, svc_data_mem_cleanup, controller);
-- 
2.49.GIT

