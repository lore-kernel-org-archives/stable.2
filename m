Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797246282;
	b=D7muvrTB5ueVorEIs08xrajv6mLqeg1z+58GmqMXevfHA6M5VXnawuAUM40jdvZ/v5Qa
	 ulAg1+neNOhURDVxbkMCpaLmV0Vy5QoD/iMuq2vWoXj/yPjYm8BDrTwiEFoTcKjwGyojW
	 oJ6n//TPdnpYMFANg+gL5SGwphlfTjYPixH6YTTFfX0vo6D2a3ViQKEDwAgiMF/X1wpju
	 z6iUT/Eg3wBgo8a68BphexjoT2AmuC77pZwhWDazVSeyLutav3EK7SRwHeUiF5JBDFoSy
	 cxLpTsr8cQVfn/xlJ/FeGg1iItfsxdkxREHp+q4Y3dGdJTRHJJwU9tCfmwpAcOte+Ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797246282;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=58gDkJo8N+Yx5OLMdDjX+YWJu1iSNQVKA/E/fDvc+xo=;
	b=ZG9uJ2NzbymMQs4lNQm4v5SgfCWIsizQLREsUjTwsGNdjRDJAwGKqtY+0K8uPhQIz5r7
	 0SodNpS5TInS+LwZxGjzc7eWaSSP32v64z6AiALEa0QRPXGTc1IF6DmlBMpFfvtZddDLE
	 d6t8LmenCdxJIJr3DBdexpXYvvGRq0sgq/Vo81vbTRZAMYqf48a2io9oykoUmSuepLLv8
	 wclanMzNrPopTJsqpcttnN9XM3Awgd+KaJl2/4Y1t/GKupSTeAmjxFSihwX5sAIpPv/3X
	 Q8GTyjDGCmUeEG5jLDB8TwBgxJaWGrHlfFajs+Do1+i0SgPAsrBykshm4V/WultIypQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kroah.com;
	spf=pass smtp.mailfrom=kroah.com;
	dkim=pass header.d=kroah.com header.i=@kroah.com header.a=rsa-sha256 header.s=fm1 header.b=qU6SdnHf;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Dqtl+JZ+;
	arc=none smtp.remote-ip=103.168.172.148
Received: from fout-a5-smtp.messagingengine.com (fout-a5-smtp.messagingengine.com [103.168.172.148])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58F3E606A32C
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 11:04:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58F3E606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kroah.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kroah.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kroah.com header.i=@kroah.com header.a=rsa-sha256 header.s=fm1 header.b=qU6SdnHf;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Dqtl+JZ+
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfout.phl.internal (Postfix) with ESMTP id A00CCEC027B
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 06:04:41 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-01.internal (MEProxy); Mon, 14 Dec 2026 06:04:41 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kroah.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1797246281; x=1797332681; bh=58gDkJo8N+
	Yx5OLMdDjX+YWJu1iSNQVKA/E/fDvc+xo=; b=qU6SdnHfr9O+YOzsVIaP5cu00S
	Gjcd/onYzYOczr2lMqxM/rjyAYglccndlc64UpvgX6m17YgGsnnZII/8DCjcsvSq
	5WW4WhTvybgrbPk+L+ZfXxFkLWWuCudo9tA6FvBBMiUL6PjaHix3jVc+eWyt2xY4
	IOEONfj4BTVsg8oCXzWoIzTSMX9zAFESbMTXFNmJRkIbcfK3NfrFxHj1VkmRy49J
	6/R1q6+hWz2FOU4xEsSLJzB1ZNmH2t7xSQgweAZ77jNazFqUsWT0n2cVJ161PNsG
	iDB0wRaDPwdGXv947apmOJfDDCLw0c37B1pKphxisB0tsj4TyufWINVUt+rQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797246281; x=1797332681; bh=58gDkJo8N+Yx5OLMdDjX+YWJu1iSNQVKA/E
	/fDvc+xo=; b=Dqtl+JZ+1OR1AifijA3Sm0TQmNT3EM1PGH8z8foOTTFvdy2Enaa
	TY6d7KWQ/OumDjkwpNmXDj+YiWb1uMlmwauxNGHUg95QygrkCeyKQRktZBQz2seY
	W4qto1GSgN8VUnI12KXokCETNCFBdyx3DVHKI2mGuo/vVSBw/6L/LPILsx0rtGBS
	4N+0ewmEZRDZ9HK1nhGEDpFlQPPXAZR+nHfFOwuOspmIBK0qS6wW3VkPBphNzXJ0
	FKTlkJdXkZDZw0R5cgsnI2CdwTFy+KQiUCzNFI8r+EHec6E1/huwhb1CEj7H3tRX
	XzgkYpX+X161BZ3f6tHarzvS6qxMoSjqXhg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=kroah.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797246281; d=kroah.com;
	mf=PGdyZWdAa3JvYWguY29tPg==;
	rt=PHN0YWJsZUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:SVs5UnPIGOIwuqu+Mkzp/uKsDXahJ4G/35/5S3R/UeFuAiX
	qLWfI9W184ldPiu1JDZnFx0e0tJ+8m+wSfOrZdAltA6kOrCu26jfk1yVXeG8Mjkg
	k3QddLvOdGgJ6k6Zsqcctfz5O7KMhEnXhgQl2QmOUchQTFZ33GgCJj9AceazHjYc
	RWoV411XnkbAqE1k4l79U1/z+MZvImQGdZLLUyKEf/pxkvbbTIW77fPmyS9cVbK3
	KMcRauMFpy2NjEvfxwHK96MzmjObHt/kZCkjxc5mHH4uxOhFL7hRA0ag4Sj7nEQ+
	ltEVqGN6G2dSsvAwYCeGVUMI8dL2T0DXkhsosOg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:lW6HrMEARSupweFv5ehWszGtntO4588bNWX8QD6yjQE=:fN86DxgAhA5zvJvxAVfuRZjhuyX+7VLpUIoYpmN81qI=;
