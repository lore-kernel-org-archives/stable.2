Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796307478;
	b=dGhkJqeSi5aSzMMpQQnf7Pq72jwrg81E/0uHGzah7PQbu6E60rMq2TqsxKhgWzIj8iep
	 U/SApqilGpdM2Jr1tIRS9qGH9AF3KJakeE+MrRnBrAah7pEUt7Ocbws6HZjoOZi5Ojc3s
	 mYlnptsztLwWU5jfAi+JOtgZYU4tC75tZe3H/3opBYAHQc740NXswWTXKgUGq2Wv0ImGy
	 /c1XQcZkHCi2c74waR4lIzd44q4PJZlxHFDJiTeChYzVunL5N48wnW+jmGgEanUYkaVJT
	 fPguLIH/tv22DpfUw0Oto+scZ9aDcQwytRfocaiZv0d2Dx3fWmxnNqxL/hM8JF2lhuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796307478;
	h=Received:DKIM-Signature:Received:Message-ID:User-Agent:Date:From:To:
	 Cc:Subject:References:MIME-Version:Content-Type;
	bh=OPEqBPY32DhV1JV1LU7LTBBZWVeRFVEeeykLqdssNfI=;
	b=eRMudVmk3cU9tKWLCZx+KCNbgN1W/SicEb5UNXELPro6512KCA83gIvPgQUfOyH3DFSu
	 7Z9hVq4ihAFeF8sgIYajz8zrkobBEPm3YAOWX7dFneaQP4K0V7iN1ZyVDeG4P5L/BNHO/
	 ULSWC9Qb9MG4WEBzIkl8vCoAR+Ylq6DFswB9YCLcydYnw2CitukZG9Eun+2tD0tzJ9zId
	 P0bnndAkOj+fQGtzPJVN66B+GfcDs6l7eWmkQ4rZYbNHnFBb4NHh4BpVCS7DOxrxHP2jS
	 6PAm85c3ijq4W/rvIIiaQxdEnhB3OdkXN+IdmPOYWlZvtMxdmWiRxMhHEHT1TmPCjTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eioWta4h;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 439AA606A68E;
	Thu,  3 Dec 2026 14:17:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eioWta4h
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0A9081F0089A;
	Thu,  3 Dec 2026 14:17:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796307478;
	bh=OPEqBPY32DhV1JV1LU7LTBBZWVeRFVEeeykLqdssNfI=;
	h=Date:From:To:Cc:Subject:References;
	b=eioWta4hNT7Mll2Ao/54twycOS6xWzSn9TCjhQR7zDxvkuDV/B7pYQpa8KM/ItADv
	 GwU4yZbuPF0lTYvEUtyLkpALcGGqsRMT5IBWlsurzWJ/LZ3HOQGjg4LozB1Z+jN7Bx
	 7wv/I6qM3ot9/kZPTiEqUeIZNzX8JeQ/d5eG/F862WX9O9kgolD2T8bxfS+S9JmNZ2
	 4cGN925MG1ye++FTJhjOp1O0bzdZaaH00W+E/SbrNdbic1qappWlkZD8URtF9XMou8
	 YBQP3oPDeLpcc/Mjnj5TFIjC6n2Nq5aIaj46CBiZzO1ne45Vzy0PLkmavJvmeHbX+g
	 5dtQ9AY81ml8w==
Received: from rostedt by gandalf with local (Exim 4.100.1)
	(envelope-from <rostedt@kernel.org>)
	id 1xZ7dF-0000000C24h-1d2R;
	Thu, 03 Dec 2026 09:17:57 -0500
Message-ID: <20261203141757.190733952@kernel.org>
User-Agent: quilt/0.69
Date: Thu, 03 Dec 2026 09:17:31 -0500
From: Steven Rostedt <rostedt@kernel.org>
To: linux-kernel@vger.kernel.org
Cc: Masami Hiramatsu <mhiramat@kernel.org>,
 Mark Rutland <mark.rutland@arm.com>,
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 stable@vger.kernel.org,
 Antoine Tenart <atenart@kernel.org>
