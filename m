Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796474439;
	b=lSk1couhsTRPZWQhajL2YstImYoKtuxsIf9mTo/bi/yA7hKgsArLG19SIpdK+7N3srVl
	 JQVdKXUOuI7vAdx/5+n3RzoA7bKt30tJngi8KZEatrDXejfbQV6bEQ8uIUDyiIYHZ8b7z
	 nWj6l2n4DfpxpNIF5cINRVd53FfvT5YdXirULQfyMB0zpbWGlMtfXE9ZJphWZPWOJjHwD
	 kJTZPOQ7RK/ieKoXbudq0JBLHteimcPzO0TEjKhKly+T986OpLnNEXcVx09M50M+APMfV
	 usL5KTTx79KF4vfu86LAwlRgabG9lZ8cQVQVPm9mD7tBJBWpjvSVSTOfwhGdeW6jmJQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796474439;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=joS3rJbKVW2P5s9oHHjLGcfNA6l/EPnktilSO2BY1ag=;
	b=0AosJt1NQ2Dier/6WoecgT315/QO42b+eaOTJsRA/zHn7ffCe1ojPOVQdiKHm+AdAsmA
	 VL3D2hgWbPZq5AlVt/gNghrw9B2psZlg8ADgL+9+m+skmglynf1JaPZ3D0zqsGLuQd24p
	 +rsVmMHnp27HNaF27pW7AXPiYnIDWJ/vzxdF2UbXvhankLH4hEYkzMdaXI34xBcK6ZMDY
	 lovuINTw/q/ICJiA/6UhMlKEx9/lHeYb9hIkPdBgnlgUPtKzL7Iq8Q2EFKIg1Y9utldGJ
	 4ayrhBaM24hrbsAvgFBDqDt5gW79LDwMaJDZuoTA6//fOcv7P0A6xi/7Yl8KjURqsZg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lxeW52Qb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3F94606A330
	for <stable@vger.kernel.org>; Sat,  5 Dec 2026 12:40:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3F94606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lxeW52Qb
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6ba1e22ff4dso2229426a12.2
        for <stable@vger.kernel.org>; Sat, 05 Dec 2026 04:40:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796474437; cv=none;
        d=google.com; s=arc-20260327;
        b=a+cdoG9Pl6512b66Nf23KHDDEcOrWktsfF++S71ksAh458ENYZbJoMZhkkLno8ttio
         YRGsUkfwNU/x7K101X0ZiuXtGSml1eXPhqQoFXvLJMf1KTp4TfbHF9eMvQtFEsYU3x18
         PAki9mNqlKrOAOiKdnL30Xa5NKG8LJRNvz13PIJQTkzSi49XtPVGuC8B/E2z03FXybpk
         AiPeKyJosD0AFTVrMvFe1lLZMs7YSa3+Bbsd4OPMQhA3eRgZy8+X9EhsHsWcscj2udNM
         xvyhEEWMTmoXUUIrILKJriTdkxo29YNHBqFJZ2dfqwpynltDKSz2EnopyY1gwAkSNYS4
         rwzQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=joS3rJbKVW2P5s9oHHjLGcfNA6l/EPnktilSO2BY1ag=;
        fh=dAQop75cNHKtHuuGA1z6BfGePh2n7kXQMzzEZCS+f98=;
        b=rjqjXgVZ9XNgcjfv5rs5z3TsgmvXYJ04ofDlAINZD3UHu4rAm7Ggf+bZW0w4flanA7
         3gNBLr1inZrWvFhluJwZ36PYu2g71XVk3dfdDWhvrDW2G0SRmWS9yEYNwA/dJnrcVkhO
         iDqJquOPXvqg2tkoChIpex4ZUobfYNQIzpJ6xStnuN9UKglJqjXmMtYqDjrYIYvUPZDY
         xmhLNO+NHLWhpSZTMfxFvO072cVxT55neZFrAUMQgWCWFYGw6OjWlSab/FtiVer2iGjM
         n2F+HiHOFAqECBEbOt2+YAaWTJZfoVRHPJ5XjvCfkT+RrQxOd0JassK9hpFkXNcS5afj
         y1JQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796474437; x=1797079237; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=joS3rJbKVW2P5s9oHHjLGcfNA6l/EPnktilSO2BY1ag=;
        b=lxeW52QbudEBZCxWn20AWR5vdPqOOqrniL0Sk2AVBp5haBexToWblpQrl5cVL617Fo
         GjpxeV5LHKCijkSnGMTCnYa2GwEPqdBsdp4zSM8Dir41myKlVwkJzWtWDU+fTWtl9X5s
         cnGPJZ79R1JV9dv94DFh2gO9cSkLCeYGjWO31L9I5RfI/yE9N0TYgBbmihQYkJOA4Avi
         CD/u8Y6gzIuRPopKJr5KzhxBFeeTZY3H0AkSafUbN8tcnYAKu1SnXz71pjesiTzpFebp
         FLvu4ezcrroSGy+5rE8+m3U6R1F9J+0iSV4WGXgshl+0bU7ek0hvFSvjqXMQvSHwVHWY
         1EDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796474437; x=1797079237;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=joS3rJbKVW2P5s9oHHjLGcfNA6l/EPnktilSO2BY1ag=;
        b=heOYOfayqml2lnHmB2sJhcwnQdE06aVJIkZXoqhiRK/fue1B6o0pD0CZIiTK55pucu
         87i1NbAKjgd/vStKEJrjnuq8Brbdu/JFglgYi5++AYOH2Qds38CNR7wZR3nTg97cT+Q1
         SwRLux5tkZ3juSXR/feO/L6YwDr5VFtdaGAjGvEIiWEcSXr5Ep7GZLLJpW3X4Y8Qy5yo
         Y1VkJvXMx2vhou7o4vdylbAYXnN+EHZrET4q3hKLd0MHkvX4QaJFUwNMRDdHG2EElIeq
         XnYxqnNP9cIWULS2DSB2uWHXNpK5wJsvcZi52B4hYxpm2xvZc5xM7RNKK32wMGNTkjZS
         OVzQ==
