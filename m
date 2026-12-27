Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=74.125.224.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1798364467;
	b=bUuAxVbfJ4tsrcwTxMNCwQypoErHVZihnXqe9kbqPk3Q7CjKuAi+9ARn7GrN0YMO3/IV
	 YH56pOpHBWoFmR4dhG46jm5gcTZEaXml+ofWoMKtHvaFjeSdknER24BTtNwtSj626PiS2
	 GwZjX5XKuE9RnlzG5aRGRdQEsQ0r9/6h4QKaqlgjLhkngLb26mb8/gzpKSac73y34vu5V
	 d5lj5xHI+Uk+bdbuVgrtqO0X1STa6Rg8SUMWbpUpdggdXdyAm6JOE/gmu1CbjvGAonW/h
	 +16qaFm/mdT26l49LzlWKNmmQQGrb1ClP1hiHIEt9jVLJ5FSM4Yx6vu857T/u0g5fnA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798364467;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=pGbV3eVJCCtVbcfQgOTIHH5mDkD4LR5eI/QyQpGCal0=;
	b=R5LeuzVURuw40+1mp4Pq2AYIwEZnzI1vR7eN/pLyyb+ttnIc48HMnp8oJanYf4TZIUgx
	 jht6M5I4PY+mDwBLPTczwOWbI4Vb0c/WAPo08GrRAQ8V+zgblo5/enNgQ4IlzBobLbfdS
	 XKGcNrorAqD1pGqgQZUJnhj1LOjZHEqKoxzGW+YObhuW7dpJqGSNa43+++hpTP/Bg4yU/
	 z+SpsHRDVsM0usMglK8UyARMWDdp1LlIPJj7NzH/dPYeoXfA7ZZZF6b/EXQU4AjXVsmvO
	 4jgqAWDoN7DU7SE5Wn9R+WHXsGRaLa1tJfLMyp1mEPLOhOUP2TWup3cyLNaA2Xc36fA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xrni+gz1;
	arc=fail smtp.remote-ip=74.125.224.41
