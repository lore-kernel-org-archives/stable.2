Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443888;
	b=3cZNssmTeEpB2+NXOTaCdpW36uRhkWDDxvrwicGjPzpSSC/pF1wauZm5lgXiQBPIQdgl
	 G0eTaMOZMpPQ48c2kO47aVIQqfkUaBCzuF4HRwJEBv5Qirt/1st0gs1DD5IgsMfFjjJIw
	 b/0B0u3HYX5EWbK5MLS4UbttptYWqatzf8Ei3s0WaBR4VsmwoggEsrV6RBTjjx1vTRfdv
	 EbELY07w6yyqUXIOcWrV+fy7LPN0I19Th4t6Q/kpkQQW8atL3/v1BepHDVzrLyOWQPj+M
	 hPTpJr8mmpZ4oWcha5j8XXqG6EWWplYNz9fMwmSrjkolP/HQpycB3zkD8euC4ESFY0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443888;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=ZNUNC781NqeuTF7OP07+RMIaK1Rac+P5bc/5CKpwdxA=;
	b=F9811PM8QE6xrDsqvqR+fxhtyIfv8xelHC76Czm0QKYGI9vqRCBZlLGjOLZZNb/baEqb
	 fEhReSut2beiSAKLdxKgpcJaQpP9qNxIYay2NMX8jgqJ2SLLQ0tKRXraR8N+voxcL55Ku
	 BG1ukuqHXfqk7Yce1wvur36MfDuV+faN5CbdGIMUc9eBXOFV8OxsOR0MkauUaIXTgRiVr
	 6HhWK8DZxO9SU/VOGnnMoLg5amTNqyL/xaHF58ToAKSJcyW7WAgdSsSkREf4zJI0n8aJr
	 0DRPVH9l4wBjBCQ9niuQCZDTYo8JCsTjohSYRxprN5V4jZbeEP6VADPWw86Ze+DS1Mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bXAcC+9S;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70497606A33B
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 17:58:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70497606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bXAcC+9S
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f429e7f22eso335ad.1
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 09:58:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797443888; x=1798048688; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZNUNC781NqeuTF7OP07+RMIaK1Rac+P5bc/5CKpwdxA=;
        b=bXAcC+9Sc0BfzWk/Z80Bp+kc2Ufa1LT5czn8LPs92wmjneEoMQO6kRWxZJQd2BUC1x
         aTEa8kAQnuP9q2ch57pVQCSHZ/WcRXTRNT3aAK+p6rtxdBqKCtuToJTEkonY1YeXazzC
         C56xZ6PqoIdqO5Np0Xu8XnS09uMujBac11L4ENvG6jkD6g5AOOu0fPpBJxR4ZyAvG30C
         wRYE1MxjSqfjsRsylSN60PeOcgWxrW1rMBlwVkkFCziq2wQ2rCSTqYM0mUd1wWLa4jEB
         lO2wKRnq3Ags4UgI4n88pS+UQ386KpvoJ3seRDrz0fVRYGYfDu2EshiNja8vWJvW20E5
         mQ9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797443888; x=1798048688;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZNUNC781NqeuTF7OP07+RMIaK1Rac+P5bc/5CKpwdxA=;
        b=nQ3k4hoIUynSz1b3N6xNJ5F7zE7QIrclnhGWg6JVdoeFPYMto0QB3dcghxiILGaeFk
         nvf1AI3rvjScnNn+bj98WsFu9LPU/UPJzZID+/kSzoPDGfSBnUTY/ZmeDGVr9I371bvp
         zg7NtTLkWUdYcXRKrwVFLuZ3XX8yzp5rWokCtIOGdWlr40sXJ5RmrMIo9HAzchO2ixK2
         k29eiRdVOkwc7S7iZN7aFgyhNmAKxJ0iwFrImCWsATW3U/1/ix49La/sKjdtDj7ZNmla
         IML4GKJYCaUGk8BJosVxA16O4pWOekDpplOwlYhpmmvrgxthntvUcCByPdCAR5+DeM4V
         zFDQ==
X-Forwarded-Encrypted: i=1; AL+hErETxdNLtRXic4SrBJx/inaoR34P8O1ODBhxHz5dpxS7q/mrZLkGrRHHDdrX99JCeHin8Sxwt5I=@vger.kernel.org
X-Gm-Message-State: AB4q+uEsykYKJi/BOxsFo8XOPGRRGk5p108Ki09PfpYjfsXQESgG5it8
	kP7hTxpy4G7aeHU6DAPY86+ZeGFeN79QYHxlVPs7/QaiMS0a4S29sRqyeYgpY4D4MFbfFTyZu6B
	FJaEJWw==
