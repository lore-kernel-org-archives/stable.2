Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797594383;
	b=IEkhhUjB+jQjDruqAgK3fteZ6un1Rick2AA8pv9rXae7tkfnNrtAWDQN3VRsWnqJ8p+1
	 vpnWfwdnjoeqOT0aTe3jfXO3c5STNu4kmwYCDSgnlr6pJQZ7oVyniRuxI5/JySl5rpCCU
	 u9OtIw6L9hvkQyxxZjiHc4Ch3s8NT5H/iuhs98yXQsxfnpZP6//+NeOcydQM1wM0k/omQ
	 McqyxuIe9OVAktIMPFwlsEt74QAprFjNzcg6Ca/JMnZM2algIzbWnjkFEIDBlg65wAAUB
	 AzkijtMYNh4QcnPqkKYXhDwn5jch7K0v1GasMDdkwVCI+a7/uuTgpHSNxcgvzxN5h3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594383;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=+g601i8XAMlTIdPDtsPXPWbFHefV6QhNw9YrelLKdKA=;
	b=sEmNuZwG07aoZty9VARYxUPALGYiC7BsQ3Xskb2Yd9Q6uMJxN9Gvl6SwotgAI1O2tABi
	 VopTwb4C+9swYD/n4gbL1BMPxLROsvXIdf3OUVEZ6G9bOR8jxmNEudG1dAK9rtK+ONBx1
	 8b3jhBHkYejDOt00v8Z+uBqOWSivlHu0P6ToPs0f4v1onCHKsIpN7CxW8qqsNO113nugC
	 yD2iqIg+cfoId7UPWr+jOkAi6VaNSQXA2QufoRg9FENbgFF1G8L0Ii9q9J/GhIdNCmxUt
	 UtD2Y/6Qpzajq/ToIxM9IaktznLGZAUNapPHDjZSwPBMJOjhMRXlnCBi+GwSp/T2l/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IOH9aZF6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AFB0606A32D
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 11:46:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IOH9aZF6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1548F1F000DA;
	Fri, 18 Dec 2026 11:46:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797594382;
	bh=+g601i8XAMlTIdPDtsPXPWbFHefV6QhNw9YrelLKdKA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IOH9aZF65yCyt+rRXhfHxrHsp+ZwGbUGTJWJTJ3waNQA+Kec1i5VmBJlbffnaWK+e
	 DF1emu4OCNdmE0PebvJdtySUW1y6NjtZhADXZ+yeRMnHOFS3hOhIjJme3L+UxkQyla
	 UbAjrcXU536SR1vukZw3qnFeiT2qO8l6691QepEQ/uq8pVt82bdNUZI6Ph8tZw6ZjL
	 q8qdNVyRDVeJcHq4DLoaUhXxvSWwotLOlG1qlT7VWjtEHkaaWz/osYpoFmI8o9p4/V
	 JSy22KieEJ7Wu7LOWhy5oBZRlTCYHd+dGewEKqnGQNe84EVVbdY7IeRu6hM09qHDkA
	 DooFaBPYqzTxg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Dominik Maier <dmnk@google.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	"Peter Zijlstra (Intel)" <peterz@infradead.org>,
	Ingo Molnar <mingo@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y] perf/core: Check perf_allow_kernel() in PERF_EVENT_IOC_SET_FILTER
Date: Fri, 18 Dec 2026 06:46:20 -0500
Message-ID: <20261218014428.1524340-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121640-renegade-fantasy-9ba2@gregkh>
References: <2026121640-renegade-fantasy-9ba2@gregkh>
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
[ sashal: Passed &event->attr to perf_allow_kernel() to match the older function signature. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/events/core.c | 36 +++++++++++++++++++++---------------
 1 file changed, 21 insertions(+), 15 deletions(-)

diff --git a/kernel/events/core.c b/kernel/events/core.c
index 2e4842d8eac66..ab6f058d3181a 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -11172,22 +11172,28 @@ static int perf_event_set_filter(struct perf_event *event, void __user *arg)
 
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

