Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796957523;
	b=3M9nqn7t+5hsBNe/fw1TP4vmDm0LT/hgY/6FBo4abtMU2jZiwFrM6cHBL7//Cy5LGrJE
	 iuky3NI1eozMGZ4eq+UK+qF4I2wE65zrkTkfpG/Q9UGZfDupEpsc6tw6oFkQVn0MPfLaM
	 DIxe15P4p6p0AQPjekPzg+/kwHlbtphU5rocBiQOU5wWPDrEFQ6HkaJH1y9dF4WUbJ5gw
	 Uz37a6S4nMLOp7uy25rC1Z4dLlcTtureK8leKnv9Kn1nT2tDOpChl9lkaAQRdSzHsiO2/
	 kAWTeLloluKv5g2tRKeQzLefwfwA1Q63fQMozHWhCNxfgzjcjQlKxuxxkFleubCNOxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796957523;
	h=Received:DKIM-Signature:Received:Message-ID:User-Agent:Date:From:To:
	 Cc:Subject:References:MIME-Version:Content-Type;
	bh=W7jGnHWy84Tqyq4ccB+1H05awAZCzVHvXuoHR/uydH0=;
	b=Iw55BGBJqkTCrDaROOTqGwp/6FwxaRsUstRyrJ/5vyn7W+NSUCZHJ7UKnJp9Hc13Y5f5
	 vdVYIYmAW4ykfCMfCR5FyH46YMpEG6zDx1F6U40OAKGYTpZZWxQMlGgxC1wm7bCVNhVZi
	 Gk0Ai77ARhSTzxdAShaqFIyNnaQEt4UDtzoyUpbj+BWiuOHbciJModgNOTZ1YYtoJOwJI
	 0fZLmEP0DrTIT+b9DX/R0L6gkHl9jNn0jRSxsXrGEUOwINCjoG0e6SFgF844sXC5sMIo+
	 3blsBr13zhH/No7jOUNO/5JFnicXqgzjhf/6zaxsKJpDtHDZgSRDjbo/q5z1U0+EEWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VHmKk3KO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 384CD606A31A;
	Fri, 11 Dec 2026 02:52:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VHmKk3KO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 040B61F00A04;
	Fri, 11 Dec 2026 02:52:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796957523;
	bh=W7jGnHWy84Tqyq4ccB+1H05awAZCzVHvXuoHR/uydH0=;
	h=Date:From:To:Cc:Subject:References;
	b=VHmKk3KOXLCbJ+VJtf6micDiBlv7FrWiujp5GZmcL2Cq11O/uUnRzafVycPPnMpY+
	 mbGhvA5VDzA0pKmlXZwMUra1gftArBuK53bwHG2eY33R8TGdeRloAuUs5qylPi4vW0
	 cz7j2sHCYJ/++jyeLpfZ0oReYU1VH4jTEOGxXv5JhJbEoL0g6dNTIGxI5j4JLEN89X
	 kD+GANx7HgsdGXAdIfortoljQn1/gPONs/cpIr5TKtO4Dn/P1nJjpLUEOpoe2YCWDK
	 I51BJxZC4XvIo1vlDGeGslPuw70YdaQVf33aZdjnB6cMnUiqbU4rWnTxiHUlFsr/lC
	 eiSgyfzhBCqQw==
Received: from rostedt by gandalf with local (Exim 4.100.3)
	(envelope-from <rostedt@kernel.org>)
	id 1xbqjq-000000051Vh-1Luw;
	Thu, 10 Dec 2026 21:52:02 -0500
Message-ID: <20261211025202.141811345@kernel.org>
User-Agent: quilt/0.69
Date: Thu, 10 Dec 2026 21:51:15 -0500
From: Steven Rostedt <rostedt@kernel.org>
To: linux-kernel@vger.kernel.org
Cc: Masami Hiramatsu <mhiramat@kernel.org>,
 Mark Rutland <mark.rutland@arm.com>,
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 stable@vger.kernel.org,
 Breno Leitao <leitao@debian.org>,
 Vincent Donnefort <vdonnefort@google.com>
