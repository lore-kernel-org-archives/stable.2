Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.36
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797334227;
	b=1glpzrOobq+KiEHhlmtKiwBPnbaRJM/AEfIGFfjBdIcObxFikUnDdojY1okj9FwJOzvW
	 tU5DVaM7MpeLYq+NtmsysygJA4HA5n088veQ6rtxwJB1XiaEkpXse/uZhJ4j4j1jiMNHU
	 +tllqBXqvObyQ5s3EJPnsuw4gG/dOYL8/z8/XhLmQd2rku2BExJnZDfAXdPtf38B/hyZ3
	 6GdcN1iO1kMDqR/A8P4MRwOjBQMhKk4t08xV/sQJF9P+N/WCLJADiCEJwRUtT3yPVRsiH
	 aCxno+kq1IVmEPjLwiTYLYfqDylzZd+l1OwjuuZ34aASy3XdL/b/pFh5ocj/IVNocEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797334227;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Subject:In-Reply-To:
	 References:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=CWbMSU3f1tQhY549uIGeiFsaw0x/XqQcKC1sqkjCRAE=;
	b=ULweV/X5Na/MFQ/qvuuiZRo8k/JVb7EGamq21pLxbmocUO6dHI+nc7EZ1Uzn2c4DuVcm
	 RQ9M5hzf0DAU8B9pV/eOL+Nz8MUy41gITTZBs+91IY4W9nKfT/DwZD4XhRujtiZFiM0Fx
	 BfZgYPgHYKAku249jgp89MPA1648AUYeSAVejWF+FFd4awZ+vhzBCo6pjhTX4CxhnRRt3
	 RXFOyStmeW3fBoCaQpFbClHI5hKcOriOx4OrFKjdL061ML6RVD/K12PoxH+73+3HDj4Nq
	 zDiMRLAvrJDvU2HW/DeQgWglcDVbzavMODzeqkl3OGFAU2/2IL0/g5h2nxNbBLBcPWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="R/HP2QWb";
	arc=none smtp.remote-ip=91.218.175.36
Received: from mta0.migadu.com (out-36.mta0.migadu.com [91.218.175.36])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00DE5606A32F
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 11:30:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00DE5606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=R/HP2QWb
X-Envelope-To: stable@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=N478W5W1ZK0uecFlR3pIODFfcdmuNAQ0s/16S+3Iaqc=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797334225; v=1; x=1797939025;
 b=R/HP2QWbP7LuFzwsHDzPu+HIitmPRVCl5OjdcWnhhke7fHrE5Q+hkXRabdFFTk8wamsQ/WO3
 LyGeb06921WOdrVKdqavLguCWMdll7alMDWtkmvTrN0Yli+D4RarxasA/rbF1bXMT3JVfq3fvNL
 hiWPH8G71xmJhvNUh+Q0n8b8=
X-Envelope-To: stable@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 01f0afb2b3acaaa1;
	Tue, 15 Dec 2026 11:30:24 +0000
X-Mizu-Trace-ID: 01f0afb2b3acaaa1
X-Migadu-Flow: FLOW_OUT
Date: Tue, 15 Dec 2026 11:30:20 +0000
From: Bradley Morgan <bradley.morgan@linux.dev>
To: Andrew Morton <akpm@linux-foundation.org>, mm-commits@vger.kernel.org,
 yaozhenguo1@gmail.com, yaoma@linux.alibaba.com, tglx@kernel.org,
 stable@vger.kernel.org, pmladek@suse.com, mrungta@google.com,
 liusong@linux.alibaba.com, dianders@chromium.org, thnkslprpt@gmail.com,
 akpm@linux-foundation.org
Subject: =?US-ASCII?Q?Re=3A_=5Bmerged_mm-nonmm-stable=5D_w?=
 =?US-ASCII?Q?atchdog-softlockup-fix-cpu-util?=
 =?US-ASCII?Q?ization-across-counter-wraparo?=
 =?US-ASCII?Q?und=2Epatch_removed_from_-mm_tree?=
