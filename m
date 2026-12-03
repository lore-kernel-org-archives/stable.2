Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.155
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796271628;
	b=3oaRbIRB5BAXV9CodOvmz8nzAJd5yqF0l1Ny0q7Fkbyf6CgAk/Md56UR3pUIo30uMl5J
	 QIKqI5MMOmhrncwMdN/K9MoFq6GASLguL0jlaPGVzPm6lMVGWvzWMwXGaQLEG+H+rxDjY
	 oQbbsmzwQUBrWThRQqiFcgPZVLNgC10SovDuYruabdew0vNvoTfX80ybNx3wfh1pcdayz
	 uyRyFvVDQQ/YOPqMgPSmx9hee16svW/6OAvMn91IQluLl0Q0LQe2NKX7b48Gt1qHdV1y1
	 W3MxCpH1KixtsVNa+Q9qEt0vtm/PcKTf42dNoBA6Q5ZYfmnuvxXFKYMO18aMO7sz11g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796271628;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:Message-Id:To:Cc:Subject:From:In-Reply-To:References:
	 Mime-Version:Content-Type:Content-Transfer-Encoding;
	bh=iQOzfUxo2DWMoOtLvxBZE8UrLAjw7onkZwnvVSopvqw=;
	b=rmWJBl7QZfKwsLhif09T1jSLZ4RmCPKdD1ylZ3Tln5gX4pfLsqBwO0NajKpGJ+PXIq5t
	 ElGVjzZaVkVD5n+3tF8d4F9UppUsEFO3vEF/fS3wS8k/KQ1Xw+pA5ssaBYxuAyZ47Q4yp
	 oN1nCgtzLIer9SlNzXkqaNxcWFQVOBsu6VIdNV1RjHJ26x3aPl6DYgVNUDu+7rhhrR7NP
	 7jnEf1tiyXLrIrIStsErZCByCjBwUP3hwh9WU54xJshyUK9cdTN5OU4oQJT/7r7IY1seP
	 9Dw2y3dIVA59AkRwHmtgfjc0IVXVuGwRjpYC6tc+icJA/SHKkprXPHh5ImRHY92Q6ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=flapping.org;
	spf=pass smtp.mailfrom=flapping.org;
	dkim=pass header.d=flapping.org header.i=@flapping.org header.a=rsa-sha256 header.s=fm2 header.b=YnJywA0Z;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=QgP0y99X;
	arc=none smtp.remote-ip=103.168.172.155
