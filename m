Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797804809;
	b=5jQvEBfFLca8/6CEdAKh94FotTnqYifFgXPvpXkMPVIEjyyYF/a9Im/MLqCp1/Tbb4oC
	 yKj5nvt/K4dbpxSCcDmcgk732Rrl1pIX/dmR2l66XXDykw/lpo28skcRVnIJZN3t0QjHi
	 xOk3wSwtz51mmmVw1EcjzMN+CryT+2H68BEEzAmvX2Ei84op3nvG2C1HgVBODKHMSkw/C
	 ZAMuYZRG52ACpHATHkU4N0bVebBrvVh5rnf8yj2YGn6cxo5FOKgcMbBqi0dzplfi4OVPx
	 +bWBt0fk2PMRhS/3BPsAZaJ/g+oNNrPiNmzueQklnroIY/pjJgSDNV5jsZV/LUuEP8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797804809;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=qdFGxSF1hoILYmYW8dAEAXYBQbRU0Uv9Az3djW4npU4=;
	b=D3JGeY3a4Wd2hZMDGFo6CAlEdzNCGNtlWbgiVmE9RFdkKmygST50KMfA3wVII+FNUFHt
	 GcV1NG37j2zZ+/QEBtMwgfioMWo8eGN6Q3TXePOsRKycsAw/7MUrIx5JsRvfVXtW7bbYQ
	 Y/34FJ3qAbsZQ70XkMJkp+UbGmUcBjAPrUEof+CToVqaSnBUwrWDditItm/F19VZNJ2oq
	 zDOU+WXsK9Qm4gqL5+lCBbDPuzNKmU2hbO9WjexOb4Pi8Xwtde/BJABb1qvq2x6Igs6sA
	 Mq4HLykjn+8R43KF7DBtyxKYvPbKqXZDBzvLpsXKhq3UErqtDfKoxQWlnpPvj2/CVYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ln2X3a7O;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47D5A606A335
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 22:13:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ln2X3a7O
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DC3861F000DA;
	Sun, 20 Dec 2026 22:13:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797804808;
	bh=qdFGxSF1hoILYmYW8dAEAXYBQbRU0Uv9Az3djW4npU4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Ln2X3a7OyQGg/4lbfRq2vfXdKNMasBwnaMvtQdQAINO9qs3xebZishW36DL+ZiS0L
	 ehYhQXW9nMFCi4H0YL4ahXC19ULFpTZhxleA+0q3XFWfxXO3qG9v2aTMCKoWEki1ez
	 L0AwI/YW5EjgtTYMaYlClRW0xQgUWFbR2xrVLCp1nFzv0ylSlvXznhGWnpAwc05Tuz
	 10RgvtGqmEdND2zH4PGoQcXhPe2pJKaq4PFcmln5CnMtnZnunuV+pWyTB9oRTrdLYb
	 Lg2ho43FMlrXS92ScUWWa6GSWK0E9HbxN2Ed+S64PlNYRkecl7aLpO/B3HfLNG/Cj5
	 L5mcDshtG0IRg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Chris Mason <mason@kernel.org>,
	"Matthieu Baerts (NGI0)" <matttbe@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y] mptcp: arm the rtx timer if a push leaves data behind
Date: Sun, 20 Dec 2026 17:13:26 -0500
Message-ID: <20261220221304.2325865-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026122001-desktop-sessions-4de6@gregkh>
References: <2026122001-desktop-sessions-4de6@gregkh>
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

[ Upstream commit 29a4a1f948e9b0e59f450c33523ab34e160b71b4 ]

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
[ sashal: Preserved the out: label in __mptcp_push_pending() that upstream no longer uses. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/mptcp/protocol.c | 17 ++++++++---------
 1 file changed, 8 insertions(+), 9 deletions(-)

diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
index 3778fdfe8999e..fc935c2234f78 100644
--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -1731,14 +1731,11 @@ void __mptcp_push_pending(struct sock *sk, unsigned int flags)
 		mptcp_push_release(ssk, &info);
 
 out:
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
@@ -1792,13 +1789,15 @@ static void __mptcp_subflow_push_pending(struct sock *sk, struct sock *ssk, bool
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
 
 static void mptcp_set_nospace(struct sock *sk)
-- 
2.53.0

