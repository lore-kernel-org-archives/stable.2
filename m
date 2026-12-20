Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797795395;
	b=XXQW7b1zyKyJWR4dkxqAzdnoK4cllPmDB/zHHLVr7OHiuyJGaVrQLXlPrXWBW8u0H+34
	 YDis4AHknSW8020sYZLeU2TbxbNMrcIS8mf0DcwYI8e1tMYLmg233A9GcUGXRjl/fPo83
	 9k7EDmQ+R+L4F7QKk8wLopGiVueiGSTzhExKw+GOJGtfEMCtk4RFosDcUFiauqF7x1PIT
	 EQv3jFkDhB9ChmkFjGmj8/EmTUu+zwtbCuilGl36ZQKSBaI/86wXPtiJkpM7LlFA0Nt76
	 6y9SdFzy93lJ2R8rohzmQxG25wSn2q4ZXGiSwdmUHQTY9Mp4ZxrcSLqM+qYRyg1lAcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797795395;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=UxDoIn5h+TnGE6SAIvZ7MmYN1puzwCNyuOMojbsxU2s=;
	b=05Wp5/xUVRxZkeJrnLkj1baNyaBp/SEIxr3gbWLN6L7h9Y/IuZgLLVg9g4aer8W+cr4g
	 gAHA5MmG6n6VUdW3GQ9S2WcsRXyfnpfW0CcSg2DyFajIMeJk9w7WvHGyiNYe2MwF6obqO
	 9iH2YMksFdsCyRHae269aWlcD/jI030W3cdflfEsRlGZXCzQZ8CIeQCTKXtPpQRdpQTh+
	 UgopYRNA+t2QMdlAf1c+xr5+G5OsnR69g/N1yOWdnoU65bi31e+WHcIPwmNRJtdg0Ft8+
	 TYZhXJw8l0Dh1veNjIFChojbPRCxFNZd8LGn/iPXeg5Sm5xCE1cy1ScXmEjUiE80tfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IxRr719V;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC7CC606A31A;
	Sun, 20 Dec 2026 19:36:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IxRr719V
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D58041F000D9;
	Sun, 20 Dec 2026 19:36:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797795395;
	bh=UxDoIn5h+TnGE6SAIvZ7MmYN1puzwCNyuOMojbsxU2s=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=IxRr719VGaq3OLp4x05lRL/lFJW/EccNb4Wk8+Gi8BuNd5KqJItwpitGP2xXD19+C
	 bzcgkKSaT0GQm1yCqFOx6sshUAPURSTUqvk5YK/UFVzK9mFaUWV1OU7qJpZ6jU0jLH
	 vfy/bS069+pjnkiBJl4+3etY4bfAIZMrCco3x8HEsPrjb0qRJhtL/ruRJrlbKNQJvP
	 q/y6SL3tlFO5w7hxWuM9N3Ak2prXZXghc2KNhRen6NUwEhylVmQiLLKAuCukCUE1uT
	 QV1ETfhr2xBJ8SWnDp85L2a5J/MeuZmreqIrbdtyvaTpNi5KJJNNFHslvUa/2qSig4
	 7lN8nD7Topv+g==
Subject: Re: [PATCH net v2 1/2] net/ncsi: validate table sizes in Get
 Parameters responses
From: netdev-bot+sashiko@kernel.org
To: aambrozewicz@nvidia.com
Cc: netdev@vger.kernel.org, sam@mendozajonas.com, fercerpav@gmail.com,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, gshan@redhat.com, joel@jms.id.au,
 michael.bommarito@gmail.com, stable@vger.kernel.org,
 netdev-bot+sashiko@kernel.org
Date: Sun, 20 Dec 2026 19:36:34 +0000
Message-ID: <179779539442.3147.16281049164231595369@kernel.org>
In-Reply-To: <20261216191048.1672042-2-aambrozewicz@nvidia.com>
References: <20261216191048.1672042-2-aambrozewicz@nvidia.com>
X-sashiko-severity: Medium
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] net/ncsi: pskb_may_pull() on shared skb in
  ncsi_rsp_handler_gp()

