Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797548451;
	b=xvNmL7/ITjCYRvCguZDw/Qk+Zk9eynkDm9R+8Ng3+XuzFCdlrsmksssuKOItndZdcZUY
	 TGqDp1QwV8PzvmFz4lhxv1rlPElymz397nvJZzkDeXd4LF4cVxi1IFJ5CJvlsyLXyc/0W
	 RqHsj+Jv/mdWoVcOm/j3L1z449nbgY2piwBwmZTN93Xm8DzTHQFeh+xSUCU67BT/1Ilom
	 CIBw9PU0tRd2dQaKoKND0O0hnDko7eHGtVssN80b4SSI2ZMoKTeEbWPJpSeeS7te4UMs9
	 HUcV+dKdKdX1LoVgJF7nBaoMKeQDHS4CInFiCcaP5FPlIeABbfS8QvNjVbug70TZrvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797548451;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=o34LeG4zLsdPQknJAkVJ7dmEO4eAeXfPXb35Ey+dghg=;
	b=zlKzeqsjYEnU32I8dXpXu81H3pkYQrdsPL9OZdaDzq3NSN7c/zT+oItF2glMMnZ7ibAA
	 55cyHI2CM7TUIqkQ15TsbA5JW3O0xtNmezMoMHvD6E9s2Ll3pux6t+cYgpm/gOwb9ZvX2
	 nGNelmzXgu2A7UDDaMUU4a3QmY89HKYm9NSO0hLEABkVYM8MPf7QFWO41LWG1a/sb8ra8
	 h3icV58rP21ZnUNdXqzxM6pr/Q+IkBOZVQHnvsgtKF2kfKDTFlssJtwLILDC29RREl3mp
	 V0Q4Erv4sqAWccWUB5fnLy7HjMD/SsLvDLGn1ZeTFav4TEgVENVKPHdKa0Im9WmarXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TRNeUr4b;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FBB4606A31D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 23:00:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FBB4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TRNeUr4b
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f0e8bbc7a4so21005ad.1
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 15:00:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797548450; x=1798153250; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=o34LeG4zLsdPQknJAkVJ7dmEO4eAeXfPXb35Ey+dghg=;
        b=TRNeUr4b4WsY0howk2xtwwNGuI5GtvehQ8b22875l/YDMdPjfQ70WjVLXeNYn7y/JW
         3PRbqnMd+2o4P/DHhvnHVo0++lH3tiiyPhYQiN+/+7T+0sRQYvrWiph9eD/k7Z567s/f
         BK9qRzG4WHmzvBWnGLdn1CUjB7KOGNmhihr0Jplam5P/QK/wuTZ8rMEdbiqtKrHcesqt
         dNArnE3MEf2RlbYpjm3kbMqpau0M7AwwvKzG2eJfmXpbf+KNiu4O9YIONmpwzXzWwMXg
         gjlhnW57CeplixL4ruXMJM4KqoiJnNgtZ03Fum8AEV/n4Er9bZSuBqxnvKkdAu8qNpvf
         dh+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797548450; x=1798153250;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=o34LeG4zLsdPQknJAkVJ7dmEO4eAeXfPXb35Ey+dghg=;
        b=MtUqUTaYhotk3c1T5pJuAZHrR12edpWxX8zZXA3UnDF3AolPF1d9zEmIyb6GDRnGPc
         qMs1QS1r5oZiSSrlEO5j8RMJgNpvFI8uixrpUnvFKF+cRSAXHFYDTCe+xje0x1/IpzeT
         bcH4+mWVvguGHkrT5LE/SF4A6tickNMK/GTts1DiGpq/NKl36IVuS25GcDdwXU4Fow9Z
         nqLWXj10wv7UCFvV9P3Ad9NPe9766NdWitQ+Tacfjxvl01X8fSRxPeRh5RCMzxHWWDJR
         QvNVE5GY/WBKryv4EJK5n0jGbEGd3tbpsqF+o3CHS0ut9A2+wEB0Mtefi133GbZQttNG
         8Agw==
X-Forwarded-Encrypted: i=1; AL+hErGy+xJKrGFxX1d1ocXj14S40D6RCTM1FiHP9c76tcx88vxL0NuUO//NOCqPLCVRrWcGWnFfxNc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFv6DCSiGc5YUuIcu65j6FRy9nBPQ0QpwvosnM/B7gpRZj7e6B6
	+RbNGlvBWKuTatMulsGjCTqFhuWZRQvYWGSRK30uw9mau2SxnYy0Y74VOFeQ5d+8KQ==
