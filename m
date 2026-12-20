Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797808755;
	b=zePW2mvjtmf/6cJ/fyIBLxA/al96HQJvBnUR6HmXCvgazf4Big9gFYNUkKrjjMnftnSB
	 GbghqfiCcjIA08rAo1FAOG8OijMbSHjLPPb9X/MDW1qE5wWE73BT0ZZzFLMUmnK3NIsp+
	 EdlXgRhnowjeZACbS3VXx0920fil9BWcNinnC8eJWsU7S9+BnVSgxPCvDkd3Vapoc8Sje
	 QkpQDRquhqd5W7sZTeNZpUOWfT+jlyEGaO7g2LjC98fwJsRSFgsl56/o+oeKuVjl6DnmD
	 r0GOmDGCn6FxbJNcCmcDzziEz+DC32w9w6Va5wOuMm+w3glyAxfDCntEuFNLfrbHf7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797808755;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ZiUYWQU6Vk0AXzt7Al5vkXKKleV67r7+MGXpFzX91m0=;
	b=ZmI2HU28BnfKuV5oE3XNg61qA25GBqYqOTYaWSrXqXLzxK4M1/zSKB2EpQ6oZ2ZnDsrx
	 k8+FCVzCekYdxuX6g90cuT5HZvd+wpdVziFT1kBqsH2V23d9LfxKL3uUcsqJmL6Qw7DOj
	 P2Q9GY5UVCNrZuGJ2CnExXkWf0e4wR/1v0rPvvzY4tRlUu0lx+y7Ozji+wjKq/qUv5qC+
	 jFAlf2hsfpMS/Oc+AMp8vkKV24u5iFAZdzN7y85i9mRgFgNvJeht9/+7nuJ9/k96bjCZi
	 cxB114z1veQfb5cW5yFz1R1fMzWmlptesyZOM9fZX9YgzryrJK9ALRHykEfaZdomuLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KnKVunQ1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E82B606A31A
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 23:19:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KnKVunQ1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A4D901F000D9;
	Sun, 20 Dec 2026 23:19:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797808755;
	bh=ZiUYWQU6Vk0AXzt7Al5vkXKKleV67r7+MGXpFzX91m0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KnKVunQ1BO0uW2pVSgaiuyPNFBhaSU169tHQWCCY9R5Hpb0VzX4hgkq6Db0ZH+15o
	 aKl7Xu2UN/JxI47eZT1PuhD//Ut46XR7nVaLO8MpHGipJGK16JmREhJ9yFiZxgEiRH
	 XLwZ6AIGKn3DOvj1Nwuk9hXZM2L/biLNvdyRQs8mjYwV4/KjyJK7w2llsJH6AgnClA
	 /GQtk0ViwqJVxUrsl5l9ikl/prmm2KE7dQ7GWFC01UJJ15d41gjpNkq/0P9Begga2L
	 v943k4S9Dt1kfRMIF8WTpssiGQ1NMDVbDCgTKvXAHtXyvPiQrJ/bHgYWQCq9pBQoQo
	 TlR8MbVW5phBA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Chris Mason <mason@kernel.org>,
	"Matthieu Baerts (NGI0)" <matttbe@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y] mptcp: do not fallback while old data is in flight
Date: Sun, 20 Dec 2026 18:19:13 -0500
Message-ID: <20261220231836.3375291-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026122016-unclothed-rifling-1ab3@gregkh>
References: <2026122016-unclothed-rifling-1ab3@gregkh>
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

From: Chris Mason <mason@kernel.org>

[ Upstream commit a153469511b7cfba829ba6bd3e3b20e1a2b02cf4 ]

If an established MPTCP connection falls back to TCP while a zero window
probe or reinjected data is queued or in flight, recv() can return data
twice with no error, so the stream is silently corrupted.

After a fallback mptcp_established_options() writes a DSS option only
for an infinite mapping, so an skb that mptcp_sendmsg_frag() queued with
a mapping to data sequence numbers (DSN) is sent without that mapping.
The receiver treats the bytes of the subflow, in sequence order, as the
rest of the stream, so a fallback is only correct if the subflow carries
each byte of the stream once. But allow_infinite_fallback, the flag that
permits a fallback, stays set in two cases in which old data is queued
again on the only subflow.

