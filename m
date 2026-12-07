Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796649059;
	b=PKZZ6sOlo1+JxnQ9ebhfcfQvllMuyR+hjTyX4GfL0+XiEjQIdhxpS6/18qMbWerba6jl
	 mUENcst9/IPxGeonB1anRhL5da96ZZ5YMMKCobu48wgSsRJcDdr6reDh6XIR2bGHGnsi0
	 3dLCCK7K5k6RId6glCnaYOw/wZ8JHVO0D0KwPt9xvKiJ4bZfXY5y782R17uGvJjuHDpEv
	 FA3atdJ7ubL0RGCsA/tmtJ9CXMui/L0PUTA0gvRLW50pApNQo0tEa+w96T/nML61qEQ9s
	 WSPwVMLH77fuUZTXPTSTQ9NXh2Nxwt7YzhFV+RNi9YgS/1Cgm+4dtEpM5pbnf2xVvNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796649059;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=SpU5BKpTfbTACVrcYRBsn9OWLLbM4RyI8b2sWADhFQ4=;
	b=CGA5zuM+cEBgmKkHbsnFSjD1OrstuACflubXwaACOUjkqdMrBWRoHaAJGZjtAU+BULtJ
	 Vrq8pK1JRCQiQz9z3uZ4Iqm4knBKlQBiD4NDhqdU9+xknwNcZuRkV/eSimmcJ5NW2eOwm
	 ctz9Allu8md7Di5k3uYezoM6BNtmT8sjLbOE379jp+IUeuUaupF6Pz/HPb+uy8OB/d7P/
	 xyA0B7v8uOrGX1JWVallZgeZfny7VHIvSUv72CazCRROd33iw+hX+hlCE/k9CPR20nVvg
	 8p/bspxmFsb/s08aOweWyjKHeU0kQKwS61RT0SYIvJ/17Afku7rT0+jgw0qukaH7jmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=SX7DCsG8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3748A606A31D
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 13:10:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=SX7DCsG8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A81911F0093B;
	Mon,  7 Dec 2026 13:10:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796649059;
	bh=SpU5BKpTfbTACVrcYRBsn9OWLLbM4RyI8b2sWADhFQ4=;
	h=Subject:To:Cc:From:Date;
	b=SX7DCsG8uIyPwVWbTGt8sHLWMH5A/91i6jku38Xsik0FMhfKI5RN5fd6jub1jTmUL
	 T3eu0IcVpNm2Ro8eCrrUok4cDgrBQyyhQBgRQK5i3GnlFNICmoua6BGgmYKYb9pVdP
	 e4/YQrKL7r0vwOv/oqNNoeLzQt0f2O1YTMiV0xdo=
Subject: FAILED: patch "[PATCH] tcp: drain the queues of a listen() that fails" failed to apply to 6.1-stable tree
To: mason@kernel.org,kuniyu@google.com,matttbe@kernel.org,pabeni@redhat.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Mon, 07 Dec 2026 22:10:47 +0900
Message-ID: <2026120747-prism-fondling-100c@gregkh>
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
git cherry-pick -x 90fecf4749729166fc823ffe101d27e595cb5fde
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026120747-prism-fondling-100c@gregkh' --subject-prefix 'PATCH 6.1.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 90fecf4749729166fc823ffe101d27e595cb5fde Mon Sep 17 00:00:00 2001
From: Chris Mason <mason@kernel.org>
Date: Mon, 23 Nov 2026 14:24:49 +0100
Subject: [PATCH] tcp: drain the queues of a listen() that fails

If listen() fails on a TCP socket that has listened before, the sockets
of connections from the earlier listen() can leak, together with their
network namespace.

inet_csk_listen_start() sets TCP_LISTEN before it calls get_port() and
hash(), and its error path sets TCP_CLOSE again, then purges the Fast
Open RST queue since commit 342e62fd34c2 ("tcp: purge Fast Open RST
queue when listen() fails"), but not the accept queue. Pending request
socks outlive an earlier listen() and still point to the socket, so in
TCP_LISTEN, inet_csk_reqsk_queue_add() adds them to the accept queue,
with their new child. These entries, and the sockets that they hold,
are never freed, since close() drains this queue only in TCP_LISTEN and
the next listen() stores NULL in rskq_accept_head.

The fix used here is to call inet_csk_listen_stop() after the error path
sets TCP_CLOSE, which also purges the RST queue, except for an MPTCP
subflow, which needs mptcp_subflow_queue_clean() first: only its RST
queue is purged here, and mptcp_listen() has to drain its accept queue,
which is done in the next patch, "mptcp: drain the queues of a listen()
that fails".

This issue has been found with the help of an LLM, and reproduced in a
VM, with the reproducer shared with the original version of this patch,
run as an unprivileged user: listen() failing with EADDRINUSE in a loop,
while the connections of an earlier listen() complete. Without this
patch, sockets were leaked, and network namespaces too when each round
was in its own one, without any message from the kernel:

  result: request socks: 10000 made, 2535 left. Sockets: 33373 made, 5070 left
  [...]
  result: namespaces: 1000 made, 694 taken down, 306 left

Fixes: 079096f103fa ("tcp/dccp: install syn_recv requests into ehash table")
Cc: stable@vger.kernel.org
Signed-off-by: Chris Mason <mason@kernel.org>
[ Shorter comments. Commit message: how the issue was found, and its
  symptoms. On top of commit 342e62fd34c2, with a Fixes tag for the
  accept queue. ]
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
Reviewed-by: Kuniyuki Iwashima <kuniyu@google.com>
Link: https://patch.msgid.link/20261123-net-mptcp-misc-fixes-7-4-rc5-v1-1-278042217e8d@kernel.org
Signed-off-by: Paolo Abeni <pabeni@redhat.com>

diff --git a/net/ipv4/inet_connection_sock.c b/net/ipv4/inet_connection_sock.c
index aa0678a1823d..b219aa8fbb6b 100644
--- a/net/ipv4/inet_connection_sock.c
+++ b/net/ipv4/inet_connection_sock.c
@@ -1383,8 +1383,8 @@ int inet_csk_listen_start(struct sock *sk)
 
 	/* There is race window here: we announce ourselves listening,
 	 * but this transition is still not validated by get_port().
-	 * It is OK, because this socket enters to hash table only
-	 * after validation is complete.
+	 * This socket enters to hash table only after validation is
+	 * complete, but reqs of an earlier listen() may queue children.
 	 */
 	inet_sk_state_store(sk, TCP_LISTEN);
 	err = sk->sk_prot->get_port(sk, inet->inet_num);
@@ -1402,9 +1402,13 @@ int inet_csk_listen_start(struct sock *sk)
 
 	/* A Fast Open child accepted before a previous shutdown() of this
 	 * listener might have queued its request in rskq_rst_head while
-	 * we were transiently in TCP_LISTEN state.
+	 * we were transiently in TCP_LISTEN state. The accept queue of an
+	 * MPTCP subflow is drained by mptcp_listen().
 	 */
-	reqsk_fastopen_purge_rst(&icsk->icsk_accept_queue);
+	if (sk_is_mptcp(sk))
+		reqsk_fastopen_purge_rst(&icsk->icsk_accept_queue);
+	else
+		inet_csk_listen_stop(sk);
 	return err;
 }
 

