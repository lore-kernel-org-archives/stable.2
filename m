Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798510229;
	b=OaKUo0usjo3B5//yAslPBkkgQmyc1Lnyd54imgLzg0YbuLFa/eJCHu36umsKeQcA3VH2
	 oH42OhV0Zk18X1AZJNWlHMphmfSu/hBA/M5qQX7guanPg6RmTvGTcbERm3MRH4sf34sLO
	 YCvAdWhf/qWqEIxx3WwUGbIfQpmePu9FvojreSA3WzSbkadbA9aW+IbqBK4NlQG0bGCl5
	 px9etXihtPRTwK2XgOmJj8050g8fnL5BP+Odw5H0N8ARThcHIYhRsBCec3cjh20/5MCoH
	 SJKc9r9Uc0a9DvCk8nqTBIH4dJxYcSlkjEE5A6/XZwBZi3gt1X2LTTblV1wPBOAD4AA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798510229;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=BzLqCYBAVi7CqXXNIo4CcCILYJKztJjH+7A899ogpH0=;
	b=03VXy+OFwYfNNjc2B37wOEWWJ5y6Qe4gEqkThQrKRzt0svx/dUl0o47dSNoI3v5+kBJp
	 WY4dc4Duej2McceMIBrYnvyNPhZ31QA5lxSI21zxETpbTviyOHlIWqStU/aqAcUrSezm2
	 i9+mS0AacaxeY3bdrpsyTOQYV2TIVshVGhXYGXqJb8u4ynW82a9J3a4cHolY1usqRtdWl
	 LYJjFWLS/1ib/4uRGMTjRxfjvqPW0uxMG6YJnrRwrz6UudbjdPhDHmtrKNmSWcPYXfA+M
	 KVLB3OKmPrYpX3E79zh+fpycVobQZgwzQNakPhFVlQMLSKrpsTBzhIsw4rvJSZWMD6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="AHMND/hO";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3D66606A31F;
	Tue, 29 Dec 2026 02:10:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AHMND/hO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0E9411F000D9;
	Tue, 29 Dec 2026 02:10:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798510229;
	bh=BzLqCYBAVi7CqXXNIo4CcCILYJKztJjH+7A899ogpH0=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=AHMND/hOyZ157mAGcsBHkpVZoHjFAA0XKH/3PojyeW32uLvrkYHr5a0Ybf+YJFGv5
	 z5G7KhmiHhIDX+U0ugS106AEqW3uS103VQ4TB8RPR4SeozwdwA6m+0bniMEI10da2b
	 k28lX6iPX5+C2HkTyou8g9iH/ru6ryfzh66D6mStO5y1u2lAwIJStmSEbYyUoC+maE
	 0fLZdQwp67AbpNEV7McMwikWl4XUPYC1ZwXxvkR4N/Pi4DPz2PHeGXPNMc/gyIgEJo
	 XVpkg7Fg2wvuYwTf0NmbmeghC3Vbc4KnKRU+ODjJX6LFFDTgOcg5fdHoDuxd9F79iW
	 vx/WHg8Ug51VA==
Date: Mon, 28 Dec 2026 18:10:28 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Xiang Mei <xmei5@asu.edu>
Cc: "David S . Miller" <davem@davemloft.net>, Eric Dumazet
 <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn
 <willemb@google.com>, Simon Horman <horms@kernel.org>,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 co+0c01f3aae4ccc28c@bugs.sh, stable@vger.kernel.org
Subject: Re: [PATCH net] net: core: reject out-of-range mac_len in
 skb_mpls_push()
Message-ID: <20261228181028.072744b5@kernel.org>
In-Reply-To: <20261218071846.497170-1-xmei5@asu.edu>
References: <20261218071846.497170-1-xmei5@asu.edu>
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

On Fri, 18 Dec 2026 00:18:46 -0700 Xiang Mei wrote:
> Kyle Zeng's "net: preserve skb header offsets during headroom changes" [1]
> fixes the same offset wrap, but only where an existing skb head is grown;
> skb_mpls_push() is untouched.  Here the headroom is reserved when the skb
> is first allocated, so those checks never run: with [1] applied and this
> patch absent, the reproducer still hits the same out-of-bounds.  The two
> are independent.

IIUC we're working thru the headroom reservations and clamping them,
so this fix is not needed. Please repost with a better explanation
if I'm wrong.
-- 
pw-bot: nap