X-ME-Sender: <xms:SM0fa5AVFcc5O3itvUvD63_WCsCCg20-tvnu1uVLGdfex8jIy2f2Cg>
    <xme:SM0fayaqFeyHBmz8QU7RGvpWjEDS0xNtE5HgHNDDS20RqR2DzGjVE5YZ3P8WllCF5
    R2ujTFBk6REYob38841CU5gmNDrIE04_1dWmFd8JkA0vml_ag>
X-ME-Received: <xmr:SM0fa-zhhZwXoZ_s569Mxj0RyEWVq4E3Fgp3RlqwZuK66pT8iyv1GKZnKn0fz7l_FnZLNY_pM44hagvgbfUEaBEp>
X-ME-Proxy-Cause: dmFkZTG19Mr39qZRlNFMkNTAjw4D9lB32THO2Utbr6CyFHShwBYWGpS12gCYy2FXz3EDPo
    +K4hZf8BQJJqieKREGECyL49NLNrq8+jYI5+Y9759ylfOUGqq7gmrwZhPNC7i9cgeTsvzP
    xMAU+KbKgWJv+N+WsiyCgPF8JX2gwYW4x25WX3oNzySlO8szJGF0vhoujiNhaoK2i/8sf+
    UCNQ3WdsvcOVDzrzPRpteKVgNn9o7BBCBOA/CpJ7mM2oeQPJDQSjdMbn2RKkvdTEL+a1q6
    yJiVlP8pJkQ0J4rUKKCCBR+7/fL93fqAW2Za5nEZGoHjcfFp2BYKSK5EQ12sLx3e/RqNTr
    LWgl+vheFn8zVpm1oXmeaHA9hlGSzaErzZ/P1DbpN26BHs2OlPHM3aXql7Ohm/yJVHoaCU
    YcAOcO1IgjF5t1ytzjYmtIsU8mQn9e+tV6Sbm+5AIqGuklL6xy/JujkY8YrcTotOlcPCYe
    LOOOISUBuRXVjRSmRUYII2tNH26fE5hVeKba+9cnKJNBFrouY3jrt/46plIlfiYeOYh3ni
    3CEaZBekEFQwYpryH7xWLgyjgpGI02+WLzB2UvbhSnEI4NGfcTo3XQj05og628BJBtYNfK
    tJtwI2u2ySoBYmppASYMn7Vv7qpaVcGzQNstn1gHWpQGjmcSB1dU2P73onnw
X-ME-Proxy: <xmx:SM0fa1d3iquL6csMsTnS4ICRQwSiTOVC-E93iY9Az40XvFk2WAuO3A>
    <xmx:SM0fa0J4mSNBTPsccNVUwDaO5ihz_hwe4KQapnijT4E-pbWfGceiuA>
    <xmx:SM0fa-2F6AFaQdcZTX0xSCtVep87m8gGWQLuJE8BYRZQAKeDZTY_YA>
    <xmx:SM0fa9a9UWI19YE-8UJvOW5hSF2sT_V7x4fOSlLVpcNCVeO8nZGnqg>
    <xmx:Sc0fa22_qbE6TdRxf2tHTmBahWWIwtGx0TwnC14WVqdtiXhVP8SCslE_>
