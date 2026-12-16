Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797420774;
	b=CUoD4NsZVEasHvd4ttsTlPqzsGGk7K45rNhBKsfHmmbdi5CsZvPt7A4mItckN3qRccGz
	 JeA5rOosHBYKA3371JeHl0ZSicMfnOWgb2ORPyX1azp6u1DF6jPuHvH8mzmmbiUxccxTS
	 w/cn8gj7pq0/d9yKsWYdQxYLcGnxXK7X/HBZRtwUqHnJt4MBf+BXXSrEQm+kh3lHxaRY9
	 esVa/gBnqIhgWXLhT52LIK7gaMJNAocYAxfFLFVPCn3UDdqhjDKtz1AKDkgPoKz03YPJl
	 TaZM25oHp/BB8tKh+42KIdbKC+7uPkzpbaWSr/GIe+a2ruK0J20Q7xPTlqft22RjnFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797420774;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=retBTOaNpdShC4uQeuXrWvQZwAt0sNEk8cROsjGgnA0=;
	b=ADiEM237sIREhr1Ra3Igd+YJfJedc6F2wexluK02QLWPFu0/vEukRBrfc804mox6MfnN
	 Wcic7GcMrldwYUkVwUerEyhxxfU0thC2cKMQTN8nax7tN9/I2D5c6/oJVEFPkPQKbrIKO
	 Bw/P7VcCzDhH41lRT+uP2SaL6djWv/jbk00ROlGq/eP8642pBwKFAmQRpmS3D08czlTaq
	 k/xLGdjQh7L4Si/SGoy8A62iduLbuN3LDDaoS/yWJreQc00w1jWdC/wqGi1CvX5h50n0f
	 N2OYPle3mI8i97vXiQzoZvOSTK5yVAiF/nJ5tsBfRuWjAPfUmAcrTARiLviNBC+EXsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=oX1Wne8E;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5D48606A320
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 11:32:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=oX1Wne8E
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DC9A81F00936;
	Wed, 16 Dec 2026 11:32:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797420774;
	bh=retBTOaNpdShC4uQeuXrWvQZwAt0sNEk8cROsjGgnA0=;
	h=Subject:To:Cc:From:Date;
	b=oX1Wne8EKeUWP7pYa9njTA2wpNX4t3slEZkSch/qWCnqqKNbpRn9iw2olAyW0awm2
	 xflfcNBbjoL0KG8WRxg5NmxyIA6/+txzJ0Ys+SEQhaGblxVJcIa2MSBt+uCM+tw22/
	 WJYm5kAE/TYK8j1M4q0FbTDBOVL23un1ctrRI4GU=
Subject: FAILED: patch "[PATCH] mptcp: don't charge a shared page twice at accept()" failed to apply to 6.18-stable tree
To: mason@kernel.org,martineau@kernel.org,matttbe@kernel.org,pabeni@redhat.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Wed, 16 Dec 2026 10:58:06 +0100
Message-ID: <2026121606-wager-shorty-7c02@gregkh>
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
git cherry-pick -x 224b448247370fd0c58401d3bd758d1cb9702be0
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121606-wager-shorty-7c02@gregkh' --subject-prefix 'PATCH 6.18.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 224b448247370fd0c58401d3bd758d1cb9702be0 Mon Sep 17 00:00:00 2001
From: Chris Mason <mason@kernel.org>
Date: Wed, 2 Dec 2026 22:29:38 +0100
Subject: [PATCH] mptcp: don't charge a shared page twice at accept()

accept() of an MPTCP connection that has already received data can leak
one page of memory cgroup charge, and the leaked charges can get the
server OOM killed.