X-Gm-Gg: AZFdTZe6LpsxZ84nmDbUWlA8rR7+BAPPuaJxzAHgR5pUcGHC7RqnZyeENPftlvw+L3T
	2x0W217IYO5pTu74USyctNVo7XoUQf0r3hG2Cqd6dhXvUFRyFA6ZcX5CO8h0SSb8DYW02DY+cZH
	dCYSVhbye8qxfEbiqWOvCv3LpK5k3L0VjB+GY3CdisMLISxvd4TqViD6IFKOdxKMN/5PnaP9ify
	kw4C8+EDuXKMDxLHGoNU95VZhKPq6Q0XcNMKGuH/AUN7o6KFHO8yvCxeLrNAbDxqcOOXBiMzKKX
	GfU6OnLctLPTx2Pl8q2zCD6ynYd4iby0VKOrLqD1frVTrDT2ynhgEdWq1eMXIYLBRoNb+oMn8aj
	pmImTlPNd5JodMug1HZ23lEYBdWGvT1gFLIEIKolfAdYEdsrRa3FoGg3wbZZqR8LmQrS4xxEt9j
	J0JKM5COkYwUmEQQezk+almL59zUNH8dw3GTVlY0za7l9hAOX4djDE0O5G+BhWOYaznutAs3lgn
	Yx0CLrdv1InHVIfngtDY353kcZWu9/nbkYOer/cwd8b9EnaAAx4fiZkxpFDNG2cA4ZzX/RWwcIO
	SkD+oq8Nj7giq/sDahWwD7W7SDl+1G84+7/lPzazJM+825xyvr8L/cJSXZ4uyESBxdVD4qrWRc+
	rsjh5llpbk7A48VWg1iVnsHXfAP2t+23MmCSrUNpVtK3RSZh42cvpXhg/OovKWZLw5C3/HDAmzw
	E1JwEhsdp9XgB8leDJ/fH/QvN5O8sC7RszNF3ea8VVpW7yNT8fP5dcS+LBvUvO91i/Y1JYlReNn
	Qx54IcbCArW872n33k=
X-Received: by 2002:a17:902:e848:b0:2e9:7ba2:a8bb with SMTP id d9443c01a7336-2f53da1e0c7mr324265ad.3.1797443887232;
        Wed, 16 Dec 2026 09:58:07 -0800 (PST)
Received: from google.com (130.155.125.34.bc.googleusercontent.com. [34.125.155.130])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3e6d5786dsm2068448a12.6.2026.12.16.09.58.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 09:58:06 -0800 (PST)
Date: Wed, 16 Dec 2026 17:58:02 +0000
From: Carlos Llamas <cmllamas@google.com>
To: Alice Ryhl <aliceryhl@google.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	=?iso-8859-1?Q?Bj=F6rn?= Roy Baron <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Trevor Gross <tmgross@umich.edu>,
	Danilo Krummrich <dakr@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	Onur =?iso-8859-1?Q?=D6zkan?= <work@onurozkan.dev>,
	rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH 1/3] rust_binder: use KVVec for transaction-bounded
 vectors
Message-ID: <ayLRKkfRWFEnHegG@google.com>
References: <20261215-binder-kvvec-v1-0-ff0fc90293bc@google.com>
 <20261215-binder-kvvec-v1-1-ff0fc90293bc@google.com>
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
In-Reply-To: <20261215-binder-kvvec-v1-1-ff0fc90293bc@google.com>

On Tue, Dec 15, 2026 at 02:32:24PM +0000, Alice Ryhl wrote:
> These vectors contain values related to things embedded in a single
> transaction. Since each transaction is bounded above by the 4 MiB binder
> buffer limit, these arrays cannot grow unreasonably large.
> 
> But it turns out that they can still grow larger than KMALLOC_MAX_SIZE,
> which can lead to a WARN_ON() in certain cases.
> 
> Thus, use kvmalloc() instead.
> 
> Cc: stable@vger.kernel.org
> Fixes: eafedbc7c050 ("rust_binder: add Rust Binder driver")
> Signed-off-by: Alice Ryhl <aliceryhl@google.com>
> ---

LGTM,

Acked-by: Carlos Llamas <cmllamas@google.com>
