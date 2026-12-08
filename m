Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796755097;
	b=cToVaHA8NfFYRJHeUZaXCOK4SNKDb/AYvXrcJac+0QQlNV5PFuya6myvi3LlwYxc92bC
	 OgrXm010ZrlLxCx5cx96IeUM+bvSurb027pPgqhhamsPV3lga9oBEp0aqxt7rcSTGqEzI
	 EEHNVWd7jEPUseHC78/znivzrJubXrgxl853VDEO/OS4qls1rJNbXSqaIKh50sea3Sd6a
	 ueWqRfgcIZJHykJaAgH8T4zmOxHos3cQ0MipIhBeCbZwHHLgeDI7BqkN+2P1Et8h6fuet
	 7mLPT1QYF5+vJQw3Tt4cRfdN1tqasrdYuB9cxX0wOrt4/rAVfku6a/BwhclYhwa0cPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796755097;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=y29TR792Xdm3OB5750rZDFrnC5l7FHtsLfWJhVVv5pQ=;
	b=bbRiKcx4w8hfVE7eR9bxbs7w5F6JNLgD678bXqM741v89FVHDR07uIBXxJwU2bNuTK5y
	 TGEPHwIU8wy1i7er2GAlj4JbFBFNhzEKNVZK59WVe7kXsrNXDJZ+C7lm5GTz9dW5qna+S
	 HXkhZEjSt+CieBlpPlvtwFHZJGL4BY803oN7IrvWU0nnR4HNLU+XRk0eK4QyGsakJ9VhQ
	 Rbem0NH3RduFM2M8jzB3NDwhqWaSlYhcwyS5QxflhyORPg+ZOFYo4+TTJYm166YhtLFf7
	 qHyoc3LAd27gcMcXGaDFPvepAH/AgTEcC7LRFOCARkXGfI5M75neLOYH+716sgMCsBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BCCILlnz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1A3B606A32D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 18:38:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BCCILlnz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E3F691F00A06;
	Tue,  8 Dec 2026 18:38:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796755096;
	bh=y29TR792Xdm3OB5750rZDFrnC5l7FHtsLfWJhVVv5pQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BCCILlnzlKXfCl/F/jutKGLfhhptYX+Mq4de/tpGNi7eZp2G604fTOyqW8n6a5w3p
	 C0sFL7nKolZvQIHvdmqAX/6u2s4tEEkoA1WA9arxLtz4Ie6Mo+r8TozMGjzninS3pw
	 njrM/A1AZ7wALPoaUR6Rgh54rx3PrlCizQU5jn9S787Y+fduYZG/pVd47Sshrym80s
	 X2h02LvHasxEvlMwTnK3aFHj63hLWxJRV+azpa2bwju2teB1+YglpHsttgOQynpOie
	 N/g2ve0w1TQfMqLyxZvCJnvig+YMVk64PLJWcmmCf4+36Q3OjwMFzLo7zHHtrohCq5
	 uIxk/hP1BsnzQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Christian Brauner <brauner@kernel.org>,
	Sashiko <sashiko-bot@kernel.org>,
	Alexander Mikhalitsyn <alex@amutable.com>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3.y] net: don't leak pidfds through a short SO_PEERPIDFD optlen
Date: Tue,  8 Dec 2026 13:38:14 -0500
Message-ID: <20261208183758.3418941-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120800-undrafted-evolution-89b4@gregkh>
References: <2026120800-undrafted-evolution-89b4@gregkh>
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
[ sashal: Applied the length check directly in the SO_PEERPIDFD case of sk_getsockopt() because the shared helper is absent. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/core/sock.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/net/core/sock.c b/net/core/sock.c
index 47d5040be2103..4e109878b042c 100644
--- a/net/core/sock.c
+++ b/net/core/sock.c
@@ -1923,8 +1923,10 @@ int sk_getsockopt(struct sock *sk, int level, int optname,
 		unsigned int flags = 0;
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