X-Forwarded-Encrypted: i=1; AL+hErE0IDam3zsmnThnfltQu+Nw3KO7E46nendKKWZKQTob7IOgIj/BoKsFF/ScaAq3sXXo80oFBkk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFiqa4T9QDjFeogiSvDjP42L1a6oLgX+OU6S1oONxwnLagKbo5a
	MjGgd8L8m1Sf6SjaK2+PT2YpsNMfp3C5+Ql4/rWU8rR1Pthls4EzhJblLIdLTpOPxhwuS/H2yFu
	ZaescHlv/jreNoix4FyXYz1OpTzkXZYk=
X-Gm-Gg: AZFdTZdJT1w8twa1WXVbEn4RxI6WW+XuWs0CPmecqafeMTVuKfPfytOFu4Kikpw1tbm
	8nyT0f2fqu2PHejrE9FEdHzOTqyxg5D2uEXTmg1mofqqV6QfqdtGjzxK9dJzcyMbp7ums9NbPK1
	vZldoly3TXTUaxvsXJ17LUvHPlMII/MwSu5vooTFJVxzMLW00QaOXsVfXC6Mc5NmKPszjInuvQJ
	xhhtcgc6qOKn4Z0hCHPoKZOiuRZxV4sEPL36xT6ukGjSJg2OsBqserGOSYaBqD0DMfTINuhHn0a
	qpE7qQyuVGo5fPcB3IOqD+pCfQbTu6zWUzRVstv7MKGiTiBpTFKezHh3Px3xFDv3k76JuBAb39f
	61j0WcYGBY6TM7PXTilh7CGNW/VE7gEDqY2SRLnS716Tw2oTEEuJn7QR6TOIgNW9iFL43uw==
X-Received: by 2002:a05:6402:c746:b0:6bc:2470:e2f3 with SMTP id
 4fb4d7f45d1cf-6bcc1c0cdebmr2992368a12.31.1796474436771; Sat, 05 Dec 2026
 04:40:36 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205-b4-ovl-disconnected-revalidate-v2-1-29c6dbd484c6@gmail.com>
In-Reply-To: <20261205-b4-ovl-disconnected-revalidate-v2-1-29c6dbd484c6@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sat, 5 Dec 2026 13:40:24 +0100
X-Gm-Features: Aa3M54pVNq_02UNnD7x1kXoytcRVPb7eD7gpRdoDvdsWwnKpYt_gXjG0L4xVTAA
Message-ID: <CAOQ4uxgKFzFpNTCJFCfXmCa+TEw6_HNkDtM05LeX06HzSfG9kQ@mail.gmail.com>
Subject: Re: [PATCH v2] ovl: do not revalidate disconnected real dentries
To: imeoer@gmail.com, Christian Brauner <brauner@kernel.org>
Cc: Miklos Szeredi <miklos@szeredi.hu>, linux-unionfs@vger.kernel.org, 
	fuse-devel@lists.linux.dev, linux-fsdevel@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 5, 2026 at 12:14=E2=80=AFAM Song Yan via B4 Relay
