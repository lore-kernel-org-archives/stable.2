Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796892568;
	b=aoyuR+VU8YQZQKfBIvfqb6/EY+JZGwaQyxuHo4vMqDGUHpRVgYoHkAlPCkeOWiP472Ev
	 C7AqfLLHx8G9C+zAVIzILWcPUEsSO2NCmO3DLC19InBs207vWkHO4Qi/2G+P23XInvTqF
	 5sG52nKGL69uQkhia24w5vPWwlw0WCAgGLXd2sMeH550KXnXDhK9AV1slfuDl72zIBc3O
	 Gx1MJOhPeLRwlfr0+N76MqCjqwHlUAF9Scwq1BeFEKverjd/1mMeb7bRia6j1Zu2JW3OX
	 VPxemShrUwdmnKlOBXm4scQIxLRyDxlZqT6vDNo9vOjkTtlDyaAwgy4JBUCbqL8/70g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796892568;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=A2Eh3froKMvQbCOYR9kvVXSfXNteGvjxWGzTgNSrX7U=;
	b=WSuYhehWx7xCrQpf204F86l/Ji7PCcg8kyh3y6MR5vN5+l1Rir4qpRpWzlewCSSI2DI2
	 +t8rGjGqFBlTi9DOyW42ggT2ZBHIL2VU7M9yYlJrHJpo2Enqs8bVCzq6ym6STAKH9XbQr
	 Gdk0VIKOmRACP616cN+vxsoWElnini3OEniPiKGT6ueY6NYt0f++jLpckT469lp9+GCwU
	 KEkTHEHoYpJQ2p19kon9XmIINI9EgfqkzNZP+JfgLk2KlzjhWiCpvl3GL8pfKuwngKE+N
	 7KcaWyiHKScrnKKDO5e/9N6svNYXqZIMYCro7HgwP6St6gD4fWqI8E6mIxXpFcZRggQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=leGv+z6R;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B94DB606A327
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 08:49:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=leGv+z6R
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E963F1F0092B;
	Thu, 10 Dec 2026 08:49:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796892568;
	bh=A2Eh3froKMvQbCOYR9kvVXSfXNteGvjxWGzTgNSrX7U=;
	h=Subject:To:Cc:From:Date;
	b=leGv+z6R+Sj0yGbeXu6Zx/vVmYv/xUu9+tCcpCgs7+lIu3mkDSXQkQpM8Tq9u98T0
	 PbzmsdMwSn6fVnkOZ3vm5nMz3ajG27ngnFKBFBch86t2XypMdv5gXCA4Uy/5xTgyBV
	 B7n+XPdVMH8UmCso13CCYjkwrhGDV1CRccAGPkbo=
Subject: FAILED: patch "[PATCH] tracing: Hold file reference in splice buffer_ref" failed to apply to 6.6-stable tree
To: mhiramat@kernel.org,rostedt@goodmis.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Thu, 10 Dec 2026 09:49:25 +0100
Message-ID: <2026121025-nest-patient-c92f@gregkh>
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


The patch below does not apply to the 6.6-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.6.y
git checkout FETCH_HEAD
git cherry-pick -x b26dd76962f7f80947e7b346e2e479a3d7b2953d
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121025-nest-patient-c92f@gregkh' --subject-prefix 'PATCH 6.6.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From b26dd76962f7f80947e7b346e2e479a3d7b2953d Mon Sep 17 00:00:00 2001
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
Date: Fri, 4 Dec 2026 15:06:53 +0900
Subject: [PATCH] tracing: Hold file reference in splice buffer_ref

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

