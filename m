Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797859093;
	b=fPwSKW5fHP/uiR3TLJbegMRya8TqopSHTEt1broWsAXjXIQGaDgt4NqN5tttKPeMAueG
	 lbzFPwDh+xTebCgKe52IsvurTNiSByXm13S0we88nd77GWiHedoeokXYY9EcXAbLS7ojC
	 L6Tngl9VakilTUdFZOluAKhIoRg5hiJa70ePjbFSUlvGqA3+lL+3RMXVTpgN1Qp3yrYgk
	 qNoS6kEE59oliAKheseaQIx4M2xS7pfFKRo9Mum7nkcrd2n2zU8OBz6XpmGriLcljUWip
	 fsUZ+BfeL+xErGJQJDEdHL+ikej88Am7ZUikutuezNIZUPNkGjL91dHVLryu6WPcDVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797859093;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=LdX/FYWtHhVhRk4eNgc1nRP4kGgK3ze1atX2px71OYw=;
	b=yn3vyGobJrw9qzzrFGe42sxvju+3blXX8ruEvHPvxlIBSfZZLs5kcqsbn0sW96C93YOZ
	 dyi8x7bKVs60dfZGgtMPEGeV76GC1c5uCOQdrAsguK/uXJP6LcjYjdNm+nul8g4s7hSr1
	 u+WPULAZPhFeNdxIXqE6xrfPNMon6r1PMMgyTtsFPySxyfytEzLEZtAoBux0zd4lkAFr9
	 rEv4770u4miDJDdaG3kn8pQ9jwkuPDtlVKf6sJAS4tGv+WOr9LDlG2xE/KJjtMqEnM4YK
	 mhbt7csI/FFnxTApL/dEKx7pB688XYQeRYknsbCwILple97wgS2XESMZWhSli15JQag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PnjZ66qj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF6D6606A31A
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 13:18:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PnjZ66qj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 266E61F000D9;
	Mon, 21 Dec 2026 13:18:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797859093;
	bh=LdX/FYWtHhVhRk4eNgc1nRP4kGgK3ze1atX2px71OYw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PnjZ66qjEEAoypAvbGkJdRjVDLggzxm0cFGcKcm9xPSQuhDLMLxRpVUstPeixNppr
	 L95dRnqgNck/DOvb7SmRg2QKisFyXy63OYaAHmHHi8h6ZhDaIIx2Di0tMjl/xkyqHd
	 6MXxdJ3gp8fI0mYZqk8yhadCPmsJ5Idh1ayqtx1f5QtjSdfCL7a4fbkKyuOCBpxMmd
	 e5RxDv9LjWoa2V8Dlh9kIxp9688SxYHQtEGrsSI0HDCdDpUNu8QgKMwvKzBfvf5nr1
	 JLKaqD+oDhnRNxZsu5EdeVxBNAtWieyMt5b2K7N4sGhn6oVgQgk1vS5OIWWGHGzlyl
	 sf+njH2G+UxYA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y] mptcp: start close timeout on initial sf shutdown
Date: Mon, 21 Dec 2026 08:18:12 -0500
Message-ID: <20261221130643.2631548-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026122003-ethanol-washday-7ecd@gregkh>
References: <2026122003-ethanol-washday-7ecd@gregkh>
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

[ Upstream commit 7ec9d7df2f8c3a027e4f2733007f796b31eec7ee ]

When the initial subflow is closed while it is not in TCP_CLOSE, e.g.
after a FIN without DATA_FIN from the peer, it is only shut down, and
stays in the connection list. The check for an MPTCP socket without
subflows then missed it: it only looks for an initial subflow in
TCP_CLOSE, and when this subflow reaches this state later on,
mptcp_close_ssk() ignores it, as it has already been processed. A
socket still owned by the application then stayed without any usable
subflow, without close timeout nor error, and with blocked send() or
recv() calls, for good.

When only this shut down initial subflow remains, start the close
timeout, if it is not running yet.

This issue has been found by an AI code review agent, while reviewing a
similar fix, and also reported by Sashiko. It has been confirmed with a
new Packetdrill test: the peer closes the only subflow with a FIN,
without DATA_FIN. Without this patch, send() stayed blocked:

  subflow_fin_blocked_send.pkt:26: runtime error: exiting while a blocking system call is in progress

The check only looks at TCP_CLOSE since the commit below, and
mptcp_close_ssk() ignores this subflow in this state since commit
d82809b6c5f2 ("mptcp: avoid duplicated SUB_CLOSED events"), which is in
all the stable versions having the commit below.

Fixes: 27e5ccc2d5a5 ("mptcp: fix dangling connection hang-up")
Cc: stable@vger.kernel.org
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
Link: https://patch.msgid.link/20261209-net-mptcp-misc-fixes-7-4-rc8-v1-3-60e7d20d3bb6@kernel.org
Signed-off-by: Willem de Bruijn <willemb@google.com>
[ sashal: replaced subflow->closing with subflow->close_event_done ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/mptcp/protocol.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
index 3778fdfe8999e..6ff729d67325d 100644
--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -2601,6 +2601,14 @@ static void __mptcp_close_ssk(struct sock *sk, struct sock *ssk,
 		} else {
 			mptcp_start_tout_timer(sk);
 		}
+	} else if (list_is_singular(&msk->conn_list) && msk->first &&
+		   mptcp_subflow_ctx(msk->first)->close_event_done &&
+		   !inet_csk(sk)->icsk_mtup.probe_timestamp &&
+		   sk->sk_state != TCP_CLOSE) {
+		/* The initial subflow has only been shut down, and its later
+		 * close will be ignored: start the close timeout now.
+		 */
+		mptcp_start_tout_timer(sk);
 	}
 }
 
-- 
2.53.0

