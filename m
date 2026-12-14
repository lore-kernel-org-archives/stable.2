Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797288436;
	b=QXJ5JKX8eLNuAyGk28VfWA9mMFumczYh7PtmgwrVOeW8evLGKtMqpBXNnAZ8GzWD4TtA
	 kCfEO0jAiDEnrU6CobroBgfmTKlNZxaTXOSNatuJSeE5i0+PEVasmcoZDzD1ytWljQKs5
	 3DS0srGWTpR4NioTs5BI31S9zA3utdZIGGeRtJdZbvFQ6tm6Zp41uffw+9VkE1QBwsl6Q
	 aPkzKKg/CF6TU8jwBVOf+3gJv8U7CslbFbKM90pWDED+Wv5OuiQxAYtVgM1Zayhw8Duyl
	 eyYM827lVRZMLbrKI3HT/dSm9OFLabmMBFgv7kaCGHeA+9kqqfYe38eV7OsBI97HDoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797288436;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=d5PVrNvx1dXZqRy4/i9mXuF/j4DTZnTtc1L9BV0W7aE=;
	b=taSvEK8kRxwgtO7sDR1d1ZGVLvXS7uJRFKgL5MX1K9IdSPHpBLn/8bF7rzDEisDVq7kW
	 YN6+Bd8Km0UmUG9mejLbwWwVliXcXv4sWuSwkjpik1GGrmW/ega9QyhBVDAsZO67eOu71
	 cuO3GEb3YxUdIatZDlWZEQjsQ0zWMxTFl0/V2Zvb8sv2PAqMrPS9IYTIYlHoBnvOYeBis
	 R0CqrkLc5fK7A/6PrkoDs3/3u/exJ7G+OGJQjsNV4QBn/Z6Rdv8Xrn6iDL/NImYE/eYa5
	 MvYD+4UBVFLN5QvVSnc0RvcwbMKUbhiMFzzux6jTeY8RHFeAcE9OWi2HCnORHi7A94g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d+EEcTHO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70D99606A31D;
	Mon, 14 Dec 2026 22:47:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d+EEcTHO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 188FF1F00936;
	Mon, 14 Dec 2026 22:47:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797288435;
	bh=d5PVrNvx1dXZqRy4/i9mXuF/j4DTZnTtc1L9BV0W7aE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=d+EEcTHOaY/wBe+Nw7vPgyCQwLOWj8rUC7GZpnZG73+xjSLI8h/mQQzFWPuo7PfTv
	 Qc7LUFTslU6viPRnSC0XWbZqxioUBXPAKRStT886FsIy3d12SrIHsSZezuCofxw9Lj
	 hsF52Sd0CaBCETsrUC163omENLzePBOX6YshifuQAfQiOycRl96tUe4TqhiI6V1ozJ
	 KVVtN/cAN0kIEKnoxX6U5mtBqA79dboZE4RCxWLSyJdDsBT00iEuPmPAzLJePpyFvn
	 PCEYOv4sIn3jkhnYqUkzY2GVfIs8L1L2bfFAHAvXkenytuDKvI40p7pK/LItrirysE
	 7GZ2I82cQh4fA==
Date: Mon, 14 Dec 2026 23:47:11 +0100
From: Andi Shyti <andi.shyti@kernel.org>
To: Sebastian Reichel <sebastian.reichel@collabora.com>
Cc: Heiko Stuebner <heiko@sntech.de>, Wolfram Sang <wsa@kernel.org>, 
	Jensen Huang <jensenhuang@friendlyarm.com>, linux-arm-kernel@lists.infradead.org, 
	linux-rockchip@lists.infradead.org, linux-i2c@vger.kernel.org, kernel@collabora.com, 
	stable@vger.kernel.org
Subject: Re: [PATCH] i2c: rk3x: Do not sleep in atomic polling transfers
Message-ID: <ayBx3ADXCZ459bfE@zenone.zhora.eu>
References: <20261127-rk3x-atomic-transfer-fix-v1-1-076c94c07241@collabora.com>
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
In-Reply-To: <20261127-rk3x-atomic-transfer-fix-v1-1-076c94c07241@collabora.com>

Hi Sebastian,

On Fri, Nov 27, 2026 at 01:33:05PM +0100, Sebastian Reichel wrote:
> On the RK3576 Sige5 during shutdown the following trace appears on
> kernels with multi-core support and lockdep enabled:
> 
> [  167.961946] WARNING: kernel/irq_work.c:296 at irq_work_sync
> ...
> [  167.963902] Hardware name: ArmSoM Sige5 (DT)
> ...
> [  167.972228] Call trace:
> [  167.972445]  irq_work_sync+0xe8/0xf8 (P)
> [  167.972796]  disable_irq+0x44/0x60
> [  167.973101]  rk3x_i2c_xfer_common.isra.0+0x254/0x708
> [  167.973544]  rk3x_i2c_xfer_polling+0x20/0xa0
> [  167.973925]  __i2c_transfer+0x180/0x9d8
> [  167.974269]  i2c_transfer+0xc4/0x180
> [  167.974589]  regmap_i2c_read+0x64/0xc0
> [  167.974924]  _regmap_raw_read+0x120/0x468
> [  167.975283]  _regmap_bus_read+0x4c/0xa8
> [  167.975626]  _regmap_read+0x6c/0x260
> [  167.975945]  _regmap_update_bits+0x104/0x160
> [  167.976325]  regmap_update_bits_base+0x5c/0x90
> [  167.976720]  rk808_power_off+0x70/0x110
> ...
> 
> Avoid waiting for a handler from another CPU to finish to fix the
> problem. At shutdown time this won't happen as the other CPUs are
> already stopped. Apart from that disable_irq_nosync() still prevents new
> invocations of the handler, which is what avoids the spinlock recursion.
> A handler already running on another CPU is serialized against the poll
> loop via i2c->lock.
> 
> Cc: stable@vger.kernel.org
> Fixes: 19cde9c92b8d ("i2c: rk3x: fix potential spinlock recursion on poll")
> Signed-off-by: Sebastian Reichel <sebastian.reichel@collabora.com>

pushed to i2c/i2c-fixes.

Thanks,
Andi
