Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796385439;
	b=vu6juK0rjkz1YLO+Qb2CtEzgFzM9CXd1F1AOUFPgzUEmKUiwUREhMu47s7uo7Fr0+Fws
	 k3YT7A5QEetXs/Pgf76QN++vsD5tJRVvMFyaTncedWhc7dX50mzoDU6B1Qh7TGZfpjrTT
	 A4dmu5t77rMQdHpgTQU3WX9PBe9hymmveauQ1qCpycKLwkqlsOPaIOeSqpkKJCQj5z7o/
	 W9vTET5m938BqHlcz57rnHENoCeCnWoB4L6PaQLdi7cB7bEWLnXNmfHZbQZF7IA4C13KD
	 CVsogE5au0584z3kPMY88wjVdHUzbY88/yuBC0hFPSf/hzaKy2WqT7bSw9NPy6p0vcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385439;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=87ky6LIE9QY/LiKYIpZGgB/sKj5x6eCnTPX7FSa7W9E=;
	b=toOSw/x6zKLdcJFdDedQISF8TUs6MHMZ7bve28JAbyAzatJnAtEhWqKj0KTwORWAVijd
	 8qiYr1dztaGhWYDH4QkzzQ5JDQ5KdCJWLWzb65ulojjlZNntO5mcfhn+MonEOQ7XUhqz4
	 LyT8hnRxdgd2yPIajT7UwSySh+OI93gqAjCv8LQ2jYAyKdvE7O9LzZVUVSTbInGsd2y2C
	 SPJLJqFYU5+fFk3G1ozWo0U9q1XhwoOImltKVGGf93SKl31nRakTksqob+WeUMOy5qjUj
	 5wvP8vnbJyBPDGWyET3XNakrwWxXC8lNNYmJBLWWrhCBueGUh016zMqHUaru+fDuk1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R15V6eVE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 541F3606A32F
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 11:57:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R15V6eVE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8D4E41F00931;
	Fri,  4 Dec 2026 11:57:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796385439;
	bh=87ky6LIE9QY/LiKYIpZGgB/sKj5x6eCnTPX7FSa7W9E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=R15V6eVESWakrUR/xMFjlg42Y9tO/5HY/kPMG25D9JuKYcjAOvojxGSa6pvlNdbwW
	 gx6HZi37WoKoQImr11JE79/vte8YRVp5GL/TCVuKof11rRvSCUUQOYqM20JGOWjDFg
	 fFfnQGLT1DQ9yI+rF6M1kx5vw+gOlCkyHHbPfZOKKWSgf1AJK0EHR9NXZJVDRwwtB1
	 phdCHmAEC9hYHp+F5vGfASKXqkFCGlIbUWNAojvTP1YOdNDQRMc6bZuERZpDnZOIdD
	 FHgp0r23rZlY1kzG1w/VtKMkfLGoIRtsLCVtyWGB7rmwMxOMZfBNBJrpt/bgPTTMY5
	 einvwrC/Z26Yw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y] tracing/filters: Fix false success return in process_system_preds()
Date: Fri,  4 Dec 2026 06:57:17 -0500
Message-ID: <20261204115657.2882193-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120258-hedging-unplowed-3672@gregkh>
References: <2026120258-hedging-unplowed-3672@gregkh>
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
[ sashal: Moved fail = false into the success branch and used the older local list/kzalloc/open-coded free loop in place of filter_head, kmalloc_obj and delay_free_filter(), so the old filters are freed after sync. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/trace/trace_events_filter.c | 20 ++++++++------------
 1 file changed, 8 insertions(+), 12 deletions(-)

diff --git a/kernel/trace/trace_events_filter.c b/kernel/trace/trace_events_filter.c
index 3191ad15ffada..cb3ee740a87e4 100644
--- a/kernel/trace/trace_events_filter.c
+++ b/kernel/trace/trace_events_filter.c
@@ -2202,6 +2202,7 @@ static int process_system_preds(struct trace_subsystem_dir *dir,
 	struct filter_list *tmp;
 	LIST_HEAD(filter_list);
 	bool fail = true;
+	int ret = -ENOMEM;
 	int err;
 
 	list_for_each_entry(file, &tr->events, list) {
@@ -2222,9 +2223,10 @@ static int process_system_preds(struct trace_subsystem_dir *dir,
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
@@ -2238,8 +2240,6 @@ static int process_system_preds(struct trace_subsystem_dir *dir,
 		filter_item->filter = event_filter(file);
 		event_set_filter(file, filter);
 		filter = NULL;
-
-		fail = false;
 	}
 
 	if (fail)
@@ -2259,23 +2259,19 @@ static int process_system_preds(struct trace_subsystem_dir *dir,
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

