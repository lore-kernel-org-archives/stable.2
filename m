Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796044127;
	b=miH5Y7DHIrbuKqIvZcRR8OP509q1owbL+7ZOCX1s5wsVLic46VWl7cit875d+QyYrhu6
	 UkQlEVvdLJRq9+EkAAGA6oOcFBQWV7N0EbGNGD1oV3I+tz/2kknHgYecJugyCx+Ajh5BD
	 6j1hY+TrzTYndUM20rYpeNi717Ze6T+Rm/Ew2bQmXk92aUHvyCyhpr4hKERcBftHwgWxo
	 f4A8N8geRHChZu+8i/HoL1txZz3DXy3kj1Hk4LugkoAbCvYavmQxPVsPTuzUuP5vgjh/+
	 Ah2P0fFYahQotVplJia631qQg1f2xLpQlls/gJ8lFXmxgH3Iae8kP3p/AMjgfU9akfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796044127;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=/kBP91leavo4pmW0rYFEDL8QfwUlIL07ws7igPylXOs=;
	b=yNI0gwHRktVTschfNk9LUEgCU6Vt+m2LCNGv5PoplfptGMTR+Fcmli45XdDtKrq3eJVr
	 HJzdmG9VPy+eY9eE6IHv/+r8RrxbBxe3dVse5XRKiOPYXjMlcMylX275nkejMTKkQ1F7p
	 4H0wgK7q3U2R4PUQ5/Lb2nZIIV53kR0GikYDHYN2KpnanphINz2JISGC43d3h6j0aOpSC
	 nmfGe++kUCLkBEOk14dbAgebPeZSixdC94jJM6KaxapZO+hLth3HTuyi400TnsTjTAMgM
	 J/Af62Ot7LUsrHfpHzRC5/Y2LPxXqTTtRPgcP7YUsKH+MhKayD4BcyOEYeIOH220ZLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mxIGvrWX;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94399606A680
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 13:08:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94399606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mxIGvrWX
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f04fab527eso78333775ad.0
        for <stable@vger.kernel.org>; Mon, 30 Nov 2026 05:08:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796044127; x=1796648927; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=/kBP91leavo4pmW0rYFEDL8QfwUlIL07ws7igPylXOs=;
        b=mxIGvrWXYXkWIG1lYc3kOdPhrcANb2OmuEr/qv8rjC8PmJGYY2z5C5aqqcOitXCc+h
         McXAj+Jbf29cWY3Sq5D7V9005sgvDBq8Gu8Uiwvusk65EV2dV2sp6DfS0BtiiRGhuV9O
         qCtWd7K5K6y3XewjzZid2FrfAj6yyAIDopjLIGJxhQSxhNpUk7Ud0b2nj/e3tsFidrrv
         zhBdSbX3OdYLS/JN/Ol6yKdbkANmF0RH6K8Im5aUYErIf6epWpYqLGXcN2lj3OhK11vv
         S/HhWAKryuqtm+nLv6ImjM5s3J5Q7bp/5TZWCxQ9leLNBAKHbJeMfDAE4Kf72wD9W0oE
         Y6fQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796044127; x=1796648927;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/kBP91leavo4pmW0rYFEDL8QfwUlIL07ws7igPylXOs=;
        b=Kd48c5ua3JYBgiIQ55oxAtUieFwSOaYp4F32XdAGEqT1xXUCP8d+npugeanakZJbZM
         ZfKqyFo1C35W0Amq6Oksql7Wur8oIPOXrj5pTm5paZUZ4EJB/i6WzpuxHuvgxh/JQLIW
         bBwsIdUAPCcSjSenvr/ilJLXovf0jBYwdLvJF8B53vEwqyHb6LnG+uaU7i2+wAhV40v3
         7g4CxWd3XvbJqxO65BP4oTG1hj7PWTW71OMU8R46Wao4PDfnc4rELph0Poepp7u+NQHP
         VvS4ks9BPx7vdo2jY72GiqkAAUnBZMwbdKtgrnIWo69U9j0VPIycDpiuLD17RvbdbS6L
         HnSw==
X-Forwarded-Encrypted: i=1; AL+hErGsK3MaoFQ3cILcvd2YHgq60mKh40ei1lI5pMnEU3Ct0PFEanpDKzS9BktWjY5uFsReRfGz5TA=@vger.kernel.org
X-Gm-Message-State: APuU4Z9Pj9yrpvYCujUTqEu2uAJm3/izcUrv1coatbkA01iGb4feuaG0
	RTxpEtd4FLP1Wn44gTLFYR+w+z3SJnhuMexW0CSZ/DzLuQefH7zSk2Yy
