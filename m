Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915845;
	b=TbgNojrrcZYFnwBYdKFTLXkCkUHquIY5l9HrtuLn3oCnzV0kMqPUs7iimF8n2hLfGWHO
	 UGWeJEJwBcNkLMfcGyMI3t/tzZS0DewYQvAaxe6dACNpRmSebSOcnuWy5xMrI/4ZUGwmL
	 nbNt2mbAKLPpfMkTT159iyx+rUQCBcxjp07rnwJlNQWUxy3LT2uE97g+3lubbK4MXVmBE
	 7CHFVy3zP3nKqLkMvsm6Wh2AaOPehaZKgxegjQBAQH+9hcqF4qq8EnAGs0VV2sLMh0X0x
	 b7NzWKqD/EWC6qbOdJvENgEFgEzDnwSWuJU4cwtMmlifbwb2gMvBMC+qurhD+Y1tCHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915845;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=dCz4aX/r1/HegvOgdV4VVagxNqz7dgoOi6QFMzmL2rQ=;
	b=LEonOS71yUyfKwNmLc2IlmUJ+62tUhrZJN+xoySPeDrKM7NOSn0csL+gUWgiPLO9Q4mM
	 DfguDR2YtDxnzoSCz8XGRA4SKViefCRQqUAUF6HOwLAH7l7GJznyEk9q1cy4WkcWp/IQM
	 ktwG5zmQLhhTEkTYyzgHHzTcpacNJYAWPNSNIbn0+iGYBq7r9hSJLbENV51FBJ0YBWf2H
	 1x0TW2V9hYNxhbsSxYJJM3C3B4ID2uMlbg2FR31l7kAxuSxAwcMva0RYY9hN+dd/f3503
	 Iz2o+ZcrzTiyw+FyOi+BJrW4SDd+QXxISkylBVzj6UJkg7Gq0RXXR7YTeJsc8pEAkXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HLvqwqlQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5241D606A33A
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 15:17:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HLvqwqlQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 95FB81F00936;
	Thu, 10 Dec 2026 15:17:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796915845;
	bh=dCz4aX/r1/HegvOgdV4VVagxNqz7dgoOi6QFMzmL2rQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HLvqwqlQ6fm6CHP3zpkEEgjT0gwfO6hfOuuw+R0HjVHhB6DUA32eR1t6kVLLrUZEu
	 owNsNf6s6QAZ1Q+XZzAl283aFBk2Ni93rVaLhydwaBhDZXrGdOI6oGnHdb5ZtojX3y
	 IkKWYos2k4+ETlseE9vkENgVudlX/dOlWI4lUBEU1TUZ5cTa4QVwgIV8gq2JbruH/B
	 ck57eRHlDNLkiGXJVcQ6YuDCZb0qPtVhGhU1dVztmhI4TCUUUKPeKPp6MvStNP6uvs
	 NZG9uXIEnVgIOKB6TF2xznbrAIPnM4AqRqFU4AVVuQeWiLB6UcOPKYbEYsZPs/suUf
	 QtPOhtjn3XBSA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y] tracing: Hold file reference in splice buffer_ref
Date: Thu, 10 Dec 2026 10:17:23 -0500
Message-ID: <20261210151704.3381682-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121026-outsell-eskimo-86f2@gregkh>
References: <2026121026-outsell-eskimo-86f2@gregkh>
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

[ Upstream commit b26dd76962f7f80947e7b346e2e479a3d7b2953d ]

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
[ sashal: Adjusted the patch context to match buffer_ref's existing void *page field in place of the upstream rpage wrapper. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/trace/trace.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/kernel/trace/trace.c b/kernel/trace/trace.c
index 1d9625a95cc8e..0a46d31fe71d7 100644
--- a/kernel/trace/trace.c
+++ b/kernel/trace/trace.c
@@ -42,6 +42,7 @@
 #include <linux/panic_notifier.h>
 #include <linux/kmemleak.h>
 #include <linux/poll.h>
+#include <linux/file.h>
 #include <linux/nmi.h>
 #include <linux/fs.h>
 #include <linux/trace.h>
@@ -8316,6 +8317,7 @@ static int tracing_buffers_release(struct inode *inode, struct file *file)
 }
 
 struct buffer_ref {
+	struct file		*file;
 	struct trace_buffer	*buffer;
 	void			*page;
 	int			cpu;
@@ -8327,6 +8329,7 @@ static void buffer_ref_release(struct buffer_ref *ref)
 	if (!refcount_dec_and_test(&ref->refcount))
 		return;
 	ring_buffer_free_read_page(ref->buffer, ref->cpu, ref->page);
+	fput(ref->file);
 	kfree(ref);
 }
 
@@ -8441,6 +8444,7 @@ tracing_buffers_splice_read(struct file *file, loff_t *ppos,
 			break;
 		}
 
+		ref->file = get_file(file);
 		page = virt_to_page(ref->page);
 
 		spd.pages[i] = page;
-- 
2.53.0

