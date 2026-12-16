Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797393610;
	b=IXg6KiV9WzzLZoQo7wKoaRYX3KXxyo7W8CDqhLLrJstClPELsOQNr3OMdKTqOj2Pa7tx
	 O90moPwDQHs0PC0XSx1qJI4Ew9aKTL+qLYjude1Dr9UcAS2cph8f5BHz6iSOQa80iEuOg
	 uhGwg1hEGjZbDh977bnS6XKpV5P4PhgCW1Df1BgxxBrHdfCW/E1OmQsO7zRXw2B+9UKwW
	 /u/cCQOKXbhjZthXKWlxFrtochgr/sjxtW3NQ1skMTa/yXusKvy+pHXSvXbmNSrATmfVu
	 +RKgXV4UZa5u/hDuxxpwwok3DSQ3W6sYKBoacU8OXZ0L3X4RsP5sFK26A9DJmTMwDww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797393610;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=6zmg8wHRt0lRfPIXitco810wDf9lC7x2k00odhB5ymk=;
	b=3mN3pQ9L5PqvT/ZJk9Gneyf4Egf91mTaBwpVpyXOj2szAdoVyCcZWmwtZDHZMBz8Q/Q/
	 6e1kpBHKDT7Fz60ZbOrvIaXvvpma0GA/o6OXve8PNxI/TJzkvJ+PROK+1nB1QYvKjtTbT
	 vVcNHqJ9CzOGowCwlBHiEE/2bLZHgwoC6PzRcN2PFSNOR5+PwKJcvUgS/nvr7H2jc4+u9
	 8gNtxUJKjXmJAIHbRf/wpnPZmRB57GuIDDGQC1Dp9xOIwMhvS81WGkoF55ZmWJfNeXbGu
	 YnVbfDGZmDMHjkMsw/TR9vPCGGKT4GXWb/woKOq6W28j3IBZU8tQn4Aidg0/jjv6yCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gH+dQpMa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48DF5606A32F;
	Wed, 16 Dec 2026 04:00:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gH+dQpMa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DBEA41F00936;
	Wed, 16 Dec 2026 04:00:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797393609;
	bh=6zmg8wHRt0lRfPIXitco810wDf9lC7x2k00odhB5ymk=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=gH+dQpMajxXd7DXw4tQLsPyddzAkLXh/Ni52LPz5AZs1Hlw78VjWLsgyhAqxHWnFr
	 PU3I2QRgDFG3yrlCxnx8/lTt5jfWal4oSGevROJi4EiDR9Hav/lQVnE+wWORB5EZo0
	 m6L0HSF3wnj5HrJSb0077vJZixsHC7t5BntRoj2w6ztFYbRLrR7lOSItmjyliIkems
	 6Sa4bvRDKzyTTl4Um3Fbxb+Fh+PvnF6+kZOfTIc4x8Rqyy86I2890KZuG0NqXOCDcw
	 eSPZ6kxBw0jhJ1dWn0ogddPEEtBdbBqGzux4o/3m98AAnJN4S4su52bppWWDkqG3d4
	 kQohZ9EfIFHzA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D3AE4392ED48;
	Wed, 16 Dec 2026 04:00:09 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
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
Subject: Re: [PATCH net v3] tun: reject iterators that are not user backed in
 NAPI
 frags mode
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179739360839.846116.13291834463775488334.git-patchwork-notify@kernel.org>
Date: Wed, 16 Dec 2026 04:00:08 +0000
References: <20261209164314.12382-1-janislacis06@gmail.com>
In-Reply-To: <20261209164314.12382-1-janislacis06@gmail.com>
To: Janis Edvarts Lacis <janislacis06@gmail.com>
Cc: netdev@vger.kernel.org, willemdebruijn.kernel@gmail.com,
 jasowangio@gmail.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, maheshb@google.com,
 peterpenkov96@gmail.com, stable@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Willem de Bruijn <willemb@google.com>:

On Wed,  9 Dec 2026 18:43:14 +0200 you wrote:
> The fragment allocation loop in tun_napi_alloc_frags() assumes that
> the underlying iterator is of type ITER_IOVEC. However, an io_uring
> fixed-buffer write to /dev/net/tun uses an ITER_BVEC iterator, causing
> the loop to interpret bio_vec entries as iovec entries.
> 
> This can result in an SKB where the sum of the fragment sizes does
> not match skb->data_len. Consumers relying on skb_frag_size() may
> access uninitialized fragment data, potentially leading to kernel
> memory disclosure. The length mismatch was reproduced using an io_uring
> fixed-buffer write to a TAP device, see the reproducer code below.
> 
> [...]

Here is the summary with links:
  - [net,v3] tun: reject iterators that are not user backed in NAPI frags mode
    https://git.kernel.org/netdev/net/c/892a4baa8285

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


