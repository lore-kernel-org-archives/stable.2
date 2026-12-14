Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797256716;
	b=SCZpY8oL3m5unwiytIr5oDXCojoQkF1aAWw8CqkDac8sg2WYdpqwvAKFL/J39U7rernH
	 1bvD7p10bpBAlsYHs1evxvBuWjzOKYHQqJbChr8gH+HwY5ZXYB+2bZjfxhmbI8VxjjzWU
	 PAQL1J3DrhqOYcJjizrgEbCBC+ImmYbF/RUBa9ZUralquq9wWefUIEJ6wB/DTUlp1+/f1
	 /xWaemxT/bN0+Bu6Rgg0o18cTChywwcYIYRVqH9TaKdTSr+fIf8S2zygIy4XOE48csJuv
	 bXuHU2pn4h7RvpRPc5DGJj043TEIb0cZHOvxg9ijVzLywOxonC3gv5mdEiqq/pu3PUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797256716;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CJJOVKpy6XBaXOuqnqDJu81SWuhL2h9qN5HE+sXgt74=;
	b=CMwGf/nhzftfqhf8qNNnnn+1G/Fwf2XoGpnRDKQOseiX3UQnp6xsOuZXJL7ny0/UQ3+F
	 WkDrntW0Rhgkqqm8oOQ9E+29RlJmoiHOJ7yXgCLKJno+J0M61BLUSLClst7IM1q8FRYEo
	 9UIfxCG4+pYXlRODL8B61NN+EL/sbjO6KyE+Mcm/ypwq24pL5li7tdMt/Zo1/ekfyyqPd
	 nGovHlQVoHsIxA0Axcp1/Y/bWIinP4v/K9z1+TFnxK2alOQDz5fRTPpNtjTZcZvCFP12D
	 i6F6zYAjnLxpLZ1HWAO1A3uU4a29XH7T3xBbTIxyzzXS3ZvDXdkUP4OTjr21y1QEL4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=openvpn.net;
	spf=pass smtp.mailfrom=openvpn.com;
	dkim=pass header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=DOqKVV0E;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C199B606A32F
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 13:58:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C199B606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=openvpn.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=openvpn.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=DOqKVV0E
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-48e47347279so2080266f8f.1
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 05:58:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=openvpn.net; s=google; t=1797256714; x=1797861514; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CJJOVKpy6XBaXOuqnqDJu81SWuhL2h9qN5HE+sXgt74=;
        b=DOqKVV0E1hW/IJBF1i/v2wcoANWvt+BbjcXWaPCEFt3NfXVBsEYO7eYnSpCJJeYMtp
         DAXYhPlECiDm1ZyU4oxoJxV1k42m5THolSLwjkh4ZBqBqv7znsz9/A4wdoLB/07G9r57
         PP2A1T6O/Cc3rR5kGHcTYqoT9krRZFXf3jTjFvwaZ/DmRi/Qf8RNSHRDu1qUlyti+72z
         KjvMgZ6ifpjCnAc2lLiBVH38F/7LtZEUPYranXqx5vZNTQIg8sl6V7eTJFMTZy0ElDoi
         /KNqODAscer8/YD3s3SoZaT5lnloVpRbRCx281ORyaq6crNV7ZCeLO151ZvUArkv3AN4
         ct2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797256714; x=1797861514;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CJJOVKpy6XBaXOuqnqDJu81SWuhL2h9qN5HE+sXgt74=;
        b=wKI4JaO+ZoE2lyt2nrZswHdzTmW+pReOp8JUF0d2T9WYFbW3eynMzwHwCsugFKdC31
         e7hWhlRyc6UmdXbrxY9SO0RaCgFDWorn8qS1AlS1RYS919qsTihX8dchE6BGVkogzL15
         1Mmaa6iPOXUnxKYqsnNS4TCKkTKHL99sFeF9Bm7y58DpgQv5yJsgN08p2CNnNouQTYCI
         xbskSa9yG2PMD0IS/BPj8gshX2FhRfo+D7FfSOZs81SKuzqc9MwzU8OQ2NWYOJQ8s3+q
         R6cttu7DP0jxXcFaT44Mz02B/Ae4RyJqSQYXL9LKFFGIUfK7f90q/GPJhGTD/jiewwpI
         6DoA==
X-Forwarded-Encrypted: i=1; AL+hErFy1w+zbcO0/QURdBztryuRySYhvPZj5QbXpHtpjUO3qh5EKiGs4HKKRLBuaVVQYcEW9LA6dXY=@vger.kernel.org
X-Gm-Message-State: AB4q+uF2x6gyjp8bGO2V6fxTnNPcHRRVtySQ9tGn/BN5oq9Z3VOBPUK6
	OZMmeY5xw7xdbC5r0k1FWkiRWYMjE19XlxEP2hefULr3r+UXl5HYeDV5mdihS0zrhG8EkW3eIZG
	c5B7VqgIXpu4J+OVlwswpJ57ttIcMedgfFq0XKeRIucpzM7qoPk4=
X-Gm-Gg: AZFdTZdcHNgV/KudOyw4SDMH7y6bT8HEv/9ePr/+feoiIcNsO6U/0EZe3fCOwVxF84t
	BOO+/0TfiU0Ch3fZ/w8Ah+sDmsX/+yvSvyn96js/fmMN+Kjuk1SXP++JHG/5qFWfO/t+LbEUXws
	AiQPN6Ag7K7PUyfEvWzGDrBHtMTZwcc+/0ptYM/9JJDH74aopO0FT/1rrcy1BrB2gOrJbxlE38m
	FSzoEkwlvsG0KjZ8XqCwcrL8wwvXSt4r59jEBpvHLH+fVg6VV5TSPCtFvua39wKhfhewOUVkxzl
	kF6y8RHzRNiHSYv17M5LP7+ULklw6sYJIi7VqllZq7NapX6q9bUmf5vHiiELG+u8LpblC5Cbpsf
	ZwdLwDyuXEW5QC2jsl7l5bUrYXO5RHGeC9lpIKRaF3OrqY0b1fpmvjZobagf/4IoWtlttavbq3Z
	mnKgd/JQvs61Um0JcJ2AgiKiFZ7uYvQ23WIn/w+Hg8AvwGK1m1V4jfn2d5E9DpTkdNmZyI2JkX1
	JZyyJoGBWPtqyHAOylqa4QsfwV8uMjcBkSVZatN9HiFeXRfg0hGFivBKP8v1sb2NmU44o0dHje5
	/IH9+yy2NLclp6UpNRov8WirUCI/H6gXom5UK73CaXKMG6XZ1SJUTw7dlC+IlJMQnUo0G8NpgQ=
	=
X-Received: by 2002:a05:6000:1acb:b0:4b7:6dcb:e92f with SMTP id ffacd0b85a97d-4e55ad99808mr10553717f8f.21.1797256713955;
        Mon, 14 Dec 2026 05:58:33 -0800 (PST)
Received: from inifinity.homelan.mandelbit.com ([2001:67c:2fbc:1:4624:8675:7d6b:bd66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c2091f7sm10022283f8f.18.2026.12.14.05.58.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 05:58:33 -0800 (PST)
From: Antonio Quartulli <antonio@openvpn.net>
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
Date: Mon, 14 Dec 2026 14:58:26 +0100
Message-ID: <20261214135827.1480856-4-antonio@openvpn.net>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214135827.1480856-1-antonio@openvpn.net>
References: <20261214135827.1480856-1-antonio@openvpn.net>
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

