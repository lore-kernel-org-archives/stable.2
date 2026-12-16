Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797442599;
	b=LXue6xCT5Uv0mh55vAdto8VBdhne1BYyPd+mCDMh3SjTVBvtA7cvZflFxnVpp29vN00K
	 qhwmeOxGVWM5ndZSVNnVyjBxdTrEC2m+e3j1Z5eh9ilg+ceTOG6mZnU3H9sEwfpCdMokq
	 m+hMQp6j7vPQfW9tRLPx8qOYl2u3M2eDtd/fGQkotsg/PrGfZpj/DJWP3sQ8vCW9hdVin
	 0nMACOOwcfavoh8p4lTV3i2PmdeT9QGX2OzBNGH1iDfarOlXJBuVnl9V1HeohbVwGEFgd
	 i7q9FxIzMBXmK7rzVXRBwmvL6FKkmgo58EcpZVuJ4z9cMRFKUJa5tkXgizqm0Mhuvww==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442599;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=7XsI4aYQP3JjgUwS2YQlHN6udSTu7jMo6Mnic8d2E5o=;
	b=JXfWhCxaGp0kzF8cCIVBAclavhKrXMtkhqGv4hmKSIefA7SSOJ5sP2gZ5zA6UB2QpwAl
	 DY1kpKc+1rew9s8Z/b2mFIdvgx507+OKerZ5yBiPLER7zz6E/xTu7SBiE+qnvgRTz7TRD
	 srN+BBcEisMcLLMVPPo3sZAVKoiyg77F1oWq7aTUe7FgkIf7GtZmmMtubbs/VHGBU83w5
	 XlT/ZlltxWgELKdWLOs+dwoHQw2dpsIbY6mvDg3yswd6/6erd/Mvm+vyrv9yMbkdT+N4s
	 k65+cjnixuZmZ6RJrEUj0DHFcb2H4YuBlYj8+bq52D6Yfv3KbwqVsem7HrwT8yPN/IQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oj6bG3BF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 100FD606A32E;
	Wed, 16 Dec 2026 17:36:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oj6bG3BF
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797442598;
	b=Og27M8I8lFeGKMSz9I+WDu4P+kRaN6NC1dRNKjxxv8/f+7YTzHWrvDfLtrF99Vk78MxO
	 uHeq7uObwmFw+a624XDXxrVGtd0MWzvd43mMStuHoiEjhzU1OVMPWQvBgnGDdWNK1J4e7
	 SEMNxCE+f4mqFQOzqHFEUlnHuzCITjcVBSYvSuQ4MNNKQ28cikMQjEYYQAtpxMwUd9cFq
	 8CynQ3EnOtbX3EE75lbF22rvFGwKsmmQKehUAsbpGv9g4dNS+k5LIfbhrMUKmWyOUqPV8
	 9uOH7tBqXfjtWN2lUD3pr8PIiXZsdyEshQaud8jsgHP3p1VBSFSALLDpp4pf2P33Gxg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797442598;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=7XsI4aYQP3JjgUwS2YQlHN6udSTu7jMo6Mnic8d2E5o=;
	b=3Xn1f0coEXWtBslUXFOsqnmuucR6ERvy0/gsaE9FCXLYOLUpn7B78VvFND5IZI5RcZTT
	 DELkAUphI0N3TqYalo9ZRElooy8iHDftYwI4Hzk+j7JXEGPVgspCzZs9lHSXjdCzlv7tp
	 yodUWwJamdhpWvuqZRI5SxrXGpvDf5MALVUst0VsVpjb+2rOWXh7NZOcK7kMBLRMmt4vW
	 Jhe+2XFAKJNk1t0Fx04UqcwQSI06QHdVOsfF4FzBaRTSoMtFkamoBRwjcLfmFJuWOtBGQ
	 UXHCv4U/iKhcXV6FBsDhN5A09OTBEBKef7dQRtszoR0T+2mstRj2oOFtlpBNQO4sqSA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 46DED1F00936;
	Wed, 16 Dec 2026 17:36:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797442598;
	bh=7XsI4aYQP3JjgUwS2YQlHN6udSTu7jMo6Mnic8d2E5o=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=oj6bG3BF7lJpKAqkZVaBpj4+Kmp6y8OquHpBJlj1JTnRxRkIJjBOBStxkyhMFeDZA
	 P01JBCSLUGhqcRDOiNefTynct9il8StdKUwj3H/KQL/qZO3hirwesjw2nQ4kaXN5xl
	 ghxa4rAGrv2ctnWnI4/BTVweeQC8gFPrBXJ/EIfkRtN4A56/ra/Mx4RxY1MkbEFv5R
	 Y7PgX3bg9QZxR35N6dWdeYM+5qMI6nbHz6dWKPVdJN1KHRr65KYEsZBPCZI6ZtZZua
	 5uP7mceTqoXeeH6h7hHPLSCC0vpnEcAft4o+JuoukVNoJB/IGiI/gsc6YuzyljLGA+
	 83Jf+mYZ68EKQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C6B3B5482D;
	Wed, 16 Dec 2026 17:36:37 +0000 (UTC)
