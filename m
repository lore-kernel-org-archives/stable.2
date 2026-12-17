Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797524449;
	b=S0JBF0W2+/SYlhaHAFQ8azXGN7ahkaqIy0qVF9w6VyTs15C79v+nyuyex5NLIunz5Vd/
	 NrzQCP0QHIwPjJ9RJfcedJFKCfYlPA+2K5RITSfaSDZp2RkJKXljhskVcJcBSTtv2AZHi
	 DBOndQgJquEqx0F3AYhrKSp8S3MaUI2OOufrtBCOA6NvjGpvVGpJsnjQuW5ybZqAgt4Jq
	 s5q3O6ydyUSYsEMbsOxicaNnek/UeZnhw1MrKtKzZzfVYASCZsEwEMDzYLOkJwOUyT3zx
	 vwJ1cF+YipgS7Q8CGnki+CxJDKyRCERCeGjV2gFucXE+HGog9IR+4o4NhMz7aaU26Ug==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797524449;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=Ab4tjmmvMhxPJ8Ai8+tsh5HvVs2yuxUfW1e6ABodq4g=;
	b=EjyhhfhLgt6lOzFGfIP5r23mVWzoZF1fgs9BphDRlCPaonAhuJB7izRTLoTrxDclp6Rv
	 ztgv7Qa3xD2Kp778F+RoAGQSNik3z5QSkCyHOmCpRI4AlJkf3DZlqfb3YEhucfDKf0VOX
	 K6EiYwkDBT/0/Va+ZaetoXzGuKFz+RloNT5lJo9I4HXKziocDUV92rDbXdekQsK7Jf/Ot
	 qsLJd8C0aIitS/0FAD1UKd/z3pW89uz+qu5L8ysPJ7gVD2Pqt92w94D+gVdtzk47QJ/7h
	 wK9ur6NZyD2m1SLTMWVKJDhSHUByYrvHI1qnfx4SVOIt8gT4b3Xtd3d58fvMLYCq5hA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fXUusuhV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B4AB606A31D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 16:20:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B4AB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fXUusuhV
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c5272b99fabso116716966b.2
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 08:20:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797524448; cv=none;
        d=google.com; s=arc-20260327;
        b=JctzjjvawSrsA5fiCe8F3Nt1zHQPNvV9uQrpdT9C7sPsC3ABvaGwKFa8+6+c+l1iD3
         Axl8IT6L1Vhwuta+S2WauafmRJiysezVLEcvq8xMoxTfVmyDjcnhA+7oP4ucyC15GCxZ
         3IszvqdgLQYZxIG8j+qAxMsX/4Wu3AOOgJmjYViXbzJrLD66aIusH/KWPf4a3EY0a7vQ
         K3ueD8hkxXgPxqUHuk/hy9KZ7hQIw5o6aTmwp+rndFuVhCM9XYb4/YJBsz6dWmu1ExMN
         kMXMUvgDCkgCEjg8fvrYdItwy4lEhz4fZS4FEJaC/RwWWTN2rBgK3Ztg+kP9n2nKm96w
         YW/A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Ab4tjmmvMhxPJ8Ai8+tsh5HvVs2yuxUfW1e6ABodq4g=;
        fh=uETg+sB80QPOcIJD9ZIArSLTICljTC3mNTwiGCvMNnM=;
        b=LhXBDdOrmDcKs3rVDFzqP4w6xVmV2eKxSMIDV4h7Ys2kNkOhxjviQypXSnRG0fEXL0
         zJvHTsWxj01JnyaHTdvH/oRf2LbrlqpPP7wl0EI94bbSnmb3ms1/uzNLU/oZ0h9w8tJi
         39zUh6BWeTEQrwtRW9jr7Kl6jUk1FOJXztpvuate6tumwxdNYnfRRbZpdTP+CZysP52g
         hsF6rJJYvJ2CrlS9pxMFasgD6pKmVppNY9EhahyuXRPZViqtFvKTjk/0wQyZI6CLXb2P
         acs4XSHFCGgdgo/jG9g/Kgsjt2OmUNqJ56WNxcSP2HRhvq5GxoysTEMX4df0mC8Pz7vY
         PmVg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797524448; x=1798129248; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Ab4tjmmvMhxPJ8Ai8+tsh5HvVs2yuxUfW1e6ABodq4g=;
        b=fXUusuhV9OgrzRBKOGSn6UvutBJ+GW/RqdZ+kKI0Fgx+N8RQ6RNBRazB546ySKwwYR
         yozTl5TI3Tk20nYKt8X3FRkQmabz6M4s5BBv40WVkwkvg/bBoXJPywT1pZEF0jJsmhWU
         gSydXNsLnlpfW0l4rnMvzwT2v4DYHMuq0Xwe3AaOypyqv3imMwI48ZQfhfa8dsdcGxR5
         BeE86XjTa829+i6uGrC5xaoqsVKNTvZJJrSzm5pJVr4KGNsUt7dGrL4U2vIumVKv4z97
         EgazkYVZHxYye4UQ39EPCxYdWhnVt8zjwWedZxONR9JRWwfI2dax5L0qEAx4EldCtLU3
         JY5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797524448; x=1798129248;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ab4tjmmvMhxPJ8Ai8+tsh5HvVs2yuxUfW1e6ABodq4g=;
        b=itemC214J8EHcF1pnH478H8uMiWlFrpbVnzvbQ1IKdRDcwUvtsYo2tzD63A/SB/Xtg
         QtkGTOMEFZiWm/iLOU8eBjMWAWtWCHqisHki85BZaTSNpa/BcD0ejL1u2DNKB1xb/t18
         E4URirHSzldyPKCi9Aj9dWI65wwODg0vwpqMtDoZZ4PRVAPfbme7QS4gDB98DBM+jsDg
         sn9YiaJn7Zu3V5Oht2a3Z1cT3toY1PICAEYASsGBpitWWCcHorcDzKoiyRPeTgE/GLUX
         2m4ejorjSYLzBIP5Hfyt5na6pZgJvuvMVxWhbFN0mYWdJlq1Klx56m0Htgns7fO3fKhw
         Gxrg==
