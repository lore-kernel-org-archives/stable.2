Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796283456;
	b=tY20K6SOx2na633Q2ozOm8n2YJJQ/kKgRwML0DBx/9dgX1R7Clggjf4C2bUkL49bQ0g5
	 6GnUn2Av7YETaVb2TQQdN9Dtql+2U+77eJRW0GU2I2ct252ZN177XbmDH9wIzNN42QTuv
	 BD1R0JyNlbmueZGRyLARrpgtMTGV59/VTnlK+yz6Fw0sMjPGkKbgXkf+2g6RGynp7r/OS
	 Q2nilFvgNYwrVlo+fGHUjVtbL2iBTivV+1nJzJCqfk0kGXxOZIXb5A24rWj55RLzg+Gly
	 lcho9SbuE3vfijmIgNRyrzjfYAcwxR0R5xh/jFe//omWA6v5pJSDo0oe18hjlwhJsEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796283456;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wEZZcD+NtOpVfHc5TNKdJNdeVXGST2OsziRzfURlL8Q=;
	b=sXWVr0NU5a1yVExIdfZxSoSxypLjCoXk8r8uCl6hqyb2GVBhZ2u16A8CLi8DnIGMPeop
	 zgBvbY0iX9chYKtaBV0wPbSpeLbxLcgrQoM5u/EghO/SwTXqklJi8zNuQWA+2VJmsCkeI
	 m6yjDVGA6HQKcnTJjOZUrPyRhK449wb/UUlM8+xHCAwHsQY7HWHWUj6N2DubIIoduPWJU
	 cf6XcW3tSu6422oCdlWFEHs+JtE6lOJyQKD7iKIYz4Qi/jYyIPc4WsWrULime39MvF2RM
	 oxxgJQt+ZMxZ5/ewE48wg9GY4gk6EzWx49nn4hRZ32AV6VT6pvBfeqyFbThYe8i4sSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CQ+R6337;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2791606A322
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 07:37:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2791606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CQ+R6337
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b564fe29cfso2754631a91.3
        for <stable@vger.kernel.org>; Wed, 02 Dec 2026 23:37:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796283455; x=1796888255; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=wEZZcD+NtOpVfHc5TNKdJNdeVXGST2OsziRzfURlL8Q=;
        b=CQ+R6337MjBfssCYZvOgIiUC9jizxpnwt9Q+U/23hUh8g5ttOZFah4YUuMzwT7fX1d
         tfJJd+6vtACqJA+TYFoiWnNNSRyY0Uw5ldtiQUzVLzDlUFvhpI+BTJqVRiYXlarMd4JC
         dHnNvShZiBsKkeK4J8nRU4in2cp5Ft9vPQMLoHdEEkrjqXz9b12EfEWppCd16wYtEgbt
         SSMT8H3OctfJl19uatadkyFAuZDho3R5EN1gZPmWr1wMtQynuok0g80VX5enW4Hd6CwU
         0ONLuFIUW73KfQrlKsIGlQ4jhvMRKrVdy1NoEHboZOsfhX9Iz0QlmECfN4vgbBG4h8A3
         CLeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796283455; x=1796888255;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wEZZcD+NtOpVfHc5TNKdJNdeVXGST2OsziRzfURlL8Q=;
        b=bbdNBk4Hj3CVdOZWLPo9Kk6Wa3+sA23eZ+w8wHKxwJUAfU/hADpAyloQUD0ZWrA+Xp
         H6YBGjJdEICZVq0U+WLXcfTgMTwZbvWw/ogUa7igOZV/KgE7yQxKX8sAUX2+6HMW/13a
         3SKNe6QH/qCMjxQGDdea3on7Cf4v1iuWEV09zsRxu18TgTSjPeSkk2oui09VQeuoV6gp
         nLMEW+frnUDbWgdWVsbdCS6NmdobYWdh6jhv8REjo3oq/1Ds5/voy3IEhxeRPk1MxQSH
         jDCJfh8gSX1BZ71KbZRgKVQmy7bz0oiZZ0j0siUvSqy1sr62l8YdPupzqHLUZZ262UMn
         LvnA==
X-Forwarded-Encrypted: i=1; AL+hErG1R7YkdxR8FulCBwQn34Y39tnxgeJ9qY8KkU6pywZwxEkrvbSa6KzJPGRE9IWLVbH064WPito=@vger.kernel.org
X-Gm-Message-State: APuU4Z8/V876uvenGVu3+Q5VroL3qAzMPXf8PGS6DDIvkDQDhoGeBv1Z
	Dffoz7zzPE/gBfIyUU1AuyT9Tmahn0fQhuWOrAD8jtLBi4/pk/+nVi/Y
