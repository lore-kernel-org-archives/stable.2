Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796385132;
	b=cbCsGQuo5IvRyktGVHpkAsnIpKaHv4k2TyhDCxuetzrvYq/rBudvsP+rxQ9PESf18gH+
	 FrcIhBrcqpKliZtpUaZTBGHQroClheYbLZz6KX0M1VmGvc83Q3+JY9mPOnK5nJ5YpRvJJ
	 /TRC4SU3KCcghNjVLozeyZJFqL6Pileq1gOhlptmnXelMSnOzJ6sHwFqqrgX8GWHe5vX+
	 pd/0au++jDdyqA7yw2wFmTDzauM7o7EXj/B0elIO+hcPedBlCT+BT+FYHx0n0SKzhOUgA
	 uq4wEW+NBS31P+qXrEJC/i5yOO5JxLYXrrJDQ1gAHzPQ5GjeXbB2VBD0w+ocJWIT9VA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385132;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Z+Yvl4gcIZK8Zqrq7/7zFGJBA8mkK/Sc1tEyZ6IuQEk=;
	b=eiKKbkzTDZzoJym+5MKLtSU2H5pmWgLekXcNiiLmIGT8q5I1xGSODW6fSlHpcD+Lzivo
	 DG1s3YFhBevKgvntgQszK/03IRf079FUj3XsUTPH60ytL91/it4qLiOUglbs1+HJdL9Qw
	 gxAqAmtPA7v1I7aPgHrfGvQteTrtnPnJotTknY2HNwNp1GLD6WxONmd6YQFpC2FS/YFZj
	 U/R4A9BGR4NiOtAN9pUBaKnqmqO4u3H+/FrmHRCqyAgyT93/PG1YH0fKWPoSzKyAQV1Re
	 bWGMs+CpfjSSlppKO8iI3E/SCBUg5OLl4OnwPFAAJO8YPsmHfqBFUcxPBOdzd+8AhLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mv0L3Hjv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10FF1606A322
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 11:52:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mv0L3Hjv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 11F6B1F00935;
	Fri,  4 Dec 2026 11:52:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796385131;
	bh=Z+Yvl4gcIZK8Zqrq7/7zFGJBA8mkK/Sc1tEyZ6IuQEk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mv0L3Hjv9ZrjAR0IHdS2dc/53ab2bajWTN7+rNTmV37WZvUsLU2jzyWR+RLY8ev2i
	 iOQGZiKhwWy7lW8uZ805IXk+o8sOd44b2F/6ud3N7p83LicvXOpNvmn3DyuKy+AunZ
	 PrqCy8K+jQnfp2tgfQ4vRJ26yKjqa9VqoZXtqTr32+5SMDU1AcD3KTgJsPqt587gi2
	 GoiR/X8RhYwTy/5+Lf2CdvYiME2L9uDcWZHZYTZoQPznMY1eUBbPTxlQ7Nbh3+D3Il
	 5BnSVjIhONQO7YvSRVyvrMSkTwpsjEDwDLYPfQvMLyOdMwm2PzxJm9Dn8S/YArR6VB
	 f9wauY+ou5GKg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	"Paul E. McKenney" <paulmck@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y 3/4] tracing: Use queue_rcu_work() to free filters
Date: Fri,  4 Dec 2026 06:52:06 -0500
Message-ID: <20261204115159.2856087-3-sashal@kernel.org>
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

From: Steven Rostedt <rostedt@goodmis.org>

[ Upstream commit 3aceaa539cfe3a2e62bd92e6697d9fae1c20c0be ]

Freeing of filters requires to wait for both an RCU grace period as well as
a RCU task trace wait period after they have been detached from their
lists. The trace task period can be quite large so the freeing of the
filters was moved to use the call_rcu*() routines. The problem with that is
that the callback functions of call_rcu*() is done from a soft irq and can
cause latencies if the callback takes a bit of time.

