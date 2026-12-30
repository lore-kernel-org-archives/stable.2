Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798657903;
	b=N8oVQo0earTyHyRg/rnfw+j65bB2/VZI+hD/xJzgPMywJx2xuDkIrVMLZPHQUfpHp27P
	 n1BwnKIypKTXiKNc8fqKYBk6jyHop2hYh6ewjaBJ82NVI5p13gk3qYqntddE35qqYQwVY
	 VRLaooIf+5v7twMraRiB3zHIGJWH0WI/mFwfPSX+ZjHGmjcNziyIHrD6O/+UqEMW1SxgD
	 X0maBP4NQU4xleqyreNgyuXlTfP2i1CaBMdJ3VeO59KOfKuCgGIRgk1D55o7I6e4fMCSE
	 BAWr27gOchMdOMzLp7+WE/JggdHB2BNuj4gxQoEOMcywFR4iyD206InBRpFgxcJzWLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798657903;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:Autocrypt:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=VGRQgsdQKdCti0INaZa3SGmbttn442ME6RVIHa/fCIU=;
	b=DWScK9q7L4CGtSL3o9hFzUgODMMpMcoWOMUgftEMOd4U7CUxd0LYc9ne9m+FUXazG+cy
	 N9OwAqt4eJO3j/QYhREKUvhx4o8fCJzDo/y70xzzZckpCjlvVcYfZMBTvmxzwq7GNMa2M
	 xB3oR17HssT8N8JPBhwF6XW6VHoPmF1a07OYKYYrIXHhFVo7svS7ii+CK42uRugF6ez2Q
	 P5RQbgUr+mevrVfFIdfQSFdq16mM+JpUfFK2sAph9fk1WbBPM+vtlQLtTEviDr0szUiaH
	 ywtAQ25O/JnK0GHTTRPnocQ8Mj3VSRqp6o5NzG+1O+2iVDaj5xYHqbtbkH2Bj61jpLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dubeyko.com;
	spf=pass smtp.mailfrom=dubeyko.com;
	dkim=pass header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="GKTE/4x+";
	arc=none smtp.remote-ip=74.125.224.45
