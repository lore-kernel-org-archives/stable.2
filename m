Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.218.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797233422;
	b=oiD2HXv7NroC8dHVtcruBAhz20yj8muLEUCUwWzoOm02c6/bZLeIZaSWzj5JXSgINvrf
	 w3zuesrdRQiO+Duz2oNZ9ihQI0ZU8dw4Hm5HNLKIwZncVf2Vd5NqFftcHXV98wuE9EyAL
	 OR70c7V/s6IPf1yozFs+eLE6/alhxA7s5q3mHp9gwHBNumaDvr0xc4y+cvsgSULr2Y0Qb
	 uylXEhEP1ewXUvg5/ZGpka4rlICI1l6Ef0TIJ7AjV+3S0rNqgGqJbU9ffQCQsfJ2LDSUh
	 l/INjlo5HhAMkiGwiUgNYgZ0xN4bT8gFbOH/IO1EAEYm1PN0FYQBicodpwZduXfy2nQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797233422;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=w6Iq4TTU2NF2Th7MaeDNTPdXLJ0LH+DzbVxLQPkL9ow=;
	b=Cq7vewTp2NKHZwAujxYaTdPJrAXSL2/53CmIY0KmSoTXEpIdSAmgHX8TvX+5SCdH1UiU
	 GgXVaock1dQMXNAc5sToh7oDzYObq2UtEvRi9yPY6Lp4w36Ln7Yd1NShxUcNhcS08neye
	 2n9FFcfLI7ZSC2pfdaNehcWe+1UTg8j/Bas0SAIZXT86ImjEU2Jw6gLWg5xDKXRB6BuF/
	 ldrhm5p28ABTJWCHA8qtGL2bznEU1dugwW9dC4ULxqQNpd8Zp2eTjWJAKOhTayyr1fwcw
	 5rk8vzHtTWvBkfHhu/hMVzbsy5enxLpiILIJDBustIgW6eCo1IXTNmGOzVeXnK3NHCw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b="MczlOZr/";
	arc=fail smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C63E606BD13
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 07:30:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C63E606BD13
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=MczlOZr/
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c55e81a5ecbso329300066b.3
        for <stable@vger.kernel.org>; Sun, 13 Dec 2026 23:30:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797233419; cv=none;
        d=google.com; s=arc-20260327;
        b=bPw+6bwTqHqNx4eSvyxDZM+CKrguPgBiV+mx2gQX/KEK3Oc/AqlJvEig8Wl6IZ8wMx
         Q6X9zGtub5DP1IZlJylcwBLSFiZDkETNvKvj8HAvOCf8jG3AK5CJDPoI9uG3p9RuoQQ0
         Lfbm/Idw5MiESbRYS11ThBkGPntVwZ2SJqM+f8h8ReZHl/gdynrrO04KjnIwJ81NqIIK
         CER8zIqHHoNuQf/Ox4Lwe5sMSlVQkN8XnXcwT8ZySmub13u6dboMs7GC3iFrECe8Wem4
         MvCtCt4Kn8wCh85f6vFVyA7AyqPeETm1aLHWZN1UCJRTkce1yoXVUOOCQ+nrxXTbRUmK
         1i6w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=w6Iq4TTU2NF2Th7MaeDNTPdXLJ0LH+DzbVxLQPkL9ow=;
        fh=F3UGu+djDHsb65LNyNxYBh8CrEeXfYLFXiOSZblQnIU=;
        b=kj6pbfwMOozP6mLDce3mFUS3VKB379+Ei8A8MyReo3fBkDht+mzvWoyzu8jysKCOSh
         xq0SycTiBffSHYw9UQ2iyQdFmCrSc03kNxOMJP8f0lvRmXfUT6SBNUWLKqd10yXdKWjq
         1Ki3I5BMYw5yCjw5BvRjruXrBhRX1oz0dyUbW7wFmwfTtdoCdqqwC+WqO0EkNlg+rGoY
         4lAkstUiHDdurOPIVNAynOeKSuDLx7uE4jh52M4hfyzMBBJPW4Bst1f20mJsGvmIsNht
         Ze8MrHL33/qp4jJc54PmdwL77KBjkq40mf3k9+eKwPt64HTtdjOyHqpfNIEOTgBKi0qe
         2bwQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1797233419; x=1797838219; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=w6Iq4TTU2NF2Th7MaeDNTPdXLJ0LH+DzbVxLQPkL9ow=;
        b=MczlOZr/wRYTRo1M+vMkN8//oy7AdmjJiz8zOT5LO4Lm2qfHTKXbqpHdwNSXf/To42
         +2U1/5rGgP0vcafYCwtZECulLyzzlzISjQoIfqJ37MQBXWTJH73gnHcJ/t4IVFrbeapj
         Gw0Ie/EvN9lwbmrcYKfW3mtbgz1Y99MifpaFwIfyDDffCiVZKD+b3pZ/hS+wVrErccKL
         k4FFBXS7ajEk6glkiQkv/cutIU6zchSSjk6Z8BFwvDOttL5ps3l0QHnd5kXpYvuegmFT
         tlQKUmgszQneP9a8Z7OU7n/10FGmhkvkS74DmJrGKQrtJuFr0woTaT2jlf/VwvLLXJBQ
         V23A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797233419; x=1797838219;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=w6Iq4TTU2NF2Th7MaeDNTPdXLJ0LH+DzbVxLQPkL9ow=;
        b=ozVfq+rOqeaqpiprNGy2IiqfhPO6ed6VANj9vpAfxwobn7QX5+gBfdDMcUV9h6SUyk
         3c7gbi+sTt+oduYGC2ogjivG+u7yPrk2GpGe8C1fCG4OjQe4bJdmh5EO+iXZH7V0u1Gk
         TxW2sTydglGzeelN/edaLzfX3y55oOpptwde8bElgEwt21ShhToUWOHIzzaVwpVjj2JT
         znrF81g6vffWvtHw9W1Tynjym4s9V7cgTsMu+MuLOEUSVGNtnqxNbMRtitL7E2Dz9+Wn
         zFM9skj6vKZWXhdXFc3GacQQ/oHm6vbKPWRexyWctVL/T0kj88CNiJYS3TkMosZaAppJ
         ufKw==
