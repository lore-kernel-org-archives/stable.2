Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797422117;
	b=jEkIbyMO1iAC1rCpdCJ5fWFvW4rpdTlxY/yCfkaakJFZ5jxkDe7rZLxMe/+NgWhpjmDs
	 vl721+sNdsPDIU41JMHhUpgxOOer1QYTxCntAL/Ux8xu2XaGTi7nb5FUq+TiHuBGAVr95
	 bY9YS4L4vbJ/eNbQlz9ZeGA+XN4IPXGaz+J2xiAVWkotLq2MT+pO78XNeTsTtRvpgfWsa
	 Iusj49uq/pItLwxjk/rnAL9fbpeU5YtiWXEDp3b5IPPIqhisJFXQ5xDzXjzkI5GOKLLFN
	 WwI+c/aLWGvXCObhi5UY7MdUeI8mc9CM6AySc/m37dIUFJEYNApnpMECqSrK0NOWHqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797422117;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=a9UZkGyJLhck9CpzolVJKZBpW5Fz/8bztxXUDTGQI5c=;
	b=L2wCN2KmKxuk7xN1zDhjjz/PHEtFy1+lXucEJMkT+hukdq3IhVbUuPhU+5dGHLqOfrTb
	 zKcDCJ59EWmdGrINxLjyBrJ/osnLt0zm93Uf/ggzPLtAcXjhzQc0tciSQwzfchskolrH0
	 aoIBLbTTEPX1Ayx6h3VqMcnBWbc+Q58uTEzf07rT9voge2a4Cw3/WjpMS8m0pNyAZGEyR
	 8Gh5rV1XeXbyZVftrLjDbfW/pitfhqrv4STJP22zffcF4zKpjMUhBkss4G6IkCN2+CYBf
	 UA8BObvS8L+WqmTtTkCU7D9lNRzjxlc2KfLltW46kRPxnb5CKhUnTpWPSc72l9XMrYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kW4glrij;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20874606A31D;
	Wed, 16 Dec 2026 11:55:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kW4glrij
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3B5581F00936;
	Wed, 16 Dec 2026 11:55:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797422117;
	bh=a9UZkGyJLhck9CpzolVJKZBpW5Fz/8bztxXUDTGQI5c=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=kW4glrijBid2LYpAzh53zzM3gogstpM6Ax46RVHlUK4nGIyvkHTWhVmW5AHbt6JM0
	 gTA3ScFDSE7DjnPYXXqkGDIZ9MDUVXDyZpfTsANX+stSIUROru8b60bMKLUP/7JS/q
	 ygeqq6WHAeYPY+ZSnXFAPE6f9Vma3Aehnz+f+mJiRG7YTNs9z/mGcpy8mmnpDtVZh5
	 SXaApImFTDWrxLyKL3ap6PQOZZiZ21VX3sFmXQWjo6wY9GZZ6MeUVdUT5C2tJmoSaM
	 u1E16qsqGoZOz9mCHmKhwdJAitpHESpFAbbRcNQ8wE4SvB3EWnoraYtpAuLyGjiYUZ
	 LJ1Syr9eBx8wQ==
Date: Wed, 16 Dec 2026 11:55:11 +0000
From: Simon Horman <horms@kernel.org>
To: netdev-bot+sashiko@kernel.org
Cc: claudiu.beznea@kernel.org, niklas.soderlund@ragnatech.se,
	paul@pbarker.dev, davem@davemloft.net, edumazet@kernel.org,
	kuba@kernel.org, pabeni@redhat.com,
	sergei.shtylyov@cogentembedded.com, mitsuhiro.kimura.kc@renesas.com,
	claudiu.beznea@tuxon.dev, netdev@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org, linux-kernel@vger.kernel.org,
	claudiu.beznea.uj@bp.renesas.com, stable@vger.kernel.org
Subject: Re: [PATCH] net: ethernet: ravb: Stop TX queues synchronously before
 freeing the rings
Message-ID: <20261216115511.GC192805@horms.kernel.org>
References: <20261208105319.3734439-1-claudiu.beznea@kernel.org>
 <179707350332.3148.1459034174078311211@kernel.org>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <179707350332.3148.1459034174078311211@kernel.org>

On Sat, Dec 12, 2026 at 11:05:03AM +0000, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 4 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 2 · Medium: 2 · Low: 0
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [High] The fix is incomplete: two other paths in the same driver can
>   still hit the NULL dereference this commit fixes.
> - [High] In ravb_close(), the new netif_tx_disable() at line 2389 runs
>   after the PTP TX-timestamp list (priv->ts_skb_list) has been torn down…
> - [Medium] On the suspend path, the TX-timeout work can be queued after
>   ravb_close() has cancelled it.
> - [Medium] The new synchronous TX stop at line 2389 comes after
>   ravb_stop_dma() (line 2370).

Hi Claudiu,

Thanks for your patch.

Of the 4 issues above, the 1st, 2nd and last seem to warrant addressing
in a v2 of this patch/patch-set. Although I think it could be argued that
the 1st issue is follow-up material.

The 3rd issue looks like follow-up material to me.

pw-bot: changes-requested
