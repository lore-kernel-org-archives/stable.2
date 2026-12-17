Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797506378;
	b=psGbHDoHVCV7VaAHjmCNSMsUZkWQZXrgc1RJJ25wORP1qvXWAhXpTNGj4YORCAsHz97M
	 7sLSJK1va5FH0mxmPAAGUVtqCCwXm57H7+3bezmNhqUF2Moac6SClLCK3CfLWGf6r7vyd
	 VKQkuk8I48unxFqLZOBaciIYER3psubR6VaP6/Wh8ZT4p9mqOyy60T9UvY+sODA7kNEpE
	 tVIiNL2np0cOXohCPG6eqMRK1SprJtljBU6K+wkTLsHA2u9ffxKWMMFjAphpdvT2idRqe
	 qlFPxVyx73+JN0ubP4yGOKRHUtzNThWVqqY/QR3t1D23SgYYJI34gVysb2G1UStXfjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797506378;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=K388Mf+1TgqbzQs8utU/9LsGBo+YUsxurjyLyhaHN+I=;
	b=VwD4bgMy5DIq40bcIe74e4WSOj44RvvNcQAE2gmQWVIozP+cUbVkR2VeDYH9Nuy+Ey7A
	 OD6fizypfof++/WSyxVXbz1Jsp+1v8jLNqOX18Y9/Yq0XnH9DX52uR6QitnMAqBcWtkXN
	 XZQrrhqC0n/2KhpBrOv0ND/cJFailXbhxOfrPhwD3lC+RVMhk1Mpip7amHacOqAmW2h2U
	 LGS9ZmSdeSe0smZ3TTk7jf7w61xxcY35qyyH2wmfSvBWef6DHB2IMZgU2tdoBGndw9qeF
	 c7KQ0WeQf1fIiUiYQbdZ8ua/rC3L1i9iQhAtwK5lOc1F3Wb8bTNNSe6IsgFvbuwoztg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i8cKcEFB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99DD4606A32D;
	Thu, 17 Dec 2026 11:19:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i8cKcEFB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8D45B1F01564;
	Thu, 17 Dec 2026 11:19:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797506378;
	bh=K388Mf+1TgqbzQs8utU/9LsGBo+YUsxurjyLyhaHN+I=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=i8cKcEFBUUsebgBH5WxrJtDvQc4/cMMB9tbJFiKE/iOZzS7WNP3r0bFB59phmelJ/
	 W0tO6ALrP+DTZRfu9jPi0qlnZqcvL2HtqwtHnsKdTkBt1nddeB3ww5Peb4JBg/7UaL
	 14zuRLRQAMZuBMwFsG8K0vKd34CRlZWBzTceX57PB06klwKew+uzKJWqi/ho2Fr8yp
	 PzUzcjITSHGrbhh58BLIJ3W1sqxu7ZHLfIYmlK4ghWNgxfUES6639Kemis3FUFp25g
	 aRP14JWFwQwXh2ijTpp5ON9g4V/HjwsxtORh6c/41kdN/DUwkhPjeI2XEY5UJ2TAVS
	 DSp8Lsnh2yUdQ==
Date: Thu, 17 Dec 2026 11:19:34 +0000
From: Simon Horman <horms@kernel.org>
To: Youssef Samir <youssef.abdulrahman@oss.qualcomm.com>
Cc: mani@kernel.org, davem@davemloft.net, edumazet@google.com,
	kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
	linux-arm-msm@vger.kernel.org, netdev@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] net: qrtr: ns: Increase the maximum lookup count
Message-ID: <20261217111934.GN192805@horms.kernel.org>
References: <20261210162007.2679571-1-youssef.abdulrahman@oss.qualcomm.com>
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
In-Reply-To: <20261210162007.2679571-1-youssef.abdulrahman@oss.qualcomm.com>

On Thu, Dec 10, 2026 at 05:20:07PM +0100, Youssef Samir wrote:
> The current maximum lookups of 128 is not enough for large QAIC deployments
> that can have 384 concurrent lookups done by the userspace to look for the
> advertised services on each node. Increase the limit to 512.
> 
> Fixes: 7fc1c937b6b3 ("net: qrtr: ns: Raise lookup limit to 128")
> Cc: stable@vger.kernel.org
> Signed-off-by: Youssef Samir <youssef.abdulrahman@oss.qualcomm.com>

As I understand things, the purpose of the limit is to bound
resource usage. I expect the original limit of 64 was somewhat
arbitrary. And at 512 the resource usage - memory to store entries
and CPU to iterate over the entries - seems reasonable.
So overall I think this simple approach is appropriate to enable
what appears to be a legitimate use case.

Reviewed-by: Simon Horman <horms@kernel.org>
