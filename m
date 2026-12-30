Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798593605;
	b=p6MSQ6tVCSqO52fgbnwwzact+fFmBvqQxbVciPY5OlUgp2eyqxvZY8CPtzJz/WQQSlgI
	 Q8n3MFs6wLuYtjuZyYcPCjWaQ3s0wSd8MKo0VMqy+q5J3imFNp6zx1xprNvfSOCH9NGXU
	 TDiPP4EZG0FJE7Z1p26W0XJL2p3OrBoZTjnfzbXQBK7HSDICc7/1qj8frjYtSjBXNt7jL
	 a9xN1mXTw/J19JGvlZigaA0PzlbSxcRn/hgdCaNEdeYtGZ2PfHvA8GsIV12hDRElcvAZI
	 cfIOW9y2RzsBM0AidY4SuyR93LwI3PaHCWfjagGcwIjrBW4oNVYUdm/gH2QdHtctJdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798593605;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=d1pkVo4dooJKVTW/9pqY8Q4Rl9Q6pKYwnQKyeLT7ICM=;
	b=03svLkcr1qiI7l+kXLz964oW6KASCnBXnkk12WBa610E1wkEeHtywMINQQtIx097yVJe
	 NNWANDcnKEANnVNgzOJEINjaq0AhOt8MuAZ4zxiBRlDgMzwKLzzKPdcgptLLvLO3h/W9w
	 Tw5qZgayf2604yEqmwIqnRnF8hmzMjA7Zt/22qr2ojQRDNmrUojKmM5o7KEkEWQyb/gnM
	 wayV2EUe9lTTi7ToZsM/GmTugpjk3RYi2R6RIuD/hgbwyzCw23ELlsIgQPKGP0+5mAg46
	 MjhBDI98u8b9neHv+wNvMh7hpmKG4xvxv5R4kdJ69Ao5jvBdbB8hjERjlHancpAEHeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="kJce0hR/";
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A80A606A31F
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 01:20:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A80A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kJce0hR/
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bdb10988eeso52589865e9.1
        for <stable@vger.kernel.org>; Tue, 29 Dec 2026 17:20:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798593603; x=1799198403; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=d1pkVo4dooJKVTW/9pqY8Q4Rl9Q6pKYwnQKyeLT7ICM=;
        b=kJce0hR/nXUEUo4qVp1jyAtgbFxEuFYqHjPyfivrUJndxl5IRECaNgFNqQwJbCPSs2
         qLV0XKlNn8BMUQlbNfyDxx38q3yVgHnwQJ7p49xq7EXNuGpnk4L74Q3575hFrjNmLCBn
         oi5Frp360MR3V/6JIde42OnJI5Uy/7MOBQwq/KvSMBrtB5u/CFyW0AJQk3/kLnJqNx8a
         oO2fJMEo6ocX4FTJla0hLgTnU8giVPpGYswH/21DlRG83ivsZuIfXPRTsbAIEyKSJwiG
         8ZejUd6tnZPN3j6nFAC6AZsJ1vf4Vqd8li9osnaULD3Pwai9DztRC5lY0U7MLK4N493M
         D05g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798593603; x=1799198403;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d1pkVo4dooJKVTW/9pqY8Q4Rl9Q6pKYwnQKyeLT7ICM=;
        b=hiU8NDk9anvxSjjrX/TB+HpeTblU37c4fgjegOUa+CvFsnuIg+VLmub/dn85JjYsfs
         RxXnAunszEogUGarV2S4VPFK6OO7pxzm3AT994g+4JSBETLOZm7iv9HtqI6ED7uHE4Di
         /CZ9dp+rZTGZkXJ+7AYbIGcs0awEiUMu3m4/ODmLRXSSvX9Jt27UIQH6T6+xvOVUgXN4
         cCfrHdp8uQlp1r4CatW1HDFae1WvPn2HGZY/0K2lgO+DG3vUZnf/2s5dNOfsf5IsLIu2
         K+M0zFsj5IJ2houE/HizWk823GWAwDYWYLKjJ/gEACRIvBUtYKEsk2HcSzCAugkR8kvr
         1QiA==
X-Forwarded-Encrypted: i=1; AL+hErG65u/noNGS3ckqA5PkLXXcW6NzqN1p9ML4gltBA8Dk1AwOnnWGnWWoggDMJ42YnrKBA05qVpQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uE19V18yzUmUFAKkVlZPBZwn0ZSlv4XFN15p0By/3k2iwewead9
	B4R9i5SlicWeDzXLjGdfiWFsI1/Dq5P2XoSOZ7VAOCMsI9CgY1D4mBvr
