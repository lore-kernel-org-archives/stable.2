Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796896788;
	b=G8YXv2n5O+qirom3O+Fwwgkis+PlMc/kgT5zITosBP8mxTrlVxSqEZIukjbTjJKicrhP
	 iz7l1iTtlBpzgHSAK0cQtAPMusrZcBLnCCUoB4VvKW0per/Ynk3Qru68NjoAs/30dpvP5
	 nNRd37O/V31BrioH1OGjDo5QVLeNd6OBN9fYCcFzHm02hCEecCvnvFZ8JYriKjeCG/EjM
	 dYbcfUaCzOPhbBvYXUdhGCLLzvFchVMZkGK7qEMmGx+YGCjXwX5BQcbvMVr1hMoS2yF16
	 nu+Vwy1jRd3dek58a6H9eCQaBwbXLp072QNXuG+lXxqoA7cIrl3LnbEzNMomr12966Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796896788;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=wUV9Q+Qspnx8OuzjP7QoEc1bxS5G9pUbzzbsLXeeInU=;
	b=EEPczfjfEUjthpOZu8umKO8kXB8tgW1w+14HKtyPJEafa+kiMqowxh2vGWtYadTNHwv8
	 611dkJ0mfuITRgwnezyUG0z3yahfJ/DocxJsppEHNW58VslkNMnGZPdVs97RTU1cahO8j
	 as5Wx7Tl5Sdn2bH1+zd2Ucrw/oizSOTbP3hsGf21MnoyRTCT0dJrpeeW8VpFr9hhXreg7
	 I8ItHTA8ATTf7s4jlBgR7HG6fIOrXb4Ij+EWL0G2oX9/sCnMizUqT32xE3sjG5PgbCXgB
	 CyEn27LByfc37a9SOzdQtRnKxLbd3IK6sx1eTpjlsYZsIlt5UDdIJi7lVqJM+FG+8UQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1S+fZTEY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AFCE606A31D
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 09:59:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1S+fZTEY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 59BEA1F0092B;
	Thu, 10 Dec 2026 09:59:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796896787;
	bh=wUV9Q+Qspnx8OuzjP7QoEc1bxS5G9pUbzzbsLXeeInU=;
	h=Subject:To:Cc:From:Date;
	b=1S+fZTEYm8kjYpBjbTXZle7oigCrFqFfMNXPyS0YhAo6V1nnCN9M9GT1FkgHd8iAo
	 7Vua+SriEW7+8mJU5td2cCFWWC+5e3jnuoP5JYcFdj62zL43oQYS6/rDaIIlOKEB6q
	 JT+2wkZ60JMMiO0b6Gk0vhVmMPbrQZ/EoJ5YrIak=
Subject: FAILED: patch "[PATCH] mptcp: drain the queues of a listen() that fails" failed to apply to 6.1-stable tree
To: mason@kernel.org,matttbe@kernel.org,pabeni@redhat.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Thu, 10 Dec 2026 10:59:45 +0100
Message-ID: <2026121045-sacred-sway-d631@gregkh>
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
git cherry-pick -x 767e6df884410553d22b576302e9b79487978645
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121045-sacred-sway-d631@gregkh' --subject-prefix 'PATCH 6.1.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 767e6df884410553d22b576302e9b79487978645 Mon Sep 17 00:00:00 2001
From: Chris Mason <mason@kernel.org>
Date: Mon, 23 Nov 2026 14:24:50 +0100
Subject: [PATCH] mptcp: drain the queues of a listen() that fails

Sockets and their network namespace can leak, if a handshake completes
while listen() fails on an MPTCP socket that has listened before.

mptcp_listen() passes the first subflow through __inet_listen_sk() to
inet_csk_listen_start(), which sets TCP_LISTEN, then calls get_port()
and hash(), and sets TCP_CLOSE again if either fails. Until then the
subflow is in TCP_LISTEN, so a request sock of a previous listen() that
still points to it can get a new child and be added to the subflow's
accept queue. But neither close() nor the next listen() frees what is
queued, and the earlier commit "tcp: drain the queues of a listen() that
fails" only purges the RST queue of an MPTCP subflow, which needs
mptcp_subflow_queue_clean() before a drain.

The fix used here is to call mptcp_subflow_queue_clean() and then
inet_csk_listen_stop() on the subflow in mptcp_listen(), if
__inet_listen_sk() returns an error with the subflow in TCP_CLOSE.

This issue has been found with the help of an LLM, and reproduced in a
VM, with the reproducer of the previous commit, modified to use MPTCP
sockets, on both sides. Without this patch, sockets were leaked, and
network namespaces too when each round was in its own one, without any
message from the kernel:

  result: request socks: 10000 made, 1151 left. Sockets: 64982 made, 5755 left
  [...]
  result: namespaces: 1000 made, 923 taken down, 77 left

Fixes: 76e2a55d1625 ("mptcp: better msk-level shutdown.")
Cc: stable@vger.kernel.org
Signed-off-by: Chris Mason <mason@kernel.org>
[ Shorter comment. Add a Fixes tag. Commit message: how the issue was
  found, and its symptoms. ]
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
Link: https://patch.msgid.link/20261123-net-mptcp-misc-fixes-7-4-rc5-v1-2-278042217e8d@kernel.org
Signed-off-by: Paolo Abeni <pabeni@redhat.com>

diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
index bba84018cb67..38d822efd515 100644
--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -4334,6 +4334,11 @@ static int mptcp_listen(struct socket *sock, int backlog)
 
 	lock_sock(ssk);
 	err = __inet_listen_sk(ssk, backlog);
+	if (err && ssk->sk_state == TCP_CLOSE) {
+		/* inet_csk_listen_start() leaves this drain to MPTCP */
+		mptcp_subflow_queue_clean(sk, ssk);
+		inet_csk_listen_stop(ssk);
+	}
 	release_sock(ssk);
 	mptcp_set_state(sk, inet_sk_state_load(ssk));
 

