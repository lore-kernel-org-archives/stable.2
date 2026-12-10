Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796929742;
	b=doVDszJCeGyovWbr5aKtzkY+4fWKljlEWebkeM3h5I7Aahay03t3VfKbNVSwLwOiJ/9S
	 G0jJ/6VfLZh/P5VCMZDJolUPuckQV9uf/M+k+6/XiuCatHumNSA7GzfYnto5KF4dykQ3P
	 ZppXdYNjiC+S3vQvpx2ChSnKx8JFUGpPCdP/IwaCkCzA0ttJJBsI3JqrKLsDIYzZFbchL
	 V5jMCSOQR7Iuh3spcDhwNoFnho5Ie0UibfmGOxvHjTH7X0imezOznz2JK1qIbTXYUmnit
	 6mDGn0FseTOKfmiZV+4G03hohdstk+xd6bZXrmT+7J7x4l1UJqpZAOsFbxPBuYEDbww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796929742;
	h=Received:DKIM-Signature:Received:Message-ID:User-Agent:Date:From:To:
	 Cc:Subject:References:MIME-Version:Content-Type;
	bh=c0TNHtHfkrtuyKnotoknKn6XudxSMNLxzj30Z5o/O3A=;
	b=O4zlOn14X16vY3SAT5BynUJk4jRwKIU7Ls8XsBxfsbM3WkA6NZIVTHhq5bS0y4IxQaMF
	 s++4DNoxOMtEJi37Ku8bxb/suj2Y74fbgv9GjakeiGSM1VZqZ0sBCFgj1qSYr4QcNCb6w
	 Ond2pH4V3nChcNoEt7NYz+LbftCLq0lZnlJEoqRyRcxYg3I7IdiDpV0jHmqP0VQVvvMS7
	 kO97HohAOQRBYEbNUT8frLSTfy9wsIJs0Y5IREoWGrVCdZofRcUC3x8WcF4zzPqZ13XuU
	 hi6iP3Q2ZS3FYJMrJ2Le4p81DcFPI1RZlLDWFkSbviUBr+dRHs3wYi56Hx94rZIPndQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MHot8SZ+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E853E606A31D;
	Thu, 10 Dec 2026 19:09:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MHot8SZ+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 924101F00A04;
	Thu, 10 Dec 2026 19:09:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796929741;
	bh=c0TNHtHfkrtuyKnotoknKn6XudxSMNLxzj30Z5o/O3A=;
	h=Date:From:To:Cc:Subject:References;
	b=MHot8SZ+sGzJUZMCj36wZRzpAUjSThPF4SBx+fge1kqbczAPGoZ4BRH+qdGa7YHyy
	 oNV/+nR7WmFNoWdtVOi41BtWHMazna8RI2LAullq1ynwFhOw8UccMypJZyKAQ/Xb2Y
	 NWqnc+VH5YTfaQtBQ/d7007yrI0izUfpnpAaZbqGLj18tbTk7nRFcIxnfeo2AlQYWQ
	 QnWyxdOiODJ8KSqBlHzt71pWPKEXRHp/KiSU4Q3iC403FKytcvBlq1SPVNH7GTphWV
	 3hEBJzBMO4xR7pdB5JeJG4G1wTxZTV3uzFuvM0nPOQn/pd4nFjwNTojhpa1/WzqWxD
	 rmV8dXK0Hnj6g==
Received: from rostedt by gandalf with local (Exim 4.100.3)
	(envelope-from <rostedt@kernel.org>)
	id 1xbjVk-00000004BCb-3lN5;
	Thu, 10 Dec 2026 14:09:00 -0500
Message-ID: <20261210190900.722378580@kernel.org>
User-Agent: quilt/0.69
Date: Thu, 10 Dec 2026 14:08:12 -0500
From: Steven Rostedt <rostedt@kernel.org>
To: linux-kernel@vger.kernel.org
Cc: Masami Hiramatsu <mhiramat@kernel.org>,
 Mark Rutland <mark.rutland@arm.com>,
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 stable@vger.kernel.org,
 David Carlier <devnexen@gmail.com>
Subject: [for-linus][PATCH 1/6] tracing: Do not cache the event across trace_pipe splice calls
References: <20261210190811.689824017@kernel.org>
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

From: David Carlier <devnexen@gmail.com>

tracing_fill_pipe_page() leaves iter->ent set when an event does not
fit, and the next splice prints it without looking it up again. The
reader page it points into can be freed in between, for instance by a
write to buffer_subbuf_size_kb.

Look the event up on every call under the reader locks and clear
iter->ent before dropping them.

Cc: stable@vger.kernel.org
Fixes: 3c56819b14b0 ("tracing: splice support for tracing_pipe")
Link: https://patch.msgid.link/20261204185056.207092-1-devnexen@gmail.com
Signed-off-by: David Carlier <devnexen@gmail.com>
Signed-off-by: Steven Rostedt <rostedt@goodmis.org>
---
 kernel/trace/trace.c | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/kernel/trace/trace.c b/kernel/trace/trace.c
index bfe405f1fbe9..a0b1d38b53e0 100644
--- a/kernel/trace/trace.c
+++ b/kernel/trace/trace.c
@@ -5627,14 +5627,20 @@ static ssize_t tracing_splice_read_pipe(struct file *filp,
 	if (ret <= 0)
 		goto out_err;
 
-	if (!iter->ent && !trace_find_next_entry_inc(iter)) {
+	trace_event_read_lock();
+	trace_access_lock(iter->cpu_file);
+
+	/*
+	 * An event that did not fit in the previous call was not consumed
+	 * so we look it up again in case the buffer changed in the meantime.
+	 */
+	if (!trace_find_next_entry_inc(iter)) {
+		trace_access_unlock(iter->cpu_file);
+		trace_event_read_unlock();
 		ret = -EFAULT;
 		goto out_err;
 	}
 
-	trace_event_read_lock();
-	trace_access_lock(iter->cpu_file);
-
 	/* Fill as many pages as possible. */
 	for (i = 0, rem = len; i < spd.nr_pages_max && rem; i++) {
 		spd.pages[i] = alloc_page(GFP_KERNEL);
@@ -5658,6 +5664,8 @@ static ssize_t tracing_splice_read_pipe(struct file *filp,
 		trace_seq_init(&iter->seq);
 	}
 
+	/* Do not keep a pointer into the ring buffer */
+	iter->ent = NULL;
 	trace_access_unlock(iter->cpu_file);
 	trace_event_read_unlock();
 	mutex_unlock(&iter->mutex);
-- 
2.53.0
