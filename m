Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797697822;
	b=gGp6UVTDEXs/Tv4zYnSlUAYF3ZAsnxwsRkRer58Onz1Y/7pD61F17b22O8+KovNHAi53
	 9tiqvLHFnoCM7PL6Antb1nh+P10c9hfPz0Fezj4X20iwdoZQWULGnaC08laKin9n4ntnr
	 rdkaf9dgS/RuPhuf8tjRpxNw5CSOc8swtoMkC23lE4sLmIxpGIV73WYMRSnx8iil665cV
	 XWmnJfMLFeZb/C49l+sW/NGO5zJNj97/HgA8pmk+6AvUNidqQqFfZteqkcnsWc7Z0Evm2
	 CJc+S0m2CvQpGkxJCCcvGFMDBKZqtPG4e83JUNgzA36IgJXfMBbweteRZcS9fnPnSEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797697822;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=kxUdHWtY9S1S5gFOF9Ie+TiOWYaMILH4R/vDqYFLw2E=;
	b=xfWaKDS03HqmoQq0zJM5POsmsqD4nSJQQ7i+g/alsWO0ckN4f8D0Jsunk7p7iXXPEU2A
	 TbzFMLw3DyaE/kQpMtFoF1MVwowidbjhxmAk6DK24KtlehWv5caeVDKvyDHYiHKTI/5G3
	 w+lN7TscCu1tALebHem58di0e2VvI0EcmnGeYp5Pix29OgkMK0wrSejm8rz5RJXdQ7tKK
	 jhk/U9WoJtRZJVJGb1HmEpdrdap4iD8F9QO2JRCnNGqd5IAMqmM+fMN3Y7PukrbsJliLi
	 fusG0JfZbsF3+3OvI8Dk5fD3ipqX/ovff4AffLo4qlaqA0FHHRfyKcfn59Q79CD4OUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VtiiomVW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C7D2606A333;
	Sat, 19 Dec 2026 16:30:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VtiiomVW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DA0FE1F000D9;
	Sat, 19 Dec 2026 16:30:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797697822;
	bh=kxUdHWtY9S1S5gFOF9Ie+TiOWYaMILH4R/vDqYFLw2E=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=VtiiomVWf+xKXfp11fxbCbYe4HDjRlRdXFnAlkA0UULZhG99HHZEfdL+c0QCofA8C
	 InwqAokK80P0auIcCCbhkF0OGkVQfQb6I625WcIA9A/SyCP7nnJF26FyUVoSkQj8xD
	 Aa3GKZq/a5IqRVQ2uzZytI4iuOeF3lXFDi4dnqYo=
Date: Sat, 19 Dec 2026 14:52:26 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Shiva kumar Martalu Gachanti <shivakumarmar@chromium.org>
Cc: Alan Stern <stern@rowland.harvard.edu>,
	Griffin Kroah-Hartman <griffin@kroah.com>,
	Oliver Neukum <oneukum@suse.com>, linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v1 1/1] usb: core: sysfs: return -ERESTARTSYS when device
 lock is interrupted
Message-ID: <2026121905-arson-making-fbd2@gregkh>
References: <20261218110615.3324913-1-shivakumarmar@chromium.org>
 <2026121817-scooter-unworn-7e06@gregkh>
 <CAJnA-v4PmK0PqDYXjpjgmntNHpdhR9EPod5sMAcUXnLFhT2_6w@mail.gmail.com>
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
In-Reply-To: <CAJnA-v4PmK0PqDYXjpjgmntNHpdhR9EPod5sMAcUXnLFhT2_6w@mail.gmail.com>

On Sat, Dec 19, 2026 at 07:07:50PM +0530, Shiva kumar Martalu Gachanti wrote:
> Hi Greg,
> 
> > This change doesn't actually do anything, are you sure you tested it?
> 
> Sorry for the noise -- v1 accidentally exported only a follow-up formatting
> commit. The full diff is in v2, and I build/boot-tested it on a ChromeOS
> 6.6 device.

Please always do work against the latest kernel tree, 6.6 is VERY old
and obsolete for any new development, you know this :)

greg k-h
