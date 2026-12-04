Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386458;
	b=tAfNh/rbHwL1FhcN/e3RfK48EAlvgdBP1nT7JR+IkQv7oj3hUP7x8FwUyJtlE786Dl1L
	 8MTBFU1dCu8tV7Hgh9psuNOlvXxxUEwobS50ZoOUkk/uc2CTRZnQwcccS6D8eVmnKB7jh
	 dqs0ktdFftiiyfOA5/k8QAkQ0FN2dJ3fR6PUFYWw7oGVZsWrbggdb3DR3SlDMohoAnBGr
	 3w6o2R/UjVeQsIWAvy7QUBxfGdA9swZBr5eWYFQob+4oQXJFlWCw3rqy9MjrfFB0kHjRE
	 TBwa8QJjm5VCI5wA4gMaBjNwlp4jIUjKdSj79ZVv9mj2oHXizY1YkdQubUOYmzqFbwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386458;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=BPC4fcOd9QSnc8TDEigVJ4DVVLHjFfvcj79O6Gf6z08=;
	b=gsUY4KB0jrDgqoWRhM4KVcxz6l8UxaMhJUJx5IA3kWld/QLwiFZd+Fk9RxXSO86G1PI6
	 wYFDLZhEyIwov32v7wuj+Jw/7Gni1WX0gk4pTRfYjY4+oeGZza9A/0mMfBaLiP3iC8YgY
	 pV7hs751blGqsw11/TDxB8ckrUrvdWj0iTjLTdpLrFqzr3/lN37M1kIHVkakoLIuMYVGD
	 Me24idjnfiAWy8O97pGOKybps3QEREXsGUbIa8UgAJWmmWKoW6DtpuNl1jCHMXs/kIjwA
	 VLCzamo69vkoyCGr0JoLV4TJFc6z0rbZJUDSjsomD/INCS6W3ySU4Vfr1P5LLfMx6lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BqtIHtiN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F45A606A334
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 12:14:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BqtIHtiN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 718CD1F00897;
	Fri,  4 Dec 2026 12:14:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796386458;
	bh=BPC4fcOd9QSnc8TDEigVJ4DVVLHjFfvcj79O6Gf6z08=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BqtIHtiN928nkqwhDfJCqjH4f/T74xTiHjECq4aY/yc5kP0aB3KUUucAbad5VwqDQ
	 7neI5ByftvkOCC8Qq/mjuPg0P/vgflmBJzaE/Z9SqBn7vKtjsag48q3WIa3UAFmZnz
	 e/COJTwCKxczo8MXiJVmEow5BuugUCcjGriqqBgX76SRGQltsQCaBPmKfqGKL6JTPC
	 A8ry04LJ3Ywtp+QsAPESv9xZqZWN6PCEu9Aqf+3y55okMm0lmIL3zSNCR9jHOg5opb
	 mx5E2qpkZsjANChGeZOUEAVvYqwjOl7mMZz1ImUQBxkMrP5nyiCEEe2Lk3JDVzqQC/
	 UNTSDk4kaz3MA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Eric Dumazet <edumazet@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>,
	Justin Iurman <justin.iurman@gmail.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y 2/2] ipv6: mcast: use skb_set_transport_header_careful() in ipv6_mc_check_exthdrs()
Date: Fri,  4 Dec 2026 07:14:15 -0500
Message-ID: <20261204121248.2994078-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204121248.2994078-1-sashal@kernel.org>
References: <2026120222-lilly-relight-c1c4@gregkh>
 <20261204121248.2994078-1-sashal@kernel.org>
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

From: Eric Dumazet <edumazet@kernel.org>

[ Upstream commit 425b1fe50b71628299d33faff28057e7fa4c60c7 ]

skb->transport_header is a 16-bit offset from skb->head, and U16_MAX is
reserved as the "not set" value. skb_set_transport_header() silently
truncates an offset that does not fit.

ipv6_mc_check_exthdrs() stores the offset returned by ipv6_skip_exthdr(),
which depends on the extension headers found in the packet. Should the
value be truncated, ipv6_mc_check_icmpv6() and ipv6_mc_check_mld_msg()
would then validate and parse the MLD message at the wrong place.

Since commit 3744b0964d52 ("ipv6: Implement limits on extension header
parsing") a single chain is bounded to IP6_MAX_EXT_HDRS_CNT headers
(24576 bytes), so this needs a large skb->data - skb->head on top of it,
for instance after several nested decapsulations, each of them possibly
pulling its own extension header chain. No reproducer was written,
this is hardening.

Use skb_set_transport_header_careful() and treat such a packet as
broken (-EINVAL).

Fixes: 9afd85c9e455 ("net: Export IGMP/MLD message validation code")
Cc: stable@vger.kernel.org
Signed-off-by: Eric Dumazet <edumazet@kernel.org>
Reviewed-by: Ido Schimmel <idosch@nvidia.com>
Link: https://patch.msgid.link/20261113124625.4010206-3-edumazet@kernel.org
Reviewed-by: Justin Iurman <justin.iurman@gmail.com>
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/ipv6/mcast_snoop.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/net/ipv6/mcast_snoop.c b/net/ipv6/mcast_snoop.c
index 04d5fcdfa6e00..7abf79815aa23 100644
--- a/net/ipv6/mcast_snoop.c
+++ b/net/ipv6/mcast_snoop.c
@@ -56,7 +56,8 @@ static int ipv6_mc_check_exthdrs(struct sk_buff *skb)
 	if (nexthdr != IPPROTO_ICMPV6)
 		return -ENOMSG;
 
-	skb_set_transport_header(skb, offset);
+	if (!skb_set_transport_header_careful(skb, offset))
+		return -EINVAL;
 
 	return 0;
 }
-- 
2.53.0

