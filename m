Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798073950;
	b=UPxrdpr06/LHXl9AJaKv363WwQ8JaLHs6D3O8R4NW825eT8muFz/HJKFOUDeZoT/d16Y
	 Rilr+esOEsAnXNRV9fTfN2dkGhQgopfsX3C97pwh2MuuWvEhDBsOUYH+x/NJkkGud3UHw
	 RmVbwVx6Y+m1Y+11zLDiYQT3lGBsxk+9TsZ6P0inzPTe4RHsEbOoKHuN3yZaFuyqvT+uE
	 ofp0qmNRvzDCjh1S6ZwHNRmwlc4g/eJFF0F2iYePON16MBgeC4qgRxxjmaS2e4+/Qbfgf
	 6yd38a4zzS3ijFrrcRFULcVi0t/HV1caJBYGF3iz6Seb5k+bo3NhIvxzYN7rO16/Wog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798073950;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=p9OfXAqk3U/cMdBjmbb2pG11I4jdeCEPQB0QNp4uK/Y=;
	b=0nXKt+Agf5fyA8frZ0qyjgqWsvQ4qOxRdsllpKtFY15+qFKBQjRZqq1I9i8JEbR+aMCV
	 hpwxGsPp/Gho7NdmGnaAg9T9woSzUpPaEoviJm0cZjYVgYj/g/Hy542PuXgWHRTzeQxBY
	 7c1HlmbqeMPTlVyHAEssaDvKXSIFGEdPBZBFH/giNs6R8e09R0C71mikagawk9bEnxt2s
	 Pf0gWH8/CiiQHRf8+vE1Z8QRQJsDOZ69Qkik2O1m1x87zE3KAryyHrrjp5kPJ/gwhVw41
	 dDN8Wke+thOaiXO8iV1aU1tiu9pOWzl0a6vVSC00ZcfBcupbW/HrVHsC2rB9ZQ1a1HA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="QfV/An1c";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2F9A606A339
	for <stable@vger.kernel.org>; Thu, 24 Dec 2026 00:59:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QfV/An1c
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6AC551F000DC
	for <stable@vger.kernel.org>; Thu, 24 Dec 2026 00:59:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798073950;
	bh=p9OfXAqk3U/cMdBjmbb2pG11I4jdeCEPQB0QNp4uK/Y=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=QfV/An1cy4MsZ02VZbTA9H92iWGZPKp3XeRGmSjd+zl2JmJLs6oHJHUHkVtOE75OY
	 qPTNhdnqvheQof3KgAhYN7f2x9SBxx7QgvLILBtyIkDD7H6/GxsdrdtnbLQs/AfIr6
	 VUjALOaMUbGXrdgaiZaaHk57sTz1MlqAFDaFZ6jTUjGynnikITboU96yZPxJ3hW5yj
	 cYdvBnGgFt6V8jAFXbYS2SclVnDeuED1HOkK+0oqQ6fEG7dXig1jd8hD9pAj61FAYG
	 qX9imvyO7aQGOhatUy8ZKOndc1AlPXazV341Ia4LpR/rFggzqxxMw3bnTksRSImTN6
	 ISG4hYwpteBgw==
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c566b9e2899so385130266b.0
        for <stable@vger.kernel.org>; Wed, 23 Dec 2026 16:59:10 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEC2ZeGMpobNx8TNwjYcHEeGlhOoc8JR8VqX6VyG8kutNnUgDV1z0JIIvikDdkiPtjEnAAFJcs=@vger.kernel.org
X-Gm-Message-State: AB4q+uG7+KH831j701cJcnX+pQ/Pi1gwJLqiiOPOYXBRQdvHY8dgcvBy
	Xg5/3SgfrgxYsSOrcEwlOsqex31ruz5u7sRDsNv7W0mtlXMyCF0BpkkTcwmLKYak2TTqZB0DDvp
	3TADSdJn2XXrHXrWnf4Q+jEhlV6FXmpg=
X-Received: by 2002:a17:907:a089:b0:c59:9709:f357 with SMTP id
 a640c23a62f3a-c59ea5ff7c6mr503862466b.3.1798073949112; Wed, 23 Dec 2026
 16:59:09 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261221051409.1009-1-sid753855@gmail.com> <20261222145309.519-2-sid753855@gmail.com>
 <20261223155659.519-1-sid753855@gmail.com>
In-Reply-To: <20261223155659.519-1-sid753855@gmail.com>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Thu, 24 Dec 2026 09:58:56 +0900
X-Gmail-Original-Message-ID: <CAKYAXd8G21k669vwvV5o=co9u=p8XE3g6sYvrpEZ+xMq00qgvg@mail.gmail.com>
X-Gm-Features: Aa3M54oLkNB4sWFa1rewlXE2_RWrQEhhNFerWcuvAU79ufjcVhKZXicAnhjcxJ0
Message-ID: <CAKYAXd8G21k669vwvV5o=co9u=p8XE3g6sYvrpEZ+xMq00qgvg@mail.gmail.com>
Subject: Re: [PATCH v11 1/1] ksmbd: strip NFS mode ACEs from non-POSIX SDs to
 block SUID injection
To: Hyeonwoo So <sid753855@gmail.com>
Cc: senozhatsky@chromium.org, tom@talpey.com, chenxiaosong@chenxiaosong.com, 
	linux-cifs@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 24, 2026 at 12:57=E2=80=AFAM Hyeonwoo So <sid753855@gmail.com> =
wrote:
>
> Regarding the remaining Sashiko [Medium] on v11:
>
> > When stripping removes every ACE, does set_info_sec() still wipe
> > the inherited POSIX ACLs and skip DACL inheritance?
>
> This is correct: when all ACEs are NFS mode ACEs, parse_dacl()
> marks the DACL absent, and set_info_sec() calls
> ksmbd_vfs_remove_acl_xattrs() before checking store_sd.  The
> inherited POSIX ACLs are removed and smb2_open() does not call
> smb_inherit_dacl() because smb2_create_sd_buffer() returns 0.
>
> I chose not to fix this in v11 for two reasons:
>
> 1. This scenario requires a client that crafts an SD_BUFFER
>    containing only NFS mode ACEs with no Windows ACEs -- this is
>    not a legitimate client operation; only an attacker would do
>    this.  The unpatched behaviour in this case applies SUID bits,
>    which is strictly worse than losing inherited ACLs.
>
> 2. Fixing it properly (returning -ENOENT before removing ACLs)
>    conflicts with preserving the owner/group that Namjae requested
>    in the v8 review.  Returning -ENOENT from parse_dacl() causes
>    parse_sec_desc() to abort, discarding the owner and group SIDs.
>
> If you would like this addressed, one approach is to skip
> ksmbd_vfs_remove_acl_xattrs() when type_check && dacl =3D=3D
> KSMBD_ACL_ABSENT, but that changes the pre-existing behaviour
> for the SET_INFO path as well.  I would prefer to handle this as
> a separate follow-up patch if needed.
Please fix this in this series, not in a follow-up.
Thanks.
