Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796356853;
	b=1cCRvgpLkkvEc1SVQ8Yfa1iKAh0WTc1MM1XRQedVpeQA6TLciuYM0ZfHmmW99kG30uRB
	 QyoJUpEzdequbI2tiSsjMHZBfY13kT3lklOGtNXd0weKbRq8HXxUNbo8Jt2dwNCGvMA1g
	 4Uzio54axA4TLcWA45ufS9S9dM1p0wAnGaE0/T+EgYkNlcp/HYetmniD4GEUGBUmKtrMS
	 j20UyUfNYVz7tIGBYGI5asT0zv247AZ8vb8xl7G4y8pDvrwpQ+WkMDjBRCCTEbNIdlYVw
	 X70OGptMzpjJDxyec+rAoVe1o+SBTnJGIGQDfyR5CgTySG8GGMTmgu8yPg6tZjhbmUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796356853;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=rI+jRnJ1i3i0YjyQj3CWl4Q7oHvPRfWXIgk94ajNq5M=;
	b=eo+ymia1WTUJA16BhtsuPFrJJvd+gc7lqDYDcKZ74879l+aLZNmL0tPSN24PTZKKKIl8
	 Slb6ir/BVJJvjQG9U9fI/1ro1fZRJA7aaFo8v+l71i5jnuU5bsL86XkQk0aCrX1ihsqVP
	 RKZPESKseTjVB5bI8JDQFJwWXcdEISrx8cesTHQ4n/tt5QPd+WJpuqJUDvBbUbvladzBW
	 OGcOKLooiE7KkmT/Q0m2W52b/QPLspC1XAc+y32xTHzjr5nH0d3DrASAEPGOs0MbyPFwz
	 8e+/rnr754/yAlB6g/ZGrIWTHw5d92BC07CWYCVi5VMoXRB1yzL1nRSVVEbm+05rFXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FS0dzzL4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29F12606A322
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 04:00:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FS0dzzL4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 550C91F000C2;
	Fri,  4 Dec 2026 04:00:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796356853;
	bh=rI+jRnJ1i3i0YjyQj3CWl4Q7oHvPRfWXIgk94ajNq5M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FS0dzzL4dWHaAwqx/KuY3GH658AEaY2D6aPheFHmPZQHKhZwVgZaGnT7clKrEs0t9
	 rXYaIEPB4xusZoj3J+G1piGc9LosHd7fzYRNoCavHdJmBCx/V5o9CVW9gKM1n7mkDR
	 gMuU/eAIUzjAIo5X2aIX4QU/Lm5EqKycY/7S7UX/r/G+7h2P8D/iGOH6waHCx02LNd
	 mCxylt6USWrDc5MV7gabM4K7qsZSg7OOQLNjzIsvpDPNP7m9n+3FhShPLE63GlCmcP
	 Lq/GxBsw/ul4LXCPKfZMu26ILyhvyeA2TwpbY87gE5SOfLlX5T+1FgTxbxcZFa/0xw
	 1ovICQK2xbiCA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Axel Mierczuk <axel.mierczuk@1password.com>,
	Julian Anastasov <ja@ssi.bg>,
	Pablo Neira Ayuso <pablo@netfilter.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y] ipvs: skip cport 0 connections in ip_vs_conn_out_get()
Date: Thu,  3 Dec 2026 23:00:51 -0500
Message-ID: <20261204040025.2535442-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120223-wimp-gazing-e0a5@gregkh>
References: <2026120223-wimp-gazing-e0a5@gregkh>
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

From: Axel Mierczuk <axel.mierczuk@1password.com>

[ Upstream commit 5c8d6e2596e0935e2ace0b94e86ffb99e8434cd9 ]

ip_vs_conn_out_get() does not filter templates. A template with
cport 0 is matched by a packet sent to client port 0 that traverses
the out hook, and handle_response() then runs ip_vs_set_state() and
the timeout update on a connection that must never see packets. A
backup server receives such templates over the unauthenticated sync
protocol. An ordinary connection scheduled for a client that uses
source port 0 has cport 0 as well and is matched the same way.

Apply the rule used by __ip_vs_conn_in_get(): a lookup for client
port 0 matches only connections flagged IP_VS_CONN_F_NO_CPORT, which
still wait for their cport, and a lookup for a nonzero client port
matches only connections without this flag. Test p->vport, which was
already compared with cp->cport, instead of reading cp->cport again.

ip_vs_ftp_out() relies on the first case: it looks up the data
connection with client port 0 to find the IP_VS_CONN_F_NO_CPORT entry
created for an earlier PASV or EPSV reply. That lookup keeps working.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Suggested-by: Julian Anastasov <ja@ssi.bg>
Signed-off-by: Axel Mierczuk <axel.mierczuk@1password.com>
Signed-off-by: Pablo Neira Ayuso <pablo@netfilter.org>
[ sashal: adapted the new check to the older loop structure, with different surrounding context lines and indentation in ip_vs_conn_out_get(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/netfilter/ipvs/ip_vs_conn.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/net/netfilter/ipvs/ip_vs_conn.c b/net/netfilter/ipvs/ip_vs_conn.c
index 1208153ad6dd3..31651dbb0a05b 100644
--- a/net/netfilter/ipvs/ip_vs_conn.c
+++ b/net/netfilter/ipvs/ip_vs_conn.c
@@ -427,6 +427,8 @@ struct ip_vs_conn *ip_vs_conn_out_get(const struct ip_vs_conn_param *p)
 		if (p->cport == sport && cp->af == p->af &&
 		    ip_vs_addr_equal(p->af, p->vaddr, &cp->caddr) &&
 		    ip_vs_addr_equal(p->af, p->caddr, saddr) &&
+		    (!p->vport ^
+		     (!(cp->flags & IP_VS_CONN_F_NO_CPORT))) &&
 		    p->protocol == cp->protocol &&
 		    cp->ipvs == p->ipvs) {
 			if (!__ip_vs_conn_get(cp))
-- 
2.53.0

