Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797697451;
	b=adHnhN4k91n3HXEGntSWhlZdHnfSacizAkApkCoc/sXdkwtDUPupVStT4j4zBWcab1B4
	 wBkZkPlskvkQvanCFCJyDCM8fLnifqVp8ZKdKO4c7bpb70mOT6WKhrhKDTnoZA8HuL40n
	 FFNUEQOSQSK/BZfM8Nhtn3yNN2rs+SqxPva1QckqwrladpHHbbit6ho8rnnv2leC49evh
	 kABjjD1yRk35i8UNJBzbeboKLlPgMovBQaJ0bSLMYbrVj8CTXjTd9na0V7qvDQmUsg5Sd
	 C2XJoVmZwzpzqsmFWmnb1lszV971hMoj88qPWelv0Xqn+A3CPBvAu/OISUZ+EnIPZxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797697451;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=T/j2HYl/1RY5hXsy0kqCC8/B1xSeyP9XM6+YrMS7nYQ=;
	b=o1h2NEY7D9JrpVl4F99qvv7zUIFJaNYhkd0VaWKX0QihXLAAwU///nZW5DgsaDMrKOe2
	 kdRHxQl06rsrAXNPUYK1Oj1G1vjYXK2zTeRuiIWEdLI6OKMgstVxPxA0YDE+BbNE+3ugK
	 IFDEtxI4R/nDnFIQLSh3Mfv4X0Q3Yf7VaJCGJ8V9Itmd+wdaG2DOcv2VAe/6ZvtycHMHM
	 s6t8QZM5932v3E0dhyWgC/ax2atDdRneQDPK6wZgvMWE7uvgXMMaZW87VeQA9yOM5v21+
	 /JNzIGhFGAyN+eaWNQNZ2zNfVAqf2GnyrmK2Tbg7T0SmEBPviIgWRIerB7sOFYD1EjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mjwH1Anw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCD4C606A32F
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 16:24:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mjwH1Anw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED5711F000D9;
	Sat, 19 Dec 2026 16:24:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797697451;
	bh=T/j2HYl/1RY5hXsy0kqCC8/B1xSeyP9XM6+YrMS7nYQ=;
	h=Subject:To:Cc:From:Date;
	b=mjwH1Anwl2rgiK2Bfwxt/oGjRobAxszZXE3nro5C1L6x91v/42Ij2cExwsMHe5jLa
	 hixuqNpSB0EKih1IyVZ8NaaEcoKlKvL5rYrEOxxLasDyMfyH1/SVePCI2G/RUerPwb
	 sa/MiHhuoRRjznFcU3qOiTvYvb1sQqaSI5YVd3gM=
Subject: FAILED: patch "[PATCH] vhost/net: Fix receive queue test in busy poll" failed to apply to 6.12-stable tree
To: raoxu@uniontech.com,eperezma@redhat.com,mst@redhat.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Sat, 19 Dec 2026 14:48:23 +0100
Message-ID: <2026121923-straining-sloppily-f4ea@gregkh>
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


The patch below does not apply to the 6.12-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.12.y
git checkout FETCH_HEAD
git cherry-pick -x 6008cf39a49b37c0bdacc91c892df9067c38301a
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121923-straining-sloppily-f4ea@gregkh' --subject-prefix 'PATCH 6.12.y' 'HEAD^..'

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

