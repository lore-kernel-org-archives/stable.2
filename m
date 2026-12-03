Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796307477;
	b=PIY123sJTRiKkBItdZ26RguXRH0yyI5J2HfQZ6wTDsqz8Jcgk09IW2mLkgpKT2CSQ0Rw
	 DHZdxYAXcFuowlZqpT5nxY5hxqqsQiC/C39ooND5XcDt+0ShMqwywhlrJIz+9Bs1E9Xxw
	 /gxlYZo1NNuKMeYfh2r1DUmqBI9U6oG67HvRop91BxmuhDgEmIydHG0YY3zjlOA7J/lo5
	 oRhR3gxa1G3Uafup6EDplFYY1yIy6vgm4R9Nf4+soZYl91QdIsUKu2GSdpqIlpPSF3NqF
	 621V+X7MTmnlAeTwVC9+OuiQhxaBYAUhP81jX0c6/R8v2MrCim8TmQwnjs1NVXfnIjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796307477;
	h=Received:DKIM-Signature:Received:Message-ID:User-Agent:Date:From:To:
	 Cc:Subject:References:MIME-Version:Content-Type;
	bh=nbNijDOkn87aZ7vk0+8b0o8zwwF43/dvcieGQGGJCKU=;
	b=bc/GhYc0CYgKRq2G2zPGxqbDKp0ZmYAw8scAIfAuxX4dZieXMwlB4NAW+uyhbKw+LG5L
	 MGagytoEmQSQxfEicLMeAIDwzhcoPYW31miRxdlxYFxF+2xhjzOM+2+ChexiZTySaX1PA
	 HeYJ3xrMhhoBSiHAKjQ6jgPN69BcUiHUhWz+hxm45O8qEN4uElXXvzzISK8kpNwME9K7L
	 6d3Z+lSmECIuoy9QA1+j2MyH0cnBM7y7q8pZXVImIoFyjxl1dCDdWwG1c4r+ryDEAPLk3
	 BklNDlEosrlSOzU8bz4hrifuKVGJP95evW97yOCTIEsbqflOKgUYp/pvrOQMyV0AlpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L7CU1whf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 972AE606A338;
	Thu,  3 Dec 2026 14:17:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L7CU1whf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6CE501F00896;
	Thu,  3 Dec 2026 14:17:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796307477;
	bh=nbNijDOkn87aZ7vk0+8b0o8zwwF43/dvcieGQGGJCKU=;
	h=Date:From:To:Cc:Subject:References;
	b=L7CU1whfNPcFQwqwN2TtQesoYDDboS8qOTgITqHjXCHSduyQv+oj60iIZ00lqc3Ka
	 PwED/lab3cz+ybY7tntRLvAnch8kllfbJpfxrUa0w8hIq+5fy1zc1Kepkpu0xLY6/m
	 b/WpCde2aNXcsH06xR8U/pZkusDZk6BMmUdkUnF9yIXRPgys3E4IKkyiFSXkKnN6Jn
	 wx6Qitn6HobK+Hv5gts7eCxa+FMjjqUfwcqBkd+Fy9kGkkzEjAUZV3sSFSnWTam1yz
	 PK/CyegrjKRKEi0hFfQdg8KmkXtgchh1h1XRxKAoGi7T6NlS6y4b5Jcquunx7TYYK1
	 mWM6T1YnZgZEg==
Received: from rostedt by gandalf with local (Exim 4.100.1)
	(envelope-from <rostedt@kernel.org>)
	id 1xZ7dE-0000000C231-3B5y;
	Thu, 03 Dec 2026 09:17:56 -0500
Message-ID: <20261203141756.561700460@kernel.org>
User-Agent: quilt/0.69
Date: Thu, 03 Dec 2026 09:17:28 -0500
From: Steven Rostedt <rostedt@kernel.org>
To: linux-kernel@vger.kernel.org
Cc: Masami Hiramatsu <mhiramat@kernel.org>,
 Mark Rutland <mark.rutland@arm.com>,
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 stable@vger.kernel.org,
 Sashiko <sashiko-bot@kernel.org>,
 Vincent Donnefort <vdonnefort@google.com>
Subject: [for-linus][PATCH 3/8] ring-buffer: Use irqsave for the reader lock in
 ring_buffer_poll_remote
References: <20261203141725.845506016@kernel.org>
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

From: Vincent Donnefort <vdonnefort@google.com>

Calling rb_wakeups with the reader lock held but interrupts enabled can
lead to a deadlock: the irq_work might run on the same CPU, but will
block when acquiring that very same reader spinlock.

First, rb_wakeups does not even need to be called under the reader lock.
Move the function outside of the reader lock scope.

Second, the reader lock must be acquired with IRQs disabled anyway. Use
the irqsave variant of the spinlock.

Cc: stable@vger.kernel.org
Link: https://patch.msgid.link/20261130152335.2304881-2-vdonnefort@google.com
Fixes: 2e67fabd8b77 ("ring-buffer: Introduce ring-buffer remotes")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/patchset/20260602171146.2238998-1-vdonnefort%40google.com # patch 8
Signed-off-by: Vincent Donnefort <vdonnefort@google.com>
Signed-off-by: Steven Rostedt <rostedt@goodmis.org>
---
 kernel/trace/ring_buffer.c | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/kernel/trace/ring_buffer.c b/kernel/trace/ring_buffer.c
index 65dddfac5e04..ffc1d0f08f17 100644
--- a/kernel/trace/ring_buffer.c
+++ b/kernel/trace/ring_buffer.c
@@ -6929,14 +6929,19 @@ int ring_buffer_poll_remote(struct trace_buffer *buffer, int cpu)
 	struct ring_buffer_per_cpu *cpu_buffer;
 
 	if (cpu != RING_BUFFER_ALL_CPUS) {
+		bool wakeup;
+
 		if (!cpumask_test_cpu(cpu, buffer->cpumask))
 			return -EINVAL;
 
 		cpu_buffer = buffer->buffers[cpu];
 
-		guard(raw_spinlock)(&cpu_buffer->reader_lock);
-		rb_read_remote_meta_page(cpu_buffer);
-		if (rb_num_of_entries(cpu_buffer))
+		scoped_guard(raw_spinlock_irqsave, &cpu_buffer->reader_lock) {
+			rb_read_remote_meta_page(cpu_buffer);
+			wakeup = rb_num_of_entries(cpu_buffer);
+		}
+
+		if (wakeup)
 			rb_wakeups(buffer, cpu_buffer);
 
 		return 0;
@@ -6951,7 +6956,7 @@ int ring_buffer_poll_remote(struct trace_buffer *buffer, int cpu)
 	for_each_buffer_cpu(buffer, cpu) {
 		cpu_buffer = buffer->buffers[cpu];
 
-		guard(raw_spinlock)(&cpu_buffer->reader_lock);
+		guard(raw_spinlock_irqsave)(&cpu_buffer->reader_lock);
 		rb_read_remote_meta_page(cpu_buffer);
 	}
 
-- 
2.53.0
