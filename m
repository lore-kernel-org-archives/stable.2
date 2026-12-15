Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797357108;
	b=r7H9rbIVMUoQ1eJwDMcipwss/uJiTpytKZlRRtUPX19TkNMo9IyxqiNshhq/QJZmO+98
	 aITQLBjelWlEY2pubZQxmgJFm94jM3qyzRgDX4ux5bysAd6jKbitMkaBefCD4T/khjQm3
	 +gpxrDQAeYhRVAk8rFVbMtRJNa/ejpVbRP6JXFlj73e8ZmcKocjjw0w2O4CzpUGSX1cVq
	 TfDwBiPI5nK9UCY3UN7A7agca0d+F0zaLe9oGVW4afexeZmJYN+AjB5AaUS97HepRoo4/
	 WheBnOBw4vIYOh/i4xG9soFk/9v5osYq62c5VhPU59EoTxEoLWQeo1VBTm4BIg+PmCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797357108;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=F9H/YKMX3jx1dlBk+tXSIE9KTu3rc1lPK7rH8r9RRyk=;
	b=yL6kEsZ2mCyJs4qQrIR+ZKVNwO9gJyH16GpUbMOWUKRZaa0X3r0OHU7IXT+hbiBGnkFz
	 sD/PXmxb9dGIavC9hKczezwNBpMqKMaQsLoyRiQjchuEDc835PFCPq1nmKQswL5xHgXVz
	 A7ipCERWMMSAKetECpNIj/gbF7CPGRGe2OOjxm3PIV2JYQzQ4V9Zgxpja2BT2+UWwxB2q
	 FKwkJR1ReMXkqPZ46M6AzbSWHOkO+VcANgm73TEemmWaq21pgp3E763cWf8N+k8UaoN7C
	 7wd8wMaa3b36wWvI//QMhdmEm7a9n1E237H7fAkqmoofVp3FOwCUap0FkLGuNLD9u6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CWKdFthF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 172FC606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 17:51:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CWKdFthF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 58DE91F00936;
	Tue, 15 Dec 2026 17:51:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797357107;
	bh=F9H/YKMX3jx1dlBk+tXSIE9KTu3rc1lPK7rH8r9RRyk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CWKdFthFKyMHdcy1EFGg8sBsRlM9TDm3JCDqCkGyXsqa/rTIkHuXmK+1Df0FNU1+P
	 2tqRdq+AkfdCe6iHOUm08LjVslMsx98CEn6GPbWher+qBAiSiRx83BwbyJeIUczRKY
	 qrfcZ6AVyDblpChvK4Be+Jr/C9weQw+Zn0DdloE9gpOcujasJfD9vteeyBdQpJplbX
	 eWz95+XctfldXnbdQST3Tvp3a8JbPum30cnBY93RRyYcjNzFYo1kb9gW4EgDrf2aWS
	 IbL2L5xvorz3FK7Vr5N7LaIi8AwqTWaaszptMFLgSe5C+7cHD555+akpXZYCbK70b7
	 0rQxEbz7IEvmw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Jiayuan Chen <jiayuan.chen@linux.dev>,
	stable+noautosel@kernel.org,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3.y 1/2] udp: fix auto-selected port colliding with an existing SO_REUSEPORT socket
Date: Tue, 15 Dec 2026 12:51:45 -0500
Message-ID: <20261215175119.1240731-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121504-tableware-shadow-1881@gregkh>
References: <2026121504-tableware-shadow-1881@gregkh>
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

From: Jiayuan Chen <jiayuan.chen@linux.dev>

[ Upstream commit 20d020a075366d201fc95001dc5b6cb92cb04195 ]

Observed with two independent servers in the same process:

  fd1 = socket(AF_INET, SOCK_DGRAM, 0);
  setsockopt(fd1, SOL_SOCKET, SO_REUSEPORT, ...);
  bind(fd1, port 0);          /* got 40000 */

  fd2 = socket(AF_INET, SOCK_DGRAM, 0);
  setsockopt(fd2, SOL_SOCKET, SO_REUSEPORT, ...);
  bind(fd2, port 0);          /* got 40000 as well */

