Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796221584;
	b=c+79qLKrvsUMuyCjdmHox2asiY9nGlRqj3PqaWGXC2Cy917YL6CWLVXQZneFVh5Ho5Ph
	 GqMO42XcELyblyfQYH/fufRHJDeNEkznywb3TJp/Y+xXatyd7UNem1tGmc9Lb04koQMHp
	 gVzjYqMxIHtWbY7XuNDWene7lKLlSzv9ryK8EjF1n82vs2n37mikerFa0b9TzFAKrOYvv
	 RiB2JFwywIUjsf3Vy+tzHMqjfhVcTg8RBa/Y5YM9rZ9hlkj44UOb3TyeKE3VyIgz1DFT/
	 CXRHESZP3Ly3y33ho5CJkTc7XjTdM1b6Sx6611mU/92L8L2+KSomfvxfzJHm8pB/9bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796221584;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=1q3HjePHEuqYtdAFrpdE4jbPEVvRq8J0dF2T96nuQ4g=;
	b=OyKZxOYchGArz4i7AZ1vY04lyFgOZDLj/qN7GmOabQICtZPDoOtKlKzX7/y0VuOaVOuD
	 b0dc1n82SSPdx8nrlNXecdx6nw1QHbf3UlNcV4u69dmdsmeeb1Y7UaIxNDDIeRCSuMtK5
	 HBJy1wHWX5sXeFfpa4ZN5Q0qIDMQJWpyvBVYvehqAcu5rivYnrWA7mn21G2LDdPzPo5sw
	 e/uPIaS3W3hvp5q6+dgZUGwEVqmcgWvXZpyul/5CNptXHgKfTL5Fhwis4cR2q1lEyrqeA
	 3YzbOKwt/m9sMO3PEg7BbMjXKn3o+mvAIpFbcHLG2MCwD6rS5kcGIiSHICXw938u0pA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="VlkwV/wl";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F2A2606A31A
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 14:26:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VlkwV/wl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 487491F0089A;
	Wed,  2 Dec 2026 14:26:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796221583;
	bh=1q3HjePHEuqYtdAFrpdE4jbPEVvRq8J0dF2T96nuQ4g=;
	h=Subject:To:Cc:From:Date;
	b=VlkwV/wlXtudVWEEKnFZggfiS2taQ1bfMhpwkvIc79n+RCUTfPfkmfa8FF9pYUomL
	 NBlL6a5hZIbEIQV/AcZLX+kX5DAklreRj3s1wvtOEQJ6/LT2JmiQzj04FGOhBXUQxP
	 wNYdnNjuEp27k9NaTp3ZmKMB3pTcixg3ncxeQkCk=
Subject: FAILED: patch "[PATCH] tracing/filters: Fix false success return in" failed to apply to 6.6-stable tree
To: mhiramat@kernel.org,rostedt@goodmis.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Wed, 02 Dec 2026 14:56:58 +0100
Message-ID: <2026120258-hedging-unplowed-3672@gregkh>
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


The patch below does not apply to the 6.6-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.6.y
git checkout FETCH_HEAD
git cherry-pick -x 5d4eeee1697e63cc0010cf34910a72c0f4776e42
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026120258-hedging-unplowed-3672@gregkh' --subject-prefix 'PATCH 6.6.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 5d4eeee1697e63cc0010cf34910a72c0f4776e42 Mon Sep 17 00:00:00 2001
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
Date: Thu, 29 Oct 2026 11:30:11 +0900
Subject: [PATCH] tracing/filters: Fix false success return in
 process_system_preds()

In process_system_preds(), "fail" was initialized to true to indicate
whether any event in the subsystem successfully applied the filter.
However, "fail = false;" was placed at the end of the event loop outside
the error check, unconditionally clearing "fail" on every iteration even
when process_preds() returned an error.

As a result, if every event in the subsystem fails to match the filter
(e.g., an invalid field), process_system_preds() returns 0 (success)
instead of -EINVAL. Consequently, create_system_filter() considers the
operation successful and silently resets the subsystem filter display to
the default global filter message instead of reporting the parse error.

Fix this by clearing "fail" only when at least one event filter succeeds.
Consolidate the cleanup logic in fail and fail_mem by using ret
initialized to -ENOMEM, setting ret to -EINVAL in fail, and falling
through to fail_mem, freeing any replaced filters via delay_free_filter()
if !list_empty(&filter_list->list).

Cc: stable@vger.kernel.org
Fixes: 80765597bc58 ("tracing: Rewrite filter logic to be simpler and faster")
Link: https://patch.msgid.link/179324101176.752804.17624386967710135045.stgit@devnote2
Suggested-by: Steven Rostedt <rostedt@goodmis.org>
Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
Signed-off-by: Steven Rostedt <rostedt@goodmis.org>

diff --git a/kernel/trace/trace_events_filter.c b/kernel/trace/trace_events_filter.c
index 32fcc6215d24..a1c298210059 100644
--- a/kernel/trace/trace_events_filter.c
+++ b/kernel/trace/trace_events_filter.c
@@ -2352,6 +2352,7 @@ static int process_system_preds(struct trace_subsystem_dir *dir,
 	struct event_filter *filter = NULL;
 	struct filter_head *filter_list;
 	bool fail = true;
+	int ret = -ENOMEM;
 	int err;
 
 	filter_list = kmalloc_obj(*filter_list);
@@ -2378,9 +2379,10 @@ static int process_system_preds(struct trace_subsystem_dir *dir,
 			filter_disable(file);
 			parse_error(pe, FILT_ERR_BAD_SUBSYS_FILTER, 0);
 			append_filter_err(tr, pe, filter);
-		} else
+		} else {
 			event_set_filtered_flag(file);
-
+			fail = false;
+		}
 
 		filter_item = kzalloc_obj(*filter_item);
 		if (!filter_item)
@@ -2394,8 +2396,6 @@ static int process_system_preds(struct trace_subsystem_dir *dir,
 		filter_item->filter = event_filter(file);
 		event_set_filter(file, filter);
 		filter = NULL;
-
-		fail = false;
 	}
 
 	if (fail)
@@ -2410,19 +2410,18 @@ static int process_system_preds(struct trace_subsystem_dir *dir,
 	return 0;
  fail:
 	/* No call succeeded */
-	free_filter_list(filter_list);
 	parse_error(pe, FILT_ERR_BAD_SUBSYS_FILTER, 0);
-	return -EINVAL;
+	ret = -EINVAL;
  fail_mem:
 	__free_filter(filter);
 
-	/* If any call succeeded, we still need to sync */
-	if (!fail)
+	/* If any filter was replaced, we still need to sync */
+	if (!list_empty(&filter_list->list))
 		delay_free_filter(filter_list);
 	else
 		free_filter_list(filter_list);
 
-	return -ENOMEM;
+	return ret;
 }
 
 static int create_filter_start(char *filter_string, bool set_str,

