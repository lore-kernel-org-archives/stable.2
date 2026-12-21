Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797848770;
	b=uRIlOH0BnxZIPTFGo7zSPQpl//CzQ81QrhijiZprtfExOQAkYZC84LrVfmSPOgjnl0jW
	 szCiy0I+3593eEQVhPDuRCEfuOqgeDZOemqeWJFFU3yuEIamB83jZ5PknGZZx4tLW8ZgO
	 sO7tMVfqcSnnXidxyIdl4E5pHj+rECkseRQ1pawR3wxeet78QOZ9X8mKOt3x/YD9fRJ/Y
	 6F9CagkJ6tpUYkIrCPyY8k1g5ldqNQm2+VnuHBS2HSNvRrHAsO09CSvTLfUE17PTkC3od
	 kSdFv5ErddMsUoJjdC5RiwOgryFRyjOAvemh98XlaIHEHd/L9vkdaSrzd551uLTXw4g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797848770;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=P9E7URYR/XBlywOIW3EolyYS/Nb2ckMa7fgL/9JNI30=;
	b=4WveYV7NsubrmuKcXMrB2Qgs9g75eC+tR8CC09JhnuyBWqK6xyxYeTbwvSC/PwAd3C0/
	 rrjLgKk/R8wfll1eMZ5RNcW7HnzZ+aAXA8pqTN8SkvSoJ+4gzhjoF/FeTEalInieR4pj2
	 VrZS3S/V9FB6t24bjZ5VKy5YkMFnoTy2BEHHjrSAPUxECqGtg3HooXCg95VLA0YGabgn4
	 SaeDAw15IYhherF3wRz54oHilHyeJcyIRs04RJAZNVlZMRiXmijRkGxxEy0XOuTRF2NQI
	 SpfhhC2HeNcR1+kFOi8Exqr7HOVY3DEpHquWPP68G1ya0I395niz4tsXa1qwb2GqrIA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="bT/Ry0dV";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA2A5606A334
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 10:26:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA2A5606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bT/Ry0dV
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4ef905a6745so779387f8f.0
        for <stable@vger.kernel.org>; Mon, 21 Dec 2026 02:26:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797848768; cv=none;
        d=google.com; s=arc-20260327;
        b=nvCeJAPdnRD237avFluKBnl0L+ricf9c8GGtPoWd793Ev+TyMHqVObP8LCIkrNJNza
         Y1ARVGpzDPNKU2zxXfmJILVqCFY0IWxFWiLIx7fiBexnGSxBX3iSsubSB84mvP2AkQwx
         ITuTKA9S/D+mOXsGRsfydOqz3OQOqL533rJrMx3TQACKHcG52kzGujqzVNg/xwEiNJ4R
         BSnKHdRI5iiYmaK1Sw29Yznk1oeIUg5Q2MZhH8L5uWn937qXjNtGv9y0w1OP+sC7xdTM
         lv20/M3PHRPYEiq7SNqzXO+XHxht3W7hLAWkFz094U3OG1fx2+nf11+0GfASSWawSneu
         QbPw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=P9E7URYR/XBlywOIW3EolyYS/Nb2ckMa7fgL/9JNI30=;
        fh=1bXdd/JUygfne9OuV+66SkbfXjNWCwDlHff5ntiq9sg=;
        b=Gu21x8E2+zbgn7lj8QGCgAg+o5Aglr18Wc8fnUJDoxYSxs69RNn3WN3m1j6dRHeyMG
         bQseyR45xe9YSWKfeZT/akvaUldJDOZDNu+tZBbitjdLUPsMv/qh1ESsxJIJbuMeZJdV
         /XhS5Xs2KvSILaX+eO1l6VasTa9a8U5p5bW06BufWFniHAtICh92cBol2ojFGmgIlcAx
         eaGeeLTIPoTdRRMUOE8W+k8NJ6fzshtfibQFF/cOntWZUU//ZS45xqoAra8AiRnNw1zI
         cao1wK/yD5OU5+SquGEgmrqsyGRMA/JkABo/qpSqy9IkLAeUwbWto468JZqsJNY+Xp3h
         lcNg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797848768; x=1798453568; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=P9E7URYR/XBlywOIW3EolyYS/Nb2ckMa7fgL/9JNI30=;
        b=bT/Ry0dVnaKdS3CyQEdVts7Gov0R97REOyVh6u8qeodCCU7a8I7LWRzlJBH6VzMArd
         Wu0Hf1R6XNFoIe2UQJOwa2taha+AE9TU7qyv5jxtTnvxq6K8Oao2ibPcIeUErABCnuI+
         U/Mg33F7up6FG0QZifz2L6L56dlR5xBr+Sb4PwSEgnf9WVR7Yr7r5s8yhCpDOESPkqEG
         +iS8DW/tWIVlXERu2C6erY4hNCwgr38shL3/T91Od7yW3Dxf51Pt4mwjqdVKfG07dXdV
         ly16o3OKcEIvvp9aIJ8x8KDtE4P57aO/muxoq2dKcMdx8LCM67qo745maaDe5RKXMWYv
         EGRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797848768; x=1798453568;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=P9E7URYR/XBlywOIW3EolyYS/Nb2ckMa7fgL/9JNI30=;
        b=wncbcFIijG2bMjQBaGyjrUIdQ7hT20QFUo7VrNH+qFY4NP8+B3Uj2b8iqoMN38J+uj
         4ocL70ZnEPv3wo3QntJz9anp+u74TLlurgfY5d71tGBsn1ZyzMQBfm9MJzZ0E9wyJ8tl
         D1qmW8446kFojOlRgWRmE1cmr62EtjxyPuWE6QXn95/YcIEP9tvah/TGesNnzArN7sou
         GitknibXOLO4RpEohRvX83pF3nj+2M1/vHaapkV5M3CvHyP/eEnV5I/VSTIzPuKSBgpR
         Pos6z9uIggjmrL3A2QimKdyVXRsyAexz3ieJ9b4jochBhhopG4rjOhthCJNPwqkzgKJM
         Ka6Q==
