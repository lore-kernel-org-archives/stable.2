Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798164084;
	b=ALqKgHU/0lUKavfHC7V1t3dvHmORNs+DmxmHzCdf5o0nza3x1fdHMJLCzbBtyuHF39Rj
	 wQRBZZ+g1j6bPf+4GkqtwOZbBGez+o1Tkqtnx5rfuAqQObXG/Fw/WKUhzF0na1uQgKUrW
	 cgtVE6qEflIdFlasl1T2bf8s4BgrhVXg7SsxKezOzNnkFNaUKIj5BD4zr7RhLHUir89LV
	 lrnY6QseuLlWGYU/LYBR7ZohV3Wt//5MDWG+JM1ywGM9u2ZlwXlPPt4AT3/8Uw5pewmmX
	 y3hdnotXG2WDnnw5KyYtuyDJKy75OWHsrROYAYNvy8x5A5rJ+G3fFoN1yKt9EclFtDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798164084;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=v7mn/fU+YZqgKG/O9cqYrjKPqoM/zfp4xtsXyjEDI7E=;
	b=x+L17ogW6/45NJNYpVQviuhNk0q8WlViNDKGjSAmOEzl9F1ahH0slyE0DcLk3lZpzjjE
	 rNt1Pxai71UW2lW3eHQTZ6Y5W3w5n/vdQT4nwSM/A1KiVA4gGfJ1bWsFpMu6PzvA++RHH
	 ErJXtxTGLCCaGWxd6Oc/9RPoGO16epcqKPSRsvHhvM8EGSNkH7p+DLWPsGJgCBswQt3bL
	 lj9hj3GsdvsqXTZ0ztwGYkWwURkNamlY9y5O8tL5edfZ0kTkTgIZmcmfFaf8ODH3tBJbm
	 KxGb1d84+uAjngjo8bO4jHfOmlxXsPHQZR2pn6TqxeYW1oQVJ+gTUIVAZVpfpvSuAYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JJ7xakYn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE68C606A31A
	for <stable@vger.kernel.org>; Fri, 25 Dec 2026 02:01:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JJ7xakYn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CB5E81F000DD
	for <stable@vger.kernel.org>; Fri, 25 Dec 2026 02:01:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798164083;
	bh=v7mn/fU+YZqgKG/O9cqYrjKPqoM/zfp4xtsXyjEDI7E=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=JJ7xakYncELCpacu6rTRems+vgupbeXM36THjDgCaFtu2yXCFiU5xGdhElEz4BnKR
	 cFddXAdszdTkCOD8PznDCht147NYBEyrv0m9KycBJtpkfblxUFtAu6JwkvmfeNs0zh
	 YnjzcuFADG4DBDkT1vkUiFz0tqtADXvZ5DVnFQrtf1ltxqGD1DuBQJZJoly3oc35oM
	 SEGSo0l0hpdFFPf6yyuAKPJKXkPZg2ZTZHG4ZgPqeXYomK4i5rQ4ElfR+1n2pD7Bni
	 mgLGvMbznVJxyHqDpSgXaqRy1BRC0uMIrHSF6cCmGgA7joG+H56g/hQONxKw9/WL4c
	 M2lz2rj1FU0lg==
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c559930c761so413637166b.2
        for <stable@vger.kernel.org>; Thu, 24 Dec 2026 18:01:23 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFlp8l0R3dlwBJjYT+0pJftWqiE5Wh3tueDcFeNCB8LrpWHvUf3wbxEKQbgkhnK4Hx5XvfoiNg=@vger.kernel.org
X-Gm-Message-State: AB4q+uExkv5YP+d+yo2Ct3pBWa8jLRzeGSfqIB4prg6CZUFi7jEbw+HV
	yMMT2bRz6uOKF2RdaTxTU9Mrbl0mmX458ZcdAiYXGCStTmIanwcmsFEVpkjRq4dDWKfk12KhUV2
	bBNPwYGUj+4m5/2DaYkiV7umkpxICvIc=
X-Received: by 2002:a05:6402:1d4e:b0:6bd:2fdd:4d2d with SMTP id
 4fb4d7f45d1cf-6d300d10ffdmr5786233a12.45.1798164082517; Thu, 24 Dec 2026
 18:01:22 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261221051409.1009-1-sid753855@gmail.com> <20261224044045.511-1-sid753855@gmail.com>
 <20261224044045.511-2-sid753855@gmail.com>
In-Reply-To: <20261224044045.511-2-sid753855@gmail.com>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Fri, 25 Dec 2026 11:01:08 +0900
X-Gmail-Original-Message-ID: <CAKYAXd8H6dmSTY=3rfGF+dye9ZdN8r5oABLv8KQr_G7sqLETwg@mail.gmail.com>
X-Gm-Features: Aa3M54pqiqvYdx3GpiWIl40azRRVLSS7d4D9YguzdrtzDMmnjmX7VALOKa0Sr3k
Message-ID: <CAKYAXd8H6dmSTY=3rfGF+dye9ZdN8r5oABLv8KQr_G7sqLETwg@mail.gmail.com>
Subject: Re: [PATCH v20 1/1] ksmbd: strip NFS mode ACEs from non-POSIX SDs to
 block SUID injection
To: Hyeonwoo So <sid753855@gmail.com>
Cc: senozhatsky@chromium.org, tom@talpey.com, chenxiaosong@chenxiaosong.com, 
	linux-cifs@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 24, 2026 at 1:41=E2=80=AFPM Hyeonwoo So <sid753855@gmail.com> w=
rote:
>
> smb2_create_sd_buffer() unconditionally passes posix_open=3Dtrue to
> set_info_sec(), which allows any authenticated SMB2 client to inject
> SUID/SGID/sticky bits and persist NFS mode ACEs via the SD_BUFFER
> create context, even when the POSIX extensions are not negotiated.
>
> Thread the actual posix_ctxt from smb2_open() through
> smb2_create_sd_buffer() -> set_info_sec() -> parse_sec_desc() ->
> parse_dacl() so that non-POSIX CREATE requests strip
> ACCESS_ALLOWED NFS mode ACEs instead of applying them or storing
> them in security.NTACL.
>
> When stripping removes every ACE and DACL_PROTECTED is not set,
> set_info_sec() applies only the client-supplied owner/group (if
> any) and returns -ENOENT so smb2_open() runs DACL inheritance.
> Mode changes and ACL removal are skipped to preserve inherited
> POSIX ACLs and S_ISGID.  When DACL_PROTECTED is set, the empty
> protected DACL is stored and inheritance is blocked.
>
> For originally absent DACLs (DACL_PRESENT not set), the same
> early-return path applies; owner/group SIDs are not parsed in
> this case so notify_change() is skipped.
>
> Additionally, fix smb2_open() to pass the inode UID/GID through
> the mount idmap (i_uid_into_vfsuid/i_gid_into_vfsgid) to
> smb_inherit_dacl() instead of the session UID/GID, so inherited
> CREATOR_OWNER and CREATOR_GROUP ACEs are granted to the file
> owner/group rather than the session user, correctly on idmapped
> mounts.
>
> Cc: stable@vger.kernel.org
> Fixes: cb19d0ef4513 ("ksmbd: apply POSIX mode ACEs in security updates")
> Signed-off-by: Hyeonwoo So <sid753855@gmail.com>
Applied it to #ksmbd-for-next.
Thanks!