X-Gm-Gg: AZFdTZeMyLxcpD7DKiG4mha3YHw96vq+CCgoq9p5tuSrD/2k6DiIb3DypVmOTcQNlfx
	UYXz9+LFTSehvoO6r2TXFK4wSb9yCPyLjH8YCCtv6VTgkYoTgS7DGXWcTYARxbZnWvUVODX2s/U
	HAOaj6f+uayMbCLbur4eX7DQSlNYXiT9LzP0/2Oxnv5WAfJ/OK7hi28GwZqEaSzU+32dEA7B4gq
	LLdteZcVw17kAE0uD0ADSlqSjFQNbLUzPEDp8gVI83Nz7XVfZb18H+cCx7dmY4ER2zcUr2utpOp
	9Rhm5iKxcyjequ57fN7cXNnedRvChLNYGp0GNLtq9iQDdJFo6hlDBh0j4Djgksql+jGlWyYyBu8
	BLPPjmDlVwergBwI/3w+DwcPSWPFTbb4v3kg2cOh0O6dfCr4n1PDQzVOFQkg8+tES8C7+hxAv9B
	bc6aKP6S5Me7G3JuKCuU2GBUwBj7dSWisixGF1/Z5dFkX6hwMU/nw0jJnZtJLUAxiiejn4P8paf
	xPzHSq/Sp2mcpjAJxo1UokW10KTAYX7W4COpG9Io5RFUJxdBcf2GgNGNGXwLTutc60X6jclb24R
	zBeO4jszWjEZ58YXkX3ppYSY50rNMLTIE3irlhqHsYUH29pb5GXc6P23RobWDG0CcMzGND2rFE1
	bqmnmxMc0T8k84H+/CqS03F/ZKXSLAAM+mBQSrs724yfjnk4RGBWc1WC8SgK4OhE63+Wq8wfHwy
	ox/XGcFuIACWHtgWH6dkmaBY8BmTKFwfuUbi8coOMJcWDzVFIgw8v8tmUBGfO5Lp0ICQD05S/Cx
	jNQ70DG7pmYBd696ibN
X-Received: by 2002:a17:903:184d:b0:2f5:4c3d:de6d with SMTP id d9443c01a7336-2f56cffacf9mr72915ad.18.1797548449302;
        Thu, 17 Dec 2026 15:00:49 -0800 (PST)
Received: from google.com (130.155.125.34.bc.googleusercontent.com. [34.125.155.130])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3dae66ee7sm7645557a12.5.2026.12.17.15.00.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 15:00:48 -0800 (PST)
Date: Thu, 17 Dec 2026 23:00:43 +0000
From: Carlos Llamas <cmllamas@google.com>
To: Shengqiang Zeng <poilandgginchi@gmail.com>, gregkh@linuxfoundation.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Arve =?iso-8859-1?B?SGr4bm5lduVn?= <arve@android.com>,
	Todd Kjos <tkjos@android.com>,
	Christian Brauner <brauner@kernel.org>,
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
Subject: Re: [PATCH v2 0/4] rust_binder: align userspace ABI identifiers and
 error codes
Message-ID: <ayRpm13gXXt7GPmk@google.com>
References: <20261217-binder-batch3-2-functional-v1-20261212-v2-0-3508f53cb975@gmail.com>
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
In-Reply-To: <20261217-binder-batch3-2-functional-v1-20261212-v2-0-3508f53cb975@gmail.com>

On Thu, Dec 17, 2026 at 10:20:12AM +0800, Shengqiang Zeng wrote:
> These four commits align userspace-visible identifiers and error codes
> with the existing Binder interfaces and corresponding C implementation.
> 
> Patch 1 makes binderfs report the BINDERFS_SUPER_MAGIC UAPI value.
> Patch 2 maps copy failures in three ioctls to EINVAL, retaining later
> validation errors from set_as_manager().

Greg, could you drop Patch 2 and apply the rest? Or is a clean v3 respin
without the patch prefered?

> Patch 3 reports an invalid transaction-size sum as EINVAL before any
> allocation is attempted.
> Patch 4 reports transaction-stack protocol violations as EPROTO,
> which is visible through BINDER_GET_EXTENDED_ERROR.
> 
> This series applies directly to v7.4-rc5.
> 
> The exported patch emails pass git am --whitespace=error on a clean
> base. The same code changes were previously build-tested on x86_64
> with LLVM=1 and CLIPPY=1 for rust/kernel.o and the Binder directory.
> 
> Link: https://lore.kernel.org/all/2026121152-glamour-hunger-82ae@gregkh/
> 
> Changes in v2:
> - Remove empty lines between commit tags (Greg).
> 
> v1: https://lore.kernel.org/all/20261212-binder-batch3-2-functional-v1-20261212-v1-0-e9727a54c222@gmail.com/
> 
> ---
> Shengqiang Zeng (4):
>       rust_binderfs: use the UAPI BINDERFS_SUPER_MAGIC
>       rust_binder: return EINVAL for failed ioctl argument copies
>       rust_binder: return EINVAL for overflowing transaction sizes
>       rust_binder: report EPROTO for transaction-stack protocol errors
> 
>  drivers/android/binder/process.rs             | 10 +++++++---
>  drivers/android/binder/rust_binder_internal.h |  2 --
>  drivers/android/binder/rust_binderfs.c        |  2 +-
>  drivers/android/binder/thread.rs              | 12 ++++++------
>  4 files changed, 14 insertions(+), 12 deletions(-)
> ---

Thanks,
Carlos Llamas
