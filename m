Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=74.125.82.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797510978;
	b=gbp0nF7wis0ub1yOxVGC6n7EvRXPqUTR+GBVUTdTxqyOQ6r3nJ/n2gApi8axmg0SOfV8
	 DYslo8qj6SuRNEgQPm66mksNyygU/Q9StqK9GtwMXXXO7JGuPoOAD3F6QB3UJo0Bti91j
	 XZ9yivj8DC74ASClk8xsffJJBxmKYfRccUxdPedbCKSeR+KXd5hAnmTdAQfWEcNzm2Pmu
	 zWX+Qq07DFTn3p+fIFlbirEPMwSWeitXyyboFQJwivWYfFboKk9us0usrJdKDeH0OpGlo
	 RECCWFp9Qr4RI1pgw4ug7Z4SySxQSB5H4EA5Ghuldaib8Y8vkNgMUH4Xki68GYTgJeQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797510978;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=/qMmxd2B70ig656uxLSxsFSVfUSdu2kMtDLApvBh1VU=;
	b=qgnyvdAlA2MNTPd0YxI+SO9znrbYNUhtIxWqoLVPZSDpd2P0QHKcmKoReGmc2suGwICz
	 5rpG3w7VY/Fc1s5zkKh6+4oaFFUhx1+kgkxPCE7WayRioI3VzZcxlLSOToEDrfKOdbXhJ
	 hDzoHPmPfJS7SjkfposcO1lqZ3W+2kfXHorKdR3fmzE/tW7x3vT0f8s1ts74l29qUeoS3
	 zCO25c0qlTfRnKi1hdV0qKkLjN+3D3OQB64kcwb8wlMMlwybi1VxPrGy+xrle/Z8NkiAs
	 Tf2Rca0XH50kR3YpBRiQTmLd2u/+niTNH1gmOxgOsvdjYlvjIywuQ7QadU/oh1YKAPA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=0x0f.com;
	spf=pass smtp.mailfrom=0x0f.com;
	dkim=pass header.d=0x0f.com header.i=@0x0f.com header.a=rsa-sha256 header.s=google header.b=tTvRct8G;
	arc=fail smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF989606A31D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 12:36:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF989606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=0x0f.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=0x0f.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=0x0f.com header.i=@0x0f.com header.a=rsa-sha256 header.s=google header.b=tTvRct8G
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1b6202bd026so397255c88.0
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 04:36:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797510977; cv=none;
        d=google.com; s=arc-20260327;
        b=WPfdEZTdmo7XkGYRJoM8Ly98gnY9drdoXfqrxJjBNCc3bM5qccmXp6FpJ+0PB0OTxl
         JeLO3KsHEN1FUq59VcS2vs9r3b1VQseNKH4xo/vRL0hND31SajiESf5TXweH5khKR4Lg
         U9dRs6SX1uv18ddtqvOC8PfXj8ioOwHevd0Y+C8PWbHMcFYON+o8irM3QiEgLyheXjAC
         UN2qg/5nqzZDrQIFDElk8GKEZ9VK56ry6FlXNw4NGjbZlyAr+gav4dFDGRmauvnVlfjk
         TQm7D3PQ0C/CMGBA3iLrod/csdTcSeEt390/ue9v3k34w4cEkVh6/h/0deEWV3zqs/aM
         eX1g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=/qMmxd2B70ig656uxLSxsFSVfUSdu2kMtDLApvBh1VU=;
        fh=tk39+Jx25B6tYi3e1ffLSl++cBxVEsVPTjwSHSJ7CRI=;
        b=QlpnhOQ1GuidU84U3geJBhv8IDqYYNaqG15Y7S5rBWj/webd1i3kue39UR7nYMai/W
         LqkBNf5f/efLNueRL/CBZYay+wM+KyW8QNQfWkSw/LgdvaNtATE6fur5Ra1Ne0yIs5m6
         IzfTOj2XZIeXQ3DcLEz4j6ht95276vSMpb5t7Lsr3nFCa+4sngYDNJQN00zzFwd3OufI
         cJx3OcJ9b/Tey0EsshEXJ7cAFCeV9gqK2kkLlk+TgNMuy0A6sYdQyOVy6S6A28EKADdc
         aGxeBoNAPbg0QTsRFOw2M+2dNIm2tq7nDxfmDvgwYx2INcLsLsa8idv66m0ScgvzFB6W
         VKuw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=0x0f.com; s=google; t=1797510977; x=1798115777; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/qMmxd2B70ig656uxLSxsFSVfUSdu2kMtDLApvBh1VU=;
        b=tTvRct8G2EFU4R/NM64BhRbH37w5EvBxSLboxjcvMWdPtHDi+/b3wu9VYLnk88jB4R
         x38Na+dbaVh0VQoLn0tWWxfZK6ylwe1CpIjPSdSC5DSEW/2CVP1/tersprxbTfcxjWuf
         UoecS3DDwoZFvR2v1i+tCDgXOcNSj9jLDiI2U=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797510977; x=1798115777;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=/qMmxd2B70ig656uxLSxsFSVfUSdu2kMtDLApvBh1VU=;
        b=tos0q8jiCoju6llPX3t23JSET0QbWCZYd316xpygWgSdRWhLG9ME6i2/oYgQtgVkvM
         c5dCnn8t9Q+kU8MNKt0yXImVB+APinxSgeJU9hMQD6t78AJYqr9BLl3U5LTyDMb/KnVX
         xh0Obhr/YCnHpeA6mJpZ7w9TLkQh9GlPVuc/fe3sWsGaKnZ6H76QEezBTft27/jFIt0L
         51BFwc6+su8oh8z5Zc3Xagz+xC8I/HbOcZPInxNEWQhQV9yPqVRTOyH57rRk+Bz+CqbU
         J9Mfl6IZlfGlfiVRZNRMVxFZvcy9RoIbEIZWoljoltYJxuDw//ja1vo7nmZHsOhbC7F3
         BCiw==
