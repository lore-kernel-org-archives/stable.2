Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797938379;
	b=H5S7RBBy4t9IG5a2+NS9wlrp+Vks6MoTaASVq7i4fxrJ9oNVFgkJ2Z8Am4gREasgbsjg
	 8mf11OwDcJL344DJ9wzArlIdH+nbFeu8c59rNPh6LioC9uJJ6oJroKK+L46u5RkeBMKUR
	 49aBQQGpQKdWatA0IKHMlGMt/fauQsdWZmJe9Vs2vL6Wkd7dVkXr+sn4ndjc7lBLhe+Nv
	 jHLzYls6dpqEt4va1yUwQQVirFqJpBzEqq6th4rQPtj23u+4EDA/2oMt6QrXcu8LEyfss
	 6DakkxoXEM/sBtc4dgsID1++kBIntCgvJsEziaGj+ArisOAJ6z5rzbSJtj+1r3Y+YwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797938379;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:Content-Language:From:To:Cc:References:Autocrypt:Organization:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=cVJ6IXcNkC57/dC+i9+8eCiGzJoYmRyx5gydva3gRqs=;
	b=Hnb4NMftMVUBHh+Az91je1tq7qKg++LGTc78AsDPAcAJxGj4T1IfMF38lAhhCuF/VGPa
	 2tbHaMBElcCd2R/O/u2uElNQ68kJvR1NiQEQ8WTDmy4kS0NqWB2n0urLMNl92coJyPIFN
	 40a4dvT6n8jlPJNFvVI9g+Tnm2YiLB6yOaKHEABhVTS/jOpXMwI0nlo8cdsNlGRQtwt1+
	 uH0HhNoR9nAfBW+Tw2LEx22P2zG+6ZLgp093/EAoSFot9YFrMIeroKblt6j5GWk7eXAQF
	 CHoqJs80AiO2KojdT7x/vPYXfJulQGf2OGFC50lOP6hjstO74ekpSS5u5fM721mQobQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fPR0sO3o;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DA65606A31A
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 11:19:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fPR0sO3o
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 34CD71F000D9;
	Tue, 22 Dec 2026 11:19:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797938379;
	bh=cVJ6IXcNkC57/dC+i9+8eCiGzJoYmRyx5gydva3gRqs=;
	h=Date:Subject:From:To:Cc:References:In-Reply-To;
	b=fPR0sO3ogQ4R3OBSyFeAL5LATMXeWbXIfInsIgRlZuF47tKjcxEGYJssGj6GQmHBX
	 WQJ8o2ZWjURRFvmqqUPh5X0Y+FMUrKA6NzQDADyPqHOtp9O6LsAgEc00ri6TfOIAW9
	 W5iIiX4/vl0/rtRaCDhlStewCwTq9gJhTJFN5jd/mDdZNcLNxj3lMWYM2h9teMMC4A
	 VL4HQCDricx3l+IH75gaqh21gYMi3phVioYbRAOAfEA+tYuhF495QQV24Qdebx7Q6h
	 Ti6Y/CL/aUDndSrZSj0qXNHK0T7lExSdqkZfjy7thjybpLJLoliHA3oaTJEtyKqTbY
	 60l5emSFHe7UA==
Message-ID: <73dba47b-7cab-4a91-9d93-673b7a4dabe5@kernel.org>
Date: Tue, 22 Dec 2026 12:19:35 +0100
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird Beta
Subject: Re: 6.6.167-rc1 / 6.1.197-rc1: UAF in inet_put_port() due to "tcp:
 Link bhash2 to bhash."
Content-Language: fr
From: Matthieu Baerts <matttbe@kernel.org>
To: Sasha Levin <sashal@kernel.org>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, stable@vger.kernel.org,
 Kuniyuki Iwashima <kuniyu@google.com>
