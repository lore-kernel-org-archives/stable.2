Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.141
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797848266;
	b=ddBRcRMFAgZoOCc9zfjTv7y1OIGy5cgdtl5NLomoFDAaKlYTTyBpMiK5uGsMIDKhLUjS
	 ojh6KPHD7HV3b/PC8liWsIj6IPHRjKCTQntfHXJMzIv24YIOlpshe+NEcn8DLX4kOfOTc
	 pMgr8YcXPaIoWk+qcdArDD43RioB9wbRrAoGFO7paD7yn5R+YFlt+0/jrTbGDVYbulrER
	 J9FhEO17URcFeS0n/Jr67KI2Ojl69JVOMR6Oxug9RWoiK+sFN1OYDWGgkIfgOej4qk7Qx
	 j0zXGI6h8y9GiSHfUdMu4XzwG92IjT1XilskLdRKWFmrn5+QVLk0jLjb36dpiE+x7EA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797848266;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=hq7NFLPTOzspswR6Ou277p30/PWbEdEvyOI+zIGBpm8=;
	b=l5va32nbCQmwRYVNJc/B3snqY1A+mjjP7fjdh6TgG+szPnIlgAUzi+JjZzX77aMHA9PK
	 jWPVnSW0gvkWzYw+1dioEykqL7yZPTsqa63OIea574/4+Uv8ssG5URnE8katLwZDAYBbh
	 5S2dFlhZce3hhcjFzMKEyH88+IwXdgTEYzG7tK5wUEeXhyP6xWfM/xuNDihkgv0X8L42a
	 oLACqwG5GkkDLr7Cfuecru5K108nEAkMkQnH8grDz1eC5P9zVscDGs4tA5YK0wAOFIld8
	 YCIXGPK+ruJffTMpPu9L4STWjo7CF0SoZgUPEZRkqwzWOs7lSi9wE5hUGWVv+LBFWgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=glider.be;
	spf=pass smtp.mailfrom=glider.be;
	dkim=pass header.d=glider.be header.i=@glider.be header.a=rsa-sha256 header.s=fm1 header.b=mrvVkp7l;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=WJj8sPGM;
	arc=none smtp.remote-ip=202.12.124.141
