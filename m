Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796241161;
	b=FJyl1y7zimtWFlXkXagSdKo+VNABX3b2V9VgXj5bze9eYIP/FcUkGc9SLYqJoqsxJHzJ
	 tQ5rsRYoMCgadZ9zPjGfnxuNQPPBZcR94fgSdf9oEBGJZO0U8JiLKXzZkhGaoW6rX9S2j
	 4uT5SF6wddjJjvJbLI90CAwe1UOdWYVlSEe0U9k3M+1MPXG6YUyKOpf0idqgG0n/RHcph
	 EBK/z45bpgGr7BXxptOXAwEQtAuvQ46r2l/kxmODptOBoy6P89VuP3tePboaYDAhYLOvL
	 q80FNpmk/PLHlpG9jMo7rYyDip/4IjuZ6tR4nmziNIXt6K9kNqKiXIhx1WcVA79I8Mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796241161;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=ztO33beOvV1JxOyTpM+Km6Ax/refsDW6qjJTmlj95d4=;
	b=asDWkdT0puc6EYsBp+bMwQF8XOkpoVsc+uhORGfEN+0EKXkXChgfUI9lvHxY75akbv2T
	 N2dANhR9fZXQXqz8H0f2rou1J4C8Ju23XBNApRv1hLF8VBX5BF9DwyWHOxPzIHEGRih6h
	 G9fpoin6YCypbbXgUomjftS2W1TG+MWwpVDIQMgCAVn2Z/g+rQ/hMeVTm3iOzR57AwbZH
	 GlkhPXmC0rxixwwBdEcTb0UQCKJPDaxP+xY68f6FNLmtCNdnHvorA/IjsWx6HthsHSmpt
	 gjgpymxrZ26xE9Eta8QX36XbC9zmIb+IxGkbxvwnRJljFU8fUisj3NHnZVVctG9/hdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RoqvAYMk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11F82606A322;
	Wed,  2 Dec 2026 19:52:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RoqvAYMk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0F7F31F00893;
	Wed,  2 Dec 2026 19:52:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796241160;
	bh=ztO33beOvV1JxOyTpM+Km6Ax/refsDW6qjJTmlj95d4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=RoqvAYMkt1M4zlnNd5C0vAdQFPIthO6KtULL6qld1KCJg53oFgW4hRtM55LZxHztD
	 8oLbS+XW9NIQINBF79cIb506NWvzH1+ye+YfF7Y2f+nhcLX07SPvRuATrUty118S+b
	 eDiTUdjpDjhvT0Bmiyet6g15zJtbSpiqhdWZhl8MbjbgBNLKU/868tH0nUY4hrTbkQ
	 BNpOeB+pVdR8R7uJVLELK7QRyAsPH9ZBXfc2tkGddaHBYEfd4MYMDnMYfK93F8AIZf
	 jWU4x1xw1yBme3oRFVcpaoLj5q4DF027NYaKgpvPoESPwNF0U4c1PJmvk5+LyYs9JA
	 65Cgs5kYCNcAg==
Date: Wed, 2 Dec 2026 19:52:35 +0000
From: Lee Jones <lee@kernel.org>
To: Jerome Brunet <jbrunet@baylibre.com>
Cc: Heiko Stuebner <heiko@sntech.de>, Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Thomas Abraham <thomas.ab@samsung.com>,
	Doug Anderson <dianders@chromium.org>, linux-clk@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH 05/10] clk: rockchip: cpu: Allocate rate_table before
 registering notifier
Message-ID: <20261202195235.GD98551@kernel.org>
References: <20261127192620.3443537-1-lee@kernel.org>
 <20261127192620.3443537-6-lee@kernel.org>
 <mv1weFx4Tu6q87HJMrFzKA@sntech.de>
 <20261130145138.GB90630@joneslee-mac.roam.internal>
 <179623822878.3767986.14190863098513127419.b4-reply@b4>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <179623822878.3767986.14190863098513127419.b4-reply@b4>

On Wed, 02 Dec 2026, Jerome Brunet wrote:

> On 2026-11-30 14:51:38+00:00, Lee Jones wrote:
> > On Sun, 29 Nov 2026, Heiko Stuebner wrote:
> > 
> > > Am Freitag, 27. November 2026, 20:25:29 Mitteleuropäische Normalzeit schrieb Lee Jones:
> > > 
> > > nothing against this patch, but it's interesting that sashiko did not
> > > notice that rockchip_clk_register_cpuclk_multi_pll() has a similar
> > > pattern?
> 
> Those and the other pre-existing issues can addressed with followups.
> The rockchip changes are the only one that would normally go through a subtree.
> 
> Heiko do you prefer to handle these 2 changes yourself ? it might be best if you
> have other changes for us in this cycle. Otherwise I can pick this up directly.
> 
> > 
> > I have 59 clk fixes to work my way through.  Perhaps it's one of those?
> 
> Awesome. Could you please group those by SoC family for submission ?
> It would help with such questions. Thanks

Right now they are grouped by severity.  Let me see what I can do.

-- 
Lee Jones