X-Forwarded-Encrypted: i=1; AL+hErHBjNftOvFsaKr7HFnXIxxtXihAMNZjjvJ0qUfBJFk7xa6d+NDkdMuRLM2KzxSz55KCA5UWmeU=@vger.kernel.org
X-Gm-Message-State: APuU4Z/YgxCWrH5t4uZiSrjAGV5dcMlMiVGpOSqNVjPHYEg60Aqnbn/E
	5YEcar4pXQVbAVbGwI1pyUMkbdNiEkf0BDG/DUpUsH68XWzAj56ltmryFVaTkWyCjbhNSyugce5
	/Op+XebecuoY5KAEuG+ikMwuRjok9w9AHkDvaYBrgNw==
X-Gm-Gg: AZFdTZdCvcl2Wj7NnZ81q0Ut/yNKOBpLftlb3/nX6wqbfvNDNJf/e/Itnsu2idnZ+YB
	VdVogjD0ec7P6R4dP5FHn7oRnBUSklRXKDsr0DoAvkf+W+HmxEueaiaR+rj5GSyVe007BcazICq
	V49/wXDt8TlKd4PnuQSfhkg9+HPYr+aUCZHOEyv93dd26KpP1LhUHvBfyl5recgcYPnZdCXNpSe
	tNWZCjPqu5p3T08h4aozGBio5B1s4Z0Yd1JrdWjMO5hb3rFi1d1RpMMjnp+FhETXFjPLkFFNYfX
	cmrMWQHobmVcqo8u7H+SBNFozRh9qzJaCFdVLWI+Gr6B4EO81sZCwTYrAZu5ZbPgCbAaIgls5et
	QGG0SLBQS0BPM5ZVyYE/GwJEzneliYpC13oVoe7iFJ1rpHt+fHwyCy6TLKkL61YjiWfxoD6yZkH
	DVyS8AcyDsXre55Zyrau27hGpkGjk=
X-Received: by 2002:a17:907:3e8b:b0:c55:a0c9:740f with SMTP id
 a640c23a62f3a-c55f39b6db1mr288343266b.40.1797233419580; Sun, 13 Dec 2026
 23:30:19 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210-kbug-l033-v2-1-e3d4fa4c8310@gmail.com>
 <CAOJNxRL9ZmyHx9ABp7quWqVM9sPy5eTiL5vboohiVUzWhd0cNQ@mail.gmail.com> <CABjBT5UymmOGD+d=3h3C2A6_MuRmornNvmTQQr30m3kAk_YKUQ@mail.gmail.com>
In-Reply-To: <CABjBT5UymmOGD+d=3h3C2A6_MuRmornNvmTQQr30m3kAk_YKUQ@mail.gmail.com>
From: Xiubo Li <xiubo.li@clyso.com>
Date: Mon, 14 Dec 2026 08:30:07 +0100
X-Gm-Features: Aa3M54rtJDO8_gm1HmDPqzHJiMh0pzekpc7DLCu3QBfk3RJQbLLXYh7ulQbRans
Message-ID: <CAOJNxR+ruQa-H4WVY_sXVHgrfhyhj0XN3Oq9Q_bdzmjKZxuPAw@mail.gmail.com>
Subject: Re: [PATCH v2] ceph: do not copy unset bytes into snapshot file handles
To: Anh Nguyen Hoang <anhnh.4work@gmail.com>
Cc: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
	Viacheslav Dubeyko <slava@dubeyko.com>, "Yan, Zheng" <zyan@redhat.com>, ceph-devel@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Anh,

You can wait for Alex's update on this and then do it together then.

Thanks
- Xiubo

On Mon, 14 Dec 2026 at 08:06, Anh Nguyen Hoang <anhnh.4work@gmail.com> wrote:
>
> On Mon, 14 Dec 2026 07:19:22 +0100, Xiubo Li wrote:
> > So what reaches user space is mostly a kernel pointer; it may be
> > worth saying so in the changelog.
>
> Thanks for testing. That should be in the changelog, and since the code
> wouldn't change, it can be added when applying. I'll send a v3 with
> that sentence and your tags only if you want one.
>
> Anh
