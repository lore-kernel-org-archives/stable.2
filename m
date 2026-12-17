Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.147
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797513990;
	b=XocZFt0s1NfopIX81tTx/XcsjGlWugxrHCKlWadiiAj2W4NQj1rgF+Vls58RVjTg2aK7
	 Cs0sm5cFtCn6KChIAa3vwMF79+OLZ+hkdcR5NDYvgkFz2qupGr8UFg25sZEF/12aSn0Qz
	 sUljPx0l19v+aOfr3LFuBMmR5GDGApLU8YQICXTPe5XACa4no/z2glwJAZKAFjh5QuFF4
	 tiAet8dRwZ1n0UDEKM9dTK/1GVQDF5O9QC2CBtidQhQpYY0ZhyBM09VOZmkr5EPrX/rYl
	 N32pGrdhgWwASa9C8QfZO/A6BTnuOXmz/l6m3PRff4CjgNCNAv1HgC8NE6c4ah6iiuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797513990;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:Mail-Followup-To:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=eQ58RkGPhcR7azB6iCiOOi59/YSx/wfGnxxddjTR5+I=;
	b=TKgAOQDK6K+z/vCdAuHalD6cvX4tVUYsMhmhW5qoBA64i9dnjv+UVG43/e/CRagcfYTe
	 KFXZyTPwOFfHux0dOdah+vSykPKDQUyKCAQr1v7Tto6yatgSg2Z2QNjc831xJ5izoYyoc
	 W7Kd0KHy1abEYkvzXDdBHq5uo6gAdCGC3r1MZ2r9cIA6JJFBPN5mKx083bIl3Iv3brvxq
	 xuKfJoz8Q0I/hfawHvkxChMUh+BTth4fFX4juupu8g2iqoNfLFcShHGmtnghVAV+4xSGS
	 4DGQ2IDZxWLk19Z/nzCdOnbSMpDAbzdppRslE14vRUhYQ46VAm5YrsjcaPVVkHtDtNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sakamocchi.jp;
	spf=pass smtp.mailfrom=sakamocchi.jp;
	dkim=pass header.d=sakamocchi.jp header.i=@sakamocchi.jp header.a=rsa-sha256 header.s=fm1 header.b=keFJPvBF;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=AgFkjVz+;
	arc=none smtp.remote-ip=202.12.124.147
