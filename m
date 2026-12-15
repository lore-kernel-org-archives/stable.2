Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797354312;
	b=c30x9ev97SPO+VvRh56U4fgnaM6Dj5hLa9V+l/o7UZ2mSNbHfvNSaSvraI26BR9YPKa5
	 Amc9ZfCP4lQ+XsPzIzITH6E0c1fPLq0zS3bfWb8b5HYWIHn4Wqt4dPZwZj0sal1ewFN6i
	 WS7CFXLZZIF+3Z+RDUnmq9IN1U0naQDbyrNvnSW/pvf0KKMzWkfFxq2NPNkgqHhDpPU+x
	 aD8yoNCdPrhsvPpxs+M7vrgw3M4P8FpFdLdWG31UUeRU1LMQtZdjuzdmXf9YEnCoy3BsZ
	 ChOFDf1VALAjHOHieBHK2In/feFlYG04b89XEP/dm2sk3e3XAO68z7opBAy+sjEKQ4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797354312;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=9tOhp4F9iJcw+rUd7hp+VbR5XwwZ97vFiKUWYcJYeaE=;
	b=P+HLQpd3X1Y/AaQMqIBnv1VxZKLboX4jkVdXB7PjRZgGwCE7Iu+HVhoViDip9PpKvIQe
	 mGyoDoAi8/DcS044+t5uNcRXsHsssrm+Wp5wYmgxxWlaFrPlxm8q6aRdfDOqZm85DBbm7
	 nn9K67JufagxTTdABJb9p1GNNg1Uo78VJiuANhjtW+uUAEZckxX+tmcopVDug2+2wckAr
	 gUtdwB1pGLAi8K4YKmaQUmAZQdU7Fu8rnNXeL59FdT32Psqhwu6FbrnM72JeEKjNGCfeN
	 65vWWcdx5Pwgb9NtX5+y6rPWqpqjmR0BROu78Oy7YUx7HJBUs/PbLfv6OZlFVgEAxow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zmHUh9ru;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 808A6606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 17:05:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zmHUh9ru
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8F8881F00936;
	Tue, 15 Dec 2026 17:05:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797354312;
	bh=9tOhp4F9iJcw+rUd7hp+VbR5XwwZ97vFiKUWYcJYeaE=;
	h=Subject:To:Cc:From:Date;
	b=zmHUh9ruFktfqjCZ5oEu76xLTk8Ml0fQquNL2tsTS53CdOVwJCytmxeoxDOq/SDIn
	 Xh5St3793d72zpSBDRPx1suu5cvG3EngyQOsVC3LiRU94FybnhduHHXROIyuWBrOzH
	 +opx0UjMLMk6c7zmv09tGYDpeqDPka229iQEW8EA=
Subject: FAILED: patch "[PATCH] ring-buffer: Avoid reader_lock deadlock during panic" failed to apply to 6.1-stable tree
To: vdonnefort@google.com,rostedt@goodmis.org,sashiko-bot@kernel.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 15 Dec 2026 18:04:27 +0100
Message-ID: <2026121527-murky-supremacy-524a@gregkh>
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
git cherry-pick -x 19a9a8c4c63bd4335e70d0771463c88f76048e77
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121527-murky-supremacy-524a@gregkh' --subject-prefix 'PATCH 6.1.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 19a9a8c4c63bd4335e70d0771463c88f76048e77 Mon Sep 17 00:00:00 2001
From: Vincent Donnefort <vdonnefort@google.com>
Date: Mon, 30 Nov 2026 15:23:35 +0000
Subject: [PATCH] ring-buffer: Avoid reader_lock deadlock during panic

Although reader_lock is taken with IRQs disabled, panic shutdown can
stop CPUs with NMIs (most likely if the first attempt with maskable
interrupts failed). Those NMIs may stop a CPU while it holds the
reader_lock. Use trylock when panic_on_this_cpu() just like in_nmi().

Cc: stable@vger.kernel.org
Link: https://patch.msgid.link/20261130152335.2304881-3-vdonnefort@google.com
Fixes: 289a5a25c5d0 ("ring-buffer: Give NMIs a chance to lock the reader_lock")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/linux-trace-kernel/20260924151509.23AEE1F000FF@smtp.kernel.org/
Signed-off-by: Vincent Donnefort <vdonnefort@google.com>
Signed-off-by: Steven Rostedt <rostedt@goodmis.org>

diff --git a/kernel/trace/ring_buffer.c b/kernel/trace/ring_buffer.c
index ffc1d0f08f17..bdd010fa5cf7 100644
--- a/kernel/trace/ring_buffer.c
+++ b/kernel/trace/ring_buffer.c
@@ -22,6 +22,7 @@
 #include <linux/kthread.h>	/* for self test */
 #include <linux/module.h>
 #include <linux/percpu.h>
+#include <linux/panic.h>
 #include <linux/mutex.h>
 #include <linux/delay.h>
 #include <linux/slab.h>
@@ -6324,7 +6325,7 @@ EXPORT_SYMBOL_GPL(ring_buffer_iter_peek);
 
 static inline bool rb_reader_lock(struct ring_buffer_per_cpu *cpu_buffer)
 {
-	if (likely(!in_nmi())) {
+	if (likely(!in_nmi() && !panic_on_this_cpu())) {
 		raw_spin_lock(&cpu_buffer->reader_lock);
 		return true;
 	}

