Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797604353;
	b=sSZssN/52TwAjSDMp/wWmofrrKpBnbrKMeEAUKLy3GkPYuUAkWp1Ow4/spznQcFQKzy1
	 LkI/pnyyYzZIC4a4v1pTy6AAeDxf06buYe/xcAakj2DwmN1nMAn7eq5Dh+VY1VCj7zqIE
	 Eh8MdN4G7Apx//yY9TB20L/6kOIRFAecw8CoY7hHSw2t/GeDtM0KOe08rFnqF3prXsFXq
	 ZMktEkL3AG1iZ581OGKRLt1A/m/WX5gGw8q6jY/alAQkHRHNQCSp5N1U2l6dec9rWGQhx
	 4pDshIyTUdyCpaSwsxGDl4Ciw4rsS9IWsbXWAQl5PEqGj0RweoakVuSFDEg+Dj6B1FA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797604353;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=sfOcZFVLZ3St8NHty6+rPmsrmrRWzV96qru7GmVf6XQ=;
	b=BLlU/fHuZuD27NQhTSfDvEKnKvdVafp1NVuZ2gWBjTu+/erbl2o6EG0autcDyQAueD58
	 rx/KbAE81zZsDI5DvdIiGWY8I+KKrCKQD3jcdX75pzCUvAjNaIAWNvglbJV/1x0Rj3VNY
	 nqTdfqSLrBqRWP2wwyK7reuC+ZWFbyyGNmTpywuudqldQmPFcWJdLYLPG3P+KOlj+a3Qd
	 ydhhX30cdtQ9GmoX0hVUrqmpCuNCyKmiEm3dXtgpAoFG9DSHX7FUyhf0MjGivs1cXDX0g
	 7VlXMu7fSnizin7VgEsLX2MyBEt3Vdjic+pdKqoB+o9xjtRbWMNyIKWs6/SLGOp4W0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=amutable.com;
	spf=pass smtp.mailfrom=amutable.com;
	dkim=pass header.d=amutable-com.20260707.gappssmtp.com header.i=@amutable-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=HXRBEyP3;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C613606A32F
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 14:32:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C613606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=amutable.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amutable.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amutable-com.20260707.gappssmtp.com header.i=@amutable-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=HXRBEyP3
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4ec69f21c42so1288041f8f.2
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 06:32:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amutable-com.20260707.gappssmtp.com; s=20260707; t=1797604352; x=1798209152; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=sfOcZFVLZ3St8NHty6+rPmsrmrRWzV96qru7GmVf6XQ=;
        b=HXRBEyP3oShO+i0HIcmV9C8Tt4U2Wp4BjOYLWBrgK5+mvZCN4gMjRL8hgNrSR137WL
         t6lkmxkwfLxX182BqFgAYFdJ4+OFtn4aUCHqNHaDOy3fKW0QCyX+zK2R0J4FH+XuM/FP
         P0P9ueHjwnnjvPVVtXy+dYomqJvCW1LYoB4imvaa0lmvZu+4N53vMaL3m1+2AcN5aOCw
         Ecd+NzE+AYdvzU4eLJqKaRkdL4w+HLi6ahvKMsUTETqYYTumP1aZa8MpCOxz6jYErm7l
         CFT+XBbonMd+OgBtDZFzQjotw9JQ15vUTDe/wPEL34V3k7h3L2AepeEc6JI737X3BycF
         h9OA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797604352; x=1798209152;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sfOcZFVLZ3St8NHty6+rPmsrmrRWzV96qru7GmVf6XQ=;
        b=wT1NP4oD6MfHGaagzJ5v7sKRkrxjEoLdqT9DLq0ceu87WwD9JxxSjyA5aREGz2Q1jv
         QWgRh/HEMy11TXT5SOmLjVTiOzpsgXeCsU9dWZ8/vyM/cGNdSsBcyMQMpUjX0SWb0M1C
         N++ZHGhgAK4NbNdDjCulBigesiGAEhl1Fu1HENUKHc4NOyj3iqpF38ivzL3cBiOcayFq
         7XRtBwH27VEGihRAZ1hdPGJfLoNh1PGJQgjGq8rn/Rh0aN05rfLMjk8Gd9ZSsO9OMMrv
         tK+oFrsrrWOXTqQO4mmPIow7HnG3/3CjFDUnOOiSxa0M/RWcaELSAIMhQcbnWC5fWNtx
         duZQ==
