Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797806461;
	b=hguQ2aPgUAXhRFOJiyjNHyGkjZ8S4AtxnZnmSE1Fy+5ajYZV6R5zt7tlvlfTD6HyWD1g
	 afcA8VBtCm3SiGHHpEALMvtJH2rdL/sJr/40j5PRemzIUyXGacSEAMoV19MHuipuqLQ2L
	 IlHJnViq8QuP66jgXSjdwzMek0aiVUQBUrlzWKBoyUhzMPHtoyDjV5hhmuZ5vqLs7Y5HH
	 jgaZYt0z8GBPnzTPJuQ25y8T8JaKfuC+KHZ5J2Fw74NBJjhxFEV5W1CtXMpMmlbTzsQb0
	 Ovlk3+zUN+9INAFHDe83THOiVSqo4vbvTDLGzdD4QXwItmyd8wiWr5Fs4oIAqzXTeoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797806461;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=sgj0zXP9lQus+yZnqaLm3GpSgqULZwwvv8/H5fQjBwM=;
	b=OUYUp9gs47Ep8zDjsZOd/ykERMzdyK9uN2hDvbe9OZdol5mZC8vHstS88jF+l4uOvmTs
	 Hbpaut8q+hmNeJG8OD82/xCmVLq99y68eMDllJ8YVv4mfr6yQBX+4gLEAJA2WlVbqpJXU
	 xmJdDOUMJwVEV31Va5ZbGgklzAljutqHLFtFsmCkzkFBSO22c8GHTrnrlu2hje28avhLP
	 AryUPv1i0ckU6hVqX2M91gdVz+MgjVTLysZ9y9qDfqTEgY4zSjlftF8Fh9S8xHMumVCCq
	 FoeF4vyZ3P1jMCXY1ouNXLCNYh6d/8GuoPFeYl+bCR8jDtjHF7Jn7N/x8Ztcfl0MPuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hr5Rjwvw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3180C606A68B
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 22:41:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hr5Rjwvw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CB4EF1F000D9;
	Sun, 20 Dec 2026 22:40:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797806460;
	bh=sgj0zXP9lQus+yZnqaLm3GpSgqULZwwvv8/H5fQjBwM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hr5RjwvwBx8yOqA2pinqm6vYZPAi7qNPGM0dNFiI3fAjIfhVMkJilsggiok7mhX78
	 q67DyZTBOFVyJNKEU26QWvEvtDqFxej4VemxFbhsypuMZrpiNUpHNEDj1aJVbh1Qyo
	 bJlUUZGyq/kJawLOwED7lC0Y+zO7RfBbCPOoDcjctuk6SmEN3ZxKxMm2exqOH+nYMp
	 sTjVeUuyBMn2K3DwAmmMYwGAlv/LAdWu8EeR1xxoEVK1zhpEOm9Iyz3+g/qSU1u5O5
	 hZThgnnBmPW6cvqKeiyW04scf+LTgqwZn5+X8csnJd2o/kOQzFxSmPhc8vCeBaoETr
	 CzW8gQtUfDI6w==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Chris Mason <mason@kernel.org>,
	Geliang Tang <geliang@kernel.org>,
	"Matthieu Baerts (NGI0)" <matttbe@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y] mptcp: close a subflow reset for a bad mapping
Date: Sun, 20 Dec 2026 17:40:58 -0500
Message-ID: <20261220224036.2669801-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026122018-gondola-flying-4da7@gregkh>
References: <2026122018-gondola-flying-4da7@gregkh>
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

[ Upstream commit 41cded202ca5568228236a121af8b3a2e3899565 ]

An MPTCP socket can stay in the ESTABLISHED state after MPTCP has reset
its only subflow because of data with no valid mapping, and recv() and
send() then block with no error.

If data arrives with no valid mapping and a fallback to TCP is not
possible, subflow_check_data_avail() resets the subflow: it moves the
TCP socket to TCP_CLOSE with tcp_set_state() and sends a RST. The MPTCP
worker then has to close the subflow in __mptcp_close_subflow(), and
closing the last subflow starts a timer that moves the MPTCP socket to
TCP_CLOSE. But the worker only calls that function if the bit
MPTCP_WORK_CLOSE_SUBFLOW is set, and this reset neither sets the bit nor
schedules the worker.

The fix used here is to call subflow_sched_work_if_closed() after the
reset, which sets the bit and schedules the worker. This also covers
the reset done after a bad checksum, when MP_FAIL cannot be used.

This issue has been found with the help of an LLM, and reproduced in a
VM, with the reproducer shared with the original version of this patch,
and with a new Packetdrill test: data without DSS while the fallback is
not possible, here because of out-of-order data at the MPTCP level.
Without this patch, the subflow was reset, but the MPTCP socket stayed
established, with no subflow: read() returned EAGAIN and send() timed
out, for good:

  dss_drop_ooo_reset_server.pkt:30: runtime error in read call: Expected errno 107 (Transport endpoint is not connected) but got 11 (Resource temporarily unavailable)

Fixes: 40947e13997a ("mptcp: schedule worker when subflow is closed")
Cc: stable@vger.kernel.org
Signed-off-by: Chris Mason <mason@kernel.org>
[ Add a Fixes tag. Commit message: how the issue was found, and its
  symptoms. ]
Reviewed-by: Geliang Tang <geliang@kernel.org>
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
Link: https://patch.msgid.link/20261209-net-mptcp-misc-fixes-7-4-rc8-v1-5-60e7d20d3bb6@kernel.org
Signed-off-by: Willem de Bruijn <willemb@google.com>
[ sashal: Adjusted only the patch context to match the existing subflow reset code. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/mptcp/subflow.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/net/mptcp/subflow.c b/net/mptcp/subflow.c
index 444766e62abca..566a52564b2d8 100644
--- a/net/mptcp/subflow.c
+++ b/net/mptcp/subflow.c
@@ -1373,8 +1373,8 @@ static bool subflow_check_data_avail(struct sock *ssk)
 		}
 
 		if (!mptcp_try_fallback(ssk)) {
-			/* fatal protocol error, close the socket.
-			 * subflow_error_report() will introduce the appropriate barriers
+			/* fatal protocol error, reset the subflow and let the
+			 * worker close it
 			 */
 			subflow->reset_transient = 0;
 			subflow->reset_reason = MPTCP_RST_EMPTCP;
@@ -1386,6 +1386,7 @@ static bool subflow_check_data_avail(struct sock *ssk)
 				sk_eat_skb(ssk, skb);
 			tcp_send_active_reset(ssk, GFP_ATOMIC);
 			WRITE_ONCE(subflow->data_avail, MPTCP_SUBFLOW_NODATA);
+			subflow_sched_work_if_closed(msk, ssk);
 			return false;
 		}
 	}
-- 
2.53.0

