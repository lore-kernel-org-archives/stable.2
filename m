Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386152;
	b=JwtvmNiLowHxjkFZz47SYoSWtUcl1YluFB0HH+vwodIlLBJsPxMvTNzK/foCxowtq3sW
	 7NTDSRnI/pWzLkHGmd06zHrEyDxoV07Hwwc2WjI4xonm9Tp2Wt/EPsRH61Yi3YKeawnOo
	 4MZ2Zl9pWbchT0PXCUy7fBN9IM8k0Y2hfCj5/448E9PzZ+m4Tz82Lt6ZJUdNPApLDwbsI
	 k3VzaGZLQQ+seF4rEsU/2Uk85zshZCHNt/EEC4xkU2J9oiNxyPtFiuW5GxbI4MQlT5JTr
	 t5+E8J4dRN4EyfhtwgWClK+Mv7ePh5OU/TAPH/wr4HPAqFgrVc8cqQM0FjaiCh6wGKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386152;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=GC3lSPQF4bT5mkOZIfpa1B/eESEx8yQhl23Gqzqvy4Q=;
	b=B+VL10c8Ye5auxeOEQXWbzNXVZB03lwoNQFFGISoJb3VWq1yDUj0MPm+mnm0lyJgR9ba
	 rG46C8ahPNt+2AhDx1dcr5C7K1Qvp1ubDH4bjaNqv+hse3ZBXEqGA9frlOf6GttILkPii
	 DvFKaLxoO9w2KOQfUexRVf9OpqVNluCXnl/nppFrppvtlOdQsOZrUTiDeBMTBaABhD7gQ
	 0Zxawdry3KLOQMY0G90zGcRJH/Hyop2JFj8wwtfoqZs1FzcFe0yQzuP/UqntUtfdyskvc
	 rCaTdtnGjkR0XSd9ZnzB0d5KPBgAZcaybojwCO1sDaevSFCa+Wl5WfYw4+x4c/KcpVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JL29LNqD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41D3A606A32D
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 12:09:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JL29LNqD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D32C61F000C2;
	Fri,  4 Dec 2026 12:09:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796386151;
	bh=GC3lSPQF4bT5mkOZIfpa1B/eESEx8yQhl23Gqzqvy4Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JL29LNqDIgmbbRZ7pHFJ4hyEubR/SmmxSdDBcEkDdCutpDEhkjF3LKMZQFLiBErI6
	 jh0XZx1sGrXTJbtntyhk7nXzuFl0fmo9X6cTg/8NhntvD1z7Eg3cxxPg/BjLKlGeYM
	 0XJEjHWlmZrBPUw/zuJzzKcz4JhVtRcZxV+f2hwBwz1XYODMyXMNoF3vckM3k4jXlV
	 B15kpQ3FvXwpzPxsuvFqeviR6A1G3bfh1lq9Q4uz7PUeL73SIxaGpQTe8FQyhwK+fR
	 Ss0cKuStSCkjAfcVsZeKMxZq2O1/ROXzDMXFJEX/nqIvyuxjOb7EtTH55sVeKpd87f
	 4gtPKC9+dyKBA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: David Carlier <devnexen@gmail.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y] tracing: Drop the synthetic event ref when clearing hist triggers
Date: Fri,  4 Dec 2026 07:09:09 -0500
Message-ID: <20261204120850.2988387-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120255-decay-reburial-7040@gregkh>
References: <2026120255-decay-reburial-7040@gregkh>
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

From: David Carlier <devnexen@gmail.com>

[ Upstream commit 2b3bed9617bb71c9b1893d9f54ef8df59a239224 ]

clear_event_triggers() frees a hist trigger on a synthetic event without
dropping the se->ref taken by event_hist_trigger_parse(). Removing an
instance with such a trigger leaves the synthetic event busy forever.

