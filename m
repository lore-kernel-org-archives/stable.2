Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796586217;
	b=WzhNQ+KMdBFI11BzyhZ8ITKwDFm6/R2DxBhR8BOvLHLra151psIryzRXeQgeBSwZS0xd
	 UsbCDd6adHfHFL9dOPNutXj4GY0K2Ev6n+c9XoRuotOf/4nCnp83QhGTyuCLhIZ/jgP/o
	 9CdcNbcE1xhUXMag+TH3kRNV1Ue635gz1AKGqAmY2f6Bo1G0xOyv1tOhf5nGpGmh+We2z
	 tbusNvsDZyhXNsz8tcw6FZxpz1Yy+Tau4dHnkH6+BIzhDgnpGVvdaewsporTorJSJ+fZF
	 wgyjexg+4eicCZ85E8+gCEkVBql17VUHxpzuYW/1DldxNueLQ3NJgZ+vtZfn7STFKoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796586217;
	h=Received:DKIM-Signature:Received:Message-ID:User-Agent:Date:From:To:
	 Cc:Subject:References:MIME-Version:Content-Type;
	bh=HVDb+b1wlWuhscBl1HQb+mO8rhwaLVT37lhq6Ftdu7U=;
	b=pW9Lbe+duTOj/SR3jpgPFiujmkw4MVws2QNmdrw3pGN8oGH6zLQIzZfTB19J+vSUBabe
	 bSJoiWS2UChbU/5EbCtQNs8E8K7Lc1w1FsIPuKUSYMOpaOJzims7QhU9JnEV3AgbSzTlC
	 K087OG56+gMaCYyi6DOwSRtJV5rPTkzrqBh+HpoDus80vxJcNC6atL2OMtZFzanM8GZuo
	 EuDwqAhQ/z/njavgJuXs3si/H2L0VE5mIt1lL/rks7DVEC3zJrOxiK7/QxYwvph6Nz6O2
	 G62OgbK42AoY2nxMJIZHpAFcUs5K8RRbD24oQLw6+LR/zjQRl4Ve1SZHM3XuAp55YLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H63biH3J;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB0EC606A681;
	Sun,  6 Dec 2026 19:43:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H63biH3J
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9E54E1F0093B;
	Sun,  6 Dec 2026 19:43:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796586217;
	bh=HVDb+b1wlWuhscBl1HQb+mO8rhwaLVT37lhq6Ftdu7U=;
	h=Date:From:To:Cc:Subject:References;
	b=H63biH3JEWFQ9HUC4b2wgSX9KarCZTc8Uib2qsSGuqKHvEGALuEdpGtodpqny49Nv
	 bDuo24M181HhHp7R1jp8N/QRHeoRYC4gK+QoVDpjyeNfR0qRpB2/XFy5V84qaac4yJ
	 Qy24y3Rlm9D4oUtXeAjhZ12+K2Ove7jbeOQ9RTxBHCzm37V30QMfYCdgQvrnkWn2Tr
	 THkU+R7w+yFsgEvVjzZ2uIOzqnRbcy2BTxDn+za1iAQt95A99sMrHVXGeIPHI4V+u4
	 C0pkN9txg39xstpM3oVjEyM9ihr3kCmwrmYnFyQTurBZ51L5YJCUrsqg7K++7D0v94
	 6MQeGi9A0M3hA==
Received: from rostedt by gandalf with local (Exim 4.100.1)
	(envelope-from <rostedt@kernel.org>)
	id 1xaI92-000000009Ue-4Ahk;
	Sun, 06 Dec 2026 14:43:36 -0500
Message-ID: <20261206194336.805314739@kernel.org>
User-Agent: quilt/0.69
Date: Sun, 06 Dec 2026 14:43:16 -0500
From: Steven Rostedt <rostedt@kernel.org>
To: linux-kernel@vger.kernel.org
Cc: Masami Hiramatsu <mhiramat@kernel.org>,
 Mark Rutland <mark.rutland@arm.com>,
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 stable@vger.kernel.org
Subject: [for-linus][PATCH 3/4] tracing: Return EOF on empty readonly instances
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

Commit 2c79da099aac ("tracing: Make the backup instance non-reusable")
marked backup instances with TRACE_ARRAY_FL_RDONLY so that no new events
can ever be written to them.

However, when no data is available and update_last_data_if_empty()
returns false, blocking pipe readers still hang indefinitely in
wait_on_pipe() / ring_buffer_wait(), non-blocking readers return -EAGAIN
as if more events might arrive later, and poll() waits indefinitely (or
fails to report readable when unread data is below buffer_percent). This
happens in several cases:

