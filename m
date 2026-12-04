Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796375418;
	b=uMSz+hpsm27XtoO/UEDupCaReCBQdjpBf2ZkTW9TxSGxhk2UfNsq/sPoy7LdOnam6gcM
	 1V+sp/8+VbVW2JFoHoLjF2SDJFuUZEraFJFyrsTHUB3rFGFXdUK+8PmaXvXhfB/HH0QqQ
	 vWRVXIhnLsT7IVg398Yl/0gHgfoBxC0pc+wkRBXrM7csy1KvQ8QhtC5J8dY6FEhFCFTqT
	 1/tjyeS5qKuptNmUOJDkQBqu2WU07Kdxhikr1fid4IrZ46SzBEiR7Ft2uTH13cSTZzSvc
	 unJ9n1WrODW50ZE8ro0TJRoTxTRePAZKYi/RWMX6iEB9GC+ikOGY3ttZhmbD/E1dufg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796375418;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=duxmOE5m7PuuNwTNmfd1r9rOTvONLPSUJBY1z/5oeVM=;
	b=uZfmgyWNAwDE/5k/ie4U5ml9BcagjlCNRL9do32chpwJuTEun+QmuZ/168RH5LKRLpM9
	 2AVKygfiyoyiPTfbdt7CF6K7lpWj64lHxNuIhOFNuS4FOoJQOI8CneA2kjL1/SZjhgvO8
	 g6DLyDu48YPBh4zVOw5qE7kA4a9sx4vNLWJvEkx1dS9/96kKZJGmtLtfukHxgQYdwbyUS
	 x/Zp2g5a2gAude0H3m1oa2l7NLCFHsYdFi+ovpy+UdiQeA8KoN8xYYAaiiUxSDvmNrc7r
	 8g6OKYWJNyje2j4Id1o3cNVvWuAUxlNfjzCWc12EkyOsvdhORDn5RJ7GpLycYUCkaQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=yr7Z9cED;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=1AOR5RTJ;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54645606A332;
	Fri,  4 Dec 2026 09:10:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54645606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=yr7Z9cED;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=1AOR5RTJ
Date: Fri, 04 Dec 2026 09:10:14 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796375416;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=duxmOE5m7PuuNwTNmfd1r9rOTvONLPSUJBY1z/5oeVM=;
	b=yr7Z9cED9UF7WUs24+KmhhpMzNLIfHRLHnplJH4GSJs0fmWH4j7VVS8cW/gCNaSDYxqlIT
	WZxHsNAmCpX1C6vtBaFXu8jltV98b76N2I4U6cGErYXGrNDo+t4G/z/93jen4vMUwYGZn+
	UPQLvHIVcgHEwmJ2OZWWiP/D4agu0jiFWAvzTlXnGMUyE9/QjbVA5Z7Abe4kf30RWjm+R8
	jmCFLo41HD8n3ZMAoxTk8CHTfgpPfX+lwDDZ6qlxVnm98h5uFbJsUdeSVLG8SfqjT5nC5M
	9PPpj/a0Up/I+YIT5KeQheEgTcp9fw/SfehW++DLINdSPXRtm5dQ83gQ/7oTNQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796375416;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=duxmOE5m7PuuNwTNmfd1r9rOTvONLPSUJBY1z/5oeVM=;
	b=1AOR5RTJYa/Idqx+ceuw4MquQssbUrP3nxwCYOvCsH29b2z7A+LwY6+V8rVyRDeiXkx/T6
	eVXZBW1Af1ekEvCQ==
From: "tip-bot2 for Dominik Maier" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: perf/urgent] perf/core: Check perf_allow_kernel() in
 PERF_EVENT_IOC_SET_FILTER
Cc: Steven Rostedt <rostedt@goodmis.org>, Dominik Maier <dmnk@google.com>,
 "Peter Zijlstra (Intel)" <peterz@infradead.org>,
 Ingo Molnar <mingo@kernel.org>,  <stable@vger.kernel.org>, x86@kernel.org,
 linux-kernel@vger.kernel.org
In-Reply-To: <20261124180611.75836-1-dmnk@google.com>
References: <20261124180611.75836-1-dmnk@google.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179637541464.2082270.4610066339439684146.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the perf/urgent branch of tip:

Commit-ID:     037a68742191108e996c6138051032c0182a10b4
Gitweb:        https://git.kernel.org/tip/037a68742191108e996c6138051032c0182=
a10b4
Author:        Dominik Maier <dmnk@google.com>
AuthorDate:    Tue, 24 Nov 2026 18:06:11=20
Committer:     Ingo Molnar <mingo@kernel.org>
CommitterDate: Fri, 04 Dec 2026 09:58:48 +01:00

perf/core: Check perf_allow_kernel() in PERF_EVENT_IOC_SET_FILTER

Under perf_event_paranoid =3D 2, an unprivileged caller can open a
task-scoped counting trace event (including tracepoints and tracefs
uprobes) with attr.exclude_kernel =3D 1 and attach trace event filters via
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
---
 kernel/events/core.c | 36 +++++++++++++++++++++---------------
 1 file changed, 21 insertions(+), 15 deletions(-)

diff --git a/kernel/events/core.c b/kernel/events/core.c
index f8bf014..365fe0e 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -12404,22 +12404,28 @@ static int perf_event_set_filter(struct perf_event =
*event, void __user *arg)
=20
 #ifdef CONFIG_EVENT_TRACING
 	if (perf_event_is_tracing(event)) {
-		struct perf_event_context *ctx =3D event->ctx;
+		ret =3D perf_allow_kernel();
+		if (!ret) {
+			struct perf_event_context *ctx =3D event->ctx;
=20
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
-		ret =3D ftrace_profile_set_filter(event, event->attr.config, filter_str);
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
+			ret =3D ftrace_profile_set_filter(event,
+							event->attr.config,
+							filter_str);
+			mutex_lock(&ctx->mutex);
+		}
 	} else
 #endif
 	if (has_addr_filter(event))
