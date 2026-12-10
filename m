Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915090;
	b=a1be+cIHprjjtnJnx/nf2s18fifM8jlxRvAEfDFYJWBGszeIvjXEq8GFblopLeXWNeJs
	 tqQa6UV5yDaYjgr0021lOXWj1dJysEOBIXD8U8/CdNQVb6a+ip4q/fMbhxJc/8+YSLg4/
	 NL6AdSKIVl62hwTC/WgDNaPLwl5KnlR0wShFoW201rBWnnxqs/FudK8OXWJAunskK/uFW
	 0kn1m/V5C9N7oq9NRd3aN5dqai2RGp/BPrwW28C4SkhQ9SCEWOz+6BiWd6Pk8ysDgMP35
	 WD+4MT6kYR/7WOesxjxgmXd6RDhUyHfOmBTH61rVY2a0S+0mDDP8AC20WZv32QRVHxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915090;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ITEF0A9iz8JHqyHrkMEskqUhJ2TIhRP23NxLAud80yw=;
	b=XzlYDQ01TdNYzfyTmftWKlqHiiswjIo+h4058z7VhkBQ1vhJU4t/01HFzVhFSRK6loUv
	 aZQ5qogmp6lwqPhXWX/lTzO+13mgg5waBsSp9O5H8TYBYH4RMKzl+t4sWWzfxRM/WbNyW
	 P4L4c4lIu4gAhAd4sZCTQI3dxI3a+D/X5DOhPg0J/1crJlhn7J2vIBLGDIEEGCeJzYVRk
	 RDgA/xzNLjhCnFCskoXEcTqYs2YEWwppS1enpI1GW6potFIm3D9eberLSwHspAfqoQeM9
	 YtVpfk28DUuCCqe9zjKzHThaDhDKwnkuCu1opQ6bGvbqPhU6xLXstzt0GbyQeYY3Rig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IpLQQm+O;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14C82606A31D
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 15:04:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IpLQQm+O
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 523E01F0092B;
	Thu, 10 Dec 2026 15:04:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796915089;
	bh=ITEF0A9iz8JHqyHrkMEskqUhJ2TIhRP23NxLAud80yw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IpLQQm+Or8BNHlBaJ98cSeQ0VoHfdRnaz/pFSqOPBYGt4h/bVm5tNr/I1LksgXoTq
	 OcTeTOWQv2vGhP9ERassU6PahoBQogj6aquDbqMKkdDngzJkezFKYj/UN0xT4rNT0r
	 6cm+eqkBtFVeti4pepf/ff34XGuPuxs3JytFVnFo8jd3x3FavYawgzQMsfka17F489
	 9RHxd8AcOD6DwYqD9q6aVatjHCtHICt8Qq6HenMGtL/fyEWr7Z4WI62ALFgLjHlT9O
	 o3nLQ7jokmCzkm2JCrTEWo88BPsJKzreUtmYDswDxt9RbXyCgC1NLX+FEycR51WAAS
	 BO3PjWjWlqFww==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y] tracing: Hold file reference in splice buffer_ref
Date: Thu, 10 Dec 2026 10:04:48 -0500
Message-ID: <20261210150428.3347274-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121025-nest-patient-c92f@gregkh>
References: <2026121025-nest-patient-c92f@gregkh>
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
[ sashal: Retained the existing void *page in place of the upstream struct buffer_data_read_page *rpage. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/trace/trace.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/kernel/trace/trace.c b/kernel/trace/trace.c
index d819cc25a1eda..74fc55449e3d1 100644
--- a/kernel/trace/trace.c
+++ b/kernel/trace/trace.c
@@ -41,6 +41,7 @@
 #include <linux/panic_notifier.h>
 #include <linux/kmemleak.h>
 #include <linux/poll.h>
+#include <linux/file.h>
 #include <linux/nmi.h>
 #include <linux/fs.h>
 #include <linux/trace.h>
@@ -8299,6 +8300,7 @@ static int tracing_buffers_release(struct inode *inode, struct file *file)
 }
 
 struct buffer_ref {
+	struct file		*file;
 	struct trace_buffer	*buffer;
 	void			*page;
 	int			cpu;
@@ -8310,6 +8312,7 @@ static void buffer_ref_release(struct buffer_ref *ref)
 	if (!refcount_dec_and_test(&ref->refcount))
 		return;
 	ring_buffer_free_read_page(ref->buffer, ref->cpu, ref->page);
+	fput(ref->file);
 	kfree(ref);
 }
 
@@ -8424,6 +8427,7 @@ tracing_buffers_splice_read(struct file *file, loff_t *ppos,
 			break;
 		}
 
+		ref->file = get_file(file);
 		page = virt_to_page(ref->page);
 
 		spd.pages[i] = page;
-- 
2.53.0

