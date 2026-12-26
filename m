Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798255007;
	b=m7j9Mu/ae0yvrmBNqEGpxzgu4QEptmSD5MCeC6cZk4EG7F9Kt8bssTCZEugs1UTBTD65
	 I1mQGiMCXBhYCzZk7ae3n6HRFyMCh/Way1scK9N00jPA2KnwPE7bIDTLYh1P9Nb/YBTZd
	 cKXAKGoC8vu2JoARNuuI22y1RrBFrF+LHblHw05Ymn24P7GRYRNH91u8IoAep17IbMVAy
	 uqmNLWlDLoeaRBZL0AuV5odz4sdjXB3UpUN8wyaWajJnsX8k5AnbrxlzLzLxYmcf/dlVj
	 6NXbsEZLqBHoMdjeSZot0U881fe2loPCAOr6zEhboXHQ7ccTxOpkT0yoduna4HMeatQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798255007;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Yl2RqPdORh6pQmAhENWBmqhWoluIp1pEHd09Dxz16RY=;
	b=UIhJffRat4FWb44BXZPUjJ1+Vre3F5jRF+ggOWU0EkvA1t6U2FpFGHqALzlXeR8tpOYA
	 Fou6vvQwbHOBRHoSjuCz1B8P7ki8Af++b1l9jacSf2PIYh5Rosmb2IkyniXYIOHYbxjc6
	 sAjk244v3/Q6+LQXz5QlIxmXqGazS34mqtUxAtTotbfYNTyhwobiclSCv5gh3t+ZL7bYk
	 AQh9U+8B7C2PtOgjubwowhg/C+MjxPxHtkD0Fgwaw/HD3Sg57zAboGDwA2hWbLoo8J5KQ
	 QGRLYWJCtM6dAdTHK4k0N0Ne5J9s4omironAutLiE933UNl29lwRtHp/GSzMRJl0bYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Jnvh3wX4;
	arc=none smtp.remote-ip=209.85.167.181
