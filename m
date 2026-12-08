Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796755353;
	b=fDSD45Vcnac+FUVo+XoIiAZSpxNKdr2lJ292BULCVkoJqV8wGHMXdgmFapDTC3H/uOlt
	 RFXF1RaXxxU7fIuoADmahb0zHLMqK7NPPjkhJi7o2dXo2+/3Te5jnZ73lQ1p2p6t2TRjH
	 2cGgeFbDkgcBkRgIrM2qAQG6XC6hStIq3Z9/r4PMhF1oeIbZdPM1EmwAqZ7YQetWBHgw+
	 Vh4YB0L+KWHYjzPfBVNJQM+dz+9WhW3N+nKcriwr+fYk4wyPdtlwoifVtl6dN0QJ/aafQ
	 IKjLKsuVaDYIIkfg79BMTYPhZPeBNT3/bNgGzzdgGbYQFOOgs4RpwEs0bgun3ihGUbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796755353;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=eiBuJob96m5/Nk4B4cSbKIHEzhBzE4BfAuM5MOY2nq4=;
	b=LAfYbXe31mTj9ub1sJyMolIJ3YtsOJhwglFY+oWTvfejaVcQbNJnAvADNiO8kITa1rVM
	 USPjKNwyO2o2qFdBY//9e7OJO/5/HlN6wmZaTmq/l/rdmhwqIgTNF6FoITh+1x6+fonPT
	 a6S3tteFkFvbSZ6r4oNECm4tFYUkmH30WYH119DhxnjiXszaJz98VnL6BP3T3Q+0TYs6c
	 cdii73ZcrQqHKC8aZef9omaz766gpSXwZmKKxkRA6Gx8Fz3o36kSo3fYwT+r1My8ERx0E
	 oQ3EIG93apW2IYlnQI6sK6pYC3amjl8sCYuIjvWQd2N6dXv7J1M+oRVTMtzSldreWrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FV3wSNDA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C83B606A68A
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 18:42:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FV3wSNDA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 357041F0092B;
	Tue,  8 Dec 2026 18:42:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796755353;
	bh=eiBuJob96m5/Nk4B4cSbKIHEzhBzE4BfAuM5MOY2nq4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FV3wSNDA5d8V0ZGrWfsVh5Uw51G8cQ00qEX/ggDyIGXWyBtyoYVbNYykMiStGM624
	 zNM/t+Ws/B1F64hzLc+GkAKKY0Bv6R2e4BB2I5tfzh7XQdKiaNLXwQQgqVjnk+xgu9
	 ZfQtoKyTy2WPC7CxTjb2mdX756ax6uH79riI+HSv+7eat1jTNYoAuPeU9LgsXo+TYR
	 jXlYRJ5+WjpMcivp4ruy+zJX2IX+k+eLadULZLsL8moqvzBkblMJAdLvRWmyBtNsb/
	 AurJwuMPDZm0ZXUK1zZtqdxa2r31p+l/Ubxgq53ob8qYoyxUUJBiryvN/32E2FUWeT
	 FepuX2b9AaiMw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Christian Brauner <brauner@kernel.org>,
	Sashiko <sashiko-bot@kernel.org>,
	Alexander Mikhalitsyn <alex@amutable.com>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y] net: don't leak pidfds through a short SO_PEERPIDFD optlen
Date: Tue,  8 Dec 2026 13:42:30 -0500
Message-ID: <20261208184213.3429207-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120801-ignore-juncture-02a4@gregkh>
References: <2026120801-ignore-juncture-02a4@gregkh>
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
[ sashal: Moved the length check from sk_getsockopt_peerpidfd() into the SO_PEERPIDFD case in sk_getsockopt(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/core/sock.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/net/core/sock.c b/net/core/sock.c
index ccf0aa630326e..cf9f7242d9625 100644
--- a/net/core/sock.c
+++ b/net/core/sock.c
@@ -1907,8 +1907,10 @@ int sk_getsockopt(struct sock *sk, int level, int optname,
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