Received: from mail-yx1-f41.google.com (mail-yx1-f41.google.com [74.125.224.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55A54606A31A
	for <stable@vger.kernel.org>; Sun, 27 Dec 2026 09:41:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55A54606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xrni+gz1
Received: by mail-yx1-f41.google.com with SMTP id 956f58d0204a3-68215b119ddso3261322d50.1
        for <stable@vger.kernel.org>; Sun, 27 Dec 2026 01:41:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798364466; cv=none;
        d=google.com; s=arc-20260327;
        b=RkfsSz5D3ST13E2TZxRaETOwsri5+LIXenvEG97MKprsdeaRyxBoFopXpcyBE3dmM1
         nqOEyn1DMxvpgwJa2OwO47eapLQZybOfLg/EVnBcdmXAOn7FbaZ78wnS8eKeVkz7d3gO
         30Qt3RkVG8xrGvaO43yhodJv6CX6gWa3IGv154LIS7oH3fDrhK81lj8+Jh6sCWe0KXQy
         5Ulov8WcJ1Scis1MYUE7+dY97ZJkOz20ei/UJMCPZLjO87/4Wf12zRnC3c3A130Yd5Z6
         DHXV8+WJBwtOr8WshutKKX/JlSPyz23HA0xkrWA1FL2A83WTJkq6fTbOKKkgS9Du6JGz
         /bGA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=pGbV3eVJCCtVbcfQgOTIHH5mDkD4LR5eI/QyQpGCal0=;
        fh=cjxqXNx4H3H/wE0AmLHBWidMvSZ8fjd/o7DJoxDnOAE=;
        b=iIPqLWrxh9Gy/xuAvmiHIis85/O/XMJK4qt64Q7tXn617Pi0tFU33fEqDUrSxDgkmz
         OUmbGQ9jNwoa9r9vUx+ZLDPVZsZQOFmSffmTqyiKrmL4N0f6MmgE4v6uRNtrCe3F8zqg
         PTFph12T3tpmA3RRVN3cwLe0az/cxRUQbG9M/9ch5AtdJ1mEC9dF8vNr3IqfYc2Mv8gr
         1W3EgnJIVq55jc5TuQ7QMzPF8gZtieoSLoOJLzorlOR1besmkq81niAG/4SpULScU9Zt
         nNGPLWozF+hfik4P6uQWKufbI1JtHc8/bgiDDm9Ad24sYAwVFklSfhrjrhIfrP2AO25Z
         65zg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798364466; x=1798969266; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pGbV3eVJCCtVbcfQgOTIHH5mDkD4LR5eI/QyQpGCal0=;
        b=xrni+gz1M5sgUTMKHeTbLvAMvFj3E8aRoxsBuvAfSlE8/wblSpTo7A5CHQXpm5VwA0
         zclu/Cjgr7/VC1y40PmgIeKSA3alzsAbt4Y2ZxUDFxuWae+5vo3iDsPrtAxS5tjy02GE
         hnSf5taEo/XvEr3bSRN0QWKak66iulmTO4MkEDv7eoaCmp/PYZWd8fPb31ksfTWcyEuX
         kh64RgtVVxAz/eKjvsB7jhkT48P4DSXZYZAUOG1T6UbcvRP7QNPYTjl+xCkFYJlnEYLk
         HHnQB8Wq3b2jauAM2zhGu+T2Zno5b1cRLr4agXMXy5EuH/vj14WNAhex7RHoWoY2Hxih
         GKww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798364466; x=1798969266;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pGbV3eVJCCtVbcfQgOTIHH5mDkD4LR5eI/QyQpGCal0=;
        b=sGa1ClT6yE/dTfE8tyucu5IFN3/WfXIHTTYjvJC72+zofFgQynLKh86ngruufgb9M3
         DzZwkuupfjYgrK/utXLaCf67wfYsOCCjBAy9R5iS/unOXjlIPiMFBhn2PUsofInLS/rk
         YHl94c0OvICYz+sJNyIBhMJwmITGyeXBHV9TpqPoBPdGcezO5dC1RvzMOetA5LeC7iVm
         4XxA46YQjsZtih8/w4tyCB08iOAC9hlY0qTWg7xqyuw4t9V2mSZ/yfLHbghYqobZU7xZ
         aXtMUhDencN+WrdEp50CN41CjqgLG+qo3SaOhxeucBC8goGQzih/LFwgzOP7L3ojMW6E
         n6+Q==
X-Forwarded-Encrypted: i=1; AL+hErGRQ1EaIq7KwIigeBdIMxyz/i2yVNZD5xfUXbZGwRRonycBTOs4MCLj29ZUZWQ0Eu5W04/0JCU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEWKjfg9e7NV3xIHibR5CERMfcdA0g8sy/ojaobBc+cbfuN06qD
	JmAGrNKTrWmoROZ1fNPeIUjW4L6Ff6trUxySwEgm/c8QPPPQTuY9o3ucGgEv9kNUnBoUVtpnrbL
	8KaSGZBLXH9FfSarzK2QnA6rEnZoN18o=
X-Gm-Gg: AZFdTZdn95omTmpxJU48wYYV71MiBlopyVlublFCtPM62HXkXgaSl/8ZnXFPP5na8Q5
	Dmjfv4uioWkaDw1LSfvu7cjboNDS7TEMR9RyucWqAR18J/TW0yihskPjhRCoGK6ByVbGigCZydN
	FVk6NTXKMaBsBvyFQSvnb0nGgi+BgPTJSVKyrkxeSa045nklf/YqLwrrEy7oEQ+gBbJQe73z2Qc
	fFzRvVd0EWtuRNRmHPsq4ZjJiKR2UlD9rNkf4nFhfo8VVPU6yROzn3n6hCdQZArF6Div34b26qf
	S6daPKw94263XgSrB6+VpjRjMZNRKUrQQb/sPWuGh8mhKBmjqieLjYupConS3xlgwGVAVU9XK/q
	lSPnRu9EtzWh3fH0qsqYKZWzJh2+inNpRp09AbtDdxohKiolUrqs/Pl5oKgAB
X-Received: by 2002:a05:690e:1186:b0:680:6897:4585 with SMTP id
 956f58d0204a3-6820eb02bf1mr5744261d50.22.1798364466385; Sun, 27 Dec 2026
 01:41:06 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218-rbrue-suez-pvr-pre-reset-lock-v2-0-eb74ddfaa7a7@gmail.com>
In-Reply-To: <20261218-rbrue-suez-pvr-pre-reset-lock-v2-0-eb74ddfaa7a7@gmail.com>
From: Gyeyoung Baek <gye976@gmail.com>
Date: Sun, 27 Dec 2026 18:40:55 +0900
X-Gm-Features: Aa3M54r3IWfPJv8095T9iusC1vQYrEPNBKQAjL1eSAlkj4C2jYIDI5RdSEuLS1Q
Message-ID: <CAKbEzntKow+LmHOCjZ_R8Yc=8DKjsRSQpjRY1vw9OYLayHNOcA@mail.gmail.com>
Subject: Re: [PATCH v2 0/4] drm/imagination: Fix deadlocks in the GPU reset
To: Ryan Brue <ryanbrue.dev@gmail.com>
Cc: Alessio Belle <alessio.belle@imgtec.com>, 
	Luigi Santivetti <luigi.santivetti@imgtec.com>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Sarah Walker <sarah.walker@imgtec.com>, Boris Brezillon <boris.brezillon@collabora.com>, 
	Donald Robson <donald.robson@imgtec.com>, imagination@lists.freedesktop.org, 
	dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Ryan,

On Sat, Dec 19, 2026 at 2:32=E2=80=AFPM Ryan Brue <ryanbrue.dev@gmail.com> =
wrote:
>
> A GPU hard reset can deadlock with the IRQ thread, with a job submission
> and with the job timeout handler. Patch 1 is preparation: releasing a job
> or a free list takes reset_sem, so it must not happen in the IRQ thread o=
r
> with reset_sem held. Patches 2 to 4 then fix one case each.
>

I was wondering about how resets are handled.

pvr_power_reset() is currently called directly from several places. So
it seems that callers need to know whether calling it there can
deadlock, and code that must not overlap with a reset needs to take a
lock.

Would it make things simpler for the callers if, at some point, we made
this function internal and only exposed a function that requests a reset
on an ordered workqueue? If other work that must not run at the same
time as a reset (e.g. the job timeout handler) also ran on that
workqueue where possible, they could not overlap, so I think the lock
and the counter added in patch 2 would no longer be needed.

Also, are you preparing a new version that addresses Sashiko's comments?
If so, I'll wait for it and test it on my board.


--=20
Thanks,
Gyeyoung