Subject: [for-linus][PATCH 6/8] tracing: Free all event filters after RCU synchronization
References: <20261203141725.845506016@kernel.org>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8

From: Steven Rostedt <rostedt@goodmis.org>

The global functions free_event_filter() and ftrace_profile_free_filter()
do not wait the full tracepoint synchronization needed before freeing a
filter. That is, if a tracepoint was activated and disabled, there could
still be an in-flight reading of the tracepoint that accesses the filter.
If the filter is freed before that RCU synchronization, it could cause a
use-after-free bug.

Most of the filter freeing code uses a delay_free_filter() call or uses a
try_delay_free_filter() to wait for the synchronization period to finish
before freeing the filters.

The try_delay_free_filter() allocates a temporary list object to use to
hold the filters to attach to the RCU and work queue callbacks. If the
allocation fails, it simply calls the trace RCU synchronization needed in
the function (causing the caller to wait).

Since filters are only created when used there's no reason to create a
separate descriptor to hold the RCU and work queue fields. Just add them
to the struct event_filter structure and then use the filter itself to
add it to the RCU lists for freeing. This means that the
try_delay_free_filter() call will always succeed.

Instead of having a separate item and list head descriptor for the freeing
of the filters, the event_filter itself is used. For freeing a list of
filters, use the first one as the list_head and attach the rest to that
filter and send that first one to the RCU function callbacks.

The try_delay_free_filter() is replaced with a free_filter_init() that
will initialize the filter->list to be an empty list and send it through
the delay logic.

Now update the free_event_filter() and the ftrace_profile_free_filter()
functions to use the new free_filter_init() so that their filters wait the
necessary duration before being freed. This also removes a lot of code and
makes it simpler.

Cc: stable@vger.kernel.org
Link: https://patch.msgid.link/20261201155010.3f9d268d@gandalf.local.home
Fixes: a9d0aab5eb33 ("tracing: Fix regression of filter waiting a long time on RCU synchronization")
Reported-by: Antoine Tenart <atenart@kernel.org>
Tested-by: Antoine Tenart <atenart@kernel.org>
Link: https://lore.kernel.org/linux-trace-kernel/20261126132830.14992-1-atenart@kernel.org/
Signed-off-by: Steven Rostedt <rostedt@goodmis.org>
---
 kernel/trace/trace.h               |   5 +
 kernel/trace/trace_events_filter.c | 153 +++++++++--------------------
 2 files changed, 54 insertions(+), 104 deletions(-)

diff --git a/kernel/trace/trace.h b/kernel/trace/trace.h
index 32997b58a8a0..45971e4be77e 100644
--- a/kernel/trace/trace.h
+++ b/kernel/trace/trace.h
@@ -1588,6 +1588,11 @@ struct prog_entry;
 struct event_filter {
 	struct prog_entry __rcu	*prog;
 	char			*filter_string;
+	struct list_head	list;
+	union {
+		struct rcu_head		rcu;
+		struct rcu_work		rwork;
+	};
 };
 
 struct event_subsystem {
diff --git a/kernel/trace/trace_events_filter.c b/kernel/trace/trace_events_filter.c
index 8023c83e0414..0666d12c2afd 100644
--- a/kernel/trace/trace_events_filter.c
+++ b/kernel/trace/trace_events_filter.c
@@ -1367,11 +1367,6 @@ static void __free_filter(struct event_filter *filter)
 	kfree(filter);
 }
 
-void free_event_filter(struct event_filter *filter)
-{
-	__free_filter(filter);
-}
-
 static inline void __remove_filter(struct trace_event_file *file)
 {
 	filter_disable(file);
@@ -1390,45 +1385,31 @@ static void filter_free_subsystem_preds(struct trace_subsystem_dir *dir,
 	}
 }
 
