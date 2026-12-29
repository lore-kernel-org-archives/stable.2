Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798504794;
	b=bGk0vh6/CfFDZRKl2Sv6BRmhA5fBUic+Ivw4GQ69Mjtx8KCMUhgjx0CWduj4QCmrCfvv
	 WG3imuBEX3t6BYfgL5r3eNiv3xxA6eqTaae72YQWBD9o7DDWot5BsnAdNMbP8Bn47wHOl
	 olhc3A1KY0nnn+8/+QD5C9Xz7ZXQ87DCLKklW26q9Vs4Y4zEKYBCUqV0uPqGFgq08mpA2
	 imsGJDpsBmW1LonPrf2ICm7COsjM2sjn83c+JoTRFa0TKB3b/n5IYGTzaHE947cE+2C3I
	 BldvBPDMczf7YHYeFxG57hDp/Zt5dLdfr+0gu2pS2OT0/IQ8h2/SeONGx87CqwXfx6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798504794;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=p0UfquLZJdpEaLRUDOTmf+WVVwIr6kaXTcSfKAldhlE=;
	b=oYCkr3yqD7aCjpDVjOyhj0jTGexHhHDodUetnCyvLnIkcJ74NNhh9hS+NacAdkgx65Lp
	 1Cc3s3zkTvmrYe/DU5xluciKWsvp4amQ6pn1L4Pel3DiVwb7L0cMaF2HxUy0IqS93fw5O
	 YJTbLjIPXLuF8Lce5GxRArW2/ffc2+mnWfq7tnLxpob6GxiXqBfUb8CXEXhbVT2B58xER
	 PqIss5xfyw4VL9sS4nJlM/L+D9ew1PH0FK1XmQDBhcCpUoluGZQmlRL7a13wKbt67tVqr
	 xByeSuJT8YuDFjEZF2P+myv3+pQ9doBR25ngaXNqYsvLDpbCqsmsLk4jDoeStpQi3fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FXGoUxko;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5B2A606A31F;
	Tue, 29 Dec 2026 00:39:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FXGoUxko
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 516C91F000D9;
	Tue, 29 Dec 2026 00:39:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798504793;
	bh=p0UfquLZJdpEaLRUDOTmf+WVVwIr6kaXTcSfKAldhlE=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=FXGoUxkohd23L5KkSv8qaz3bFpmo3Xblw5mFx/aau53HXHXgW1q+whp/SU6Qsqh1Y
	 6NkZ0zXQWeldujIfarapuFy0Nf5Xc4lQGAudgUOyNo2gH8B59VsnDPD4oOPcoQw2E7
	 ALmIUE+3bpGimqUKE9jFTzDOaOmfYH4hynN7IXOdz7H9GiJavXeP8T2yC9vVJH801U
	 GRvC2o4HXPP+F+tN4vmq9JM2pMBw3nsv0RZFduMaY+bTr016C1au9KnHM/8EUVIO3k
	 ouEyH8FDdeDykBwAK2kwNXDkBx5ItXLYBinWfjG2EHAC5L3XeSdkqZ/rh3hDaC3kKO
	 DYY9IbJvW0X5w==
Date: Mon, 28 Dec 2026 16:39:52 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Guo Zihao <guozh23@xiaopeng.com>
Cc: Iyappan Subramanian <iyappan@os.amperecomputing.com>, Keyur Chudgar
 <keyur@os.amperecomputing.com>, Andrew Lunn <andrew+netdev@lunn.ch>, "David
 S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Paolo
 Abeni <pabeni@redhat.com>, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH net] net: xgene-v2: drop RX descriptors whose length
 exceeds the buffer
Message-ID: <20261228163952.40e04a77@kernel.org>
In-Reply-To: <20261217072121.2322695-1-guozh23@xiaopeng.com>
References: <20261217072121.2322695-1-guozh23@xiaopeng.com>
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

On Thu, 17 Dec 2026 15:21:21 +0800 Guo Zihao wrote:
> xge_rx_poll() reads the frame length from the PKT_SIZE field of the
> receive descriptor and hands it straight to skb_put(). PKT_SIZE is a
> 12-bit field, so the hardware can report up to 4095 bytes, while the
> receive skb is allocated with netdev_alloc_skb() for XGENE_ENET_STD_MTU
> (1536) bytes and the DMA mapping is set up for the same length. A frame
> longer than that makes skb_put() extend the skb past the end of its
> linear data and corrupt neighbouring heap objects -- and it is already
> beyond the buffer the device was told it may write into.
> 
> Reject descriptors whose length exceeds XGENE_ENET_STD_MTU before the
> skb is touched, and let the existing error path drop the frame and
> refill the ring.
> 
> A userspace copy of xge_rx_poll(), given a receive descriptor with
> PKT_SIZE 2000, calls skb_put() with 2000 bytes on an skb whose end is
> 1728 (netdev_alloc_skb() for 1536 bytes) and ends in skb_over_panic:
> 
>   skb_over_panic: skb_put len:2000 tail:2000 end:1728

Sounds like you're assuming the device is malicious.
AFAIU this is a SoC device so we're allowed to trust it.
-- 
pw-bot: reject