X-Forwarded-Encrypted: i=1; AL+hErHh15oNa7X6fsBM6GjPZi4OCJ2JCRtaugUqT8/IBqQkrcAolqufkH9muzOADgPf9GE7i2vEwoo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHGVolg/a/Drv5UiCn5EF9tyf5v1TM5SYcDPKzJ+W2xfzWz29ei
	0UpPicTLQrWnlkyt7LQ+E8VvnpZv8ZnwejW0EXJfkMORR5S62ON6HK3hJmoXgU1xbWy+u2zx06X
	Y5yTi2XQILvwEjtNmH/UvjIwGjDVOxupUd4UIVTx3A5q8CIgtiO1wm+c=
X-Gm-Gg: AZFdTZeIi2K3wuyj/ZxyYPfzX9z+PQkXBZ8t7Nlcx5Ld1x0eBuxxeXsBY/WUD2m7J7y
	xQ8ZvK/pyvBaO2LkEZDUYCvVA5mCaLrPfu3w0FLJL1DB1cIG4oO0VDb7JrmSs40wIouFZIQ94ub
	5aoDcX7OO0mQ8BeVdWdeH3VI9UjEzyuZUW6tlhuVPkiwFQ+ibH+lpJH1WFDAFZJRP+/FP1JhoBE
	2SzWmJMquHvxqVlrJR3asJq+1+n4JE+q+k5DPcThGAfDG/9HRKfDNF0f1kv5F8x3gNfUoGIUgoc
	ze++HSXx/pVz4tBbC8EvxBK0mSMJlhYhAgyP2HDsQB0dqFjczRq5YuYiKCYzWm/Zy7RYntR4NnZ
	LDoVRuXtzoPiWLkh0S7G9wyFapFGOp7U+OFCvan927v+9T8IRbRQqNYyqCmE=
X-Received: by 2002:a05:701a:cc5e:10b0:1b2:6b17:28e6 with SMTP id
 a92af1059eb24-1bc09e4876dmr1456159c88.9.1797510976995; Thu, 17 Dec 2026
 04:36:16 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217122518.1587192-1-linux-dev@morknet.de>
In-Reply-To: <20261217122518.1587192-1-linux-dev@morknet.de>
From: Daniel Palmer <daniel@0x0f.com>
Date: Thu, 17 Dec 2026 21:36:05 +0900
X-Gm-Features: Aa3M54q-1VQw10YJ-2T3zKcNaZq45oVUcbRbCyGi2xWMA1hbHbW1aO0Gv3AIGDQ
Message-ID: <CAFr9PXmFag0S02kRssZyejamCKD8G8UWtsD2OoXbqERPw82jeg@mail.gmail.com>
Subject: Re: [PATCH] m68k: defconfig: Enable CGROUPS on Amiga
To: "Steffen A. Mork" <linux-dev@morknet.de>
Cc: Geert Uytterhoeven <geert@linux-m68k.org>, linux-m68k@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Steffen,

On Thu, 17 Dec 2026 at 21:25, Steffen A. Mork <linux-dev@morknet.de> wrote:
>
> On Debian/Sid, systemd is the preferred init system.

Not strictly about the patch but is that usable? I gave up on debian
on these older machines because even just running apt update was
painful.
My amigas, sparc stations etc are all on buildroot.

Cheers,

Daniel