Received: from mail-yx1-f45.google.com (mail-yx1-f45.google.com [74.125.224.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0356C606A685
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 19:11:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0356C606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=GKTE/4x+
Received: by mail-yx1-f45.google.com with SMTP id 956f58d0204a3-681ea3db2b7so6040640d50.3
        for <stable@vger.kernel.org>; Wed, 30 Dec 2026 11:11:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dubeyko-com.20260707.gappssmtp.com; s=20260707; t=1798657901; x=1799262701; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=VGRQgsdQKdCti0INaZa3SGmbttn442ME6RVIHa/fCIU=;
        b=GKTE/4x+BxkJcuYKtDiQ9opJzR3vU8F/uMdPJjiwHBkGy0K/DVv/NHIvzTdCle/F2t
         VZw66khm8BKIybwX2wx+Ly51RGD/xlgzoMKvmrzbRqS/n+FSaEDm7fu2hb8xIj4sflbJ
         4yvLdm2wmhDhPv1wKNuOPay0bDzbMtYKLzTAyW+lcA8/PM4/QqWkzUzf48w671cVM9DB
         mJcMZAIDeN1u+R3f6pjQK+9bg5MWnUY7YcfHxBpwFR6wXrym4IO2iJm258jhv+VDDL0x
         EQ/hKLAsYOp0xVtxYgWkrDNQuPRqeZercSx2bK7ysPwso/0lORp7hfq0CqyZx0Vsx2ci
         /+zw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798657901; x=1799262701;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=VGRQgsdQKdCti0INaZa3SGmbttn442ME6RVIHa/fCIU=;
        b=kiTv16Sz82KY08i/30jkmP1/S1WhrZbtOPvOWqTJSSZg7KOYYAlv6SUAlXtsfqT1Lf
         xMAjD46EbAoaDioag7DcQ7O63uPgL1ZXlgWDmpmT1GK/p7HCLx1L77ag5Rx63G+XWYHT
         Jt6nrySsl1gIsUfoOcfxFir86h5Uca8hku5tdcL/fVqK5239nvFKY8s29G19B6D+eFUK
         q5qJQQtb0sVFUN8a6xZrZBgEVO+s0vBqRaVEzhJA1ArgKWXgABGf4KJwkJGlefuRe31V
         qGpPFPTVejL/Ie1dV+VIhJUCiLGR8FDBahqtiTEOtAyOHqLjCldkOqTEFWsqyVF40kqr
         nkqQ==
X-Forwarded-Encrypted: i=1; AL+hErELm+Mjnj32Q8NFs2E+Q1nOE903uzeNQbPqWeL8Rv0XmcMePxU1RLCoPvgLmnvmCcafoNFhcAs=@vger.kernel.org
X-Gm-Message-State: AB4q+uEq4rqQqMnqWMa5x3kDII42aDVtZFyY+IRcJJdWKikWhWBQw8uF
	J6v/JHESptrSiq52nRvqpe32ReqjYw+oOkXEKvYv75H6+xi5ToK1HeJo4PpY1ErM0cc=
X-Gm-Gg: AZFdTZfj7OelvNtlO3CmPfMGnmuweeLt9u8JTw59dSVWkRZiJZD3eeAO8BLTuUcEnD4
	K93l7kVr76JhtP92W91bgxNDEdvIbaHKlvf311/M8JxTdVbG+vUoyvOFXaTM7PLMeOdnw/YfsqQ
	M6vwJfcyF8P6qnGeV5TbkK6HPDzU0C3TnDZRzpqUYX0VHIfgSi2f7pqFrq8YUoNePwd9/vqQwLx
	CV+QmJ1pzN4BEmaE100QnTrEN2Ffe7uHLZ9R5gkvikCxFnmPixEuAhV78xaVs4NsUxgG3X6fEtU
	A0+DwyZzcgxTL9TF6OKQOQIKR15tNT8ZFjWSnDWhXft5TRoWBDwfUCu5+wR52iiMwjlVbLh+9gF
	o6UI1yS7TF3Z157aOU7JsmGjglaOuqgSJfj1Pcv8BZfJr8KJNFxVx+b/rO3D0esfpO6c/y00XMU
	fo4h+GSlvVo6I5K369IG1LstRCFJFZ3dBtzhCaTXOxCQRD/qe03zflO5mN8z84DBirzZSZzOBn4
	D9RM7keK0xVwrTds1BlC3gVfCrIFmbxjr9G2CIjwDsH5ugHdI9FAdlBT0QOtcPhgrFDZKaGvshL
	GulqFTBCvu0rtQI/mQnWxeaF4ggzIjOETDq+lfI5yGlnTkI9Eq2km4pkaV0eLdl2Bue6MGJjPtt
	i9v4bG7e2yQ+12aYJFALVW+K8ZyTbfvnKWHMMJX8F91A8qFUmnq1t2XVCkdFkd8pg3c97carnlB
	USSRDvmxcLu4+Bq6FB3G64pE7EsawLjJxWpotaUg==
X-Received: by 2002:a05:690e:c85:b0:683:869a:5bc2 with SMTP id 956f58d0204a3-683869a7238mr634145d50.103.1798657900594;
        Wed, 30 Dec 2026 11:11:40 -0800 (PST)
Received: from ?IPv6:2600:1700:6476:1430:4277:a497:a903:152? ([2600:1700:6476:1430:4277:a497:a903:152])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-681d941910esm15193560d50.2.2026.12.30.11.11.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 11:11:38 -0800 (PST)
Message-ID: <735f1c87434956eab5bde1fa3ec9d75d3a0b6c66.camel@dubeyko.com>
Subject: Re: [PATCH v2] hfs: release allocated blocks when extending a file
 fails
From: Viacheslav Dubeyko <slava@dubeyko.com>
To: Davy Felipe <davyfelipe34@gmail.com>
Cc: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>, Yangtao Li
	 <frank.li@vivo.com>, linux-fsdevel@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Date: Wed, 30 Dec 2026 11:11:37 -0800
In-Reply-To: <20261230113823.200-1-davyfelipe34@gmail.com>
References: <20261230113823.200-1-davyfelipe34@gmail.com>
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

On Wed, 2026-12-30 at 08:38 -0300, Davy Felipe wrote:
> hfs_extend_file() reserves a clump in the volume bitmap before it
> knows
> where the new extent will be recorded. Two error paths return without
> releasing it, so the clump stays marked as used and belongs to no
> file,
> and each further attempt to extend the file leaks another one:
>=20
> =C2=A0- hfs_add_extent() returns -EIO when the offset does not match the
> end
> =C2=A0=C2=A0 of any extent in the record. Only -ENOSPC is handled, so bot=
h
> callers
> =C2=A0=C2=A0 fall through to "out" with the clump still allocated. This c=
an
> happen
> =C2=A0=C2=A0 on a corrupted volume, where the catalog record reports a ph=
ysical
> =C2=A0=C2=A0 size smaller than the extents.
>=20
> =C2=A0- On the insert_extent path, hfs_ext_write_extent() fails while
> writing
> =C2=A0=C2=A0 back the cached extent record.
>=20
> Nothing refers to the new clump in either case, so clear its bitmap
> bits
> before bailing out.
>=20
> Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> Suggested-by: Viacheslav Dubeyko <slava@dubeyko.com>
> Cc: stable@vger.kernel.org
> Signed-off-by: Davy Felipe <davyfelipe34@gmail.com>
> ---
> Hi Slava,
>=20
> thank you for the careful review and for testing it.
>=20
> Changes since v1:
> =C2=A0- also release the clump when hfs_add_extent() fails (Slava)
> =C2=A0- Fixes: now points to 2.6.12-rc2, since that case is older
> =C2=A0- add Cc: stable
> =C2=A0- new subject, as it is no longer only about writing the cached
> extent
> v1:
> https://lore.kernel.org/r/20261229135901.763-1-davyfelipe34@gmail.com
>=20
> Tested on UML on top of mainline (not for-next), with temporary
> module
> parameters forcing -EIO in the extent insert path or instead of
> hfs_add_extent(). Two files are extended in turn on a 20 MB HFS image
> and then removed. Free blocks, starting from 40305:
>=20
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 no error=C2=A0=C2=A0=C2=A0 insert erro=
r=C2=A0=C2=A0=C2=A0 add_extent error
> =C2=A0 without patch=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 40305=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 40001=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 39985
> =C2=A0 v1=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 40305=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 40001=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 39985
> =C2=A0 v2=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 40305=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 40297=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 40305
>=20
> The "insert error" column does not exercise the v1 hunk, as it gives
> the
> same result with and without it. What leaks there is the second case:
> after a failed truncate, hfs_add_extent() returns -EIO by itself (74
> times in a run with only v1 applied), so it can also be reached
> without
> a corrupted image. The v1 hunk was covered by the test reported with
> v1
> (39969 without it, 40297 with it) and by yours. The 8 blocks still
> missing with v2 come from the hfs_file_truncate() problem, which this
> patch does not address.

I see the hfs_file_truncate() leak too. If every write of the extent
record fails, the files can't grow beyond the extents in the catalog
record, so hfs_extend_file() fails before it allocates anything. But
removing the files then leaks 512 blocks, with and without your patch,
and fsck.hfs reports orphaned blocks. So, it will be good to fix it
in the next patch.

>=20
> I will look at hfsplus_file_extend() in a separate patch.

Sounds great!

As far as I can see, we have pretty the same logic for HFS+ case. Could
you check that we need the same fix for HFS+ case?

>=20
> Thanks,
> Davy
>=20
> =C2=A0fs/hfs/extent.c | 6 +++++-
> =C2=A01 file changed, 5 insertions(+), 1 deletion(-)
>=20
> diff --git a/fs/hfs/extent.c b/fs/hfs/extent.c
> index 03f8e974fda9..feb216eba744 100644
> --- a/fs/hfs/extent.c
> +++ b/fs/hfs/extent.c
> @@ -453,6 +453,8 @@ int hfs_extend_file(struct inode *inode)
> =C2=A0		} else if (res =3D=3D -ENOSPC)
> =C2=A0			goto insert_extent;
> =C2=A0	}
> +	if (res)
> +		hfs_clear_vbm_bits(sb, start, len);
> =C2=A0out:
> =C2=A0	mutex_unlock(&HFS_I(inode)->extents_lock);
> =C2=A0	if (!res) {
> @@ -468,8 +470,10 @@ int hfs_extend_file(struct inode *inode)
> =C2=A0insert_extent:
> =C2=A0	hfs_dbg("insert new extent\n");
> =C2=A0	res =3D hfs_ext_write_extent(inode);
> -	if (res)
> +	if (res) {
> +		hfs_clear_vbm_bits(sb, start, len);
> =C2=A0		goto out;
> +	}
> =C2=A0
> =C2=A0	memset(HFS_I(inode)->cached_extents, 0,
> sizeof(hfs_extent_rec));
> =C2=A0	HFS_I(inode)->cached_extents[0].block =3D cpu_to_be16(start);
>=20
> base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7


Looks good.

I tested v2 in a KASAN/lockdep VM on top of 2c73838e66db (hfs.git
for-next), with the same test as for v1. The error is forced 5 times,
then both files are deleted. Free blocks, starting from 40305:

                       no error   ext_write error   add_extent error
  without the patch    40305      40285             40285
  v2                   40305      40305             40305

fsck.hfs says that the volume is OK in all v2 cases.

xfstests -g quick on HFS gives the same picture as with v1. So, I don't
see any new failures. KASAN and lockdep reported nothing.

Reviewed-by: Viacheslav Dubeyko <slava@dubeyko.com>
Tested-by: Viacheslav Dubeyko <slava@dubeyko.com>

Thanks,
Slava.
