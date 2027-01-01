Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798764009;
	b=cTupjPTyytUiGuSzNrokQG1jYC8eUx0b72ukelsq1h0FXC4MpVnPOp/GaJfoNXZrmHY/
	 A9XspsWJ58rxOpEpYWFlJj+L7wki0qMMOLeZuUg1R4hkM3t8qLhdGRxWC3aOYFv8skDmm
	 UrRhpieDj3ngwLlGdEKucl3vHno70LWmkZoCx/KfN9fnaEIOpPrTMsrQIqgp7ct8x0wg2
	 Yq/N0qv4vyORuRcX3J6nDuurc3BVZ+WTXDztXyioIbKoHlUva/Cts0/voP201kivjalB1
	 IZ0xheSSxZLC1PITdJiDKSAdztlMs5NeilHh8McAwSsfN/Wp0ovz//vOn3CV6frulIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798764009;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=AkU43hoR+1ib/F13OsNBCBL2t9lUgJhzQvKt2r8HnTo=;
	b=HTTF4or6xMDLU1skwhlx3mksqvzoKPB8jPcHeq0U9iFif4xXqryqBNKVLM40nfocIclO
	 t8gSG51SHOSOPiuwA49BPz7O2hc8ZMp9LAYNqdh3tvcNb9kbUNB5fFFydBDE4YW8715XP
	 i2DnA31138UWeSsfUV8/WYzfBpn34XQPdKS60c8Nr4srXJNeZweW/5X0KSxMBXsQhWm8S
	 IvKE0S4IydBCIqQwx/ILEDGX2Skqxy3G8qPvY+9kvrPD6tjb76GEP7H/dWM6ewDapYFqd
	 oFyUStDlyDPN2tefjZzPIxxPEAAWTz52i47PVlOarG1EgTpexstwzseV77pYd4g/5Ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ht57J82V;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CE36606A687;
	Fri,  1 Jan 2027 00:40:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ht57J82V
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E23DE1F000CA;
	Fri,  1 Jan 2027 00:40:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798764008;
	bh=AkU43hoR+1ib/F13OsNBCBL2t9lUgJhzQvKt2r8HnTo=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=ht57J82VPyJ81UXpfpJEBtfnleM/Mq7n0zH4PscCtC5W5gckEwKJB/KP/cErdDvlC
	 WjydQNHuwK7uenPzZ1RIjfB1tgxAQY8g5MApwYDQQLiHLGHCSxyddZ873XotnAUtFR
	 Q0vSuAGMdPN4N3175pXX1+K8NPxrvo5Te7wLaAKJ8mvcghDW80MloVohbgGSs+ZHPr
	 GrWD5xI1MdaFnA6VVIQDj3XBhaMtLo8UQkL42Xe/VBkRHOplVQvJJbiN9JyaNveymE
	 q2n32zKR+ZcOvpdmLM+rdfWqITQ64acrXKEI7/SjZeMY41XEZu9ooDeWzUetk/HiGk
	 wqWElh0IUMZkw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id DD756380820F;
	Fri,  1 Jan 2027 00:40:08 +0000 (UTC)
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
Subject: Re: [PATCH net] net: hsr: reserve tailroom for padding in
 prp_create_tagged_frame()
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179876400773.108352.493648762454787349.git-patchwork-notify@kernel.org>
Date: Fri, 01 Jan 2027 00:40:07 +0000
References: <20261228072015.344-1-sbfmt06@gmail.com>
In-Reply-To: <20261228072015.344-1-sbfmt06@gmail.com>
To: Minjun Choi <sbfmt06@gmail.com>
Cc: davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, horms@kernel.org, willemb@google.com, danishanwar@ti.com,
 xiexinet@gmail.com, luka.gejak@linux.dev, netdev@vger.kernel.org,
 stable@vger.kernel.org

Hello:

This patch was applied to netdev/net.git (main)
by Willem de Bruijn <willemb@google.com>:

On Mon, 28 Dec 2026 16:20:15 +0900 you wrote:
> prp_create_tagged_frame() copies the frame with HSR_HLEN bytes of extra
> tailroom for the PRP trailer (RCT). prp_fill_rct() first pads the copy to
> the minimum Ethernet frame size, and only then appends the RCT with
> skb_put(). For a short frame the padding can consume the tailroom that
> was meant for the RCT. skb_put_padto() makes sure that the padding fits,
> but leaves no room beyond it, so skb_put() can hit skb_over_panic().
> 
> [...]

Here is the summary with links:
  - [net] net: hsr: reserve tailroom for padding in prp_create_tagged_frame()
    https://git.kernel.org/netdev/net/c/f3467996472c

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


