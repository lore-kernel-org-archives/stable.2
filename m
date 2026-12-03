Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796307477;
	b=dL3h9kduK3yeEaFOJrGAYDk2LxxoMc0T+j+Fll+4J5720BUmhbK0nys5IxHzID0AqrpI
	 u9avRMFgTItCBRXSeqKX4QyW9swxonyRKhJfpwY2xAjfP4Y/U+VyZBO64mHfQoNoVFL7C
	 5CvacOWThzYSM0kJP4ktntG582Gplb19cq5Cexv0DRmUOf2wsd/GXfMcJv1ZsJhgBmZRA
	 w6eIItCaPr+651fQwBGjOa+6iR3/lOBWEbeQdmScEUyRxfTxjiT7gbICIR2l9AtFV3tCR
	 O6nRP6PYZMMFRvs6n7f8cCA3frAsZzD10k5VhJfscmoGsHmDNmc4OcL0gqjI5RGzOKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796307477;
	h=Received:DKIM-Signature:Received:Message-ID:User-Agent:Date:From:To:
	 Cc:Subject:References:MIME-Version:Content-Type;
	bh=b/A/tS6LdegClhGpqg5ITG2wo1jB1NaD5MY6B72ckRs=;
	b=2o1NzjWsSnap6ySWKfmj8DtAhy3D/jQX3gp+nq0YlIdp6Htlq6Jr03rWLBNKAWyxIbN2
	 MQTtfgxzTeq/a2OyqJuBUc5TIk+aN6b2WMfNDoQL0ZxviOwLcZ/F6bn5fgSDoQJ91cq1K
	 x+V50e/2jM4Xebjq/QdknwoT6U5qtObuMx273xDf6P9ZolhWhy/oCLUqpCn/O5FDaqUen
	 9n0zrDmN2kO6NcS6+G3uIdTfN7vQU/jxNHpByuA/RnynjZgYxc9MfnEs/lepsGCwZ8ta5
	 1Z4uwjiftLVA9wG9p7EPKSVkb8W2Hm8aEIS2WcczShWVYvf4Kdc8tQ7KPO32b6df4Uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mAHuhFP2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8421606A33E;
	Thu,  3 Dec 2026 14:17:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mAHuhFP2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A39411F000C1;
	Thu,  3 Dec 2026 14:17:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796307477;
	bh=b/A/tS6LdegClhGpqg5ITG2wo1jB1NaD5MY6B72ckRs=;
	h=Date:From:To:Cc:Subject:References;
	b=mAHuhFP2TfzdkKkRX9fgKL94r7SKGUJl2v/F5E4Ofw2OeUurEDnTLfePIu2JWCilm
	 fX8a3PZgF3OZJqljIuCketgk+rWatfPKe47ITltMTXW1HmkAsa9jEVv/DqBuuAfRh3
	 m7IBXM6iZ5Pc0SP6EebW64McmifpVPWYOs42xkiQUdec2J6S+RM7m0tELAUqx/vWL6
	 c0ikA/kBTiqiti8huQUyq4H39pFhZZH1+nYOmjQnfpJnTZ6utjoRfUEcZuMrOxVier
	 y4mdNYBhKIfkCOMHy21lZtma6FaZvc5T9Mz4AxmVEFyDN11ZUfmyPi23dtqtOcI/O9
	 Rw1PxKpz1o6Kw==
Received: from rostedt by gandalf with local (Exim 4.100.1)
	(envelope-from <rostedt@kernel.org>)
	id 1xZ7dE-0000000C23Z-440J;
	Thu, 03 Dec 2026 09:17:56 -0500
Message-ID: <20261203141756.779052691@kernel.org>
User-Agent: quilt/0.69
Date: Thu, 03 Dec 2026 09:17:29 -0500
From: Steven Rostedt <rostedt@kernel.org>
To: linux-kernel@vger.kernel.org
Cc: Masami Hiramatsu <mhiramat@kernel.org>,
 Mark Rutland <mark.rutland@arm.com>,
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 stable@vger.kernel.org,
 Sashiko <sashiko-bot@kernel.org>,
 Vincent Donnefort <vdonnefort@google.com>
Subject: [for-linus][PATCH 4/8] ring-buffer: Avoid reader_lock deadlock during panic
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
---
 kernel/trace/ring_buffer.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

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
-- 
2.53.0