-struct filter_list {
-	struct list_head	list;
-	struct event_filter	*filter;
-};
-
-struct filter_head {
-	struct list_head	list;
-	union {
-		struct rcu_head		rcu;
-		struct rcu_work		rwork;
-	};
-};
-
-static void free_filter_list(struct filter_head *filter_list)
+static void free_filter_list(struct event_filter *filter_list)
 {
-	struct filter_list *filter_item, *tmp;
+	struct event_filter *filter_item, *tmp;
 
 	list_for_each_entry_safe(filter_item, tmp, &filter_list->list, list) {
-		__free_filter(filter_item->filter);
 		list_del(&filter_item->list);
-		kfree(filter_item);
+		__free_filter(filter_item);
 	}
-	kfree(filter_list);
+	__free_filter(filter_list);
 }
 
 static void free_filter_list_work(struct work_struct *work)
 {
-	struct filter_head *filter_list;
+	struct event_filter *filter_list;
 
-	filter_list = container_of(to_rcu_work(work), struct filter_head, rwork);
+	filter_list = container_of(to_rcu_work(work), struct event_filter, rwork);
 	free_filter_list(filter_list);
 }
 
 static void free_filter_list_tasks(struct rcu_head *rhp)
 {
-	struct filter_head *filter_list = container_of(rhp, struct filter_head, rcu);
+	struct event_filter *filter = container_of(rhp, struct event_filter, rcu);
 
-	INIT_RCU_WORK(&filter_list->rwork, free_filter_list_work);
-	queue_rcu_work(system_dfl_wq, &filter_list->rwork);
+	INIT_RCU_WORK(&filter->rwork, free_filter_list_work);
+	queue_rcu_work(system_dfl_wq, &filter->rwork);
 }
 
 /*
@@ -1437,43 +1418,25 @@ static void free_filter_list_tasks(struct rcu_head *rhp)
  * Instead of waiting for it, simply call these via the call_rcu*()
  * variants.
  */
-static void delay_free_filter(struct filter_head *head)
+static void delay_free_filter(struct event_filter *filter)
 {
-	call_rcu_tasks_trace(&head->rcu, free_filter_list_tasks);
+	if (!filter)
+		return;
+	call_rcu_tasks_trace(&filter->rcu, free_filter_list_tasks);
 }
 
-static void try_delay_free_filter(struct event_filter *filter)
+static void free_filter_init(struct event_filter *filter)
 {
-	struct filter_head *head;
-	struct filter_list *item;
-
-	head = kmalloc_obj(*head);
-	if (!head)
-		goto free_now;
-
-	INIT_LIST_HEAD(&head->list);
-
-	item = kmalloc_obj(*item);
-	if (!item) {
-		kfree(head);
-		goto free_now;
-	}
-
-	item->filter = filter;
-	list_add_tail(&item->list, &head->list);
-	delay_free_filter(head);
-	return;
+	if (!filter)
+		return;
 
- free_now:
-	/* Make sure the filter is not being used */
-	tracepoint_synchronize_unregister();
-	__free_filter(filter);
+	INIT_LIST_HEAD(&filter->list);
+	delay_free_filter(filter);
 }
 
