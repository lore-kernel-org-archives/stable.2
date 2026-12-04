Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796385605;
	b=oxDZG59BRhxlbcXQMnMak6JJzzXpk+QRjr4iqicA/WVaCSbYhtqOgjw72wGbaqImxe24
	 VpoOulZ2FzjteczPzmKwBScwq3qLLyDy1RDFN4dH5idhrxpDRYCLg8uYe3cy8y7um+P7r
	 R8OgqTrrE2L2Zqg37L5rVGmTws6mxfe6t5Iedd+vP693PpcmFskf74NG11g00Uh/TQnFM
	 ahLASjNQ7Q8CWNyJVAKZqjZ+3/ipdYhR79iKLP4qTbNeGHkw/MatoS48Hp0JonWWWb7o8
	 oafuVv0DAGM3HfzwewfJM3lZpZ+GltgIM27D82fx3uTPwC2jPeWLKbvOyYpt4ZBCN4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385605;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ZElpCmbjRiJwyqcKBI7kIvdDgacJvEg6EYS8C8KyMoo=;
	b=0Q6TPSz8iyL7ozUTHpf87zaWA+Re1TGLFhSdhFJH4/Wl2lS6PPiOCcA2QhV6mMn4O4FR
	 E3UOyX+ag9dTteRfwSmdU/mA7sn1Lv825vw5xkIDHX3zoKVEUo8qID/JYJls8yv6gpxh3
	 +RHfF4ImbriHSqnqGygAOFyCuJJdRwiuBjhJd54u+4ATQsvCoQwziFDSF9Q3S33ppSs+k
	 5LBPwuxQmM0R+yLPXUCgvPW4UftPas2UyJF7benFhdWwSDQnbCElIq03d/bZCFFf3B6k7
	 lRvRoYcCGEfuSnrxQXt6htio7p/GmVGKyNrUteW3C4lCXXVwyiCZPwRgX5iPABxjahw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LNMce3LL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE6F7606A339
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 12:00:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LNMce3LL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2B1291F000C2;
	Fri,  4 Dec 2026 12:00:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796385604;
	bh=ZElpCmbjRiJwyqcKBI7kIvdDgacJvEg6EYS8C8KyMoo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LNMce3LL9iF5aRaQ1S2DhmN+dCFUxCn95tDKsKUhUkfe86lPl5dOAvX1LweDX4DQ8
	 bSk/JkF6DdD8AUiIhSg1EPk6oSvnN0Cg7q2BYSkOnM1L3hE1usuLpR66SeeXSUp/5H
	 et2StyUSNwQm04AiC3xQpfBQeCL0ahjIsP/0G97u1BxJjYzzZLp7xzlJAJPXGjUkIA
	 lNMeqkyYwbfkSB18Hu00MENYwjVdgMMgCl4brEiHhZ9H0TTQ0s5eY3ZGRnEt+OqRXu
	 FMcAipxm0NCEgLzDLneLUvLr4cgvrKuSuGvPRe99uO7cRI4RgSqnjenKbe5s2ycAGb
	 cTmfyN30fnPWA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y] tracing/filters: Fix false success return in process_system_preds()
Date: Fri,  4 Dec 2026 07:00:02 -0500
Message-ID: <20261204115941.2904422-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120259-handball-oblivion-7e6a@gregkh>
References: <2026120259-handball-oblivion-7e6a@gregkh>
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

From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>

[ Upstream commit 5d4eeee1697e63cc0010cf34910a72c0f4776e42 ]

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
[ sashal: Adapted to the older list_head-based filter_list handling and kzalloc(), using tracepoint_synchronize_unregister() and an open-coded list free instead of delay_free_filter()/free_filter_list(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/trace/trace_events_filter.c | 20 ++++++++------------
 1 file changed, 8 insertions(+), 12 deletions(-)

diff --git a/kernel/trace/trace_events_filter.c b/kernel/trace/trace_events_filter.c
index a8ca12e447784..2975f521f9973 100644
--- a/kernel/trace/trace_events_filter.c
+++ b/kernel/trace/trace_events_filter.c
@@ -1807,6 +1807,7 @@ static int process_system_preds(struct trace_subsystem_dir *dir,
 	struct filter_list *tmp;
 	LIST_HEAD(filter_list);
 	bool fail = true;
+	int ret = -ENOMEM;
 	int err;
 
 	list_for_each_entry(file, &tr->events, list) {
@@ -1827,9 +1828,10 @@ static int process_system_preds(struct trace_subsystem_dir *dir,
 			filter_disable(file);
 			parse_error(pe, FILT_ERR_BAD_SUBSYS_FILTER, 0);
 			append_filter_err(tr, pe, filter);
-		} else
+		} else {
 			event_set_filtered_flag(file);
-
+			fail = false;
+		}
 
 		filter_item = kzalloc(sizeof(*filter_item), GFP_KERNEL);
 		if (!filter_item)
@@ -1843,8 +1845,6 @@ static int process_system_preds(struct trace_subsystem_dir *dir,
 		filter_item->filter = event_filter(file);
 		event_set_filter(file, filter);
 		filter = NULL;
-
-		fail = false;
 	}
 
 	if (fail)
@@ -1864,23 +1864,19 @@ static int process_system_preds(struct trace_subsystem_dir *dir,
 	return 0;
  fail:
 	/* No call succeeded */
-	list_for_each_entry_safe(filter_item, tmp, &filter_list, list) {
-		list_del(&filter_item->list);
-		kfree(filter_item);
-	}
 	parse_error(pe, FILT_ERR_BAD_SUBSYS_FILTER, 0);
-	return -EINVAL;
+	ret = -EINVAL;
  fail_mem:
 	__free_filter(filter);
-	/* If any call succeeded, we still need to sync */
-	if (!fail)
+	/* If any filter was replaced, we still need to sync */
+	if (!list_empty(&filter_list))
 		tracepoint_synchronize_unregister();
 	list_for_each_entry_safe(filter_item, tmp, &filter_list, list) {
 		__free_filter(filter_item->filter);
 		list_del(&filter_item->list);
 		kfree(filter_item);
 	}
-	return -ENOMEM;
+	return ret;
 }
 
 static int create_filter_start(char *filter_string, bool set_str,
-- 
2.53.0

