Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797632648;
	b=t3i2MXB8ZiUOwuFvbwodiaiR7ywtYJuIIIdlQpFqFtDVAR1yaJ+tUxiSJ0ndV+AR7EPr
	 3hja80vsBJsFQlNolH9He71x2frVMNwCsiTeWUr/VKdaCmcmEYzXvJ1bQVxz1yZ2deXq5
	 oP1xGqK6U6LRGEqgLn1oHdwxr/bbvun24/0e8L6tT6jeWeglvAO8uuDn+eGLcKoXmhN7B
	 Iu+GoUCINij8rkPd+SGB+LIERhoqeR7uFxpN0UbuJt0SVVYmHPyINgBzVYlBZC0xBPJ3T
	 lpyixrWFLNw7MA8TX8Gl8fxzfDM73xaoTsDjh80Nb4hOf+0j0WiPsxIgGMBTaZV5F2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797632648;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:Autocrypt:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=nF6CH7cuu6mMCoGWB2mhNt64wpZ80x1DRhIwu/ynKeM=;
	b=BwLNYiMHEGLAe2ed8+yOb4dYKdZDR4nFlhLBI5orjfIok28GATwCDp7VE66r42R+y9Ux
	 ZBu4eGssGaANI4BOH/hiex6+IFQ4TRCkqvMY5W3uFzW/d0I/BA2GGfLBN2l0QBlsFRtNk
	 4yr9ndUT14NwWgTa1rcqKP7QNsaEfAIffkFpRWJy5aPEkOgZK9l/W0wkz+2Yg/sHaWScH
	 zs3NZQ5qAKy/ohXO9Yizlu/+MluuAQ9MkaWWA6C8Xd6NlzHpUzX8JKOSJVZSvf72GnGPn
	 C5YreELtlARd+doL7GE8TEFCuIb/idsOAi6JRazSkgG1f+50AFTbyz9BvIGPOCzxzdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dubeyko.com;
	spf=pass smtp.mailfrom=dubeyko.com;
	dkim=pass header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=HoxSpmhq;
	arc=none smtp.remote-ip=209.85.128.179
