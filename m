Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798506942;
	b=Sih+X9qN6q+TE96zjnC7IInulwWf9uXm/q5bdcF1Esypu250CeWJ9oT1BBjTlIEpvuoz
	 1Cx3ZpVWTxKibA/uWi2pr16RK6Dduyn/LkiVHylZDCL2jkp0/AU1bBM706xKm9gZraoBg
	 MZsIPYgo3PXSYt8elywHh+z0CtF2yfuKd4us4UVwRU7X4fLwjXU0aB0LEF1ROoCUSfxBt
	 95Xvz0nPgmxSjBZdgNwkeALiGfWxyFqRZGJKGl/nFIqGqxylC6BTTjiyXyep+0w+b15VY
	 JTWdt2zEZUrlhYxSveQtLcBO+MTJDG5PZrZw7QfZlmSu/p5Ohpegk1h0u4ZVA4QxylQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798506942;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=9Y+0eiwyWCCI0RMlVPfezXrGRDX3/g0malqVs7lkit0=;
	b=ubScv99HCZG7DOguwEV3M5dKLbD1tOhbhhGZf60ar97hxuTqiRlxLUDR6bV8S3HoEiBV
	 3vRsuUoja6mVlnniJ5bPsm+nLSgxfqrvJM1AASzb0jL2nw9QoqB+Ujb32w8fvdPYmSaIq
	 aWtuSr5H1mZOjDIVhffy0Lju996d2HaUrLKED/y2lwGvqovMQMZaK/8Kp1nnU2nscYJqq
	 fhyTPvcHiOiILLs8QyYGMYb+G2/I38wq2GPZ8km5GlPELo77u2vRXFlx9VVM/FQfdSPdn
	 Sdd/2mn3/LK0dWs/nT2sUbN+ePX/VjEboXKnH3e3sJSGOJqxYlzL6g1gRovBmvRa23Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BqisyN4i;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CB07606A31F;
	Tue, 29 Dec 2026 01:15:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BqisyN4i
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9D2BE1F000D9;
	Tue, 29 Dec 2026 01:15:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798506941;
	bh=9Y+0eiwyWCCI0RMlVPfezXrGRDX3/g0malqVs7lkit0=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=BqisyN4iEYNw1yjyp/evlcovyww0+r/wZml8s6g4X6IbPZE10hspj+5MDLZZziufC
	 hLmceiP3ximiQfdOOSzqnRAf0SMLhCDkEYaFtfF6JkCjcf9BA6kJyMEc6DlkmDgaK9
	 VG1s5jJzSDIN6fS0dG+f+WfCCJIKMHObhHXGZS4NvhXyJjvGip32HP1SrryaI5PVPN
	 tyyU6F2Qp7cuijyOfwFCAX4rU3bNrwq/gXtX+jVUprWSATVvfs68hsEZeLr0h8wSx0
	 JY+GFjsVZ9nBMPUHRV+t+J6br/zxGB/hvUpidXF3ps/MSXbAO6Z6DsXks+4LyrW9F5
	 Edl2fDXlKdoSg==
Date: Mon, 28 Dec 2026 17:15:41 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Tristan Madani <tristmd@gmail.com>
Cc: netdev-bot+sinfo@kernel.org, netdev@vger.kernel.org,
 davem@davemloft.net, edumazet@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, andrew+netdev@lunn.ch,
 maheshb@google.com, stable@vger.kernel.org
Subject: Re: [PATCH] net: fix xmit recursion stack overflow on 32-bit
Message-ID: <20261228171541.1e648fa6@kernel.org>
In-Reply-To: <6b243e61.486b7074.28f214.81c2@mx.google.com>
References: <20261217152434.3619277-1-tristmd@gmail.com>
	<179752140186.3303.14598682405966081778@kernel.org>
	<6b243e61.486b7074.28f214.81c2@mx.google.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Thu, 17 Dec 2026 11:56:17 -0800 (PST) Tristan Madani wrote:
> The issue was found by manual code inspection of the XMIT_RECURSION_LIMIT
> constant combined with i386 stack constraints (8K THREAD_SIZE, no
> VMAP_STACK), and confirmed with a proof-of-concept on i386 QEMU VMs.
> 
> The PoC creates an ipvlan L3 device with an IPVS NAT service inside a
> user/net namespace, then sends a packet into the resulting routing loop.
> The stack overflow triggers reliably and silently corrupts memory below
> the thread stack, since i386 has no VMAP_STACK guard page.

Please add relevant info to the commit msg.

Does your test pass after the change (modulo expected nesting limit)?
Sashiko says it shouldn't according to your own math so that also needs
clarification in the commit msg.
-- 
pw-bot: cr