Feedback-ID: i787e41f1:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 14 Dec 2026 06:04:40 -0500 (EST)
Date: Mon, 14 Dec 2026 12:01:04 +0100
From: Greg KH <greg@kroah.com>
To: dickson.wu@certik.com
Cc: stable@vger.kernel.org, tz2294@columbia.edu, axboe@kernel.dk,
	hare@kernel.org, shinichiro.kawasaki@wdc.com, hch@lst.de,
	linux-block@vger.kernel.org
Subject: Re: [PATCH 6.18.y] block: unpin all pages of a bvec in
 bio_iov_iter_align_down()
Message-ID: <2026121432-anatomist-riverboat-7d7e@gregkh>
References: <20261213-bvecpin-618-v1-1-a0a59e3054de@certik.com>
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
In-Reply-To: <20261213-bvecpin-618-v1-1-a0a59e3054de@certik.com>

On Sun, Dec 13, 2026 at 05:47:38PM +0000, Dickson Wu via B4 Relay wrote:
> From: Tal Zussman <tz2294@columbia.edu>
> 
> commit b91a661514f3a3ce5add42fc1f2eb17b61eacaca upstream.
> 
> bio_iov_iter_align_down() drops trailing bvecs with unpin_user_page(),
> but a bvec built by iov_iter_extract_bvecs() can span several pages of
> one folio, each with its own pin. All but the first pin leak.
> 
> The partially trimmed bvec has the same problem. Shrinking bv_len does
> not release the pins for the pages cut off by the trim, and
> __bio_release_pages() only unpins the pages bv_len still covers at
> completion.
> 
> Both issues occur only with a logical block size above PAGE_SIZE and a
> large folio backing the user buffer. On a device with a 64K logical
> block size, an O_DIRECT pwritev() from a hugetlb mapping that ends 16K
> past a block boundary leaks one huge page per call, whether the
> remainder is its own bvec or the tail of a larger one.
> 
> Unpin all pages of a dropped bvec with bvec_unpin(), and unpin the
> pages trimmed off the last bvec as well. Move bvec_unpin() up and split
> its page count into a helper so both sites share it.
> 
> Fixes: 20a0e6276edb ("block: align the bio after building it")
> Assisted-by: Claude:claude-fable-5
> Reviewed-by: Hannes Reinecke <hare@kernel.org>
> Tested-by: Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
> Reviewed-by: Christoph Hellwig <hch@lst.de>
> Signed-off-by: Tal Zussman <tz2294@columbia.edu>
> Link: https://patch.msgid.link/20261009-blkdev-fixes-v6-8-307939c387df@columbia.edu
> Signed-off-by: Jens Axboe <axboe@kernel.dk>
> [ adapted to 6.18.y: use range unpin for bvecs spanning several folios ]
> Signed-off-by: Dickson Wu <dickson.wu@certik.com>
> ---
> 6.18.y has no bvec_unpin() and its bio_add_folio() can merge
> contiguous pages from different folios into one bvec, so the helper
> unpins by page range with unpin_user_page_range_dirty_lock() instead
> of unpin_user_folio() on the first folio. Page arithmetic replaces
> nth_page(), which this branch lacks. The fix is already in 7.3.y as
> 2bfdba4243ac.
> 
> Tested on v6.18.67: allmodconfig W=1 builds of block/bio.o, base vs
> patched, no new warnings. Under QEMU/KVM with a virtio-blk disk
> reporting 64K logical sectors, O_DIRECT write/read round trips at
> 64K, 256K and 1M pass on both kernels with balanced GUP pin counters,
> and the gup_test PIN_BASIC_TEST and PIN_FAST_BENCHMARK cases pass.
> The hugetlb tail-trim leak itself was not reproduced.
> 
> The backport and the test runs were prepared with AI coding tools
> (OpenAI Codex agents, with review by Claude). I went over the result
> before signing off.
> ---
>  block/bio.c | 29 ++++++++++++++++++++++++++++-
>  1 file changed, 28 insertions(+), 1 deletion(-)

This has diverged from the original a _LOT_.  Why is this needed in
6.18.y at all?  What bug does this fix that you are hitting that you
can't just update to 7.3.y instead?

thanks,

greg k-h