The filters are freed per event in a system and the syscalls system
contains an event per system call, which can be over 700 events. Freeing 700
filters in a bottom half is undesirable.

Instead, move the freeing to use queue_rcu_work() which is done in task
context.

Link: https://lore.kernel.org/all/9a2f0cd0-1561-4206-8966-f93ccd25927f@paulmck-laptop/

Cc: Masami Hiramatsu <mhiramat@kernel.org>
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Link: https://lore.kernel.org/20250609131732.04fd303b@gandalf.local.home
Fixes: a9d0aab5eb33 ("tracing: Fix regression of filter waiting a long time on RCU synchronization")
Suggested-by: "Paul E. McKenney" <paulmck@kernel.org>
Reviewed-by: Paul E. McKenney <paulmck@kernel.org>
Signed-off-by: Steven Rostedt (Google) <rostedt@goodmis.org>
Stable-dep-of: 5d4eeee1697e ("tracing/filters: Fix false success return in process_system_preds()")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/trace/trace_events_filter.c | 28 ++++++++++++++++++++--------
 1 file changed, 20 insertions(+), 8 deletions(-)

diff --git a/kernel/trace/trace_events_filter.c b/kernel/trace/trace_events_filter.c
index 5d20d84b0d28e..9eda4cf7223e6 100644
--- a/kernel/trace/trace_events_filter.c
+++ b/kernel/trace/trace_events_filter.c
@@ -1382,13 +1382,14 @@ struct filter_list {
 
 struct filter_head {
 	struct list_head	list;
-	struct rcu_head		rcu;
+	union {
+		struct rcu_head		rcu;
+		struct rcu_work		rwork;
+	};
 };
 
-
-static void free_filter_list(struct rcu_head *rhp)
+static void free_filter_list(struct filter_head *filter_list)
 {
-	struct filter_head *filter_list = container_of(rhp, struct filter_head, rcu);
 	struct filter_list *filter_item, *tmp;
 
 	list_for_each_entry_safe(filter_item, tmp, &filter_list->list, list) {
@@ -1399,9 +1400,20 @@ static void free_filter_list(struct rcu_head *rhp)
 	kfree(filter_list);
 }
 
+static void free_filter_list_work(struct work_struct *work)
+{
+	struct filter_head *filter_list;
+
+	filter_list = container_of(to_rcu_work(work), struct filter_head, rwork);
+	free_filter_list(filter_list);
+}
+
 static void free_filter_list_tasks(struct rcu_head *rhp)
 {
-	call_rcu(rhp, free_filter_list);
+	struct filter_head *filter_list = container_of(rhp, struct filter_head, rcu);
+
+	INIT_RCU_WORK(&filter_list->rwork, free_filter_list_work);
+	queue_rcu_work(system_wq, &filter_list->rwork);
 }
 
 /*
@@ -1500,7 +1512,7 @@ static void filter_free_subsystem_filters(struct trace_subsystem_dir *dir,
 	tracepoint_synchronize_unregister();
 
 	if (head)
-		free_filter_list(&head->rcu);
+		free_filter_list(head);
 
 	list_for_each_entry(file, &tr->events, list) {
 		if (file->system != dir || !file->filter)
@@ -2360,7 +2372,7 @@ static int process_system_preds(struct trace_subsystem_dir *dir,
 	return 0;
  fail:
 	/* No call succeeded */
-	free_filter_list(&filter_list->rcu);
+	free_filter_list(filter_list);
 	parse_error(pe, FILT_ERR_BAD_SUBSYS_FILTER, 0);
 	return -EINVAL;
  fail_mem:
@@ -2370,7 +2382,7 @@ static int process_system_preds(struct trace_subsystem_dir *dir,
 	if (!fail)
 		delay_free_filter(filter_list);
 	else
-		free_filter_list(&filter_list->rcu);
+		free_filter_list(filter_list);
 
 	return -ENOMEM;
 }
-- 
2.53.0

