Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796623128;
	b=eIqB553nrXeWX84X65sl0QuiKcCofNPuq0Lqe5+XSvlhrcD4b1UdFpBfzfnOAOTl2Xhd
	 v6VZlk9104iDHcy4TIWL4AjHJFRwvmhcsc725Fh1vzgukYG94rTMNIegseh/h4wzZFeWp
	 SIdVVLZoazZ0rh1yjpYzLfgZELvb7j7Rkz0YubTJHysCIlEDegdY8lB1yAXcfkb3Uh0+T
	 IFiZbqFMDnAsjpY+3TCff2huoA0f3lXyuLtQ4naDea4J0rJpMmqvNswYrkrNAz6XzjYxg
	 XkPI/QCXRsD2PTff771+quIghkIfbfyQhpHSah9LtV8vc3rGxOxzXlOP5Vdqe53T8Mg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796623128;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=DU4zCPf7LCQNw2db6eJj9EeRzfP9jzWe9aWoR6rvYio=;
	b=IRAbpf1wVmVoK2YAaRakIlJ5JXd/2my0yqOjUPDT/XQuHRhSsXY4KSJ4Fzx7+a4xxwfR
	 LA6zN8uE6PSXFeDiPehPJWgCPQmIPdgvU67PyTTSFQllPUscJycsqwvaGuWmGXxoFlLv/
	 hXbdu3WbjOzCOSEdfqUqG8Fe08MhMAuQtkdADD6u2sX5ionw7Ja6Q4rlbKqNHjX210fxT
	 U38CFALhjQw0dVCLNOyOG178R42Me7b1tIKKnZhUzdLAg9Ziet2XoZyE/u/BAxTkJgetJ
	 v4s8DdOX6OZ1fwbXt2x7yUx498zfGAJdsiHS+id+oFvcxEJEj/d2FSP/XyxXtkXE6fg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="lB/Il5Xq";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EF51606A321
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 05:58:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7EF51606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lB/Il5Xq
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c5545be03b2so180025466b.3
        for <stable@vger.kernel.org>; Sun, 06 Dec 2026 21:58:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796623127; cv=none;
        d=google.com; s=arc-20260327;
        b=YmnobxWzm8gVFmn0ZDr78m3nQv9jFBhevREtAuVNw/KUoO7yjMrHkdV5v4V0GeoHRh
         Z+fVz8G7SRUvBVihtIymWs3XOL3Yohvcv5J2PMqF8PnK4AFPyBPs7Q+DLa47J1Vlz+pr
         /VTu2q+GqrGkl+4b1xt2r8TGGxe5PHI/+RRhI/IJNInu7IERXf/ZB8oI4HqY3kb8WX7m
         v3UqoYOzJfldbHYU9ubjeGksSFe9PxMGV7oS+2C9rQ9FdnKK3wYygVTW1Gi4Yiq4KTdN
         g4g+tGm2WWFhjlmUwSL+Xjq0I+PZ6ukmxsN4F9TuudGVhWs/s4FWLF29abEpp8izKJ+9
         X7Bg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=DU4zCPf7LCQNw2db6eJj9EeRzfP9jzWe9aWoR6rvYio=;
        fh=ImICf/qsnlRoVruq/s1MiP6C1v8KgUHEp6i9f0PxLM0=;
        b=OqzanVWP675YESqKoMxJ82ToVQIl4PpEjZiU0lyX7yL/uynbVBc2oX+TFpOdqEIDI/
         0D2zbxIVmVDZ8cFAVzoeDwZdbgEPDP6zhOLXE10dVEaqBfk2E/PLleh8zgWZuLIY7T4r
         W27L3zq3QctU6W9EZQXxOHMM/05I9Iycu27Sslls4E4uNHqOPnzGO8CViRGQJzCsM9VH
         UhBj4kpua6BS7LCvh2h3/xfl1RnLf+eU+/MEBs0y4gUMD22BEX/21Naj4yivLMC3vAMY
         NZvsUxKtSCKB9QaLrFiUHXURqOVq6VnIjcq+UTfXVNA/p8TwlgZY/8PhE5f8VS3RV4WS
         zbkQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796623127; x=1797227927; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=DU4zCPf7LCQNw2db6eJj9EeRzfP9jzWe9aWoR6rvYio=;
        b=lB/Il5XqvG6aXEivl9zctZnktrHll5SrORMvLcK0ylh07/fDoGitp4MR93R25ykiTS
         pg8W53czMK9/LjX/ZTJf+0rIE5vRzyJtHVDmlS89iiag/E7U8uAk0D25yhzXxB2J3jzD
         rIipO85EYSzxsx2xS4Kypgy8OgDzy8FHG5gsQ0RnHrG3CE7I9u53EveuQ5H4Y0E2CgVT
         9Qo05/jD/fpdSRsZdQ/RKlUWvl5MN87aPkB+pxqzFiaqdZKd2wAwqRQNAAwJWnBrgbt7
         faKl5HshHE3++fl95Y9JiR9/mBK2bhBdRKlfiEQ9YxWiA5ObhwUBH4QTwXh+7scrHSTZ
         vwBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796623127; x=1797227927;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DU4zCPf7LCQNw2db6eJj9EeRzfP9jzWe9aWoR6rvYio=;
        b=MkfvH/gzf4cbVmkoxui+FJFH7P9gnx9Hn7QI3Pi2skJ55mY2n81cb2/XIo2wSHWJGu
         dex8Fb0oX309CcEEsPWuFUmYInKoUOwkXWlKmGh31SqmwgNToe1Bjc1cdFgvJzk/UYn/
         S0AaGppYWimyGXQcX62fQy+nE7646Jnmvq5SdNvqORqSm5ULpUdx+wffAEv/jEJJGnkD
         oRTH2EPgzckj4cXGbR9kLg7ho41+/lxvz5WS8OD2c1LNA8cw6v+BKV5NhZEj5oIm+F9a
         s/LIK6UFZI5O0DEldiio6md3bvFwdVkWy/GgEdss6iKC62zkOwFuSUE9vRWCSdsbzKW2
         mq7w==
