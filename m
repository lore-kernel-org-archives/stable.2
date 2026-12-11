Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797006530;
	b=rVywZzLD9i7N4nIH8WKuJuJOAXt/AVV06TWC6SEu3vTXgPNyKOIKDGKZW8tK2RR0cLh9
	 37a3P0M/6ZkA6kF11RPWTb8ohVgo7jX7cGutqMKr0LvEstOkpC4FNiwJj5FZT8vl4DdIc
	 NiGeShD6DXmdah2fBLdXCJnnZZ2sYmYAU3P9VZQ7R0hJUNrVvBwExoYopYBBvLurbroDy
	 udq0tN5R3qxuIwexiaGU/7cfVuv4UCjAZfTGBOi8Bom9m2FLh4P0UuX3gaoDoo5qR2HzF
	 MeYpTSJGF2gHXfbD7RlHaSzhC1fYJ9RTU1vd5ctrZlntsoudzgWbUyTt6WVwmtD8YUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797006530;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=RUalMhAB6E+Mga+3wa2hEXwbIatgRi/m29w7qm72TsI=;
	b=nE+3rGb0s5aooEQ86+6gnZMkwDauFsZA8thN3TMkpxLzUrPP7B4lBfP9nnNCBM2iLL9o
	 9/pSVhQSpT9RTZhiR198AHsaX5s9Pbp2MIDsO+zoF/upr5+DjOVknKxZ5KCnWBcFe5ilf
	 6hNXf0PKyPxi0IdSC+n863tDcdhV/JIKwF9xUgWFzC3On32H6Ncgc5tX46AiV7LXInLBl
	 B63v693cIcgAYvNIHQXdxYwwxF9twd+v1pjBkxvMtj0dLaskWO+3zP+ARg957MploMa8T
	 0oCHKASJAfsceqkNIv1aUlmNAWPxknnK3epGXTVk2UQsmcLGeQcfnfYFMXDOLJHC29w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XuPXPFob;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 083FE606A327;
	Fri, 11 Dec 2026 16:28:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XuPXPFob
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B142D1F01562;
	Fri, 11 Dec 2026 16:28:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797006529;
	bh=RUalMhAB6E+Mga+3wa2hEXwbIatgRi/m29w7qm72TsI=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=XuPXPFobH1UGEiMV9724LKa07Vg+H4Sjjo39YjzXJiLgzvzHq6t3FtYNSLJd+Ho3L
	 rok5TadD6SEOojUp+x5q7o1LKYFvavqRVX0HKq/wAD83mpzYEB3sxof7vmI0sSha/K
	 ptdRzIXuRz9wPyTjAGpdZrhL1YL2TEiai9JSDdDkJ7KGiqrZYERGeuNXj83AA4Ljy4
	 b9uQnzCoBvyEQNYpGvczxCzPAGuJz09pjiy4VsCrd66x94hea20Rj/557Ku01zlUp3
	 ZM2mvThy+W1AQ6xAAFQOOE1puPKzOkIXm436G+mQjA+BDMU0LLCK5KXE2HTJfH0ogv
	 DeGjtnwPcqpxg==
From: Daniel Almeida <daniel.almeida@kernel.org>
To: Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
 Gary Guo <gary@garyguo.net>, 
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
 Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
 Danilo Krummrich <dakr@kernel.org>, 
 Daniel Almeida <daniel.almeida@collabora.com>, 
 Tamir Duberstein <tamird@kernel.org>, 
 Alexandre Courbot <acourbot@nvidia.com>, 
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Sami Tolvanen <samitolvanen@google.com>, Lyude Paul <lyude@redhat.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Sumit Semwal <sumit.semwal@linaro.org>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 Philipp Stanner <phasta@kernel.org>, Janne Grunau <j@jannau.net>
Cc: rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, nova-gpu@lists.linux.dev, 
 linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org, 
 stable@vger.kernel.org, Deborah Brouwer <deborah.brouwer@collabora.com>, 
 stable+noautosel@kernel.org
In-Reply-To: <20261205-rust-drm-gem-shmem-imported-sgt-v4-0-f6ccbdafbb76@jannau.net>
References: <20261205-rust-drm-gem-shmem-imported-sgt-v4-0-f6ccbdafbb76@jannau.net>
Subject: Re: [PATCH v4 0/5] Fix import of dma-buf buffers as DRM GEM shmem
 objects
Message-Id: <179700649318.307773.2025028340414025885.b4-ty@b4>
Date: Fri, 11 Dec 2026 13:28:13 -0300
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.15.2

On Sat, 05 Dec 2026 14:17:05 +0100, Janne Grunau wrote:
> Fix import of dma-buf buffers as DRM GEM shmem objects
> 
> Hej,
> 
> this series is triggered by the discussion of gem/shmem.rs SGTableMap
> issues in [1] which has an additional issue with imported objects.
> Imported objects are supported since GEM shmem's AllocOps use
> drm_gem_shmem_prime_import_sg_table() as gem_prime_import_sg_table which
> sets the same function pointer field in struct drm_driver.
> 
> [...]

Applied to drm-rust-next, thanks!

[1/5] rust: drm: gem: shmem: Do not use drm_gem_shmem_dumb_create()
      commit: 6820a3afcc725479e4b2813c63a614306fdef42e
[2/5] rust: drm: gem: add an is_imported() accessor
      commit: 9f8af643b20cdded720ff084c8b88eff5f5a819d
[3/5] rust: drm: gem: shmem: Do not free SG table of imported objects
      commit: e865da302039b08bb79f975b1d833d23b18d4bbe
[4/5] drm/gem/shmem: Initialize private objects via drm_gem_shmem_init() too
      commit: c4f13fcdc3a6e9c65dea9cb08ed31d61a0660f85
[5/5] rust: drm: gem: shmem: Implement prime_import_sg_table callback
      commit: b02086adbd53e36fab6d81202c518ffc1e0978eb

