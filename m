Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796895600;
	b=ThPt+sQOlchtyi3cuEZk2ZDp3EJa5xSeF6spTD5I2Jcv+Tg57CoyrG1t8Wlkyxf/mGGp
	 BgmfCuhVQG/cgQxTKQGNkR+cIauUl6gX+uWbEb4bqDrpsBVfCebQQkQ1U54V18fWEdv5h
	 jtYvDZqfFvWelAZotbIqrtjmiG2Fm8jZBYZd5u2GAkaNVLo45YIVJKDXe1MBRZuSf96ND
	 VYnEbOsNq4oOEXCy8p5nwrKeMdnMc18qLqTDrNGIDXe2nK/eqc5yM30ba/BSeAlTyRlYT
	 uD2YALuyTyv7kBlZMF8EME30WQxJeXADr9OCk+x3BpWraZb2D8IBL7cpDeF34vTqlPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796895600;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=Go25bzfQZmNBmELN8LpYnxMKX99ZXVhEBoacg5wUx8U=;
	b=fs7I6QNrXwHeo5Pm7qpi+01kcywZK4Uz7rtQql7Ek5dowQpW03XI0zsG5R1KBUc3kAue
	 X7WnuUlxknlNSCzAPmtk+PHusHH50tXp2U4/2sS+8OsblRuPNpxGdHYz7kk0XJuKwhAcV
	 h5E1Ln81CnX8I+VsAVi4WUPjuA0V3zzQi6PCcrO8L2WTdc1D1ZxPBrshhdOe0lFChrygm
	 +gMGinjFsLSJbZ8roiikjNvMVvSNGk/eGLlZ2y533ScQGEq+L+XBDV9e9Iwfu9Xi93aJR
	 o7k38nETEPVLb3kWRmwV6UQ+al0G8xnZ1Obcnzkf2brReQ8FTkcPfWwe8ghskanqPsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nuFCLJv1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E478B606A31D;
	Thu, 10 Dec 2026 09:39:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nuFCLJv1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 351DF1F0092B;
	Thu, 10 Dec 2026 09:39:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796895599;
	bh=Go25bzfQZmNBmELN8LpYnxMKX99ZXVhEBoacg5wUx8U=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=nuFCLJv1/G5jIzNAzO2bi9MeMexMCxB99y1zTrNe/GSaZSACOO4WrRb08VsNwr8vA
	 ic5wX4wHmdnefcpn/vH2ImZmHxxH9MkIEXSTTvet+IuEej3JRK77LLssVpRj9IUaKQ
	 E8kAeU46T7WjZkAfccwroFv7mFmx/loN/eK0pB7Nlc//+ZMRkmc+jIQbMv73eZWcfc
	 /VKAI0pqvuY0mXBMaf88oSHxFkSTRqvnRpTLZV+YOaWelqiGekeHE8vfO8w8OSS18O
	 +beYLysg5VZdW57GixiDcMBwg6+OMiPY50QX5uEJH6aNsXf5sh7Ko0qcNYNL9SCDaz
	 V/KNUlejD7qOw==
From: Lee Jones <lee@kernel.org>
To: Lee Jones <lee@kernel.org>, Pavel Machek <pavel@kernel.org>, 
 Lin Tzu Yang <rongh7426@gmail.com>
Cc: Griffin Kroah-Hartman <griffin@kroah.com>, linux-leds@vger.kernel.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
In-Reply-To: <20261201062037.880601-1-rongh7426@gmail.com>
References: <20261201062037.880601-1-rongh7426@gmail.com>
Subject: Re: (subset) [PATCH] leds: trigger: tty: fix overflow in ttyname
 show
Message-Id: <179689559613.42891.1452516798071408272.b4-ty@b4>
Date: Thu, 10 Dec 2026 09:39:56 +0000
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
Content-Transfer-Encoding: 8bit
X-Mailer: b4 0.17-dev-80538

On Tue, 01 Dec 2026 14:20:37 +0800, Lin Tzu Yang wrote:
> ttyname_store() keeps whatever the user writes, without a length
> limit. sysfs passes up to PAGE_SIZE bytes to a store callback, so the
> stored name can be 4096 characters long.
> 
> ttyname_show() prints it back with sprintf(buf, "%s\n", ...). With a
> 4095-byte name that is 4097 bytes, with 4096 bytes it is 4098, both
> past the PAGE_SIZE sysfs buffer. Reading the attribute after writing
> a 4095-byte name gives:
> 
> [...]

Applied, thanks!

[1/1] leds: trigger: tty: fix overflow in ttyname show
      https://git.kernel.org/lee/leds/c/c9c2bd69ced6

--
Lee Jones [李琼斯]