First, a zero window probe is a copy of the next unsent byte, mapped to
the last acknowledged DSN so that the peer drops it as a duplicate.
Second, when a subflow whose MP_JOIN handshake has failed is closed,
__mptcp_retransmit_pending_data() marks all data that has no DATA_ACK
yet as unsent, although no second subflow has joined. If the sender
falls back while such bytes are queued, they are sent without their
mapping and the receiver delivers them as new data, as here for a probe:

    sender                            receiver
    ======                            ========
    queue a probe, a copy of byte N
    get data with no DSS, fall back
                                      read, open the window
    send the probe with no DSS
                                      no DSS: fall back
                                      deliver byte N
    send byte N as data
                                      deliver byte N again /* corrupt */

The fix used here is to refuse the fallback while old data is in flight:
- when mptcp_sendmsg_frag() maps bytes to a DSN below snd_nxt of the
  MPTCP socket, set the new bit old_data_pending of the subflow, and
  store the TCP sequence number after these bytes in its new member
  old_data_end
- clear the bit in mptcp_incoming_options() when a segment with a DSS,
  other than an infinite mapping, acknowledges that sequence number
- make mptcp_try_fallback() fail while the bit is set, so that its
  callers reset the subflow
- delay the infinite mapping that answers an MP_FAIL, and the fallback
  that comes with it, to the first data that is queued with the bit
  clear, and send plain mappings until then
- after a fallback, skip data below snd_nxt in mptcp_sendmsg_frag(): a
  reinjection that has not reached the subflow yet does not set the bit

This only prevents a fallback of this side: if a middlebox removes the
DSS of these old bytes, the peer can still fall back on its own, and
deliver them as new data, as it cannot tell that they are old. The next
commits limit this case, but cannot prevent it entirely.

A consequence: if the old data reached the peer with its mapping, but
the DSS acknowledging it is still on its way back, or lost its options,
a fallback attempted meanwhile resets the subflow, although it would
have been safe. This window lasts about one round trip, or as long as
the acknowledgments lose their options.

This issue has been found with the help of an LLM, and reproduced in a
VM, with the reproducer shared with the original version of this patch:
between two unmodified Linux hosts, nftables removing the MPTCP options,
e.g. while a zero window probe is pending, or after a failed MP_JOIN.
Without this patch, the reader got some data twice, with a regular end
of file: the stream was silently corrupted:

  receiver   4.692: READ-TOTAL outcome iii-repeat-or-gap bytes 8388609 of 8388608 missing 0 twice 1 [...] end: eof
  [...]
  receiver   8.611: READ-TOTAL outcome iii-repeat-or-gap bytes 26000 of 14000 missing 0 twice 12000 [...] end: eof