- Reading a per-CPU trace_pipe or trace_pipe_raw on a CPU whose buffer
  is empty while another CPU still holds previous-boot data.

- Calling splice() on trace_pipe or trace_pipe_raw when the CPU buffer
  is empty or only contains a partial commit page (which cannot be
  spliced as a full sub-buffer).

- Reading an empty readonly instance after TRACE_ARRAY_FL_LAST_BOOT has
  already been cleared (for example, while another file descriptor still
  keeps the backup instance alive).

- Issuing a blocking TRACE_MMAP_IOCTL_GET_READER ioctl on a readonly
  trace_pipe_raw file.

Check trace_array_is_readonly() before the non-blocking checks and
blocking waits in the pipe read, splice, and mmap reader ioctl paths so
they return EOF (or -ENODEV for the ioctl) instead of blocking or
returning -EAGAIN. Also call update_last_data_if_empty() on the splice
EOF paths so draining a backup instance via splice() schedules
autoremove, and return EPOLLIN | EPOLLRDNORM in trace_poll() for
readonly instances since their buffers are static.

Cc: stable@vger.kernel.org
Fixes: 2c79da099aac ("tracing: Make the backup instance non-reusable")
Link: https://patch.msgid.link/179636442070.1289712.13693367599119586413.stgit@mhiramat.c.googlers.com
Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
Signed-off-by: Steven Rostedt <rostedt@goodmis.org>
---
 kernel/trace/trace.c | 25 +++++++++++++++++++------
 1 file changed, 19 insertions(+), 6 deletions(-)

diff --git a/kernel/trace/trace.c b/kernel/trace/trace.c
index e657b01fca37..918cc463b23f 100644
--- a/kernel/trace/trace.c
+++ b/kernel/trace/trace.c
@@ -5346,8 +5346,8 @@ trace_poll(struct trace_iterator *iter, struct file *filp, poll_table *poll_tabl
 {
 	struct trace_array *tr = iter->tr;
 
-	/* Iterators are static, they should be filled or empty */
-	if (trace_buffer_iter(iter, iter->cpu_file))
+	/* Iterators and readonly instances are static, they are filled or empty */
+	if (trace_buffer_iter(iter, iter->cpu_file) || trace_array_is_readonly(tr))
 		return EPOLLIN | EPOLLRDNORM;
 
 	if (tr->trace_flags & TRACE_ITER(BLOCK))
@@ -5376,6 +5376,13 @@ static int tracing_wait_pipe(struct file *filp)
 
 	while (trace_empty(iter)) {
 
+		if (update_last_data_if_empty(iter->tr))
+			return 0;
+
+		/* Readonly instances can never receive new events. */
+		if (trace_array_is_readonly(iter->tr))
+			return 0;
+
 		if ((filp->f_flags & O_NONBLOCK)) {
 			return -EAGAIN;
 		}
@@ -5464,9 +5471,6 @@ tracing_read_pipe(struct file *filp, char __user *ubuf,
 	}
 
 waitagain:
-	if (update_last_data_if_empty(iter->tr))
-		return 0;
-
 	sret = tracing_wait_pipe(filp);
 	if (sret <= 0)
 		return sret;
@@ -7166,6 +7170,9 @@ ssize_t tracing_buffers_read(struct file *filp, char __user *ubuf,
 			if (update_last_data_if_empty(iter->tr))
 				return 0;
 
+			if (trace_array_is_readonly(iter->tr))
+				return 0;
+
 			if ((filp->f_flags & O_NONBLOCK))
 				return -EAGAIN;
 
@@ -7385,6 +7392,12 @@ ssize_t tracing_buffers_splice_read(struct file *file, loff_t *ppos,
 		if (woken)
 			goto out;
 
+		if (!iter->snapshot && update_last_data_if_empty(iter->tr))
+			goto out;
+
+		if (trace_array_is_readonly(iter->tr))
+			goto out;
+
 		ret = -EAGAIN;
 		if ((file->f_flags & O_NONBLOCK) || (flags & SPLICE_F_NONBLOCK))
 			goto out;
@@ -7417,7 +7430,7 @@ static long tracing_buffers_ioctl(struct file *file, unsigned int cmd, unsigned
 	int err;
 
 	if (cmd == TRACE_MMAP_IOCTL_GET_READER) {
-		if (!(file->f_flags & O_NONBLOCK)) {
+		if (!(file->f_flags & O_NONBLOCK) && !trace_array_is_readonly(iter->tr)) {
 			err = ring_buffer_wait(iter->array_buffer->buffer,
 					       iter->cpu_file,
 					       iter->tr->buffer_percent,
-- 
2.53.0
