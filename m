Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.97.179.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796808811;
	b=1TGPt3FMIIdb1RtBXRhXwAm6PPZj9k+Zp7RrDM/f/C9hTXPQAC5Fc2ECONCCEEtNiDox
	 l74nCCSg2iVLmA21tabXBiFMxTlGHvZwbSZWF3rWf3AeVxI8RuBo7h7DXeLi7uSl11w7p
	 pzvMo2/GNKnDUsI8AIRyQPiA2gYcHyXU2v4li/TCwVdHdnB7N9v0DM5XHHddeXerNcEMG
	 rlsfEPe8TE36x/d9D17rJtLUUd67E4JZeO6kZRLdYsxWeoQgebFU3fXpA4sB3ZGPR7D44
	 WTrNmOHY/m4SN+743JOSLkZ0qa7piqAw9YYexLkuAuLPptC6TEAqXpZsNAZl0l07cJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796808811;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=75RLfWsThMYh/UZCzKj+xXLe5ePO+sGST8aThHXxrmo=;
	b=ccm4btN/hxiUBb3DRJ6gVOzt1CSmEFbj403g/2oto456hJmnyhkHQ2/A7kL8IE64lp0L
	 H+gDrfCH4SzRzAEPvecUaFOys/roQCJBJ4yolepVgvN2qUhO1TEvJxsuXwpL9EVeD3uXK
	 hErYrjsBu4sFGN8B2+XcvBcHgMGKg61ipYfM2S2xlMscYFozjC8w5VgjA0j58ynaQMNpd
	 TxQsszP8nvnJpndDlgz7Qmn/Z/2zdyx7KkpuggEZhMH2JFvlFL2/8wn73uK6XQqulTgDc
	 jEj5UY4zHhafFnD5O/6uRx3oAFzbR/83ViozTlh0n8boSZ3+vGWai0xmesLqIQnb+qQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=igalia.com;
	spf=pass smtp.mailfrom=igalia.com;
	dkim=pass header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=C8++3w0a;
	arc=none smtp.remote-ip=213.97.179.56
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E437606A334
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 09:33:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E437606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=igalia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=C8++3w0a
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Content-Transfer-Encoding:Content-Type:From:Cc:To:Subject:
	MIME-Version:Date:Message-ID:From:Reply-To;
	bh=75RLfWsThMYh/UZCzKj+xXLe5ePO+sGST8aThHXxrmo=; t=1796808810; x=2112168810; 
	b=C8++3w0ac4sPzUFSQoNn2WBJ4Tgml/Lwi/7USMA6x/Ns4O+OtQoCYMJY4d7Hm0wOHWGuVMIrDq0
	CJUoMd/DRMG/a5OtK6kQd34eNIUvVbmfgB5Yk8ZXJGYhMiepQX7/prBoqxpzSQxWaUzsr2/zdDu/X
	uRB3mLDDeSN1qkNpwga2D3AtTfSxROFOoN7DqXZ6SaJt31Sj21WsBOLlGbVImPFx0fa2+R/SJe/Sj
	HkD4EfXUgnV55ypaIiPwZt4k40L70ZUa67ytB/X570V9iTNlovmdeNYocPK+oyku1qvFiEzv/6kGR
	o/LufZhqYX6DPEffyoR+/1Fb2yncQqGCV9Kw==;
Received: from [81.79.79.1] (helo=[192.168.0.116])
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_128_GCM:128) (Exim)
	(envelope-from <tvrtko.ursulin@igalia.com>)
	id 1xbE3B-00000003qQj-1cc7;
	Wed, 09 Dec 2026 10:33:25 +0100
Message-ID: <72b87606-92bb-4979-b56f-fce1c7684846@igalia.com>
Date: Wed, 9 Dec 2026 09:33:24 +0000
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/2] drm/etnaviv: Release context id on failure
To: dri-devel@lists.freedesktop.org
Cc: kernel-dev@igalia.com, Lucas Stach <l.stach@pengutronix.de>,
 Russell King <linux+etnaviv@armlinux.org.uk>,
 Christian Gmeiner <christian.gmeiner@gmail.com>,
 etnaviv@lists.freedesktop.org, stable@vger.kernel.org
References: <20261203143607.7351-1-tvrtko.ursulin@igalia.com>
Content-Language: en-GB
From: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
In-Reply-To: <20261203143607.7351-1-tvrtko.ursulin@igalia.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit


Gentle reminder if anyone is anyone on the entaviv side would be able to 
give these fixes a smoke test and r-b.

Thanks,

Tvrtko

On 03/12/2026 14:36, Tvrtko Ursulin wrote:
> Cleanup on the etnaviv_open() failure path is incomplete in that the
> context id is left allocated. Fix it by adding proper onion unwind.
> 
> Failure mode is that when more than ETNAVIV_PTA_ENTRIES files are opened,
> subsequent open attempts leak kernel memory via dangling XArray entries.
> 
> Signed-off-by: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
> Fixes: d306788b6e1b ("drm/etnaviv: allocate unique ID per drm_file")
> Cc: Lucas Stach <l.stach@pengutronix.de>
> Cc: Russell King <linux+etnaviv@armlinux.org.uk>
> Cc: Christian Gmeiner <christian.gmeiner@gmail.com>
> Cc: etnaviv@lists.freedesktop.org
> Cc: <stable@vger.kernel.org> # v6.3+
> ---
> Compile tested only.
> ---
>   drivers/gpu/drm/etnaviv/etnaviv_drv.c | 4 +++-
>   1 file changed, 3 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/gpu/drm/etnaviv/etnaviv_drv.c b/drivers/gpu/drm/etnaviv/etnaviv_drv.c
> index ec1352c1b09f..7bd7aef723c3 100644
> --- a/drivers/gpu/drm/etnaviv/etnaviv_drv.c
> +++ b/drivers/gpu/drm/etnaviv/etnaviv_drv.c
> @@ -79,7 +79,7 @@ static int etnaviv_open(struct drm_device *dev, struct drm_file *file)
>   					      priv->cmdbuf_suballoc);
>   	if (!ctx->mmu) {
>   		ret = -ENOMEM;
> -		goto out_free;
> +		goto out_id;
>   	}
>   
>   	for (i = 0; i < ETNA_MAX_PIPES; i++) {
> @@ -98,6 +98,8 @@ static int etnaviv_open(struct drm_device *dev, struct drm_file *file)
>   
>   	return 0;
>   
> +out_id:
> +	xa_erase(&priv->active_contexts, ctx->id);
>   out_free:
>   	kfree(ctx);
>   	return ret;

