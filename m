Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=74.125.224.136
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797731132;
	b=24OTdZi4rcWCUpFXoPQQ7Wvs91Io5NZ5mnLtxi7suJB/mlMMTWPbbK+FAMiHLCFc402X
	 9GNkXH2WSf1QLgFhTzMPt+lgY5HRNv1mE9Ag9ver3DVbZosiPVxXIDYdHkEPxySRVg+Lb
	 nChLquEf8irWiOnHHGKQJuzo8/Pbd8ZLcpoDJoKcHc+nRTRybOFclTI29Q/yJa6yhyBLt
	 Oidrt4bMLFMJ1iR9g8R6SUcxZWyydYbqZfe5eF/388Wpi6Uk0skotwEGISaAB23KEN3+x
	 02ZlMmtvbHWpDCMFnylanUL8uw1hugl1c+himPUruspvvAPFQlctuHTNgnK+Ul3kptw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797731132;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=MzFugvXwL4KzJsm+iCUzmaXnnZs0QjSnwkBZUOzLxEc=;
	b=aeHOT8JECEG4U2oEydtL06RTHqXZdtS+NxnTw0sB6dt4dwFytWkBYQcBjnr2GGFrDay7
	 yBchx7iqQ/JRTZlk9yQ+Bp5tIx6ry9L/ig58zqfeyX0ppZjILgx9g0chE2vZb9nl6VNaF
	 AzfT1wn8mUWebpwuVSIeBlFMp8K8yzBna7cLe8xdHxOtW5JutF5F8ySb6h5LBFIRC3aRN
	 tKgjP/jnYb4vURuYSTbV8bpKCquV75we8ryM2xW6dW8zkGn78Lh78KJy6Of6Y0vwZHjct
	 KqD5wm0qbtiqA3/tovMU1Caie4o6A+OOLglrdfK2Roe/0BP+qb4pEyXneHXLLidrNRg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OwSZY6Hs;
	arc=fail smtp.remote-ip=74.125.224.136