X-Gm-Gg: AZFdTZcfzFA541SsVLgozwbubYhUdBqxTtm9U4olQARWpo2NPhpuVxWCMPWavJeICCD
	aw2xLuOwQ+xrVqa823vOSKIlCAJxOfrPN7p+UlEaY9XNiOYcXtYvUhTzlgXuyLOEesr8J2QZ8t3
	qw5Tncegz9uWkpRPLObRBYwPyGHhBK3KesP622wMIJvpAU8Jb/gj0612aMPwGt2MkAHCAa4oGj/
	D/wRM7Jg9madUrSmXcelF32ChTiWlE7LzWCMsVHrmu3gvc/FRcVYeuHGixP9ia0V3msYJir5Ug5
	UfONUp6xIhtVbtxD2vniU4Swfow1e3t4Y/H6RjIFyVLm1TvfPrvfCqR5GpyTPW0az3cH/g18NDV
	KE+O/gjzfIt30EaHwb42TKoyypgZ2jxNeKRgz5LO3y0QUcmEcawVxNlN1yQahPxZPpvTuTFeAjJ
	3YR1km9uPWDqhNFu7Re+oP3eA0gwZQRER3G1NpnEHuPXRneg5dNfdkFvWVMPqrpO6QIQN8SyDpQ
	sHLAEYO7fvcT1Ugw8Tpzf6Y8rTk0IE7rz0QKNFYo8QTsdftW22tIZssGDvTqoqIamSUgs5D0GFw
	eSlhbGFEWBf6pM04dWw8IO/hiEHZypIhKwQ4tqxryyclgg8djey7C2Up9GI65kEAcEnJ6+FTzeY
	hIQKD9VDS
X-Received: by 2002:a17:90b:3d4d:b0:3b3:b636:763c with SMTP id 98e67ed59e1d1-3b41c8fe33bmr44845068a91.22.1796283454591;
        Wed, 02 Dec 2026 23:37:34 -0800 (PST)
Received: from thinkpad.tail59a646.ts.net ([112.199.224.229])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c731e338sm3122506a91.0.2026.12.02.23.37.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 23:37:34 -0800 (PST)
From: Hang Zhengyang <hang.zhengyang1010@gmail.com>
To: Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>
Cc: Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	Dapeng Mi <dapeng1.mi@linux.intel.com>,
	Hanxiang Xu <xuhx@hust.edu.cn>,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] perf/core: Check for a NULL cpc before cancelling its hrtimer
Date: Thu,  3 Dec 2026 15:37:26 +0800
Message-ID: <20261203073728.2470032-1-hang.zhengyang1010@gmail.com>
X-Mailer: git-send-email 2.53.0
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

perf_pmu_register() allocates the per-CPU contexts one CPU at a time.
When one of these allocations fails, it returns -ENOMEM and
perf_pmu_free() runs with NULL entries for the CPUs that are not
allocated yet. The loop in perf_pmu_free() skips those entries, but
commit 35fbc5a85891 ("perf/core: Cancel hrtimer on
perf_pmu_unregister()") put the hrtimer_cancel() before the NULL check.
Such a failure then oopses instead of returning -ENOMEM:

  KASAN: null-ptr-deref in range [0x0000000000000108-0x000000000000010f]
  RIP: 0010:hrtimer_active+0xc1/0x350
  Call Trace:
   hrtimer_cancel+0x15/0x40
   perf_pmu_free+0x1cd/0x320
   perf_pmu_register+0x4e1/0xb40

The allocations are small GFP_KERNEL ones, so this needs fault injection
or a registering task that the OOM killer has picked. Found with failslab
fault injection on the allocations in perf_pmu_register().

Cancel the hrtimer after the NULL check.

Fixes: 35fbc5a85891 ("perf/core: Cancel hrtimer on perf_pmu_unregister()")
Cc: stable@vger.kernel.org
Signed-off-by: Hang Zhengyang <hang.zhengyang1010@gmail.com>
---

Notes:
    Tested with a module that sets current->fail_nth before each
    perf_pmu_register() call, in a KVM guest with 4 CPUs, KASAN and failslab,
    on tip/perf/urgent 67b34211a9eb: the oops above without the patch; with
    it, fail_nth 1-4 return -ENOMEM and fail_nth 5 registers the PMU.
    
    I used Claude Code to find the issue, write the patch and run the test.
    I reviewed the patch.

 kernel/events/core.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/kernel/events/core.c b/kernel/events/core.c
index 4ab3919ac78e..726ed5538397 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -12999,9 +12999,9 @@ static void perf_pmu_free(struct pmu *pmu)
 			struct perf_cpu_pmu_context *cpc;
 
 			cpc = *per_cpu_ptr(pmu->cpu_pmu_context, cpu);
-			hrtimer_cancel(&cpc->hrtimer);
 			if (!cpc)
 				continue;
+			hrtimer_cancel(&cpc->hrtimer);
 			if (cpc->epc.embedded) {
 				/* refcount managed */
 				put_pmu_ctx(&cpc->epc);

base-commit: 67b34211a9eb103aba474bc179fab3dd2912f07e
-- 
2.53.0

