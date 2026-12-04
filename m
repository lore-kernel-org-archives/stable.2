Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796356467;
	b=l2+bjaFYUENSIESjxeK1zA+wGzTDrIw8Omq7ceeLVQFEZTWfRAPSeO91evWVjcwQRsbc
	 iH3P+BWcaC6xpgxAooznOBYO8R+6bKmVe1RZbrj0EV/JVjiuQtB42acwupScmAUAc+JyD
	 aZxtqzkgcB6ttrt1YGhHeiwEKHp9MUjIoH5+lZgMhdt/Mms5k8HGVIidK5YOPGGJPOJ70
	 p5aewrTVzRD0h12bVByLW+O5MELYeZHridfHjVODUc8Y69wZDGS+WwycYLL6rAAjcAVNq
	 Vb62sCAbDi8e6XUZ80Lo14evfDE3Z60m/245c2ftztopj0or42NgJDbUjitg6QA065w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796356467;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=5Exbr/Z/1ke4C4oYhjxH23l2Nk3useYkxTz0PP6BetA=;
	b=cogxS4bmhRlgMAmR+J3IHuOcG43PtRExi1Iz3fgwpW4PtTr1G8yxBPE6YeKbpBkNFR5L
	 glbk0JpOVJABJ+B+NRT28OZT50OiUkawOelm+pUFL12ByferUoMzBGbHDPeglSWF1u3as
	 4yzftXnDrhBRqgW3rUVE8ZgrmX9fCZ9H7yRAz3n99dX07znXoJMKDiClEH6uvNivwwoPX
	 lpu1VYJ6umRrRQEAIfKSraFKN1nDXnd9gr9twv/lE6LPSl4PdIsHnko6Apaiv3Nrg4uH5
	 xt+LcbpLA0XqwpVbNYZJZNf08cmlfIX7Sv2z1Fw0/+6SUz0e+vVw0t/MxOJ/EdoF7IQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WfFTW7E5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D238606A322
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 03:54:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WfFTW7E5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7FB4A1F000CE;
	Fri,  4 Dec 2026 03:54:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796356467;
	bh=5Exbr/Z/1ke4C4oYhjxH23l2Nk3useYkxTz0PP6BetA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WfFTW7E5SysnDsgpytOdrUThBNiGSUjbIQ7SAlREa0UTVgVSUmYLg7OFSnZ29D7W5
	 PC8DXy4qhV3K7zeH+yM0QKq1QqnI/y/C5VA+qzVdInpdR2RXw1zEaz+yDpjQsXgYvR
	 R1icPN7FYZNHMC7PKcb6XN+rmZ7OyFJFK6jeNKiA7H4XTp3GjwfgTOX48fqHCwwVVY
	 cCnr+hXE/d7uSD9fSzWT9A/E4y4GZiU/V8mK6c/gObe221fJEEFT+fasbSbwlcxKkw
	 bCzgPPvh3YISmJQzL1WlcryEK2iF25aajC4dkHJvR3jloM7htaWTI9YoH4+smcAQfw
	 yHHmGSZ99WJrQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Axel Mierczuk <axel.mierczuk@1password.com>,
	Julian Anastasov <ja@ssi.bg>,
	Pablo Neira Ayuso <pablo@netfilter.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y] ipvs: skip cport 0 connections in ip_vs_conn_out_get()
Date: Thu,  3 Dec 2026 22:54:25 -0500
Message-ID: <20261204035353.2526247-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120223-driveway-passerby-3837@gregkh>
References: <2026120223-driveway-passerby-3837@gregkh>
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
[ sashal: adjusted context to the older ip_vs_conn_out_get() loop structure, which lacks the cp->ipvs check and uses different nesting, while keeping the same added vport/NO_CPORT condition. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/netfilter/ipvs/ip_vs_conn.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/net/netfilter/ipvs/ip_vs_conn.c b/net/netfilter/ipvs/ip_vs_conn.c
index aa057130653ab..a07b83eece131 100644
--- a/net/netfilter/ipvs/ip_vs_conn.c
+++ b/net/netfilter/ipvs/ip_vs_conn.c
@@ -426,6 +426,8 @@ struct ip_vs_conn *ip_vs_conn_out_get(const struct ip_vs_conn_param *p)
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

