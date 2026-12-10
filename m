Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.10.208.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911847;
	b=RJ8ue8LEROaEFeyPh0flpqJ/Chlx/I4E3iPqXZUte7ywKU2ZoIJFlVyVFgGqUBChpFdS
	 GD1a9VVpLXd+TYFrxoc2QVvh1P13sNybypsDhZRrfMwkOjQiOPrefWW1IiA+PgiZATo6+
	 gB+G2FOANlJAjqeYsSNR2RR5YEdIiCiHj6ZVe1EGzzsb/vcp7QYOpX0EkhXdmEBKsly9/
	 6rZYQFgh1FK+qCdAmH1m/JVNv7Ua6kUR+YC36kZcqmFyvFkfJuKwP5nzrgzAeqH2NqTcH
	 CiehBhzgvylraUNpTD9aWekBiSl40sRkpZvfTCDrF4fUB/17JOUGjIHr89OQrJZ4JDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911847;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id;
	bh=CJJOVKpy6XBaXOuqnqDJu81SWuhL2h9qN5HE+sXgt74=;
	b=LtR5VhcCvQ7NQvt+YY/KhHWDAoiaaUitIHARuMPg4y3XRYh+R5lXIzuPbdUypucV+4ju
	 EKERncbk0LVVALaPAzywmpy4GG/laRWKVXH/jRfoDi8bXkHZbQU0Q4CuonlmSTQivT1BO
	 wRlWEXLaJNp4j+snTQUnyFGCJbpFmuufsiHkiOi3/VYB9xaoI+W1dE4nphoO83WR5Tdw3
	 zp9pV3mdjaklnY8Dtkjq48k3j/3lLs1F8SnwUDUExjRepXAyvlVMDStI856lYGOJvOrUF
	 BKUeC5q7GqBicdGK1Ri99AFzazQF6v+OChNXAQ0FAkxDSGp6oTyIxudD4dgoN/BZ+EQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mandelbit.com;
	spf=pass smtp.mailfrom=mandelbit.com;
	dkim=pass header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=DIWfTvz1;
	arc=none smtp.remote-ip=195.10.208.42
