Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796649048;
	b=aqeDzebdxhC6Cv59gIxVFIKwTNWXlrD0Lh6sUl6w3s+52kuTdpHyvYV8uAgkNTtpzw4O
	 XSWrnffMpnTt1Nf47M92pF1nwWF8spN/kmRYjmavJhUO/RlFSbc3dcX8KtpTA9ceObCJH
	 98lOA/3/PJd+wMF2W1J88g+opFeVTGiVwQBSpoKGcKNSggiy2ektKPopKfH9jm/VP1JRS
	 OOvq8vxKoJqRxlMlS1AVmObw9/SDerRRyQKmjW6Xm6vzzzXXHocnaiQC1YUPDBBDV19wl
	 teqadZHHAsz3AhsBFAv4yvpo4++aHyh0rZNXrBWSHhuhC9xUnhKvQDWvcOTLP0XKe6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796649048;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=8jqQp2u1FrKDcCrTuWhRbn61Mnn0HZDJN2gpUdYVgyM=;
	b=4twS0YVZcYD5fWJO6S/btRL2t6ayfeSft+luNVe5Usq84/I/8DiIjmnl6WpOwzLYO5Y0
	 gTXpDGNLgXQfpjZnYGOckW6yacpIrcmVwZHYRixZnUrrnSkDLPeTPv6peDXI3Eeej+Q70
	 ICWpAvLg4vcaZhBPCIMk08iRAm2Cw/AzHswIvjhV68dCwP6ibZAPCtQ384bPaXVWxL+vX
	 YelnQJ/je83ToBQiQEy8WTmCdEa4n9PmXGn29UYodJBVbIF0ZrOZ3EPal6Tl4/saGxCbz
	 9IRq4SU+qqilpZwUvkVFPY87Ogu5OKHgui0CzRXFo/2m1gUJ8Zf+78C1b67Sje0A8zQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=MDiC3Nc6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8A36606A31D
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 13:10:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=MDiC3Nc6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 069EF1F00936;
	Mon,  7 Dec 2026 13:10:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796649047;
	bh=8jqQp2u1FrKDcCrTuWhRbn61Mnn0HZDJN2gpUdYVgyM=;
	h=Subject:To:Cc:From:Date;
	b=MDiC3Nc6HlH3QIudRc54y8qjGpwDRciw7uV1AjTQxKS/x9LezL7UNtoDy3LpfBt7V
	 cuxeItkGC5XwyXpJBYuW2tanJBoGxCV4LJswckY8yyu+4XKkyvLWPsjzL5/l9javrE
	 3bU98VnGG4K0ezjM6pO/KzmD+0Qo6w9Yl1dKqcwQ=
Subject: FAILED: patch "[PATCH] tcp: drain the queues of a listen() that fails" failed to apply to 7.3-stable tree
To: mason@kernel.org,kuniyu@google.com,matttbe@kernel.org,pabeni@redhat.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Mon, 07 Dec 2026 22:10:44 +0900
Message-ID: <2026120744-repulsive-dotted-2dc6@gregkh>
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


The patch below does not apply to the 7.3-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-7.3.y
git checkout FETCH_HEAD
git cherry-pick -x 90fecf4749729166fc823ffe101d27e595cb5fde
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026120744-repulsive-dotted-2dc6@gregkh' --subject-prefix 'PATCH 7.3.y' 'HEAD^..'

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
 

