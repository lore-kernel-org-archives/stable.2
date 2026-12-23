Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798032497;
	b=CE7TfP3TgHa1BE1ki7sL+TXNQR8KgtcGlB4wATPF7C6gCTibPCZdUPQP2UByLzrc7g13
	 LrtlEN9a5SG0iJXFtPhIlHpDEWmP3fZsQ6tM2iO2uCfbhdMuW/YS6qGSoUUGsXrXDUldD
	 a7+zCfIINUqtBS3a1+xKExRXXA1eodaEfkHSqhEOhenyYAfMyUwLzbAKM5j57JtNvmp4r
	 VSzB6AZAP92DrvaJN1Od6lAi4rBdKvEP3W6tEm/oIvNfaxLJSvNLQCz6OVO5Y20huPXVs
	 NwZdJUoIFeyZ7P3A2BhmRXfspqBVJOq07kWZWx3lD1C5hS4e4DC5uZVTpqv16RMddUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798032497;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=J0D3TevX9vJwxYj6u6ZT3FC0GbvXAOZkeDkNIiL8nAE=;
	b=VyZUPHnSpxewWteOkAbcTMKdJQvQj7kfsL6dHuMT3ubcnsl0PctrDgWr3QFqFPq5Ln3o
	 tROR3gwCyISfs1+Qfw1kNI5Qx4CchaZ6uexRRlWy2OoYB5HigYfT9QhhAp39I6WKfy7fb
	 yG0UxF/Frt96sdofr3GoOXELthoNv8+0Ytl6kI/jw1wblCB8SuWdKTLrVry/oOWz0tdcu
	 DxztpzNOw5nVpONvCukRigeixXPLvJnFrG6cRnTwHbuxhr+3fpso72W+N4gW8FFMSUVaL
	 U7ntIf13c+edJj5h5uAIu9BCSRdQxKWlps9vx8tlX3r49iUj4pFO62bAKTcTZ0rCXQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WObIe6MJ;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 897A7606A333
	for <stable@vger.kernel.org>; Wed, 23 Dec 2026 13:28:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 897A7606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WObIe6MJ
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bc37c1b6deso18063255e9.3
        for <stable@vger.kernel.org>; Wed, 23 Dec 2026 05:28:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798032496; x=1798637296; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=J0D3TevX9vJwxYj6u6ZT3FC0GbvXAOZkeDkNIiL8nAE=;
        b=WObIe6MJ9Mo1Boa5g9dKj9veax1uUTnApswB0pxYbfpKjZAK+H9EIpbzITKLpBgLB7
         7muY5UrmCCR1y8eoUhf+f4+JiHvEP67GZQ+QHHuuGK9slStQQIdjsVnXcfX5Eu7Ihd1f
         d/39u1EAE5VWhHuypl6xq0tZ/xz8c/6sIH2TTfzKBnmAdq8TQjEgRtp6yozr5mYInL8k
         l00mjEyzZJlFaZaUNz2+wP/sDS3FOCuIW2baCwobQ0HT0iBq4OEKp3hftJKQ0vt02ht1
         ZX0wl9NPV/PS3oU1inJNkJlOGH8+8QBwnpH/57JQEJOFVmJ02Zlzo+jAj+2DUzc+R6ya
         sPcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798032496; x=1798637296;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=J0D3TevX9vJwxYj6u6ZT3FC0GbvXAOZkeDkNIiL8nAE=;
        b=Ph6XX0xsSfxFh2cW3JPdrBmydfrUmudGJ0Wm0INLENGH0VfNyQ9PkKsPz6no3MpQ1O
         NhKLsPbmCW36nT+ugoOAFCxVXvIo2tQ3POz2nRyB0rNlYUDp3dzWl/npksP3xlQqViNH
         +gQppRKgAtogd/F22u0Zv5bLsH5QehMf2Rxqba7S+c4vPFA+RrPzAXxaW17rPIIcTDhk
         m9uNHYDzwwWPAB142i5FCgWZQ5rP13leYYF74xSc0Q/LILw/18si7RRsw7JulK5cDfJP
         LNsPVvmwVE23h7JJq9dl90hJGjWM3fDfL5z0uwblsGeFF4/W88Ca0Ki1sGch2zZeArCF
         a8AA==
X-Forwarded-Encrypted: i=1; AL+hErHIpPtsn0XxYmB2+BTmbVbNgjzcdjAnwdveRxg3gOxSB0GbNAyLN8M3/zhH1cl9EMmWBfJlyOo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHufR0B5FrGrw5aRfW2AVXwKtE6Wfj2BfuhnanWAaZ000P88Yut
	bOwW1ePdfkRQ1WmrWEv7bYV8tA9oPIBW+CEsDkH7r2oqV9Fx/jpsWOKR
