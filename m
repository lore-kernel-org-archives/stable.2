Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798122518;
	b=2ROt4fkSC/1sVXzlOYpPRVGs/ZO7ZHPt1HSzkkzuid5mju7JORCOyOcxQ6uHFSEEFCvV
	 y5h3mFGbuSpaOEz0qGRm/PMC0i/n7JwteGgVYa7HDSwYSSA0PoFQ+CIXvOV7jDWgmXqDP
	 HlaQSQb18lcoXCX/UldL4xTVAZaB9tX56vog3aouM8NbgHkPJvX9sFzVxfDRgFB/R+7Xk
	 s2PNnJXxYScTXkyjsZHFffqkKZw0rnzndZBPlwIRaj9kY+41s0tBBuPqnDA+Be3x20pqH
	 ZRUthSpZ9iDPMegh7bg0FBsDVOoy/bJcRD2SXoR+Hb7hY3QObIJSdOA9GG9X10feZ6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798122518;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ogarR01+KGTKal4+P1e85zYqkrbZ5rm2aOxIUVMHtoI=;
	b=arqnoBXhgTaL1CfICsVNo2xeLPyRweF5bTuebqaCucqlxRbag0qBp1T/giEV1TmTOxdq
	 +O/pkgBsmL01hr/owuJc2zNyU6i/IUWCrGDOtMM77I21Y/sPvqn1c18xSmVyvEXw68x1H
	 9qvruA/hqe+RKK9iyGiWw4IVZz+chCi+AR2xmbf2TNdvaHzsGubv3TRVebbXBj2P67NBF
	 Fb0PylEBVI2l/25sAyGY9/5xjD6BNn7JMT7I1aC5iyv+qj8K35hH566YkxLJtETTGlnDa
	 snS3+8FZC5Brd9uMGWlrfHz6aPIUydZq10MVbl7TpL+HD6lkCmXrfscAFG7KwiZzbrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v1BYS3Cp;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6ED1606A31F
	for <stable@vger.kernel.org>; Thu, 24 Dec 2026 14:28:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6ED1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v1BYS3Cp
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bd85564de9so22419605e9.2
        for <stable@vger.kernel.org>; Thu, 24 Dec 2026 06:28:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798122516; x=1798727316; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ogarR01+KGTKal4+P1e85zYqkrbZ5rm2aOxIUVMHtoI=;
        b=v1BYS3CpY7s1XM+a0wZ+OYVfK00DdYWXxALJoT4vvSCPjwQStJs0dMAETPRqdbnE64
         wwCx9ynObjy9Q22sgcCzanRkms5+vq2wzuos8JDBSDc60F5lp+l2akPrEC9P/9kIh80m
         e6SBoH2Dhzl8SQ4ziSAXlFNCtoGljOWApPNpwUFjf3MlResRQfftyHmuzmTXW9HUJpot
         6/jQpq6B1vUOddrtjNpOl8UXwhAWcH9WjvAfLzsCqSyuq8dEkFoNNnw2PskokGIEBylj
         CxJDusBGpea17PVKW7fh7ZDIbyGzzB+TznHuq8wwPr38xClXmxKAWDsdIYeKT7uKx24m
         zfmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798122516; x=1798727316;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ogarR01+KGTKal4+P1e85zYqkrbZ5rm2aOxIUVMHtoI=;
        b=UT/LmpBkM6uFr1nzFBuambKBujaTbSBAY0xWiadMe8Z6yJSzHmI69c1et7LF2pz/Ak
         TY5c3dx9OiAHvyBG1iFZw57TWHd5r8+kYI95G1nHwrSJsEx08ckGxjPJmayltlp9nz9D
         YL+nfh7t9N0irFwhpDtxKxwuEh0kHuzCZVoS031K7yBkPkGqtOsPS/ytg22FMWiPQEg0
         0dzB/QVXWlOezKd+gKyhBdgzIfnvXzO98Kbxwt/FIY1XksSELIDD9eQCjPMR4BM7aKFn
         E2C7zcTjX4pg7CT4JZ4ucVU24l6s//YoUTDBdiDL6ADN/LFNKsqdIFdxl6dysmS9W+L+
         QRzQ==
