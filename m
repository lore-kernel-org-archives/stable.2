Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798047063;
	b=NSkaDlLhbC9pBLvVehmD5ZE3CAZa7+zzIgRGVY+znhOIVrU7fprFPSdTlPtjI6+dDskw
	 7hSmqKJ169ebacHfGYkyxSZgG9Qo7jA8ZX/CHybDveUMQ70CWulH0l5GmGjd5Zco8TZ+K
	 +O+yVdcR9fnZ557mlbqFuy9HbpP5TqF0zy9eRI7PWGTL3C90fD3E6pGHUyQ9uP7gVkJG1
	 bEuYl5yRO+hOEDP7O433P3vEaskfaSt+Ik4B2E8t7P/ykFjI01Oo0auJiWHUiIlMu2S0G
	 84lZd+Xi9qapJqbgzv7L2c9WVjG2GnGLQ5zeI24c7Plzpsf87WlJBephqrEb4UreOcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798047063;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=FE+mmyMhCUjHyEhz2iP8PEgwIQVTkBEYbn94qxrFwv0=;
	b=NBPpJn675I+UZvE2L7E40BRnNQ4b+UF060qxqo6eQY/8CA1mQFk/uB1cr/0n3eGdBkNM
	 dU5w4SKOTM0heO3+tyrdlKJCtyeZIBn5rA7k/crmhuG1EiIjVK3NFnW8kQ1HQ0+sdDjru
	 B+ikTJqFASYSkdebJvdFrTJtQxIfsmjRtIGSOdFIkBzpF/6LdTU6i7avYssBd+8qL6nsW
	 x1P0nVXnO0A9vpAQNI9nQ/iNKhJXw9zFeF9Y2hXsHsAF6M8egSShTvoP9hutuk3+vb526
	 oMpcGp2QBLPufF0M2rsylLGA6KGL8gfJRg1lX17FTMsVQQ2G/wjRtzHYV3cmtVx/H0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Genq8eM6;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C379F606A31F
	for <stable@vger.kernel.org>; Wed, 23 Dec 2026 17:31:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C379F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Genq8eM6
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bc2a925194so17230565e9.3
        for <stable@vger.kernel.org>; Wed, 23 Dec 2026 09:31:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798047061; x=1798651861; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FE+mmyMhCUjHyEhz2iP8PEgwIQVTkBEYbn94qxrFwv0=;
        b=Genq8eM6o2KUlfiXfZ/GAV+ZleZTHRZurX0DOXLdVWaeoDz8nHNXWD0TRGdXKZiEoL
         4mGalhAtGkI7BQfFzQveTfJLPwZNwg2CSGNzKfcyEgpVJ2oKq6w5DEEy2aLv0MP/8GxG
         hyB6RHVGWT+knoJc2xK9F9vWct+qXM5fxtMTVvqL0q2RQcP8RpqCG6T73XuyghE+nFK/
         z0dG/OOpBXvxehUDAoroJODAurWqV2jDxpUbvlyv69/WD0URVsQHefA5//Li8LAEeOf0
         IW2yVCPm7qPeCf0Njeg/MOsgL9X3eprqWe4t0rpvSOqs0kOnqTFmGXKGeE51DSrNvG/f
         zAvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798047061; x=1798651861;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FE+mmyMhCUjHyEhz2iP8PEgwIQVTkBEYbn94qxrFwv0=;
        b=sb2ExnuSH0FgpCCLqWSPVVEqBBC/N/cPBI70etFnC083Wv2tmUwIeSzVTpdPsq9F8H
         HWmz7Hj6P1xg17kTjUXTeej8rJooohuPWpA8lyaUF1tUjKYtZ+4tma+Xfhjdi49lWSVc
         CiPqa92ERDF4DaixhgctZ8FqdAYQWqj36Kbj1fAmF4yH5EmE0vO0HueMzkoGlWbix1Hu
         IFcKFRV7FAs0d+ObBPYbXbJu9KH0d43bHKxV0OSDH+eN7e/lBEIAeIWjQEfp42q2WvGg
         wVZjEN8gDDju1BdbwVYkC6H5SyOJgPqk0Hw/XOHeJ6UrLZe5SRrR9aEEO8naWtwkqyGX
         CwNQ==
X-Forwarded-Encrypted: i=1; AL+hErGzP2yREAJ6VDGh2O8uw91M6y5sNhGP4gzV+iglZuQHvKiKPInphF8s5uFEFEjUEUCjPOc5s0g=@vger.kernel.org
X-Gm-Message-State: AB4q+uHYi8XKoWTkqbK0Ic576dNMOnRNsOf3TfZmZDR5GICUt1aMirJf
	TT6yldUxsjFFPBXtZKIjR0Z8GciSlLZ5Ymcwjktzv8hxtk1WOcVKfri0
X-Gm-Gg: AZFdTZfEZYxO58Aek5kU8m3s4JZ7ElVqtPFrqonIuSoNJ9hFbpxZymL62JYt3A6O08e
	jzRqiI6YZkr8vyTY/+I/BMgNJEUKEdYUlK860v44sL7TGPYTaTxPB1vcABfq3NjoBnTFNo5bYYN
	MdLd6iJVNinIxcrf9Sc/TrcWyNHVawhmxFgc72y4r+19jYQUrWqGRr89yZCUn4NyvuYib+nUfkF
	/RO82/KMuKl19YQRP0657GoYOTIZEeW94cqi6/VtfkPKZGTF8j627Dx/tynWVBSv/GhzTiiZeEe
	q8J/lhjmZsUWDjZCZSq8mY2gDnquLRXmuuQF1dPOr9WOegsfQhEyrlnJUYnf5a4ZEUJO/uazOmQ
	gSJ1SDhehVw2CAIzKd9KMbG5dDFo/7Ua4WhuApD6GAcrGGy8O5TEd6pzAPzR26bxRP9KvH3H/1w
	tQ/+BKT7EffuJWI9n+ihimkDpqFWV/hpX3xy+bMYFKplF6c7c8e5HkOfx+0FfokntlZs9Wm3mDI
	nWgBeoaTQgKPhnI0Esq2IP0qwMMdyCKRT+uza8SaR+ENkNEmd73lqACTe+nQbpjGED/qkOa8g0f
	AhyUJ15oKhdJORHfqvTkSgb2arCWwKpOHMDCDGINiUzfr2VHK55sReChTqQ9h0heVV+o9xXeDXE
	oJy4Bl+gpLtecMbWm944=