--

> diff --git a/net/ncsi/ncsi-rsp.c b/net/ncsi/ncsi-rsp.c
> --- a/net/ncsi/ncsi-rsp.c
> +++ b/net/ncsi/ncsi-rsp.c
> @@ -864,6 +869,35 @@ static int ncsi_rsp_handler_gp(struct ncsi_request *nr)
>  	if (!nc)
>  		return -ENODEV;
>  
> +	/* Check the fixed part before reading the table sizes, then that the
> +	 * tables fit the packet, their enable flags (DSP0222 1.2.1 Tables 95
> +	 * and 96) and the tables sized from Get Capabilities.
> +	 */
> +	len = ntohs(rsp->rsp.common.length);
> +	if (len < NCSI_RSP_GP_FIXED_LEN ||
> +	    !pskb_may_pull(nr->rsp, sizeof(struct ncsi_pkt_hdr) + len))
> +		return -EINVAL;
> +
> +	/* The pull may have moved the data */
> +	rsp = (struct ncsi_rsp_gp_pkt *)skb_network_header(nr->rsp);
> +	mac_cnt = rsp->mac_cnt;
> +	vlan_cnt = rsp->vlan_cnt;
> +	ncmf = &nc->mac_filter;
> +	ncvf = &nc->vlan_filter;
> +	/* No tables: Get Capabilities has not run, or failed to allocate */
> +	if (!ncmf->addrs || !ncvf->vids)
> +		return -EINVAL;
> +
> +	if (mac_cnt > BITS_PER_TYPE(rsp->mac_enable) ||
> +	    mac_cnt > ncmf->n_uc + ncmf->n_mc + ncmf->n_mixed ||
> +	    vlan_cnt > BITS_PER_TYPE(rsp->vlan_enable) ||
> +	    vlan_cnt > ncvf->n_vids)
> +		return -ERANGE;
> +
> +	if (len < NCSI_RSP_GP_FIXED_LEN + mac_cnt * ETH_ALEN +
> +		  vlan_cnt * sizeof(__be16))
> +		return -EINVAL;
> +
>  	/* Modes with explicit enabled indications */
>  	if (ntohl(rsp->valid_modes) & 0x1) {	/* BC filter mode */
>  		nc->modes[NCSI_MODE_BC].enable = 1;

[Severity: Medium]
ncsi_rcv_rsp() stores the skb it was handed straight into nr->rsp
without skb_share_check(). This hunk adds the first pskb_may_pull()
call in net/ncsi. If another ETH_P_NCSI packet_type follows ndp->ptype
on the device, deliver_skb() takes an extra reference before calling
ncsi_rcv_rsp(). An AF_PACKET socket bound to ETH_P_NCSI is one
example. So nr->rsp can be shared when ncsi_rsp_handler_gp() pulls it.

That goes wrong in two ways.

If __pskb_pull_tail() has to expand or unclone the head, or
CONFIG_FAIL_SKB_REALLOC forces a realloc, pskb_expand_head() hits its
skb_shared() check. It warns through DEBUG_NET_WARN_ON_ONCE() and
returns -EINVAL, so a valid Get Parameters response gets rejected.

If no expansion is needed on a shared non-linear skb,
__pskb_pull_tail() rewrites tail, data_len and the frags in place.
The other consumer still holds a reference to that same skb.

The notes leave unsharing to Yuxiao Zhang's series. But this patch
carries Fixes: and Cc: stable, so it can be backported on its own and
bring the pull without the unshare.

Should ncsi_rcv_rsp() call skb_share_check(skb, GFP_ATOMIC) before
assigning nr->rsp as part of this fix? Or should this patch be
explicitly ordered after that series for stable?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261216191048.1672042-1-aambrozewicz%40nvidia.com
