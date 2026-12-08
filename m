Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796692803;
	b=KLwIFht6ntXJg8467Kv3x4TINjhmfzE8E242Pvq/RS9U3DTQDK5cZlmYD1NPwo+DcWiv
	 Ujkzlt+lW4LIdxwY3yxw7WgfhvzpmmdSRM0JW+fkqRnBDqNN++Kvy75MAOiGKV5CHvJBc
	 QYK7IfEt4PCe2FIzJKzI7+aSzIm9O5KNlDWQwH4G/4YDh3eTZS7nZa5zQWBCMo1H8vI8M
	 Ds/UlVb38NPG/8EYTer+I5t0c98AmoEltucDfY13DRZrFJNZg8GSIiN2023wXrcJz3DDH
	 VL5dsmMkOaXANP5BImqt3NGQ6gD4j6Fgf2mpxZI3DRJyfE6cIZGj7oEpFPpNqWitQuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796692803;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=uR5fuNGALn+c8kqYFuHK4KTsFRhy8s8zexJ/Kohx6Q8=;
	b=MFhuyQncHjOxS5Pc2nwB/I3RikWrl12pOLULs1g/1NkWTiDd4cbktSr0dxoxSxUf+BMf
	 4cVXXdAuHs8HSgzwKUezInfKDeeuIcrvg+gFGNRx35+loBzB1IkFHTHViKxXwOYVWQabJ
	 zZiKcuJaEupbD4tKoS5RlCwJ4OVTlRYbj9z0k6JfD2IfKipQhBwlum3U1Qc3A3dNyDmlr
	 Y/z8f+haCfAztbjTYawNJV7DXmd27fcPBO1B/ESllMmvF8n0x4KppSvn48RyUReIZsxGz
	 mTaVNtFrin1H0oFq2ZUTpqFzVaFKw9oPQn3pCzWHAtRP/T0dhABEm9NljeeXqXofLzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=03Zk9ENq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1191606A338
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 01:20:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=03Zk9ENq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CE6701F0092B;
	Tue,  8 Dec 2026 01:20:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796692803;
	bh=uR5fuNGALn+c8kqYFuHK4KTsFRhy8s8zexJ/Kohx6Q8=;
	h=Subject:To:Cc:From:Date;
	b=03Zk9ENq2OcA/kOOgEvWQ3ZY/mFt7oB2jdo0c2IWOK6BBZf/nABpwLwRizy7P6q/L
	 LhFumSveaQutYBaFHOmjQZ0lNScLm73qS5s5qPQnIyYyGkaVA3gvxaaZrz+htudJis
	 90vFbifrLq05xCMi1vbqBBLntCKMMX6gwtums6QE=
Subject: FAILED: patch "[PATCH] net: don't leak pidfds through a short SO_PEERPIDFD optlen" failed to apply to 7.3-stable tree
To: brauner@kernel.org,alex@amutable.com,kuba@kernel.org,kuniyu@google.com,sashiko-bot@kernel.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 08 Dec 2026 10:20:00 +0900
Message-ID: <2026120800-undrafted-evolution-89b4@gregkh>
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
git cherry-pick -x fa827805a62967723f5a962da1849c627f8ad509
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026120800-undrafted-evolution-89b4@gregkh' --subject-prefix 'PATCH 7.3.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From fa827805a62967723f5a962da1849c627f8ad509 Mon Sep 17 00:00:00 2001
From: Christian Brauner <brauner@kernel.org>
Date: Tue, 17 Nov 2026 16:25:30 +0100
Subject: [PATCH] net: don't leak pidfds through a short SO_PEERPIDFD optlen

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

diff --git a/net/core/sock.c b/net/core/sock.c
index ad414878dc5b..74a00a5e2d11 100644
--- a/net/core/sock.c
+++ b/net/core/sock.c
@@ -1746,8 +1746,10 @@ static int sk_getsockopt_peerpidfd(struct sock *sk, enum pid_type type,
 	struct pid *peer_pid;
 	int pidfd;
 
-	if (len > sizeof(pidfd))
-		len = sizeof(pidfd);
+	/* Userspace can't close a pidfd whose number it didn't get. */
+	if (len < sizeof(pidfd))
+		return -EINVAL;
+	len = sizeof(pidfd);
 
 	spin_lock(&sk->sk_peer_lock);
 	peer_pid = get_pid(sk->sk_peer_pid[type]);