<devnull+imeoer.gmail.com@kernel.org> wrote:
>
> From: Song Yan <imeoer@gmail.com>
>
> When looking up a copied-up non-directory file with a lower origin
> after dcache eviction (e.g. drop_caches=3D2), ovl_lookup() decodes
> trusted.overlay.origin via exportfs_decode_fh() -> d_obtain_alias() and
> stores the resulting disconnected dentry (d_parent =3D=3D d, d_name =3D=
=3D "/")
> in oe->lowerstack[0].dentry.
>
> On the next cached lookup, ovl_revalidate_real() invokes
> d->d_op->d_revalidate(dir, &n.name, d, flags) on that disconnected
> dentry, passing d's own non-directory inode as dir and "/" as name.
> VFS never calls ->d_revalidate() on IS_ROOT() dentries, and on a FUSE
> lowerdir this fails persistently with -ESTALE: since v7.1 (commits
> 2396356a945b and 5a6baf204610) the d_obtain_alias() dentry has epoch 0
> while fc->epoch starts at 1, so fuse_dentry_revalidate() returns 0
> immediately; on older kernels fuse_get_dentry() invalidates the entry
> timeout and fuse_dentry_revalidate() sends FUSE_LOOKUP(file_ino, "/"),
> which fails with -ENOTDIR.  Because ovl_revalidate_real() turns 0 into
> -ESTALE without dropping the overlay dentry, subsequent accesses keep
> failing until the overlay dentry is evicted.
>
> Reproducer with a FUSE lowerdir (index=3Don ensures origin decoding is
> enabled for FUSE's null s_uuid even when redirect_dir/xino are off):
>
>   mount -t overlay ovl \
>     -o lowerdir=3Dlower,upperdir=3Dupper,workdir=3Dwork,index=3Don merged
>   echo copied >> merged/f
>   sync && echo 2 > /proc/sys/vm/drop_caches
>   stat merged/f   # ok
>   cat merged/f    # ESTALE
>
> Check IS_ROOT(d) before fetching the parent in ovl_revalidate_real()
> and return 1, matching VFS behavior.  The upper dentry is still
> revalidated as usual, and a root or disconnected lower origin dentry
> has no parent-child name binding to revalidate.
>
> Fixes: a9d019573e88 ("ovl: lookup non-dir copy-up-origin by file handle")
> Cc: stable@vger.kernel.org
> Signed-off-by: Song Yan <imeoer@gmail.com>

Reviewed-by: Amir Goldstein <amir73il@gmail.com>

Christian,

Would you mind picking this one through vfs.fixes?

Thanks,
Amir.

> ---
> Changes in v2:
> - Check IS_ROOT(d) before fetching the parent in ovl_revalidate_real()
>   as suggested by Amir Goldstein.
> - Update Fixes tag to a9d019573e88 ("ovl: lookup non-dir copy-up-origin
>   by file handle").
> - Update the FUSE epoch regression version from 6.16 to v7.1.
> - Keep index=3Don in the reproducer (FUSE leaves sb->s_uuid null, so
>   ovl_lower_uuid_ok() disables origin decoding when
>   ovl_allow_offline_changes() is true).
> - Link to v1: https://patch.msgid.link/20261204-b4-ovl-disconnected-reval=
idate-v1-1-f9bf277d1a43@gmail.com
> ---
>  fs/overlayfs/super.c | 4 ++++
>  1 file changed, 4 insertions(+)
>
> diff --git a/fs/overlayfs/super.c b/fs/overlayfs/super.c
> index e61aab199..94e1d00ce 100644
> --- a/fs/overlayfs/super.c
> +++ b/fs/overlayfs/super.c
> @@ -95,6 +95,10 @@ static int ovl_revalidate_real(struct dentry *d, unsig=
ned int flags, bool weak)
>                 struct inode *dir;
>                 struct name_snapshot n;
>
> +               /* Like the VFS, do not revalidate a root or disconnected=
 dentry */
> +               if (IS_ROOT(d))
> +                       return 1;
> +
>                 if (flags & LOOKUP_RCU) {
>                         parent =3D READ_ONCE(d->d_parent);
>                         dir =3D d_inode_rcu(parent);
>
> ---
> base-commit: 007722b8211f7b34fdf21b1e6a9c32497633ea29
> change-id: 20261204-b4-ovl-disconnected-revalidate-58343ebb61ce
>
> Best regards,
> --
> Song Yan <imeoer@gmail.com>
>
>