X-Gm-Gg: AZFdTZdI+d4O9pzUVSuzzSILxeaBmIEwwoXmk4DW6KhVPzgfm1u3XR7qB9cZEQGLZKB
	s2ycSLZmYWrj3oH7EvOLR6z6n/icrdZch+RvFxPXf1rpn2cRB5FgnXcdtjTrDj8vnZj0D9vc0eC
	5ukt0+AMMPrS3uBP9LFS4gSXQrhvW5xhXMEPRNGor4rEx+mLC63V2/hiEgLlY3Q1sUXdq/aZNyx
	tGVWX7lwagbvKpZWu8+tiLAFQ7vLUKzeX4zrhIwAZSUX5nUT9dO7yQ/jyHePF6gJ97UsPs4DTPb
	kPeXqiYkYYc9HPm/JlT2PKv/i2sKoUOfRh9U47VLuooI4lQg4r34Sfz8uKPBEUTeo9mqy6kuT7G
	DkX9fuM5CxzjJvyiyN3z6qHMnAvuUIlx6xyMRv+MLuVzsSGz9hRo/uOjDhsNtwnUPg6BuJFnNro
	6dllrQ/WCvarbFShQH0oeEFEtXWkJSX1IiRvoMf8wf11+ESRpjpVHXELtmF/c7wsTReAxZmKb21
	cY79Cdt+5UTf9n6ItG8gSV4uF/XLt2xsz4Kpchy0Rt0c//q/wvYMeUr3cOq+NxkCr0mdgmF6+Bb
	x2c8SHdP6SnGM8EfPzmOZmMkA8noo2d7eIoM3ND00WzSzKdIEQgnaJeTkQ9B
X-Received: by 2002:a05:600c:3e87:b0:4bd:b783:56e1 with SMTP id 5b1f17b1804b1-4bdcf85bc2emr371570935e9.4.1798593603568;
        Tue, 29 Dec 2026 17:20:03 -0800 (PST)
Received: from [192.168.1.131] ([79.117.174.140])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bf43731596sm10754415e9.3.2026.12.29.17.20.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 17:20:03 -0800 (PST)
Message-ID: <c5ac9aa02bad30dde14273cb0654b6e710895e4c.camel@gmail.com>
Subject: Re: [PATCH v2 1/2] drm/amdgpu: don't set the valid bit for
 GDS/GWS/OA PTEs
From: Timur =?ISO-8859-1?Q?Krist=F3f?= <timur.kristof@gmail.com>
To: Gyula Sebok <gyula.sbk@gmail.com>, Alex Deucher
 <alexander.deucher@amd.com>,  Christian =?ISO-8859-1?Q?K=F6nig?=	
 <christian.koenig@amd.com>, Natalie Vock <nat@pixelcluster.dev>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, David
 Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 stable@vger.kernel.org
Date: Wed, 30 Dec 2026 02:20:02 +0100
In-Reply-To: <20261229124042.63203-2-gyula.sbk@gmail.com>
References: <20261229124042.63203-1-gyula.sbk@gmail.com>
	 <20261229124042.63203-2-gyula.sbk@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.60.2 (3.60.2-3.fc44) 
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Tue, 2026-12-29 at 13:40 +0100, Gyula Sebok wrote:
> When userspace maps a GDS, GWS or OA BO into its VM we write a valid
> PTE for it. GDS, GWS and OA are on-chip memory and not VRAM, but the
> PTE still gets a VRAM address and ends up pointing at the start of
> VRAM, at memory owned by other BOs.
> radv maps every BO it creates, GDS and OA included, so we can't just
> refuse the mapping. Leave the valid bit off instead.

Adding Natalie on the CC because it seems like this is the kind of
problem she would be interested in.

That sounds like there is a RADV bug as well. It looks like RADV indeed
allocates VA space and maps these BOs. I was under the impression that
GDS can indeed be mapped into the address space (otherwise the mapping
would be refused). If GDS in fact can't be mapped into the GPUVM
address space, then I think we need to decide what to do. I think we
can handle it in one of the following ways:

(1) the proposed solution to not set the valid bit would work, but it
feels wasteful as the end result is the same as leaving the PTEs
unmapped

(2) we could refuse the mapping, which feels like the correct thing to
do, but as you noted, it would break RADV (though I think we also need
to acknowledge that RADV is wrong to try to map these BOs in the first
place, if they in fact cannot be mapped)

(3) we could make the mapping a no-op for memory domains that cannot
actually be mapped and return 0 without actually writing anything to
the page tables

I would personally lean towards suggesting (3) but would also accept
the other solutions. I'm curious what Natalie and Christian think about
this issue, maybe they will have a different idea.

Thanks & best regards,
Timur

>=20
> Fixes: d38ceaf99ed0 ("drm/amdgpu: add core driver (v4)")
> Cc: stable@vger.kernel.org
> Signed-off-by: Gyula Sebok <gyula.sbk@gmail.com>
> ---
> =C2=A0drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c | 6 +++++-
> =C2=A01 file changed, 5 insertions(+), 1 deletion(-)
>=20
> diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c
> b/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c
> index 9ad3b6fa6853..91b43c3a8815 100644
> --- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c
> +++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c
> @@ -1451,7 +1451,11 @@ uint64_t amdgpu_ttm_tt_pde_flags(struct ttm_tt
> *ttm, struct ttm_resource *mem)
> =C2=A0{
> =C2=A0	uint64_t flags =3D 0;
> =C2=A0
> -	if (mem && mem->mem_type !=3D TTM_PL_SYSTEM)
> +	/* GDS, GWS and OA offsets are not memory addresses */
> +	if (mem && mem->mem_type !=3D TTM_PL_SYSTEM &&
> +	=C2=A0=C2=A0=C2=A0 mem->mem_type !=3D AMDGPU_PL_GDS &&
> +	=C2=A0=C2=A0=C2=A0 mem->mem_type !=3D AMDGPU_PL_GWS &&
> +	=C2=A0=C2=A0=C2=A0 mem->mem_type !=3D AMDGPU_PL_OA)
> =C2=A0		flags |=3D AMDGPU_PTE_VALID;
> =C2=A0
> =C2=A0	if (mem && (mem->mem_type =3D=3D TTM_PL_TT ||
