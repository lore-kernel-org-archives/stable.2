Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797807454;
	b=FJ/VgAodZ9xP1F9dsY7SeLnXIMU2rRjRrUvyoUs0yVlTyXMI10WOzuqFglmXr8K0i5Ug
	 z7UNtNoSv3gUWsbSfKUc93BiMr97quzBWNDfgCj8rP6g5jczXOWdHCTN5Uhi3hkMRhZ1S
	 vfebtDkA4C+fF+RI9B+bIDkOWguTNEtD9uo3JB8EyTySP+uDhvjH9L5gHo0u4vIXbaF/X
	 fNv5iqH0eUvxgXXGEJwTrJJbqjN1/Yn4Ch0W9VPZpBV30IyB89JIQ3T1acHjUUPP+j5RL
	 KEiwwD2mjxHKuNWZxCZjIhT0jo0O7GuzuUzN8ZZl8YoBQTSxWkxK+OkjTKngLZjei0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797807454;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=8t7TPvgcjbrrj0GdIyEGQ4cwmNiKj+wRtIYPyUwBzj4=;
	b=UpDgck5UDX+EafZ9J+K1YdETUpRglDPRLG1AB8u9KUucFTltbJ8NjrQHIkKwaOToAZNH
	 ACGUR22sD4qUUueU+k5IegNxp7e9JHK1+9K7zNnFHKyKIwvIjo/KyiH5QvklnVWMpJ6Nl
	 Burw+fnaYY9ZDFckcjqzc/jnzwCoGl87kJKHBwWHJXAu2EsnmaFwJau0EefuhpxTlB8K0
	 Y1iT0QEbTVYM0kSlZG+J0cBDEYumDmPAuNF9k1y7OOsHuLFwujL1KQ3JRNJD8y7Hyl+nR
	 dyM1q9Eu4g2YXJrodM/UIoJBR9bnpzEszH7WWMkjECGncG50HX0cNk002qfLzvCnK2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V1OlyhIS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C6D6606A31A
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 22:57:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V1OlyhIS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1E45C1F000DA;
	Sun, 20 Dec 2026 22:57:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797807453;
	bh=8t7TPvgcjbrrj0GdIyEGQ4cwmNiKj+wRtIYPyUwBzj4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=V1OlyhISbkDr9VdshSlNJ/nT6spTOEeWcEicRlvCGlmxC9ElH19Jn1LtIEllcSX0M
	 wUPJVw8jIDrUdL+ixGNv9HZ5AmZSWbhxh2lU/3ZmiRCh/oxBwQzELDRThuJsPxVqZE
	 j6YUy9y2kA9TLU8WbLVnReQoEno9wNjbYo7jJ7UyqKJfMJSoKvJiS08rVzYKMn91ah
	 Cb6yGTCu7k7GYDTHnSsQ11FMamlmCZ6TVspR5d9yJGkeHHpLHqQ/dfCKYlOGlzk6QZ
	 gKDi5nxWqH98q367XcckS1eWk0l1PI9KzyrQZmhGbHiGZVqiR6dQE7ufcSYQ25TP8s
	 voB68DgPPcz6Q==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Chris Mason <mason@kernel.org>,
	Geliang Tang <geliang@kernel.org>,
	"Matthieu Baerts (NGI0)" <matttbe@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y 2/2] mptcp: drop non-MP_JOIN cookie ACKs on PM listeners
Date: Sun, 20 Dec 2026 17:57:31 -0500
Message-ID: <20261220225703.3008677-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261220225703.3008677-1-sashal@kernel.org>
References: <2026122038-bundle-anointer-5ce0@gregkh>
 <20261220225703.3008677-1-sashal@kernel.org>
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

[ Upstream commit 7655122a008a496b160de6d422919bfc0dfe5295 ]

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
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/mptcp/subflow.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/net/mptcp/subflow.c b/net/mptcp/subflow.c
index a60af210345f6..39322327b94e3 100644
--- a/net/mptcp/subflow.c
+++ b/net/mptcp/subflow.c
@@ -313,6 +313,11 @@ int mptcp_subflow_init_cookie_req(struct request_sock *req,
 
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
-- 
2.53.0