Received: from fout-b4-smtp.messagingengine.com (fout-b4-smtp.messagingengine.com [202.12.124.147])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F41C606A323
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 13:26:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F41C606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=sakamocchi.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sakamocchi.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sakamocchi.jp header.i=@sakamocchi.jp header.a=rsa-sha256 header.s=fm1 header.b=keFJPvBF;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=AgFkjVz+
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfout.stl.internal (Postfix) with ESMTP id E6CD11D00127
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 08:26:29 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-04.internal (MEProxy); Thu, 17 Dec 2026 08:26:29 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=sakamocchi.jp;
	 h=cc:cc:content-type:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm1; t=1797513989; x=
	1797600389; bh=eQ58RkGPhcR7azB6iCiOOi59/YSx/wfGnxxddjTR5+I=; b=k
	eFJPvBFF88xFZuu1Mxzsj9cmOmwNQLODsldJjoYPOOBxvH0GkeXp8TSu7KYhCHHi
	9KVbXhYwcUvj3XtXe30BuRdKI6poS7uNCSEuNiypP6T81l0DGEUK7Ns3Z6nTwR73
	11XejJnDgwDpBRYATC53eG24vUM3FfxjVe+M0IhDox3kDlsI1lDcXJ8458ja7T3U
	G6geJUW6hTuqVicyuTb2Ge97OjLdbf6Y9wSOgs6WNauttnD40CwavwaAcaotb/gV
	+NqcUAr/COFXgYYa1mU/PjMs3+hSb3lkv5usHsJjzZrfh1OY61jsCJtnLayADBfj
	ACD8UHi3PhDaAi2PUxBdg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797513989; x=1797600389; bh=eQ58RkGPhcR7azB6iCiOOi59/YSx/wfGnxx
	ddjTR5+I=; b=AgFkjVz+XkVm3EuaWa7kChWmjKYJG5nx14P5OvaCno0OiK8C+6v
	cJolLNmUKIaLMk/aMTxxm1+jvmOafcHAl4mwdyigEVcqr2Os1a6hZtZS5MDhR3lw
	rgS7xDcyp+tB+s+3KkuY5/PLYN4T/d3dLSIS6bb+Rhr+H+29lef/7HjoObiEJ55R
	wdP+QsSrTyCKq2gHW5mfi/BpcBR2qlMFqyiyzxaIICZPzfPQ1yfCoR/FavsVS5VV
	Yi6twhJayCRlEc73BaWnLW2IMpm9diAz5jAdFzHrhfP7BTvhpKlr6UxPDjIgjnyn
	Fzgq9ZbRPQaU7zXuAmAAcLHe8Upicp39sKA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=sakamocchi.jp a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797513989; d=sakamocchi.jp;
	mf=PG8tdGFrYXNoaUBzYWthbW9jY2hpLmpwPg==;
	rt=PHN0YWJsZUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:gdaLsjMgJsFd0FbX8GdiuvfoglM+ItzAeYERPXRIQ0GwdRV
	I3Xvs5niH/8b22GRRiQC/7OUi6C31LvyOaZ6ps2o1+iAlImpB4SipaRbvidQnkb7
	kYAXafuQYvC2N7OQnSRYHENHOaWpPTgTrcMR/35hAUK4Ml03ZQIFGV+IXGNLMleV
	REOOzoUVzck+pmgBmn1r3w6gZTMQLkA8hicFr9ExkLLEqI/bzHcGr7UXhofY88GX
	WL8MzfLWSxWo/Jb3sPajxeaYujv065WsbIZeedk0pn18UGDvmbNwYm0/Q6lDPyQm
	b/LL59goCmsTKUn7mkk8Dkr1LnXwOXTo0drLy8g==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=13;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,mail-followup-to,message-id,mime-version,references,
	subject,to;
Message-Instance: m=1; h=sha256:CiZRS+GaRfqL+ExAIv/ER6MqcGLV3QNYAcF5XHJRST0=:l0/axrcrY3lU7wtO0rwKK4pIswAnqMxz920LWI7M/to=;
X-ME-Sender: <xms:BeMja3WcKj_Sem8fCa4YuO7QrRz4DzpJR3U4WiK3asZYI7EHkkBAzw>
    <xme:BeMja7AJKC6_vEcc1wp9VivySumv2xQC3yd4yN3o8Ioq_H75sztVnYjYLKxtvWD5Z
    i3pW1-kvdv6ykNQiAZo1l3lfVmEnUQ25qagoFXeKLccLHysV4Ob-Jw>
X-ME-Received: <xmr:BeMja25T67UZgz5HAIENbYLlkNPi3eEIMRfIoKMeRAWyDdepCq90rrEozoAIGAdbj0x3sxkzXVxouLnjPqMC_I5C867w>
X-ME-Proxy-Cause: dmFkZTGUUwXmjedH0t1fS6r1NwtzQtS68/XPVOV7t4Dv6tSVurPgzZkO5Vqxfe8PqHPrIx
    rKqbPv+oBmdJZXNDN2JzMngq704B8EzgqLXpD4J8Ir+Jxx7cfmQQdPPi9YtUFZzXYuyvLw
    aUbfCW0/QxQKnLB5tQYKstTcoPScogNx80UDkyokLiynEeNBH2ockIUTI3qgD6TBn/Kjrg
    pSc6+A9Dubn7wNEm3U/JwqQxP91xhasG12qhN3Vh2ggugIAQsFm7oPBeun055lBZyLoTzJ
    iEWgKLjx1OCXQA1VkeYuZVTfKK3Rxu6ztyaTlM19OhPhhrS49OoVXG9PpziOLDSI3BMHho
    yv8bEcyK6gtuwAXbVCIvhaoxjLaSmaS5B8bw+Dqmi7XcDqQMfcZpSncB81k05fxiUZ2X+L
    1tdS0ftGfICZPjvX8Yl0/qUKdGNa/kQNj9+KuMmN/7DFKByW+w037SePGRF+qUJZHUKhjh
    mw8K18lv52Vrd/AkngpKJscCPVtMzjE03UEcWEVqFjzY1UillwDCP7CIzCqPsZKVeDf33I
    TzaJ/OJYJBSTxXcAenXb3Z1iDrQht11IZ6yp66k+ixjihXXzhS6UTIgtBKyeWJmTJv3mix
    kpOoXlaUE9yaYzN1R60G5sAH/+wtPKBAp/+sZyGmjbGM/2AZWcy9Bbsg5anw
