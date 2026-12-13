Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=51.159.188.251
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797196138;
	b=Bc+rm7PjvR8GUSwjFrIfnPSAaKnMLPG1H56cc5UEgBBrQrSSHuBvGwlb47oNFBSoKp0D
	 kT6TCxyNnztrhh+a3JSwV5INr4eO2klrHvHFl29IfDbgTJZnu1qxargWRuvhBM949oXJG
	 25trjuC0aRgcCWo2uuLjylR+Afd9PK+Y6bN2FftFlRM0fiOl17LPHtdbVBOOK9t+3xGD5
	 ChytPV1/1LJKrKQB0rjCExa4wnasJQQP5e7WM7mxojxkvsDJJw6OLLOseUkXjQS/64TFT
	 g602vDvi95ShxHOh7zzIItPN+Xm37v9jbsCFWmxL925O6UlE1Jcifeevt+jg7r4Fi7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797196138;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-Get-Message-Sender-Via:
	 X-Authenticated-Sender:X-Source:X-Source-Args:X-Source-Dir;
	bh=+MpEUJKaTz+4t+xGPKmQg4bqpPLdYZqgyKhpShb/tbI=;
	b=SrFgctvi+iRyC5YAHoZ2oaBvrEp+UcjjrGj401m8dBqlqHR2SORwXdouSonXBAV0bAPg
	 nRXT6avWJczZn218rEJUKHgInM1rdkmh0pZFnpJwLvSf6eUp9lFvxg14NOA6fmcciLHfR
	 dcCwkv1JvF7tn+CZEd3CKRr9HUyEPmSoJP8mV61a8UFgP3ZhPByGN4wnKq3/9cIdormL2
	 Vo+bj0elcpGGTNT7b9EUnJY2s6toCzG1Xe1BtaSGGS56yQ7imKz73M39aBvYBPg1DUlsI
	 DA8SGucWG97922FSJd3lbJwb/xLH+cvPNVN+HLAi4H2x2HnhD15IfEfEhYalmTmaD+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.cyber.gouv.fr;
	spf=pass smtp.mailfrom=oss.cyber.gouv.fr;
	dkim=pass header.d=oss.cyber.gouv.fr header.i=@oss.cyber.gouv.fr header.a=rsa-sha256 header.s=default header.b=hGORlDry;
	arc=none smtp.remote-ip=51.159.188.251
Received: from oss.cyber.gouv.fr (oss.cyber.gouv.fr [51.159.188.251])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31CDF606A31D;
	Sun, 13 Dec 2026 21:08:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31CDF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.cyber.gouv.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.cyber.gouv.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=oss.cyber.gouv.fr header.i=@oss.cyber.gouv.fr header.a=rsa-sha256 header.s=default header.b=hGORlDry
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=oss.cyber.gouv.fr; s=default; h=Content-Transfer-Encoding:Content-Type:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Sender:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:In-Reply-To:References;
	bh=+MpEUJKaTz+4t+xGPKmQg4bqpPLdYZqgyKhpShb/tbI=; b=hGORlDry4QGXL5t14U8QlzzSzx
	7uYl8WN6M9Zn8w0Qf3I1o2tKP0UN+nBsy4fJFXnntRVGCDxwcQthUhYB6cfez0wnDxFoLbvRNiBO3
	RfGhU6ri2+KvSMQ71kj0VnghzUzjviAPWMuGqFbbynuWpNQ5QfpJ835LIXj+2mzzpwZepIu1Qmive
	EprLJ/CX+fr5xJnt0prVCRoTm+G45opcAhHejf5k6RkaCbnVE2bzZCX/2DDn8WCqZN0InvWoYO/k5
	M5YaEhoL4+DpL+eLJYhI+Rpoh5XZjDIEkA+McMFur1W/rhnEk2JoaL8UmGdYG9NKq3R8ET641ro50
	/QgpYTDw==;
Received: from [151.115.150.205] (port=39006 helo=gepetto..)
	by pf-012.whm.fr-par.scw.cloud with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <Jeremy.Jean@oss.cyber.gouv.fr>)
	id 1xcqoQ-0000000Bs6X-46BA;
	Sun, 13 Dec 2026 22:08:55 +0100
From: =?UTF-8?q?J=C3=A9r=C3=A9my=20Jean?= <Jeremy.Jean@oss.cyber.gouv.fr>
To: Eric Dumazet <edumazet@kernel.org>,
	Neal Cardwell <ncardwell@google.com>