X-Forwarded-Encrypted: i=1; AL+hErH+6qQI17ZxVEf1FCI4AJ3TJ7DIaHwOJ8VXEeYrDIC2GHUIF5SX/hXelYUsM2BJ/e1RrV+o61c=@vger.kernel.org
X-Gm-Message-State: AB4q+uGc7464q5GzNKLa4URUpAxVTA8TixOBb/KT/6lyFZLAlSDODT5X
	+nLOHXzJmq4BK1AeFJN04Apw3rYts70hZ8/6csqVtYgDUDGFMSTpPK6qrZmtfRoaw1odkO8SwP8
	/Fcm3988y
X-Gm-Gg: AZFdTZdwHyuPubTz3pbQBIAJ0TXAL8oTL5cwZp2MaWnPaC2M+OuAJ4mHgVnnym4IGYo
	ErUlte6fE9XmpnjDw1JlOQjCJCnLSU9nxnQXgm3AEUpsAQX4APWDK1uL6eJmYIeC+b6jy69bYrV
	Ecf2815oW1wGXsdirj3iw26IMjtVjU+CbaMEKRVYUgCUoQo35oSsxqgU6ojh1wwtviSaV4f9NkW
	tqHWJShjhUtDC9yzLR+akILyW+GpIivoT/wwwxIpimNb3HB/EqJttozbNAd2XylZmVkPdIEheav
	C9ZmGWSjWSeiZt5wOwrn3QPXlwymV2PVskogvQ7LxVXX04oeWk55Umuj+GZ66TdbD7LtZUTdHOK
	U8dISZ88YMX0+mxzngtZNmG9boQvwAHeLfV9s81C9beaHaTHgQx9oU1MXHfB7mm2MyYAIp9Rr4z
	4R5nQEE9trpO9rwwcAeNOPXELyZES7JPxE64xHPGln5rg64iadU5fvj55pVWezJDmtOp7hnYrxr
	AyPQw0bhBHLLx4iaTAkPV1bkYTk3jwwP1fAPj0+vmHbIVi4cksiOhFJcyjUh37dehh18akg4/rg
	npuCzzLh22R1M9XJMgC6u5s6mi6A7oOZpklFdu4I/EFiobBg7FBk7BCvZgyt7jwKf8uw4/iW8dl
	3sn3INySFLSK9qpqPzvnxkf3uQeRM2Q==
X-Received: by 2002:a5d:5c81:0:b0:4ec:e142:bbb3 with SMTP id ffacd0b85a97d-4ece142bc5emr5990100f8f.4.1797604350573;
        Fri, 18 Dec 2026 06:32:30 -0800 (PST)
Received: from [10.0.0.233] (tmo-074-49.customers.d1-online.com. [80.187.74.49])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e616sm21465285f8f.14.2026.12.18.06.32.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 06:32:30 -0800 (PST)
Message-ID: <94d1fa3b92a60cdb317efd610935d81845ff3bd4.camel@amutable.com>
Subject: Re: [PATCH] ovl: check ownership before changing system.* xattrs
From: Alexander Mikhalitsyn <alex@amutable.com>
To: Amir Goldstein <amir73il@gmail.com>, Miklos Szeredi <miklos@szeredi.hu>
Cc: Christian Brauner <brauner@kernel.org>, linux-unionfs@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, Chris Mason <mason@kernel.org>, 
	stable@vger.kernel.org