X-Forwarded-Encrypted: i=1; AL+hErHk8IwoEbVUDeEo1m7ds3lvuZWMH7Y9mkqLWhnXQvT7GhvHFiLPQhS96dqRS9Wmip7ItQTUeOc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGE4SBRSs35vzqFI0AEtfbcWH8AEEPWPvU6dm6snZ2iOOnUVRhU
	4EWhNmZFFKryFfyrVFDYw6wSKFCk4HvUUBdX3W85O9ukZV6NTQx57dJ6PaOebRuWnmBcAC7F2og
	hUhNl7Wkl2eLCyofedZ6+bsyV8C4hHv9sUOelZHc=
X-Gm-Gg: AZFdTZeBbF7twVHCKqc74xft/VwxuxsJ1aAs/Bm2ukHGhzJUHnfkMXxlIPt0D9phQrh
	anaxiHlTuC5YqyXK0GwxSpOXLsjIjX/2iUXTOTYz0Exw8YfePBMH8ywh3wfeiT1ABiccXFb61KI
	nx/xP8rzn182s65UTv+EzAW4pQ1T54R1KFdOCdHM9Rm7ldLCWySXxCKosUzWH+7ICBQBFnq4rzh
	Qu4qLGcoqbNEKXGKBwhp3OEdVW0yWHEGzEA2gJQ0wUpLBT8JGMCjGVq4I5lKUB7dt4BGXkMozyk
	vlPY3nAvFxjqnk4dGUTvKWTFmQQ/b4fk1FdqxuW/+KUX+8JdMhnhTiysH1w58dA+3gq3w/M5w43
	xpaL8xRc0gG5uvo/H2yi+NXYasUdaFXlBcZ3mk7dq1xoD5DTIVEZKnIAJ4pIzfaTz9Vlhr6huF2
	ugDNg1IZRvr6R5OPX4LPcOQ1tQIVQMOHmFcvHCSr8uy+BiuUMQxCxbJwwOhPTCF7dTMhC0Y8CcZ
	e7wUjHPHD63Az4s49yIPl5dFZ4yawBQpCTq
