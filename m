Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798505695;
	b=YsYoNsUTVe2lr5dG3n6L6dA8418JxTpxAtjFUt6eWgPQvocpxaYT/amPlcbvRETPzO6y
	 amJPITgPRAOitKFKBto/BSkDkKr4KuVsf+g05m71REAQ3DMzY6yFiZQeoHyMJ86Z05iPC
	 S9xMGqoMH/bc1zi0Wv72cNiuGj2LXChJ2q/pVkO3B4fK3+7yIdjg7U+XGO+tXwXfrfSv4
	 DDR8vya2AQ9k5NWzgxBUXsC3n/z2PEB/3Sx1F1zwN28EiqNFgOr72vW9nXPgG9li9+I+q
	 ZBH+1Oq4zIv2DyPo72ndCcMLoY6kpnepejXAZb30jpkQOmW8gkYUs9jxNdi0f7X8I2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798505695;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=ZFLXvBVQZ1+5yVJiEzjRUgAtW+BwVhCC8r7+oVn3uhg=;
	b=EH8uGNhnvM33YYnFZNN5/qDreKT2AyXvPXGkg5mHnsOglPbqnvqQUhyXMPYze66MYomh
	 XXGAYCHQUS2e4Ill2CDXhQjcdrCv+UTNUlhwqmRPZfg0Tk0fFEbXDFNv8zGMy3yQfkTOn
	 Vrai7E0FY/3nAneOBFy/Ja4jGQtrixTbNFJNTXCx+HSpN5tQomWHQxPFPt/BGvpel84E1
	 R5c7A8MIXaPleTqN/eE5l7h3kNSdidQublS7leHt6d7MERVNC12LnPP/b4LEwhDe/0L6N
	 SHbc6vsW0dvMb02qS1pdRBc3bIkrE6BaOqNGO/yvuMI/4CRYeNbjKLURBbhFl+PoPfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CJOSuJQE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C46F5606A31F;
	Tue, 29 Dec 2026 00:54:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CJOSuJQE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 75C3A1F000DA;
	Tue, 29 Dec 2026 00:54:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798505695;
	bh=ZFLXvBVQZ1+5yVJiEzjRUgAtW+BwVhCC8r7+oVn3uhg=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=CJOSuJQEAHj04H8qHMYzZjtYF2zZnD/EVDEYsGdcGGnfuVCF36Kkb3X9W+MfbWMID
	 nm8l8b8GJPEAjbZ6VsWLDmNILwYHk4Ml7HboFToP8eDTXXrk+UB+Bi0OD+XVM2eHsG
	 OkAFr7Jf9HCxplXQMn7D4LETiUBR38tK+gZFHvCieP+gXdKgfzqUCyY/zu4l8CTHir
	 Z9j1D7WXLnrbARma2coM8x3/uTndQ0a/euvQIuLujGl7KKGOfo/yS/wF+HGooQSBtT
	 Ej6wRKqXfPSU4y0y/GQ5b70m4F5LwuenDX3mFQiLHZUs/QH4G9I7s80czjL2c5Gckd
	 v1fL7M8OjwfqQ==
Date: Mon, 28 Dec 2026 16:54:53 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Shengqiang Zeng <poilandgginchi@gmail.com>
Cc: FUJITA Tomonori <fujita.tomonori@gmail.com>, Trevor Gross
 <tmgross@umich.edu>, Andrew Lunn <andrew@lunn.ch>, Heiner Kallweit
 <hkallweit1@gmail.com>, Russell King <linux@armlinux.org.uk>, "David S.
 Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, Paolo
 Abeni <pabeni@redhat.com>, Miguel Ojeda <ojeda@kernel.org>, Boqun Feng
 <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, =?UTF-8?B?QmrDtnJu?= Roy
 Baron <bjorn3_gh@protonmail.com>, Benno Lossin <lossin@kernel.org>, Andreas
 Hindborg <a.hindborg@kernel.org>, Alice Ryhl <aliceryhl@google.com>, Danilo
 Krummrich <dakr@kernel.org>, Daniel Almeida <daniel.almeida@collabora.com>,
 Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot
 <acourbot@nvidia.com>, Onur =?UTF-8?B?w5Z6a2Fu?= <work@onurozkan.dev>,
 Nathan Chancellor <nathan@kernel.org>, Nick Desaulniers
 <ndesaulniers@google.com>, Bill Wendling <morbo@google.com>, Justin Stitt
 <justinstitt@google.com>, netdev@vger.kernel.org,
 rust-for-linux@vger.kernel.org, llvm@lists.linux.dev,
 stable@vger.kernel.org
Subject: Re: [PATCH] net: phy: qt2025: request firmware before starting the
 MCU
Message-ID: <20261228165453.1e4c3a61@kernel.org>
In-Reply-To: <20261217-batch4-work-v1-1-c79d6dcf4262@gmail.com>
References: <20261217-batch4-work-v1-1-c79d6dcf4262@gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Thu, 17 Dec 2026 15:40:28 +0800 Shengqiang Zeng wrote:
> probe() starts the 8051 boot ROM before requesting and checking the
> firmware image. A missing image or an image larger than the 24 KiB program
> memory therefore leaves the micro-controller running after probe fails.
> 
> Request and validate the image before the first register write. The
> successful initialization sequence is unchanged, while these firmware
> errors leave the hardware untouched.

Presumably it was running (boot code) already before we started
try to load the prod FW. Entirely unclear to me what you are fixing
exactly.

> Fixes: fd3eaad826da ("net: phy: add Applied Micro QT2025 PHY driver")
> Cc: stable@vger.kernel.org

and you even CC stable so you apparently think this is a major
user-impacting bug? Please explain in the commit message.
-- 
pw-bot: cr
pv-bot: slop
