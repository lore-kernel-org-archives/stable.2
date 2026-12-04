Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796385129;
	b=thsjXB1onNeyQY/RhyV+MFF22BVu5exZC8FgfA7fp3rGwRe+xcopkgWUewMSFDFClu8M
	 ode3zQQK4KcykCv7Tc5XfjorNQrfqV38SZUD77eai8oQlzg72mKFJJanoyFkEOrk/Tz20
	 9puvJrKIYOwVbEQTgJr4WOhpN6CfTSOB+aGeIE2rpeZZ1TrYmlI9ulon4Tuosdix8Rsjv
	 lav3mi2Uv6fn71+/5AJS1beZw4xjt+xUstdOzqYhAq/aG7cPkBumqBrswibIT+YBXy0+q
	 hq/80QXI3PQhk6lKVev3O3kO0X3b03IlYA5XX+Zgsn4gyLaS9/XWUvGXfINZGQN5Ehw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385129;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=QLclizFh2pHD2BDweHcFjdTrPxJRAz+5zVf4MlY+yhM=;
	b=JAapzmFFB7LNOxQ41GxqElNwLXhTj8Sv6b8TLcFbsH5CmkwcwGoBfD23d7cSKc96yv+b
	 S2KdNcBgrk/mgAaD82IjhmbyA826/7yLlsREb88GKXq2JbiapiXFqDBUvRgHuYE7FPfTs
	 aCWqZcTyJzYAYqa0nX3YDLiZZSJTHdHQbJKn1oL/ukX+Eyo1Frnbf6EIgXKm84oiAtmK2
	 OWufxAsJxkoWk5rhwDckbYIZw3pdLUJ5Fz7yACANhlsUj0IjdHU/elkDa4S4aOQUtuCRj
	 nlIZAWUyuO8Y/TaHQ6f2blW2lyvRYSmia+9M4jQHJ4bI49zbg+RpnxfgrUZ/wcwBY9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="owmB0hY/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83A8D606A32C
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 11:52:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=owmB0hY/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 565891F000C2;
	Fri,  4 Dec 2026 11:52:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796385129;
	bh=QLclizFh2pHD2BDweHcFjdTrPxJRAz+5zVf4MlY+yhM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=owmB0hY/anOaeuWUx8HyOMMHKbcyv2gzDs1Wmq89AeKBUN5zdajRJx7sQP1fpXrZm
	 lNHWFXWghPTsBWrLQXf9785BHAm6qJe/wwCF8tFhVGgYz0aabOe3WnRWGQB3ImD/yP
	 G1ZVoB8TXpk/4xFJAwDkNxEjEZ8mwCaAPkmQoggqgxLjLVsDNVBPIhyEh/zDhrf0JJ
	 otD7DNNOkv3nzMtX/2VEtnGUj0mDM1jgL4leXM9DsNZoS1/KxKKBb7PepgVVwWU7r/
	 m+7W22wV7nj1LIlfzXUOBdL7CknulXtYtf+rKVBiuFwipW/zWpvPtqcydvoCSsn653
	 8C4mIV9f+zC5g==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y 1/4] tracing: Switch trace_events_filter.c code over to use guard()
Date: Fri,  4 Dec 2026 06:52:04 -0500
Message-ID: <20261204115159.2856087-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120258-absence-failing-c4f3@gregkh>
References: <2026120258-absence-failing-c4f3@gregkh>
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

[ Upstream commit 076796f74eac6eec2da6168836ff6baa8d878297 ]

There are a couple functions in trace_events_filter.c that have "goto out"
or equivalent on error in order to release locks that were taken. This can
be error prone or just simply make the code more complex.

Switch every location that ends with unlocking a mutex on error over to
using the guard(mutex)() infrastructure to let the compiler worry about
releasing locks. This makes the code easier to read and understand.

Cc: Masami Hiramatsu <mhiramat@kernel.org>
Cc: Mark Rutland <mark.rutland@arm.com>
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: Andrew Morton <akpm@linux-foundation.org>
Cc: Peter Zijlstra <peterz@infradead.org>
Link: https://lore.kernel.org/20241219201346.200737679@goodmis.org
Signed-off-by: Steven Rostedt (Google) <rostedt@goodmis.org>
Stable-dep-of: 5d4eeee1697e ("tracing/filters: Fix false success return in process_system_preds()")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/trace/trace_events_filter.c | 23 +++++++----------------
 1 file changed, 7 insertions(+), 16 deletions(-)

diff --git a/kernel/trace/trace_events_filter.c b/kernel/trace/trace_events_filter.c
index 3191ad15ffada..46c0a18e5d696 100644
--- a/kernel/trace/trace_events_filter.c
+++ b/kernel/trace/trace_events_filter.c
@@ -2460,13 +2460,11 @@ int apply_subsystem_event_filter(struct trace_subsystem_dir *dir,
 	struct event_filter *filter = NULL;
 	int err = 0;
 
-	mutex_lock(&event_mutex);
+	guard(mutex)(&event_mutex);
 
 	/* Make sure the system still has events */
-	if (!dir->nr_events) {
-		err = -ENODEV;
-		goto out_unlock;
-	}
+	if (!dir->nr_events)
+		return -ENODEV;
 
 	if (!strcmp(strstrip(filter_string), "0")) {
 		filter_free_subsystem_preds(dir, tr);
@@ -2477,7 +2475,7 @@ int apply_subsystem_event_filter(struct trace_subsystem_dir *dir,
 		tracepoint_synchronize_unregister();
 		filter_free_subsystem_filters(dir, tr);
 		__free_filter(filter);
-		goto out_unlock;
+		return 0;
 	}
 
 	err = create_system_filter(dir, filter_string, &filter);
@@ -2489,8 +2487,6 @@ int apply_subsystem_event_filter(struct trace_subsystem_dir *dir,
 		__free_filter(system->filter);
 		system->filter = filter;
 	}
-out_unlock:
-	mutex_unlock(&event_mutex);
 
 	return err;
 }
@@ -2667,17 +2663,15 @@ int ftrace_profile_set_filter(struct perf_event *event, int event_id,
 	struct event_filter *filter = NULL;
 	struct trace_event_call *call;
 
-	mutex_lock(&event_mutex);
+	guard(mutex)(&event_mutex);
 
 	call = event->tp_event;
 
-	err = -EINVAL;
 	if (!call)
-		goto out_unlock;
+		return -EINVAL;
 
-	err = -EEXIST;
 	if (event->filter)
-		goto out_unlock;
+		return -EEXIST;
 
 	err = create_filter(NULL, call, filter_str, false, &filter);
 	if (err)
@@ -2692,9 +2686,6 @@ int ftrace_profile_set_filter(struct perf_event *event, int event_id,
 	if (err || ftrace_event_is_function(call))
 		__free_filter(filter);
 
-out_unlock:
-	mutex_unlock(&event_mutex);
-
 	return err;
 }
 
-- 
2.53.0