Cc: Kuniyuki Iwashima <kuniyu@google.com>,
	"David S. Miller" <davem@davemloft.net>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	=?UTF-8?q?J=C3=A9r=C3=A9my=20Jean?= <Jeremy.Jean@oss.cyber.gouv.fr>,
	stable@vger.kernel.org
Subject: [PATCH net] tcp: fix MD5 and AO payload hashing for frag_list skbs
Date: Sun, 13 Dec 2026 21:06:33 +0000
Message-ID: <20261213210632.140056-2-Jeremy.Jean@oss.cyber.gouv.fr>
X-Mailer: git-send-email 2.47.3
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
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - pf-012.whm.fr-par.scw.cloud
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - oss.cyber.gouv.fr
X-Get-Message-Sender-Via: pf-012.whm.fr-par.scw.cloud: authenticated_id: jeremy.jean@oss.cyber.gouv.fr
X-Authenticated-Sender: pf-012.whm.fr-par.scw.cloud: jeremy.jean@oss.cyber.gouv.fr
X-Source: 
X-Source-Args: 
X-Source-Dir: 

The TCP-MD5 and TCP-AO hash helpers are shared by IPv4 and IPv6. IPv6
reassembly advances each fragment data pointer past the Fragment
header, but does not update the child transport header. The helpers
therefore hash the Fragment header and omit bytes at the end of each
frag_list child.

The omitted payload bytes are not authenticated. An active attacker
who can observe and inject packets can therefore modify them while
reusing a valid TCP-MD5 digest or TCP-AO MAC, without knowing the
key.

When no TCP header is being skipped, start hashing at skb->data.

Fixes: d7fd1b5747ff ("tcp: tcp_md5_hash_skb_data() frag_list handling")
Fixes: 1e03d32bea8e ("net/tcp: Add TCP-AO sign to outgoing packets")
Cc: stable@vger.kernel.org
Signed-off-by: Jérémy Jean <Jeremy.Jean@oss.cyber.gouv.fr>
---
 net/ipv4/tcp.c    | 5 ++++-
 net/ipv4/tcp_ao.c | 6 ++++--
 2 files changed, 8 insertions(+), 3 deletions(-)

diff --git a/net/ipv4/tcp.c b/net/ipv4/tcp.c
index 80de376..c81939b 100644
--- a/net/ipv4/tcp.c
+++ b/net/ipv4/tcp.c
@@ -4894,13 +4894,16 @@ int tcp_getsockopt(struct sock *sk, int level, int optname, char __user *optval,
 void tcp_md5_hash_skb_data(struct md5_ctx *ctx, const struct sk_buff *skb,
 			   unsigned int header_len)
 {
+	const u8 *data = skb->data;
 	const unsigned int head_data_len = skb_headlen(skb) > header_len ?
 					   skb_headlen(skb) - header_len : 0;
 	const struct skb_shared_info *shi = skb_shinfo(skb);
 	struct sk_buff *frag_iter;
 	unsigned int i;
 
-	md5_update(ctx, (const u8 *)tcp_hdr(skb) + header_len, head_data_len);
+	if (header_len)
+		data = (const u8 *)tcp_hdr(skb) + header_len;
+	md5_update(ctx, data, head_data_len);
 
 	for (i = 0; i < shi->nr_frags; ++i) {
 		const skb_frag_t *f = &shi->frags[i];
diff --git a/net/ipv4/tcp_ao.c b/net/ipv4/tcp_ao.c
index 857b868..ca0b658 100644
--- a/net/ipv4/tcp_ao.c
+++ b/net/ipv4/tcp_ao.c
@@ -683,14 +683,16 @@ static void tcp_ao_hash_skb_data(struct tcp_ao_mac_ctx *mac_ctx,
 				 const struct sk_buff *skb,
 				 unsigned int header_len)
 {
+	const u8 *data = skb->data;
 	const unsigned int head_data_len = skb_headlen(skb) > header_len ?
 					   skb_headlen(skb) - header_len : 0;
 	const struct skb_shared_info *shi = skb_shinfo(skb);
 	struct sk_buff *frag_iter;
 	unsigned int i;
 
-	tcp_ao_mac_update(mac_ctx, (const u8 *)tcp_hdr(skb) + header_len,
-			  head_data_len);
+	if (header_len)
+		data = (const u8 *)tcp_hdr(skb) + header_len;
+	tcp_ao_mac_update(mac_ctx, data, head_data_len);
 
 	for (i = 0; i < shi->nr_frags; ++i) {
 		const skb_frag_t *f = &shi->frags[i];
-- 
2.47.3

