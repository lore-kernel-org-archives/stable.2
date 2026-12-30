Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798594737;
	b=DS1l8ecUrDurNhT2rEdWd+d4uWer2tDb5phstJYRv6xeeUdyr9H5pWktnn4+9uxKeVMB
	 jZPQozuSbRWppLGEOPhTYQFVpqsV4VVyY1KpxGqgPbPkcYASQ4hFraSAqPOd9Lye8xhot
	 hc8cOdwF05R5R9Mv8hCUFsXwLyCOouMrZjrgRG+7uHnu1RB6N5h9MhFomLf+vOMOb5P61
	 /riUqlKi4poH9Yt7XLg9aBBUmuJFWw8aYazrcVa9IeWDVNj6WKEztyS3C8C6j34AIQA8A
	 1orU9DYpLRSZ4LBuq1Q9o6f9DsXMRZ8Vcu+LBibLJyj0/CSO5CPu2bZFzC+pNN0VHtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798594737;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=2yE8muDcLr2s/3H/phFGj0M3uITf7xCCUR3ysbWe6zk=;
	b=QHWc5okXHBr6hqf12G4P6wVNsfZKW49qN9JA1CBO5XaiWoUI6OwjLddIl2S7/NZR0tlz
	 HPu+CH2Bbyw7sgDrKFcX4OLzyjxB+67muZRi6gmEz+LG35vF4pfnPVyWfxGh6J3eT/yHK
	 jGP3mu/6dChYgTtyXd+on2NYNHZUO1p7fDmvFbLHCoWV7i00uq1thSQ/MPwC6qm+pP9+x
	 u1oM/1OKTkME5iyo8ZuuBWT0MUQ+oCYG51S79fs6+h2FpEjiLihPTvgzW1Tai9qrB5FVK
	 GMUaj87EmErPFNaIS1IaFiI31MWr3i65oL2QbcbP5aoci0KyqYfLVbz+ftwpmIpUZWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MeIcfYHw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D367606A31F;
	Wed, 30 Dec 2026 01:38:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MeIcfYHw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0E3821F000D9;
	Wed, 30 Dec 2026 01:38:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798594737;
	bh=2yE8muDcLr2s/3H/phFGj0M3uITf7xCCUR3ysbWe6zk=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=MeIcfYHwOzCroX9tra6aTYlMzcKym6XJk6/CscHo3G3JCmttNZSoNRj9um2Aa3rZq
	 sbH5uSOHcDC95gF1h0MEnuTaoU1VCiwkIrhEXcBv4heyAvPP6B/9n0aQ7NXoO2tDh0
	 9vTEnHpcifs5JEz8K67ct2L9TJFqUrZ0L1UTDComuA1CjWQU9BEiDGRBzVz+39IxHx
	 qxbTT40RmcpUoTSahllGpyrgeI+MzNNxlH8R3JJ5TkOu6iTwymLTapFp9BcOs9NZFw
	 yXjJX8L7bZBJPTB9eCSZrfpKYJS2zthSYU4c71vtq7ruKsjwTbLNiiaCKSDJ8hUWRP
	 8kgNXjxNd9xkg==
Date: Tue, 29 Dec 2026 17:38:56 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: l1za0.sec@gmail.com
Cc: aconole@redhat.com, echaudro@redhat.com, i.maximets@ovn.org,
 davem@davemloft.net, edumazet@kernel.org, pabeni@redhat.com,
 horms@kernel.org, netdev@vger.kernel.org, dev@openvswitch.org,
 linux-kernel@vger.kernel.org, Yihe Zhang <l1zao@zju.edu.cn>,
 stable@vger.kernel.org
Subject: Re: [PATCH v2] net: openvswitch: only export ND data for zero
 ICMPv6 code
Message-ID: <20261229173856.55fd25f2@kernel.org>
In-Reply-To: <20261221112817.585657-1-l1za0.sec@gmail.com>
References: <20261221112817.585657-1-l1za0.sec@gmail.com>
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

On Mon, 21 Dec 2026 19:28:17 +0800 l1za0.sec@gmail.com wrote:
> The packet parser initializes the neighbor discovery fields only for
> solicitation and advertisement messages with code zero. The netlink
> serializer currently emits those fields based on the type alone, so an
> upcall for a nonzero code can expose uninitialized key data.
> 
> Use the same neighbor discovery predicate as the parser when deciding
> whether to emit the ND attribute.

The issue Sashiko complains about looks real / unintentional.
Can you try to address it or at least explain it away in the commit msg?
-- 
pw-bot: cr
