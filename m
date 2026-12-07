Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796649257;
	b=1uru2oLnPiXdqIE2WhAZGyLt0ioCdtYQo/mU/m9glcOTeVe8hPFi1KvlPEkHY+00eWvi
	 GmYYVZFD7ptt4vjg0I8trJw+Gm2uCGDKXvSvI/X/ebWePDs9myub4sGQ7xnAuzWeQ//dc
	 Aao/uGVdgg8B6VOzKWji4w1qbj3YkD6Gvt+KfPDkp8EMNPjpwnHSk6cVWezdbyNvWsRYW
	 t/bJt6zNEMH1/pJdiW5S9hoY6UpmT+K5xOR8MsSvk4o61925FQACkkg3ThwqSwtBUTlCU
	 ypzcqnw1TMTmHZZEGOG6cR89HC3r12+Ej0wPmnsjV4HDa1rlKAJADyotikEKAo9UAXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796649257;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=1ydX8YTXu9shRq0JjFFcQMHorwCdK73kwPOwlpLBxrA=;
	b=ToNcviaOdzPfqWg8x2jkvRwYqInBut7aM+XS2rOHk3WaPZkeCDeac9uSB1mTZoUSt7SD
	 x+u19t64eTSCU5sM/2hZX1II7BKXVK+xewIBoKoAP4gK8bbfO3/vi/Dl4bRkbH9cUx8nx
	 bYZLQVnqjtrZ4zOWo0qDvA3NufpRw0cejtIkAWTLkzmUAJhYKCOOnkAkosPOOEfQLWkQT
	 KLuE4oywEJPIOv76SRLaqEdBUrhKv/r8W5cwFhjNGXajg/cQT7RTxNp/RSRNJkzI3dAzi
	 KXmc1qZ2nBnJ2i65meDtpZoYwxCDa1EV16AXn64UbGzY3aLHOeZFZVzRjp1YPMJ6C+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=NbHDaVrz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27F2D606A31D
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 13:14:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=NbHDaVrz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 92ECE1F00936;
	Mon,  7 Dec 2026 13:14:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796649257;
	bh=1ydX8YTXu9shRq0JjFFcQMHorwCdK73kwPOwlpLBxrA=;
	h=Subject:To:Cc:From:Date;
	b=NbHDaVrz4rldG836VbARJNbE/pk4yA5pMdZt05rgof78jt1y98bXoU9DsXM/+76qm
	 00EQHVNR+C1azlH2znE4u9jf/5GNZXNrmU+aUd17txF0CDmTPHqQ3SdG5+DXYquvGc
	 68HV2gf7iLzM2EqrHhPenoPoUcolp50Qtlsct8gI=
Subject: FAILED: patch "[PATCH] net: add __sk_net_refcnt_upgrade() with a GFP mask" failed to apply to 6.1-stable tree
To: matttbe@kernel.org,kuniyu@google.com,pabeni@redhat.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Mon, 07 Dec 2026 22:14:14 +0900
Message-ID: <2026120714-shady-earpiece-c7ab@gregkh>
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
git cherry-pick -x fc9aa6e5c0fa57edd281f9e892e300d5c25c5b28
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026120714-shady-earpiece-c7ab@gregkh' --subject-prefix 'PATCH 6.1.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From fc9aa6e5c0fa57edd281f9e892e300d5c25c5b28 Mon Sep 17 00:00:00 2001
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Mon, 23 Nov 2026 14:24:55 +0100
Subject: [PATCH] net: add __sk_net_refcnt_upgrade() with a GFP mask

sk_net_refcnt_upgrade() gives a kernel socket a reference on its network
namespace, with a netns tracker allocated with GFP_KERNEL. The next
commit needs to do that for a socket created in atomic context: the
child of a kernel MPTCP listener, created when an MP_JOIN request is
accepted.

Add __sk_net_refcnt_upgrade(), taking the GFP mask to use, and make
sk_net_refcnt_upgrade() call it with GFP_KERNEL: no functional change
for the existing callers.

The 'Fixes' tag here below is the same as the one from the next commit:
this patch is needed to fix the issue introduced by this commit ID.

Fixes: 1729cf186d8a ("mptcp: create the listening socket for new port")
Cc: stable@vger.kernel.org
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
Reviewed-by: Kuniyuki Iwashima <kuniyu@google.com>
Link: https://patch.msgid.link/20261123-net-mptcp-misc-fixes-7-4-rc5-v1-7-278042217e8d@kernel.org
Signed-off-by: Paolo Abeni <pabeni@redhat.com>

diff --git a/include/net/sock.h b/include/net/sock.h
index 3144efad8c36..de23cdc89477 100644
--- a/include/net/sock.h
+++ b/include/net/sock.h
@@ -1843,6 +1843,7 @@ static inline bool sock_allow_reclassification(const struct sock *csk)
 struct sock *sk_alloc(struct net *net, int family, gfp_t priority,
 		      struct proto *prot, int kern);
 void sk_free(struct sock *sk);
+void __sk_net_refcnt_upgrade(struct sock *sk, gfp_t gfp);
 void sk_net_refcnt_upgrade(struct sock *sk);
 void sk_destruct(struct sock *sk);
 struct sock *sk_clone(const struct sock *sk, const gfp_t priority, bool lock);
diff --git a/net/core/sock.c b/net/core/sock.c
index 5675053625e6..5ed63d2d8976 100644
--- a/net/core/sock.c
+++ b/net/core/sock.c
@@ -2422,7 +2422,7 @@ static void __sk_destruct(struct rcu_head *head)
 	sk_prot_free(sk->sk_prot_creator, sk);
 }
 
-void sk_net_refcnt_upgrade(struct sock *sk)
+void __sk_net_refcnt_upgrade(struct sock *sk, gfp_t gfp)
 {
 	struct net *net = sock_net(sk);
 
@@ -2430,9 +2430,14 @@ void sk_net_refcnt_upgrade(struct sock *sk)
 	__netns_tracker_free(net, &sk->ns_tracker, false);
 	net_passive_dec(net);
 	sk->sk_net_refcnt = 1;
-	get_net_track(net, &sk->ns_tracker, GFP_KERNEL);
+	get_net_track(net, &sk->ns_tracker, gfp);
 	sock_inuse_add(net, 1);
 }
+
+void sk_net_refcnt_upgrade(struct sock *sk)
+{
+	__sk_net_refcnt_upgrade(sk, GFP_KERNEL);
+}
 EXPORT_SYMBOL_GPL(sk_net_refcnt_upgrade);
 
 void sk_destruct(struct sock *sk)

