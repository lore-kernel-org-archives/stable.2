Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797585838;
	b=smM27csj2uxE6Izu5R6YjtHkMRsvtZ5uG6doP5290+U7CT7WMUWPG8vfVGZrYbKnvIMU
	 qLUJS7xQ4DXg385XOLuPlT7cOfgrPT0kM+mRSVOmlcwljfmTBj8v4BM7/eHakH8sIkSWN
	 Y/FUR6UqegaSOifEpT+TEPDvgWdJcoYkzNt77b7UwlHFaanCGrARsWjzFmGb27YHsHTWR
	 O7pYad/bjI4zbmtGUzPmN+AEMNrjyRXG/74BJ87Xg35TPNAZrkovCA6755litYQjLjDPy
	 muWIfYjvGtOBlWre3/XdILk8s9Gj8TV0VkncGU1Gnz7G45/EHRNu7lbF9eTdUrqBaqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797585838;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-MBO-RS-ID:X-MBO-RS-META;
	bh=bUbVu2wuaRtwjaj3i+aM8/xH3wyHlzWaak6kdvtBl7I=;
	b=MEMJhCTRKxK3WwVSAeMqaXoIymRsPc0y/HPsvRrn6AvzY8M/rF8zJzGmwwwGAdKorvN6
	 wjmPAxpLDNgNGD93R+KG5sFAjrY5qZVoqwRPIl9P4OVWA3sjVZC3I6TKEWft46V3fTkTQ
	 kZnaXxqquwtRf8IPWuQ6evIeCcvYhyuS8gaX2eRvwSS0xPxEAcREiUr3YaSmJzlxs64+p
	 lL6y3YLu8ivYlaNXnYNkZaYGNEBINsqxr94B2VMJ1aK6dblfA3n/6GK3H6WOmN/zorPwP
	 jHkXY9BAX3DpLMhJnI8kaHIg5I8rXUFTsx7VIobqVF/HUm1KxoUtq2/z5HQExZDsczg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailbox.org;
	spf=pass smtp.mailfrom=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=jXjIFJkr;
	arc=none smtp.remote-ip=80.241.56.171
Received: from mout-p-201.mailbox.org (mout-p-201.mailbox.org [80.241.56.171])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 653F6606A32D;
	Fri, 18 Dec 2026 09:23:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 653F6606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailbox.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=jXjIFJkr
Received: from smtp202.mailbox.org (smtp202.mailbox.org [IPv6:2001:67c:2050:b231:465::202])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-201.mailbox.org (Postfix) with ESMTPS id 4jrMfC1lCwzMlqG;
	Fri, 18 Dec 2026 10:23:47 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1797585827;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=bUbVu2wuaRtwjaj3i+aM8/xH3wyHlzWaak6kdvtBl7I=;
	b=jXjIFJkrimKNGU0bbGoa/MJEV2na2fPVaf8HzD9/ssFWZGkMUpim5kX3MB0yNp52543ouZ
	9wj6AEs70sxHzrWLCLlGB5Fs8cQuQWDGs6K2oYVdRdQOkmdzHr8LFSFiF1NF/aIA3397Ds
	CFWxCAg3aEFyEIb5xfRGBupRdIHD5xSceg8Kf2Fre2MERw2KG12fVfySvYnwLaPlL42jWa
	FrnF9/KbcXn4fOKC0gE4tUkfxqQUfC5tlAGZ40ge4qc03mTwOlD2FyAvUASXOOVnqGeVi7
	TAltcEPWNrTmwQjd4lFDsugtL+qUf5SjPkVlStcAyAwaO0TLVxhBl49iZGQqMw==
Date: Fri, 18 Dec 2026 10:23:45 +0100
From: Benjamin Boortz <bennib@mailbox.org>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: stable@vger.kernel.org, patches@lists.linux.dev, 
	linux-kernel@vger.kernel.org, torvalds@linux-foundation.org, akpm@linux-foundation.org, 
	linux@roeck-us.net, shuah@kernel.org, patches@kernelci.org, 
	lkft-triage@lists.linaro.org, pavel@nabladev.com, jonathanh@nvidia.com, f.fainelli@gmail.com, 
	sudipm.mukherjee@gmail.com, rwarsow@gmx.de, conor@kernel.org, hargar@microsoft.com, 
	broonie@kernel.org, achill@achill.org, sr@sladewatkins.com
Subject: Re: [PATCH 7.3 0000/1124] 7.3.10-rc1 review
Message-ID: <ayT7jDK4GVlSeQGc@bb-82jq>
References: <20261216145342.712504757@linuxfoundation.org>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Disposition: inline
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
X-MBO-RS-ID: 583489b8f3a90b4b8d0
X-MBO-RS-META: t3tma9sxzh6ynh7yxffg3ua43deec6es

On Wed, Dec 16, 2026 at 03:35:41PM +0100, Greg Kroah-Hartman wrote:

>This is the start of the stable review cycle for the 7.3.10 release.
>There are 1124 patches in this series, all will be posted as a response
>to this one.  If anyone has any issues with these being applied, please
>let me know.

Build and boot tested with QEMU for x86_64, i386, arm64, and riscv
across multiple configurations, and boots on AMD Ryzen 7 5800H.
No regressions observed.

Tested-by: Benjamin Boortz <bennib@mailbox.org>
