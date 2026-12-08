Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796692702;
	b=y4OdC1iDaDFjxGXgpHWrG4ZQojJo4dzp3GxjrC+0/8/zLhp1H7L3Hrd3DsE/Qvjii/3v
	 d7j5g/A/cpo4JgTpIj+IJ0IQhawiA1VDaR7LYL8usZuhqW7YX2xNy9SOhoaz3db0FY8AV
	 EugFZHAOFIhISYz/3LmgTfD5HvocmQbcvdMn/LTy4TJSrZYxCUSXVR9Ywhdw884eMMPdW
	 gcZSXUm3MC1GYxx81IkWvE+y2z0Yz2VzIPuL/JwkOUG7pHllP10+VdjA7VSwvqoF6WYux
	 iR8vB9pZ0KdSM+ZcJcQp/QOMcioZCt/k3AELPsXeP7FdhXBGh63jiCjx2Fg4MfSvy2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796692702;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=/BV9AuaBe1a+0dUIcjpaL+TB/bD+K72jgHhBW4Qs4HI=;
	b=yDhqtqQ/MdxrRzAs7OKR3PcCqm4l8KcSZXf1g7audgm9/BXzyw9XXC8Ve4JF7Zr4GPFt
	 +oeUhUfa92PRdQtnb/R7GpZD5KJBIjITnOyLe5yzEwMHasw8mcMdkU2PIuXO+a85rTMb9
	 seCbXgy00oBMoQcj3jg5MKkZ4eNx9BxBtvMCt5bse88B5rlU0ZSFgGqbD2qSF6Y+NGm+F
	 dUASKZrLz4PrpUU+l4lGRrDpj6FQ0RuUkNTPD2zWnTGFL2YF6UmDo2ogySq7jwMM/X0qq
	 Lg0MtACkTsksayS8pY1BalOC7NyqZY2p5XGKA0RRRuxjaX0WGtSwKAr8IGoznO3euGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=gNnwi2+T;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4632606A31D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 01:18:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=gNnwi2+T
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 122F21F0092B;
	Tue,  8 Dec 2026 01:18:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796692702;
	bh=/BV9AuaBe1a+0dUIcjpaL+TB/bD+K72jgHhBW4Qs4HI=;
	h=Subject:To:Cc:From:Date;
	b=gNnwi2+TaSPRQVjVaAhwxUQsLW0Hq3wToBlOf56y7ZlL/VclVCdkdm6FM3opRovrY
	 geIwehekOltcFPMCAcoethBimqBkbF/M3gHzzoGJoqX3+3PVovYimJjZ7ksSaZjTXA
	 W5k1ye1WX1274Mqoj+e75BSANmBQ0RqqVTgJMZ3I=
Subject: FAILED: patch "[PATCH] inet: reject unhashed sockets during timewait purge" failed to apply to 6.12-stable tree
To: guanwentao@uniontech.com,kuniyu@google.com,willemb@google.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 08 Dec 2026 10:18:20 +0900
Message-ID: <2026120820-heroism-resupply-5e7e@gregkh>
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
git cherry-pick -x 780a1d2de86a923b0dd6fb8e1fdf4ab3fcf7b0ea
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026120820-heroism-resupply-5e7e@gregkh' --subject-prefix 'PATCH 6.12.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 780a1d2de86a923b0dd6fb8e1fdf4ab3fcf7b0ea Mon Sep 17 00:00:00 2001
From: Wentao Guan <guanwentao@uniontech.com>
Date: Wed, 25 Nov 2026 10:31:24 +0800
Subject: [PATCH] inet: reject unhashed sockets during timewait purge

A shared ehash can retain a stale pointer that is recycled as an
unhashed SYN-cookie request from another dead namespace. The namespace
recheck alone accepts that request, and
inet_csk_reqsk_queue_drop_and_put() can then operate on an uninitialized
timer.

This is the inet_twsk_purge() counterpart of the validation added for
established lookups. Recheck the nulls node after taking the reference.
If it is unhashed, drop the reference and restart the purge instead of
operating on the recycled request.

This was found by review
commit 4e2b3ef19e0e ("inet: reject unhashed sockets during established lookups")

Fixes: 740ea3c4a0b2 ("tcp: Clean up kernel listener's reqsk in inet_twsk_purge()")
Cc: stable@vger.kernel.org
Reviewed-by: Kuniyuki Iwashima <kuniyu@google.com>
Signed-off-by: Wentao Guan <guanwentao@uniontech.com>
Link: https://patch.msgid.link/F92442AF3AAD7C83+20261125023123.4185642-2-guanwentao@uniontech.com
Signed-off-by: Willem de Bruijn <willemb@google.com>

diff --git a/net/ipv4/inet_timewait_sock.c b/net/ipv4/inet_timewait_sock.c
index e256c55ce9f2..5601bd03b138 100644
--- a/net/ipv4/inet_timewait_sock.c
+++ b/net/ipv4/inet_timewait_sock.c
@@ -333,7 +333,8 @@ void inet_twsk_purge(struct inet_hashinfo *hashinfo)
 			if (unlikely(!refcount_inc_not_zero_acquire(&sk->sk_refcnt)))
 				continue;
 
-			if (check_net(sock_net(sk))) {
+			if (unlikely(hlist_nulls_unhashed_lockless(&sk->sk_nulls_node) ||
+				     check_net(sock_net(sk)))) {
 				sock_gen_put(sk);
 				goto restart;
 			}