X-Gm-Message-State: AB4q+uFNMra4Q4P3j/mgyUoe1becsJcwmFIWTclj71PP6a9CCnJVdVTF
	HsLHbaBbS0sPB+SuJ/1gduoCtO4p1sM+odhd9U0iPAYT7Kv8TXf+7UCTZJP4Shdj8uL5/pWDFFG
	T1kX2FSF1Y5sEsjqkapDPZloeKznzm1M=
X-Gm-Gg: AZFdTZfxD2e26DIJb1dyG0Gst4EQTk6yd8CDWgQ6BEzTr7p98Ky3GZe5L7Va8COtl+u
	O2S3sN4ZYOgENJRv5yfQuh4M8s8WoUeEbEbfpzFmDW6DVLeHKu73L9JfEHdir/Wp5kIxM3q8IAl
	KSYctBRpkHQLj2QYPmeJqOkeodR26tMGCwusZ0rx8rp86/xZ43holBZBnzksrmxuK8HDZgHC0D7
	q3rSmHmUIMstGJ2gJXrvQFrf09znOrZtKZHE8cbMiVcl28DEjwpXNER1lilko+huChjXIELL4rM
	FphScTH0GKWAmxevjbtV0VTTcvGwiHkDiH86LdJn542Z78pn0lEajH/8XxQcO419QFSkejodvFy
	JNRCLxtg2S4xkTNRZerxMMlgxahAPh8I00tO94xowK7vI3kansw2qod4KEjkRDtnRaw/KumA/55
	6kfg==
X-Received: by 2002:a17:907:94c8:b0:c56:4f30:d902 with SMTP id
 a640c23a62f3a-c56a38060b0mr167526766b.18.1797524447638; Thu, 17 Dec 2026
 08:20:47 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217125806.194853-1-nazarkalashnikov0@gmail.com> <2026121707-gumminess-tubular-4bce@gregkh>
In-Reply-To: <2026121707-gumminess-tubular-4bce@gregkh>
From: Nazar Kalashnikov <nazarkalashnikov0@gmail.com>
Date: Thu, 17 Dec 2026 19:20:45 +0300
X-Gm-Features: Aa3M54pP-elHwAiECzq6PJOF7TT-VYFHwtg9Koy9mCJA58DtshCCLZhwAY-9XSw
Message-ID: <CANxw+Xc1iBEefEcTRvEtBR7LkUBBwiv63ZC2EVRSvJoNqyxW=g@mail.gmail.com>
Subject: Re: [PATCH 6.6.y 6.1.y 1/4] proc: add proc_splice_unmountable()
To: Greg KH <gregkh@linuxfoundation.org>
Cc: stable@vger.kernel.org, brauner@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hello Greg,

I considered this a bug fix because overmounting these ephemeral
procfs entries can lead to mount leaks. When the corresponding file
descriptor is closed, the mountpoint disappears, but the mount can
remain until the process exits.

Christian Brauner also explicitly described this behavior as a bug
in the original merge commit d80b065bb172 ("Merge patch series
\"proc: restrict overmounting of ephemeral entities\"").

I encountered this issue while testing a distribution kernel based
on 6.1 and reproduced it on both upstream v6.1.195 and v6.6.165
using LTP's mount08.

My intention was to address this issue for users of existing LTS
kernels. However, I understand the concern about changing existing
userspace behavior in stable kernels.

Thanks,
Nazar


=D1=87=D1=82, 17 =D0=B4=D0=B5=D0=BA. 2026=E2=80=AF=D0=B3. =D0=B2 17:30, Gre=
g KH <gregkh@linuxfoundation.org>:
>
> On Thu, Dec 17, 2026 at 03:58:03PM +0300, Nazar Kalashnikov wrote:
> > From: Christian Brauner <brauner@kernel.org>
> >
> > commit 32a0a965b8a5b7b505babae2ee10c513ede376d8 upstream.
> >
> > Add a tiny procfs helper to splice a dentry that cannot be mounted upon=
.
> >
> > Link: https://lore.kernel.org/r/20240806-work-procfs-v1-3-fb04e1d09f0c@=
kernel.org
> > Reviewed-by: Josef Bacik <josef@toxicpanda.com>
> > Signed-off-by: Christian Brauner <brauner@kernel.org>
> > Signed-off-by: Nazar Kalashnikov <nazarkalashnikov0@gmail.com>
> > ---
> > Allowing bind mounts over /proc/<pid>/fd/<n> magic links can leak
> > mounts until the process exits if the corresponding file descriptor
> > is closed.
> >
> > This also causes LTP's mount08 to fail on v6.6.165 and v6.1.195.
> > With this series applied, mount() fails with ENOENT and the test passes
> > on both kernels.
>
>
> So this is a new feature?  If you need/want it, why not just use a new
> kernel release?
>
> thanks,
>
> greg k-h
