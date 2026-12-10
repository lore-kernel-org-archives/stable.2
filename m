Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796920899;
	b=MJF6xV4a2t/UYuFmFeIaDR1bJNv40+xxb1J3jwA2VwdfggqoP7/ni8bV+D8cwY9CGLOf
	 rFoNruJ1LBn57A/2AToryAiqmXvFy4ub9MMsupfC7CZ30hcLeNViIoprCysT2KcKFLDcj
	 T+ii6hnMGPrNjKNiwhTkx0hrgbN8Vnp5oCsgAsZHpDkmf9uygPBgpEMRgN3rqxM2ZO8Ju
	 j10gpA0qxHYot5Q1dB4TFvG5Kd6dG1+URVhL6FTWiRV1sWdjIMsTHcCy3KrBkkncaAVTt
	 PlImfSwBxEPg7yQQRau1Egx2+HwSiUAP8PXqZdvGEeq4QgRVSnJ2rgD1rVVMc8vpaIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796920899;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=gADDK8v1RA/cbI6kWrlMBKYkMTOoFVHHNJwdwcsOTHc=;
	b=EYcp0f6rI34Poorw5/h248kdBB41pvPPHHryThRt3G9xWEw2doMQe+jVvTCfQSKaxPot
	 utDREJ2V8Y5Wul75UMO9rZ+P/Ot+Fp+2Cu3Ilfp7CN+IxOgebBNrXlaRnEh/TZ/zvlFCS
	 M421HybO/7emStf2XL2UtTiQxeQ4ZW+fqPFoKGXJd/pT/quMbumJBcYIAL3Z16lnxBrLl
	 FptsJvWH6DyEjOp+0egFKsGm+tUDGDw6Pj2ISOq4zM+CvDPpdq7U+iuNBAOQPO6sMvZ9v
	 x/zVrwAfiWC5643fuEUnOIbTFeMq39No1JznMAjQ9e8GzVlLj13voi9jqmhQi1czASA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=clclw7DC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C1C7606A68C
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 16:41:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=clclw7DC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4ED881F0092B;
	Thu, 10 Dec 2026 16:41:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796920898;
	bh=gADDK8v1RA/cbI6kWrlMBKYkMTOoFVHHNJwdwcsOTHc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=clclw7DCyS+igmrN9FIJOgimxr/Q9O+R8TgB6aA7u85Rfr8sWrU61KlxT0FSyLwov
	 3DnBs5aXd+dPJe1hXpGcvguFR+K0cuwCi8A8jU19dyT8tc1mXZnxYLdGNntil8wZQq
	 2XElOh5ga+hhG9qPmNTsIG0SR2ONKZ1AkO+ny96+a6rx+Coi30hNKDsN5geH98486j
	 7B2TB+bqA2XNp6C93earBb8X1AvE1dFSHQfcKIa7neO0ohChFdQPyri6nfcMsmFRq+
	 4BwvqxHCs4JgM6C0Vm9frBHNjte8uAVchv0EJhAqrSUz8YxvOUBg7DIOwtTH0JfChE
	 phbQUKkEM+WKg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y] mptcp: push queued data on subflows falling back at the handshake
Date: Thu, 10 Dec 2026 11:41:36 -0500
Message-ID: <20261210164101.3839314-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121037-dropper-pajamas-f5d5@gregkh>
References: <2026121037-dropper-pajamas-f5d5@gregkh>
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

[ Upstream commit 595b7d49d4f1295a2be554d1048d6b5cff8d81a4 ]

With TCP Fast Open, the data written by an MPTCP server before the 3rd
ACK is not sent when this ACK arrives without MPTCP options, but only
when another event triggers a push, e.g. new data from the peer.

The previous commit pushes this data when the third ACK, with the
MP_CAPABLE option, makes a passive TFO subflow fully established. If
this ACK has no MPTCP options, e.g. because a middlebox removed them,
check_fully_established() falls back to TCP, and returns before this
push. The fallback case of mptcp_incoming_options(), which pushes the
pending data, is only reached with the next packets.

The fix used here is to push the pending data after this fallback too.
Not only for the passive TFO subflows: data can also be pending on the
client side, when the first ACK from the server has no MPTCP options,
e.g. if the window announced by the SYN+ACK was too small for it. Same
here, this data was then only sent when another event triggered a push.

This issue has been found by an AI code review agent (Clashiko), while
reviewing an earlier version of the previous commit. It has been
reproduced with a new Packetdrill test, where the MPTCP options are
removed from the third ACK. Without this patch, and before the earlier
commit "mptcp: arm the rtx timer if a push leaves data behind", this
data was not sent:

  server-tfo-fallback-write-before-3rd-ack.pkt:26: error handling packet: Timed out waiting for packet

Since this earlier commit, this data is sent, but only when the MPTCP
retransmission timer fires, here after one second, as the test increases
its interval:

  server-tfo-fallback-write-before-3rd-ack.pkt:26: error handling packet: timing error: expected outbound packet at 0.235869 sec but happened at 1.144189 sec; tolerance 0.100000 sec

The client side case has been reported by Sashiko, while reviewing an
earlier version of this commit, and confirmed with another new
Packetdrill test, where the client writes more data than the window of
the SYN+ACK, before an ACK without MPTCP options. Without this patch:

  v1_connect_fallback_pending_data.pkt:30: error handling packet: timing error: expected outbound packet at 0.251394 sec but happened at 1.195904 sec; tolerance 0.100000 sec

Two Fixes tags: the passive TFO case comes from the first commit, and
the client side one from the second one.

Fixes: 36b122baf6a8 ("mptcp: add subflow_v(4,6)_send_synack()")
Fixes: 6f8a612a33e4 ("mptcp: keep track of advertised windows right edge")
Cc: stable@vger.kernel.org
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
Link: https://patch.msgid.link/20261116-net-mptcp-misc-fixes-7-4-rc4-v1-5-bf7656de653e@kernel.org
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
[ sashal: Adjusted the insertion context to follow pr_fallback(msk) after the mptcp_try_fallback(ssk) check. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/mptcp/options.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/net/mptcp/options.c b/net/mptcp/options.c
index 4770dafef9d92..ebf3c94403985 100644
--- a/net/mptcp/options.c
+++ b/net/mptcp/options.c
@@ -1051,6 +1051,10 @@ static bool check_fully_established(struct mptcp_sock *msk, struct sock *ssk,
 		if (!mptcp_try_fallback(ssk))
 			goto reset;
 		pr_fallback(msk);
+		/* this ACK will not reach the fallback path: push from here */
+		mptcp_data_lock(sk);
+		__mptcp_check_push(sk, ssk);
+		mptcp_data_unlock(sk);
 		return false;
 	}
 
-- 
2.53.0