At accept(), __inet_accept() charges the MPTCP socket (msk) for the
memory that it holds, rounded up to whole pages, and
mptcp_graft_subflows() does the same for each subflow. A page is
uncharged only once, when the socket that holds it releases it, so
rounding up each socket on its own is only correct while each page
belongs to one socket. But for each skb that the msk takes over from a
subflow, it borrows skb->truesize bytes from the pages that the subflow
reserved, so the two can share a page:

    reserved by the subflow      4096 bytes  1 page
      now held by the msk         896 bytes  charged for 1 page
      still held by the subflow  3200 bytes  charged for 1 page

The fix used here is to keep a running sum of what the msk and its
subflows hold, and to let the new mptcp_charge_subflow() charge each
subflow only for the pages that it adds to the rounded-up sum.

This issue has been found with the help of an LLM, and reproduced in a
VM, with the reproducer shared with the original version of this patch:
an MPTCP server in a memory cgroup, the first byte of the client
arriving before accept(). Without this patch, 4096 bytes stayed charged
to the memory cgroup for each connection, after its end:

  SNAP label=after-1000 rounds=1000 sockets_left_in_srv=0 [...] c_sock=4096000 [...]
  SNAP label=after-5000 rounds=5000 sockets_left_in_srv=0 [...] c_sock=20480000 [...]

With a memory limit, the original version of this patch reported that
the server was killed by the OOM killer after about 14,400 connections.

Fixes: 9db5b3cec4ec ("mptcp: borrow forward memory from subflow")
Cc: stable@vger.kernel.org
Signed-off-by: Chris Mason <mason@kernel.org>
[ Shorter comment. Commit message: how the issue was found, and its
  symptoms. ]
Reviewed-by: Mat Martineau <martineau@kernel.org>
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
Link: https://patch.msgid.link/20261202-net-mptcp-misc-fixes-7-4-rc7-v1-8-9f03efcb1a17@kernel.org
Signed-off-by: Paolo Abeni <pabeni@redhat.com>

diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
index 8649e739ae50..ed8606fb1a90 100644
--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -4481,10 +4481,26 @@ static int mptcp_listen(struct socket *sock, int backlog)
 	return err;
 }
 
+/* Similar to __sk_charge(), but the msk and its subflows share pages */
+static int mptcp_charge_subflow(struct sock *sk, struct sock *ssk, int mem)
+{
+	int new_mem = mem + ssk->sk_forward_alloc +
+		      atomic_read(&ssk->sk_rmem_alloc);
+	int amt = sk_mem_pages(new_mem) - sk_mem_pages(mem);
+	gfp_t gfp = GFP_KERNEL | __GFP_NOFAIL;
+
+	mem_cgroup_sk_inherit(sk, ssk);
+	if (amt > 0)
+		mem_cgroup_sk_charge(ssk, amt, gfp);
+	kmem_cache_charge(ssk, gfp);
+	return new_mem;
+}
+
 static void mptcp_graft_subflows(struct sock *sk)
 {
 	struct mptcp_subflow_context *subflow;
 	struct mptcp_sock *msk = mptcp_sk(sk);
+	int mem;
 
 	if (mem_cgroup_sockets_enabled) {
 		LIST_HEAD(join_list);
@@ -4502,6 +4518,9 @@ static void mptcp_graft_subflows(struct sock *sk)
 		__mptcp_flush_join_list(sk, &join_list);
 	}
 
+	/* What __inet_accept() just charged for the msk, before rounding up. */
+	mem = sk->sk_forward_alloc + atomic_read(&sk->sk_rmem_alloc);
+
 	mptcp_for_each_subflow(msk, subflow) {
 		struct sock *ssk = mptcp_subflow_tcp_sock(subflow);
 
@@ -4517,7 +4536,7 @@ static void mptcp_graft_subflows(struct sock *sk)
 			goto unlock;
 
 		__mptcp_inherit_cgrp_data(sk, ssk);
-		__mptcp_inherit_memcg(sk, ssk, GFP_KERNEL);
+		mem = mptcp_charge_subflow(sk, ssk, mem);
 
 unlock:
 		release_sock(ssk);

