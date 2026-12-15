Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797354315;
	b=Dzbb6gqHqrgyrQxdwIGCTBL5LHkLWsyMXdIn+CETVjaWDdg9RH2x3ITLPtHzQisKu7bn
	 RwkVi9BbK+g+VMSvCVzbc/BoYWtDrPsr+Hvt7boaFD5fuZxE78lYSgK4z9phaCISYnMmR
	 dUDX3vZSyoVSr9sajZNdlwZo7qotMcJIXSNiDhQ8lAB/fNAhvkg04fsoU5vJmmGM96cgN
	 nv9Nd1n3o5Bc0nP3mvGl0GcoV4nEDCts1lOwG1qSdXVGnXO7wylaK42lQkPD4bvGbqQv4
	 4rXgkBGvVlyFHfjj9uiDd6gxcPDQ92/iCHbNrhBBx+3MVG/Jea6mg7Cmex7yiBLQ1gQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797354315;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=EO8gQr/+FdhqVED9HgMbFvQ3CNRiFlM69dPEF4aLc/4=;
	b=gw8CsZ86BiSnLNxxMwlc0uFCdrIc5j5FfYoiMQUU2cHc19EMjvO8DMq+46KPmAohyNpQ
	 ozA6q8ss2pYHkNRmv+EfBh9oT8pcih/COuwAylnxLj1mhGqPWJBydL1Nn/UUE+RHVrCNX
	 BLD6vMnqcFzHEvDVgLb8aljm7qoRIHHhRo0P94F+ToVpad14nbKfqIX0wApSLWvdQhNZk
	 t5vpH27f5yGHUN6wg9ClGVOHqT+Fc6t5F2ZFhQApPVcpCjPQjF3po5+4nOlhxe62l0HEK
	 +gSnSIah6r2v+vCR+D/CuC6Q+lF5GnuguvOn6pENzZ//xpn1h45fal9iYlM4Ga9qviQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hZ7n+XWL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B96A606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 17:05:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hZ7n+XWL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 589CE1F00936;
	Tue, 15 Dec 2026 17:05:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797354314;
	bh=EO8gQr/+FdhqVED9HgMbFvQ3CNRiFlM69dPEF4aLc/4=;
	h=Subject:To:Cc:From:Date;
	b=hZ7n+XWLTBv9Tp1GwtQgjjETog6nzCJqbc8SfA/vOpzld3iZH9zDsQ+JU5BLPSdDG
	 0lY6hH2ECnvH/nzsY4+qjmoVx1qf9M6btFRt2dKAF0xFH9HKD6x66oe5Oud1BDw3SW
	 tzsG0cB1he9J+gYGYQCWHyP25x9h+aQDdULWP2rE=
Subject: FAILED: patch "[PATCH] ring-buffer: Avoid reader_lock deadlock during panic" failed to apply to 6.6-stable tree
To: vdonnefort@google.com,rostedt@goodmis.org,sashiko-bot@kernel.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 15 Dec 2026 18:04:27 +0100
Message-ID: <2026121527-tactics-shame-dc4a@gregkh>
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
git cherry-pick -x 19a9a8c4c63bd4335e70d0771463c88f76048e77
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121527-tactics-shame-dc4a@gregkh' --subject-prefix 'PATCH 6.6.y' 'HEAD^..'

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

