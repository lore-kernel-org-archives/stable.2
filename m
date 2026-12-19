Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.160.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797697411;
	b=LDnE0CLUxFU5edeU4I3Uwh+bIqduzWB5mVJQAfJ65Jh/s9cwqUqWaitD39cEX1V3RByF
	 x6rB1dg1H+YpPcovFAHQc3d8il8GL31pqh0d71e0K6CtNSkq+RWm2HlnJGxFVWW7QBmXP
	 up6sBxlxDjZOP3Y+wzA/EBQH4l+zm0xEEVgOV/JB8c3e8yK5PNrqHSoua4YoFmCIaFSNj
	 VwwLdZqWUK+QH0hSCL26SNpQDg3YvenxmK2bYWPtiTM1PY9KGciuhePRayr5PEp6hM6op
	 lqmmrZo8+sLLPvjc2G+eY3mPvLl+9U6iyGT7OpEvM9e/FuE+IAh5xJEPtPHar4lw6Zg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797697411;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=HOxpAbpwP5NBNrJC0Pz7jwrbCOG6P8XmGGa63TKYsO0=;
	b=lp+ULJIE+My7DjtHkuXTtlw8nB8NGSo1IeXx0mFkXv7HYAuf76ejtW6Ecc/vyzbbii1a
	 LFzE2PbNS5Nwkf5LK2AJ9WPcG5hq5LhHxgsqHk/Gzme4hgTwLFS+Ro3ueOMcQ6mFkEbs7
	 5A+suGM1/XTVgBmhaqgWDkz2EW+2r9NTr/cdJeExYWVz7aKdBT6aawpFU9GF98RGtTJL+
	 hb2J8zO2TKRfsboZbmS2iK2yD7wR8N0SGM/FHSstK2Sc2ibEWqT5bJRvAyVY09kiqziYs
	 mmVLAFvbSh0+fknqnpWAZFGARxmn1KRVUb/HowfJ/DUc2lNKg/PbiAz0KVUJwAK0TFA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hANyUBZm;
	arc=fail smtp.remote-ip=209.85.160.43