X-Gm-Gg: AZFdTZcztDcuEAulfVDXWmHSHsLxyguKYvQv/z95CdA83S2PcULTHGwX+o9fSdE9SyV
	kM2Bp0+dLM39ZHRzBgPLs8ZsvR2+/5XHu4uGlnoYoCr1xis8n6CWmva6geq0qVz7mxcU4PbVJuV
	RXsh3P7UOaDis0yzQX1/PqbEU0fZFvGPRTN79MZBwQh4R+02EkP0hOCdVqchf/l6jkoInjVk/FP
	6CKcCvVxZEMbDIux5+qH1jqajGhc8+Ug2NghINemyTeWf95I3cZKysRA3zRkZFs7efQ5x3CIUZS
	xD4b0mXrjpFHlBr1ap29oMnZ9LqdH6OfmRV5oc70/Yycz2ykNPcV0YrcIBA4mA1+SYmdsCkp6Hm
	wLg888lUafrmj0kZuZXL6+uUlQDXwtZp5doX1wohn6xgaoZ78GEVxCilMp1N9QoRjIdLRAN6I8u
	0EWTAuNXO/IyGIjJTzFP67mOEskSRadAU95Fe9ZAuDBeFwSX736q3knahuJ3IPzTKO/s10Henbm
	12JWxhoNSgqGo9JJJNUHiDrAXwujYw30QcNGclaV3l6hcH+nBTB/bRppKsAsnuyK3AlSzd9PkFQ
	KJIy7EleFvMfHCHPTe7eyeVLai4SHTtcRBzWSTWZc1pUW5nawEtwMTywkbAnY7j0
X-Received: by 2002:a17:902:ea01:b0:2e5:98d7:8202 with SMTP id d9443c01a7336-2f03f1cf4f1mr351370515ad.13.1796044126555;
        Mon, 30 Nov 2026 05:08:46 -0800 (PST)
Received: from [192.168.1.102] (59-127-145-64.hinet-ip.hinet.net. [59.127.145.64])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f0c1f2csm166861755ad.22.2026.11.30.05.08.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 05:08:45 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Subject: Re: [PATCH net v2] net: ethernet: mtk_wed: fix double free in
 mtk_wed_rx_reset
From: Zhi-Jun You <hujy652@gmail.com>
To: netdev-bot+sashiko@kernel.org
Cc: hujy652@gmail.com, nbd@nbd.name, lorenzo@kernel.org, 
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org, 
 kuba@kernel.org, pabeni@redhat.com, matthias.bgg@gmail.com, 
 angelogioacchino.delregno@collabora.com, sujuan.chen@mediatek.com, 
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 sashiko-bot@kernel.org, stable@vger.kernel.org
In-Reply-To: <179586936991.3135.11080392761968621173@kernel.org>
References: <20261127-doublefree-v2-1-c0c6d3da3b52@gmail.com>
 <179586936991.3135.11080392761968621173@kernel.org>
Date: Mon, 30 Nov 2026 21:08:28 +0800
Message-Id: <179604410831.6583.1651714186941522401.b4-reply@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796044129; l=5595;
 i=hujy652@gmail.com; s=20261123; h=from:subject:message-id;
 bh=kRKv2nWqxY1EwVGsy0m5Jb25KLbbWfDQRrb7PoT5OMQ=;
 b=8UUO1T1nF6O4NwXIi6ivqYXoODlUA7psbva6Kdm3mdGIUObMSwlqLMxuHl0+1YAfLJ9Y4VQrL
 c9zfF5QAoiAAfIkSRJdRvp3ETruQqmNfdJbGmYF4HEjDi/zD+LZcs7N
X-Developer-Key: i=hujy652@gmail.com; a=ed25519;
 pk=MXiVj6rTyQLjK+RN0A0WiriSkqHj/WJPKnbDVaSWdgU=

