Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796717620;
	b=ZUidAg59CSbN9IF4zwRNYolMdqBlZh44XW3Vf9/eASujALWs+Knw9XXsK6Hb4AsdZhLc
	 TS+2ZhAjh6v6NIM042yHB2yulQs5KzGr7EekYhehqFHz+Cc/HkbEv2zcUpxwRnifCyXsf
	 xju9ZnceocDxq9iMX22It5eA/ISTO5rrumWfHOJc9RkFhCsuQnVfRkKgvjNOF26qbCeua
	 NkVXAVNf3SpDFIjKvI2QssYrYPf0uGMjtiNYm4mXWT2kQb92UbyZsDIwDP/BjBrrnDbU5
	 qT6zFISvoxpUa53DupULdZTuHACxZLw1NaA00BdvmR0ZE48oGb/tksiUiCwBSWuOkag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796717620;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JhuEN4le1YIwj6reaRmPl7RkkiK5jmrRWaHXTXxaGTI=;
	b=pd9gCowSpt/+d8P/YXJ9asZexuZbwV+lAkHFn4tNHiu9F6kW9b2lbybdIJCwUyz/b0Nu
	 k+N9Opq2B70NR/8lC+Y7RAFrqx9FEfxxPcukPu351N+Nx+ay0vX/OVcojOv/S/OvX6GCb
	 NeaVPR286f/teQ1SL0Ac8Rrzvhhl0U5ouMZ2XS5bAwkglxlKD7MmHpwY6ysi3XhWGrWOO
	 f+//qypZBl1psiKC02JDy4JS4uBvGhqbN6mwKrD0B6MKnvkMIUpaA4iy9FHul2Z5nyuwH
	 OpT0q0s2fmrNd5tmlR6FVEzHmsYxjx9eCaCqBRMqfWib12mNEb3jjs/EJHKf2fNRmjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V0DZxV+6;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50E3D606A31D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 08:13:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50E3D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V0DZxV+6
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38190551625so5733723eec.1
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 00:13:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796717619; x=1797322419; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=JhuEN4le1YIwj6reaRmPl7RkkiK5jmrRWaHXTXxaGTI=;
        b=V0DZxV+6csH18bgOWZCDfgH2mbp9a+1V3DYWmYjOeDEf521HeYOvuMmRvS/zDbWvG6
         Yo1kkBdVJY9YUAzdvCxo1UuUmCUnQDpL7jDoBF3aFWiLw4dBOY/3QK/64cY12kvmZkGB
         t+Tsv9FnF0c5vkNYX5EB97HbNdQ/dLQsi+L5uKHIDdKtXvnonpXpNDfyG/5bQIe8iTr4
         mfkjDd11mM139iUuxklf/JYRwe8zpkyoBoU2I0x6aMTy+YEN2/A9fqvKqJZcgkRTpis9
         TxbLmCG3rb6E8hJXg/PQ1RFWuW/qjbeI+Oix9gwAAqjYoHu3T5cFikiNeMnumJJZNlmn
         tEPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796717619; x=1797322419;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JhuEN4le1YIwj6reaRmPl7RkkiK5jmrRWaHXTXxaGTI=;
        b=FD0cBbbnoOlgxKRFUIAcmjjDPvc4XVMGypb0GK8waW9j+garYSQu1YbK3jM1x3ARqa
         LfAU/kyHaUfeG88PxhXy3iaqy/TnTSx6QIvJfFQOs75ZeIpPqyVWuOXt5dvVdKECSQHz
         +24mLzBxmR09lD/cWxvvVbk6pQjqWLLjUhmsx4QNyrL5J8ATGMDb1dwOGqYQMHULSvVh
         TovXm04eflhslqPemPzKebxd/3QIcyYTX5b1u9yuqmEjZEuLkrcHI6h6+rCp/ZMv18zV
         G7KWBCI82muNy6i6ihywFZ24RKEtLcKd+zy38+tQkipAGrYDguR0dSKmybciT8jK8OeB
         YKkQ==