In-Reply-To: <20261215054710.55F7D1F00936@smtp.kernel.org>
References: <20261206044337.93661-1-thnkslprpt@gmail.com> <20261215054710.55F7D1F00936@smtp.kernel.org>
Message-ID: <1218B564-E821-4878-9A23-AAC25620AD41@linux.dev>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: 8bit

On 15 December 2026 05:47:09 GMT, Andrew Morton <akpm@linux-foundation.org>
wrote:
>
>The quilt patch titled
>     Subject: watchdog/softlockup: fix CPU utilization across counter wraparound
>has been removed from the -mm tree.  Its filename was
>     watchdog-softlockup-fix-cpu-utilization-across-counter-wraparound.patch
>
>This patch was dropped because it was merged into the mm-nonmm-stable
>branch
>of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm
>
>------------------------------------------------------
>From: Avi Weiss <thnkslprpt@gmail.com>
>Subject: watchdog/softlockup: fix CPU utilization across counter wraparound
>Date: Sun,  6 Dec 2026 06:43:37 +0200
>
>update_cpustat() keeps the low 16 bits of each quantized CPU time counter.
>Subtracting two u16 values promotes them to int, so a counter that wraps
>gives a negative delta.
>
>For the sample that spans the wraparound, the softlockup report can show
>100% utilization instead of 58%, for example when the counter advances
>from 65500 to 100 over the default four-second sample period.
>
>Store the difference in a u16 to recover the modular delta before scaling
>it.  Keep the percentage in an unsigned int until after applying the 100%
>cap.
>
>Link: https://patch.msgid.link/20261206044337.93661-1-thnkslprpt@gmail.com
>Fixes: d7037381d002 ("watchdog/softlockup: Low-overhead detection of interrupt storm")
>Signed-off-by: Avi Weiss <thnkslprpt@gmail.com>

I r-bED this!!! :(

>Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
>Cc: Petr Mladek <pmladek@suse.com>
>Cc: Douglas Anderson <dianders@chromium.org>
>Cc: Thomas Gleixner <tglx@kernel.org>
>Cc: Bitao Hu <yaoma@linux.alibaba.com>
>Cc: ZhenguoYao <yaozhenguo1@gmail.com>
>Cc: Mayank Rungta <mrungta@google.com>
>Cc: Bradley Morgan <bradley.morgan@linux.dev>
>Cc: <liusong@linux.alibaba.com>
>Cc: <stable@vger.kernel.org> # v6.18+
>
> kernel/watchdog.c |    8 +++++---
> 1 file changed, 5 insertions(+), 3 deletions(-)
>
>--- a/kernel/watchdog.c~watchdog-softlockup-fix-cpu-utilization-across-counter-wraparound
>+++ a/kernel/watchdog.c
>@@ -489,8 +489,8 @@ static u16 get_16bit_precision(u64 data_
> static void update_cpustat(void)
> {
> 	int i;
>-	u8 util;
>-	u16 old_stat, new_stat;
>+	unsigned int util;
>+	u16 old_stat, new_stat, delta;
> 	struct kernel_cpustat kcpustat;
> 	u64 *cpustat = kcpustat.cpustat;
> 	u8 tail = __this_cpu_read(cpustat_tail);
>@@ -501,7 +501,9 @@ static void update_cpustat(void)
> 	for (i = 0; i < NUM_STATS_PER_GROUP; i++) {
> 		old_stat = __this_cpu_read(cpustat_old[i]);
> 		new_stat = get_16bit_precision(cpustat[tracked_stats[i]]);
>-		util = DIV_ROUND_UP(100 * (new_stat - old_stat), sample_period_16);
>+		/* Take the delta modulo 2^16 before scaling it. */
>+		delta = new_stat - old_stat;
>+		util = DIV_ROUND_UP(100U * delta, sample_period_16);
> 		/*
> 		 * Since we use 16-bit precision, the raw data will undergo
> 		 * integer division, which may sometimes result in data loss,
>_
>
>Patches currently in -mm which might be from thnkslprpt@gmail.com are
>
>
>

--- Thanks!