Received: from mail-oa1-f43.google.com (mail-oa1-f43.google.com [209.85.160.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA105606A333
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 16:23:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA105606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hANyUBZm
Received: by mail-oa1-f43.google.com with SMTP id 586e51a60fabf-483a66818edso1734734fac.0
        for <stable@vger.kernel.org>; Sat, 19 Dec 2026 08:23:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797697410; cv=none;
        d=google.com; s=arc-20260327;
        b=E6/70hU0Heui2fFZfi7WYgKo1q4/nDq2c4jFoDfVXbHQmevGZDxlhaf2NkRtjphPyH
         0yoSoaA1sIB8S6x2HnvV0Wt3YZc3OdGKxGenKzJ6qnw2hjrslwmZurwdv/EEGN5W/4vy
         9tqQvQyOy6hMmjo43l4lk0EbFrS1EFZOExKc5H4pq63zaBeKTbb2gMStLBUZ6DQVKmkx
         u6jK5wBi868dFEtpCxtOhGlJP/CB9IP8OyujlnJKoRBHid7esK/LH8ZWAqE2N36CiWHx
         BjEjGxICvuU0T4YKl6EtIcpmFrTjktFeYcUkN3Md+GIFCdU9TrCDAONDIszvXVmc5xUs
         9mcA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=HOxpAbpwP5NBNrJC0Pz7jwrbCOG6P8XmGGa63TKYsO0=;
        fh=D5hlVVYNLh8wFpyHgzXGXVM2KEDrV7iG36uxBJ6qfoo=;
        b=WMHa+u0mkP3Zfu9kJXX9Z2Fze3wChXtuIfpX1Na51+4YUgYazcc+fua3lBJmVx3v1g
         WXGc3RLX30Ay81mdAZxzasVS2XYYVWHnBtVr31C3impCdzrgpIxdp7mYhENvgJs9CdmJ
         UrocRNfck8m8URE1uyJyO7JMnmvox3GbajQxpziBPmfft+N8aJe18b1t+dlnSmB2NYgI
         Va3PIRCgUKf9cnMo1pzH54hlvbGEI8apcHKiDfh9Bkioq/uGEXDtCf/K2SDyIE5hm3mU
         ZO0jLGU3GNWTyMro6JFr4WsbzORIbaVdcksPRwy1iLf+tKRwVPpmaTwNGMmN1m06D9HW
         gTnw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797697410; x=1798302210; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HOxpAbpwP5NBNrJC0Pz7jwrbCOG6P8XmGGa63TKYsO0=;
        b=hANyUBZmBxG1zl0XGFMnilWGgobfzWJWM0bYq5VtS6d8J+4GASZISLBIm5Fhd3/ivB
         gSJHcvulaeF46YNilAkqC8CjDph8sC/W7Zu9h/xZ9EPJeZVyV0ZFHi0IBYQB/KhJGrw0
         +d8sr/+GW4fKwHYCpljVB+IjX54gegYN3A/u0I8T5G8JwNJ8TKxRAZ382L54+zDYILO7
         ti4xg3fuChorfPaKwKNEiJCv30HVsszeW9ARyJgfKQOIs+mDKjOXdJUXtqNIpBI/kKDu
         eLhdX2eKnTJtJ0ilg6g01LtSuwO01deG5/rBKEv46HKPGx9fmS6BQ+o1K5PR3oV2uzwP
         51vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797697410; x=1798302210;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HOxpAbpwP5NBNrJC0Pz7jwrbCOG6P8XmGGa63TKYsO0=;
        b=EDPw024s+XxyYIAyNmR9YO791i19oanlMpesQ77JyyapOqN6OR9ihuEOTRWVs2Wwn8
         fpsGV0PZkmbSE4tY/H1sHafEQzHQW/Rszn5m9OmaiDG0BBt52M2dGUtq+jbOSG/gPFLx
         QtEqZ83PO8O5XaBG0ZK0aMd/zHFebKS/dxWhUmUsp4yLvvlhx+VU3IxHy00jAJ4qbAuv
         AD/gb5xpq+pIIa1h6McIQ8q1HZfmFj6K6rTsm9MwkGdYt5HWlUVOOQLV25v32pvaiZWf
         CjhyBei81F9hjIm7nYFzkswRzJgqDf3d3gyoxzwxfI3zrwlljhYrlNSrxWxmlDPSH7Pa
         TmMA==
X-Forwarded-Encrypted: i=1; AL+hErEFhYfb8yFydo4DjQhc3cH/04r5VTppKtMUNRxf5k2rf6nhnTenRT8y4csbqNd9p9berUXSMY4=@vger.kernel.org
X-Gm-Message-State: AB4q+uF05Y96BtuhDyIlzrk6EzqAZ9+opn7rdTboCL2iXmsKLrEYs4V+
	G3ce2+IFyWQ/fMi2yAQa38en0PqeE2rpvigpq/pNU4c1p+l8JScI+YCLTp9sQ28ubTZm5UiyWjL
	aq4WM356ftrYNipdZSa71Ed10opmYJaU=
X-Gm-Gg: AZFdTZdIx6PiMw2B4hXaLxeet287wfXcQHXmqITT3I1O0ByOTubAUwmpTKj3TF+kEK2
	vcCXDRhpOiVZxEaqPGgTqDHa52J3b8cz3OeyztOyA7yVjyUJ9hfzVmV7Te6p9ARils7Kzp/JG8W
	4fCbc44QEzoO/i0Hmq7zwwLiqHRTQNwf/vxUNioznM1xBw3rpys2xrUnavaONeXiFtVLyaFpkd6
	qlw90YqwrxymP3BYG+dDujCKK7O/EhwEsWFwIwnfFGlIc6LrlC6ZQ3g38iZTVVtg0AZPxM+HQbx
	wkOMyQCaqVSgMTJ5Acf4yb89jofrCfHLUNMJyNoT1De5O+ZJHXL88EWr9gmyJvB9nER3ed7Tekj
	XxqSgl0zcWSjM+8IPtFIw/moe/clz/gMaigCeYSGV3UKdcoPcciFer+Qk+VOTNfkJ3KnX01+tBT
	1f5pSgf/sUQ5zsfRr1Ww8lyqR3Uj2VTD22p6WBEa5bDbnBZt78iUW51BipT/gMZQrVPvQRjy2/I
	UHfOToN1uhTpz1TbEqU7fR91GQ2W10SUNxtRvUxnim4gC4=
X-Received: by 2002:a05:6808:238a:b0:574:54c:4dfb with SMTP id
 5614622812f47-5854195b2bamr1828909b6e.15.1797697409810; Sat, 19 Dec 2026
 08:23:29 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261213140524.2c30e5e4cc5ee07f@gmail.com> <20261213140538.d235cdb9ec748da8@gmail.com>
 <ax6yivwZA0cTIWIc@fedora-laptop>
In-Reply-To: <ax6yivwZA0cTIWIc@fedora-laptop>
From: Ming Lei <tom.leiming@gmail.com>
Date: Sat, 19 Dec 2026 17:23:17 +0100
X-Gm-Features: Aa3M54puMT-F0m9uJghF1-V8YlEuGn3vPvRtk_EX586k7vQ0Y5a_T6UiqcDtOSI
Message-ID: <CACVXFVNjK8xeDHQtm-Eo4LpP2ZUpf7z1oRjkfkx-c+VtAnuz0g@mail.gmail.com>
Subject: Re: [PATCH v2 1/2] ublk: clear UBLK_F_NEED_GET_DATA for shmem zero copy
To: Peter Graham <petegeeg@gmail.com>
Cc: Jens Axboe <axboe@kernel.dk>, Jonathan Corbet <corbet@lwn.net>, Shuah Khan <shuah@kernel.org>, 
	Randy Dunlap <rdunlap@infradead.org>, linux-block@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 13, 2026 at 3:58=E2=80=AFPM Ming Lei <tom.leiming@gmail.com> wr=
ote:
>
> On Sun, Dec 13, 2026 at 09:05:38AM -0500, Peter Graham wrote:
> > With UBLK_F_SHMEM_ZC and UBLK_F_NEED_GET_DATA both set, a write whose
> > pages match a registered shmem buffer still returns
> > UBLK_IO_RES_NEED_GET_DATA. ublk_get_data() then overwrites the encoded
> > buffer index and offset in iod->addr with the server's buffer address,
> > while UBLK_IO_F_SHMEM_ZC stays set and ublk_start_io() skips the copy.
> > The server decodes a bogus buffer index: kublk fails the write with
> > -EINVAL when the index is invalid, or if the bogus index hits a
> > registered buffer, the server silently writes wrong data from that
> > buffer.
> >
> > Clear UBLK_F_NEED_GET_DATA when UBLK_F_SHMEM_ZC is set in
> > ublk_ctrl_add_dev(), matching the other zero copy modes. Fallback
> > writes then copy into the buffer passed by UBLK_U_IO_FETCH_REQ or
> > UBLK_U_IO_COMMIT_AND_FETCH_REQ. Document this in
> > Documentation/block/ublk.rst.
> >
> > Fixes: 08677040a911 ("ublk: enable UBLK_F_SHMEM_ZC feature flag")
> > Cc: stable@vger.kernel.org
> > Suggested-by: Ming Lei <tom.leiming@gmail.com>
> > Assisted-by: Gemini:gemini-4-neon
> > Signed-off-by: Peter Graham <petegeeg@gmail.com>
> > ---
> > v2: per Ming's review, clear UBLK_F_NEED_GET_DATA in ublk_ctrl_add_dev(=
)
> > instead of skipping it in ublk_dispatch_req(), note silent wrong-data
> > corruption when a bogus index hits a registered buffer, and document in
> > Documentation/block/ublk.rst.
>
> Reviewed-by: Ming Lei <tom.leiming@gmail.com>

Hi Jens,

Any chance to merge these two patches?


Thanks,
Ming Lei