References: <d4fc8332-58f2-4c9f-96a7-d7a22ccfd7a8@kernel.org>
Autocrypt: addr=matttbe@kernel.org; keydata=
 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
 lzVbFe7fduHbABmYz9cefQpO7wDE/Q==
Organization: NGI0 Core
In-Reply-To: <d4fc8332-58f2-4c9f-96a7-d7a22ccfd7a8@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 22/12/2026 12:05, Matthieu Baerts wrote:
> With it, each bhash2 bucket is linked to its bhash one, but the bhash
> bucket is still freed first, e.g. in __inet_put_port(): unlinking the
> bhash2 bucket then writes to the freed memory. Upstream, the order was
> changed later in the same series, by a patch which is not in the queues:
> 
>   8002d44fe84d ("tcp: Check hlist_empty(&tb->bhash2) instead of hlist_empty(&tb->owners).")
> 
> With this patch on top of 6.6.167-rc1, the issue is gone. But it would
> also need its own fix, to be adapted as it was done for 6.12:
> 
>   947ccedf683e ("tcp: Fix fastreuse cache initialization on first bind")
> 
> So could you please either backport the two patches above, or drop these
> patches from **both** 6.6 and 6.1?
> 
>   tcp-rearrange-tests-in-inet_bind2_bucket_-addr_match.patch
>   tcp-save-v4-address-as-v4-mapped-v6-in-inet_bind2_bu.patch
>   tcp-save-address-type-in-inet_bind2_bucket.patch
>   tcp-rename-tb-in-inet_bind2_bucket_-init-create.patch
>   tcp-link-bhash2-to-bhash.patch
>   tcp-use-icsk_bind_hash-l3mdev-in-__inet_bhash2_updat.patch

Note that the last one is the actual fix. It looks like it doesn't need
the other ones, only a small adaptation: passing the "l3mdev" from the
"bhash" bucket when creating the "bhash2" one. I just quickly validated
this version on 6.6 with the same test, so by applying c104c8e6afc3
("tcp: Use icsk_bind_hash->l3mdev in __inet_bhash2_update_saddr() and
__inet_inherit_port().") (no conflicts) and adding the following on top:

================================== 8< ==================================
diff --git a/net/ipv4/inet_hashtables.c b/net/ipv4/inet_hashtables.c
index 1b111f05be00..68f5d27cf3ab 100644
--- a/net/ipv4/inet_hashtables.c
+++ b/net/ipv4/inet_hashtables.c
@@ -274,7 +274,7 @@ int __inet_inherit_port(const struct sock *sk, struct sock *child)
 		if (!tb2) {
 			tb2 = inet_bind2_bucket_create(table->bind2_bucket_cachep,
 						       net, head2, port,
-						       l3mdev, child);
+						       tb->l3mdev, child);
 			if (!tb2)
 				goto error;
 		}
@@ -912,7 +912,7 @@ static int __inet_bhash2_update_saddr(struct sock *sk, void *saddr, int family,
 	struct inet_bind2_bucket *tb2, *new_tb2;
 	int port = inet_sk(sk)->inet_num;
 	struct net *net = sock_net(sk);
-	int bhash;
+	int bhash, l3mdev;
 
 	if (!inet_csk(sk)->icsk_bind2_hash) {
 		/* Not bind()ed before. */
@@ -943,6 +943,7 @@ static int __inet_bhash2_update_saddr(struct sock *sk, void *saddr, int family,
 		return -ENOMEM;
 	}
 
+	l3mdev = inet_csk(sk)->icsk_bind_hash->l3mdev;
 	bhash = inet_bhashfn(net, port, hinfo->bhash_size);
 	head = &hinfo->bhash[bhash];
 	head2 = inet_bhashfn_portaddr(hinfo, sk, net, port);
================================== 8< ==================================

Maybe a better alternative than dropping all these patches.

I can send a patch including both the cherry-pick and the adaptation if
preferred.

Cheers,
Matt
-- 
Sponsored by the NGI0 Core fund.

