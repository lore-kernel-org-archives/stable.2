Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797426445;
	b=LC+jwPsNjupQzo43r831141bO7VRopp+qfVZUMwCeB5QG8G/lrOi1ty6cS1jl4C2YcG1
	 YTZbah1DkmhmSGnqyZq0ogBlP5+EmwZFfEOWs7jPF2KOtsatRDgee1V4BsdEWHXi3vske
	 EBmSXId/4IspSP0QpxOMsGclr+Hk1pcPYdhIEaqBVrtSIVEaahym0M8Y2RU1uHFqwiAhr
	 vZ6wvpXkhAXEwXJlLnEn3S1NxW2RVVKc+P0IP0AY2lbh+/9/0//e4jejjbZaETAjDOI45
	 m/q2FNcupaPXWu2sgzfAF2242kwsqH8J0tki4xcg3xvZBZNqksV/7WzHtcBl66PT7ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797426445;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:To:Cc:
	 Subject:In-Reply-To:References:User-Agent:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=PVmS8m5PmsDNw9dhrt/QHSYWj9Qpu90DXBErZOozLsg=;
	b=onkeE82QkAZ2LNm83wkyX4P2TP0jCHi8UlN+OwoHt9sYhmidvBI9UWfVhJYXRgMpojTD
	 y8RqvmOGfAS4/+jSeTGUFGWnKkU23f0yT1GEWJrF6UOKL+4STCY61NnK/dVnAY2374RRZ
	 r2NFK5jt438wAW8ZpnnlILrVmiarzDlyRhd+k8Bpq92G1qtHQ98SXmuqGCY94sURh+rAi
	 Mq+TOX7rEcbE99wq7TL5mHUQwvoT4Xlzhr2xmQyQjFowFwpq9C0e7GeaYH+KMKUxNFEtR
	 8IPAB7q1QyH08unJ/D7Rcdxy3Hczkf5fgZCoPOQcxhOkQmsvxRltOzaF5Gyg96gh5YA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b="qFv/n8ir";
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F255606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 13:07:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F255606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=qFv/n8ir
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 09B771A1ADD;
	Wed, 16 Dec 2026 13:07:22 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id D2A1D60887;
	Wed, 16 Dec 2026 13:07:21 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 9E288103C1D13;
	Wed, 16 Dec 2026 14:07:12 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797426437; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=PVmS8m5PmsDNw9dhrt/QHSYWj9Qpu90DXBErZOozLsg=;
	b=qFv/n8irzAL7LeUuudfsH9+f6Ewn96wDCLF4vPtDE8Pn9nGqmCNPDpDPbY/JdKrRvJNmaJ
	lubgmDTxhfw81f+SWDwb8dPFZwnXtrODdv8z66UDKPiccNBWQmLF7yFafJTVh1DPEM9e5p
	WwziSwzoNblRU3sxr45wuqtRoA3tZ3Ro1I1bkPi3cSua64RfHPrSwB6l0rCPvmyAAbMrHj
	tHwB6CO2FGYMtGK+eO9YYE6y6yvapPCSuIJ21ngjUhntdUQWnEGiLwwWzIp7EneCjn0TUJ
	kI80BxT3QrkEtV7rtyldy1FBOgxKP4f06GmJv+Jzd6R4e3kFaqBSbEx5CBeiOw==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Fang Xieyan <fangxy@xiaopeng.com>
Cc: richard@nod.at,  vigneshr@ti.com,  linux-mtd@lists.infradead.org,
  linux-kernel@vger.kernel.org,  stable@vger.kernel.org
Subject: Re: [PATCH 0/2] mtd: rawnand: diskonchip: fix parts[] under-sizing
In-Reply-To: <20261214131746.53932-1-fangxy@xiaopeng.com> (Fang Xieyan's
	message of "Mon, 14 Dec 2026 21:17:44 +0800")
References: <20261214131746.53932-1-fangxy@xiaopeng.com>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Wed, 16 Dec 2026 14:07:11 +0100
Message-ID: <87h5gdcr28.fsf@bootlin.com>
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
Content-Transfer-Encoding: quoted-printable
X-Last-TLS-Session-Version: TLSv1.3

On 14/12/2026 at 21:17:44 +08, Fang Xieyan <fangxy@xiaopeng.com> wrote:

> Both patches grow a struct mtd_partition[] stack array in the
> DiskOnChip G3 driver to match the number of entries its partscan
> helper can produce when show_firmware_partition is set.  With the
> parameter enabled the last entry scribbles past the caller's array;
> the default path is unaffected.
>
> The two fixes are independent one-line size bumps and share the
> same Fixes: tag (1a78ff6b4114 added show_firmware_partition without
> widening the caller arrays).

Please fix the Fixes trailers as reported by Sashiko.

Thanks,
Miqu=C3=A8l
