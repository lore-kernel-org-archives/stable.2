Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797426193;
	b=J3MU2+TzxCY5r9/PA53NHl3APsqfjUPVfQbixNKqgS1mr/ARjUEC62S1TBEiCVhTOLh/
	 mzMTa/sdEY7WV6LY3xvSOZUhvy8jlDgpWBuHM80BBKHYMZ9jWQAT9WcG6wuGA2ZBgLYVb
	 AN+7Ey6F3xJsTPZyEPhhhKtszcmSsmVvX0vqOcnkrE1nSY3TTMTpZYPDTzCZMIKjodf4c
	 pUf1iSUnyIcNseFtm84GdYei0+GFhnD5sjKLSZiQ9xSCZ4+rHG0lHF5ciAky8H2hoytLb
	 jemH6y5V3Bn3pVczTmJejWRQO6JoqBqHKN8tJ+HaRG9oQ/SwZiwgD6fYUpJYRsamlhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797426193;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=LBVSj8Ox/WrWHYPYDGTRDn/6+CNnNuNVMJqubbboGWk=;
	b=gSjH22qSCAezQyWzSczxTT9YTpJJz5LeadmVr33QpVzUtE/ny1IDv2ZVG/RxW+0VU6J1
	 CMNLAt8zfm7ZuVAtXBDPEdEyC69Z48nNB5xT0kTNiAtDnxy99Q59eP0a6J5z7bU48tkfR
	 wL7XQhvHgqOYc9sqsPDRLwLhYlIxmeQs3E+FJaLorp224bOjiNpicYMmHy9Vyj+SA0ife
	 CDA9Eyfvxo80ZkdqOLJkSl94bHw5LzvBRNdtKBj3rXeY09Xpy8sIST7HWqxTWql6TqWXn
	 +Y0gcA/hQqPTVrOYqNe3aCtKH1XR+vA7cHimUPCOg/3V7uZlZQLjz9aKz7uXqgrJ32A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zlR0yIk6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E551B606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 13:03:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zlR0yIk6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4468A1F00936;
	Wed, 16 Dec 2026 13:03:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797426192;
	bh=LBVSj8Ox/WrWHYPYDGTRDn/6+CNnNuNVMJqubbboGWk=;
	h=Subject:To:Cc:From:Date;
	b=zlR0yIk6JDlxhxlhKtudDryOQqURFtyZ/S8ogyjEQsYSj6Y0qE0oQhr/xtDAb3g66
	 Q4TY7/evvDgvwLgLVNFHWX1yfygTgmFvr+4v81f52VyvGGIwt67l+PC/wS+ZyNAO1W
	 eeoOjXdojpbZOOLqBIa1VNRf+1/xslgvIYruXCJw=
Subject: FAILED: patch "[PATCH] mptcp: limit an orphan probing a zero window" failed to apply to 6.1-stable tree
To: matttbe@kernel.org,martineau@kernel.org,pabeni@redhat.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Wed, 16 Dec 2026 13:01:58 +0100
Message-ID: <2026121658-flaccid-kooky-b8ad@gregkh>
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
git cherry-pick -x 0d3e282cfc3542f17a6e5dc1726a3ceca358a90e
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121658-flaccid-kooky-b8ad@gregkh' --subject-prefix 'PATCH 6.1.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 0d3e282cfc3542f17a6e5dc1726a3ceca358a90e Mon Sep 17 00:00:00 2001
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Wed, 2 Dec 2026 22:29:33 +0100
Subject: [PATCH] mptcp: limit an orphan probing a zero window

Since the previous commit, an orphan with data to send is kept while
the peer acks something, at least the window probes: a peer keeping its
window closed, e.g. not reading, could then keep the orphan forever.

TCP limits this for its orphans: tcp_probe_timer() aborts them instead
of probing again after the max interval. The subflows of an MPTCP orphan
are not orphaned: they probe again then, and back off once more, up to
tcp_retries2. So check if TCP would have aborted them, when the close
timeout expires. Same with data in flight, when the peer has shrunk its
window to zero: tcp_retransmit_timer() only aborts orphans then.

Two corner cases needing non-default settings are not covered, which is
fine: an idle subflow refreshed by keepalives still keeps the orphan
when the stale detection is disabled, and tcp_orphan_retries is ignored.

This was found by an AI code review agent, while reviewing the previous
commit. With its reproducer and a long pause, the orphan was kept until
the end of the pause. It is now reset as TCP does, respecting
tcp_retries2.

Note for the backports: this patch is needed with the previous one, and
before v6.15, tcp_rto_max() can be replaced by TCP_RTO_MAX.

Fixes: e16163b6e2b7 ("mptcp: refactor shutdown and close")
Cc: stable@vger.kernel.org
Reviewed-by: Mat Martineau <martineau@kernel.org>
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
Link: https://patch.msgid.link/20261202-net-mptcp-misc-fixes-7-4-rc7-v1-3-9f03efcb1a17@kernel.org
Signed-off-by: Paolo Abeni <pabeni@redhat.com>

diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
index 82a0cbe38192..96b3baef341f 100644
--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -2814,6 +2814,32 @@ static bool mptcp_close_tout_expired(const struct sock *sk)
 		  inet_csk(sk)->icsk_mtup.probe_timestamp + mptcp_close_timeout(sk));
 }
 
+/* Would TCP abort this subflow if it were an orphan probing a zero window? */
+static bool mptcp_subflow_probe_timed_out(struct sock *ssk)
+{
+	u8 retries2 = READ_ONCE(sock_net(ssk)->ipv4.sysctl_tcp_retries2);
+	struct inet_connection_sock *icsk = inet_csk(ssk);
+	const struct tcp_sock *tp = tcp_sk(ssk);
+	unsigned long limit;
+	bool slow, ret;
+	u64 when;
+
+	slow = lock_sock_fast_nested(ssk);
+	limit = tcp_rto_max(ssk);
+	if (tp->packets_out) {
+		ret = !tp->snd_wnd && icsk->icsk_rto >= limit;
+	} else {
+		if (icsk->icsk_backoff < retries2)
+			limit *= 2;
+		/* a shift of 32 already exceeds the limit */
+		when = (u64)icsk->icsk_rto << min_t(u8, icsk->icsk_backoff, 32);
+		ret = tcp_send_head(ssk) && when >= limit;
+	}
+	unlock_sock_fast(ssk, slow);
+
+	return ret;
+}
+
 /* Before its DATA_FIN, keep an orphan while a subflow can send its data */
 static bool mptcp_orphan_keep(struct sock *sk)
 {
@@ -2829,7 +2855,8 @@ static bool mptcp_orphan_keep(struct sock *sk)
 		/* a live peer acks at least the probes, every TCP_RTO_MAX */
 		if (__mptcp_subflow_active(subflow) &&
 		    tcp_jiffies32 - READ_ONCE(tcp_sk(ssk)->rcv_tstamp) <
-		    2 * TCP_RTO_MAX)
+		    2 * TCP_RTO_MAX &&
+		    !mptcp_subflow_probe_timed_out(ssk))
 			return true;
 	}
 

