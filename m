Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796920414;
	b=FLF/2JZFFoBOkfw1MwVkwm/XBHkI0H9J42RLU0RrqfE568KL3iY5jDa4BaYKGTQ0HhYo
	 Evd2noXL9z6611LCYZH8E3e/0TlMjDv0VciuLU3hSpeiHBU3ae7Jv7/OiOWd0Apnn9kDF
	 kXE6Rh8NbhRpCIeLzaVNMNTiW1No5rK0CwhDTRnjJMls+Mkk41l6pm9xURd/LtoPJ8krv
	 ThWF5C9CvLmhFFsgZTZRuK8tOHlx0B+SmWnYSCjVbyW2lcbVfjQeYEsJ/bSyjuAZMdMA/
	 V6c/XaoXfws6Dkl8RoGCnpgzptuRwzsNWd8MzlXuX2Ud7GyF1OJqfZUDJ/7/FNuf+Rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796920414;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=fejuiWMSlc4sYKIobUx9EfrY79CUEPhyB3BGgMzD0es=;
	b=hlBMAa5AmQwJWBs76xh69AneRpdPb6+0S2zo9inHwE6B5Dfg4+BIoQhtKZol6Y7qRbdP
	 oqxRaA7Q4SukX41T/jC5hB/6Kxr38S6QshdSdOct6p5NI5pzP2VRm+AtXLu7dLqs9G9KV
	 Wm1F9jIggvFFVPIGSvvBnPwBUsAa2cXxz+TOyVXXHPk8eYToXwsWCImGzI//K7Hqm04CQ
	 jHjgRRd1EnWzteUhGz7VZr0K5haaeJDJSDjo3Ds35tKrUw2JneaVzwRpm1mO/PnPRZIqT
	 bG6H9b+rYJMxy6RuIOQnYOJmLurMypuBkCpP2HoQoM5vgv0xb8/XQ5kCCexfLSf5tKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UaIEBzHq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A207A606A327
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 16:33:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UaIEBzHq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 916811F0092B;
	Thu, 10 Dec 2026 16:33:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796920414;
	bh=fejuiWMSlc4sYKIobUx9EfrY79CUEPhyB3BGgMzD0es=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UaIEBzHqH8flStGctoiKG8JdSvLw0oW1vcaCh1qHKt92MVjq/DbGYVdar83mAgnW5
	 lwbR+wgD2ZJQvlBH3papCWIbyGnZeFoIERS/b5G3bosb9fTuUC7ZiJpJCVCXz29TVn
	 WPZejFH1RMu9drTt5q3KpcdJT81Fza9euN5odVazIx2acIT6e/kNAevma72jbx58p0
	 Wym0L3epBhVCBwfCJhdEBPzloFPwY9qpePbJAehMfZ3hp+BGbNZUz6z8pgLGjOCkd/
	 g9hTB1oXuLFspXagIdgGyn7l71wXf7GQSoounoBijCtmxuYOD8QdJRDl19O+aAGOcf
	 WQFe3RjAC5SIg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Chris Mason <mason@kernel.org>,
	"Matthieu Baerts (NGI0)" <matttbe@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y] mptcp: leave an orphan's DATA_FIN to the worker
Date: Thu, 10 Dec 2026 11:33:32 -0500
Message-ID: <20261210163313.3808772-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121014-diffusive-twirl-06e2@gregkh>
References: <2026121014-diffusive-twirl-06e2@gregkh>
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

[ Upstream commit 7f1c51dce304a19ea03580f4ddcb5c2b3c0229bc ]

Closed MPTCP sockets can leak until reboot, with the data in their
receive queues, which can exhaust tcp_mem and stall other TCP
connections.

Once close() has returned, only mptcp_worker() destroys an orphaned msk,
and only in the run that moves it to TCP_CLOSE: a later run returns at
once, and mptcp_schedule_work() queues no work for an msk in that state.
The receive path, in softirq, puts data on the backlog while the msk is
owned, and release_sock() calls mptcp_release_cb(), which passes the
backlog to __mptcp_move_skbs(). But __mptcp_move_skbs() calls
mptcp_check_data_fin(), which can move the msk to TCP_CLOSE, and by then
the lock owner, here the worker, no longer looks at the state:

    receive path, softirq             mptcp_worker()
    =====================             ==============
                                      not in TCP_CLOSE: no destroy
    last data, with the DATA_FIN
      the msk is owned: backlog
                                      release_sock()
                                        mptcp_release_cb()
                                          __mptcp_move_skbs()
                                            mptcp_check_data_fin()
                                              TCP_CLOSE, never destroyed

The fix used here is to queue the worker in __mptcp_move_skbs() if an
orphaned msk has a DATA_FIN to handle, instead of calling
mptcp_check_data_fin().

This issue has been found with the help of an LLM, and reproduced in a
VM, with the reproducer shared with the original version of this patch:
200,000 connections in which the server accept()s and close()s, while
the client reads the end of file, sends one byte, and closes. Without
this patch, some MPTCP sockets of the server stayed in the CLOSE state
for good, with their network namespace:

  === connections so far : MPTCP sockets of the server in the state CLOSE: 200000:722,
  [...]
  RESULT [...] | left 300 s behind the end: slab_MPTCP=722 sockets_MPTCP=722 [...]
  [...] | veth_end_left=1 slab_net_namespace_left=2 | [...]

Fixes: bc68b0efa1bf ("mptcp: move the whole rx path under msk socket lock protection")
Cc: stable@vger.kernel.org
Signed-off-by: Chris Mason <mason@kernel.org>
[ Shorter comment. Commit message: how the issue was found, and its
  symptoms. ]
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
Link: https://patch.msgid.link/20261123-net-mptcp-misc-fixes-7-4-rc5-v1-5-278042217e8d@kernel.org
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
[ sashal: Used ret instead of moved in the early-return check. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/mptcp/protocol.c | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
index fc7eb44f085e1..b1f5860e304ed 100644
--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -2190,9 +2190,15 @@ static bool __mptcp_move_skbs(struct sock *sk)
 	}
 
 	__mptcp_ofo_queue(msk);
-	if (ret)
-		mptcp_check_data_fin((struct sock *)msk);
-	return ret;
+	if (!ret)
+		return false;
+
+	/* Only the worker can close an orphan, as it must then destroy it */
+	if (!sock_flag(sk, SOCK_DEAD))
+		mptcp_check_data_fin(sk);
+	else if (mptcp_pending_data_fin(sk, NULL))
+		mptcp_schedule_work(sk);
+	return true;
 }
 
 static unsigned int mptcp_inq_hint(const struct sock *sk)
-- 
2.53.0