X-Gm-Gg: AZFdTZfZSlJdsVHTcjOxyyvv9Hubh+pvRuWBGqi3jRn7ecreJ5T8LVBXdNwNfo/eLpN
	49G61AOFX0a7XBpPj7Vh61qGT1HWzTnNnBFSBldxUKicTtpO8oT/kxkTDIDL682l/QLWQvE47MQ
	p69nXDAwAUTlrWxkgCucIWZYcpSmYm3+zhVPjgMUEo9FY+e4Uc7vqxqJt+Keiy8taK8CnLZElp0
	9dNYTTnBaSYPhy7iKJBFjxMPxIu/NximeTIZj7/GY+yIkCHV2ET5azZyd8tVKmK57Q2HSNgsO1O
	iXhIrb9agJvm6uE3yAL0gIsNS6fL5TYg/azo/AmxRpI4TW8y8S7VbRtadzzyPlnL0PXrqggvcYV
	6D8Ur5Wylm48hSaHhgifwfulioSjXZ70w8+5Q70Do8UeTe5Wky+UXWWh5cfR6Utvx16NOZmfCzm
	nsKaivPRgWqsoauNrKxVQYkgpOKNfe4OmBvNHBDCcE7/BA5DfmUNF2MTpxXvxzEEezu0TXLxrZR
	uZN1THKss65u1WM6Y/ET6QrPrd0aur6W9K39dewiSVDrYiyyo3qTswfDnFZsYcIZl1qP/61DZ2x
	PviOpbhzH32JAXbGmJ5vouAP/bN8ufPeifai99AfxUvsUdOKkzjLlAOveArpPXnQkfSHAZVFHz8
	nNYJGOqFMkywlkK+RPXo=
X-Received: by 2002:a05:600c:4e41:b0:4a8:cb23:f71b with SMTP id 5b1f17b1804b1-4bdcf8d0910mr99185655e9.18.1798032494726;
        Wed, 23 Dec 2026 05:28:14 -0800 (PST)
Received: from C422HJQPQG-Fractile ([104.30.175.209])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1420635dbsm5012404f8f.22.2026.12.23.05.28.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 05:28:14 -0800 (PST)
Date: Wed, 23 Dec 2026 13:28:12 +0000
From: "Vishal Moola (Fractile)" <vishal.moola@gmail.com>
To: Georgios Androutsopoulos <georgeandrout13@gmail.com>
Cc: dakr@kernel.org, rust-for-linux@vger.kernel.org,
	driver-core@lists.linux.dev, stable@vger.kernel.org,
	abdiel.janulgue@gmail.com, daniel.almeida@collabora.com,
	robin.murphy@arm.com, a.hindborg@kernel.org, ojeda@kernel.org,
	boqun@kernel.org, gary@garyguo.net, bjorn3_gh@protonmail.com,
	lossin@kernel.org, aliceryhl@google.com, tmgross@umich.edu,
	tamird@kernel.org, acourbot@nvidia.com, work@onurozkan.dev,
	lyude.paul@maintainer.cc
Subject: Re: [PATCH v2] rust: dma: remove DataDirection::None
Message-ID: <ayvMbA37ppH-llJz@C422HJQPQG-Fractile>
References: <20261222160254.2340035-1-georgeandrout13@gmail.com>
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
In-Reply-To: <20261222160254.2340035-1-georgeandrout13@gmail.com>

On Tue, Dec 22, 2026 at 11:02:54AM -0500, Georgios Androutsopoulos wrote:
> DMA_NONE is intended for debugging purposes and is not a valid
> direction for DMA mapping or synchronization operations. Passing it
> to these operations triggers a BUG_ON().
> 
> Remove DataDirection::None to prevent this at compile time. Users
> requiring a placeholder can use Option<DataDirection> instead.
> 
> Fixes: 05aa6fb1c21d ("rust: scatterlist: Add abstraction for sg_table")
> Cc: stable@vger.kernel.org
> Suggested-by: Alexandre Courbot <acourbot@nvidia.com>
> Signed-off-by: Georgios Androutsopoulos <georgeandrout13@gmail.com>
> ---
> Changes in v2:
> - Remove DataDirection::None instead of rejecting it at runtime,
>   following feedback from Alexandre Courbot.
> - Link to v1: https://lore.kernel.org/r/20261219194138.1281692-1-georgeandrout13@gmail.com
> ---
>  rust/kernel/dma.rs | 7 -------
>  1 file changed, 7 deletions(-)
> 
> diff --git a/rust/kernel/dma.rs b/rust/kernel/dma.rs
> index 580e1c3427bc..19d05f667758 100644
> --- a/rust/kernel/dma.rs
> +++ b/rust/kernel/dma.rs
> @@ -322,12 +322,6 @@ pub enum DataDirection {
>      /// The device will write data into the buffer for the CPU to read.
>      /// The cache for the corresponding memory region is invalidated before CPU access.
>      FromDevice = Self::const_cast(bindings::dma_data_direction::DMA_FROM_DEVICE),
> -
> -    /// The DMA mapping is not for data transfer.
> -    ///
> -    /// This is primarily for debugging purposes. With this direction, the DMA mapping API
> -    /// will not perform any cache coherency operations.
> -    None = Self::const_cast(bindings::dma_data_direction::DMA_NONE),
>  }

Thoughs on leaving a comment in the file explaining why DMA_NONE is left
out? The enum's doc says it corresponds to the C enum dma_data_direction,
so its not obvious. Maybe something like:

   /// DMA data direction.
   ///
   /// Corresponds to the C [`enum dma_data_direction`].
  +///
  +/// `DMA_NONE` is omitted. It represents an unset direction, which can be done in
  +/// Rust using Option<DataDirection>
   ///
   /// [`enum dma_data_direction`]: srctree/include/linux/dma-direction.h