Received: from mail-yw1-f179.google.com (mail-yw1-f179.google.com [209.85.128.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FA88606A331
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 22:24:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FA88606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=HoxSpmhq
Received: by mail-yw1-f179.google.com with SMTP id 00721157ae682-8b7bf894fecso11050207b3.0
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 14:24:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dubeyko-com.20260707.gappssmtp.com; s=20260707; t=1797632647; x=1798237447; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=nF6CH7cuu6mMCoGWB2mhNt64wpZ80x1DRhIwu/ynKeM=;
        b=HoxSpmhqi16pll/cTD3w7cDNelkJfwDIGXaqxCvSW+db71YKs02t5xJ2DPinXiZ7jM
         V6AXHXli8a4P6kQ2+oiiZUAwQBbUOKk6q9EUH0DI7O7XjKOTZAWO+NS/lf/jFsvRw/kx
         lgppEeCyif/ZQEEALxR+Ji5bZDNLVAzmkYGM/yOyZhbq+WmC2CRx8Ur24sM8IbzMwtCu
         u7h0WKGmEhHQUpJmQ1e/naiThPxbFYqkK9Crf2gQ9DpsD+vcLUs8ZtG7cUT2Rb7hDu1d
         TP4LL72g7Po234q71K1KYWRNQ3rnpT7TrHVPFlYCgPohsdL8ci+65zeIlVdJ9msBtyAE
         SXpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797632647; x=1798237447;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=nF6CH7cuu6mMCoGWB2mhNt64wpZ80x1DRhIwu/ynKeM=;
        b=MjdFeuESzgwbw6cwoGeGXFIzlRlFcdsvAi4dknRcSnRQdIkLh5HdNF+eleDGLxQnot
         IBG4j8y1IN78L6VpRBMRhYLnCfSp7iLrm1E7rSxxlAXY/OR7r23UjTTBNjtSAnQ0o8w8
         j6XkdXOh42euG44edFRMossMGWUYXxCkLx281gkaQtMtXmKfNeqSPfe4LJ+TgUed7MEj
         cnnqnEWtpA2o5JltR8d7reKcD7rvPcDZ62xfOBXgRdsn5qm9VlZMLlkoKG8qVZWn5zSt
         33D247YFinGRJHUJPQjgfVRehKEW2RBkPS9lHiaeI7Syswz8tOHDlkTJt0hd89zksYLo
         UDxA==
X-Forwarded-Encrypted: i=1; AL+hErH2DLEuxi5J+YZm1LXPGi+1alXAvWAJhdegaPyIeTj4K/k7bfrH7X9krbodQnXd7JB7Wcsafpk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGjib9KR955GvUDSWdzMLxN39QeZfdy4rbFhTvXwXxIG8aF1NpE
	qyJ+Wk8k39ccuxZAEXM80N2fNLkYYKOAUg3/JK+2URmtod5ApKCHz3izP3mnOGvLDZ4=
X-Gm-Gg: AZFdTZfT2gc8MBQdxXbehNl+kEewD312Obiqn9g8NPCqT9h9cexLXyfAi+7DbIFKxIE
	jcMj/+2ZsRK5Pl20LmvMaYKY3/vO37IQhxSK50hPwqPzZo+5/bbdjhi87pYbC/S4/3YbBllAnHT
	c0UWjrFQjMd+6uOhelK8VIHPsEy/RRIH1nsgfxahjL5ysw3OzkAsvsrR1C/JG0xczxVP9zK6uvE
	I+3Yec2kiW+S0H7AivJe+k7QSmNrINpWTZ+ANZ8t95gVzliMLcpsi68TqztdjTzrMS179seG62E
	56z/9NOsHrOUfxsGTiM9HRDl/+516UxxsWI9EYq3YDNGoQNNJCZknwtU8+Ou3f2ZUY4t4wGL8RG
	PjdxE5vxx+VALRWrAxEH6o90hAvSLwjl/br6xa71ncYGcAhHnBm9sDrMET3pCF8LEDm4Xg5+aTM
	TMgXI9B0WgvYeMoaDJeE8QqpAn0sMu+iSwo775E1ZFD0yEWjw3+dU20UeNUeBOjTVm0Y1gWTkuW
	X8wjK126CKw4Qby5rBZOnsyxaPV74T4cL1DewYUfKWgGB07gf/m/n3PjdH0FyE/l42F/vHcDf2Y
	lcDCQh+98wHaz2Z/F8vZ1MFNyY5WEptPPrCZrSsHNixQpr6cXAHuR0gs0015+Inpn7lEzxCZxwS
	n0GbqPQs9w2yZO7JfsnyidCjzpOY43tl9l9l5rUMfGbzlQYQHuMqP+fobdHSSENHLCsnqvzNYmH
	CmDW3yotxm5KDG/1yuI51l6RScWvq2llExIqo=
X-Received: by 2002:a05:690c:60c6:b0:8b4:cc06:286b with SMTP id 00721157ae682-8b8dcddeae6mr5171997b3.21.1797632647114;
        Fri, 18 Dec 2026 14:24:07 -0800 (PST)
Received: from ?IPv6:2600:1700:6476:1430:4b80:f3c:6853:59f? ([2600:1700:6476:1430:4b80:f3c:6853:59f])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8e2d3fdcesm786287b3.4.2026.12.18.14.24.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 14:24:06 -0800 (PST)
Message-ID: <e19d8f34582cb5f411867ede94c69d117f9a1093.camel@dubeyko.com>
Subject: Re: [PATCH 2/6] nilfs2: fix 32-bit truncation of directory page
 offset
From: Viacheslav Dubeyko <slava@dubeyko.com>
To: Nikolai Dokutovich <ndokutovich@gmail.com>, Jan Kara <jack@suse.cz>, 
 Ryusuke Konishi <konishi.ryusuke@gmail.com>, Christian Brauner
 <brauner@kernel.org>, Al Viro	 <viro@zeniv.linux.org.uk>, Matthew Wilcox
 <willy@infradead.org>
Cc: linux-nilfs@vger.kernel.org, linux-ext4@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org, 	stable@vger.kernel.org
Date: Fri, 18 Dec 2026 14:24:04 -0800
In-Reply-To: <20261218180946.77-3-ndokutovich@gmail.com>
References: <20261218180946.77-1-ndokutovich@gmail.com>
	 <20261218180946.77-3-ndokutovich@gmail.com>
Autocrypt: addr=slava@dubeyko.com; prefer-encrypt=mutual;
 keydata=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
 NFdvziOa4FgUBC4X71upsZIoZJeii2V/Jtc3B4g==
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-9 
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Fri, 2026-12-18 at 21:09 +0300, Nikolai Dokutovich wrote:
> nilfs_last_byte() computes the valid byte count in a directory page
> as:
>=20
> =C2=A0=C2=A0=C2=A0 u64 last_byte =3D inode->i_size;
>=20
> =C2=A0=C2=A0=C2=A0 last_byte -=3D page_nr << PAGE_SHIFT;
>=20
> On 32-bit kernels the shift is evaluated in 32-bit unsigned long and
> truncates modulo 4 GiB before subtracting from 64-bit last_byte.=C2=A0
> This
> becomes reachable for directories of 4 GiB or larger when dir_pages()
> is
> fixed; fix the helper first so bisection never exposes the
> truncation.
>=20
> Cast page_nr to u64 before shifting.
>=20
> nilfs_check_folio() also formats (folio->index << PAGE_SHIFT) + offs
> in
> its error messages, which wraps for pages at or above 4 GiB on 32-bit
> kernels.=C2=A0 Print folio_pos(folio) + offs instead.
>=20
> Fixes: 985ebec4ab0a ("nilfs2: fix potential out-of-bounds memory
> access in nilfs_find_entry()")
> Cc: stable@vger.kernel.org
> Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
> ---
> =C2=A0fs/nilfs2/dir.c | 10 +++++-----
> =C2=A01 file changed, 5 insertions(+), 5 deletions(-)
>=20
> diff --git a/fs/nilfs2/dir.c b/fs/nilfs2/dir.c
> index 7686ca9228fc..ccbea092be23 100644
> --- a/fs/nilfs2/dir.c
> +++ b/fs/nilfs2/dir.c
> @@ -73,7 +73,7 @@ static unsigned int nilfs_last_byte(struct inode
> *inode, unsigned long page_nr)
> =C2=A0{
> =C2=A0	u64 last_byte =3D inode->i_size;
> =C2=A0
> -	last_byte -=3D page_nr << PAGE_SHIFT;
> +	last_byte -=3D (u64)page_nr << PAGE_SHIFT;

This looks good to me.

> =C2=A0	if (last_byte > PAGE_SIZE)
> =C2=A0		last_byte =3D PAGE_SIZE;
> =C2=A0	return last_byte;
> @@ -169,15 +169,15 @@ static bool nilfs_check_folio(struct folio
> *folio, char *kaddr)
> =C2=A0	error =3D "disallowed inode number";
> =C2=A0bad_entry:
> =C2=A0	nilfs_error(sb,
> -		=C2=A0=C2=A0=C2=A0 "bad entry in directory #%llu: %s - offset=3D%lu,
> inode=3D%llu, rec_len=3D%zd, name_len=3D%d",
> -		=C2=A0=C2=A0=C2=A0 dir->i_ino, error, (folio->index << PAGE_SHIFT)
> + offs,
> +		=C2=A0=C2=A0=C2=A0 "bad entry in directory #%llu: %s - offset=3D%llu,
> inode=3D%llu, rec_len=3D%zd, name_len=3D%d",
> +		=C2=A0=C2=A0=C2=A0 dir->i_ino, error, folio_pos(folio) + offs,
> =C2=A0		=C2=A0=C2=A0=C2=A0 le64_to_cpu(p->inode), rec_len, p->name_len);

folio_pos() returns loff_t, which is a signed long long. Could you use
%lld for it? The value is never negative and W=3D1 doesn't warn, but
%lld matches the type.

> =C2=A0	goto fail;
> =C2=A0Eend:
> =C2=A0	p =3D (struct nilfs_dir_entry *)(kaddr + offs);
> =C2=A0	nilfs_error(sb,
> -		=C2=A0=C2=A0=C2=A0 "entry in directory #%llu spans the page
> boundary offset=3D%lu, inode=3D%llu",
> -		=C2=A0=C2=A0=C2=A0 dir->i_ino, (folio->index << PAGE_SHIFT) + offs,
> +		=C2=A0=C2=A0=C2=A0 "entry in directory #%llu spans the page
> boundary offset=3D%llu, inode=3D%llu",
> +		=C2=A0=C2=A0=C2=A0 dir->i_ino, folio_pos(folio) + offs,
> =C2=A0		=C2=A0=C2=A0=C2=A0 le64_to_cpu(p->inode));

Ditto.

Thanks,
Slava.

>=20
> =C2=A0fail:
> =C2=A0	return false;
