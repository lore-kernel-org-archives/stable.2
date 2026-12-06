Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796586217;
	b=X+8M8jJUfUDC4PqqkY4/cLbkNzKPbTPqR3m4P4QLZg/bsI+A7pInDDOSQ2vVfRmX8CD4
	 I26yVhNKmC/GJ4FQYJPDwYCuiZMe/ElY88CqRxDLxRX3xL3FKk6cWO84sv4+wEVSlpOeA
	 QCcN9n+28snBcRZmy5p4kx7T5hA/z+PMRiHuXXHzco1BpZyIgcL670jFJnMOQqD3e7n3e
	 EnCn/pzj23jMiJi2htGXA/G3AKDnCRg1YII83hGuPRXvQCvPakow2o3Ixu8t+3BYwwq8v
	 Mo0UqORs7XqWZaX0lZOutVFNsf3Az3+2bxrusvZgLC1R+40/SyBsPBLhgwdn8MX83/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796586217;
	h=Received:DKIM-Signature:Received:Message-ID:User-Agent:Date:From:To:
	 Cc:Subject:References:MIME-Version:Content-Type;
	bh=EkpRfTBO0zWJvxMa90oiUek967ZtUiSGgzQxyfBZZPI=;
	b=f4trS/e6FncAnQcYNMLPgZKnH1yIbjkbBkCfQwIbxis0DmIvKqLO52PTkt9wvoO0am1l
	 gzB+IBdKkuu3rjiCdmxyNWIhhDF8ERCRjgh0neQ7IQ4TQ6/Mds2QtfJML574niNgDAs/g
	 TRzWJ/bFE3wEcbY6coJxvNAv3TqK5vKLcMJL0niDLH47iFeZWQ/vrg3ZQost3U2wcgch+
	 BFDqwaX2foPRkavlQuVoC+bbGLXLBdPsMmahlhGhBh505h1JSpvdzdxhZjKCJYAcSpmoG
	 uqVTZjLhr46W2lWOGb5VVhJiKXBHHSFFW4SVRvT+pvozElMvvGr6V3wD/qVOY3+YZ3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DnxsfdiU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AA30606A339;
	Sun,  6 Dec 2026 19:43:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DnxsfdiU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 77A911F00A11;
	Sun,  6 Dec 2026 19:43:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796586217;
	bh=EkpRfTBO0zWJvxMa90oiUek967ZtUiSGgzQxyfBZZPI=;
	h=Date:From:To:Cc:Subject:References;
	b=DnxsfdiUMwx00AvD8nmiqyJyvS/1QT7bqd7o599gy7PNJnVWMLsKpPHKZ64LbhtT+
	 kR+k/muNWvnIgJrXVayK2ucmr7lBJFmz/6oxPMYQU9Eu1olqm4wJ4ulbSL9wnx3cnk
	 uWdIibByH79g98vT+X0ICyVGN52uNi6QsAw//y+6bZq1rvZUSLuh0HpCtvRXMUEWPB
	 21MfxPVH9VpiGDxnMcoq/I9oCmeJrIXIgSolzw80t1M4LvjYSx8xlaQW3BdUQcHFgg
	 ljyhoM0sWNP0xA1rcIE4tfcmCE9c4GeA96dqNIgOWKvkMvLYW3J1mDCJ2MbWcP1lQ0
	 zzrdCViRr/KIw==
Received: from rostedt by gandalf with local (Exim 4.100.1)
	(envelope-from <rostedt@kernel.org>)
	id 1xaI92-000000009U6-3I4t;
	Sun, 06 Dec 2026 14:43:36 -0500
Message-ID: <20261206194336.593007197@kernel.org>
User-Agent: quilt/0.69
Date: Sun, 06 Dec 2026 14:43:15 -0500
From: Steven Rostedt <rostedt@kernel.org>
To: linux-kernel@vger.kernel.org
Cc: Masami Hiramatsu <mhiramat@kernel.org>,
 Mark Rutland <mark.rutland@arm.com>,
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 stable@vger.kernel.org
Subject: [for-linus][PATCH 2/4] tracing: Hold file reference in splice buffer_ref
References: <20261206194313.417562191@kernel.org>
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

From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>

tracing_buffers_splice_read() stores a raw pointer to
iter->array_buffer->buffer in each struct buffer_ref attached to the pipe
buffers, and buffer_ref_release() later dereferences ref->buffer in
ring_buffer_free_read_page() when the pipe drains or closes.

However, struct buffer_ref does not hold a reference to the source file
(and thus the owning struct trace_array). If the trace_pipe_raw file
descriptor is closed while spliced pages are still sitting in the pipe
and the trace instance is then destroyed (via manual rmdir or backup
instance autoremove), ring_buffer_free_read_page() dereferences the freed
trace_buffer, causing a use-after-free.

Store a get_file(file) reference in struct buffer_ref for each spliced
page and release it via fput() in buffer_ref_release() after
ring_buffer_free_read_page(). Holding the file reference keeps the
trace_array (including tr->trace_ref, so tracer switches and instance
removal return -EBUSY until the pipe drains) and its ring buffer alive
without taking trace_types_lock on the splice data path.

Cc: stable@vger.kernel.org
Fixes: 73a757e63114 ("ring-buffer: Return reader page back into existing ring buffer")
Link: https://patch.msgid.link/179636441309.1289712.3872630578310009929.stgit@mhiramat.c.googlers.com
Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
Signed-off-by: Steven Rostedt <rostedt@goodmis.org>
---
 kernel/trace/trace.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/kernel/trace/trace.c b/kernel/trace/trace.c
index f153ffedb9d2..e657b01fca37 100644
--- a/kernel/trace/trace.c
+++ b/kernel/trace/trace.c
@@ -42,6 +42,7 @@
 #include <linux/init.h>
 #include <linux/panic_notifier.h>
 #include <linux/poll.h>
+#include <linux/file.h>
 #include <linux/nmi.h>
 #include <linux/fs.h>
 #include <linux/trace.h>
@@ -7228,6 +7229,7 @@ int tracing_buffers_release(struct inode *inode, struct file *file)
 }
 
 struct buffer_ref {
+	struct file			*file;
 	struct trace_buffer		*buffer;
 	struct buffer_data_read_page	*rpage;
 	int				cpu;
@@ -7239,6 +7241,7 @@ static void buffer_ref_release(struct buffer_ref *ref)
 	if (!refcount_dec_and_test(&ref->refcount))
 		return;
 	ring_buffer_free_read_page(ref->buffer, ref->cpu, ref->rpage);
+	fput(ref->file);
 	kfree(ref);
 }
 
@@ -7357,6 +7360,7 @@ ssize_t tracing_buffers_splice_read(struct file *file, loff_t *ppos,
 			break;
 		}
 
+		ref->file = get_file(file);
 		page = virt_to_page(ring_buffer_read_page_data(ref->rpage));
 
 		spd.pages[i] = page;
-- 
2.53.0