Cc: stable@vger.kernel.org
Fixes: 4b147936fa50 ("tracing: Add support for 'synthetic' events")
Link: https://patch.msgid.link/20261022205405.1228742-1-devnexen@gmail.com
Signed-off-by: David Carlier <devnexen@gmail.com>
Signed-off-by: Steven Rostedt <rostedt@goodmis.org>
[ sashal: changed data->cmd_ops->free calls to data->ops->free to match the older trigger data structure. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/trace/trace.h                |  2 ++
 kernel/trace/trace_events_hist.c    | 20 +++++++++++++-------
 kernel/trace/trace_events_trigger.c |  2 ++
 3 files changed, 17 insertions(+), 7 deletions(-)

diff --git a/kernel/trace/trace.h b/kernel/trace/trace.h
index c6b3eba6899f6..b054aa569a1ac 100644
--- a/kernel/trace/trace.h
+++ b/kernel/trace/trace.h
@@ -1542,9 +1542,11 @@ extern const struct file_operations event_inject_fops;
 #ifdef CONFIG_HIST_TRIGGERS
 extern int register_trigger_hist_cmd(void);
 extern int register_trigger_hist_enable_disable_cmds(void);
+extern void hist_put_synth_event(struct trace_event_file *file);
 #else
 static inline int register_trigger_hist_cmd(void) { return 0; }
 static inline int register_trigger_hist_enable_disable_cmds(void) { return 0; }
+static inline void hist_put_synth_event(struct trace_event_file *file) { }
 #endif
 
 extern int register_trigger_cmds(void);
diff --git a/kernel/trace/trace_events_hist.c b/kernel/trace/trace_events_hist.c
index edffdcffdfb71..9c5fa3c8b6e00 100644
--- a/kernel/trace/trace_events_hist.c
+++ b/kernel/trace/trace_events_hist.c
@@ -6413,6 +6413,17 @@ static bool hist_trigger_check_refs(struct event_trigger_data *data,
 	return false;
 }
 
+void hist_put_synth_event(struct trace_event_file *file)
+{
+	struct synth_event *se;
+
+	lockdep_assert_held(&event_mutex);
+
+	se = find_synth_event_call(file->event_call);
+	if (se)
+		se->ref--;
+}
+
 static void hist_unregister_trigger(char *glob,
 				    struct event_trigger_data *data,
 				    struct trace_event_file *file)
@@ -6468,7 +6479,6 @@ static void hist_unreg_all(struct trace_event_file *file)
 {
 	struct event_trigger_data *test, *n;
 	struct hist_trigger_data *hist_data;
-	struct synth_event *se;
 
 	lockdep_assert_held(&event_mutex);
 
@@ -6481,9 +6491,7 @@ static void hist_unreg_all(struct trace_event_file *file)
 			list_del_rcu(&test->list);
 			trace_event_trigger_enable_disable(file, 0);
 
-			se = find_synth_event_call(file->event_call);
-			if (se)
-				se->ref--;
+			hist_put_synth_event(file);
 
 			update_cond_flag(file);
 			if (hist_data->enable_timestamps)
@@ -6598,9 +6606,7 @@ static int event_hist_trigger_parse(struct event_command *cmd_ops,
 		}
 
 		event_trigger_unregister(cmd_ops, file, glob+1, trigger_data);
-		se = find_synth_event_call(file->event_call);
-		if (se)
-			se->ref--;
+		hist_put_synth_event(file);
 		ret = 0;
 		goto out_free;
 	}
diff --git a/kernel/trace/trace_events_trigger.c b/kernel/trace/trace_events_trigger.c
index 401d88d3b2c4b..07c6633bb0564 100644
--- a/kernel/trace/trace_events_trigger.c
+++ b/kernel/trace/trace_events_trigger.c
@@ -514,6 +514,8 @@ clear_event_triggers(struct trace_array *tr)
 		list_for_each_entry_safe(data, n, &file->triggers, list) {
 			trace_event_trigger_enable_disable(file, 0);
 			list_del_rcu(&data->list);
+			if (data->cmd_ops->trigger_type == ETT_EVENT_HIST)
+				hist_put_synth_event(file);
 			if (data->ops->free)
 				data->ops->free(data);
 		}
-- 
2.53.0