Subject: [for-linus][PATCH 1/2] ring-buffer: Let the reader spin on head page update
References: <20261211025114.762063602@kernel.org>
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

When a writer hits the head page, it needs to move it. The update
happens in two steps: first it swaps the HEAD link for UPDATE and then
swaps the following from NORMAL to HEAD. However, if a stale
cpu_buffer->head_page sits past the UPDATE link, rb_set_head_page() will
find HEAD directly and allow swapping.

This is where things get hairy. If an outer update is interrupted before
setting HEAD, a nested writer finishes the update first. Another CPU
running trace_pipe can swap that newly installed head page with its
reader page. Now back to the outer writer. It resumes and tries to swap
the following link from NORMAL to HEAD. It sees PAGE_MOVED which is
fatal for the ring buffer.

To prevent the race, mark the newly moved head links with HEAD_UPDATE
(HEAD | UPDATE) and only convert the final link to PAGE_HEAD when the
outer writer exits rb_handle_head_page(). This effectively keeps the
reader spinning.

Cc: stable@vger.kernel.org
Fixes: 77ae365eca89 ("ring-buffer: make lockless")
Reported-by: Breno Leitao <leitao@debian.org>
Closes: https://lore.kernel.org/all/20261105-ring-buffer-head-moved-v2-1-05da40cebccc@debian.org/
Link: https://patch.msgid.link/20261210180542.276431-2-vdonnefort@google.com
Signed-off-by: Vincent Donnefort <vdonnefort@google.com>
Signed-off-by: Steven Rostedt <rostedt@goodmis.org>
---
 kernel/trace/ring_buffer.c | 76 +++++++++++++++++++++++++++++---------
 1 file changed, 58 insertions(+), 18 deletions(-)

diff --git a/kernel/trace/ring_buffer.c b/kernel/trace/ring_buffer.c
index bdd010fa5cf7..cbf507b457d7 100644
--- a/kernel/trace/ring_buffer.c
+++ b/kernel/trace/ring_buffer.c
@@ -1307,6 +1307,7 @@ EXPORT_SYMBOL_GPL(ring_buffer_normalize_time_stamp);
 #define RB_PAGE_NORMAL		0UL
 #define RB_PAGE_HEAD		1UL
 #define RB_PAGE_UPDATE		2UL
+#define RB_PAGE_HEAD_UPDATE	(RB_PAGE_HEAD | RB_PAGE_UPDATE)
 
 
 #define RB_FLAG_MASK		3UL
@@ -1456,6 +1457,15 @@ static int rb_head_page_set_head(struct ring_buffer_per_cpu *cpu_buffer,
 				old_flag, RB_PAGE_HEAD);
 }
 