X-Received: by 2002:a05:6000:2285:b0:4ef:da21:c0fe with SMTP id
 ffacd0b85a97d-4efda21ca4emr3271963f8f.13.1797848767709; Mon, 21 Dec 2026
 02:26:07 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261220064108.9457-1-wujianyue000@gmail.com>
In-Reply-To: <20261220064108.9457-1-wujianyue000@gmail.com>
From: Nhat Pham <nphamcs@gmail.com>
Date: Mon, 21 Dec 2026 17:25:56 +0700
X-Gm-Features: Aa3M54rTTUpQRDZC--ftzz_YbWsqWsRAxqcFve-FwwcSSp9PlChnPv-3SniuwC4
Message-ID: <CAKEwX=PH5zL_xVdgUtBZx2N2bbNCvtMv+yhxy9xvtEm-4f9RVQ@mail.gmail.com>
Subject: Re: [PATCH] mm/swap: skip swap areas without a block device for hibernation
To: Jianyue Wu <wujianyue000@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Chris Li <chrisl@kernel.org>, 
	Kairui Song <kasong@tencent.com>, Kemeng Shi <shikemeng@huaweicloud.com>, 
	Baoquan He <baoquan.he@linux.dev>, Barry Song <baohua@kernel.org>, 
	Youngjun Park <youngjun.park@lge.com>, "Rafael J. Wysocki" <rafael@kernel.org>, 
	Pavel Machek <pavel@kernel.org>, linux-mm@kvack.org, linux-pm@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 20, 2026 at 1:41=E2=80=AFPM Jianyue Wu <wujianyue000@gmail.com>=
 wrote:
>
> Attempting to hibernate a system with an active swapfile on a network
> filesystem (such as NFS or SMB) crashes the kernel with a NULL pointer
> dereference.
>
> Network-backed swapfiles have no underlying block device, so
> claim_swapfile() leaves sis->bdev as NULL. Both find_first_swap() and
> __find_hibernation_swap_type() dereference sis->bdev->bd_dev for every
> SWP_WRITEOK swap area. With an active NFSv4 swapfile on an unpatched
> kernel, automatic hibernation crashes in find_first_swap() and
> SNAPSHOT_SET_SWAP_AREA crashes in __find_hibernation_swap_type() when
> the NFS swapfile precedes a valid block swap device:
>
>   BUG: kernel NULL pointer dereference, address: 0000000000000034
>   RIP: 0010:find_first_swap+0x64/0x80
>
>   BUG: kernel NULL pointer dereference, address: 0000000000000034
>   RIP: 0010:__find_hibernation_swap_type.part.0+0x2e/0x70
>
> Skip active swap areas with sis->bdev =3D=3D NULL in both lookup helpers.
> Regular swapfiles on block-backed filesystems remain eligible because
> their sis->bdev is non-NULL.
>
> Verified with an in-kernel loopback NFSv4 swapfile:
> - NFS swapfile only: automatic test_resume returns -ENODEV without oops.
> - NFS swapfile before /dev/vda: SNAPSHOT_SET_SWAP_AREA succeeds on
>   /dev/vda, and automatic test_resume skips the NFS swapfile and complete=
s
>   snapshot write and restore on /dev/vda.
>
> Fixes: 21bd900572f3 ("mm: split swap_type_of")
> Cc: stable@vger.kernel.org
> Signed-off-by: Jianyue Wu <wujianyue000@gmail.com>

Reviewed-by: Nhat Pham <nphamcs@gmail.com>
