Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796930571;
	b=gUi0/ByGM8SWCJ4zmC4TfV07BglMV4KeZGLRKadjA7iINtOtEPWJSDJcd0L8yVqFMBuD
	 nel4hrGbR4lt61LL63IuvjpxVpTr80F2zwxbsX0K4k4dh8aPAIiw621k5Hx7ld7LciY/6
	 4QdVz7WAE6+OggUjv4TQucVyuwppWMg68FzboiRozTOa3rpGSFpUcK82D5A9VaPi2C5r4
	 GVc9pnO2SZtk+79oaDiBYH+PPOg4KdGNMECs1E2D+baiu+Pn4cndwripE1zdjp7SLY+2p
	 +ScaqTktgSKk8u22Ubm+GHxJnvDyByXP1VCNu50rALGMW7NwGKq7ssMKf3k4m8eQYGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796930571;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=6nNIsNnJd6YtnikFFNGSzmCleEknVO2IJXePJLtWPH0=;
	b=aI/R7boUIK4nuoahYQMVbLpQe8IyqJ0uUfoLI4jrnFU3ro7Ec+AXbRyat2erBvxLWjxD
	 drF5U7TebGdOvyh3SAKSzavadSpx8Nrp+knY6HoqJGeGeKGYTC6hXOqoM6i6uNJ1Ctbnc
	 8hnw469kj7hCAWdUV+IQmRYrk6TXcM7lS+36s6citFmBS06kPqef1uKaN4Vug9z6J99ua
	 H+K4Jwxc46CoeU0SzPRyiMBQBjNjMvBAFVtSqztB9mhNtffr5/vm8CyR08jKVwtceIJjg
	 evmNQJKBGrCg9yinKIoZ0/9SKpBNumFk1aPbVeEcz9Dw3yekdCQDKh1qWN5b1zDMmhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EBtxjl8y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55BE2606A31A
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 19:22:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EBtxjl8y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2E7E41F0092B;
	Thu, 10 Dec 2026 19:22:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796930570;
	bh=6nNIsNnJd6YtnikFFNGSzmCleEknVO2IJXePJLtWPH0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EBtxjl8ywAl9j6Lj9/nu4OyyBP5WDCdKEuPWcVW+U6FRTG0tH+MIwCk6R2heZ4m49
	 lvOU1ReJlnoH0TdDNJMJRUpcepugMl1Rz1XSDN2FyVqwNbLmeibL5t0q9xAD9Y1Hx5
	 4HrtbpswpI93x7q7B9wPD6f6ItC5z1VZXQbjwvQ1moGeWXm4cExJ2JUrC5hFHDH3+F
	 BE8vCHNtzXgTl3TzHQU7jaVwTmYztSy0HU9x+QpMm8iLkD2emD/RovtSISxrfsHyy3
	 aMjDttyGPsW/vwxUlyq+POrCuQbKpY413YYicsz1sSJRLPwJE0FNWW1X3HoSzicyuZ
	 gnPm9g2/o4jZA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>,
	Petar Sakic <petar.sakic@ink.fish>,
	T S Rameshkumar <rameshkumar.t@phytecembedded.in>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y] mptcp: push queued data on passive TFO subflows becoming established
Date: Thu, 10 Dec 2026 14:22:48 -0500
Message-ID: <20261210191920.4081041-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121024-fancy-undoing-8157@gregkh>
References: <2026121024-fancy-undoing-8157@gregkh>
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

[ Upstream commit d7c650916aa1db338b39aa527594d18d557436fe ]

With TCP Fast Open, the data written by an MPTCP server before the 3rd
ACK is not sent when this ACK arrives, but only when another event
triggers a push, e.g. new data from the peer. With a request/response
protocol, the client waits for the reply, which can then stay stuck.

A SYN with a valid TFO cookie creates a child socket right away, which
can be accepted while its subflow is still in the SYN_RECV state. The
MPTCP socket is already in the ESTABLISHED state: send() puts the data
in its write queue, but this data cannot be pushed to the subflow before
it is established, see __mptcp_subflow_active(). When the third ACK,
with the MP_CAPABLE option, arrives, check_fully_established() marks
the subflow as fully established, but nothing pushes the pending data:
this ACK has no DSS option, so ack_update_msk() is not called.

The fix used here is to push the pending data when a passive TFO subflow
becomes fully established. Checking subflow->is_mptfo is not enough:
since commit e00b63056fb4 ("mptcp: fastopen: only mark MPTFO subflows
with SYN data"), it is not set when the SYN has no data, while a child
is also created in this case. syn_fastopen_child is then used instead.

This issue has been reported by a user of proxies over MPTCP: the
clients put their requests in the SYN, and the replies from the targets
close to the server were stuck. It has been reproduced with new
Packetdrill tests, where the server writes data before the third ACK,
after a SYN with and without data. Without this patch, and before the
earlier commit "mptcp: arm the rtx timer if a push leaves data behind",
this data was not sent:

  server-tfo-write-before-3rd-ack.pkt:24: error handling packet: Timed out waiting for packet

Since this earlier commit, this data is sent, but only when the MPTCP
retransmission timer fires, here after one second, as the tests increase
its interval:

  server-tfo-write-before-3rd-ack.pkt:24: error handling packet: timing error: expected outbound packet at 0.237174 sec but happened at 1.181857 sec; tolerance 0.100000 sec

Fixes: 36b122baf6a8 ("mptcp: add subflow_v(4,6)_send_synack()")
Cc: stable@vger.kernel.org
Suggested-by: Petar Sakic <petar.sakic@ink.fish>
Suggested-by: T S Rameshkumar <rameshkumar.t@phytecembedded.in>
Reported-by: Petar Sakic <petar.sakic@ink.fish>
Closes: https://lore.kernel.org/mptcp/CAFPPu1gU2Y-D+d4i3F0MoNkYK+e1U+=X3qf6QycjfKBw+8snPg@mail.gmail.com/
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
Link: https://patch.msgid.link/20261116-net-mptcp-misc-fixes-7-4-rc4-v1-4-bf7656de653e@kernel.org
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
[ sashal: Replaced the missing syn_fastopen_child flag check with !is_active_ssk(subflow). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/mptcp/options.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/net/mptcp/options.c b/net/mptcp/options.c
index 4770dafef9d92..77b749461b98e 100644
--- a/net/mptcp/options.c
+++ b/net/mptcp/options.c
@@ -1063,6 +1063,9 @@ static bool check_fully_established(struct mptcp_sock *msk, struct sock *ssk,
 
 	mptcp_data_lock(sk);
 	__mptcp_subflow_fully_established(msk, subflow, mp_opt);
+	/* Only Fast Open children reach this step on passive subflows. */
+	if (!is_active_ssk(subflow))
+		__mptcp_check_push(sk, ssk);
 	mptcp_data_unlock(sk);
 
 check_notify:
-- 
2.53.0

