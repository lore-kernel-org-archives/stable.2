Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797785449;
	b=zGtXfb49M8LiJfByfVqW8BxNutuJa/sRhVzXsrpU/z5v+xRzv/YWxbrx2Wvhs2BmE+4P
	 jCrwtMI/j19i0142ISm5YCxuR5nNxEF2cBGOru6CxpmUd9431edDrvVZlzD8/APxQjUmv
	 2mrNa0tThnEL2/X/Ys5koFYAy6iRVEIUUeJd/eOctQkp/7pobj4HND3BC5P4rurvxnNmf
	 qCezrDqkl5cP/hMKWOOSVGQf9ICvtqb/mrzHbzUFBa2/64VnCyy9drEmb1Gy9ZpN0ZYYb
	 VUd6v5/92YPHTL4MWmSb2I4fYVhPoU2jhvIww2lJaaxaKgeEVoB7bBjOwBpjaMXEV7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797785449;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=wBaj1iuuLNdYcU9+i6agR015nMMuxV2+2asaH8/9+fc=;
	b=ssq67HxRx73F1FeoxzHjgz/sf8wPvyZ8SkqGo7qTL8MH0gf0GFzX5fyoSHy4rZKmpw/b
	 OSdYSA4zectlVnd2xUp0t90QRdmkDQJrgiTm3GUYcmgcUEbyzRnawgHR9gaYau90+sf+Z
	 mnLpPQixF/Lfy7JDcwY9aCS0InhVkN4Q0lu0uyxD2jDtvYPulvjI4DaXASEf/PJuJcztr
	 IlQ+CQ8N0GGsmxUC5sA1fDpVqJCVUe76t/U5W0ipYwZ0glfntNNuvq1t/O6XCMOGlNOYP
	 w3So9YhZP4ujcWAljZXYRGSjVck6Bich8+rGDa36uba/I6VYpXjMJ8E1IN+qKFMPdqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=c4rSMchC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BB8D606A31A
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 16:50:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=c4rSMchC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 99C421F000DA;
	Sun, 20 Dec 2026 16:50:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797785449;
	bh=wBaj1iuuLNdYcU9+i6agR015nMMuxV2+2asaH8/9+fc=;
	h=Subject:To:Cc:From:Date;
	b=c4rSMchCmim1/Bg/wTHC/7dX8BaZVJ5UWTio9+BWSYKGrcLmY0QUwOA37JurzLA1y
	 zuGQxM4KsSZjWBne7nlxj+WTRa6dfJlAwefYAdpJudpwt1p2Flm0LSf3AtzKbGmWWj
	 rhCURBaXE16WXIcXMvnZjlzDUCJol9AlgN/SZ9M8=
Subject: FAILED: patch "[PATCH] mptcp: don't resend data acked without MPTCP opts" failed to apply to 6.12-stable tree
To: matttbe@kernel.org,willemb@google.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Sun, 20 Dec 2026 17:46:00 +0100
Message-ID: <2026122000-dioxide-scrunch-010f@gregkh>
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
git cherry-pick -x 2bf5f1f400fa7dfd44ec1a0a6a966ce7c070960b
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026122000-dioxide-scrunch-010f@gregkh' --subject-prefix 'PATCH 6.12.y' 'HEAD^..'

thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 2bf5f1f400fa7dfd44ec1a0a6a966ce7c070960b Mon Sep 17 00:00:00 2001
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Wed, 9 Dec 2026 13:28:55 +0100
Subject: [PATCH] mptcp: don't resend data acked without MPTCP opts

The previous commit resets the subflow, instead of resending data that
has been acked without MPTCP options, but only if this data had already
been resent. Data acked without these options the first time was still
resent once: a peer that had fallen back to TCP alone, e.g. because a
middlebox removed the DSS of new data after a zero window probe,
delivered it a second time to the application, without error.

Track the TCP sequence number acked with MPTCP options, to also catch
data acked without them the first time. Only before any MP_JOIN subflow
has been established, also for the data already resent: after that, the
peer can no longer fall back to TCP, and the Data ACK can be omitted
when its value does not advance, see RFC 8684, sections 3.7 and 3.3.2.
On a single subflow, a peer omitting the Data ACK like this can then see
its subflow reset if this Data ACK is lost, as before at the next
resend, or if it drops data after having acked it at the TCP level.

This issue has been reported by Clashiko, and reproduced with a new
Packetdrill test: data acked without MPTCP options was resent at the
MPTCP level, instead of a reset:

  dss_resend_after_bare_ack_reset_server.pkt:28: error handling packet: live packet payload: expected 0 bytes vs actual 1000 bytes

Two other new tests check that this data is still resent after a join,
but not after a join rejected by the peer.

Fixes: 119d51e225fe ("mptcp: fallback when MPTCP opts are dropped after 1st data")
Cc: stable@vger.kernel.org
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
Link: https://patch.msgid.link/20261209-net-mptcp-misc-fixes-7-4-rc8-v1-9-60e7d20d3bb6@kernel.org
Signed-off-by: Willem de Bruijn <willemb@google.com>

