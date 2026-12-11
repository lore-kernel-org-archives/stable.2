Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796996446;
	b=xqTlOTavVLWUUhZc1YoLaUQwjCtNRBkzPFEMyNuztP23YlYWKghr8oMJFDa76Pt0RtHY
	 ZfSiCMAqfFVDjUDbL1XfoPJw50I4bdDW9zpb9WKc4jhvx2tL6QRsvuEvl1NRTBGo/G6dR
	 VMiL+HUBxihMpZyv42fqMMBIFLQpOtrPj/q/kDBYm4LkSrpjzIj7sEMTdbWKQisl7Pnd6
	 djBP04Z+TEa6mGGsgav5Aay7FEm8sL8RjUcN2xQU1mIVAeLqf7PeTFi8qN4rQklQj4rmg
	 lYJR/q9M1Ad13MEzJEcANHWUcsQGQi9OkGgwe6U7b6Tp2+odDK+jkupqyh60eR1HnHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796996446;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=0GyVyay1aWjJOizCRDtgIVtl+BKYh6hu/jtkJVXDIFg=;
	b=E+kKakrx3zXvvN8sKsV01QxPx8ae6BWcGlISyy8ruUiPxft98IQ7ItaZmGFfvv9vv5+7
	 UXqebYERgPBi5OaLQsHjb/nBklnd9NPLBhaTJIlIkbrJLuuohUvRvIh1Lg+gthmaHiash
	 ZB59Pdsy/d8WqjDuDGmj4vaTsc6ysaW8ontdjmf/4Po/NoKH99qZPwTB3G3pC1kN/Bq6q
	 MfaZkzQtSmyzcD/BaK3xdbXfMlQCVer34JDWX0rQ6YTIWMqExY55YPOv+P4hICR5R1Pm4
	 lKi7CkyU+jN1Sv7Bw0kt6urZQQvDZVfkfSHRFxA8LJP2tQe4BXh/AM+Aplv0JKLMCNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WBf63IuH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BED6606A339;
	Fri, 11 Dec 2026 13:40:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WBf63IuH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 320A71F00A11;
	Fri, 11 Dec 2026 13:40:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796996445;
	bh=0GyVyay1aWjJOizCRDtgIVtl+BKYh6hu/jtkJVXDIFg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=WBf63IuHAMJH/VnHbp63AvkqPAOa5B1k0BrCAg/X3WWlEXeAxVXDlApFMEojG8vXO
	 /AWirHYgVI6Iby4mxmLrxuuGS0LHZsYWQtFVBU+N+BI23j60xx+WxDYuvaGEXtTo87
	 9e8Jzh7cmr+OQChK/ObZlagvXv8aNRi6iz3hfTos=
Date: Fri, 11 Dec 2026 14:40:43 +0100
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
	Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	Matt Gilbride <mattgilbride@google.com>,
	Wedson Almeida Filho <wedsonaf@gmail.com>,
	linux-kernel@vger.kernel.org, rust-for-linux@vger.kernel.org,
	llvm@lists.linux.dev, stable@vger.kernel.org
Subject: Re: [PATCH] rust_binderfs: use the UAPI BINDERFS_SUPER_MAGIC
Message-ID: <2026121152-glamour-hunger-82ae@gregkh>
References: <20261211-binder-review-13-v1-1-46874d536171@gmail.com>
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
In-Reply-To: <20261211-binder-review-13-v1-1-46874d536171@gmail.com>

On Fri, Dec 11, 2026 at 09:05:20PM +0800, Shengqiang Zeng wrote:
> Rust Binder registers its filesystem as "binder", but sets s_magic to
> RUST_BINDERFS_SUPER_MAGIC (0x6c6f6f71). The UAPI magic for binderfs is
> BINDERFS_SUPER_MAGIC (0x6c6f6f70), which the C implementation used.
> Consequently, statfs() and fstatfs() return an unexpected f_type for a
> Rust binderfs mount, so userspace checking BINDERFS_SUPER_MAGIC cannot
> recognize it.
> 
> Use BINDERFS_SUPER_MAGIC for s_magic and remove the private definition.
> The source already includes linux/magic.h.
> 
> Fixes: eafedbc7c050 ("rust_binder: add Rust Binder driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Shengqiang Zeng <poilandgginchi@gmail.com>
> ---
> Local patch ID: 0013

What is that?

Come on, this isn't how you do this, you know better.

Look at how your patches showed up here:


 Dec 11 Shengqiang Zeng (1.8K) [PATCH] rust_binder: report BR_FAILED_REPLY when reply fd fixups fail
 Dec 11 Shengqiang Zeng (3.3K) [PATCH] rust_binder: report EPROTO for transaction-stack protocol errors
 Dec 11 Shengqiang Zeng (4.4K) [PATCH] rust_binder: report oneway spam once per low-space episode
 Dec 11 Shengqiang Zeng (2.1K) [PATCH] rust_binder: record extended error for failures without errno
 Dec 11 Shengqiang Zeng (2.0K) [PATCH] rust_binder: do not send a freeze-state notification for a dead node
 Dec 11 Shengqiang Zeng (5.2K) [PATCH] rust_binder: check freeze notification state before allocating
 Dec 11 Shengqiang Zeng (1.6K) [PATCH] rust_binder: return EINVAL for overflowing transaction sizes
 Dec 11 Shengqiang Zeng (2.1K) [PATCH] rust_binder: report death notification allocation failure via BR_ERROR
 Dec 11 Shengqiang Zeng (2.5K) [PATCH] rust_binder: return EINVAL for failed ioctl argument copies
 Dec 11 Shengqiang Zeng (0.9K) [PATCH 0/2] rust_binder: use stable thread-group membership checks
 Dec 11 Shengqiang Zeng (2.0K) ├─>[PATCH 2/2] rust_binder: use same_thread_group() for process membership checks
 Dec 11 Shengqiang Zeng (2.1K) └─>[PATCH 1/2] rust_binder: use same_thread_group() in mmap authorization
 Dec 11 Shengqiang Zeng (2.4K) [PATCH] rust_binderfs: use the UAPI BINDERFS_SUPER_MAGIC

What order is that supposed to be applied in?  Do we guess?  Where is
the overall explaination for what you are doing here?  Why are you doing
it?  Where is the "root" commit you are based this on?

Please start over, make this all a single patch series, and use a tool
like 'b4' to correctly manage the whole series and then resend.

I'm deleting them all from my inbox now, sorry.

thanks,

greg k-h
