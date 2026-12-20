Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.135
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797751499;
	b=naaOtbCvj/iXIHKeAVBXTrTM6OYTXiSBTEFZG+dVDwj68Rxi2Y/LLNxBs14oqAMXDJMF
	 0JZyTaiGA7knOrein3A8i1hZeWyWx5xIjjVwkusxzbEiInpEJmhG2oIyJuQS4dp4JbZEr
	 VWaKmpV4SHnk87CMuSA898HrmmyNVZ27FJWq51MtWOrHiRpXFt7dS7wuLpbxbEoL4xfOz
	 anJVERtr2tjGJBNArKX2FywS1nRUH2u0GXA88MxP7uNblkecHYuBrQsPxDZKp3R2rInHU
	 PL1/MBBMsB3JoYe5yk/zb8D1vGXAAfF0sXKvljCJKrqQFJH5aHfv/7TYQXOtjVH0tNQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797751499;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Jr+hF2UMlLiQ5w2EtCUV+voFGT7YE4E9LIuT4rLNcmU=;
	b=mJvztXEz8y1VLo7WBhYihJSeHzLjGSfI+rS+L61rBf5EwpkdUFBObvaFurNyF57K3ZP1
	 95Pb6lf8sKGZov6rNBTGncV0Db9dCQIQt+2xyg129te8Uo65MWzY+HjhMuNqQ1updi2A1
	 84GGxof9RPAj7jOTrw0PD2x+67+CYqHh7wsd+nxR13mrFHqE9lwbPEXudwv4Y8wQpgVlf
	 uxjVlvRPaus9mgqAyOjO1106qW3eHiAy73XQZu1jMa2qEWBdw2kLd4jYSFyIBPFvUkXVK
	 C97YV8zkAqo6jZwek2hsRSgRGF3JuVGEUeqOfQjYnF+H4t+mqShYgevUIZiOSIwylGA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="VvhAi/B3";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.135
