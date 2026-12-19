Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797683724;
	b=REEwiXFAavhlkdcvEBPa3gEZoO3Wxmk0vaw/CtIrAHqHUa9B8dmSS8VVsbM9+wquyFKW
	 A1ZsYq3r15Cz0RHRNk6dPHaCQS8ccWEXZRAk42WjNLTGxW0UeraAtl/bDIqMgJ78f5Ily
	 0vlqXLCzc8xrHQRzzDyAjojYyZ/YlYZsp3sZ7NYFukt2fH2fKAbA9shqXAO0BqAgZ1Rvh
	 oyZaU5hfYGZ9MIhY6n4ZH2g25+qCU+yP7RhnWUB3GnU4REiK5LIdgbQBDZGStBaZbUDo6
	 4Coym7eIzNO0yyHfQZamSLJEqUbYspCtdc8pUO25Hu63O+uZYgSLeFOwHY6l/kgEX+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797683724;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=cSj8ddGwbT52QMHRQNH6dqtMtkvvCEiwFZBaEUMQuqo=;
	b=T0IWkdgsja/ePRNwdc9GZIFXVHyYawyD8wmbpDQYEgxjppV+aVONQdJXryARI4yxNv/b
	 cvbZTIj7cKhSlbMKwCEL5yvAleohgBBUHXRgesZq0xGXLe6sLVvh21TzXPhyme3w6JIKl
	 CWDE2p3YRlKxCQ1bT0pHY5bn15TEB7TvZCA7L/Vdz2aiK7k8i+67PaocpZG0Fc1juHH8X
	 3p+GGTyV+2RejBaQJuHGSNgtUaH1UoP7D1qIKNuxB9FGVvrkDt7ISx/WeLIbGH10tFI0P
	 3HfLpJv1uNXs7z7Z2PFlXy8Uz1R5EiNCpSx+9kmn1Oei+2UcUOWrBnwa97eQw4RaxrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=yCPX7qwQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 467EE606A32F
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 12:35:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=yCPX7qwQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BE9B31F000D9;
	Sat, 19 Dec 2026 12:35:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797683723;
	bh=cSj8ddGwbT52QMHRQNH6dqtMtkvvCEiwFZBaEUMQuqo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=yCPX7qwQF2GRlr8I4Dj9HeaDqGnGmmxJCkHBcvc3/uj2W9bohBfV6juZwXfs3Hu8S
	 8C+v1Tvb+ZpxFgKbEeDd8O268sSHKpAzAiWqNedfl0qhwZAQdT8dihMbGuzD9gCuTr
	 Qmhp51cRNLQLyfAlXHn/u/XJOYoryf0GGkuyy3+E=
Date: Sat, 19 Dec 2026 13:35:00 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: werdy27 <werdy77@gmail.com>
Cc: stable@vger.kernel.org
Subject: Re: [PATCH 6.18 0/2] drm/amdgpu/gfx9: deactivate all compute HQDs
 before MODE2 on APUs
Message-ID: <2026121937-mule-playmate-ebea@gregkh>
References: <74A69D12-A084-4A32-AF0C-016610E07884@gmail.com>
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
In-Reply-To: <74A69D12-A084-4A32-AF0C-016610E07884@gmail.com>

On Sat, Dec 19, 2026 at 12:03:39PM +0100, werdy27 wrote:
> These two commits are in mainline but not in any stable tree, and gfx9 APUs (tested on an Aoostar WTR Pro with AMD Ryzen 7 5825U, Barcelo, pci id 1002:15E7, gfx_v9_0) keep wedging KFD after a MODE2 GPU reset without them:
> 
>   851fb23c38be drm/amdgpu/gfx9: deactivate all compute HQDs before MODE2 on APUs
>   6aa8bc0cd6f3 drm/amdgpu/gfx9: deactivate the KIQ before MODE2 on APUs
> 
> Without them, after MODE2 the KFD-owned HQDs stay active and the next HIP program hangs with:
> 
>   qcm fence wait loop timeout expired
>   The cp might be in an unrecoverable state due to an unsuccessful queues preemption
>   process pid ... DQM create queue type 0 failed. ret -62
> 
> ...repeating until reboot. Please backport to 6.18.68 and 7.3.
> 
> Patches attached (both apply cleanly on v6.18.68 and v7.3).

We can't take attached patches, please submit them "properly" as the
thousands of other patches sent to us are.

thanks!

greg k-h