X-Received: by 2002:a05:600c:3b0e:b0:4bb:e561:dda3 with SMTP id 5b1f17b1804b1-4bdd4b23460mr93894005e9.23.1798047060953;
        Wed, 23 Dec 2026 09:31:00 -0800 (PST)
Received: from C422HJQPQG-Fractile ([104.30.175.209])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb102b098sm295046675e9.7.2026.12.23.09.31.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 09:31:00 -0800 (PST)
Date: Wed, 23 Dec 2026 17:30:58 +0000
From: "Vishal Moola (Fractile)" <vishal.moola@gmail.com>
To: Alexandre Courbot <acourbot@nvidia.com>
Cc: Georgios Androutsopoulos <georgeandrout13@gmail.com>, dakr@kernel.org,
	rust-for-linux@vger.kernel.org, driver-core@lists.linux.dev,
	stable@vger.kernel.org, abdiel.janulgue@gmail.com,
	daniel.almeida@collabora.com, robin.murphy@arm.com,
	a.hindborg@kernel.org, ojeda@kernel.org, boqun@kernel.org,
	gary@garyguo.net, bjorn3_gh@protonmail.com, lossin@kernel.org,
	aliceryhl@google.com, tmgross@umich.edu, tamird@kernel.org,
	work@onurozkan.dev, lyude.paul@maintainer.cc
Subject: Re: [PATCH v2] rust: dma: remove DataDirection::None
Message-ID: <aywFUjxoz87AZjb5@C422HJQPQG-Fractile>
References: <20261222160254.2340035-1-georgeandrout13@gmail.com>
 <ayvMbA37ppH-llJz@C422HJQPQG-Fractile>
 <DNS6BPPJAF85.271YGMPLB06BS@nvidia.com>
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
In-Reply-To: <DNS6BPPJAF85.271YGMPLB06BS@nvidia.com>

On Wed, Dec 23, 2026 at 11:15:17PM +0900, Alexandre Courbot wrote:
> On Wed Dec 23, 2026 at 10:28 PM JST, Vishal Moola (Fractile) wrote:
> > On Tue, Dec 22, 2026 at 11:02:54AM -0500, Georgios Androutsopoulos wrote:
> >> DMA_NONE is intended for debugging purposes and is not a valid
> >> direction for DMA mapping or synchronization operations. Passing it
> >> to these operations triggers a BUG_ON().
> >> 
> >> Remove DataDirection::None to prevent this at compile time. Users
> >> requiring a placeholder can use Option<DataDirection> instead.
> >> 
> >> Fixes: 05aa6fb1c21d ("rust: scatterlist: Add abstraction for sg_table")
> >> Cc: stable@vger.kernel.org
> >> Suggested-by: Alexandre Courbot <acourbot@nvidia.com>
> >> Signed-off-by: Georgios Androutsopoulos <georgeandrout13@gmail.com>
> >> ---
> >> Changes in v2:
> >> - Remove DataDirection::None instead of rejecting it at runtime,
> >>   following feedback from Alexandre Courbot.
> >> - Link to v1: https://lore.kernel.org/r/20261219194138.1281692-1-georgeandrout13@gmail.com
> >> ---
> >>  rust/kernel/dma.rs | 7 -------
> >>  1 file changed, 7 deletions(-)
> >> 
> >> diff --git a/rust/kernel/dma.rs b/rust/kernel/dma.rs
> >> index 580e1c3427bc..19d05f667758 100644
> >> --- a/rust/kernel/dma.rs
> >> +++ b/rust/kernel/dma.rs
> >> @@ -322,12 +322,6 @@ pub enum DataDirection {
> >>      /// The device will write data into the buffer for the CPU to read.
> >>      /// The cache for the corresponding memory region is invalidated before CPU access.
> >>      FromDevice = Self::const_cast(bindings::dma_data_direction::DMA_FROM_DEVICE),
> >> -
> >> -    /// The DMA mapping is not for data transfer.
> >> -    ///
> >> -    /// This is primarily for debugging purposes. With this direction, the DMA mapping API
> >> -    /// will not perform any cache coherency operations.
> >> -    None = Self::const_cast(bindings::dma_data_direction::DMA_NONE),
> >>  }
> >
> > Thoughs on leaving a comment in the file explaining why DMA_NONE is left
> > out? The enum's doc says it corresponds to the C enum dma_data_direction,
> > so its not obvious. Maybe something like:
> >
> >    /// DMA data direction.
> >    ///
> >    /// Corresponds to the C [`enum dma_data_direction`].
> >   +///
> >   +/// `DMA_NONE` is omitted. It represents an unset direction, which can be done in
> >   +/// Rust using Option<DataDirection>
> >    ///
> >    /// [`enum dma_data_direction`]: srctree/include/linux/dma-direction.h
> 
> Not needed IMHO. `DMA_NONE` is C band-aid, that is not needed is Rust,
> and thus not worth a mention.

Yeah makes sense. It's only for debugging anyways, so:

Reviewed-by: Vishal Moola (Fractile) <vishal.moola@gmail.com>