Received: from mail-yx2-f7.google.com (mail-yx2-f7.google.com [74.125.224.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 975BA606A325
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 07:24:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 975BA606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VvhAi/B3
Received: by mail-yx2-f7.google.com with SMTP id 00721157ae682-8b7e4e4cddeso5305157b3.0
        for <stable@vger.kernel.org>; Sat, 19 Dec 2026 23:24:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797751497; cv=none;
        d=google.com; s=arc-20260327;
        b=nHsX1wugVF6zmyZGRqXD4T8AkwGPILrrNPFGibRmNf2pt7joVIdmeONIZq7mfUYdwj
         0wYkndsetzzFUYxQ5Hfje6IygvkarrGsn/9zn49qeJldzmnqzFpduRO3lqvhywSoRD6k
         m6Q/4myXxpw7EklZqfpip9vjqWdOx9TP6CrVurRZw6xoBYDbkCkVndv1dHKuioePkJEF
         DIYtzuql0kLopS+Z7LS0H5tGAfeCldbj2K/gewkzK+IvVfqfs0HOvqReQ1NUk2SmlyMV
         7RznyO3rZEPYWZ/ta71mcUIO+deIqR+POVWfuCBzGqbX8fFewUyPdkgcXcD1XjkeqP00
         c4dw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Jr+hF2UMlLiQ5w2EtCUV+voFGT7YE4E9LIuT4rLNcmU=;
        fh=qGouVgiM/cPh8A2ZV/h728IPhHDC9+uwOIMXaR1l51k=;
        b=APhgVPirLJi1q7aHjhWzKRC3NsV5eq79pZf06Cv6OUuGSCCqgDmutw3GEXi+ACdkQf
         u5Vr9wFKr3wpzfhN/5JDtj7zvcGR9pGk95TkVvEY/op6oxI2ZbgBlxdGSpHbH5vmcCo3
         jIvjPcHnlO6tTG/2fWVA0eqlXhk0oGm8Gi+eeAHoy8O1sH7epkWcN2f71ZRhNv3xpJv8
         iZm0aKlHLhUCY1lbQnloxObz+Sa9CVdpTcwCGdgC7SaN7bRfusOYa4Y9fPbi4DGtkyr1
         xOzAHFY3bk8deCfR4nMQoBCqZt3NEnPOAS28OrA8kB5T+gcVZIUPy7U0BKyJFKN13thP
         JRsg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797751497; x=1798356297; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Jr+hF2UMlLiQ5w2EtCUV+voFGT7YE4E9LIuT4rLNcmU=;
        b=VvhAi/B3+8VkHKZyO4UrHzos0hEteEgYv84PKeXPMYrGdBttN60baTci49bBdxfWKQ
         g2sPG7IlFEyEsc4h0fCdRvkOXgNvb6aM3TpXwjDdg25T+iyOu1lBqy2920VGdQ0grTS3
         1aYl8kBuTY8D+NUB0qiAu0gbsYVoEnRSeYXGYxWV8s4PjfBjyelilGkCXnkun1GsA6AE
         s1AhP7+fwb/PJv2Kn2raYEC3blrxWsnsm/uy70KtQFBgIu4rFrPenfEeEksjOKVaNhhd
         Bk8UFYMYxpHcE0/VkmEd8ZwrVG5RnScqzPOCd/0CtJY1xTnvi5rTyETCATLBxSkqpqJr
         fgYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797751497; x=1798356297;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Jr+hF2UMlLiQ5w2EtCUV+voFGT7YE4E9LIuT4rLNcmU=;
        b=j3Y1tk5stmGibAy9Xwx2n+9wjNRqD9aLt06T+OdOsaOvQqi5aFoyfuoJhlVX3FStik
         URasgtJAtHFSLfa7XfTEwh4UFac22jde+m7pwhJ8T5O4oy4UakJSOc7qL2a0NbxNRF45
         J/hiQ+gZ3g+OxL2I6b9ajkc11RoHQAqXVFt24RVBlPDkGp1Lugp1uR4W4HSFs3LRYjoJ
         hHyooSsgdB2AWKgk64g1KSitUizYkUniJuxXVXYLhRjm0oDnNiBRhr723f6d8xbYzh5u
         YTKo0BTHUrqy1lAAqxzwaMM+4yJ6aDJ3tLrwG1L1N8iN/p1bDHWHKE5suSWGsjKKKORD
         pGJw==
X-Forwarded-Encrypted: i=1; AL+hErFCpcgDsJLeGWPnPhWUV2R+UtdcAUFKZmLgXdPSkToPW8Qgphfmh41E2byph2tax5qq3z7C1+s=@vger.kernel.org
X-Gm-Message-State: AB4q+uH9+uPoUzgjMK6K6x3egpPg20jnV/OsvUgD2jTluhniB8m8oKpP
	LbekKrt1GkAp3m9nGZKTXXWXn28A9yA68S8RxNpyaygiizzZMSDxHJ9nhIC7Y/MeFXqoLvgw0W8
	L1BXkhMSJvHEr0jsYuysLGU/4+LTKATaCY9Y3DJXBofV9ng8aHYV6
X-Gm-Gg: AZFdTZfyWU/UvaDU0M7X4Lh1kSSRMiT4oPsDW+7rKYeCeFXpBAX+jVVA8/cQS46sjbV
	Yahu5nfE3nhLV+gQ3Dju5DNxpx7bN1ec7MdlzNK/gQ+7jkVX77qz4YWT6wsHmDxPiUcoAEhbjNj
	aoDy7o9vlToI+QxYxlRTYoIlEMknC0MoPAib275TriUHoNmoIX/pyOQ2RGXM8QnZTCuNoLagW8G
	EX3Onmu55eJ3/hG4kKdJYz3JHyo4n+0CHGQigHkypzPxFtczGuFjhtx1g4rBI3cn7n0qjDe+B7P
	zeR+S9RAWoDe9/KRbLfIM92xD7pk6YMYa83ilV6stC1tHH4TBqB+DCxN6KJK1HlUUYJms7pzS9F
	u5S12uaUEfMPgjZ6B29/VS6OYqoZIQfYpPUJZps0XFP29uMnMAU5aJh9KIE0b1tT7OfyYtfdcV7
	oxVLmN
X-Received: by 2002:a05:690c:7003:b0:8b8:f35e:d99e with SMTP id
 00721157ae682-8b8f35edb12mr5760497b3.46.1797751497676; Sat, 19 Dec 2026
 23:24:57 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261219082119.729292-1-l1za0.sec@gmail.com>
In-Reply-To: <20261219082119.729292-1-l1za0.sec@gmail.com>
From: Li Zao <l1za0.sec@gmail.com>
Date: Sun, 20 Dec 2026 15:24:46 +0800
X-Gm-Features: Aa3M54q5kl-pRw8LTCZF_iVMzXZmQTLXbum3DeUUuDAKrNIf91L21Sd4N6lQNKA
Message-ID: <CAAwbnpcXvj6ejsw7-VuUktHVwvLovQaY3Sbyb7boR7UStrBOyg@mail.gmail.com>
Subject: Re: [PATCH] platform/x86: ISST: validate CLOS only when setting association
To: srinivas.pandruvada@linux.intel.com, hansg@kernel.org, 
	ilpo.jarvinen@linux.intel.com
Cc: platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Yihe Zhang <l1zao@zju.edu.cn>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 19, 2026 at 4:21=E2=80=AFPM <l1za0.sec@gmail.com> wrote:
>
> From: Haocheng Yu <l1za0.sec@gmail.com>
>
> The CLOS field is output for get-association requests. Checking its
> incoming value rejects callers that leave the output field uninitialized.
> Restrict this validation to set requests.
>
> Reported-by: Yihe Zhang <l1zao@zju.edu.cn>
> Fixes: 124e2dbabe46 ("platform/x86: ISST: Validate logical CPU id and clo=
s id")
> Cc: stable@vger.kernel.org
> Signed-off-by: Haocheng Yu <l1za0.sec@gmail.com>
> ---
> diff --git a/drivers/platform/x86/intel/speed_select_if/isst_tpmi_core.c =
b/drivers/platform/x86/intel/speed_select_if/isst_tpmi_core.c
> --- a/drivers/platform/x86/intel/speed_select_if/isst_tpmi_core.c
> +++ b/drivers/platform/x86/intel/speed_select_if/isst_tpmi_core.c
> @@ -762,7 +762,7 @@
>                 if (copy_from_user(&clos_assoc, ptr, sizeof(clos_assoc)))
>                         return -EFAULT;
>
> -               if (clos_assoc.clos > SST_MAX_CLOS)
> +               if (assoc_cmds.get_set && clos_assoc.clos > SST_MAX_CLOS)
>                         return -EINVAL;
>
>                 if (clos_assoc.socket_id >=3D topology_max_packages())
>
> base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
> --
> 2.43.0

Please hold off on applying this patch for now. I need to properly reproduc=
e
and verify the issue before resending it.

Sorry for the inconvenience.