Received: from mail-oi1-f181.google.com (mail-oi1-f181.google.com [209.85.167.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A02B606A320
	for <stable@vger.kernel.org>; Sat, 26 Dec 2026 03:16:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A02B606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=Jnvh3wX4
Received: by mail-oi1-f181.google.com with SMTP id 5614622812f47-5848dfa44b7so2073007b6e.2
        for <stable@vger.kernel.org>; Fri, 25 Dec 2026 19:16:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798255006; x=1798859806; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Yl2RqPdORh6pQmAhENWBmqhWoluIp1pEHd09Dxz16RY=;
        b=Jnvh3wX4JJ1+59Ddo3+oBtBBotnP1MciGyk/muMVIcnpF/AJEcK8GGe7gs+e4IqIi0
         JPu5KxlrxH60Wtf14C+XZf3cosYq1zpYP2cpSHOq9D8ERe2umNqj2A1BVpu+qT/QS0wM
         XUYIO7GWBWX47mIUX8vBkefBtRjDUEqgrsKdmAZn+qQJlL4uEo5qOh80uGJhExaqcUiG
         zajj7Vp2ubifkUSyU1siZGQj0XTQ/noT33ITBKXQ2Kz0mCuYr40wb6WupisgywggICXb
         GGA+aQ0R7e+jkicXx136TVaVKNJU4UXLydfaNpnLH+zbhE1LswFHAtQDxswZlJbQH+Mg
         UjYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798255006; x=1798859806;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Yl2RqPdORh6pQmAhENWBmqhWoluIp1pEHd09Dxz16RY=;
        b=D6Rv5FiAeYNwJyDysnftRL04Z/3+I/bUUpz5xfBb2uzo6t1Ojn2Lri1IuUkIXV7ycg
         zUzdbbXNrzYpPjH23Ovpk2YGdaFkU3rE+rBsXMouLq+DDABTHnQ27Dn/JVSf5PYmZ55l
         HXuFmD9IIIEvM7YZmWyiC2dJqs8U9wRuO9/MkiUn0PAzd+fS1caBDDo0piZGRELThfZ9
         syTZiAHj35VW61LKQ1BwwFiZ5IWsgdumZyhbsrw4wOZjAUzuyf7EAWXyYnHFJtM9ZYWk
         oy+V8hL9LuzGly+0KcyBb+2UCwVLh9IbZAWXdVS53EphfkpbBo7rPLnJ5zcKB799npHK
         8Shw==
X-Gm-Message-State: AB4q+uGHskMTsNIJKv3LbKtj1QsvkSc9dwYFYgXbReS3apyb32y82j9b
	cXVenbredJtU8fzIYnRGUDVSW7vrNpcqZ/5FC8PjC/m9XWqBkVZCb9mitKDT8wpUeeN51IFM//1
	/cGw3QJ4=
X-Gm-Gg: AZFdTZcSyMcwSM5JxI2AdDz7WJznbZv0ld0yHGi+16NYpVNL7XqgnVxb14Iu18WUtca
	cDI2dK20+QKNhObFGiulq82qEEhzYIFLV0L/oL4beJe9NthxyurxZXEtVDDKV1CYWmCGMsuWezj
	Lj6JZxo0Xh9dIL4C8hZzbQtJS7nKFbUSY+ksdtHSqaASJMiECHB7ajqHvDW+AgSZo/IAIFg5Y5M
	NeEUeadlSa8KYqS8KoW9GTAyHlZrsBvfpUHBMC8M267MjlNPEjihebvBVDU6BsCBC8l5Kdwx/jy
	CTciAcC6+vlrkTUVMA7bb6om4aCRknlQoUyQ/autgs32zp8/By67BHuV1q9+nSlMNsVq+7i+6B1
	XBiEYbRCbeRPzCXSx5d/6yrfkglCmd3JaxpfI1owxuz/kjAQyCrHHOI1RU0RHpZAiAHm391QNc+
	x2NHBo7oXc9INOLLfcuJZYhIdu/cRBmJDE53twprdX3TbthuhyO8z+PNwnAOM6nn19xNI5DxbD7
	EOhYG+Y2TOHdkO7d63uQdKRexQ5ZI4oxSYXyogKmcqMA/mZ4e/hFcRxKIqto70M5MP9X94Uf7uO
	69a1j5gAJkcXvwoYB/WN11fRix4Hi6ntTe1ZfsY247amKD+fnW0/YRKhQrSKbnfonSDvMXV83no
	3te5P3s4d6S1HFie/Bk3EYjw2yqGDvjfIqTmJcE5R2vhAKV15nZAtx/zR4Q==
X-Received: by 2002:a05:6808:14c2:b0:4d7:2721:cfb0 with SMTP id 5614622812f47-589a2d3c505mr12291530b6e.31.1798255006046;
        Fri, 25 Dec 2026 19:16:46 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-585669ea5d0sm15222319b6e.11.2026.12.25.19.16.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:16:45 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.6.y 3/4] io_uring/memmap: give ring mappings the kernel's cache colour
Date: Sat, 26 Dec 2026 03:16:37 +0000
Message-ID: <20261226031638.3146773-4-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261226031638.3146773-1-axboe@kernel.dk>
References: <20261226031638.3146773-1-axboe@kernel.dk>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Colton Pawielski <colton.pawielski@gmail.com>

Commit cf36347b28964970ab03c4441678da55af26ef65 upstream.

io_uring_get_unmapped_area() gives the architecture a NULL file and
MAP_SHARED so that, on CPUs with aliasing data caches, the user
mapping of the rings gets the same cache colour as the kernel's
mapping of the same pages. The colour comes from pgoff, but pgoff is
only set to the kernel address on parisc (SHM_COLOUR). Everywhere else
it is 0, so architectures that colour shared mappings by pgoff (sh,
mips, sparc64, arm with a VIPT aliasing cache, ...) always place the
mapping at colour 0, whatever the colour of the kernel address. This
affects every region mapped through this path: the SQ/CQ rings, the
SQ entries, provided buffer rings and zcrx regions.

On an SH7751R (32 KiB 2-way D-cache, 16 KiB per way, 4 KiB pages),
whenever the colours differ, the kernel and the application use
different cache lines for the same memory: io_uring_enter() does not
see the SQ tail the application wrote and submits nothing, and the
application does not see the CQEs.

Pass the kernel address as pgoff on every architecture, as the comment
above it already describes. Nothing changes on parisc, which already
got this pgoff. Architectures that do not colour shared anonymous
mappings ignore pgoff when there is no file.

Tested on an SH7751R (I-O DATA LANDISK). Before, NOPs on rings of 4
and 64 entries did not complete in most runs, while rings of 256
entries and more happened to work, presumably because their memory
comes from higher-order allocations, which are 16 KiB aligned and so
have colour 0. With this patch, rings of 4 to 4096 entries complete
batches of NOPs and an IORING_OP_READ with the expected user_data and
results.

Fixes: 32832a407a71 ("io_uring: Fix io_uring mmap() by using architecture-provided get_unmapped_area()")
Cc: stable@vger.kernel.org
Signed-off-by: Colton Pawielski <colton.pawielski@gmail.com>
Link: https://patch.msgid.link/20261213-upstream-io_uring-mmap-colour-v1-1-6411733081b5@gmail.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
[axboe: 6.6 has no io_uring/memmap.c, the code is in
io_uring_mmu_get_unmapped_area() in io_uring.c]
---
 io_uring/io_uring.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/io_uring/io_uring.c b/io_uring/io_uring.c
index d5bca05c6b21..9d7d09a6e18a 100644
--- a/io_uring/io_uring.c
+++ b/io_uring/io_uring.c
@@ -3772,10 +3772,9 @@ static unsigned long io_uring_mmu_get_unmapped_area(struct file *filp,
 	 */
 	filp = NULL;
 	flags |= MAP_SHARED;
-	pgoff = 0;	/* has been translated to ptr above */
+	pgoff = (uintptr_t)ptr >> PAGE_SHIFT;
 #ifdef SHM_COLOUR
 	addr = (uintptr_t) ptr;
-	pgoff = addr >> PAGE_SHIFT;
 #else
 	addr = 0UL;
 #endif
-- 
2.55.0

