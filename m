Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796458864;
	b=MergiKW/SoM04pOHG16TavDdh3Vxdd4gy7kgm7wGi5gC8Mt/FFuluF0nGPs0rP03xRed
	 tzAKHP8Tgfztr39ijUAdMf2IGaWajzBrCRlzkj7+Cr1ptb4qj5AE4IGwF6/khgXLhG4je
	 a+ipMssOFkIu1xZ+Dc8TGNL/y1NjwR1sYXfG+RJogz0iFLsp3CiPJUNhBryn+dbNAXHzt
	 FvAPQuguQKT0UY8IO3USwKHMuJJecPW4KISdsRku9H/rtLTElZN0x1iSETXZbJ8XvKtAd
	 fu1qFZdtKJKKgVz8kl9Lhnt7WIUdbKqzx98oTP885ZLBbZlOg4H5danQTytDoguTfgg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796458864;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=tB43qPt2PNLCWZ8nQ/AEC74e3hw7X3opo5mK/OcGvr8=;
	b=nm1t2Dee582/qLE8MeKV7cfJTOE683BdTbojeyS95P90JFLRGh1QliMH0q3F1F2L/j3d
	 YJRr0WCixReCCO8QIVW7V4YRXJtMz8rxabtqqehfjuWvGFb/DCOL70eJU4vj1pvuGmOJx
	 jrAooKSvy3vgchXHfGKmMz5AhTWRKhOpu1DamXBxal7Ly9b+nRGhG+Z/+O+qVeQjfyJbo
	 pGsdDkSaZSD5xZ/MERgx776iUxPMYsLgVYfjwK33HsChOXqMxB2hKzxCZg07YGtb9ABEA
	 NwOTZW5g/QJ9zF6xmQbU5WlvIRkmmJr3rU3vnd4rylEJHZdTFqrKQXxbdRuAdEIVH+g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="XoL/nsBd";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69FD7606A335
	for <stable@vger.kernel.org>; Sat,  5 Dec 2026 08:21:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69FD7606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XoL/nsBd
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8a05b210703so900792b3a.0
        for <stable@vger.kernel.org>; Sat, 05 Dec 2026 00:21:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796458864; cv=none;
        d=google.com; s=arc-20260327;
        b=pA3XkIqSegaVVFeHile/z5h1jRz3PJRdO1UwuvuH5EQsnjGCuWxaAP6aV7BS0Y+LNB
         /J5tuomhXIFLwghkxuFjBcKpPnqfhZoFlAPOgsfpylx0OrktMBXFAm/pnYG7qflpTMMH
         CILvE9GZhQuhUbtKA/AwwqR/gJ/6HZlT0B3gVGsyg8fXQ1ODv0brkCAc3dX9p55mjVL5
         /9glg7ZGLacXw2CWv90x/Iecacj1djBsMbkewm4YIghvSoe4M5F31ufQM8UJ5C1wNu8C
         DubAqYMbDfmBnhz8NjZrhRkeCG0Kmv6w9h7MhAxefIT3lc4jL8NXsyzHUpjX6eBWS6Hy
         UuOg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=tB43qPt2PNLCWZ8nQ/AEC74e3hw7X3opo5mK/OcGvr8=;
        fh=u4C/KZSmJ7xf0xMRJB206FkYaQAyVncaTcTskUOBTNU=;
        b=bssP6pkNZz5dP8Oawqcdr6np+vN7sOsBpiT6v0RAbqlJN2AuUXzgumU9rZy0yBtnCc
         nMmtw7LzqWUUzuEWMebWtqmCEapFAf5v8W/049DhrzYmWA1be+/emgdKmPtHexzCAIDh
         Nc2lBFNBMKdtLmsilycv6UNBRl78K4DQPL4YHQPoOOzQemAk5Z+JGLsfy27oRuzDUIdk
         RMpqq2jwGOP2CDKySAlf73htN4r3y1SUL6t6rxinVZAHkb/iFPLV6ZLdCN1Qjt7gOemP
         m6B2eVilHyZIg54RBiI009uF4Gjchp73R5g3SbZqECjzxxDnYkoPseN9YAhMFcahvXgO
         nSyg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796458864; x=1797063664; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tB43qPt2PNLCWZ8nQ/AEC74e3hw7X3opo5mK/OcGvr8=;
        b=XoL/nsBdLA4qgAtVBsbthkrl2EiCMWi1nQ1YhclXm0vXaJ8tmTXYePCbcLS7MMUwj2
         Fwhu4Ulxn5Cgi871CeSpFOFjnEl8jf3escepR9820DNmy9QhGRBkzoev7+Sh9HowdQua
         3VtXUgwA1p3gJ+OLqinmjkb8xQ0/2YNNNQFIprKuWIHyRTtpWOloNxMBej+JvpPa1qWU
         53phhvq8NWddG0itHliagYvmSe4OjBBYv6CWuwkYySI5M9sBvWU8r8toNBm+my0wfT4b
         G4sdsqqHygBf4vMfblL73FgrtZeNMaWV/O3ygOT3kT9GtOvFEmIDvjqyBxjQ9QWzIj0c
         kMng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796458864; x=1797063664;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=tB43qPt2PNLCWZ8nQ/AEC74e3hw7X3opo5mK/OcGvr8=;
        b=MSHFm9B/suXpxF1CbW3ixDjuyvvcLtfBqBwQCaCo2pcwInCTwv562Y9gwxwepIlFsA
         zl6PeKJZgXbBS6iObRg7bFBG8F3+XfKCcwA4G+kbR5W5zC0FUQBYDW6rJSiGdWMBXjIN
         j8/IH/++SG10oFaqoxNDqcu32hQum92z6JStZaJYP0DT2slLBfFmCJB0cgQcaD9++etf
         3ODaYjf+daJbrBSLNHhVRsP2ZiM3yPtj09qIoeCUlmGp+ipMu5UOjdnKB+6iJlUOrNMC
         B1EGG0IYUoYUIJTn5YGQ+0zBxPl74iYHyVWhp82Lu3dK5zwgXYBPTmiz21qJGJP8RlLk
         E1WQ==
