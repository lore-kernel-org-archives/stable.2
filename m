Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797787213;
	b=S6xe2P5EKReXUxHQRBYCagdP2vORPcfCch7vIkrLkgx2aEn4/LrVGSJ0+kRGAeFy9UKE
	 on/MnTOQTKLdujyP1STXMVspEmSQDZhY/WDdrGu0BW/Z82QFK8sUmh8ZGHFpXNBq/x5FD
	 g5bcwfsu/JtQh5ixrPLpAs8A71mLk/SmZGWDKKPD6svTKTf1IQL3AARgNfeU9WL7DkCK7
	 xIpSdGl0+WTppyMLzZsgxIHJe2/YiJzPFJ79Zr7xtarwHmMkBJFbElquGOCQcUccCrpTL
	 wCxl71NY5MDPP39f6OkCcs/ZQKU8euIP8VFiiNG+W7TQHzlFxg/9+4laFIfv5WBqNnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797787213;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=FbdTBbx1+aBY1q1qGpiR63rnZYFHUxFF6KRYQPTkYIA=;
	b=QQnx3mj9gwooxPgEQdEqr50xyBVDPT5mGLCHQ4F4DM5uwdz+7d68MvNWeqXmjMbXg/SD
	 U4K5IfoBFN2Q51B28g2xVN1LRo2QVjAgS8YHxl1aC3qMI+b9y2CDiQD0p3L9tjn8HxH3R
	 fynyr0DXPNXhQlCdVOK/teiYVtSy1LKtS+FQD9gkFK6b8CLI8g3yDgq9S27uXGy+dXLGq
	 VwE/9Ym1wX8pSkJxCT9fgLNzmUzTk8sePMQsYy1Jh0QoJaAozMJhsLv7/8HQ82lFufiO1
	 oM8KFyOtKvl2OEZeY7dKCP0I6MPRv/TkfauLyWqP6LZcIkDd3YN+BZ0MGthL1tkp7zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rlpCkga0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA4CB606A688
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 17:20:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rlpCkga0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3A10E1F000DC;
	Sun, 20 Dec 2026 17:20:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797787212;
	bh=FbdTBbx1+aBY1q1qGpiR63rnZYFHUxFF6KRYQPTkYIA=;
	h=Subject:To:Cc:From:Date;
	b=rlpCkga0ArpwEzsO+wNP+/PFAH9a2dGQE0rtV8G+bZjeuPgyu4fozRfrnNsju4KWB
	 txoL5/Zja44LOghrw63xxryc/ARbEOTFqp2X4NSGGVWIUQc2Z3ZkFV5GLOf/TlS9fi
	 pNR6BlgugibJIeedwKOqnVEqkM2BR91RxDxqasKg=
Subject: FAILED: patch "[PATCH] mptcp: start close timeout on initial sf shutdown" failed to apply to 6.1-stable tree
To: matttbe@kernel.org,willemb@google.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Sun, 20 Dec 2026 18:19:03 +0100
Message-ID: <2026122003-ethanol-washday-7ecd@gregkh>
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
git cherry-pick -x 7ec9d7df2f8c3a027e4f2733007f796b31eec7ee
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026122003-ethanol-washday-7ecd@gregkh' --subject-prefix 'PATCH 6.1.y' 'HEAD^..'

thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 7ec9d7df2f8c3a027e4f2733007f796b31eec7ee Mon Sep 17 00:00:00 2001
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Wed, 9 Dec 2026 13:28:49 +0100
Subject: [PATCH] mptcp: start close timeout on initial sf shutdown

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

diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
index 5493f8ec7f31..79fcebefcea5 100644
--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -2756,6 +2756,14 @@ static void __mptcp_close_ssk(struct sock *sk, struct sock *ssk,
 		} else {
 			mptcp_start_tout_timer(sk);
 		}
+	} else if (list_is_singular(&msk->conn_list) && msk->first &&
+		   mptcp_subflow_ctx(msk->first)->closing &&
+		   !inet_csk(sk)->icsk_mtup.probe_timestamp &&
+		   sk->sk_state != TCP_CLOSE) {
+		/* The initial subflow has only been shut down, and its later
+		 * close will be ignored: start the close timeout now.
+		 */
+		mptcp_start_tout_timer(sk);
 	}
 }
 