diff --git a/net/mptcp/options.c b/net/mptcp/options.c
index 7274ece00bfd..d69f9af2e499 100644
--- a/net/mptcp/options.c
+++ b/net/mptcp/options.c
@@ -1046,6 +1046,10 @@ static bool check_fully_established(struct mptcp_sock *msk, struct sock *ssk,
 		pr_warn_once("bogus mpc option on established client sk");
 
 set_fully_established:
+	/* the peer can no longer fall back to TCP */
+	if (subflow->request_join)
+		set_bit(MPTCP_JOINED, &msk->flags);
+
 	if (mp_opt->deny_join_id0)
 		WRITE_ONCE(msk->pm.remote_deny_join_id0, true);
 
@@ -1278,11 +1282,16 @@ bool mptcp_incoming_options(struct sock *sk, struct sk_buff *skb)
 	if (!check_fully_established(msk, sk, subflow, skb, &mp_opt))
 		return sk->sk_state != TCP_CLOSE;
 
-	/* MPTCP opt acking the old data, not an infinite map: no fallback */
-	if (unlikely(subflow->old_data_pending) && mp_opt.suboptions &&
-	    !(mp_opt.use_map && !mp_opt.data_len) &&
-	    !before(TCP_SKB_CB(skb)->ack_seq, subflow->old_data_end))
-		subflow->old_data_pending = 0;
+	/* MPTCP opts, not an infinite map: the peer did not fall back */
+	if (mp_opt.suboptions && !(mp_opt.use_map && !mp_opt.data_len)) {
+		u32 ack_seq = TCP_SKB_CB(skb)->ack_seq;
+
+		if (after(ack_seq, subflow->opt_ack_seq))
+			subflow->opt_ack_seq = ack_seq;
+		if (unlikely(subflow->old_data_pending) &&
+		    !before(ack_seq, subflow->old_data_end))
+			subflow->old_data_pending = 0;
+	}
 
 	if (unlikely(mp_opt.suboptions != OPTION_MPTCP_DSS)) {
 		if ((mp_opt.suboptions & OPTION_MPTCP_FASTCLOSE) &&
diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
index 24c8c68ee664..bfbf33ec3a4b 100644
--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -1038,6 +1038,9 @@ static void mptcp_subflow_joined(struct mptcp_sock *msk, struct sock *ssk)
 {
 	mptcp_subflow_ctx(ssk)->map_seq = READ_ONCE(msk->ack_seq);
 	msk->allow_infinite_fallback = false;
+	/* an active join is added once fully established, see options.c */
+	if (!mptcp_subflow_ctx(ssk)->request_join)
+		set_bit(MPTCP_JOINED, &msk->flags);
 	mptcp_event(MPTCP_EVENT_SUB_ESTABLISHED, msk, ssk, GFP_ATOMIC);
 }
 
@@ -1500,10 +1503,12 @@ alloc_skb:
 		copy = 1;
 	}
 
-	/* old data acked without MPTCP opts: the peer may have fallen back */
+	/* data acked without MPTCP opts: the peer may have fallen back, only
+	 * possible before a join, see RFC 8684
+	 */
 	if (unlikely(before64(data_seq, msk->snd_nxt) &&
-		     subflow->old_data_pending &&
-		     !before(tcp_sk(ssk)->snd_una, subflow->old_data_end))) {
+		     !test_bit(MPTCP_JOINED, &msk->flags) &&
+		     after(tcp_sk(ssk)->snd_una, subflow->opt_ack_seq))) {
 		tcp_remove_empty_skb(ssk);
 		MPTCP_INC_STATS(sock_net(ssk), MPTCP_MIB_FALLBACKFAILED);
 		subflow->reset_transient = 0;
diff --git a/net/mptcp/protocol.h b/net/mptcp/protocol.h
index be756d292776..550aed4f2c59 100644
--- a/net/mptcp/protocol.h
+++ b/net/mptcp/protocol.h
@@ -118,6 +118,7 @@
 #define MPTCP_WORK_CLOSE_SUBFLOW 3
 #define MPTCP_RTX_ENABLED	4
 #define MPTCP_ORPHAN_COUNTED	5
+#define MPTCP_JOINED		6
 
 /* MPTCP socket release cb flags */
 #define MPTCP_PUSH_PENDING	1
@@ -644,6 +645,7 @@ struct mptcp_subflow_context {
 	int     cached_sndbuf;	    /* sndbuf size when last synced with the msk sndbuf,
 				     * protected by the msk socket lock
 				     */
+	u32	opt_ack_seq;	    /* highest TCP ack_seq with MPTCP opts */
 
 	struct	sock *tcp_sock;	    /* tcp sk backpointer */
 	struct	sock *conn;	    /* parent mptcp_sock */
diff --git a/net/mptcp/subflow.c b/net/mptcp/subflow.c
index 973024a1ff4d..856bebda076b 100644
--- a/net/mptcp/subflow.c
+++ b/net/mptcp/subflow.c
@@ -587,6 +587,7 @@ static void subflow_finish_connect(struct sock *sk, const struct sk_buff *skb)
 
 	msk = mptcp_sk(parent);
 	subflow->rel_write_seq = 1;
+	subflow->opt_ack_seq = tcp_sk(sk)->snd_una;
 	subflow->conn_finished = 1;
 	subflow->ssn_offset = TCP_SKB_CB(skb)->seq;
 	pr_debug("subflow=%p synack seq=%x\n", subflow, subflow->ssn_offset);
@@ -2159,6 +2160,7 @@ static void subflow_ulp_clone(const struct request_sock *req,
 	new_ctx->tcp_state_change = old_ctx->tcp_state_change;
 	new_ctx->tcp_error_report = old_ctx->tcp_error_report;
 	new_ctx->rel_write_seq = 1;
+	new_ctx->opt_ack_seq = tcp_rsk(req)->snt_isn + 1;
 
 	if (subflow_req->mp_capable) {
 		/* see comments in subflow_syn_recv_sock(), MPTCP connection