Date: Fri, 18 Dec 2026 15:32:28 +0100
In-Reply-To: <20261218112032.4010454-1-amir73il@gmail.com>
References: <20261218112032.4010454-1-amir73il@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-0+deb13u1 
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Fri, 2026-12-18 at 12:20 +0100, Amir Goldstein wrote:
> From: Chris Mason <mason@kernel.org>
>=20
> A missing permission check for system.* xattrs can let a task copy up
> files that it doesn't own, and change xattrs that the upper fs
> reserves
> for the owner.
>=20
> overlayfs works on the layers with the mounter's creds, so it has to
> check the caller on the overlay inode first. But xattr_permission()
> leaves system.* names to the filesystem, and only the POSIX ACLs get
> a
> check, in ovl_set_acl(). ovl_other_xattr_set() passes the rest on:
>=20

Hi Amir,

> =C2=A0=C2=A0=C2=A0 vfs_setxattr()
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 xattr_permission()=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0 0 for system.*
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 ovl_other_xattr_set()
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 ovl_xattr_set()
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 ovl_copy_up()=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 as the mounter
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 ovl_do_setxattr()=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0 as the mounter
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 f2fs_x=
attr_advise_set()
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0 inode_owner_or_capable()=C2=A0=C2=A0=C2=A0 tests the mounter
>=20
> The copy up stays even if the upper fs doesn't support the name.

nit: Isn't this something we want to fix too? For example, by doing
probing via vfs_getxattr() before going with ovl_copy_up().

We already have "if (!value && !upperdentry) {" case in ovl_xattr_set()
to fail early with ENODATA (I guess for this :-)), right? We can catch
EOPNOTSUPP the same way to avoid useless copy up, no?

>=20
> The fix used here is to require the owner or CAP_FOWNER on the
> overlay
> inode first, as ovl_set_acl() does.
>=20
> Other tasks can no longer set or remove these xattrs on a fuse or
> NTFS
> upper fs. Where their calls failed with EOPNOTSUPP, ENODATA or
> EOVERFLOW, they now fail with EPERM.
>=20
> Fixes: 1175b6b8d963 ("ovl: do operations on underlying file system in
> mounter's context")
> Cc: stable@vger.kernel.org
> Signed-off-by: Chris Mason <mason@kernel.org>
> Signed-off-by: Amir Goldstein <amir73il@gmail.com>
> ---
> =C2=A0fs/overlayfs/xattrs.c | 8 ++++++++
> =C2=A01 file changed, 8 insertions(+)
>=20
> diff --git a/fs/overlayfs/xattrs.c b/fs/overlayfs/xattrs.c
> index acc54f6138ef5..8f3d3f51fbeeb 100644
> --- a/fs/overlayfs/xattrs.c
> +++ b/fs/overlayfs/xattrs.c
> @@ -222,6 +222,14 @@ static int ovl_other_xattr_set(const struct
> xattr_handler *handler,
> =C2=A0			=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 const char *name, const voi=
d *value,
> =C2=A0			=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 size_t size, int flags)
> =C2=A0{
> +	/*
> +	 * The VFS leaves system.* to the filesystem, and the real
> filesystem
> +	 * only gets to check the mounter's creds.
> +	 */
> +	if (strncmp(name, XATTR_SYSTEM_PREFIX,
> XATTR_SYSTEM_PREFIX_LEN) =3D=3D 0 &&
> +	=C2=A0=C2=A0=C2=A0 !inode_owner_or_capable(idmap, inode))
> +		return -EPERM;

just in case: For XATTR_SECURITY_PREFIX we just want to rely on
security_inode_setxattr(), right?

Despite these 2 questions this LGTM. Please feel free to add:

Reviewed-by: Alexander Mikhalitsyn <alex@amutable.com>

Kind regards,
Alex

> +
> =C2=A0	return ovl_xattr_set(dentry, inode, name, value, size,
> flags);
> =C2=A0}
> =C2=A0
