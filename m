Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796892577;
	b=FVUf5MqFHAUf5fFL37m6eZ0vznUAlHFbD5lR/abM3L63QU8VXGtAuhHUNQmdPItOWvPY
	 fUVUsxgV1wF8wWi96J1jlgzcuAPIu9ggXqlaI7YDo9viyOZxG9nMUWFk1h1qvN49Si4gC
	 nCjQ5Iz1HHxjj2P+wwtzSjiqUCcsvCD4Y4NJwa6z6Xph45M1vAk1sTk8fg2oJIWjAozEm
	 S+E/WLbxjgXSmLqRqbbX9OgvQfdJfAcVKST4NiwZhT4cWNxaPp0OkwaxjTEecDseJKRl2
	 +P0fgyJOVEiqD6bnvdG4ZE5GK11dDNg8f8uWriDsr2eostHIAekihr6Eu8H8v8F1KJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796892577;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=IH+5yvZurN0S2ZJmveSh/DJjhg/6ktnk86MaxBA0usU=;
	b=M1DCVwg/j29YO4UR6fnjBtVmh79SH38NQvjkUWNH7cX6bCLmC4BP6F9MYSum/IOgqKvz
	 tR5IGXbMFH0QAfcAWK26AH3BjwbtvCmQ34RzJa5oOzgy9/IvSH1ciipTuMjwyy+VZtm/A
	 fbrv3eaWwJudFwGWOp55FY5sEg3kAwQ8N175tLMvKtv+Zly+K2DNXWJae/3wTJowjAd6w
	 2r+nGLW/cwS5ex6x/wSbI3/uZuWQvmDyD2l42okJa2G4MT5wTMAI7jB1+mlTMYAGlkq3g
	 3aIyB4yOcpJkpCIXvzC4Xr/ygS6V+dyTr6wFaxodExpZv3MSLjs0uzrvm66q2ZoTi2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FSLwqImn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CC3F606A329
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 08:49:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FSLwqImn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 917421F0092B;
	Thu, 10 Dec 2026 08:49:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796892577;
	bh=IH+5yvZurN0S2ZJmveSh/DJjhg/6ktnk86MaxBA0usU=;
	h=Subject:To:Cc:From:Date;
	b=FSLwqImnHMfICMo/6XWRmv2CkHZu9S3i8LyLdlGACBIZ103CjFWtNTg0MubvlYWcx
	 l/zhWELsYEVUaD2a1F+0JJ1wu09ge6u5k/Dt5SIymqfsMfyNxYKiy/PeMvkXhutIff
	 nTJ41bG61iqJOwTY/BDj0vg/ZmbIiyWOgvPr3Jt8=
Subject: FAILED: patch "[PATCH] tracing: Hold file reference in splice buffer_ref" failed to apply to 6.1-stable tree
To: mhiramat@kernel.org,rostedt@goodmis.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Thu, 10 Dec 2026 09:49:26 +0100
Message-ID: <2026121026-outsell-eskimo-86f2@gregkh>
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


The patch below does not apply to the 6.1-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.1.y
git checkout FETCH_HEAD
git cherry-pick -x b26dd76962f7f80947e7b346e2e479a3d7b2953d
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121026-outsell-eskimo-86f2@gregkh' --subject-prefix 'PATCH 6.1.y' 'HEAD^..'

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