Received: from fhigh-a4-smtp.messagingengine.com (fhigh-a4-smtp.messagingengine.com [103.168.172.155])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61A1A606A32C
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 04:20:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61A1A606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=flapping.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flapping.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=flapping.org header.i=@flapping.org header.a=rsa-sha256 header.s=fm2 header.b=YnJywA0Z;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=QgP0y99X
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 74D121400187
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 23:20:26 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-04.internal (MEProxy); Wed, 02 Dec 2026 23:20:26 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=flapping.org; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm2; t=1796271625;
	 x=1796358025; bh=iQOzfUxo2DWMoOtLvxBZE8UrLAjw7onkZwnvVSopvqw=; b=
	YnJywA0ZFJLnB/+ld4NEXObNFFRWUcKp0ir0T7bofelOKbKImsFJ4ZuZtiZjcFOw
	wubikVEp3ZK5fUGgkFJZvUkxIDlNY8BsunZmY2TTRlEuDxmFxbN6HOH7Sqbq4CQ1
	ns3Q394W7OQxZkqvkX2XgTHLqCCeaxxAUSZ3iqG/J7CWqdyxymoo8r/YYHhmsNqX
	AmfU9TgpCgAxM6bl5KV5HrbocpqyfrEeBqEFI8OExlUIHBfXkTaxAQ07QpcedmfM
	EPNrY6RWSHpTZKGyqRZejWf32p8Bor09t/MVEaF3embzTGEMnbxIQLx3MnOUmdYZ
	TOi+k1dPv6iGMRNc/bsGzQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=1796271625; x=
	1796358025; bh=iQOzfUxo2DWMoOtLvxBZE8UrLAjw7onkZwnvVSopvqw=; b=Q
	gP0y99XcY0uE51r0NHq6velDmNulSvtTku/iWCIrwSLZ3My83tWS2W4VRW/X2bkK
	a+9nGWqjGn+vDNDR91tjVXsNwV/I/wgRSIQnfkA88QGOFMuai3jlVGGq5CKGjfWe
	nAz/a4vZIXrJRGrkDcqxK+dryHW7v93AXJraOg6hBFIlG0LND/6gHLDVFKN1WLN4
	H58UtreMXp7TBFdCKqcrmsgLjL+CDqa7zlnZLHem/DP4vKr1cazDq5Bdtc2w/raZ
	BA9Jg1rHk23FXfKYXqDtjWHYht/8MfRP/0VC9BPp6WJuUHEEPawHT7sexbwS7R0J
	2KE4Q3U7P4WE+gE3RJ6Xw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=flapping.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796271625; d=flapping.org;
	mf=PHRvbW9AZmxhcHBpbmcub3JnPg==;
	rt=PHN0YWJsZUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm2:rsa-sha256:Ww9J0z3e4LAlgkmqpKjZWQXZMfHhDv7Clrtr+ZCN0bP8GgL
	fnS3CqXmjSvJfSO/WuO5onev33lPB9NVbtmdWR+gPj5Tk1gB2E4cvezDOxAZ8j0J
	xJyNohU0tb5n+EVsgxyhZj6kQA43/unKBCMTnu0YpKApdvd+6pq9ZDdOjIRfrqv9
	MauWqLoEAq60tr4KZPByt/qgD9q8ippZVKIU6OIU9roruBfobUF+ckPvms+Pnqb4
	y6HolXo+vPa4ec80yroNTvKfBKamXG8DhAxj6Pg9mKUeWBW+asI6gqYLJlypahRK
	7xKLMRtlaQxMip+fG5ZBEsJBiPlgoHIHTmqwGDQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:TGg2VQv3UD233tDSI6a2+ij48r+UhMlXHiDu8LYknmc=:eb+YEnlDGv4U6j99P05HhAgdTOmgUKDTVyjt45wYTw8=;
X-ME-Sender: <xms:CO4Qa8fRlh2lE3RHlm9QJPwAQdwLp62OJsG3-smnVVpVUwIKHqGrPA>
    <xme:CO4Qa7ph_mFhyYnfrQvsmAMwAokBGcdG7ETv2o-ru62_XWrHQJICQ7KbVGhyo5CWC
    jgEUblYdhg9tta4L37Q6tA2s2YpCmrlUikGem8wTPWYP2N_ldGlIjXe>
X-ME-Received: <xmr:CO4Qa9dz5cbsYcMx27Lhdtbrm_uFCyoXN-FsGWSeIyN8HDs57JINSX4TvCkZq8-Y9Qzrt2x5EbyZwbCFGgDj32xL>
X-ME-Proxy-Cause: dmFkZTEb/FKcBhNqa7TtoWHXeXenzF9A9j0z9SXtjgGnimwGRWMon61KK4Jgppm7Zg8HNr
    VB9AeEqeRMOT18rbVGNeoSyCN240eFXh4IIyZjDcOijdiKxKCjDSDOGTRnUIvP+OvFtoMP
    Cgk3JBsTS4jzw/cu9BzM4wJAXIuD8lYMzUSYyAPM/9/q/rr/AfuqjHQ2uhYwsbNcLL0yDi
    Z4Z63uziClhwws9xRhe2DGtiwc1F42GwXIVfQOX52MEcSAoGfQGdZOqqjT6WKHyj07C+/R
    lfaU6YFI4CKmsCIqZDEzCl/x7DSiTFiExRJIQNz/NG2zQnprfEBWkX1zrIDCt+BWFPshfN
    9XMlo4ceopwcPYlFIymgIPoH4bS/+Jlj5Ga8MAvKZPD9iEnS6fE3tD9C1ECDKKlY5lqKGh
    ktl/HeNWLHwzf5lPUfA9OgNstekcWtD92bbg4uvq9RQ3DWZX+I0/HYMthHMI7xShITXFyi
    h+DKxkFA4NJ7sOIt2viSI+G6HPh+My8HH/2KkA4tNhhHzEARFypFgn27u9vuCvGYPviYT5
    bp4dyf7eLqIEJ02XeOoanUN0od3S+umwsAd/qPZl66JZpXtbAZZMggBskVVGhxBIuwd+qy
    ZCsYwk/CSxi9dWv6n25Z++modyg4VfafnGW1Cs4yd9wvicl8Yk9bc8eg+KHA
