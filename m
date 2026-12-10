Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796896820;
	b=HVi7NaLMgdsg1TqzT1P9t+T25QYx5FFqXS/NVAj2AZzYiBT6ujvCV6Jy2MNPVTBYxZWi
	 9Y2nWwJvGcgszIZ497HL+QMzxGFvOovYqppGajjwFj9leUQxPwjqPLW+Qwnc70cXcHWby
	 Ca7lM3yRyZQZOA0oR7J1AoURqBMkx+R+GYvLnaoZGxidfN7upoowauAiIUA8zrf+GHzRi
	 cc4J4FCPNQpKe7An0J3nEcf7eoZFwa/DgJWvUhxb8Z5N5d/+R66E49B5H95BBGpXS/SZB
	 +QFJa64lz+QQoWcO08eZO4cBlr5sLbcvv6NAoGsN2Qnh8hX4r23U7JfPn8ATEqxsO1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796896820;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=8YhkOUvp54RSHx9cjm+vIwQCEE8ASMdY/8EFHqhxavw=;
	b=D33Rwhp/rElWJ2XZDY2/q6ElJYM3tQYdl2JYMGsmt7FcnW5aE0hlnfKvD7DOABVi2ZgK
	 EXYySxmclDLgcXJrAPrhXGqpHMoQ21+AIv+pAw6/1d1tGBmKe84VF1h8wscMBGqqoyRwN
	 +9GiU/6qmpI8l7Wg6+8qxz8w45KccyscCLDL3jSc5jzIQPSdwu1Z3Ifm7NoMc9BLrr7sO
	 kOzOw4D6uC/un/YmBI07+QrbIVDQFohNbMFZsZZgdvp0UwafiO42ffDZx/zdKCyayxc8g
	 4eNSD25H+Gi52uh8U11lpgJuN6Ccx2vkNys2ZUcVRFuKIsAjCw1MovsY8bwY4WRrKJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0cVTkF6s;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DE2D606A31D
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 10:00:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0cVTkF6s
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CECBC1F00A06;
	Thu, 10 Dec 2026 10:00:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796896820;
	bh=8YhkOUvp54RSHx9cjm+vIwQCEE8ASMdY/8EFHqhxavw=;
	h=Subject:To:Cc:From:Date;
	b=0cVTkF6sg6H8JyqITGqbhlUxatbHHI3ZJLfCH01PVuTeXvla0LSDgtoR7My7+PuJY
	 Ufxcp0GowqDivTpNvJ4sdbptoK9b41xBCG/T9YNUJyBjiHv3UkI8g74vU1cv5K+ME3
	 fdMdLUpFJY6Ho3s0rnHJeaGrUmlbo+ez0zMNEiIg=
Subject: FAILED: patch "[PATCH] mptcp: leave an orphan's DATA_FIN to the worker" failed to apply to 6.18-stable tree
To: mason@kernel.org,matttbe@kernel.org,pabeni@redhat.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Thu, 10 Dec 2026 11:00:14 +0100
Message-ID: <2026121014-diffusive-twirl-06e2@gregkh>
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


The patch below does not apply to the 6.18-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.18.y
git checkout FETCH_HEAD
git cherry-pick -x 7f1c51dce304a19ea03580f4ddcb5c2b3c0229bc
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121014-diffusive-twirl-06e2@gregkh' --subject-prefix 'PATCH 6.18.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 7f1c51dce304a19ea03580f4ddcb5c2b3c0229bc Mon Sep 17 00:00:00 2001
From: Chris Mason <mason@kernel.org>
Date: Mon, 23 Nov 2026 14:24:53 +0100
Subject: [PATCH] mptcp: leave an orphan's DATA_FIN to the worker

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

diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
index a700eb698264..1431e56b9274 100644
--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -2306,9 +2306,15 @@ static bool __mptcp_move_skbs(struct sock *sk, struct list_head *skbs, u32 *delt
 	}
 
 	__mptcp_ofo_queue(msk);
-	if (moved)
-		mptcp_check_data_fin((struct sock *)msk);
-	return moved;
+	if (!moved)
+		return false;
+
+	/* Only the worker can close an orphan, as it must then destroy it */
+	if (!sock_flag(sk, SOCK_DEAD))
+		mptcp_check_data_fin(sk);
+	else if (mptcp_pending_data_fin(sk, NULL))
+		mptcp_schedule_work(sk);
+	return true;
 }
 
 static bool mptcp_can_spool_backlog(struct sock *sk, struct list_head *skbs)

