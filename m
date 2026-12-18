Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797598534;
	b=pgrqotMNo+3S2Gly+xdffOGJpIzZN3UiD/VKFOxRQjmR4dgP4GjEFo9kW4L7pK+yoqX1
	 wtuI1BwEOmlwH0RG3Q1mHYfkqsY+clvyhsyJPYf/eZTA5M0vqrUDFF8yTUCYKVyUBOxkU
	 tJuYedlmiMCL+O0K2tDRyEg2qcH7o6KX5P23OzMZa5IGofjp35M+YRUDYCGfTUWPKDavz
	 RjmG3owIaGEETCzdPXqIPFtg+HD0o0jGYHnAfs+cT6+IiiydURtsv6LpZUcyG5RBSglt3
	 4CJ2umEtZqRojtLKIFuclWCZnqAv0qsuMRLk1fK3u9IbA2GqO9NmSq0T+0aZoEr8cCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797598534;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=MEiu1qU6V75jxWEcg4kFckDZz1g0IJzLBSStJHK7afc=;
	b=pdyIhm/RAnllW5nUnkgLZWA+qUxipaypKKd3WwFeXjqi4RJr8vlf+ctTvvFfgseZ25qX
	 5sa1mmid/+Xrb4rZz57ziudGKOHIv7ANtH++43+3JhfH5UPoL2UxltFO6+vuFycGvuFmp
	 Ux61RayhG4F7PRdn+UEJvgPLmiC7pfF1MzCwemiNAgaMn/O0Wjp2o7UZI5s8RpcSGaf6Z
	 oYU32AuEI9hX5L3YIH4+LTuAN8+mD2jo0Xeij1v5Zpzv7r7ABbJpL7PsI98oLEFO1AbZE
	 fOZA0vcHCXkE71yszqalCHjrLR/BSFkWde50AvQtIxaF+mukEq67tvSalkVTyWoGChQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EgqLuAkL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27A42606A69A
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 12:55:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EgqLuAkL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 109661F000DE;
	Fri, 18 Dec 2026 12:55:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797598533;
	bh=MEiu1qU6V75jxWEcg4kFckDZz1g0IJzLBSStJHK7afc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EgqLuAkL2JgJrd7jIkMZhnc9HPiWJ8ci9/bk9/sgqJdDlOxa/kBTYzzf6tXYDcH2q
	 yC9SPuRkg6TDdo7ZFK/KVcPApXBYZTXU9XtbS6iJrxrQfzsd+RixQnWgwPaaxokckz
	 eQy6GuToDwPSkePwTxALLZ56kE0LxOwrd8GmelcQlFTobROY2brtx3G77cLAh1JjiQ
	 Q60ArVykb25odwu76fuO5gZ9BqHjwPU7+OUx+aY6dZ/e9ebRzixfAa9snHhh4FyhzF
	 uXyddcySbzuv91eTeKBQtdWzroLubAkjzdrxn0NI8ZsP1eX3ZtdShZxGFZXOzhuIvG
	 bJBqB85xzw5Dg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Dominik Maier <dmnk@google.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	"Peter Zijlstra (Intel)" <peterz@infradead.org>,
	Ingo Molnar <mingo@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y] perf/core: Check perf_allow_kernel() in PERF_EVENT_IOC_SET_FILTER
Date: Fri, 18 Dec 2026 07:55:31 -0500
Message-ID: <20261218124453.2584894-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121640-tighten-dreadlock-aaf8@gregkh>
References: <2026121640-tighten-dreadlock-aaf8@gregkh>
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

From: Dominik Maier <dmnk@google.com>

[ Upstream commit 037a68742191108e996c6138051032c0182a10b4 ]

Under perf_event_paranoid = 2, an unprivileged caller can open a
task-scoped counting trace event (including tracepoints and tracefs
uprobes) with attr.exclude_kernel = 1 and attach trace event filters via
PERF_EVENT_IOC_SET_FILTER without passing perf_allow_kernel(). Trace
event filter predicates are parsed by create_filter() and support kernel
symbol and address matching (such as the .function modifier), exposing
kernel address information to callers that are not allowed kernel
profiling.

Require perf_allow_kernel() before applying trace event filters in
perf_event_set_filter().

Suggested-by: Steven Rostedt <rostedt@goodmis.org>
Signed-off-by: Dominik Maier <dmnk@google.com>
Signed-off-by: Peter Zijlstra (Intel) <peterz@infradead.org>
Signed-off-by: Ingo Molnar <mingo@kernel.org>
Cc: <stable@vger.kernel.org>
Link: https://patch.msgid.link/20261124180611.75836-1-dmnk@google.com
[ sashal: Passed &event->attr to perf_allow_kernel() to match its older signature. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/events/core.c | 36 +++++++++++++++++++++---------------
 1 file changed, 21 insertions(+), 15 deletions(-)

diff --git a/kernel/events/core.c b/kernel/events/core.c
index 3ccc9b2110f09..46f008c53f50e 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -10899,22 +10899,28 @@ static int perf_event_set_filter(struct perf_event *event, void __user *arg)
 
 #ifdef CONFIG_EVENT_TRACING
 	if (perf_event_is_tracing(event)) {
-		struct perf_event_context *ctx = event->ctx;
+		ret = perf_allow_kernel(&event->attr);
+		if (!ret) {
+			struct perf_event_context *ctx = event->ctx;
 
-		/*
-		 * Beware, here be dragons!!
-		 *
-		 * the tracepoint muck will deadlock against ctx->mutex, but
-		 * the tracepoint stuff does not actually need it. So
-		 * temporarily drop ctx->mutex. As per perf_event_ctx_lock() we
-		 * already have a reference on ctx.
-		 *
-		 * This can result in event getting moved to a different ctx,
-		 * but that does not affect the tracepoint state.
-		 */
-		mutex_unlock(&ctx->mutex);
-		ret = ftrace_profile_set_filter(event, event->attr.config, filter_str);
-		mutex_lock(&ctx->mutex);
+			/*
+			 * Beware, here be dragons!!
+			 *
+			 * the tracepoint muck will deadlock against ctx->mutex,
+			 * but the tracepoint stuff does not actually need it.
+			 * So temporarily drop ctx->mutex. As per
+			 * perf_event_ctx_lock() we already have a reference on
+			 * ctx.
+			 *
+			 * This can result in event getting moved to a different
+			 * ctx, but that does not affect the tracepoint state.
+			 */
+			mutex_unlock(&ctx->mutex);
+			ret = ftrace_profile_set_filter(event,
+							event->attr.config,
+							filter_str);
+			mutex_lock(&ctx->mutex);
+		}
 	} else
 #endif
 	if (has_addr_filter(event))
-- 
2.53.0