-static inline void __free_subsystem_filter(struct trace_event_file *file)
+void free_event_filter(struct event_filter *filter)
 {
-	__free_filter(event_filter(file));
-	file->filter = NULL;
+	free_filter_init(filter);
 }
 
 static inline void event_set_filter(struct trace_event_file *file,
@@ -1492,47 +1455,33 @@ static void filter_free_subsystem_filters(struct trace_subsystem_dir *dir,
 					  struct event_filter *filter)
 {
 	struct trace_event_file *file;
-	struct filter_head *head;
-	struct filter_list *item;
-
-	head = kmalloc_obj(*head);
-	if (!head)
-		goto free_now;
+	struct event_filter *filter_list = NULL;
+	struct event_filter *efilter;
 
-	INIT_LIST_HEAD(&head->list);
+	if (filter) {
+		filter_list = filter;
+		INIT_LIST_HEAD(&filter->list);
+	}
 
 	list_for_each_entry(file, &tr->events, list) {
 		if (file->system != dir)
 			continue;
-		item = kmalloc_obj(*item);
-		if (!item)
-			goto free_now;
-		item->filter = event_filter(file);
-		list_add_tail(&item->list, &head->list);
-		event_clear_filter(file);
-	}
-
-	item = kmalloc_obj(*item);
-	if (!item)
-		goto free_now;
-
-	item->filter = filter;
-	list_add_tail(&item->list, &head->list);
 
-	delay_free_filter(head);
-	return;
- free_now:
-	tracepoint_synchronize_unregister();
+		efilter = event_filter(file);
+		if (!efilter)
+			continue;
 
-	if (head)
-		free_filter_list(head);
+		if (!filter_list) {
+			filter_list = efilter;
+			INIT_LIST_HEAD(&efilter->list);
+		} else {
+			list_add_tail(&efilter->list, &filter_list->list);
+		}
 
-	list_for_each_entry(file, &tr->events, list) {
-		if (file->system != dir || !file->filter)
-			continue;
-		__free_subsystem_filter(file);
+		event_clear_filter(file);
 	}
-	__free_filter(filter);
+
+	delay_free_filter(filter_list);
 }
 
 int filter_assign_type(const char *type)
@@ -2341,14 +2290,14 @@ static int process_system_preds(struct trace_subsystem_dir *dir,
 				char *filter_string)
 {
 	struct trace_event_file *file;
-	struct filter_list *filter_item;
 	struct event_filter *filter = NULL;
-	struct filter_head *filter_list;
+	struct event_filter *filter_list;
+	struct event_filter *efilter;
 	bool fail = true;
 	int ret = -ENOMEM;
 	int err;
 
-	filter_list = kmalloc_obj(*filter_list);
+	filter_list = kzalloc_obj(*filter_list);
 	if (!filter_list)
 		return -ENOMEM;
 
@@ -2377,18 +2326,16 @@ static int process_system_preds(struct trace_subsystem_dir *dir,
 			fail = false;
 		}
 
-		filter_item = kzalloc_obj(*filter_item);
-		if (!filter_item)
-			goto fail_mem;
-
-		list_add_tail(&filter_item->list, &filter_list->list);
 		/*
 		 * Regardless of if this returned an error, we still
 		 * replace the filter for the call.
 		 */
-		filter_item->filter = event_filter(file);
+		efilter = event_filter(file);
 		event_set_filter(file, filter);
 		filter = NULL;
+
+		if (efilter)
+			list_add_tail(&efilter->list, &filter_list->list);
 	}
 
 	if (fail)
@@ -2555,7 +2502,7 @@ int apply_event_filter(struct trace_event_file *file, char *filter_string)
 
 		event_clear_filter(file);
 
-		try_delay_free_filter(filter);
+		free_filter_init(filter);
 
 		return 0;
 	}
@@ -2578,9 +2525,7 @@ int apply_event_filter(struct trace_event_file *file, char *filter_string)
 			filter_disable(file);
 
 		event_set_filter(file, filter);
-
-		if (tmp)
-			try_delay_free_filter(tmp);
+		free_filter_init(tmp);
 	}
 
 	return err;
@@ -2630,7 +2575,7 @@ void ftrace_profile_free_filter(struct perf_event *event)
 	struct event_filter *filter = event->filter;
 
 	event->filter = NULL;
-	__free_filter(filter);
+	free_filter_init(filter);
 }
 
 struct function_filter_data {
@@ -3073,7 +3018,7 @@ static __init int ftrace_test_event_filter(void)
 
 		mutex_unlock(&event_mutex);
 
-		__free_filter(filter);
+		free_filter_init(filter);
 
 		if (test_pred_visited) {
 			printk(KERN_INFO
-- 
2.53.0