Received: from mail-yx2-f8.google.com (mail-yx2-f8.google.com [74.125.224.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32EEC606A32F
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 01:45:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32EEC606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OwSZY6Hs
Received: by mail-yx2-f8.google.com with SMTP id 956f58d0204a3-67eb1a27e56so1179294d50.0
        for <stable@vger.kernel.org>; Sat, 19 Dec 2026 17:45:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797731131; cv=none;
        d=google.com; s=arc-20260327;
        b=Cv3k2Uv7ioKaeiFLw6K3zhszRjai3T6qb1zHh3NcAvrEqE6MjtxNi0eL+dNYsdhulQ
         dzLNi+nRQH6lQpPsuu8Hs6xvs7I9XyicOULhINhFvBSbJBlUuBzXiRxKXTkcwtwQ8pRN
         NKOT2R22FOFSzEq56dpkMtsrTWQzoPhV0y7UcT5T6iHpkhAoSDgTEYI293HwOuggOex6
         SkgPDIFEyDGbTT1XxLMto88bBfMV/coHorjrbx9WMkwgosRyFErSpHAgU8kXiyGJQ6Xr
         ldKKQYsPeFL1HKZFCDeQZ5WPSKlh35sdy5ERPCTW3KVLP2whDiKWPZcWZIc/sthzUrCv
         NgXg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=MzFugvXwL4KzJsm+iCUzmaXnnZs0QjSnwkBZUOzLxEc=;
        fh=CVlTBz3Xq69MI1nu1U/EYLzjbS7biriTe+C5NgS+pIQ=;
        b=HTLxLFS0AOBE/vZeTgI3kYVbpETNQc93BnWBsaSdWfkl1p3F1+pkxSEctpLwuosOuX
         dMzt4biUUjJjZ61LvH8bc78X8c/rw3HfJFfG2bfmJ6xYWk/Sm7yAF5AzqCXCM4g23ODJ
         Hgy+ehiRL5/kFRUnD/JG5gNeebj9bIZ9TRRS4GWx3dXTyrjEh3qcxaXolttnawcTdhGA
         bPeNZkVkAQHN9Xszc3Wzg4tKuxZVlj2UpKVVftrroAb5Uzh341Htf2QzyaFNtT32PhfJ
         RRk5FfXYdpg/yc9LjDnvAC4mPLFes6HaVEl2XEqodGoTb153Kblq3H9tOrhtUc8bIQM9
         YMTw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797731131; x=1798335931; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=MzFugvXwL4KzJsm+iCUzmaXnnZs0QjSnwkBZUOzLxEc=;
        b=OwSZY6HsH98YTiEGJgI5Vgfbb1y82i5AMu9NC3dnlQRVARiJrZjvhkNDt0LiNW1bwE
         KbdM5K40oH/PCJ2tXJQFg67wKegvItdqHq4jd8CoFcD5EAywseBHvOvjnrvo8sfUVo+2
         Q97gN7CEHpiyZmLrjUnkZYVPSWtHEL3iVfc7Em5j+XfzMBtji5zZV6yASl/eUPWpC0tt
         OuJrW5nEtDlTAo8zelH2J4/SN8/rgy3gKX1KjKrZxOVpCbaFEp3Ygd40T4gIyiAW0OTr
         nrmNMdmRrrSKVVeMLWk8Q8lUMEUmbpfL2z9hoy071yp2umf8tzFj//0V5z0qMOxyT/cu
         MnDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797731131; x=1798335931;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MzFugvXwL4KzJsm+iCUzmaXnnZs0QjSnwkBZUOzLxEc=;
        b=ZmdhK32xufn1ebVmDIe9UZWJSmSEYxcWobUODhDalch50ydAVuCsOmYNWSRGPHn/zf
         vxn5df9bn7Q2fqjS7LvQrvMVcBLbFaw8NWFtxeAENuiLRXYsCsn9hQnVHrzUEhue2MLt
         apV8nEAIlD7RdfwTDYZB1bg0GDS7sc96769ZKIvoL9LqmLpI2LvZTR5v2CuiIIihdSSr
         Mw/UFL9yQmTLwPdlLV2hfLWkYztzLo1IzlQHKgy8ptk8FQ0vJlUfhcs2l+BJjbalQX6w
         GmbAxcpTiEVRuzfeHb8UqdaZdHnWQXiIQixEYBoWTDRdXhzjfZkhpGKCC9tE1WJMPN6X
         EVdw==
X-Forwarded-Encrypted: i=1; AL+hErEbkXFWiKehwLJbm5HTzsNmwq29BbntP6oIDVRjkY6k1jXd/EqyCa30q7kytqB2DFv6vj/e2j8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFUPQPfM/YMcosFYSi6leqGRLn6KQyHxVU+KBSCYKTjuOldXavP
	xGskX0iMgok0WTz6gj41hQYzbOQQjX5yNg3YnliJXmc47fT+DYfPObiTOo6KDoD2JZAMV8PeaY4
	S0rxabD5uRDuQvMvhmLec06vokl3hM2PoJsZEwZJbeFXrKEKNuhvJ
X-Gm-Gg: AZFdTZdDucv+Zr4/H+eLZfqpW69a8xhTsKECm8xEMJjpOZG6CNMyr40uysWNH2QH8ha
	EFXEe0030a1rXCJkJ9ufwcCCDZntM95wiBLugiQp/3TjVmjYeKMzOXT6C2KchGRoRNDzwUQxvAY
	63BId93/eYv5qUd8a69o6L3lZ/ScYUyEslBmaoAuqpjWzEG2KqR42c7/XnvFKszLelwoiLP4Q7r
	+CPoxLfd+ItmCY1pIB6LHzgl0zdxiCoixWG0gnjv+WoYM+nr40NF5MMaHPsoHOdjC9grG+O1o3v
	bnWxPhv76ePnT95JneQEebYw5WuZMP13jAkDGSd2ZhHJrXKYy/UvTf2ENA3NR4S7MPO2kLPIlyu
	RsoYwafLWw+HBA76Zj68mDOmL2gIP5s/PklTrK9enyLbX85egU2vYneGkEt0=
X-Received: by 2002:a05:690e:13c9:b0:681:ec90:3574 with SMTP id
 956f58d0204a3-681ec903cfemr154289d50.104.1797731130949; Sat, 19 Dec 2026
 17:45:30 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261219132150.2175111-1-l1za0.sec@gmail.com> <2026121928-frying-sway-3d84@gregkh>
 <efe495b0-2d97-4661-af92-a938316e1afc@kernel.dk>
In-Reply-To: <efe495b0-2d97-4661-af92-a938316e1afc@kernel.dk>
From: Li Zao <l1za0.sec@gmail.com>
Date: Sun, 20 Dec 2026 09:45:20 +0800
X-Gm-Features: Aa3M54qiGFxS3gbegNV8k8aPgRJelF0Hxdc9Uk4kQ--ZkYjkcc0oxRHM7boR0ak
Message-ID: <CAAwbnpeo0e6yGw5jtSDh_KyEosek=jUTx7+YERaVNmfE2QrLNw@mail.gmail.com>
Subject: Re: [PATCH] block: count integrity segments across all cloned bios
To: Jens Axboe <axboe@kernel.dk>
Cc: Greg KH <gregkh@linuxfoundation.org>, cachen@purestorage.com, 
	linux-block@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Yihe Zhang <l1zao@zju.edu.cn>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 19, 2026 at 9:38=E2=80=AFPM Jens Axboe <axboe@kernel.dk> wrote:
>
> On 12/19/26 6:30 AM, Greg KH wrote:
> > On Sat, Dec 19, 2026 at 09:21:50PM +0800, l1za0.sec@gmail.com wrote:
> >> From: Haocheng Yu <l1za0.sec@gmail.com>
> >>
> >> The integrity scatterlist mapper traverses all bios in the request.
> >> Counting only the first bio underestimates the required entries and ca=
n
> >> trigger the segment-count assertion. Sum each bio against the lower
> >> queue limits and check the full count before storing it.
> >>
> >> This issue was identified by a tool developed by our research group,
> >> which combines static analysis with LLM-based analysis to identify
> >> potential bugs in the Linux kernel.
> >>
> >> The issue was identified through analysis only and has not been
> >> triggered or reproduced at runtime. The described failure scenario
> >> and impact are theoretical; we have no observed runtime symptoms or
> >> corresponding kernel logs to report.
> >
> > You have done this for a LOT of patches right now.  Please slow down,
> > reproduce the issue with a real test, and then consider sending the
> > patch.  Otherwise maintainers are just going to delete all of these as
> > you are are just throwing them at us with no feedback at all.
>
> This patch is also garbage, so yes very close to just blocking this
> sender.
>
> --
> Jens Axboe
>

Sorry for the noise. We will make sure to carefully verify the issues and
reproduce them with a working PoC before submitting patches in the future.

Thanks for the feedback.

Best regards,
Haocheng, Yihe
