Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797264497;
	b=LtrsG+apKHgGsZB2fKRaemWPPd/T/9zF23GAKwjwmTOJBWY/cuQPmYqJM9oI9xm2rY50
	 raDpke2Wx3KjgFFUufN/s+ScfP2dGy/mJAsw6Ur+gI40x+kHJULcvhCSRICjgixayhuqo
	 k4sfHPoNcRe5e6BA7XVYCIanjkL+KRIgEA6VhkNc7tZ04jU+boh6YQ6thTwZBRI6ghL/p
	 HZxh3moxR3mFowVj9U2vIeIowpZ/fdvj18L+iq2KceCkOWc07svL0GZy12QMtqFz9E9fY
	 UGSNql6IBJkf9PtPMNPsEVo63L2B7igO1sMy7RSKECZZ/66FbBk7/IFxyHvbkypOpBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797264497;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=BCACmzLyceU2tjKFXvE8TUJwD9H/xKuCCyfH9E7LREY=;
	b=uEuBqB6juSSy+MtT886EP2JtoAebn+lDH0QKddjD6uwnY+3T0MnAqSM5nHPiRElisLGC
	 vXAyd+8UFNpGp1eRnPfTDYDWgQBgMeA7kam5dFP8oZMedRglWoRbn3XdOjbQmd3WGXhGE
	 NAIm7LT4KHfxBMwpi2chiBM7uO1FaiV/J+bzFg+JxstVJW6mux9+UzQI5BNLHBv1dfHWW
	 k0eGxXiXUJL4o+0GevXI7STdqlHls2HusWLJVlq4PKskltb6jAw9yJuu5CD52aYMg6FVX
	 zegMaeiyaX32HK35ZxH3EMRXVmByiI/H27NVaCwtWUEVlF+BUVW23csFDTGb+GBrG4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XFS0Uj8P;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 269B3606A33A;
	Mon, 14 Dec 2026 16:08:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XFS0Uj8P
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2D36F1F00936;
	Mon, 14 Dec 2026 16:08:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797264496;
	bh=BCACmzLyceU2tjKFXvE8TUJwD9H/xKuCCyfH9E7LREY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=XFS0Uj8PlJe5jnxhBRIrq0dQGPYld1GINkygQ8Nc6IjUFaPmJ8zQoQXEn8SthTLDF
	 ZBl4DLC8T2cFD/2A92hb+FXfJ3oMzV0NW+pTrrD+OnAwL1tohxDJjPp9Zv3ubIdJUH
	 JJw17pAXAgjGJ4iFkdI84bb3BIkvspJlTN7qLxI8=
Date: Mon, 14 Dec 2026 16:53:13 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Shengqiang Zeng <poilandgginchi@gmail.com>
Cc: Arve =?iso-8859-1?B?SGr4bm5lduVn?= <arve@android.com>,
	Todd Kjos <tkjos@android.com>,
	Christian Brauner <brauner@kernel.org>,
	Carlos Llamas <cmllamas@google.com>,
	Alice Ryhl <aliceryhl@google.com>, Miguel Ojeda <ojeda@kernel.org>,
	Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>,
	=?iso-8859-1?Q?Bj=F6rn?= Roy Baron <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Trevor Gross <tmgross@umich.edu>,
	Danilo Krummrich <dakr@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	Onur =?iso-8859-1?Q?=D6zkan?= <work@onurozkan.dev>,
	Paul Moore <paul@paul-moore.com>,
	Wedson Almeida Filho <wedsonaf@gmail.com>,
	Matt Gilbride <mattgilbride@google.com>,
	linux-kernel@vger.kernel.org, rust-for-linux@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH 2/4] rust_binder: return EINVAL for failed ioctl argument
 copies
Message-ID: <2026121400-askew-dreamt-3e19@gregkh>
References: <20261212-binder-batch3-2-functional-v1-20261212-v1-0-e9727a54c222@gmail.com>
 <20261212-binder-batch3-2-functional-v1-20261212-v1-2-e9727a54c222@gmail.com>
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
In-Reply-To: <20261212-binder-batch3-2-functional-v1-20261212-v1-2-e9727a54c222@gmail.com>

On Mon, Dec 14, 2026 at 10:42:29PM +0800, Shengqiang Zeng wrote:
> The C Binder ioctl handlers return EINVAL when the BINDER_VERSION copy
> to userspace fails, or when the BINDER_SET_MAX_THREADS and
> BINDER_SET_CONTEXT_MGR_EXT argument copies fail. Rust Binder propagates
> EFAULT from the user access helpers for these cases.
> 
> Map copy errors to EINVAL at those three call sites to preserve the
> existing ioctl behaviour. Errors from set_as_manager() continue to
> propagate directly. set_max_threads() only updates the thread limit and
> cannot fail.
> 
> Fixes: eafedbc7c050 ("rust_binder: add Rust Binder driver")
> 
> Cc: stable@vger.kernel.org
> Signed-off-by: Shengqiang Zeng <poilandgginchi@gmail.com>

No blank line after Fixes: please.

thanks,

greg k-h
