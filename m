Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797538826;
	b=n6IezPRLh9m4ir/bjwPJeUN9klnc/xKwzhhOHnRaFd8gzA9KdgB5gMoUyCLyf8J3aR6F
	 GAAhDP6HVNELefIMweJgbDsksuMOmKVcBm8F2OGnC+d1KgiKaVfpfIuH72oX6zxBnhpQ1
	 sDDE3XUDPTvF/Ol0sA3daLceekRgdLQOyGC1y2C4wyIZjBVJGOuToi5fomvu9zG2W9dUa
	 0Dlt+CynIgQmrMfgRFkNywwh3c2WGCpVRl2fZ+2cV7d/wx5i1fkurXvPX7xYXe4DNXRzS
	 1sxlb0YlX1rprsrfuyHFnmF6HnKOFZl078ddW1g1k88LnYoya3JfobMkZLiJ5kjJEpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797538826;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=aokmSDtF5xiNeW36cVG+aN080PCXrO6jKfWnkEKQ8TI=;
	b=ZgstVjPYI5qSo9jMoc79xn2u4o0BigPDgOsd8kEunMBXSn0Tc9saNfl49h8YrghMtmNR
	 /JgcGQChyZ1lfneUUuHpyXTlsWvOCACZbFX7qlDgHbDvwG+nPFQ7JCHG00M36tjgjqu2g
	 seT0XT8UmQI/2VE8cRSHviGezzX5HnC7yFvOTsSPtxS7lfMShdwe4myvy9rFHodfUVxjN
	 L4jjajPqB72Yhg/CO8Bs/8LT6oQDaMITxUIRbraoClPjVPSDbruL+qyVWD11GpbRwUWRa
	 Fs3Gliq7C07TqEKMyd3hVhnEyeu6wORdPOez42pOR3kN73IaS2A4kN5wg2Nzljq8Xwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gxgmZAkU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7836606A31D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 20:20:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gxgmZAkU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0F1391F000D9;
	Thu, 17 Dec 2026 20:20:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797538825;
	bh=aokmSDtF5xiNeW36cVG+aN080PCXrO6jKfWnkEKQ8TI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gxgmZAkUmUJ1xXAOkkI342oXYowXEqAH0p+BO/ydFb8gv7zGdhLTRCVuPHDoWByHB
	 JJLlVSvLx6E1jvqci8BRO9GJjMZj7WN0HONNQqK+2tzhFaghmMQscxfypGqZnsJqQw
	 Ypor8LRKDf6gYr4aSQGvp6gzL5sdoLLZnI2wZxGxhzueKCNNlbPAX4ehI9n6OuWZT2
	 8kkSGSX2vQv40y3mDB2OqWAirxKzgn0QPY9ZRC/cUcEjelh1l55SE6M7zXNRU/5id7
	 3lFVK6mF1uHvrYgNEz4GX0nm5p/D6xG2dkPaDLSfuuNhxKX1mhuoaJdwj7gfCTUJki
	 kKb9o+E/DyBCg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y] mptcp: wake up blocked senders when no sf left
Date: Thu, 17 Dec 2026 15:20:23 -0500
Message-ID: <20261217201900.4153251-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121631-uncivil-crouton-70ae@gregkh>
References: <2026121631-uncivil-crouton-70ae@gregkh>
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

From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>

[ Upstream commit 9b69b178aa4a78e7ef4f14e3624fbf7d1ebed2bc ]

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
[ sashal: retained inet_sk_state_store() instead of mptcp_set_state() in __mptcp_close_ssk() ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/mptcp/protocol.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
index 9e8bcfafe4157..b11efa9fa5e3f 100644
--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -2578,6 +2578,8 @@ static void __mptcp_close_ssk(struct sock *sk, struct sock *ssk,
 		} else if (sk->sk_state != TCP_ESTABLISHED ||
 			   msk->in_accept_queue) {
 			inet_sk_state_store(sk, TCP_CLOSE);
+			WRITE_ONCE(sk->sk_shutdown,
+				   sk->sk_shutdown | SEND_SHUTDOWN);
 			mptcp_close_wake_up(sk);
 		} else {
 			mptcp_start_tout_timer(sk);
@@ -2911,6 +2913,7 @@ static void mptcp_worker(struct work_struct *work)
 		mptcp_do_fastclose(sk);
 		mptcp_for_each_subflow_safe(msk, subflow, tmp)
 			__mptcp_close_ssk(sk, subflow->tcp_sock, subflow, 0);
+		WRITE_ONCE(sk->sk_shutdown, sk->sk_shutdown | SEND_SHUTDOWN);
 		mptcp_close_wake_up(sk);
 	}
 
-- 
2.53.0