Note for the backports: this patch depends on commit 119d51e225fe
("mptcp: fallback when MPTCP opts are dropped after 1st data") and
commit f8a1d9b18c5e ("mptcp: make fallback action and fallback decision
atomic"), two fixes which are in all the stable versions having the
commit below: they allowed the fallback in the reproduced cases, once
data has been acknowledged without checksums, and after a failed
MP_JOIN.

Fixes: 1e39e5a32ad7 ("mptcp: infinite mapping sending")
Cc: stable@vger.kernel.org
Signed-off-by: Chris Mason <mason@kernel.org>
[ Shorter comments. Move old_data_end to an existing hole, after
  subflow_id. Commit message: mention the reset that can now replace a
  safe fallback + how the issue was found, and its symptoms + note for
  the backports. Commit message: the peer can still fall back alone. ]
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
Link: https://patch.msgid.link/20261209-net-mptcp-misc-fixes-7-4-rc8-v1-7-60e7d20d3bb6@kernel.org
Signed-off-by: Willem de Bruijn <willemb@google.com>
[ sashal: Reduced __unused to seven bits instead of eight because stale remains in the bitfield. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/mptcp/options.c  |  6 ++++++
 net/mptcp/protocol.c | 20 ++++++++++++++++++--
 net/mptcp/protocol.h |  9 ++++++++-
 3 files changed, 32 insertions(+), 3 deletions(-)

diff --git a/net/mptcp/options.c b/net/mptcp/options.c
index a2ebfaf453c39..edb5e6f72a361 100644
--- a/net/mptcp/options.c
+++ b/net/mptcp/options.c
@@ -1316,6 +1316,12 @@ bool mptcp_incoming_options(struct sock *sk, struct sk_buff *skb)
 			return true;
 	}
 
+	/* DSS acking the old data, not an infinite map: no peer fallback */
+	if (unlikely(subflow->old_data_pending) &&
+	    !(mp_opt.use_map && !mp_opt.data_len) &&
+	    !before(TCP_SKB_CB(skb)->ack_seq, subflow->old_data_end))
+		subflow->old_data_pending = 0;
+
 	/* we can't wait for recvmsg() to update the ack_seq, otherwise
 	 * monodirectional flows will stuck
 	 */
diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
index a7ea54386c76c..471afa6c46f24 100644
--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -1356,9 +1356,16 @@ static int mptcp_sendmsg_frag(struct sock *sk, struct sock *ssk,
 	/* After the fallback, the MSS no longer includes the DSS option of the
 	 * infinite mapping: send it in a single segment.
 	 */
-	if (unlikely(mptcp_subflow_ctx(ssk)->send_infinite_map))
+	if (unlikely(mptcp_subflow_ctx(ssk)->send_infinite_map &&
+		     !mptcp_subflow_ctx(ssk)->old_data_pending))
 		copy = info->mss_now;
 
+	/* after a fallback, the subflow got all data below snd_nxt already */
+	if (unlikely(__mptcp_check_fallback(msk) &&
+		     before64(data_seq, msk->snd_nxt)))
+		return min_t(u64, msk->snd_nxt - data_seq,
+			     info->limit - info->sent);
+
 	skb = tcp_write_queue_tail(ssk);
 	if (skb && copy > skb->len) {
 		/* Limit the write to the size available in the
@@ -1435,6 +1442,12 @@ static int mptcp_sendmsg_frag(struct sock *sk, struct sock *ssk,
 	TCP_SKB_CB(skb)->end_seq += copy;
 	tcp_skb_pcount_set(skb, 0);
 
+	/* old data mapped again: no fallback until acked with a DSS */
+	if (unlikely(before64(data_seq, msk->snd_nxt))) {
+		mptcp_subflow_ctx(ssk)->old_data_end = tcp_sk(ssk)->write_seq;
+		mptcp_subflow_ctx(ssk)->old_data_pending = 1;
+	}
+
 	/* on skb reuse we just need to update the DSS len */
 	if (reuse_skb) {
 		TCP_SKB_CB(skb)->tcp_flags &= ~TCPHDR_PSH;
@@ -1464,7 +1477,10 @@ static int mptcp_sendmsg_frag(struct sock *sk, struct sock *ssk,
 out:
 	if (READ_ONCE(msk->csum_enabled))
 		mptcp_update_data_checksum(skb, copy);
-	if (mptcp_subflow_ctx(ssk)->send_infinite_map)
+
+	/* the infinite map implies a fallback: wait for old data acks */
+	if (mptcp_subflow_ctx(ssk)->send_infinite_map &&
+	    !mptcp_subflow_ctx(ssk)->old_data_pending)
 		mptcp_update_infinite_map(msk, ssk, mpext);
 	trace_mptcp_sendmsg_frag(mpext);
 	mptcp_subflow_ctx(ssk)->rel_write_seq += copy;
diff --git a/net/mptcp/protocol.h b/net/mptcp/protocol.h
index faa0752613bff..e4dd4e158e3e6 100644
--- a/net/mptcp/protocol.h
+++ b/net/mptcp/protocol.h
@@ -548,7 +548,8 @@ struct mptcp_subflow_context {
 		is_mptfo : 1,	    /* subflow is doing TFO */
 		mpc_drop : 1,	    /* the MPC option has been dropped in a rtx */
 		resetting : 1,	    /* subflow is resetting */
-		__unused : 8;
+		old_data_pending : 1, /* old_data_end not acked with a DSS */
+		__unused : 7;
 	bool	data_avail;
 	bool	scheduled;
 	bool	pm_listener;	    /* a listener managed by the kernel PM? */
@@ -572,6 +573,7 @@ struct mptcp_subflow_context {
 	u8	stale_count;
 
 	u32	subflow_id;
+	u32	old_data_end;	    /* TCP write_seq after the last old data */
 
 	unsigned long	fail_tout;
 
@@ -1253,6 +1255,11 @@ static inline bool mptcp_try_fallback(struct sock *ssk, int fb_mib)
 	struct mptcp_sock *msk;
 
 	msk = mptcp_sk(sk);
+
+	/* queued old data would be sent without mapping after a fallback */
+	if (subflow->old_data_pending && !__mptcp_check_fallback(msk))
+		return false;
+
 	if (!__mptcp_try_fallback(msk, fb_mib))
 		return false;
 
-- 
2.53.0

