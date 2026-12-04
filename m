Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796385826;
	b=b2ajp7eD2K3aB6BgtgI6wN5QGYio2tdlOZ5o9Cq7CFA5Jdzvk3JzoZfoV+1RcuJQH7cv
	 FCb+IJDqTORLfRqsU/Pzbi6pdCPHLoj4+dZPXKJ+G4hjhZMUtJtoCI83UUjvh9DeRI5Lw
	 9+VgNwdTvFl4mcZWlFF/Jd3CLHzo0h2tU1IBo5ECJ/o9ipMLrlPU6br0WvzYaTCy7Rs4H
	 aw9J8IcEOkd/M05EhcWlPgPIgW/HVA9kbo3rRN4SwqUB4iFhE7Zq6ehTZt6TtQsgVZytf
	 2kEl2nUTuzAf+x+xkB5Qo4FXGZ1JPc1jlL3RySyrG6QXJJvHj/atnzIJ3JMAK/PymIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385826;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=wMqbzNRSiAfvhkCNQ8Lyzddokk9lTQtDi46naYBsABE=;
	b=WrS28h9Oml1vQBNN6/Xf1NUSdFVjrTr24M0TCONPX/ArwcNzjdDdUanMtTtb5X6ObD7P
	 s/P9HEy0QQyfpFvnofgCD5kSLJ55voEdBotvqobZeT5sjaR0zb66Df3S5ix5JtEgrNO+3
	 0Fd9r8HHsMDBGpRWP+STDKhXbIC9BMs104+wP7abxrNA+7TjFj5HrVOpbxKwvhJbT4Zx4
	 O//areb+EC9MLkRIIFaxLfXA5NShhRwiawSAHAHaTlwQ0m0EJmEiWwY7Ybu6hQ4OChaea
	 uihL/mSOmacVujx0pLhRMiBcVLz4zqN9a1z6mB8fAn8iN19Bkf6ZTeS/spHLuTJGXtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H7EjmuGc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E39A606A339
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 12:03:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H7EjmuGc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3D33E1F000CE;
	Fri,  4 Dec 2026 12:03:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796385825;
	bh=wMqbzNRSiAfvhkCNQ8Lyzddokk9lTQtDi46naYBsABE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=H7EjmuGcA0F5eNIQkkbRle70/KOqVAYBNWhj3mnc2MdyWpARJvdNQmcS0b5pJfgWq
	 I+aYKHvjMOAxlXJgX9jIMvl+EexPsmN7PZ5QI7ChV9Qp+bKm0cpD4RTt7XNZo5//W1
	 sl0FC2xaLJizYw5lSZm+0KGNRBtSdSi7WYDnAO1aZ22edgT2LLIWXXRU2++2ak0i0o
	 WdJZJyMLn8Fpds9wJhavxSizKbx2i0PRtPh0IYFowiNd1yR4/5XRoKOSL/26l4tW4Z
	 7LVNeGtc1u2Pl0gtm/NpwVZFoOqsm/SeTJMPbDUT4quAhemmjwdCL90GgqZfol1pzi
	 j3qglwg94YMDw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: David Carlier <devnexen@gmail.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y] tracing: Drop the synthetic event ref when clearing hist triggers
Date: Fri,  4 Dec 2026 07:03:43 -0500
Message-ID: <20261204120322.2908974-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120254-paternal-dimmer-9ae7@gregkh>
References: <2026120254-paternal-dimmer-9ae7@gregkh>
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
[ sashal: Added the upstream hist_put_synth_event() call before the tree's existing data->ops->free(data) in clear_event_triggers(), since free is not reached through cmd_ops here. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/trace/trace.h                |  2 ++
 kernel/trace/trace_events_hist.c    | 20 +++++++++++++-------
 kernel/trace/trace_events_trigger.c |  2 ++
 3 files changed, 17 insertions(+), 7 deletions(-)

diff --git a/kernel/trace/trace.h b/kernel/trace/trace.h
index 640257a8405d7..935d9077d71a1 100644
--- a/kernel/trace/trace.h
+++ b/kernel/trace/trace.h
@@ -1599,9 +1599,11 @@ extern const struct file_operations event_inject_fops;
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
index 0975d59cac2d1..41a896d334507 100644
--- a/kernel/trace/trace_events_hist.c
+++ b/kernel/trace/trace_events_hist.c
@@ -6725,6 +6725,17 @@ static bool hist_trigger_check_refs(struct event_trigger_data *data,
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
@@ -6780,7 +6791,6 @@ static void hist_unreg_all(struct trace_event_file *file)
 {
 	struct event_trigger_data *test, *n;
 	struct hist_trigger_data *hist_data;
-	struct synth_event *se;
 
 	lockdep_assert_held(&event_mutex);
 
@@ -6793,9 +6803,7 @@ static void hist_unreg_all(struct trace_event_file *file)
 			list_del_rcu(&test->list);
 			trace_event_trigger_enable_disable(file, 0);
 
-			se = find_synth_event_call(file->event_call);
-			if (se)
-				se->ref--;
+			hist_put_synth_event(file);
 
 			update_cond_flag(file);
 			if (hist_data->enable_timestamps)
@@ -6910,9 +6918,7 @@ static int event_hist_trigger_parse(struct event_command *cmd_ops,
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
index 3ef1fe15493d3..304ad15c8866b 100644
--- a/kernel/trace/trace_events_trigger.c
+++ b/kernel/trace/trace_events_trigger.c
@@ -516,6 +516,8 @@ clear_event_triggers(struct trace_array *tr)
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