+static int rb_head_page_set_head_update(struct ring_buffer_per_cpu *cpu_buffer,
+					struct buffer_page *head,
+					struct buffer_page *prev,
+					int old_flag)
+{
+	return rb_head_page_set(cpu_buffer, head, prev,
+				old_flag, RB_PAGE_HEAD_UPDATE);
+}
+
 static int rb_head_page_set_normal(struct ring_buffer_per_cpu *cpu_buffer,
 				   struct buffer_page *head,
 				   struct buffer_page *prev,
@@ -3709,18 +3719,23 @@ rb_handle_head_page(struct ring_buffer_per_cpu *cpu_buffer,
 	type = rb_head_page_set_update(cpu_buffer, next_page, tail_page,
 				       RB_PAGE_HEAD);
 
+	/* We have interrupted an update */
+	if (type == RB_PAGE_HEAD_UPDATE)
+		type = rb_head_page_set_update(cpu_buffer, next_page, tail_page,
+					       RB_PAGE_HEAD_UPDATE);
+
 	/*
 	 * type can be one of four:
-	 *  NORMAL - an interrupt already moved it for us
-	 *  HEAD   - we are the first to get here.
-	 *  UPDATE - we are the interrupt interrupting
-	 *           a current move.
-	 *  MOVED  - a reader on another CPU moved the next
-	 *           pointer to its reader page. Give up
-	 *           and try again.
+	 *  NORMAL      - an interrupt already moved it for us
+	 *  HEAD	- we are the first to get here.
+	 *  UPDATE |    - we are the interrupt interrupting a current move
+	 *  HEAD_UPDATE
+	 *  MOVED	- a reader on another CPU moved the next pointer to its
+	 *		  reader page. Give up and try again.
 	 */
 
 	switch (type) {
+	case RB_PAGE_HEAD_UPDATE:
 	case RB_PAGE_HEAD:
 		/*
 		 * We changed the head to UPDATE, thus
@@ -3783,8 +3798,8 @@ rb_handle_head_page(struct ring_buffer_per_cpu *cpu_buffer,
 	new_head = next_page;
 	rb_inc_page(&new_head);
 
-	ret = rb_head_page_set_head(cpu_buffer, new_head, next_page,
-				    RB_PAGE_NORMAL);
+	ret = rb_head_page_set_head_update(cpu_buffer, new_head, next_page,
+					   RB_PAGE_NORMAL);
 
 	/*
 	 * Valid returns are:
@@ -3795,7 +3810,7 @@ rb_handle_head_page(struct ring_buffer_per_cpu *cpu_buffer,
 	 *               the page forward again.
 	 */
 	switch (ret) {
-	case RB_PAGE_HEAD:
+	case RB_PAGE_HEAD_UPDATE:
 	case RB_PAGE_NORMAL:
 		/* OK */
 		break;
@@ -3809,7 +3824,7 @@ rb_handle_head_page(struct ring_buffer_per_cpu *cpu_buffer,
 	 * set the head up, then more interrupts came in
 	 * and moved it again. When we get back here,
 	 * the page would have been set to NORMAL but we
-	 * just set it back to HEAD.
+	 * just set it back to HEAD_UPDATE.
 	 *
 	 * How do you detect this? Well, if that happened
 	 * the tail page would have moved.
@@ -3826,15 +3841,11 @@ rb_handle_head_page(struct ring_buffer_per_cpu *cpu_buffer,
 		    buffer_tail_page != next_page)
 			rb_head_page_set_normal(cpu_buffer, new_head,
 						next_page,
-						RB_PAGE_HEAD);
+						RB_PAGE_HEAD_UPDATE);
 	}
 
-	/*
-	 * If this was the outer most commit (the one that
-	 * changed the original pointer from HEAD to UPDATE),
-	 * then it is up to us to reset it to NORMAL.
-	 */
-	if (type == RB_PAGE_HEAD) {
+	/* If this commit set the UPDATE link, reset it to NORMAL */
+	if (type == RB_PAGE_HEAD || type == RB_PAGE_HEAD_UPDATE) {
 		ret = rb_head_page_set_normal(cpu_buffer, next_page,
 					      tail_page,
 					      RB_PAGE_UPDATE);
@@ -3843,6 +3854,35 @@ rb_handle_head_page(struct ring_buffer_per_cpu *cpu_buffer,
 			return -1;
 	}
 
+	/*
+	 * If this was the outer most commit, it can now reset HEAD_UPDATE back
+	 * to HEAD, effectively releasing the reader.
+	 */
+	if (type == RB_PAGE_HEAD) {
+		struct buffer_page *prev_page = next_page;
+
+		while (1) {
+			/* Interrupts might have moved the head further */
+			while (!rb_is_head_page(new_head, &prev_page->list)) {
+				prev_page = new_head;
+				rb_inc_page(&new_head);
+				if (RB_WARN_ON(cpu_buffer, prev_page == next_page))
+					return -1;
+			}
+
+			/* Try to release the reader */
+			ret = rb_head_page_set_head(cpu_buffer, new_head, prev_page,
+						    RB_PAGE_HEAD_UPDATE);
+			if (ret == RB_PAGE_HEAD_UPDATE)
+				break;
+			if (ret == RB_PAGE_NORMAL)
+				continue;
+
+			RB_WARN_ON(cpu_buffer, 1);
+			return -1;
+		}
+	}
+
 	return 0;
 }
 
-- 
2.53.0
