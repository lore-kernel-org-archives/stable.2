Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796641223;
	b=tdEFbEhN2ejzj9CWrRxG2ejHb7xrgRbTcsGSqlh8laahKEetUHJSMPpuQGmQcjRrxfsv
	 0V0A1O7dyA253K2+DYcN/o9Hfrl+AIRO1zPShK2pMeQ1cz0DNXgEJPmJqPhCxNrsqpE5E
	 77C/08A8HL6FvIR+Ls2q9EuMQrmL0s7OmiYZLLOrlVUbeIE1ECNEUxksIbCxGzNw3T6P8
	 DFq1K6GPBrJZeMyNBdk8c30cDsGcFoDN4XU1+KhTocVK7PWdW6I7sfzuaMoRWC7rWqsIr
	 xu2cXH+q/YO+tzuC5BWJwXlV+nTST7nLo+o1FuuqcKEoV3685ERKwz6VL3Nw9ymQ85Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796641223;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-TUID;
	bh=RAK7VulKFO22UG+wL0IRWRjhL7+oIk5HSCyNC8CRFwc=;
	b=HGtZRRWKIAd7Wz8WSZGu8874PuD6dgYj/+qzVwfPHJfok0QBCRKpmBxLM668dTxRbRe/
	 mjnpjlfPF2jTABXZ6zSM6Rk3h/FSWtAhwZ83Iy6yshWkgMhpix0EM1WLnF8DfDWe74z8Y
	 H3G41eMzVf4uD8DJzWUTJwL45VxQ2LacPjxqf5mmEDllhZXga0MS+yyNkz7AFlqXz8yws
	 zKuwIzCy27lvF/0aE7NN8F70Rx1fvWmvyi7TO8+X3CpdgJyPcpOjXh6Ue31iJouOUo4d3
	 9i1hM4FCA0SHfbK9t9z/UXPd0OIh5IrklKcVPyaQwGliStJn5QWLyext8TK7C4rRCDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nA+C8ckA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99072606A31D;
	Mon,  7 Dec 2026 11:00:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nA+C8ckA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C47C91F00A07;
	Mon,  7 Dec 2026 11:00:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796641223;
	bh=RAK7VulKFO22UG+wL0IRWRjhL7+oIk5HSCyNC8CRFwc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=nA+C8ckA7dA4jV6avY1Z2pLbK1eeB8KPSDpRhvjV1GQrraZ5e5bbkiCw7praxV2Fp
	 8q8RNMV8Qj00+2jcrjLfZPOMUKCiQVlqM7vp7S4p5u2QLg69C0F4Y8icCoblChE51K
	 vDRAKYgdswFfdGgLaWKKowtH7pFzdF3vGkAeZ0Hk9fxMvX3vDmXHWvJ0dbN1wwkOLa
	 M8g2gVCGz3kVwhwbbYMs6caRMGWgVDabaFa6KjbCv7q2rJ2Sx5y/y8gPouPjS50d75
	 BUQCVRmcdKeWPADi+U2DWZhnZ19qYNSjHfyyu0M2RsNkqA/9poDAhTL4qJsMAvxEBK
	 J0zrW3onUR9zA==
Date: Mon, 7 Dec 2026 11:00:18 +0000
From: Lee Jones <lee@kernel.org>
To: "Cen Zhang (Microsoft)" <blbllhy@gmail.com>, stable@vger.kernel.org
Cc: Steffen Klassert <steffen.klassert@secunet.com>,
	herbert@gondor.apana.org.au, davem@davemloft.net, kuba@kernel.org,
	pabeni@redhat.com, horms@kernel.org, netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org, AutonomousCodeSecurity@microsoft.com,
	xmei5@asu.edu, tgopinath@linux.microsoft.com, kys@microsoft.com
Subject: Re: [PATCH net v2] xfrm: hold net_device reference under RCU in
 bundle creation
Message-ID: <179663946893.2392571.8765522607725400292@kernel.org>
References: <20260826201745.43267-1-blbllhy@gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20260826201745.43267-1-blbllhy@gmail.com>
X-TUID: CdqovQixRG7S

On Wed, 26 Aug 2026, Cen Zhang (Microsoft) wrote:

> xfrm_bundle_create() and xfrm_create_dummy_bundle() read dst->dev into
> a local pointer without taking a device reference, then pass it to
> xfrm_fill_dst(). A concurrent RTM_DELLINK replaces dst->dev via
> dst_dev_put() and frees the old net_device, causing a use-after-free
> when xfrm6_fill_dst() later dereferences the stale dev pointer.
>
>   BUG: KASAN: slab-use-after-free in xfrm6_fill_dst+0x82c/0x860
>   (net/ipv6/xfrm6_policy.c:86 netdev_hold())
>   Read of size 8 at addr ffff8880142fe588 by task exploit/153
>   Call Trace:
>    xfrm6_fill_dst+0x82c/0x860
>    xfrm_resolve_and_create_bundle+0x21d4/0x2bd0
>    xfrm_lookup_with_ifid+0x485/0x1640
>    ip6_dst_lookup_flow+0x19b/0x1e0
>    udpv6_sendmsg+0x1443/0x2dd0
>
> Fix this by reading dst->dev via dst_dev_rcu() and keeping the RCU
> read-side critical section active until xfrm_fill_dst() has taken the
> required device references.
>
> Fixes: 25ee3286dcbc ("[IPSEC]: Merge common code into xfrm_bundle_create")
> Fixes: a0073fe18e71 ("xfrm: Add a state resolution packet queue")

Dear Stable,

Please could you apply upstream commit:

  9fa903b24b1f ("xfrm: hold net_device reference under RCU in bundle creation")

to linux-5.10.y through linux-6.12.y?

This fix (CVE-2026-98364) was picked up for v6.18 (90c4ab670895), but
was missed for the older LTS trees even though both Fixes commits
pre-date v5.10 and the patch applies cleanly to all of them.

Thanks.

-- 
Lee Jones
