Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.69.126.157
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796472295;
	b=Sudkee3hkmXzFwoSevse549kBbUWHAjWLyWbv7V0wEHNtETY/t/0SWqX1ULIf2IyqJg9
	 1czeC73+U9aH93sGO4a8LMk511cVOuBtBEM/x5GFmEZhpg5yzLFczNmKXuD6zCb2UZ7to
	 x2F0dmXtQchimnPP6Q9D6Mzgh91HiG2e2h22JS3+nOOtnBvYZlmuHQEUa6Lqu4tV3pvon
	 FUcj1+biPZLgqW1YbQVwoBBc1hjfyCNMCW0QsW7xi3Hpcss/jDk2Ct4ajWT+eOGqZeX/C
	 iS/uXAr4Emxqz1ZA0vpF4s3mW8jJ0craDu0mIozAap4NaEjoKC5puTyatfw1a9p4oug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796472295;
	h=DMARC-Filter:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=O4LwAlQyYabnESngVz/Xw0EXO0dXL8tW2FeKsVAR0oM=;
	b=hUpYPElH1ekoxTrrq58cwbiS9aj26JOSkt8w2df/UDjc/y8eVgC9DlE1yTwgrGmcYjU8
	 UoADCUPxVMSXP0MVjJFhqBKaiY4DHm01XxQO7w5JjybNd/n2VVyzfJlXdeEA2LY4mugso
	 572jyPRTKmr3OO4Proo5gnwY0RkPHj1raa1akipIlAwZV1gDCG2rJoDd1wcko70wg/0Qu
	 CDwhIqOVDtW6oRJyX6e2TZ2Yun0qODCr0vnNWAdTzg7kBnkegW07QQNzIBsz3LCcfD3qp
	 zVOwOr2NJTTWPukegO/yE7uR1S8Vuqm8EVKLTLOAZkaOLUQtsxlJ5IbjTNYecjQIBWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=weissschuh.net;
	spf=pass smtp.mailfrom=weissschuh.net;
	dkim=pass header.d=weissschuh.net header.i=@weissschuh.net header.a=rsa-sha256 header.s=mail header.b=KSC1wuCD;
	arc=none smtp.remote-ip=159.69.126.157
Received: from todd.t-8ch.de (todd.t-8ch.de [159.69.126.157])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E065B606A32F;
	Sat,  5 Dec 2026 12:04:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E065B606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=weissschuh.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=weissschuh.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=weissschuh.net header.i=@weissschuh.net header.a=rsa-sha256 header.s=mail header.b=KSC1wuCD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=weissschuh.net;
	s=mail; t=1796472285;
	bh=OjWr/8Wv0NwbbUp+N+T7Usd1fTgmm6ngStyIs3JHEDg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=KSC1wuCDdL6WSjsMxsSNKVc/H+Yppr1fXq2Ik7vsRupQu6+cxnBPDrBvDa2+UMNo8
	 wS0wtdkkMFXHmmgHIfbhsfcg2dW8utzDVgCiKiWLJWJv4opW3DJmU4fePwVKsWcLiA
	 HIg6QPVVORrnCottdP75kje8tPIm6ZobIJLaQuGI=
Date: Sat, 5 Dec 2026 13:04:45 +0100
From: Thomas =?utf-8?Q?Wei=C3=9Fschuh?= <linux@weissschuh.net>
To: HONG Yifan <elsk@google.com>
Cc: Nathan Chancellor <nathan@kernel.org>, Nicolas Schier <nsc@kernel.org>, 
	Thomas =?utf-8?Q?Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>, Masahiro Yamada <masahiroy@kernel.org>, 
	Richard Weinberger <richard@nod.at>, Anton Ivanov <anton.ivanov@cambridgegreys.com>, 
	Johannes Berg <johannes@sipsolutions.net>, linux-kbuild@vger.kernel.org, linux-um@lists.infradead.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] kbuild: avoid recursive make headers when HEADER_ARCH is
 set
Message-ID: <6e624021-d4ee-4a17-aa53-2d068e08697f@message-id.t-8ch.de>
References: <20261204232102.1380500-1-elsk@google.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261204232102.1380500-1-elsk@google.com>

On 2026-12-04 23:21:02+0000, HONG Yifan wrote:
> When HEADER_ARCH is set (ARCH=um), the headers target spawns a recursive
> $(MAKE) -f $(srctree)/Makefile HEADER_ARCH= SRCARCH=$(HEADER_ARCH) headers.
> This re-runs $(version_h), scripts_unifdef, uapi-asm-generic, and
> archheaders a second time.

(...)

> Fixes: 268d191abc57 ("kbuild: implement CONFIG_HEADERS_INSTALL for Usermode Linux")
> Cc: stable@vger.kernel.org
> Link: https://lore.kernel.org/r/CAABy=s2iGODbNUdjYFd3MHLsTWsoN3_L5=v4aTX_wW4C3n1_Rg@mail.gmail.com
> Signed-off-by: HONG Yifan <elsk@google.com>

Reviewed-by: Thomas Weißschuh <linux@weissschuh.net>

> ---
>  Makefile | 8 ++------
>  1 file changed, 2 insertions(+), 6 deletions(-)

(...)
