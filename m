Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796221587;
	b=DQhn4Md+XQzbEhnkh1dKr4v9JUl9sGSkMrAc5B+4LoRaFv25Yl43ELucbvnxQNspE3g6
	 g8xjwWKHhWcQgqMj6OT4nvXeLVJEReB21PtQ4jzHo/DD3jAytoonHkDo2rKEhjO5P6yv5
	 qf8MZlrd25ttkfTzIphVhZdWfxfJOq2f2fl3o2M1XmNQ5ww/vd+JpADu1eoqW2nBDEAT3
	 8MAKENLDWSSW6U/PR+jvyWwDcr6beA0PiAl+x7YAsLBSWo9rMvLQnqKWIiZ71pJ65TXHC
	 SgaDfGyFjrR0W7X72IAwnl46CWtBOp5hgad2zI+2pvEdI7NNR6MBj039GPD6pOKL5+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796221587;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=TyF4+kHbW5v4O5IWZ9d22jVPo7srXcH4i3Z9SzF19To=;
	b=JGJKpzpGdS/M4uO9OVuefhLZZtpMmj6nhBtYCsVrodbBPXcHoIbmfcgj+HygCY2TUgBs
	 XfFWYjSVrGJpoIcfgyL2UB3VyZzEy3ot+VzK/VvFS9foW/U6V9yoZvPYsZvsqz+thLXgF
	 h6o40DgHpPn4P0O0JVbOk942NidXLgV9pvl+OnK4p1sKWbhodpVI0k9me8jxn0r/45k2Q
	 MobQnJgqFbl5x7idVdl4j4+FFTasmLxSsV66B8rEe6BEnZ+flte8sTtaquY1jOaUBp4hG
	 0+fujvcxcYEL0EoBrCyDEB39Ho+dzIh2lGbrm/tdq4tE/mdVBbm45h7WZ1vqZ7wViKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CMKbvxFf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D75A2606A323
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 14:26:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CMKbvxFf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D28711F0089A;
	Wed,  2 Dec 2026 14:26:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796221587;
	bh=TyF4+kHbW5v4O5IWZ9d22jVPo7srXcH4i3Z9SzF19To=;
	h=Subject:To:Cc:From:Date;
	b=CMKbvxFfXCxdyvmAnsOawQ49NRoCoPvHz3FbwcNH8t+qafnsJzjSkFfqpNdNY/Sio
	 tpO6knkzNlxNkBdH8Q7/ilJAXlWx4rfoptyY/mAQc+U9m2IaSHfFpLOcgP9tOO2hL9
	 uRO2YA69WJykOqYOg5skb6NXqMVI40rwJVDFSAq4=
Subject: FAILED: patch "[PATCH] tracing/filters: Fix false success return in" failed to apply to 6.12-stable tree
To: mhiramat@kernel.org,rostedt@goodmis.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Wed, 02 Dec 2026 14:56:58 +0100
Message-ID: <2026120258-absence-failing-c4f3@gregkh>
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


The patch below does not apply to the 6.12-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.12.y
git checkout FETCH_HEAD
git cherry-pick -x 5d4eeee1697e63cc0010cf34910a72c0f4776e42
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026120258-absence-failing-c4f3@gregkh' --subject-prefix 'PATCH 6.12.y' 'HEAD^..'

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

