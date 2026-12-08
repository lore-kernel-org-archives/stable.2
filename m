Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796755923;
	b=dJw2TQ5+JzV++JyrEfr7hklAarV4svxB9fim3G/QJJBmEkRrq3v5cv7nui/GcHkc4hpa
	 ukVzdl/TLED6e1T9eWKOkbOcvNQcz+fi7bL8c/0R6NwWOkSpPKWD/m5aZ9aqTAea5JiO5
	 2bcha3q116tLYed2UjctkP4I7rRp4Cw2yEOOEaIDAtkoZb6W3dDjIsn2zb3Ez6/J0esP5
	 dfxHObEPxI0v7piSbex/HKntN5Pn1JsgGUirQ7cFjEuG54q7BYhob9B5cL8YNHW/og56u
	 fJIbBG+j0BAfzmU+TCXdJqFlkWQlxGfuJOT99qOUypjoO8MWJfwtA2lzA2jTa2Thciw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796755923;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=dJ4lCO75ZPsjucYuc2tbVO3hJ9w7lX/Z+c3zYH2xumk=;
	b=KOKASoLCmm5yWbOagSzSq26b6YMysLECLCZGuHYke9Xeg9eex4r3uIyh1V8y3t9Ipem1
	 qtOJhHlaZZLNzdH+T6LB30hQtQJy5BkLqbjajCcHueIuSY0kO8cP1wQvmlgWiEmlpLJ/D
	 AFjlQnJzotNwkeMW/ZkaETTexf8CwDZRaGF/QRBhTo0l1fGrBdVVI+aZTsMPybDmSG2gN
	 tFD3SXVnu8/g3B55MJvjr9+444/65gtvJStqt87Jr+RRz4PHS4yjlh5ZsPCSuVNrw4l4c
	 r1Ie0GTatINrLH6eYYQpWIVJ67SvfnSlvj5xQDApdqi1blJENn7MbKqrQBnBU3ztTHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JJGGeRrN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DB2F606A31D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 18:52:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JJGGeRrN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0144C1F0092B;
	Tue,  8 Dec 2026 18:52:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796755922;
	bh=dJ4lCO75ZPsjucYuc2tbVO3hJ9w7lX/Z+c3zYH2xumk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JJGGeRrNPepbneqKYSMDQoZx220Oj0R+38jzBs5upnJbC9Xe47wj2FPubjCTySRNH
	 goNtaKG7rMh5extXstcZCxeyDDFO0Vb/xmujALrj9xgk8D/qaZa9EXsAwEz/oTn7ew
	 Ppe07bZm3AIf/iDi7pQNi7ofgUfKlX9grIHjAwb2sOKr40AHHMvh/BF4b7QLSCsr1n
	 uCga8HiLKyzDmIkhRkMtMLgzJiErN6dmTrLAM9pj2+jyUoh0Z/rQ9G6I9AzH1QsQ89
	 FV0GVZMieYnMOpW4fw7XK9Yi9CFKSEmc+mB8IjSdLNjNJnrg5Fq/s78XY0OIVDdEpx
	 tuLnH04+g7gXg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Christian Brauner <brauner@kernel.org>,
	Sashiko <sashiko-bot@kernel.org>,
	Alexander Mikhalitsyn <alex@amutable.com>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y] net: don't leak pidfds through a short SO_PEERPIDFD optlen
Date: Tue,  8 Dec 2026 13:52:00 -0500
Message-ID: <20261208185141.3450701-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120803-numbness-cushy-0fc4@gregkh>
References: <2026120803-numbness-cushy-0fc4@gregkh>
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

From: Christian Brauner <brauner@kernel.org>

[ Upstream commit fa827805a62967723f5a962da1849c627f8ad509 ]

sk_getsockopt_peerpidfd() caps the caller's optlen at sizeof(int) but
never checks that it is at least that large. sk_getsockopt() only
rejects a negative optlen. So with an optlen of 0 to 3 we still
allocate a pidfd via pidfd_prepare(), copy zero to three bytes of the
fd number to userspace, write the short optlen back and then
fd_install() the pidfd anyway.

getsockopt() reports success but the caller only got part of the fd
number or none of it at all. It has no sane way to find out which fd it
has to close and the pidfd stays in its file descriptor table until the
process exits. Calling it in a loop fills up the table.

scm_pidfd_recv() deals with the same problem for SCM_PIDFD. Since
put_cmsg() doesn't fail on truncation it checks the size of the control
buffer itself and sets MSG_CTRUNC before it allocates a pidfd.

There's no point in handing out part of a file descriptor number. So
fail with EINVAL if optlen is smaller than sizeof(int) before we
prepare a pidfd. Since commit e10899b2a098 ("net: add
SO_PEERPIDFD_THREAD to get a thread-specific pidfd") SO_PEERPIDFD and
SO_PEERPIDFD_THREAD share the helper and the latter inherited the bug,
so this fixes both.

Fixes: 7b26952a91cf ("net: core: add getsockopt SO_PEERPIDFD")
Cc: stable@vger.kernel.org
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/all/sashiko-outbox-205984@kernel.org
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
Reviewed-by: Alexander Mikhalitsyn <alex@amutable.com>
Reviewed-by: Kuniyuki Iwashima <kuniyu@google.com>
Link: https://patch.msgid.link/20261117-work-net-peerpidfd_short_optlen-v1-1-a93f56288501@kernel.org
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
[ sashal: Moved the length check from sk_getsockopt_peerpidfd() into the inline SO_PEERPIDFD case in sk_getsockopt(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/core/sock.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/net/core/sock.c b/net/core/sock.c
index dd69056ba2738..388c42671f69e 100644
--- a/net/core/sock.c
+++ b/net/core/sock.c
@@ -1789,8 +1789,10 @@ int sk_getsockopt(struct sock *sk, int level, int optname,
 		struct file *pidfd_file = NULL;
 		int pidfd;
 
-		if (len > sizeof(pidfd))
-			len = sizeof(pidfd);
+		/* Userspace can't close a pidfd whose number it didn't get. */
+		if (len < sizeof(pidfd))
+			return -EINVAL;
+		len = sizeof(pidfd);
 
 		spin_lock(&sk->sk_peer_lock);
 		peer_pid = get_pid(sk->sk_peer_pid);
-- 
2.53.0