X-Forwarded-Encrypted: i=1; AL+hErGj+w33L+RxwnLZ6Phmp0/paUaKiwZtQ0c3goYk6fAVmRjMX8Jht/WcyCp+qkTtyrpw+knG8I8=@vger.kernel.org
X-Gm-Message-State: APuU4Z/4bjUQ/CIgjsmsxLVa42/5+0BetPow6JZnlZ0IPfZkSzdFT61T
	DBxSre0s1ayQjtUxONZHc07AyFynEFi/ygF8SWanx6sHRuqgOLICsE2n8Ca5mZeUQG1ivoINAGX
	fnkY/xh4qq/9K4kRtKIDUBQT4w/rints=
X-Gm-Gg: AZFdTZcMSd0ZbSynMD9UI3YIsrOf5q/w/VXFstHALdao1fxzQR1xMP5H6cLOf1/PSSM
	QStuujQVwIJPyN177QbaT1s6U70kywQZKTvNyf//3D+iOX7XnTgHWuR+DvrLbTzmZ+8esNvnNnA
	d0juoUVlvp8b1WyJ7CEbYRmmP8m9QCG/djH8k6X1GWIZ0F99CFK2v86edsuFKDfdG2I8MfOIftp
	R/7XgRl2XhRJr9motp0eaF1vaU2jli4n7y6rG1UGIQRZYXXm/SOPwwrZ/WPOglN7LAd4Y+Rl6N+
	7x82JeTP71+XX4d0p0B6jooCuozwjsFoVOP2lbgzFw6q/mCwzF4QSLhVfLahbslI7h7LjCCGlpe
	enBwaIYelpZ+6ZUON7Buoo1JNkfd9kW/51wSyMw==
X-Received: by 2002:a17:906:d555:b0:c51:24a7:deb7 with SMTP id
 a640c23a62f3a-c52619f67b3mr577663266b.3.1796623126657; Sun, 06 Dec 2026
 21:58:46 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261206141144.713822-1-r772577952@gmail.com> <179656663468.3307.11499309691064967391@kernel.org>
In-Reply-To: <179656663468.3307.11499309691064967391@kernel.org>
From: Jiaming Zhang <r772577952@gmail.com>
Date: Mon, 7 Dec 2026 13:58:09 +0800
X-Gm-Features: Aa3M54oQdyP8xEGn82c2iF8aUnCS37qFcS5Zdzb6h8meydVLUzE4ShGGuukCfMQ
Message-ID: <CANypQFYZ9o1h=cucM6On=NMk9uLRFsBoQ7SOJ1v_DPPe+xGM6A@mail.gmail.com>
Subject: Re: [PATCH] netdevsim: bound port_count and num_queues in new_device_store()
To: netdev-bot+sinfo@kernel.org
Cc: Jakub Kicinski <kuba@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Paolo Abeni <pabeni@redhat.com>, netdev@vger.kernel.org, Simon Horman <horms@kernel.org>, 
	Cong Wang <cong.wang@bytedance.com>, Peilin Ye <peilin.ye@bytedance.com>, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<netdev-bot+sinfo@kernel.org> =E4=BA=8E2026=E5=B9=B412=E6=9C=886=E6=97=A5=
=E5=91=A8=E6=97=A5 22:17=E5=86=99=E9=81=93=EF=BC=9A
>
> Hi!
>
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
>
>  - How the issue was discovered, e.g. hit in production, hit during
>    development, syzbot report, manual code inspection, LLM or static
>    analysis tool scan.
>

The issue was found by fuzzing and the reproducer is created manually
with assistance of LLM.