X-Forwarded-Encrypted: i=1; AL+hErG5XifnzXSWCg3nLlYlGI0H2tdr7W3PSu6D8wONPnF93Yy6p/NLhAzxiRLuZ1p2g/6sIPWXS7U=@vger.kernel.org
X-Gm-Message-State: AB4q+uH5xeuRiTUVR5M6NfkGaGkJxaCy4mM153lpAKOpCHMMvDJ0Rumw
	If9tjYrriErI0hl002rbwS4wPM0pBSR0px8Esg9XAymPz81wrP+nUQgqMo3x
X-Gm-Gg: AZFdTZfUoowrlzcVMAf3Q+N/1J3PEJ9nDszDrqJhJjSTyrXB6NLyrYhxEZ16LrfsmgZ
	ZvvH0mVJdjp+u8ov7usdj4GlhjI3OeIM4WpkRcIu/zgrrwJVEAo9oCKGyop42n8ClkPkcDC3GQv
	hkdKRQCzvfVOq4gLvJRmV5lQILQ/fw2OeGUVVK1co+wWkn/tWEXc7+jqzRDLeak/h7ka1/2GAvp
	rfGy5VY6C7Ya/9E1dIuHSpXf1oqwecf9p57XCM9Q2kXhQVTp7sAhIRAFi+ne7+0EG8mR7ZR+lBN
	Bn5vvziK211s1fesk3LVVtbc0oiYnDFYLIF+bm7v/MapMJSL63WaApe0s8G3pz8vg1/tq4nntwx
	W+d7h0F9U4i7Zuns019Zv3EGMxGl9YrVnJfg3N7wezJEQSlIZABnxHDxPwPFiaHfsdkOierrSIj
	jT6S44MGLTDjQkP6Ixf3YhVskfYoeNxxnMS6gYFcF9Vwh8IDjNdS7ebPElA/oXAa+2ZBiFXcX8d
	HsY50xlXRpu0W7G6G5qtUzc698IQ3Lcd6633KQiZUAhyZfCFXgOOZuI6qNejeRxSRh8a/rv8yAY
	Ju42lzTi7jtasEkXtBUW4RJPOxL7BgiSQDIi
X-Received: by 2002:a05:600c:3b8b:b0:4bd:be32:98b2 with SMTP id 5b1f17b1804b1-4bdcf891323mr137255755e9.9.1798122516188;
        Thu, 24 Dec 2026 06:28:36 -0800 (PST)
Received: from localhost.localdomain ([2001:41d0:303:db6b::])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f14e68a620sm6314309f8f.2.2026.12.24.06.28.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 06:28:35 -0800 (PST)
From: Tristan Madani <tristmd@gmail.com>
To: Peter Zijlstra <peterz@infradead.org>,
	Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>
Cc: Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	Mathieu Poirier <mathieu.poirier@linaro.org>,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Tristan Madani <tristan@talencesecurity.com>
Subject: [PATCH 0/2] perf: Fix ctx->task use-after-free in two callers of task_function_call()
Date: Thu, 24 Dec 2026 14:28:25 +0000
Message-ID: <20261224142827.762700-1-tristmd@gmail.com>
X-Mailer: git-send-email 2.47.3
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

From: Tristan Madani <tristan@talencesecurity.com>

Commit 6f85bca6e8f03 ("perf: Fix use-after-free read of ctx->task in
event_function_call()") fixed the stale ctx->task dereference in
event_function_call() but did not touch two other callers of
task_function_call() that have the same pattern: loading ctx->task
without a reference and passing it to task_function_call(), which reads
task_cpu() in a retry loop.

perf_event_context_sched_out() can swap ctx->task to another task
without taking ctx::mutex when both contexts are clones.  The original
task can then exit and be freed while the pointer is still in use.

Patch 1 fixes perf_install_in_context(), which is reachable from
unprivileged perf_event_open() with PERF_TYPE_SOFTWARE events.

Patch 2 fixes perf_event_addr_filters_apply(), which is reachable
when a PMU provides address range filters (Intel PT, ARM CoreSight).

Tristan Madani (2):
  perf: Fix use-after-free of ctx->task in perf_install_in_context()
  perf: Fix use-after-free of ctx->task in
    perf_event_addr_filters_apply()

 kernel/events/core.c | 47 ++++++++++++++++++++++++++++++++++----------
 1 file changed, 37 insertions(+), 10 deletions(-)

-- 
2.47.3