Both sockets end up on the same port and join the same reuseport
group, so each of them takes part of the other's datagrams. The same
port sharing happens with SO_REUSEADDR, without the reuseport group.

udp_lib_lport_inuse() keeps the reuse rules when it scans for a free
port: a socket with SO_REUSEADDR set, or one with SO_REUSEPORT and
the same uid, is not a conflict, so its port is never marked in the
bitmap and the scan can hand it out again. Those rules only make
sense when the user asks for a specific port. bind(0) wants a free
port and has no way to know whose port it lands on.

TCP already does this: inet_csk_find_open_port() passes relax=false
and reuseport_ok=false, so the scan treats every port in use as a
conflict whatever options the sockets have. Commit aacd9289af8b
("tcp: bind() use stronger condition for bind_conflict") did it for
SO_REUSEADDR and commit 0643ee4fd1b7 ("inet: Fix get port to handle
zero port number with soreuseport set") for SO_REUSEPORT.

Do the same for UDP: ignore both options during a scan, keep them
for an explicit port.

This changes bind(0) for SO_REUSEADDR sockets once the port range is
full: it used to share a port and now fails with EADDRINUSE, like
TCP. Sharing a port on purpose when the range is full is a feature,
TCP has net.ipv4.ip_autobind_reuse for it, off by default. UDP can
get the same knob later, this patch only fixes the scan.

Fixes: ba418fa357a7 ("soreuseport: UDP/IPv4 implementation")
Cc: stable+noautosel@kernel.org # bind() behaviour change
Signed-off-by: Jiayuan Chen <jiayuan.chen@linux.dev>
Link: https://patch.msgid.link/20260928023145.301855-1-jiayuan.chen@linux.dev
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Stable-dep-of: d77700039d09 ("udp: only quit inuse scan early on identical SO_REUSEPORT sockets")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/ipv4/udp.c | 21 +++++++++++----------
 1 file changed, 11 insertions(+), 10 deletions(-)

diff --git a/net/ipv4/udp.c b/net/ipv4/udp.c
index de87f6f021a2d..25592d23cb3ed 100644
--- a/net/ipv4/udp.c
+++ b/net/ipv4/udp.c
@@ -139,25 +139,26 @@ static int udp_lib_lport_inuse(struct net *net, __u16 num,
 	kuid_t uid = sk_uid(sk);
 	struct sock *sk2;
 
+	/* With @bitmap we are scanning for a free port: every port in use
+	 * is marked, whatever reuse options the sockets have. Without it
+	 * we are checking a specific port and honour the reuse options.
+	 */
 	sk_for_each(sk2, &hslot->head) {
 		if (net_eq(sock_net(sk2), net) &&
 		    sk2 != sk &&
 		    (bitmap || udp_sk(sk2)->udp_port_hash == num) &&
-		    (!sk2->sk_reuse || !sk->sk_reuse) &&
+		    (bitmap || !sk2->sk_reuse || !sk->sk_reuse) &&
 		    (!sk2->sk_bound_dev_if || !sk->sk_bound_dev_if ||
 		     sk2->sk_bound_dev_if == sk->sk_bound_dev_if) &&
 		    inet_rcv_saddr_equal(sk, sk2, true)) {
-			if (sk2->sk_reuseport && sk->sk_reuseport &&
-			    !rcu_access_pointer(sk->sk_reuseport_cb) &&
-			    uid_eq(uid, sk_uid(sk2))) {
-				if (!bitmap)
+			if (!bitmap) {
+				if (sk2->sk_reuseport && sk->sk_reuseport &&
+				    !rcu_access_pointer(sk->sk_reuseport_cb) &&
+				    uid_eq(uid, sk_uid(sk2)))
 					return 0;
-			} else {
-				if (!bitmap)
-					return 1;
-				__set_bit(udp_sk(sk2)->udp_port_hash >> log,
-					  bitmap);
+				return 1;
 			}
+			__set_bit(udp_sk(sk2)->udp_port_hash >> log, bitmap);
 		}
 	}
 	return 0;
-- 
2.53.0

