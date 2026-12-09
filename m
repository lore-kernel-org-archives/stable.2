Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796820811;
	b=2Knx+vYKqvvon+FHfaxsQWJEgUxKLT/s5KuvfhN3D2ro4OaxNtKHZq5TZyEvVQuRYZJz
	 6ObH7CyH3m0VCEkU2L4o2vskFJcrgqgCr6H1KI9mOQ/Crs/+yQL0gxtWN1HVVjx2r8p96
	 JbtRUv/7S3Ps0G3p6elE6e1+irY79v1Lj+sKz714GWMoTiu3deo/zVnjh+KWUATSDUGsS
	 7u/jZH9NXdAKc2ytDYCNW2IDxPmRauQHd5PXW5ZcZLJynbjjor7GRqmpOJrSTx4ompEaS
	 PKK2LYLDf6OXMPk9IeiodEHj3E8B8HNnjqbfyROilq25CRX8GVx4kgKJIIPaeN5Csmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796820811;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type;
	bh=4vcFHbdVLSBHvQWkNdGAAm/CyCjU5T61vOk3JiwLVrY=;
	b=rUcK8BVLVX4HE227lDvkXUx689T1xe0I7XJonPBBY6fcUk3Z9UHuiJTCUnhc9xMcCCpV
	 jQIIa9N+s64gEeYyL8ySCqUt9Eiv0RWVh45rpevO7gKh9V7NM+BIRhcnNLwPQW5Vv+3wZ
	 V2nDq7tTNdWpHNclYZzHjiRCSlyZ3kmQbWSbTsMKDL6T/aAMTQYt/3N8HUHXTPiTHguNG
	 3Tcd/cSleWv9iK8vDX1cqdhahXxfcmzNxcAPGtnnUW8xTYNnJ7Q040UOWVdeMCLBcy3IW
	 55GIBgkeqhMchnvGk4h/By+G9chikywVa8aPoLdNucGELRMdc1M/fmvxcTH3jVM3rDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UvZydhqW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF4E5606A68B;
	Wed,  9 Dec 2026 12:53:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UvZydhqW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 45D051F0092B;
	Wed,  9 Dec 2026 12:53:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796820811;
	bh=4vcFHbdVLSBHvQWkNdGAAm/CyCjU5T61vOk3JiwLVrY=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=UvZydhqWegEmGyDrdrfZVsjVUDDV/3y+ar/67Z7FNSkjzm/1Ws4mQF4KTZ2BBOpmt
	 CLKVBHv2uJf6zb0pp05iV2nQuoMLyJuM2nJ+2ZJ5Ctp88Gil9nihKRwoNNhWaQkeU4
	 61Q3foy6NSxiUAH85/Iy8okE7qGebYrC1KozVQM0iNfu87MXGuklY975wX9M0sSWRP
	 UIfSGF1d+i8buhBlzxd7UjmxPR1gvC6f0NwIKOfuBQLGfnR1bXTACVV8OChfkcsMVz
	 ztilJ6fzT2rAUp48dsmmOiwWArACw3GdhIRsmilowmgVYM/XKo5M6n07RQRyCiK4/3
	 SJZPfF7egWOMA==
From: Andreas Hindborg <a.hindborg@kernel.org>
To: Shengqiang Zeng <poilandgginchi@gmail.com>
Cc: Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, Gary Guo
 <gary@garyguo.net>, =?utf-8?Q?Bj=C3=B6rn?= Roy Baron
 <bjorn3_gh@protonmail.com>, Benno
 Lossin <lossin@kernel.org>, Alice
 Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, Danilo
 Krummrich <dakr@kernel.org>, Daniel Almeida <daniel.almeida@collabora.com>,
 Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot
 <acourbot@nvidia.com>, Onur =?utf-8?Q?=C3=96zkan?= <work@onurozkan.dev>,
 rust-for-linux@vger.kernel.org, Nathan Chancellor <nathan@kernel.org>,
 Nick Desaulniers <ndesaulniers@google.com>, Bill
 Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>,
 llvm@lists.linux.dev, Breno Leitao <leitao@debian.org>,
 stable@vger.kernel.org
Subject: Re: [PATCH v2] rust: configfs: set the module owner of attributes
In-Reply-To: <20261208-emailbox-review-0007-v2-1-8ac544606229@gmail.com>
References: <ktlgQTyMETHcLF2G77XpvOK1w4FZ3xNXEt2YfTItCS5UzC76ZzZAbpnmIN3Dxqrt3Ehz95RBpdc2b4BP9r6jgw==@protonmail.internalid>
 <20261208-emailbox-review-0007-v2-1-8ac544606229@gmail.com>
Date: Wed, 09 Dec 2026 13:53:16 +0100
Message-ID: <87zeue4nur.fsf@t14s.mail-host-address-is-not-set>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

"Shengqiang Zeng" <poilandgginchi@gmail.com> writes:

> Attribute::new() initializes ca_owner to NULL. configfs uses this
> field to pin the module when an attribute file is opened and releases
> the reference when the file is closed. Leaving the owner unset lets
> the module unload while one of its attribute files is still open.
>
> This also affects attributes on a subsystem's root group, where no
> user-created child group holds a separate module reference. With the
> Rust configfs sample on x86_64 QEMU, opening the root message attribute
> leaves the module reference count at zero, and rmmod succeeds with the
> file descriptor open. After this change the count rises to one,
> rmmod fails while the file is open, and unloading succeeds after close.
>
> Pass the module owner from configfs_attrs! to Attribute::new(), matching
> CONFIGFS_ATTR(). Update the expanded macro example for the new argument.
>
> Fixes: 446cafc295bf ("rust: configfs: introduce rust support for configfs")
> Cc: stable@vger.kernel.org
> Signed-off-by: Shengqiang Zeng <poilandgginchi@gmail.com>

This looks good to me, I think we can still make it for
v7.5-rc1. Applied:

[1/1] rust: configfs: set the module owner of attributes
      commit: 27d799e9ff9adcb86c505c819202190f856abeb7

Best regards,
Andreas Hindborg