X-Forwarded-Encrypted: i=1; AL+hErE2Csp0jZQWOYQsuy+zYJudZt7gssyPw4RuVCleUujroXa2vP/IEy2NFvqtAMMEycOA4B25va0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFi6kIuXqlfwv820ghvqwwfVg/klLrRgsARt9WTn3Z8yuT118as
	wy3AJ+uRBvAvdGnPFJrSnXv1Om8lG++8D7gEOCXVaTIfS9DX99KKafaf
X-Gm-Gg: AZFdTZcq+jsNzqJqzypQ+T/zRK59N5NgW682xNgFG2QZ03kw7DPMNOICj/OoBXv6ADW
	DJS/qSO8qWH1lvgGwtqEo/8G2GSE1g6ky6PwlED7Raag4wW2C69u5Q6guieoomYJq95czI7e152
	a+mkQYJ/mgHplqatKSLenBsfmbwQh2FXkczmBSK9/lldUWANs0nenCwm957TXzkfqtX8pGdVEXt
	BjYaDvjDX/MEgMNoHsVKo9LaDLaYM7hGRbMwderJClpGN6ngWzknRuK89Rmr8CmIXtrK8ixLiYX
	S/yqWyK0vlnzTwghu6fHmA583wuGqeG5vj4g/swHGZbOPdUd6jekvn5e6GZAyyl2AJgDkUQkitn
	XIUOS6b2Zg0Ljkt8U7W0KyWnql47kibQ60Sef2LvTANoZnwIhvFBQ3IxJtTEn681UKPOB0V7r6J
	v9Dqroh33I+Dp047nTcBsEeHEjtdqB0wo/sCfSZ+nFarvuExeb9w0+55K/btQ6abcvpBH/pHf6M
	KbYxA1IRsdzaKJYiFYpvyYYoKhU1qe3P3joJ67eeIDhdBRYIYJOJ2KRwerF1Ef40l46T9mcVySV
	yAzOZShroaDLbnDpDpniHU16poqNCeW2rO1NOlmv3OH/BnQzK3hFa+1SJz67Q5C5HE870XQZ4H/
	BbdihqHZ2xYwHmO0sFVHTmEY=
X-Received: by 2002:a05:7301:5157:b0:386:1e2e:ce0a with SMTP id 5a478bee46e88-387521cab7fmr11677509eec.27.1796717619087;
        Tue, 08 Dec 2026 00:13:39 -0800 (PST)
Received: from Terra.tail0ac356.ts.net ([198.176.50.208])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bdedbsm49535037eec.12.2026.12.08.00.13.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 00:13:38 -0800 (PST)
From: Weiming Shi <bestswngs@gmail.com>
To: Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>
Cc: linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Xiang Mei <xmei5@asu.edu>,
	Weiming Shi <bestswngs@gmail.com>,
	stable@vger.kernel.org,
	co+6bf73c6ff8ad908c@bugs.sh
Subject: [PATCH] perf/core: Snapshot cgroup pmu_ctx set across perf_cgroup_switch()
Date: Tue,  8 Dec 2026 00:11:52 -0800
Message-ID: <20261208081151.347658-2-bestswngs@gmail.com>
X-Mailer: git-send-email 2.56.1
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

perf_cgroup_switch() brackets ctx_sched_out() and ctx_sched_in() with
perf_ctx_disable() and perf_ctx_enable() using EVENT_CGROUP, where
perf_skip_pmu_ctx() skips any pmu_ctx with !pmu_ctx->nr_cgroups. Inside
that bracket, perf_cgroup_event_disable() can drop pmu_ctx->nr_cgroups
to 0 via event_sched_out() consuming event->pending_disable or
merge_sched_in() disabling an inactive pinned cgroup event. Subsequent
EVENT_CGROUP walks then skip that pmu_ctx, leaving scheduled-out
non-cgroup per-CPU events inactive and leaking pmu_disable_count. On
x86, a later active hardware event never gets hw.idx assigned by
x86_pmu_enable(), so x86_pmu_del() accesses hw.idx == -1:

  BUG: KASAN: wild-memory-access in x86_pmu_del (arch/x86/events/core.c:1818)
  Write of size 8 at addr 1fff88806c829440 by task cgroup_pmu_test/129
  Call Trace:
   x86_pmu_del (arch/x86/events/core.c:1818)
   event_sched_out (kernel/events/core.c:2503)
   group_sched_out (kernel/events/core.c:2536)
   __perf_event_disable.part.0 (kernel/events/core.c:2724)
   event_function (kernel/events/core.c:320)
   remote_function (kernel/events/core.c:96 kernel/events/core.c:76)
   ...
   event_function_call (kernel/events/core.c:157 kernel/events/core.c:348)
   perf_event_for_each_child (kernel/events/core.c:6529)
   _perf_ioctl (kernel/events/core.c:6751)
   perf_ioctl (kernel/events/core.c:6768)
   __x64_sys_ioctl (fs/ioctl.c:52 fs/ioctl.c:598 fs/ioctl.c:584)
   do_syscall_64 (arch/x86/entry/syscall_64.c:61 arch/x86/entry/syscall_64.c:89)
   entry_SYSCALL_64_after_hwframe (arch/x86/entry/entry_64.S:121)