Received: from flow-b6-smtp.messagingengine.com (flow-b6-smtp.messagingengine.com [202.12.124.141])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE43E606A332
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 10:17:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE43E606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=glider.be
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=glider.be
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=glider.be header.i=@glider.be header.a=rsa-sha256 header.s=fm1 header.b=mrvVkp7l;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=WJj8sPGM
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailflow.stl.internal (Postfix) with ESMTP id 147471300769
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 05:17:44 -0500 (EST)
Received: from ams-imap-13 ([10.64.2.33])
  by ams-compute-02.internal (MEProxy); Mon, 21 Dec 2026 05:17:45 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=glider.be; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797848258;
	 x=1797851858; bh=hq7NFLPTOzspswR6Ou277p30/PWbEdEvyOI+zIGBpm8=; b=
	mrvVkp7lDbxKAxJSdJy/QlVaNN+6sIir/1kn/3WGawtWy1mO87FBjmhtN3IVBMbK
	gMxQwXUfr///smUjvK9jLp+qJ9asCsqlJCbBELe7pyz3m8vmTT0HnxX8QhbMGnoK
	o6X9cC1Pg955B5MelvfDdwgWz72NBElIrROaABLji6R7/9fac3ZIaCDIYONL9d4t
	b120dGukqCgdi03fYTFX9ggdUMEs2skl0Fsg8mouM5BoXCSUCTSUCsra3Gxt4j/A
	7gICuHYB/L6YsAvmFVNddUW/5qcL7bt1dbENv/RXnKQGWDija3H7uhEsHvPt/rX3
	NlyL5EqRsl8GJd9hPxFvcQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797848258; x=
	1797851858; bh=hq7NFLPTOzspswR6Ou277p30/PWbEdEvyOI+zIGBpm8=; b=W
	Jj8sPGMj+SHbUfqTPYtSpxZX8Vqs0xQNW7igAk4MeBiEyTlTFj5Pc9bIHXbvl7Wn
	0W61AKu1KKUunazu37G62cbYKAJe5vclpWCRr+E/+b58ovCiyxLBHMmdQ8Q20RuZ
	oLbqrDJzDDjofehjMNyTAh1ia1y+o25fAM6227BKl0jNFl7zFDSQjvQ9LOalGOLo
	EDAiJ72R9VEvMKxg8U06hPHxbq77h+RYgtAFEackDUQCnMJWDrCkRu84qzRN+jk9
	0XRoZgup2I8/bExWQw5QMgHZd29YWpe5L9KEkL41EWIatDc+mMXzGNVKqg2yAAfw
	iiEzZfoUH6ApYBpZ8x7MA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=glider.be a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797848258; d=glider.be;
	mf=PGdlZXJ0K3JlbmVzYXNAZ2xpZGVyLmJlPg==;
	rt=PHN0YWJsZUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:EmpzkW4DZQF8mp7ZR41ODciP0nLMxDH5c4CiIiBHhYG4C2L
	oHQGCSpyJ9nThy8QhC4UbplN6Wz7xRDzstzt3IuhGfANYB0t+ZxsKB4wdFv+DbGl
	tllGWX8zQaj+53v5BXjodht+N8/mvpWFnrfpn5+Ezjbm1uezGtHxVTW0PwbZ3Zkw
	AgfGWbjdsasx1ReP6kgJEEyYNPffQD4dM3H0UtwrNDtphmw6GowV+umnDrpRU+te
	ILnM524J7n5D6n59q2PxvpMivffnfbNmwg04XJIhVBxablXGMGNWs05jqcq+LuaG
	4nyuEQUMGIZxmXf6jTJTzYRNEnKZTGepbj2XTQw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:gqXynPb0rHPkA/hjvb8pNSDDs6qw25mB000vBaOrPUQ=:/uKAFl+ZpQ7MzSCmMHbIuILCqD9PVWbtxS+odUKAWgw=;
X-ME-Sender: <xms:vfwoa9yWTIg0h65dC7s4GVTW_vIV1rhR3txXfXZ_-_VJNavInp4iag>
    <xme:vfwoa4G3hI5a-FaXGnwNOo6V253bOg1Zwoyv-Z3FdJCIuUpZyV0BEJVnnTFLzMkeL
    mhjfAoutquPg0_znGvA-Bf_-8cyMIQF9oUleI_RwAYKSV70GrknMQIO>
X-ME-Proxy-Cause: dmFkZTF6QS9IQzhjVyEhPUgjb7mji8DEtFtckMbzgHKV+0XZA5Ghn0vcYbJuszipEBpRWy
    jAonHSypwCYlvrH/rg1D+QifwPe7+aiDO42pN3dyx4fhEzCVgEC6WfQVc9/cxOm/RpNQxI
    1JdXzOe5kVykgq8cs5V6qCswcLdrEKY5RjTYIiEOQUxtMGhwEeSZyCQ6nreXTGCStyBixR
    G75NWrUH1GjbJp24j7UaNHQOjG8ihuZ3Au7RLQYAHz0qRAm0fRQDU+4oWxmvwtUMfPCDxw
    Q6J/QRaHR2Um4IXm7dOxb2gpG1FnGuAvwVbmxkHSzCODFSMCiZMA7J3FC+fhaE8iFLKZZU
    YpsLKyHnQv7XCixLpdYng9sLmk1nReSaiLuIZmLDWRbxKPrUnSRy1rgCVJJRmA5ZHX60gm
    OokQn9oO/JyaHONNbNimKMOBbUfXLLdOINrtKiJ/ejCnEl2rXDR+8qvCao1W671CrCOFlB
    +XovEH+EOy4tniZSjhILKE6petcN9unvo1SornsXVZMMbNVK211S0OXnM+Y/A0lTk0VGw6
    U9TQJtYZiOFK2MxXGSn1ffDE88OBO3o+wU3/nKNFfcOI4phb9gSNo6/z3iCJRY0iuYqgvP
    Xdv3gVYPzMU4aaLD7YQ4EVejpcTh4UJAjwFJ4rDcLi2hhvrHC5EmV0v7eOXA
