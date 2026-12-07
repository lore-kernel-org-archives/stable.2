Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796676139;
	b=aV59abSA6f6SO0/uA/KXMK++KOEfIvmn2zHBeIpAN5UNdworE4R7vR2wNV5l6J21chHm
	 KHTejSOqFAlpAdQEptZqBvVXeMf0rbCEO7Sin+yk53PPo3mYS+FFo7c2S8M7hISSzKDHv
	 I9MLobQ1NaEsiSSEXhe76sRLlmV+3yYDB2NHtaraz8PsqbgCq2gV7OX47WcmrASCFVZnU
	 +KSOvEdECCxAkqVKQ3eBHwiw4Ffpma3o8jrBAkIXL92HrqY793ZJjYetm9w+1/xybkmFT
	 k6hkbRVYkMAdX7mR9EG0A4Yi+FR0ryPsPF34IJ+ZF/tIEQTw2JKVNDb3yX9ItEQ7F+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796676139;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=eWc/so2Nb3trhnMRnGFtaTsJUie2it26j241qHPZBe4=;
	b=bPdyYGIOtFmuyPj7m+gxGPwIiNNKBhmaaf570WJfskwmxEULFCeCBUAdij2kzYkKx4In
	 JvYNcg3MlLixJpvdQ5n7GphQbQO6qHVYBKwAL5TU2SCW7h9QBp58xNj+Psma3ejrrfjyM
	 88AJ5umnAPZ1zHWRCM1+ATkP896nAEt2z9dmzrXeTdDdc9hASgZsV7P3XPgzcEg2O1NIX
	 4kLKDktOn6xz5Ui+nVXvUo1WSpoJUXYUy+S2O9MnqQzUbmR1cpO8YawwWJMWEf/Ggx4jj
	 +KC4TlVRQzbaPWh4KFwvoVDPN5Y+Zr/22NUYJ4nXhNI0220fd6mjoozgJnXHLB1mSJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VAeEXBeA;
	arc=none smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0383F606A695;
	Mon,  7 Dec 2026 20:42:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0383F606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VAeEXBeA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796676130; x=1828212130;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=eWc/so2Nb3trhnMRnGFtaTsJUie2it26j241qHPZBe4=;
  b=VAeEXBeA4lDgeF9KbTgarkGmd+Ntf1DebFqe3yt/KGKjus5Y/kQCU7r/
   NN+CAtEINh1n2hem5kDD7dlcHNQoYJP3mWlr8yItUj+B3qgck8xYvRyD8
   wUnSRXKQm9N3qe6y2v+mn4hjGNq4SLldXUnEdCKhxMZE0dPCk94/9SfK/
   e6bcr412SMZTJk/nIRKzhZnde+Ozq44DbBn8jNpq5KLCqcYM8lPs6aD/X
   c/IsgWrywQu5bl3oLsw5p0Dbq7qNyGK9g9iCwqCH5W2PQWkdcRXoOKsco
   GhJfWhJ7BKEyDx9JPo5jrcElzQPITMVLW8b1CYwdO95RBGBJ9Iw5seSOB
   w==;
X-CSE-ConnectionGUID: L83HAExbReegToGW0Gd8vQ==
X-CSE-MsgGUID: LerYPX7CTtKopObZrl7qzw==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5528837"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="5528837"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 12:42:09 -0800
X-CSE-ConnectionGUID: jNCCUCfjR6uquONKVXO3ug==
X-CSE-MsgGUID: uezROSthS0CgaHwkP2VV9Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="16444539"
Received: from b04f130c83f2.jf.intel.com ([10.165.154.98])
  by fmviesa012.fm.intel.com with ESMTP; 07 Dec 2026 12:42:09 -0800
From: Tim Chen <tim.c.chen@linux.intel.com>
To: Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Jonathan Corbet <corbet@lwn.net>
Cc: Tim Chen <tim.c.chen@linux.intel.com>,
	Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ben Segall <bsegall@google.com>,
	Mel Gorman <mgorman@suse.de>,
	Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	Chen Yu <yu.c.chen@intel.com>,
	Jemmy Wong <jemmywong512@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 2/2] sched/cache: Fix decision matrix comment above can_migrate_llc()
Date: Mon,  7 Dec 2026 12:47:00 -0800
Message-Id: <13ac1c68e6772cd6d1805a0f9722a3f1edbe0980.1796676117.git.tim.c.chen@linux.intel.com>
X-Mailer: git-send-email 2.32.0
In-Reply-To: <cover.1796676117.git.tim.c.chen@linux.intel.com>
References: <cover.1796676117.git.tim.c.chen@linux.intel.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The example tables in the comment did not match what the function
computes with the default thresholds. The imbalance test is a ratio,
so 50% is noticeably busier than 40% (25% above), and several cells
were wrong: 40%->60% toward the preferred LLC is forbidden, 50%->30%
out of the preferred LLC is allowed, and 60%->40% out is allowed.

Use 45% instead of 40% so the tables also illustrate the imb_pct
hysteresis, and recompute every cell from the code.

Fixes: 23b2b5ccc45ce ("sched/cache: Introduce helper functions to enforce LLC migration policy")
Cc: stable@vger.kernel.org # v7.2.y v7.3.y
Co-developed-by: Chen Yu <yu.c.chen@intel.com>
Signed-off-by: Chen Yu <yu.c.chen@intel.com>
Signed-off-by: Tim Chen <tim.c.chen@linux.intel.com>
---
 kernel/sched/fair.c | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
index 8a55571b9719..b1d911fd9b89 100644
--- a/kernel/sched/fair.c
+++ b/kernel/sched/fair.c
@@ -10838,20 +10838,20 @@ static __maybe_unused bool get_llc_stats(int cpu, unsigned long *util,
  * 1. moving towards the preferred LLC, dst is the preferred
  *    LLC, src is not.
  *
- * src \ dst      30%  40%  50%  60%
- * 30%            Y    Y    Y    N
- * 40%            Y    Y    Y    Y
+ * src \ dst      30%  45%  50%  60%
+ * 30%            Y    Y    N    N
+ * 45%            Y    Y    Y    N
  * 50%            Y    Y    G    G
  * 60%            Y    Y    G    G
  *
  * 2. moving out of the preferred LLC, src is the preferred
  *    LLC, dst is not:
  *
- * src \ dst      30%  40%  50%  60%
+ * src \ dst      30%  45%  50%  60%
  * 30%            N    N    N    N
- * 40%            N    N    N    N
- * 50%            N    N    G    G
- * 60%            Y    N    G    G
+ * 45%            N    N    N    N
+ * 50%            Y    N    G    G
+ * 60%            Y    Y    G    G
  *
  * src :      src_util
  * dst :      dst_util
-- 
2.32.0