X-ME-Proxy: <xmx:BeMja2xAvEqrExfFoIcb5Fz61CqBy2sIoZZYoYgkuua1gjY1ucVZFw>
    <xmx:BeMja9wIq6KTgJ3nnHlTM-vdz7yJCEWFbYM3OlCGI_Rkll_haEKXSw>
    <xmx:BeMja-yXOWW8UUzyTvN3azp8FQ5J0yqe0JTpAnurNowuL65aBnbgVA>
    <xmx:BeMja3Z0qcJtynhUmvhSjoECeui6kVFs-PBU015C7dcfAhBWUuuxPw>
    <xmx:BeMja-wqNkNnX1E-YDfe4EBvWNFaGRZKwe1Hu5DtwJdLgLM5QgtVzKYA>
Feedback-ID: ie8e14432:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 17 Dec 2026 08:26:27 -0500 (EST)
Date: Thu, 17 Dec 2026 22:26:25 +0900
From: Takashi Sakamoto <o-takashi@sakamocchi.jp>
To: Lee Jones <lee@kernel.org>
Cc: linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH 07/10] firewire: ohci: Cancel isochronous work before
 freeing context
Message-ID: <20261217132625.GA164031@sakamocchi.jp>
Mail-Followup-To: Lee Jones <lee@kernel.org>,
	linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
References: <20261211095650.3293141-1-lee@kernel.org>
 <20261211095650.3293141-8-lee@kernel.org>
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
In-Reply-To: <20261211095650.3293141-8-lee@kernel.org>

Hi,

On Fri, Dec 11, 2026 at 09:55:40AM +0000, Lee Jones wrote:
> Closing a FireWire device file without a prior stop ioctl calls
> ohci_free_iso_context(), which stops the hardware context and frees the
> DMA descriptors and header buffer without cancelling base->work.  A
> pending or running isochronous work item can then dereference freed DMA
> descriptors, a NULL header pointer, or the freed client context.
> 
> Call disable_work_sync(&base->work) after ohci_stop_iso() and before
> releasing context resources in ohci_free_iso_context().
> 
> Fixes: 5390813c34d7 ("firewire: ohci: operate IT/IR events in sleepable work process instead of tasklet softIRQ")
> Closes: https://sashiko.dev/#/bug/linux-0c5cd604-ac91-4eff-9f79-d0184ce723a3
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>
> ---
>  drivers/firewire/ohci.c | 1 +
>  1 file changed, 1 insertion(+)

Applied to the for-linus branch.

Sorry, but please repost the remaining patches, excluding the patches I
have pointed out, after the next merge window closes.

> diff --git a/drivers/firewire/ohci.c b/drivers/firewire/ohci.c
> index 5300623a6284..2b4452b3ac70 100644
> --- a/drivers/firewire/ohci.c
> +++ b/drivers/firewire/ohci.c
> @@ -3258,6 +3258,7 @@ static void ohci_free_iso_context(struct fw_iso_context *base)
>  	int index;
>  
>  	ohci_stop_iso(base);
> +	disable_work_sync(&base->work);
>  	context_release(&ctx->context);
>  
>  	if (base->type != FW_ISO_CONTEXT_RECEIVE_MULTICHANNEL) {
> -- 
> 2.56.1.987.g2ec0ab4260-goog


Thanks

Takashi Sakamoto