X-ME-Proxy: <xmx:v_woa8ZZLRFC4F5dM_5sdSRAbnRuKHHxoTGS7P0tEhLTxF13ldevVA>
    <xmx:v_woazOIsEIN2mOe-zJOsvYPbEW2aWqRK9zlzfk9HIK00tBpGc7kXw>
    <xmx:v_woayUJ3ZDtkYGoXS5fLzhKmdqbyLLYSICLbXIV2aXj0wTurn0Abw>
    <xmx:v_woawJgHvtWjL5JAohJrpJxgxzYn9SqF3Kc7UVQiceVkh9wePDhKA>
    <xmx:wfwoa9pi1BZXts2JxP8VXVatwbLv5K4I5myTatP_b_15gOnAH1A4dKMS>
Feedback-ID: ia0f84a9e:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 8ACFDF8009C; Mon, 21 Dec 2026 05:17:33 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: AdRK9-VibHDR
Date: Mon, 21 Dec 2026 11:17:13 +0100
From: "Geert Uytterhoeven" <geert+renesas@glider.be>
To: "Quan Sun" <m202672221@hust.edu.cn>
Cc: tiwai@suse.com, "Kuninori Morimoto" <kuninori.morimoto.gx@renesas.com>,
 khanh.le.xr@renesas.com, peter.ujfalusi@ti.com, briannorris@chromium.org,
 stable@vger.kernel.org, linux-sound@vger.kernel.org, lgirdwood@gmail.com,
 "Mark Brown" <broonie@kernel.org>, perex@perex.cz
Message-Id: <7e991411-5be1-4f69-9695-2bc2ee66a3c4@app.fastmail.com>
In-Reply-To: <20261221092433.3016793-1-m202672221@hust.edu.cn>
References: <20261221092433.3016793-1-m202672221@hust.edu.cn>
Subject: Re: [PATCH] ASoC: ak4613/ak4619/ak4642: use the saved regmap in system
 suspend/resume
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

Hi Quan,

On Mon, Dec 21, 2026, at 10:24, Quan Sun wrote:
> The ASoC component suspend/resume callbacks look the regmap up through
> dev_get_regmap(), which is a devres lookup.  The component is unregistered
> from a devres release callback, after remove_nodes() has detached every
> devres node from the device.  Since these callbacks are invoked from the
> card device's PM ops (snd_soc_suspend() -> snd_soc_component_suspend()),
> not from the codec device's own PM entry point, device_lock() does not
> exclude them from an in-progress unbind.  A system suspend/resume racing
> a codec unbind can therefore pass a NULL regmap to regcache_cache_only().
>
> ak4619 already keeps the regmap in its private data, so just use it.
> ak4613 and ak4642 only kept it in a local probe variable; store it in the
> private data there as well.

Thanks for your patch!

> Fixes: f9ae17ba97e0 ("ASoC: ak4613: Implement suspend callback")

The resume path used dev_get_regmap() before, so please add
Fixes: b07570628471777a ("ASoC: add ak4613 support")

> Fixes: d5212d2d50f3 ("ASoC: ak4619: Add suspend and resume callbacks")
> Fixes: a2ebd58627e9 ("ASoC: ak4642: Implement suspend callback")

Likewise, please add
Fixes: 4574cd94a717eff3 ("ASoC: ak4642: Convert to direct regmap API usage")

> Cc: stable@vger.kernel.org
> Signed-off-by: Quan Sun <m202672221@hust.edu.cn>

I am not familiar with audio lifetime rules, so no more comments from me.

Gr{oetje,eeting}s,

                                                Geert

--
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                                            -- Linus Torvalds
