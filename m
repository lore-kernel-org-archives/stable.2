Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797426207;
	b=kKJszyaSGpBnKmLVnuq1kCmW/KQ3cY7ZUDBi/7KOEzvt1tJjuUe/NYZSjhHKGgVL6o6e
	 qG0NwmcqXEvDq4KRKykLpEY/QphupVMO8hLtZ/YxrqRnBaSEy1woAq7FQooHD8r25jiWr
	 DFv9vAaeWSZtV60jXWJj+Hp1h6FYL9lajc0TAUTgfOS5GK5wEyQycud1+7J+Txi/D8N9c
	 AvEtRJo/770xXKZAZeVaFR7Qbq4he8Nxo8X7ZirsyG/tCXOpTVyerCYP1H/PC8Pic5P8l
	 j+CF6e9pBdno4Wbc13XZkb9XuXrWTdJpUPWRwsWbwF6yPaZ6A7cNz/FoQRT5NuXL0cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797426207;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=SGwKYu3Cyfc7bzoVXxHDXGXu8pdNz58soLCVPVh5Qsg=;
	b=s1JBgYVGAN8tzIVN+e/qKMWLfpM/1qE6XymYbASQKBFhd9jIgi2G5B8oQWCWwAK4ndNx
	 1LBdj0S2djfLV3mLYEEXrFC1o96fAB6ebAB/S27t2muJXvKCRjKwa2Lc3eDohwoIXaQat
	 8jPY2e2dYSmkj+OBuU2INWZX0RXtRNhNfx4UCY/fiC1iU2W54tby0EyQtqyYZHAabIlKp
	 UzI3mjec+InBHajlOIvhHqN1aMB2RUMv6hAM8CmVPNqySooGe26F0yWBxzRhEYIDburUL
	 1IeZg3xSsEGF7I3K++lkcnXRhnyfjv0GRoS48PKaesHaas1LoRrnKNrNvA+aeAq8/Dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Rd9JPu5j;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FE03606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 13:03:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Rd9JPu5j
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7AEB51F00936;
	Wed, 16 Dec 2026 13:03:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797426207;
	bh=SGwKYu3Cyfc7bzoVXxHDXGXu8pdNz58soLCVPVh5Qsg=;
	h=Subject:To:Cc:From:Date;
	b=Rd9JPu5jQnCHQodj6InZC+/H/OGL4A1LZM0aiMkatP8NAamG6axQMQF6B8oXRO6Vc
	 QvnJLmE+mLDF1pt59sceLWHPqsRtzv1Y3PCLiEaxBiXlw9t/HLzVC5mIKVuIQnFbj2
	 5AwnPtsvnmac+tfvKMW5VsWE4TiSUd5CNK9YCR2s=
Subject: FAILED: patch "[PATCH] perf/core: Check perf_allow_kernel() in" failed to apply to 6.1-stable tree
To: dmnk@google.com,mingo@kernel.org,peterz@infradead.org,rostedt@goodmis.org,stable@vger.kernel.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Wed, 16 Dec 2026 13:05:40 +0100
Message-ID: <2026121640-tighten-dreadlock-aaf8@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=ANSI_X3.4-1968
Content-Transfer-Encoding: 8bit


The patch below does not apply to the 6.1-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.1.y
git checkout FETCH_HEAD
git cherry-pick -x 037a68742191108e996c6138051032c0182a10b4
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121640-tighten-dreadlock-aaf8@gregkh' --subject-prefix 'PATCH 6.1.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 037a68742191108e996c6138051032c0182a10b4 Mon Sep 17 00:00:00 2001
From: Dominik Maier <dmnk@google.com>
Date: Tue, 24 Nov 2026 18:06:11 +0000
Subject: [PATCH] perf/core: Check perf_allow_kernel() in
 PERF_EVENT_IOC_SET_FILTER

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

diff --git a/kernel/events/core.c b/kernel/events/core.c
index f8bf01479f8f..365fe0e38ae4 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -12404,22 +12404,28 @@ static int perf_event_set_filter(struct perf_event *event, void __user *arg)
 
 #ifdef CONFIG_EVENT_TRACING
 	if (perf_event_is_tracing(event)) {
-		struct perf_event_context *ctx = event->ctx;
+		ret = perf_allow_kernel();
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

