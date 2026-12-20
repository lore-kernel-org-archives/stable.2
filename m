Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797785415;
	b=FM9l1p7ZlOCebLrUDMJpEBV9wW3GPptBixv4esHcWWMudXfMRN5puocfE4Gsc/QEcjoh
	 IeBtYVfe/y1Aj+WKxZZWi5U6fmfOvF3RTalBld+401VwLcc7j5YAO7soprySUOodwkTOa
	 SDuDrbwiNIGezpbdS5g2wxycZMqMtT/ozZylrumwvDvpd7P39EI9D0KPQLSTVh8y9xmGP
	 3B+c4LhuCOB9jg/u1y+pl2h3BKfRyIvTt3Jr6iSISqL7rOHpgXs7CdYTsCdjyWFrxyJ8G
	 kBy40VkmfdzyRdi0uvmb59J2igC1aihFJ/lcbueKu3X2oO9NoyOc+cx8wAxssu8A5JQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797785415;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=bs1dd1TQlk6QLK3PCdMdJbEDHW4z7BselVmemY8gkc4=;
	b=3I55ZzhUwn5mEE3myH+mxu7BZ0zHtoSo1QIAef3K7mup28Z/WZO3pvGx/GTawwaMIXS+
	 hAFQMsWq7Jc14Ma9vbhuH+UghLfM15d7UyUxo9euvtoC8nA0TlAp/slqEoBlWyVHrQadN
	 dgjKTBDk4yrnh8lssGbZT1pRM7qIwBtn5FZ3Et/yzGOMq4gmkdFfQsCTdXhGyMQbck8fU
	 C22Mls24erd22FIYvMS9gxmsKl5GcepBX936cxByIU7evz5JcY4Nef+xVU+e2pN54DnR8
	 dcRRK73E6H0zaAAGlcRzyJ94yx48PgXRpkID7+UBfpUCZ5t0PINxlinMv4B5wmBy31Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hROehlaV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C413606A325
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 16:50:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hROehlaV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6B9D41F000DB;
	Sun, 20 Dec 2026 16:50:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797785414;
	bh=bs1dd1TQlk6QLK3PCdMdJbEDHW4z7BselVmemY8gkc4=;
	h=Subject:To:Cc:From:Date;
	b=hROehlaVLlgLVTCBOY5YPjAKy5XWKZgw4PCPuOqFQwndKhIcXixYCpW9SEDpQkL+M
	 yW5PZ31R709tGdCvoAds0kEHZRbJ95rJqvh98NykNauIhzBwSsFHsfKBoqx36EMjE9
	 0sSuCM4x8kIrKidqnU4Gd4AmjeaAUQbRDPz56qFk=
Subject: FAILED: patch "[PATCH] mptcp: arm the rtx timer if a push leaves data behind" failed to apply to 6.1-stable tree
To: mason@kernel.org,matttbe@kernel.org,willemb@google.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Sun, 20 Dec 2026 17:43:01 +0100
Message-ID: <2026122001-desktop-sessions-4de6@gregkh>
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
git cherry-pick -x 29a4a1f948e9b0e59f450c33523ab34e160b71b4
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026122001-desktop-sessions-4de6@gregkh' --subject-prefix 'PATCH 6.1.y' 'HEAD^..'

thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 29a4a1f948e9b0e59f450c33523ab34e160b71b4 Mon Sep 17 00:00:00 2001
From: Chris Mason <mason@kernel.org>
Date: Wed, 9 Dec 2026 13:28:47 +0100
Subject: [PATCH] mptcp: arm the rtx timer if a push leaves data behind

In a memory shortage, send() on an idle MPTCP socket can succeed but
leave its data unsent, and the connection stays stalled after the
shortage has ended.

send() puts its data in the write queue of the MPTCP socket, and the
push to a subflow leaves the data there if the memory charge to the
subflow is refused or no skb can be allocated. A push that leaves data
in the write queue has to be tried again, on the acknowledgment of data
in flight or from the handler of the MPTCP retransmission (rtx) timer.
But __mptcp_push_pending() and __mptcp_subflow_push_pending() arm that
timer only if they have pushed data, so with no data in flight and no
timer pending, the data waits for another event, such as the next
send().

The fix used here is to also arm the timer, in both functions, if unsent
data is left in the write queue.

This does not help a socket that has fallen back to TCP, as its rtx
timer is disabled since commit e2ab913f68c7 ("mptcp: do not reschedule
the RTX timer for fallback sockets"). A later fix will avoid a refused
charge in this case, but not a failed skb allocation.

This issue has been found with the help of an LLM, and reproduced in a
VM, with the reproducer shared with the original version of this patch,
with fault injection: one skb allocation made to fail during a send().
Without this patch, the data accepted by this send() was only sent with
the next one, 60 seconds later here:

  3.007 s: CLIENT send() of 1,000 bytes returned 1000. Allocations that were made to fail in it: 1
  [...]
  63.008 s: CLIENT the second send(), of 100 bytes, returned 100
  63.008 s: SERVER has 1200 bytes
  RESULT-FAILSLAB [...] the_1000_bytes_at_the_server_at=never [...]
  [...] arrived_before_the_second_send=no [...]

Fixes: 2ea6190f42d0 ("mptcp: schedule rtx timer only after pushing data")
Cc: stable@vger.kernel.org
Signed-off-by: Chris Mason <mason@kernel.org>
[ Shorter comment. Commit message: sockets that fell back to TCP are not
  covered + how the issue was found, and its symptoms. ]
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
Link: https://patch.msgid.link/20261209-net-mptcp-misc-fixes-7-4-rc8-v1-1-60e7d20d3bb6@kernel.org
Signed-off-by: Willem de Bruijn <willemb@google.com>

diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
index cef861ea026e..c866fcb72ad0 100644
--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -1809,14 +1809,11 @@ void __mptcp_push_pending(struct sock *sk, unsigned int flags)
 	if (ssk)
 		mptcp_push_release(ssk, &info);
 
-	/* Avoid scheduling the rtx timer if no data has been pushed; the timer
-	 * will be updated on positive acks by __mptcp_cleanup_una().
-	 */
-	if (copied) {
-		if (!mptcp_rtx_timer_pending(sk))
-			mptcp_reset_rtx_timer(sk);
+	/* also retry later if unsent data is left: no ack may trigger it */
+	if ((copied || mptcp_send_head(sk)) && !mptcp_rtx_timer_pending(sk))
+		mptcp_reset_rtx_timer(sk);
+	if (copied)
 		mptcp_check_send_data_fin(sk);
-	}
 }
 
 static void __mptcp_subflow_push_pending(struct sock *sk, struct sock *ssk, bool first)
@@ -1878,13 +1875,15 @@ out:
 	if (copied) {
 		tcp_push(ssk, 0, info.mss_now, tcp_sk(ssk)->nonagle,
 			 info.size_goal);
-		if (!mptcp_rtx_timer_pending(sk))
-			mptcp_reset_rtx_timer(sk);
 
 		if (msk->snd_data_fin_enable &&
 		    msk->snd_nxt + 1 == msk->write_seq)
 			mptcp_schedule_work(sk);
 	}
+
+	/* see __mptcp_push_pending() */
+	if ((copied || mptcp_send_head(sk)) && !mptcp_rtx_timer_pending(sk))
+		mptcp_reset_rtx_timer(sk);
 }
 
 static int mptcp_disconnect(struct sock *sk, int flags);

