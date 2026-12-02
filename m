Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796230028;
	b=foLT82ozdnOurhYuwOS/QuUX/dNvOBlCSeXg7PWtjKN73lLlK9Ez94Am9Ztp8OPJar4i
	 w7C5zWKKSpKufXkAxy031GUJTEOkD0lVlVX4Y3+qHjA9AWA3a1nuVqCVFkoOBgLkYE+jU
	 JOxUbzBTnLvCyrebxpXBPUAwdrAq/SLYSo7+Zah8AP+hqSTsOaXU3TcDbNWicgIxMEj+T
	 R6nN8Nsuh55Zi7UShedI5VDeL9p8SWrF7M333xJcprjoGFeFgEhabURDD5Fio8Zc2zXob
	 68qfYeo3Y7sLaSex62FYvovohBbF+2LFdH8cSjeOyww2gxvsu2zC4FBGKyYMaownz+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796230028;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=+4ZI+OUyr4QkhiTMTD9EHvlOTMl0QoT/aQNgXa4STO0=;
	b=j7Tv/zeW+4PxhzIvkD0O/e2yrOhOHhxIKkq4P1708j+3C1+KDV6EQtuhdKmKnC7PV4SH
	 2DFmyQuTLRpFaIfo2JhSswkeUWw7fnHAJfL6pVV0NkuMmrrEhl2vWEab7IH2EXLaFoE7/
	 FRQUtfdXv17EuFk2K0onnY3DGGUHUerxJhYn1XodJjMGG7ApyHadAWdZVWCIJt2eE89YH
	 fVUDf3JGN8egsOswTWZ6R8FwWwvoQ2kvI1xU1cSiVu+LSnY7uyUsoseUdDI86y+b6tNIQ
	 6Ej4Yfd/XiZn2kKVUKded6svIdqmg+eYxBIN6+TgttanRoAhL6dbNFA1yArCIKG9CHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=x42csU40;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D879606A31A
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 16:47:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=x42csU40
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 828301F00897;
	Wed,  2 Dec 2026 16:47:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796230028;
	bh=+4ZI+OUyr4QkhiTMTD9EHvlOTMl0QoT/aQNgXa4STO0=;
	h=Subject:To:Cc:From:Date;
	b=x42csU40k/aGryLwqQ3FyL5HLdYN+8ujArBO2OFDaCKiZTr0hnB1kctPNUO8DEhXH
	 RXKlw78BzAbQxsbckBlaF6Tg1OpKNUw9UKKtb2bjkdnar5xRrLDXQKjTxNfyUhhVxN
	 YWF6WJJ6gB4avrOdMx37rnHv8K78+oZXRnrY6FL4=
Subject: FAILED: patch "[PATCH] tracing: Take trace_access_lock() in tracing_buffers_ioctl()" failed to apply to 6.12-stable tree
To: vdonnefort@google.com,kyuwoncho18@gmail.com,mhiramat@kernel.org,rostedt@goodmis.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Wed, 02 Dec 2026 17:18:15 +0100
Message-ID: <2026120215-unreal-halved-1b75@gregkh>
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


The patch below does not apply to the 6.12-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.12.y
git checkout FETCH_HEAD
git cherry-pick -x 2891516d90b4dc9d41aa55fde08882e40c7c0336
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026120215-unreal-halved-1b75@gregkh' --subject-prefix 'PATCH 6.12.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 2891516d90b4dc9d41aa55fde08882e40c7c0336 Mon Sep 17 00:00:00 2001
From: Vincent Donnefort <vdonnefort@google.com>
Date: Tue, 17 Nov 2026 08:29:32 +0000
Subject: [PATCH] tracing: Take trace_access_lock() in tracing_buffers_ioctl()

tracing_buffers_ioctl() calls ring_buffer_map_get_reader() without
trace_access_lock, breaking concurrent readers. Take trace_access_lock()
around ring_buffer_map_get_reader(), matching the other consuming
readers.

Cc: stable@vger.kernel.org
Fixes: cf9f0f7c4c5b ("tracing: Allow user-space mapping of the ring-buffer")
Reported-by: Kyuwon Cho <kyuwoncho18@gmail.com>
Closes: https://lore.kernel.org/all/179485165154.2547186.6129837870360499372@gmail.com/
Link: https://patch.msgid.link/20261117082932.3441173-1-vdonnefort@google.com
Signed-off-by: Vincent Donnefort <vdonnefort@google.com>
Reviewed-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
Signed-off-by: Steven Rostedt <rostedt@goodmis.org>

diff --git a/kernel/trace/trace.c b/kernel/trace/trace.c
index 70b3c11ac166..65b9d67647e5 100644
--- a/kernel/trace/trace.c
+++ b/kernel/trace/trace.c
@@ -7415,8 +7415,12 @@ static long tracing_buffers_ioctl(struct file *file, unsigned int cmd, unsigned
 				return err;
 		}
 
-		return ring_buffer_map_get_reader(iter->array_buffer->buffer,
-						  iter->cpu_file);
+		trace_access_lock(iter->cpu_file);
+		err = ring_buffer_map_get_reader(iter->array_buffer->buffer,
+						 iter->cpu_file);
+		trace_access_unlock(iter->cpu_file);
+
+		return err;
 	} else if (cmd) {
 		return -ENOTTY;
 	}

