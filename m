Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796385132;
	b=EYUsGDgPLE8jRWe6cvPKVhECBlZbEwMy37F3oqIKGumygmtKI7BqxlDHwXu6xrebYiXJ
	 9xhpR+eYtAULtq8fdFTz4zv91UoBY9rT+Jx9iPe6qh+PC/jPDErADNtkXv5FJcvLvcpZ0
	 198Y3WqZ+t4CMEwT+cGAgJ3slponp7l6YgppxByDpA9J2uTg+6mX4P3yYYrzDQbXA6VYl
	 HhlVPDTAGffKXT5fIplXVUNK0If2Ing33wujI/QIUUTeoQFf6lTL8HVzabqJS9Wk7y2+H
	 CWrQwfPVLEnr0DrVYckDwYhFLxmOOxkHxuZ2EMc6Nw13jNqvCp+QcMcvysoI8uFMYIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385132;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=MPX/DgWgzOA0cNLckRNm7Gc5LoZC0ibmRqpwbtbVD1o=;
	b=ctA/xFVf6KP6C8n9swI2G76MMYMLrLz9hufNP/OTrTf/1f8FU8imVOR8Y0dOMtbq/tw5
	 ZHFNWJCKMNgYiOZJuKapZGrNEQv4MFDPJCouegcnDgEG+/whTeNBAV9Lh1dj4XCwVKGQO
	 0uCmmnaQTLFuKRnGEjQF3La5k8CAPkhB9OxZZkTffhNf40ok6DU5fNacR5qWJPDftixg0
	 3RjnvxKwBBW14g/YkB/z5yxmITxbj1n7eNYVLYQUjNyiZF8ckdBqqGxA4v3x3N+1c9Cc8
	 tf7lz3cbS5fWectqIHxqKmSpRlxqb03Eed+1RBH/rjNF7YjbtRV2WGEOV1a9qksHTyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=im5QgFuw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCB76606A322
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 11:52:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=im5QgFuw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1FD861F000C2;
	Fri,  4 Dec 2026 11:52:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796385132;
	bh=MPX/DgWgzOA0cNLckRNm7Gc5LoZC0ibmRqpwbtbVD1o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=im5QgFuwur+huMRYEK57+6paoxScvS6OgieXE66KOOcnNtQAD6l2MwByKn4Yc0jD4
	 pIa4t5JJDPdnO4ZjDkjhkLivF7gjUI0t4DzAIeZHjCxamAR8uuziwmoMksW83clGgA
	 sXu0AZ1NlyBfYo9LHzGunxeu1jwrYNnDST6rnsY3xAfNJnO2k0i6IZseCi3pXN3NlM
	 kQ0Qt7IxhdcO15C1gIMUHc05b51zidNnagOpLYR4WJEbcfSxZTc++QebbKzyzeS6Fg
	 yINEerVAjlELamZSdXzGNVOtMxXw3bfqjYA98hAeyDOwQEsavAWyJqbWjQ7EBJ1X5X
	 YDBQSx26z0hbg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y 4/4] tracing/filters: Fix false success return in process_system_preds()
Date: Fri,  4 Dec 2026 06:52:07 -0500
Message-ID: <20261204115159.2856087-4-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204115159.2856087-1-sashal@kernel.org>
References: <2026120258-absence-failing-c4f3@gregkh>
 <20261204115159.2856087-1-sashal@kernel.org>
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
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/trace/trace_events_filter.c | 17 ++++++++---------
 1 file changed, 8 insertions(+), 9 deletions(-)

diff --git a/kernel/trace/trace_events_filter.c b/kernel/trace/trace_events_filter.c
index 9eda4cf7223e6..108c21b7612a7 100644
--- a/kernel/trace/trace_events_filter.c
+++ b/kernel/trace/trace_events_filter.c
@@ -2314,6 +2314,7 @@ static int process_system_preds(struct trace_subsystem_dir *dir,
 	struct event_filter *filter = NULL;
 	struct filter_head *filter_list;
 	bool fail = true;
+	int ret = -ENOMEM;
 	int err;
 
 	filter_list = kmalloc(sizeof(*filter_list), GFP_KERNEL);
@@ -2340,9 +2341,10 @@ static int process_system_preds(struct trace_subsystem_dir *dir,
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
@@ -2356,8 +2358,6 @@ static int process_system_preds(struct trace_subsystem_dir *dir,
 		filter_item->filter = event_filter(file);
 		event_set_filter(file, filter);
 		filter = NULL;
-
-		fail = false;
 	}
 
 	if (fail)
@@ -2372,19 +2372,18 @@ static int process_system_preds(struct trace_subsystem_dir *dir,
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
-- 
2.53.0