X-ME-Proxy: <xmx:CO4QazkVPny77sfkhWmiMTJEO-1b65n-tnXTxy7PgFJmLZG5qm-N7g>
    <xmx:CO4Qa4uX0Nbri7qfGjQfwyGpbKBIASGqMczIo_RTIk7XGi4njmPo6Q>
    <xmx:CO4Qa-yZeQ7QCoLuXWBDI4Ux-PT8qxVJUvDpDHX6wUSuQszSABHc8Q>
    <xmx:CO4Qa7z6cUHia2KetlmUUhEcB5_FWETmCHAehXiCOqNjY6gPXljV5w>
    <xmx:Ce4Qazk0dLat3_uBEr9hOwIw0x5I1yCPPX2_8qJR9I1XHSnZmB0M_uff>
Feedback-ID: i51fe4b43:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 2 Dec 2026 23:20:18 -0500 (EST)
Date: Thu, 03 Dec 2026 13:20:14 +0900 (JST)
Message-Id: <20261203.132014.1268595266056350975.tomo@flapping.org>
To: mkchauras@gmail.com
Cc: tomo@flapping.org, ojeda@kernel.org, a.hindborg@kernel.org,
 acourbot@nvidia.com, aliceryhl@google.com, bjorn3_gh@protonmail.com,
 boqun@kernel.org, chleroy@kernel.org, dakr@kernel.org,
 daniel.almeida@collabora.com, gary@garyguo.net, linkmauve@linkmauve.fr,
 linuxppc-dev@lists.ozlabs.org, lossin@kernel.org, maddy@linux.ibm.com,
 mpe@ellerman.id.au, npiggin@gmail.com, ritesh.list@gmail.com,
 sshegde@linux.ibm.com, tamird@kernel.org, tmgross@umich.edu,
 work@onurozkan.dev, rust-for-linux@vger.kernel.org,
 fujita.tomonori@gmail.com, stable@vger.kernel.org
Subject: Re: [PATCH v1] rust: bug: use the WARN_ON() helper on powerpc
From: FUJITA Tomonori <tomo@flapping.org>
In-Reply-To: <axDlwxgajnVZkk3X@li-1a3e774c-28e4-11b2-a85c-acc9f2883e29.ibm.com>
References: <20261202044915.1463133-1-tomo@flapping.org>
	<axDlwxgajnVZkk3X@li-1a3e774c-28e4-11b2-a85c-acc9f2883e29.ibm.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: Text/Plain; charset=us-ascii
Content-Transfer-Encoding: 7bit

On Thu, 3 Dec 2026 09:18:05 +0530
Mukesh Kumar Chaurasiya <mkchauras@gmail.com> wrote:

> On Wed, Dec 02, 2026 at 01:49:15PM +0900, FUJITA Tomonori wrote:
>> From: FUJITA Tomonori <fujita.tomonori@gmail.com>

[...]

>> A patch that adds ARCH_WARN_ASM for powerpc was posted [1], but
>> it has not been merged yet. This patch makes the build work until then.
>> 
>> [1] https://lore.kernel.org/all/20260922054311.906816-1-mkchauras@gmail.com/
>> 
> This has been picked up for next release. 

Great, then I'll drop this patch.

I couldn't find it in linux-next, so I thought it would not be merged
in the next merge window either.
