Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797697456;
	b=g8DsLTHnuJWmcu+97ilRujKDSSCpYXJKHJBtZWV+6bjf9e03utqDA5BbNeoblRSRUTUC
	 wN8Y1axn3PwZkJOJOcCI0iQXhCGPrOMKUXKh5e5w8rqcspiPzscRUwroSwy/im1ry9N3l
	 VIlURjr/0NUuvac1Ih18fOPYCnD4wicdBB7D8LkB3QJW2lhn4Wgh1dGSrnt/QAwf8CD+q
	 DCHBCWVPrnrc1kHKJKUDzIDERfHVU65FiSRTqjDj9UTrnZsVfiQ12Yuacb24utFWvlQC3
	 SOd58lCr+yaey6eegVmYUl9cmdqLBr0OApcREJImfBsLck5ayzp+vTv777WzN2JREmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797697456;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=/s1nf+ln0KqNyQXE35B984rtPbFSYF+eqEXL55t1JuA=;
	b=JhOzdtSt3XFTV/ZYWLAtcmJdOtpfyMEZl74une0Qfwb/GCXinjz5JmgWNqUuhW64IBA1
	 PJFKaUwetTO3+wLxOlRnS4bFACe3zU+5oTu70P/CcEWSa6Bkf6du/unyFgL3XhZWdaoi9
	 tbre/4cFAa+alDzu+AqXW3a3BYluLCKK+f99bOJOqAhpofEXrnBgKEsN2d+aE+MqzS5Oq
	 rGF0arVFR+FZtr/L6Uo3nQwq6tyv2PkDMcewAavOqkUs23mie7SlP8zof0IGfLqeOAksu
	 SE5yLn7NHYirpHYF8J9/3nZaZF7oOifoKQjzF0S/oQ9MX4Lx4n4niC1+4TitfYeHTDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="k/iKPP1Q";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C44D1606A32F
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 16:24:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=k/iKPP1Q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 008701F000D9;
	Sat, 19 Dec 2026 16:24:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797697456;
	bh=/s1nf+ln0KqNyQXE35B984rtPbFSYF+eqEXL55t1JuA=;
	h=Subject:To:Cc:From:Date;
	b=k/iKPP1Q2nMveZ5rsHIxYTylf8S91TAcYBJu4+9B5tkFtJ9cfh2kVY0blqp0HmvLY
	 wYt2JtMqfi8sOzquaSlRB7t8qRAwAKMjyxO2cNah8bBmw/mEi0wygUWn0qYdKd2UKv
	 hZhFX96VFoLRdpJz1u+PZp+0OWSJtKotRKLclvVY=
Subject: FAILED: patch "[PATCH] vhost/net: Fix receive queue test in busy poll" failed to apply to 6.6-stable tree
To: raoxu@uniontech.com,eperezma@redhat.com,mst@redhat.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Sat, 19 Dec 2026 14:48:24 +0100
Message-ID: <2026121923-explain-quantum-243e@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


The patch below does not apply to the 6.6-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.6.y
git checkout FETCH_HEAD
git cherry-pick -x 6008cf39a49b37c0bdacc91c892df9067c38301a
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121923-explain-quantum-243e@gregkh' --subject-prefix 'PATCH 6.6.y' 'HEAD^..'

thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 6008cf39a49b37c0bdacc91c892df9067c38301a Mon Sep 17 00:00:00 2001
From: Xu Rao <raoxu@uniontech.com>
Date: Fri, 20 Nov 2026 11:38:24 +0800
Subject: [PATCH] vhost/net: Fix receive queue test in busy poll
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sock_has_rx_data() returns a positive value when receive data is
available. For sockets without a peek_len() callback, however, its
fallback returns skb_queue_empty(), which has the opposite meaning.

An AF_PACKET SOCK_RAW socket is accepted by get_raw_socket() as a
vhost-net backend, and its socket operations do not provide peek_len().
With busy polling enabled for this backend, an empty receive queue is
treated as ready and a nonempty queue as not ready. This can make
vhost_net_busy_poll() stop polling prematurely or fail to stop for
queued receive data, and invert its receive-side scheduling decision.
TUN and TAP backends provide peek_len() and are unaffected.

Negate skb_queue_empty() so the fallback matches the callback and the
readiness checks in vhost_net_busy_poll().

The issue was found during AI-assisted code review. The helper's
incorrect result was confirmed on x86_64 running 6.6.0-amd64-desktop
using a temporary diagnostic module containing the original and fixed
helpers. An AF_PACKET SOCK_RAW socket, without PACKET_RX_RING, was
bound to loopback in a private network namespace. Across three cycles
of sending and receiving a 60-byte frame, the original helper returned
1 for an empty queue and 0 for a queued frame. The fixed helper returned
0 and 1 respectively, matching socket readability in all nine checks.
This tests helper copies on real sockets, not the running vhost-net
busy-poll path; the vhost-net module was not replaced.

The patched drivers/vhost/net.o was also build-tested on the net tree
with x86_64 GCC 12.3 and W=1 under allmodconfig and allyesconfig.
No end-to-end vhost tests or kernel selftests were run.

Fixes: 1576d9860599 ("tun: switch to use skb array for tx")
Cc: stable@vger.kernel.org
Signed-off-by: Xu Rao <raoxu@uniontech.com>
Acked-by: Eugenio Pérez <eperezma@redhat.com>
Signed-off-by: Michael S. Tsirkin <mst@redhat.com>
Message-ID: <1B3A1B72438119BC+20261120033824.681219-1-raoxu@uniontech.com>

diff --git a/drivers/vhost/net.c b/drivers/vhost/net.c
index 631855064b3d..4b325e771645 100644
--- a/drivers/vhost/net.c
+++ b/drivers/vhost/net.c
@@ -538,7 +538,7 @@ static int sock_has_rx_data(struct socket *sock)
 	if (sock->ops->peek_len)
 		return sock->ops->peek_len(sock);
 
-	return skb_queue_empty(&sock->sk->sk_receive_queue);
+	return !skb_queue_empty(&sock->sk->sk_receive_queue);
 }
 
 static void vhost_net_busy_poll_try_queue(struct vhost_net *net,