Received: from mout-b-112.mailbox.org (mout-b-112.mailbox.org [195.10.208.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F5D0606A69E;
	Thu, 10 Dec 2026 14:10:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F5D0606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mandelbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=DIWfTvz1
Received: from smtp2.mailbox.org (smtp2.mailbox.org [IPv6:2001:67c:2050:b231:465::2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-b-112.mailbox.org (Postfix) with ESMTPS id 4jlZNs2PWTz5vlT;
	Thu, 10 Dec 2026 15:10:37 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
	s=MBO0001; t=1796911837;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=CJJOVKpy6XBaXOuqnqDJu81SWuhL2h9qN5HE+sXgt74=;
	b=DIWfTvz1JhP2Eq2zhZw+4KlGo7Vu4cDrx9iidRjtbAzGsSXIdI5AaPNQlOWREXg/JvwfVY
	uuIIbW3eRBcBWbKBxcoKen38BKiws8wbad5aIEEcULo43c0MP+GGQLcJ0OhqvATB/CRNh2
	w8CAfuFNfFZ0G9T5qDmO2YWkgCiMktMcIKFTAW6vfXqagWYnZe3kgAmF0KS64ZJnN8xaBs
	Yojc8V84EvCg5+hopbIeHuc0GmLE7Gq4snzQa2WFQf1e48W2GMzqNkGjZzFkv24TlJ4Otx
	PzYKaZWN+08REByoxmuPSZpo1G8Ttxd7XgHJbG31VKFLJnuCYcH58EbqIPYTkA==
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of antonio@mandelbit.com designates 2001:67c:2050:b231:465::2 as permitted sender) smtp.mailfrom=antonio@mandelbit.com
From: Antonio Quartulli <antonio@mandelbit.com>
To: netdev@vger.kernel.org
Cc: Sabrina Dubroca <sd@queasysnail.net>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	Ralf Lici <ralf@mandelbit.com>,
	stable@vger.kernel.org,
	Antonio Quartulli <antonio@openvpn.net>
Subject: [PATCH net 3/4] ovpn: reject UDP remotes incompatible with socket family
Date: Thu, 10 Dec 2026 15:10:26 +0100
Message-ID: <20261210141027.1691668-4-antonio@mandelbit.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210141027.1691668-1-antonio@mandelbit.com>
References: <20261210141027.1691668-1-antonio@mandelbit.com>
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
X-Rspamd-Queue-Id: 4jlZNs2PWTz5vlT

From: Ralf Lici <ralf@mandelbit.com>

ovpn accepts a userspace-provided socket and a peer remote endpoint
through netlink. For UDP peers, the remote endpoint family selects the
transmit path used later by ovpn_udp_output.

Accepting an IPv6 remote on an AF_INET socket is unsafe. On TX,
ovpn_udp6_output() hands the socket to ip6_dst_lookup_flow(), which
dereferences inet6_sk(sk), e.g. to read srcprefs in
ip6_route_output_flags() when no local address is set. inet6_sk() is
NULL for AF_INET sockets, therefore the first packet sent to such a
peer triggers a NULL pointer dereference.

When a remote is configured through peer new or peer set, reject it if
the socket cannot send to it: an IPv6 remote on a non-AF_INET6 socket,
or an IPv4 remote on an IPv6-only socket. This gives userspace a clear
extack instead of installing a peer that cannot work.

The socket remains owned by userspace after it is attached to ovpn, so
this only covers the socket state visible while the netlink request is
handled. The transmit path still has to re-check socket/remote
compatibility before sending.

Fixes: 1d36a36f6d53 ("ovpn: implement peer add/get/dump/delete via netlink")
Cc: stable@vger.kernel.org
Signed-off-by: Ralf Lici <ralf@mandelbit.com>
Signed-off-by: Antonio Quartulli <antonio@openvpn.net>
---
 drivers/net/ovpn/netlink.c | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/drivers/net/ovpn/netlink.c b/drivers/net/ovpn/netlink.c
index 1af7e0e624ba..0dfafcdb025b 100644
--- a/drivers/net/ovpn/netlink.c
+++ b/drivers/net/ovpn/netlink.c
@@ -319,6 +319,7 @@ static int ovpn_nl_peer_modify(struct ovpn_peer *peer, struct genl_info *info,
 			       struct nlattr **attrs)
 {
 	struct sockaddr_storage ss = {};
+	struct ovpn_socket *sock;
 	void *local_ip = NULL;
 	u32 interv, timeout;
 	bool rehash = false;
@@ -327,6 +328,22 @@ static int ovpn_nl_peer_modify(struct ovpn_peer *peer, struct genl_info *info,
 	spin_lock_bh(&peer->lock);
 
 	if (ovpn_nl_attr_sockaddr_remote(attrs, &ss)) {
+		/* The socket is owned by userspace: make sure it can reach the
+		 * remote. An IPv6 remote on a socket without IPv6 state would
+		 * crash the TX path in ip6_dst_lookup_flow.
+		 */
+		sock = rcu_dereference_bh(peer->sock);
+		if (sock && ((ss.ss_family == AF_INET6 &&
+			      sock->sk->sk_family != AF_INET6) ||
+			     (ss.ss_family == AF_INET &&
+			      sock->sk->sk_family == AF_INET6 &&
+			      ipv6_only_sock(sock->sk)))) {
+			NL_SET_ERR_MSG_MOD(info->extack,
+					   "remote address family not supported by socket");
+			ret = -EAFNOSUPPORT;
+			goto err_unlock;
+		}
+
 		/* we carry the local IP in a generic container.
 		 * ovpn_peer_reset_sockaddr() will properly interpret it
 		 * based on ss.ss_family
-- 
2.56.1