From: MiaoMing Chen via B4 Relay <devnull+miaomingc.proton.me@kernel.org>
Date: Thu, 17 Dec 2026 01:36:34 +0800
Subject: [PATCH net 1/2] ipv6: match only unicast routes in
 addrconf_get_prefix_route()
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261217-fix-ipv6-prefix-route-type-v1-1-069e2edcc502@proton.me>
References: <20261217-fix-ipv6-prefix-route-type-v1-0-069e2edcc502@proton.me>
In-Reply-To: <20261217-fix-ipv6-prefix-route-type-v1-0-069e2edcc502@proton.me>
To: David Ahern <dsahern@kernel.org>, Ido Schimmel <idosch@nvidia.com>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
 Shuah Khan <shuah@kernel.org>
Cc: David Ahern <dsahern@gmail.com>, netdev@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, MiaoMing Chen <miaomingc@proton.me>, 
 stable@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2147;
 i=miaomingc@proton.me; h=from:subject:message-id;
 bh=K8b1pMgRugyNJm3tHwnHINCRWyRlCdDTU3bxEIGKwTM=;
 b=owGbwMvMwCV2o5rjz5/PbDsYT6slMWQrnVGeOOdZyMrsowva2yTPeE9xuzJNWcRsjVfyhN3FX
 zYtP796QcdEFgYxLgZLMUWW58/Wtqd1ZW+L2e1SBjOHlQlkiLRIAwMQsDDw5SbmlRrpGOmZahvq
 GQIZOkYMXJwCMNXyzYwMcxadSvXWkedwnsvrHXnGepPwocMCVvbaXL+O/36x91n4Wob/EeI6J/p
 TCnkuT58s3FMSyKyqtU7MMZ5fUJW5SOlH6xpGAA==
X-Developer-Key: i=miaomingc@proton.me; a=openpgp;
 fpr=1FED23DDE64C59FA8A4433877AECF455131801AB
X-Endpoint-Received: by B4 Relay for miaomingc@proton.me/default with
 auth_id=1901
X-Original-From: MiaoMing Chen <miaomingc@proton.me>
Reply-To: miaomingc@proton.me
Content-Transfer-Encoding: 7bit

From: MiaoMing Chen <miaomingc@proton.me>

Investigating Magic DNS timeouts in Rayfish revealed that assigning
the same IPv6 /128 to a TUN device twice removed its local route.
The address stays configured but incoming packets no longer get
delivered locally.

On a kernel with CONFIG_IPV6_MULTIPLE_TABLES disabled, reproduce
this in a fresh network namespace with:

  ip link set lo up
  ip link add d0 type dummy
  ip link set d0 up
  ip -6 addr replace 2001:db8::1/128 dev d0 nodad
  ip -6 addr replace 2001:db8::1/128 dev d0 nodad
  ip -6 route get 2001:db8::1 from 2001:db8::2 iif d0

The lookup selects d0. The local and prefix routes share a table
and, since the commit below, a device. The local route comes first
with metric zero. modify_prefix_route() mistakes it for the prefix
route and deletes it when comparing it with the default metric of
256. A VRF puts both routes in the same table too.

The same lookup can delete a subnet-router anycast route when
removing a peer. Skip non-unicast entries so the search can reach
the route type installed by addrconf_prefix_route().

Reproduced in QEMU/KVM on unmodified kernels without fault injection.
With the fix, the lookup returns a local route. The new fib_tests.sh
prefix route test and the address metric test passed with single and
multiple tables, including the VRF cases in the new test. Codex
assisted with analysis, implementation and testing.

Fixes: 4832c30d5458 ("net: ipv6: put host and anycast routes on device with address")
Link: https://github.com/rayfish/rayfish/pull/309
Cc: stable@vger.kernel.org
Signed-off-by: MiaoMing Chen <miaomingc@proton.me>
---
 net/ipv6/addrconf.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/net/ipv6/addrconf.c b/net/ipv6/addrconf.c
index 656bf1ea26da..84108d48537c 100644
--- a/net/ipv6/addrconf.c
+++ b/net/ipv6/addrconf.c
@@ -2546,6 +2546,9 @@ static struct fib6_info *addrconf_get_prefix_route(const struct in6_addr *pfx,
 		goto out;
 
 	for_each_fib6_node_rt_rcu(fn) {
+		if (rt->fib6_type != RTN_UNICAST)
+			continue;
+
 		/* prefix routes only use builtin fib6_nh */
 		if (rt->nh)
 			continue;

-- 
2.56.1