Mark each disabled pmu_ctx in pmu_ctx->cgrp_switch during
perf_ctx_disable(), do not skip it in perf_skip_pmu_ctx(), and clear
cgrp_switch in perf_ctx_enable().

Fixes: f06cc667f799 ("perf: Optimize perf_cgroup_switch()")
Cc: stable@vger.kernel.org
Reported-by: <co+6bf73c6ff8ad908c@bugs.sh>
Signed-off-by: Weiming Shi <bestswngs@gmail.com>
---
 include/linux/perf_event.h |  1 +
 kernel/events/core.c       | 13 ++++++++++---
 2 files changed, 11 insertions(+), 3 deletions(-)

diff --git a/include/linux/perf_event.h b/include/linux/perf_event.h
index b52348eca6ef..c6a375f70154 100644
--- a/include/linux/perf_event.h
+++ b/include/linux/perf_event.h
@@ -972,6 +972,7 @@ struct perf_event_pmu_context {
 
 	/* Used to identify the per-cpu perf_event_pmu_context */
 	unsigned int			embedded : 1;
+	unsigned int			cgrp_switch : 1;
 
 	unsigned int			nr_events;
 	unsigned int			nr_cgroups;
diff --git a/kernel/events/core.c b/kernel/events/core.c
index 4ab3919ac78e..2c2b9ba7a0ba 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -810,7 +810,8 @@ do {									\
 static bool perf_skip_pmu_ctx(struct perf_event_pmu_context *pmu_ctx,
 			      enum event_type_t event_type)
 {
-	if ((event_type & EVENT_CGROUP) && !pmu_ctx->nr_cgroups)
+	if ((event_type & EVENT_CGROUP) &&
+	    !pmu_ctx->nr_cgroups && !pmu_ctx->cgrp_switch)
 		return true;
 	if ((event_type & EVENT_GUEST) &&
 	    !(pmu_ctx->pmu->capabilities & PERF_PMU_CAP_MEDIATED_VPMU))
@@ -831,8 +832,11 @@ static void perf_ctx_disable(struct perf_event_context *ctx,
 {
 	struct perf_event_pmu_context *pmu_ctx;
 
-	for_each_epc(pmu_ctx, ctx, NULL, event_type)
+	for_each_epc(pmu_ctx, ctx, NULL, event_type) {
+		if (event_type & EVENT_CGROUP)
+			pmu_ctx->cgrp_switch = 1;
 		perf_pmu_disable(pmu_ctx->pmu);
+	}
 }
 
 static void perf_ctx_enable(struct perf_event_context *ctx,
@@ -840,8 +844,11 @@ static void perf_ctx_enable(struct perf_event_context *ctx,
 {
 	struct perf_event_pmu_context *pmu_ctx;
 
-	for_each_epc(pmu_ctx, ctx, NULL, event_type)
+	for_each_epc(pmu_ctx, ctx, NULL, event_type) {
+		if (event_type & EVENT_CGROUP)
+			pmu_ctx->cgrp_switch = 0;
 		perf_pmu_enable(pmu_ctx->pmu);
+	}
 }
 
 static void ctx_sched_out(struct perf_event_context *ctx, struct pmu *pmu, enum event_type_t event_type);
-- 
2.56.1

