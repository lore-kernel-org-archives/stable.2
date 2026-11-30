Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796031515;
	b=sIugTZqcwX15l2q31A2sKk5JYk6FjefuFvpPdThQj5jZGs1XW7pEs8xle20+xvDxrtJ+
	 fym00bI7NUz2RsQySCw9lyYO73TSQD07fsYrqLbkNurr8GXuCSBQjmpP38WVPl5+cUgvt
	 ex1jSSNPM4/dPFNMWxJvTSpdcfAlXViZ3fLnTgW4ROXgdxAWnpL4yZpvxRGxn94HsnMEW
	 LcIxmRGibIaBM5U4CYvxWcT/Yb9/AYqzz/ca7Qq7v1Xl/Pw7UWI9busgf5QV+siAg9Z3w
	 k5NVE9h2gPkBUoBwovXAr1c68L7eVC6yIol3eM+IDh2d7G/DyyoAB5AN1MOY7vUrnug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796031515;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=sOhxc+PuJUiPANvGSGN3cdJm4Rb5ZUs5CXwQdvp6hpc=;
	b=szV81LhzdrupYeeB2behMvRBP4dns34dKGBmp+crR0uE1noadpxYSLFa6oeWZdjH5D4M
	 JjFV6d/geBKcjgcL8M38zeutUJaWl547J/44WPZYswdt37BxKAOUryaaYwkdSHOw6QP5l
	 gOoZTYnjekr0bL1WKoxW1vR18i95KeRsCb235eS4B9hgolAz2Y0vhL3kmXfcmbpfcHVyc
	 JUYPinwEGiWrM4cMY/gzc2JITRM+vmUn54iygUN1F1KGkSJ8LjgpVZbUOgpSzHwLqPOuk
	 amHwib5epcsXH9Y40o2xDbRaEMEsvXKeQmv0umO47ChN2YiIe+1hPt8VcGuYPgz5RtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hpyv4AXG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B279E606A336;
	Mon, 30 Nov 2026 09:38:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hpyv4AXG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0B23A1F000C1;
	Mon, 30 Nov 2026 09:38:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796031515;
	bh=sOhxc+PuJUiPANvGSGN3cdJm4Rb5ZUs5CXwQdvp6hpc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Hpyv4AXGiRV654CwQCr2SFfq0LbcUb/bD22A8+gf8REmFr2//zzeIIl6j0n6lXZoZ
	 0OsGsBeAFngBqJSixBxrZaKJ8KSF7jkaEp4NcVkadTsvTBXKoZZr+yKH+jNQScXuPR
	 2dqW0gQDymHC6XAAvlQMqSPNBxSZL+fCHXI2iNBuSkK3jRyUAKxrt3F41b30uBK//U
	 jr4BpfKMKPUC1aVYjLCA7TJs47ObLR554YeaLTf6OtcX6Lk72HwnhNxyku+/qNhIGf
	 NrXGQdKaOoKpJz+De1PKXH2rqWXPBMe1ZiPPWUMM61QRJ3XuvsAor4UsyIoRJsskEY
	 A7lmx5Z6wMf0Q==
Date: Mon, 30 Nov 2026 15:07:40 +0530
From: Naveen N Rao <naveen@kernel.org>
To: Nikolay Borisov <nik.borisov@suse.com>
Cc: x86@kernel.org, mhocko@suse.com, kas@kernel.org, 
	linux-kernel@vger.kernel.org, Dan Williams <dan.j.williams@intel.com>, 
	Kees Cook <kees@kernel.org>, Ingo Molnar <mingo@kernel.org>, 
	Vishal Annapurve <vannapurve@google.com>, Kirill Shutemov <kirill.shutemov@linux.intel.com>, 
	Arnd Bergmann <arnd@arndb.de>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Michael Ellerman <mpe@ellerman.id.au>, Suzuki K Poulose <suzuki.poulose@arm.com>, 
	stable@vger.kernel.org
Subject: Re: [PATCH v2] x86/devmem: Drop /dev/mem access for confidential
 guests
Message-ID: <aw1DUmw8QakPupCo@blrnaveerao1>
References: <20261127154211.21360-2-nik.borisov@suse.com>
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
In-Reply-To: <20261127154211.21360-2-nik.borisov@suse.com>

On Fri, Nov 27, 2026 at 05:42:12PM +0200, Nikolay Borisov wrote:
> diff --git a/arch/x86/mm/init.c b/arch/x86/mm/init.c
> index 079f8c7e9e3c..8768508f3c6d 100644
> --- a/arch/x86/mm/init.c
> +++ b/arch/x86/mm/init.c
> @@ -8,6 +8,7 @@
>  #include <linux/kmemleak.h>
>  #include <linux/sched/task.h>
>  #include <linux/execmem.h>
> +#include <linux/cc_platform.h>
>  
>  #include <asm/set_memory.h>
>  #include <asm/cpu_device_id.h>
> @@ -866,6 +867,15 @@ void __init poking_init(void)
>   */
>  int devmem_is_allowed(unsigned long pagenr)
>  {
> +	/*
> +	 * Enforce encrypted mapping consistency and avoid unaccepted
> +	 * memory conflicts, "lockdown" /dev/mem for confidential
> +	 * guests.
> +	 */
> +	if (IS_ENABLED(CONFIG_STRICT_DEVMEM) &&
> +	    cc_platform_has(CC_ATTR_GUEST_MEM_ENCRYPT))
> +		return 0;
> +

You can drop IS_ENABLED() check there -- devmem_is_allowed() is only 
called if STRICT_DEVMEM is enabled.


- Naveen

