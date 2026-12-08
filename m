Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796698220;
	b=Q6X0BewK0LsBNxDtvC8gWBWkUgkbXLf4UgnYBGX7ygXRKmwgvAB75IV03bzh8KK4YLmF
	 TT6n5PdU+CZzsIVoyrXc7fInmQxV9E27pr6GFffVregOIey6IkO9LDMJAC5FS6nkMl0ax
	 KWrERmw6U8DmJgbjIdO6T88mlzn3THQk6S3/UGTR4W60gA0oHgkm6wM58jsZD8Sa9vWm+
	 YZAJ1QgyNYRYoQmd26BT7n2GvPlBMGF/rCLtUaLPYVjhBgnvnDjMDKX4rVAaqchvdpVX/
	 yJEdDcUfa+MbFsq4/A+52yW6qjQ2OjDRrDGt8wUWOPMStb65eYUEQSdz0Dlqk40MWxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796698220;
	h=Received:DKIM-Signature:Received:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:Subject:From:Message-Id:Date:References:
	 In-Reply-To:To:Cc;
	bh=GOxeUowDQr8iAKkkzPYwqWuWyeSYrXqaqjQZ5mvoRHI=;
	b=SPaCpTjfLfuGYFncL37/qmht6WD2GxzPwTm+WDGCD6zUhkumyikv4tSYSenRKwVHntKZ
	 I0XHMUgtkCbHVIMrgHqXsh5CgEErfO2jdQrX7mekoO03kU70TJRHml02iJIU8u85dc/lT
	 lmNvcNfB8gHY+5p8jlwUbCn0VZdekT+4tMVTsp1yEILk1M11DGV52gGYcImbwEMIn1BN7
	 6FQ7JV9XcNvfcAsVBIs3xFIPcky5sivWk1cQsHWwK/fxbgUIGs4TeEJDBd2KtWHnX5G0I
	 HG13fjc/nZVyGyAdG7OYmu8VPvrwHYTd2xljxE9iCM7ziTQxHKm1HURRHIQeZLBOgug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IrGLuC2h;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA92360A260B;
	Tue,  8 Dec 2026 02:50:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IrGLuC2h
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 695E01F00A1D;
	Tue,  8 Dec 2026 02:50:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796698220;
	bh=GOxeUowDQr8iAKkkzPYwqWuWyeSYrXqaqjQZ5mvoRHI=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=IrGLuC2h7DxeaxlWWmWhJ29Hlb6R2ARtyN3slwHAjRWwClpm/hSb9bUuS7QzMSMjB
	 4gtiZTWiVWbAuvVsPvyz50pVe/SELCjd5Fc22dhPo54F7B93yB61iyZisjtrf0dX/m
	 aIpdV+UBD3TeC2qA+vpXWok9w7bzwFUS0YGgDi8bGgNVeLICTtjl3oSanH/AQHlvrF
	 gWGH7miH4oJ92JaOZDioxcRRLCbkUPtWpAW9rob4vSqzh7e1HN4Aip3+n3/LBMU1Fh
	 iLV+Qha5Hb3DdhrEEzEXC1ccVdxDZ5soZf4WFg4DZGqANxSyDsNUoTngikjvpEb+o4
	 TW5f+fBpIX9Eg==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 59A103924A6A;
	Tue,  8 Dec 2026 02:50:20 +0000 (UTC)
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
Subject: Re: [PATCH net] ethtool: tsinfo: avoid holding a netdev reference
 across
 dumps
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: 
 <179669821890.427128.12761701148577210960.git-patchwork-notify@kernel.org>
Date: Tue, 08 Dec 2026 02:50:18 +0000
References: <20261130101120.71070-1-zhaogongyi@bytedance.com>
In-Reply-To: <20261130101120.71070-1-zhaogongyi@bytedance.com>
To: Zhao Gongyi <zhaogongyi@bytedance.com>
Cc: netdev@vger.kernel.org, andrew@lunn.ch, kuba@kernel.org,
 davem@davemloft.net, edumazet@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, kory.maincent@bootlin.com,
 benquike@gmail.com, stable@vger.kernel.org

Hello:

This patch was applied to netdev/net-next.git (main)
by Willem de Bruijn <willemb@google.com>:

On Mon, 30 Nov 2026 18:11:20 +0800 you wrote:
> A syzkaller workload issuing filtered TSINFO dumps reproduced a device
> unregister stall on arm64. A reduced six-call syzkaller program also
> reproduced the stall. With CONFIG_NET_DEV_REFCNT_TRACKER enabled, the
> remaining tracked reference was attributed to ethnl_tsinfo_start():
> 
>   unregister_netdevice: waiting for syz_tun to become free. Usage count = 2
>   ref_tracker: netdev@0000000068a552dd has 1/1 users at
>        netdev_get_by_index+0x54/0x98
>        ethnl_parse_header_dev_get+0xb0/0x2d4
>        ethnl_tsinfo_start+0x7c/0x164
>        genl_start+0x124/0x1a8
>        __netlink_dump_start+0x17c/0x2bc
> 
> [...]

Here is the summary with links:
  - [net] ethtool: tsinfo: avoid holding a netdev reference across dumps
    https://git.kernel.org/netdev/net-next/c/698c6b03405d

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html