X-Forwarded-Encrypted: i=1; AL+hErFm+NTUfHkNqMj/gw0xVigzA/fRpUzt/qPY9HpqTLum2skqfe/w8C493qx3xhMs4I3lyFmgDbQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFC8H9YogfditX4xcoxUm8J67LJ9PRJLrUtZj7LfXnfFbSAFU1b
	xIhGUB3kRA9tMYy26IZxadNgC2ynwjkNSftNFaggWj2JwiFKFFmrjNsMMIeD/yJTK2HdygEBXxP
	1QPa3lXjD4LaSr68oc90KWfRAklNgL5yHHzJZPtw=
X-Gm-Gg: AZFdTZcTZpNrzWF6eSDnfRejGYw5XwAwgMCqQDnu6eZYN5h6TygQ+YafFlfIfo5YFMg
	hTufriMr/9wC/wxOfhYPnae+qUnBypnzgWgQ6l/TmsAfIOMx5meIbj7vyf6mp2BwkgkPw3H/CXa
	Zp0DgHgG6p8ecUF94Uv/KvF5mf8TWfxcr8Xm9dAtrf6lfO10jtfLoc7f9mry7vN4GlWW4OmBh2Y
	qo+nYE9zpKn3aV41HxZrxZ/hOGiDQPIz6oi24Vd//MzT55JaKewdcfteADts/TSgsEiQjX7YVG0
	z8XBvp++oqi/PcBmYcoze/RAKU4epWqLRopXpY0/E+gIoBkjZ6MH+ZRRjvGpN6G4bWC0GStwCms
	b3CLqe7T/4a8tSL85CbamSHZfG9yyznBGNUgClbrAjpu0FNcl/SD8C/BCXPsQQ+B8D+w=
X-Received: by 2002:a17:90b:524a:b0:3b5:35eb:5e89 with SMTP id
 98e67ed59e1d1-3b5e06481cbmr4192766a91.37.1796458863758; Sat, 05 Dec 2026
 00:21:03 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204-veth-napi-rt-v1-1-02b900f75067@gmail.com> <179645816504.3146.9790849691773053454@kernel.org>
In-Reply-To: <179645816504.3146.9790849691773053454@kernel.org>
From: Florent Carli <fcarli@gmail.com>
Date: Sat, 5 Dec 2026 09:20:51 +0100
X-Gm-Features: Aa3M54q9dRYHJ7WEzJcQD7BDfoeESQ3xL5FB94kV4XLZpXznskU3pSlKKsv4VvI
Message-ID: <CAJuRqcDmAWpp9Xjy3RXh6oZJX5LqwOGwfwoJ5XO_o-TPt+U0ZA@mail.gmail.com>
Subject: Re: [PATCH net] veth: disable preemption between the NAPI mark and
 its wake-up
To: netdev-bot+sashiko@kernel.org
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org, 
	kuba@kernel.org, pabeni@redhat.com, bigeasy@linutronix.de, 
	clrkwllms@kernel.org, rostedt@goodmis.org, ast@kernel.org, 
	daniel@iogearbox.net, hawk@kernel.org, john.fastabend@gmail.com, 
	sdf@fomichev.me, netdev@vger.kernel.org, linux-rt-devel@lists.linux.dev, 
	bpf@vger.kernel.org, toshiaki.makita1@gmail.com, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> - [High] With non-threaded NAPI on PREEMPT_RT, the veth fix does not
>   remove the priority inversion the commit message describes.

Right. Without threaded NAPI, __napi_schedule() only queues the NAPI on
the producer's CPU, and the poll runs when that producer reaches
local_bh_enable(). A preemption anywhere in that BH section holds the
packets of the other producers, before or after __napi_schedule(). The
patch only helps with threaded NAPI, where __napi_schedule() wakes the
NAPI thread. Sebastian made the same point.

> The veth_poll() hunk seems to have the same problem.

Agreed. Without threaded NAPI, the re-scheduled NAPI is served by the
task that runs the poll; with threaded NAPI, the thread re-schedules
itself. I will drop that hunk.

> Could the comment on veth_napi_schedule() and
> the commit message be limited to that case? Or does the non-threaded
> case need a different approach, such as covering the whole BH-disabled
> section, or requiring threaded NAPI on PREEMPT_RT?

v2 will limit the comment and the commit message to threaded NAPI.
Covering the whole H-disabled section would make the transmit path and
the poll non-preemptible, which PREEMPT_RT is designed to avoid. On
PREEMPT_RT, any NAPI that is not threaded runs in the softirq of the
task that scheduled it, at that task's priority; threaded NAPI is the
way out, as the backlog already does on PREEMPT_RT. Requiring it for
veth would change behaviour and belongs in net-next, outside this fix.

Sebastian, unless you see a reason to hold it, I will send v2 with
these changes on Monday.

pw-bot: cr