On 2026-11-28 12:36 +0000, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 0 · Medium: 1 (1) · Low: 0
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [Medium] The commit message describes a different bug from the one the
>   new `dev->rx_buf_ring.desc = NULL` line fixes, and the only Fixes: tag…
> 
> Pre-existing issues:
> - [Medium] mtk_wed_rx_reset() frees the RX buffer-manager resources only
>   on full success.
> 
> --
> 
> net: ethernet: mtk_wed: fix double free in mtk_wed_rx_reset
> 
> mtk_wed_free_rx_buffer() already calls mtk_wed_hwrro_free_buffer(), so
> this patch removes the second mtk_wed_hwrro_free_buffer() call in
> mtk_wed_rx_reset(). It also sets dev->rx_buf_ring.desc, dev->hw_rro.desc
> and dev->hw_rro.pages to NULL after they are freed, so the existing NULL
> checks work.
> 
> Link: https://sashiko.dev/#/map/216156
> 
> > diff --git a/drivers/net/ethernet/mediatek/mtk_wed.c b/drivers/net/ethernet/mediatek/mtk_wed.c
> > index 0bae252477987..0f215dd3d2d44 100644
> > --- a/drivers/net/ethernet/mediatek/mtk_wed.c
> > +++ b/drivers/net/ethernet/mediatek/mtk_wed.c
> 
> [ ... ]
> 
> > @@ -896,6 +898,7 @@ mtk_wed_free_rx_buffer(struct mtk_wed_device *dev)
> >  	dev->wlan.release_rx_buf(dev);
> >  	dma_free_coherent(dev->hw->dev, dev->rx_buf_ring.size * sizeof(*desc),
> >  			  desc, dev->rx_buf_ring.desc_phys);
> > +	dev->rx_buf_ring.desc = NULL;
> 
> [Severity: Medium]
> Does this line fix an older bug than the one the Fixes: tag names?
> 
> The commit message describes the duplicated mtk_wed_hwrro_free_buffer()
> call. Removing that call is enough to fix that bug. The only tag is:
> 
>     Fixes: 1543b8ff02f0 ("net: ethernet: mtk_wed: add wed 3.0 reset support")
> 
> The stale rx_buf_ring.desc pointer goes back further, to b08134c6e109
> ("net: ethernet: mtk_wed: add mtk_wed_rx_reset routine"). That commit added
> the mtk_wed_free_rx_buffer() call at the end of mtk_wed_rx_reset() and
> moved mtk_wed_rx_buffer_alloc() into mtk_wed_start(). It also affects WED
> v2 (MT7986/MT7915).
> 
> Before this patch, rx_buf_ring.desc stays dangling after a reset until the
> next successful mtk_wed_start(). There are two ways the restart can be
> skipped.
> 
> The first is mt7915_dma_start() with wed_reset=true returning early:
> 
> drivers/net/wireless/mediatek/mt76/mt7915/dma.c:mt7915_dma_start() {
>     ...
> 		ret = mt7915_mcu_wed_enable_rx_stats(dev);
> 		if (ret)
> 			return ret;
> 
> 		mtk_wed_device_start(&dev->mt76.mmio.wed, wed_irq_mask);
>     ...
> }
> 
> The second is mtk_wed_start() bailing out when dma_alloc_coherent() fails
> in mtk_wed_rx_buffer_alloc().
> 
> In either case, a later detach runs the free path again on the stale
> pointer:
> 
> __mtk_wed_detach()
>   mtk_wed_free_rx_rings()
>     mtk_wed_free_rx_buffer()
>       dev->wlan.release_rx_buf(dev);
>       dma_free_coherent(..., desc, ...);
> 
> With only 1543b8ff02f0 tagged, would stable trees that have b08134c6e109
> but not the hwrro code (such as 6.6.y) miss this part of the fix?
> 
> Would it make sense to add a Fixes: tag for b08134c6e109 and describe the
> reset->detach double free in the commit message?
> 
> Also, the commit message says dev->hw_rro.page, but the field is
> dev->hw_rro.pages.
ACK, I will update the commit message and fix tag.

Best regard,
Zhi-Jun

pw-bot: cr
> 
> >  
> >  	mtk_wed_hwrro_free_buffer(dev);
> >  }
> > @@ -1722,7 +1725,6 @@ mtk_wed_rx_reset(struct mtk_wed_device *dev)
> >  				   false);
> >  	}
> >  	mtk_wed_free_rx_buffer(dev);
> > -	mtk_wed_hwrro_free_buffer(dev);
> >  
> >  	return 0;
> >  }
> 
> [Severity: Medium]
> This is a pre-existing issue and was not introduced by this patch.
> mtk_wed_rx_reset() only reaches mtk_wed_free_rx_buffer() if every step
> succeeds. Both mtk_wed_mcu_send_msg() state change calls return early on
> error:
> 
> 	ret = mtk_wed_mcu_send_msg(wo, MTK_WED_MODULE_ID_WO,
> 				   MTK_WED_WO_CMD_CHANGE_STATE, &val,
> 				   sizeof(val), true);
> 	if (ret)
> 		return ret;
> 
> mtk_wed_reset_dma() then ignores the return value:
> 
> 	if (mtk_wed_get_rx_capa(dev))
> 		mtk_wed_rx_reset(dev);
> 
> After that, the WLAN reset flow calls mtk_wed_device_start() again. On
> mt7915 this goes through
> mt7915_dma_reset()->mt7915_dma_enable()->mt7915_dma_start().
> 
> mtk_wed_start() always calls mtk_wed_rx_buffer_alloc(). That function
> overwrites the live pointers without releasing them first:
> 
> 	dev->rx_buf_ring.desc = desc;
> 	dev->rx_buf_ring.desc_phys = desc_phys;
> 	dev->wlan.init_rx_buf(dev, dev->wlan.rx_npkt);
> 
> mtk_wed_hwrro_buffer_alloc() overwrites dev->hw_rro.pages and
> dev->hw_rro.desc in the same way.
> 
> If a firmware message fails during SER recovery, can this leak the old
> rx_buf_ring coherent ring? The same question applies to the hw_rro mapped
> pages, page_list and coherent ring, and to the RX buffers taken by the
> first init_rx_buf() call.
> 
> -- 
> Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261127-doublefree-v2-1-c0c6d3da3b52%40gmail.com
> 
> 


