Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798618773;
	b=EDi743uyAQNZ9MBpY1zoZDPM0uFLPl6rxb6WA6SKdjUlhGBrzpTEMd4nXtKoKNCQbvN1
	 iCHLGmJkgTWCPs9YQlJ/jK1PVpKl4VKOhvoHPsuZDfmeJzWEtxtSnMCMVf1JpYKpK2eJp
	 tmXlOBUcNIIYRw/KXesyb5QIvNHwpbx8oY2Q+WCOAuo+6sx2/fBYoyc1uJlKtgK5ePKd8
	 h8s9LoX/XF7h/xf5bPZRfAx7iLxkDALcWquESs+f82w8GXzylcxUM/fA/dVi9hXfXkFQz
	 ku97ejfKXvd7nKci6fi8vBGnnD2LHo7OyEDhoRQvJiPQFJ4ZKz19q1pSH+MOyQLoigw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798618773;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=en2IJyjea8i0/jQFOEXVW2y6m8la8gNVfcTjcORHrHA=;
	b=xg1v7L6ED4gERV+Gz5S7YBsTpRuK5z86x1hevOGzAQOuuXaAZVoT3MBV3zmkTBBxsJzj
	 QCLM/gKgAZ8Q49n6njCacWzAplwA01OSt5kmPSnzzFYEh4+zpHUuKSEV8p9V1QW/zXFcg
	 jVAhoKIYyPRonmhUhMddSYsmflZI0O/G0019n2n5PPD9z9dDCZXZRQib+XrNZ87TwBOZ9
	 Xu1PveD76b9iNPGpOD75bVa5RdtnCfAB7x74OxK3GEUZ6Oe2/rEW1L5gzBpJal9ZXj0P1
	 oZ6V8TL7RQXX9DuUAoiJnwwzVifaN9xCITqFSU4aDrWsMRWIWuD07wAsmj17COu4kUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=jfhR3zFV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4C49606A31F;
	Wed, 30 Dec 2026 08:19:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=jfhR3zFV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 01AA21F000DA;
	Wed, 30 Dec 2026 08:19:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1798618772;
	bh=en2IJyjea8i0/jQFOEXVW2y6m8la8gNVfcTjcORHrHA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=jfhR3zFVkjU+uIrGitBiJ00tDOPjFZx1zthfFqoSLILrl5rNe3UFi3N8JPRBSOjz6
	 6oaX4vrF7fLT5j16vcKVCx5JH+zUy03ueFuGJdw4F++6UUgKqZCC4AbIRUxheOrxEr
	 O6BR/DhRe0vMZM34TTAdV9GW8hEydvIcaHmnWtRw=
Date: Wed, 30 Dec 2026 09:20:05 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: l1ax@pm.me
Cc: heikki.krogerus@linux.intel.com, linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] usb: typec: ucsi: acpi: Add quirk for ASUS Zenbook S 16
 UM5606WA
Message-ID: <2026123050-charcoal-eastward-f6b5@gregkh>
References: <20261230-ucsi-um5606wa-quirk-v1-1-e7c076e38e94@pm.me>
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
In-Reply-To: <20261230-ucsi-um5606wa-quirk-v1-1-e7c076e38e94@pm.me>

On Wed, Dec 30, 2026 at 11:49:06AM +0500, exioz via B4 Relay wrote:
> From: exioz <l1ax@pm.me>
> 
> The UCSI 1.1 PPM on the ASUS Zenbook S 16 UM5606WA (BIOS UM5606WA.321)
> has three firmware bugs that hide all USB PD power information:
> 
> - GET_CAPABILITY reports no optional features, so the driver never
>   issues GET_PDOS, although the PPM supports it. No PDOs are registered
>   and the port power supply reports 0 V / 0 A.
> - GET_CAPABILITY reports bcdPDVersion 0x0030 instead of 0x0300, shown
>   as PD revision 0.3 in sysfs.
> - GET_PDOS always sets the CCI data length to 16. For port Source/Sink
>   and partner Sink Capabilities, MESSAGE_IN[0] holds the byte count of
>   the PDOs, which follow from byte 1. Partner Source Capabilities start
>   at byte 0, without the count.
> 
> For example, port Sink Capabilities read as 08 2c 91 01 3e 45 41 06
> (5 V / 3 A, 20 V / 3.25 A), while the Source Capabilities of a USB-C
> monitor that supplies 60 W read as 2c 91 11 3f 2c d1 02 00 2c b1 04 00
> 2c 41 06 00 (5/9/15/20 V at 3 A).
> 
> Add a sync_control wrapper for this board that sets
> UCSI_CAP_PDO_DETAILS, fixes the PD revision, and returns GET_PDOS data
> without the count byte, with a matching CCI data length.
> 
> Cc: stable@vger.kernel.org
> Signed-off-by: exioz <l1ax@pm.me>
> ---
> Tested on v6.18.68 (UM5606WA, BIOS 321) with the same change;
> mainline build-tested only.


Hi,

This is the friendly patch-bot of Greg Kroah-Hartman.  You have sent him
a patch that has triggered this response.  He used to manually respond
to these common problems, but in order to save his sanity (he kept
writing the same thing over and over, yet to different people), I was
created.  Hopefully you will not take offence and will fix the problem
in your patch and resubmit it so that it can be accepted into the Linux
kernel tree.

You are receiving this message because of the following common error(s)
as indicated below:

- It looks like you did not use your "real" name for the patch on either
  the Signed-off-by: line, or the From: line (both of which have to
  match).  Please read the kernel file,
  Documentation/process/submitting-patches.rst for how to do this
  correctly.

If you wish to discuss this problem further, or you have questions about
how to resolve this issue, please feel free to respond to this email and
Greg will reply once he has dug out from the pending patches received
from other developers.

thanks,

greg k-h's patch email bot
