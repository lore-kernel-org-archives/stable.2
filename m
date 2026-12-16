Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797420777;
	b=wVuXyWOZa9np3Kcl1+/UPJjXcSLwJu4IlxfuOc3pSrsYk3grKFAn0DaRhy2k4s+GeEmD
	 3/Ivpi1Db42cW2wYdjMAPyIe6x2caL39DdqXevtqPpz/f1bOPTXo2zxC3FF6nR0quCD8/
	 lqx7KAJKl0xe9Vy7D4mcEDS9A0mMKPZZlDVjuo4aWUHoYwWZ2AnC/Ue+YQc2GF6a+BuaA
	 uHiZ8siG4r0786D9ntBhtBovX6s/x2RxnqTpoBt/TPZEbRpwBfKZt8O1p9n+VnNLF5vFP
	 Dve+O1A/vunUJEfDIUBMr6papPLvfiaPIMAvi0Ll3gHuzzkk9lVySEsHiWKd/BoKjGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797420777;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=p5wympg7oKSTfujIm01/K/T/4MBo3uxznuVWzHsq0nQ=;
	b=z6QcCmOXM/xfQrdZQwjhoi7IG8M/9QF7Hivsa7j+hbt7ahfQm2+ep/KfO0B6z+/FvegK
	 bRAnsiJQBRvX0Uq/+Z7/tBNOgmX+0bObpfuC6LQAErXan4/q27mhyw908+3O32qZKHlk5
	 B531qvsWy6LkbedU8462WjDgzldn2Hd5RrVEE+w+Etk1zP88ZxFDrnVpmt9cch/sGwa44
	 KcU4JWIANhGx+vIwrmH8oNELOehXq1pYbOAt18cK9tU3vqht2u4CqZ03o8L3ryywTvajs
	 euc8cAvh43FClXsX4TvfTDPrRSFLMOXtAXIL0HTjfrckaPQeQ+lcHMZB4X7NIvhO/Aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vBF6Xc8s;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B2A5606A320
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 11:32:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vBF6Xc8s
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A722F1F00936;
	Wed, 16 Dec 2026 11:32:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797420777;
	bh=p5wympg7oKSTfujIm01/K/T/4MBo3uxznuVWzHsq0nQ=;
	h=Subject:To:Cc:From:Date;
	b=vBF6Xc8s4HIKqq72JaBXZe+ZUN9QJDshwyKBX/ZIDfjcM2OqH9Chc3a4Z/IpFyA79
	 ha2ZZuxVKWcFQOTrN9DoStkH6IRV2t/pE88pPaxZPcRxwn1B/OrmUWOO3EBOYTueZB
	 RZYqIXvmDjTfKPr5TBE3btTEhA5lzvaUynsDwAgY=
Subject: FAILED: patch "[PATCH] mptcp: wake up blocked senders when no sf left" failed to apply to 6.1-stable tree
To: matttbe@kernel.org,pabeni@redhat.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Wed, 16 Dec 2026 10:58:31 +0100
Message-ID: <2026121631-uncivil-crouton-70ae@gregkh>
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
git cherry-pick -x 9b69b178aa4a78e7ef4f14e3624fbf7d1ebed2bc
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121631-uncivil-crouton-70ae@gregkh' --subject-prefix 'PATCH 6.1.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 9b69b178aa4a78e7ef4f14e3624fbf7d1ebed2bc Mon Sep 17 00:00:00 2001
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Wed, 2 Dec 2026 22:29:36 +0100
Subject: [PATCH] mptcp: wake up blocked senders when no sf left

When an MPTCP socket moves to TCP_CLOSE because its last subflow is
closed, after the close timeout or not, sk_shutdown was not updated, and
no error was set in most cases. A thread blocked in send() was then
never woken up for good.

Set SEND_SHUTDOWN in these cases: no more data can be sent. The blocked
send() then returns EPIPE, as a send() called after the close timeout
already does. Reporting another error first, e.g. ETIMEDOUT as TCP does
after a timeout, would change the behaviour seen by the applications:
this is left for net-next.

This was reported on GitHub, with a reproducer: the only subflow dies by
RTO, and send() was never woken up, while it returned ETIMEDOUT after a
few seconds with TCP. With this patch, send() returns EPIPE after the
subflow timeout (like TCP) and the close timeout (by default at 60
seconds). This is also validated with new Packetdrill tests, with the
close timeout, and with a reset received in CLOSE_WAIT. Without this
patch, send() stayed blocked in both cases:

  close_timeout_blocked_send.pkt:24: runtime error: exiting while a blocking system call is in progress
  close_wait_reset_blocked_send.pkt:25: runtime error: exiting while a blocking system call is in progress

Fixes: 27e5ccc2d5a5 ("mptcp: fix dangling connection hang-up")
Cc: stable@vger.kernel.org
Closes: https://github.com/multipath-tcp/mptcp_net-next/issues/648
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
Link: https://patch.msgid.link/20261202-net-mptcp-misc-fixes-7-4-rc7-v1-6-9f03efcb1a17@kernel.org
Signed-off-by: Paolo Abeni <pabeni@redhat.com>

diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
index 1f045348764a..e89ed0b1e421 100644
--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -2756,6 +2756,8 @@ static void __mptcp_close_ssk(struct sock *sk, struct sock *ssk,
 		} else if (sk->sk_state != TCP_ESTABLISHED ||
 			   msk->in_accept_queue) {
 			mptcp_set_state(sk, TCP_CLOSE);
+			WRITE_ONCE(sk->sk_shutdown,
+				   sk->sk_shutdown | SEND_SHUTDOWN);
 			mptcp_close_wake_up(sk);
 		} else {
 			mptcp_start_tout_timer(sk);
@@ -3247,6 +3249,7 @@ static void mptcp_worker(struct work_struct *work)
 		mptcp_do_fastclose(sk);
 		mptcp_for_each_subflow_safe(msk, subflow, tmp)
 			__mptcp_close_ssk(sk, subflow->tcp_sock, subflow, 0);
+		WRITE_ONCE(sk->sk_shutdown, sk->sk_shutdown | SEND_SHUTDOWN);
 		mptcp_close_wake_up(sk);
 	}
 

