Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797785425;
	b=ASAFIeRyskaJEN0J3f5WpK8vUxWODMjfiUT0BtbFBXd1mLQIWhOu73P1t6hdA8q2NHq6
	 JY3N/DfGomRo2lptZpXcSm4p1WE64ZebvFIp0dcFqZ6nPDqb4u+5HUI14SVF5p8i5Dxaw
	 rj4fwFnSQOLV02yznp/2l5GK75AjIJU6E2Z+96V7l4cNx7+4dRXl3S/QCx+Pl6OG0JrEu
	 0n85Tj//f26sMP2yXd1OhfNZvVqjFSOqjNeEygFewzNfm4Ljd8bNGPvYz7J8FGUFCTDBk
	 V53FsQbzdr5BQLBuT2c+njG4gBOsvEWpz0YXldXnhpTR4qijhheEJ/b8WKj+PuY2zBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797785425;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=/3XDn3AQhrGxNFPwYPV0lgom/9gscVjJBd8NPC855xE=;
	b=McHFjSufS8sSjOHzSs+q5q0vSG8ZAyKAHWnumHTZve684LxymXfIYpdY7+upTF7RnY8A
	 9z57sXzMfAJg+I8XOeGgvBcvuMQAH5kYkJYVD8nL7VFsxUeityvL/FKJUHNvjrYnjaXA+
	 B0L5b0DemIQZbV/FyUiJjBhCF3ueC8wD+sGbMlJdgmT4poQSd1ZqmY48mz8Pj3dzDDDfV
	 MHWvgHNZWtBS/fDgh+MT+heelfUfMuyapwQPyZjJdVZqCVT6Xk6PwKXPWuJVYZkduS1sL
	 IurnlUHMkJnV8vyGQRnjXZbcdDHlpbd1cUNfUhq/PS8P8ADlP280Ow2Fr1CpbZeT+zA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="h/tnomxz";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C207A606A31A
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 16:50:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=h/tnomxz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 26B841F000D9;
	Sun, 20 Dec 2026 16:50:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797785425;
	bh=/3XDn3AQhrGxNFPwYPV0lgom/9gscVjJBd8NPC855xE=;
	h=Subject:To:Cc:From:Date;
	b=h/tnomxzCQDLl2yWYyv4yYlcKNafjq8X9uMNMcHDSleAi91/auUAnxGQkRYT2CjBl
	 B2qQpFd7VffcTFz9dblZam9vqkGPxNstAlmGo2dyjBN1x4kWA3TIA+FUXeWA23szY9
	 GjaVRqWsJ2hmN2x82YzvDY+gw56DKdatO7j2VEJk=
Subject: FAILED: patch "[PATCH] mptcp: drop non-MP_JOIN cookie ACKs on PM listeners" failed to apply to 6.12-stable tree
To: mason@kernel.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Sun, 20 Dec 2026 17:44:39 +0100
Message-ID: <2026122039-equivocal-handwork-84ad@gregkh>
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


The patch below does not apply to the 6.12-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.12.y
git checkout FETCH_HEAD
git cherry-pick -x 7655122a008a496b160de6d422919bfc0dfe5295
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026122039-equivocal-handwork-84ad@gregkh' --subject-prefix 'PATCH 6.12.y' 'HEAD^..'

thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 7655122a008a496b160de6d422919bfc0dfe5295 Mon Sep 17 00:00:00 2001
From: Chris Mason <mason@kernel.org>
Date: Wed, 9 Dec 2026 13:28:50 +0100
Subject: [PATCH] mptcp: drop non-MP_JOIN cookie ACKs on PM listeners

With SYN cookies enabled, a port-based MPTCP signal endpoint can stop
accepting new subflows until it is deleted.

Nobody calls accept() on the listener that the in-kernel path manager
opens for such an endpoint, so it must create only MP_JOIN subflows,
which never enter the accept queue. The listener is marked pm_listener,
and since commit 3d041393ea8c ("mptcp: prevent MPC handshake on
port-based signal endpoints") subflow_check_req() refuses a SYN with no
MP_JOIN option on it. But a SYN cookie does not record the MPTCP option
of the SYN, so mptcp_subflow_init_cookie_req() picks the kind of child
from the options of the ACK, without looking at pm_listener:

    ACK with a valid cookie and no MP_JOIN option
      creates a plain TCP child, or an MPTCP one if it has MP_CAPABLE
        which stays on the accept queue until the endpoint is deleted
          once the queue is full, the listener drops MP_JOIN SYNs too

These children also hold a reference on the netns: since commit
724ee40d2dda ("mptcp: pm: don't let listeners pin their netns"), they
are what keeps it alive for ever once its last process is gone, unless
somebody deletes the endpoint, as noted by Clashiko on that commit.

The fix used here is to refuse an ACK with no MP_JOIN option on such a
listener in mptcp_subflow_init_cookie_req(), so that the request sock is
freed and the ACK is dropped.

This issue has been found with the help of an LLM, and reproduced in a
VM, with the reproducer shared with the original version of this patch:
a client sent 1025 ACKs with valid SYN cookies and no MP_JOIN to the
listener of such an endpoint. Without this patch, its accept queue
stayed full, and another client could not create its additional subflow,
even 130 seconds later:

  TCP: request_sock_subflow_v4: Possible SYN flooding on port 10.9.0.2:6666. Sending cookies.
  [...]
  C2         4.007  [130 s after C1 has gone] RESULT: subflows established 1, in SYN_SENT 1, the service works
  --- V, after that try of C2
      listener 10.9.0.2:6666 Recv-Q 1025 Send-Q 1024

With the same reproducer, adapted to delete the namespace of the
listener after a few of these ACKs, this namespace was not freed:

  srv: listener of the endpoint: Recv-Q 4
  srv: deleted, then NOT taken down after 60 s

Fixes: 1729cf186d8a ("mptcp: create the listening socket for new port")
Cc: stable@vger.kernel.org
Signed-off-by: Chris Mason <mason@kernel.org>
[ Shorter comment, the details are in the commit message. Commit
  message: how the issue was found, its symptoms, and the netns pinned
  by the queued children. ]
Reviewed-by: Geliang Tang <geliang@kernel.org>
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
Link: https://patch.msgid.link/20261209-net-mptcp-misc-fixes-7-4-rc8-v1-4-60e7d20d3bb6@kernel.org
Signed-off-by: Willem de Bruijn <willemb@google.com>

diff --git a/net/mptcp/subflow.c b/net/mptcp/subflow.c
index 3c2aff563575..7e0534d91f0e 100644
--- a/net/mptcp/subflow.c
+++ b/net/mptcp/subflow.c
@@ -315,6 +315,11 @@ int mptcp_subflow_init_cookie_req(struct request_sock *req,
 
 	opt_mp_capable = !!(mp_opt.suboptions & OPTION_MPTCP_MPC_ACK);
 	opt_mp_join = !!(mp_opt.suboptions & OPTION_MPTCP_MPJ_ACK);
+
+	/* PM listeners only take MP_JOIN, like in subflow_check_req() */
+	if (unlikely(listener->pm_listener) && !opt_mp_join)
+		return subflow_reset_req_endp(req, skb);
+
 	if (opt_mp_capable && listener->request_mptcp) {
 		if (mp_opt.sndr_key == 0)
 			return -EINVAL;

