Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796356237;
	b=CyNicPri7xFMhmMfng7Z9UV7s1+pTM/vDvPJRjN8tLsNQOj+1Ux+M43tOJKZKihEuC14
	 zRneIlW28EgdYnUqqMvB4U1q1jPpM2N6jZfixLM/xO0NtnfmDaSvO9aXM1b3zdVTdqZ3j
	 3hjC/7LK63JJZ/pQJJrjGo39FRo+zW1p9yHQW0CmQJDA6wI3fsQ880PmF9pilR2K7kXwu
	 foSa2w4077DdMHFjLFxl/SyE5UFdVu7pathjvsIn4DsuJpfXBM08m+QLkF9J+xcRFzFm5
	 A7+xxgwJw7SJ9F2Z1thsmvX58At6XVpOgbuVr5NPGFwFfxQkPufzF7DAfMDa0ptNzAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796356237;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Ijp8+Wb3ZycTRH9+eIWg1FEJEwsXYzy/uV4+b4K7B/I=;
	b=NshbKWxL+vA6iRzRg4/eCfydu0r3hU+iZEI6VXoevQqGuxurI7g+eFGgegySWhC2gogC
	 fQwte3QEA4AU7ozOHSYuGOjDlIokFwdFml/Oe1rHI9mVZuhdLFNaOhDot0lp3MqB/wH+j
	 gO+qoIziQHcEDDv04Ht88CS3vc90Y2jWBFK3Sk0C0ywMGtdrLd6krkRgkqqv10PRJ41Zo
	 885tVtHl6a6SEw/7ExAckBAO+V9cdFHVIBTXPxa5IehOJbHouDLvgoByWFrD/XnF9yZz2
	 mxoizx1Gy16VHlDBXxg/w/sHUBdrsZM4V2gDkmm1yKnM4KIEX2rYzoJkf//QidN9rVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dBGNZAkO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA1FD606A322
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 03:50:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dBGNZAkO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B6EFB1F000C2;
	Fri,  4 Dec 2026 03:50:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796356237;
	bh=Ijp8+Wb3ZycTRH9+eIWg1FEJEwsXYzy/uV4+b4K7B/I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dBGNZAkO1QiHkn44vYzeqhTQr3dit2aqthScvnCscDwmlhiob92gXTvuMCcmO4ZJS
	 JHwKYr7307SroDAYc/dIikjWI6b3ai9VatsIHktJiXQqbHoTqhKXXN8P5fq4WnRLZs
	 NHYXxNTZ7Mf79wVQzIxQAUtLEXphuaGOtqMvefdO1o2p8xF9ICxzjJbOiN8QG2mc6/
	 e3xUU3joNxyV01zUsFtbQ5ur1vYuVJ5w/p1w9s1CEKB4KqxtveZsS0ApK5THORJMrz
	 RyAQ4v7X6xS5PB8O/ant9QCBJxs01IfGfYBkE5JI8ehQxBPp1Ne6FCDSZ8jnuP67ON
	 arRvJwTA/Y4kA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Axel Mierczuk <axel.mierczuk@1password.com>,
	Julian Anastasov <ja@ssi.bg>,
	Pablo Neira Ayuso <pablo@netfilter.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y] ipvs: skip cport 0 connections in ip_vs_conn_out_get()
Date: Thu,  3 Dec 2026 22:50:35 -0500
Message-ID: <20261204035009.2514529-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120222-onstage-thinness-4a55@gregkh>
References: <2026120222-onstage-thinness-4a55@gregkh>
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
[ sashal: Adapted the cport-0 check to the older flat loop layout in ip_vs_conn_out_get(), with context lacking the cp->ipvs == p->ipvs namespace check. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/netfilter/ipvs/ip_vs_conn.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/net/netfilter/ipvs/ip_vs_conn.c b/net/netfilter/ipvs/ip_vs_conn.c
index f88c99a1ca5b7..e509755c00f37 100644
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

