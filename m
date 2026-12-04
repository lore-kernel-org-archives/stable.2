Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.208.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796385208;
	b=tm39LYf9AINLwDfjX1RKAdfb9jIj2LZ+hh9LfY4g2D/M+PQ/oGBnluAaZul2L7zxl5Lu
	 oz37K202DUOl01oFdCxVjJNE/6xn++bsG05WQpb+mCJW/6cuKnm8qwd3+FmybQDDcIAyM
	 dfGFINht+dyhAijWFuWXhGCMFd6zDtGNES3+LJrKg6qaqPtH6KCUDg+GSOYOC+KqV6rQo
	 ablFbJ0BFxSwiwkCTH9ScQ4WMjkQnKrOHyD6wQrYSqS6er2z+q2HpXSQwb80y+BWrr19H
	 SllNO3IplnEj29BDT5z7qz6ABPAG+RGtuSVT0AWPbJFTHWxdUug60MhLBvDhV2DJcVA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385208;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=m7bXU+y2l0zlQolJvuSHR7EivtjWPEuEi31+NbLA720=;
	b=DtYHTaRLjPReOIVEYLh9FzIPnYBAWPMpcCwe7lObC2CCb7affdiFzDDXMM55zkZLjAk4
	 3OyJGrPKaS/fkTgXjAYMJW+oQcBZy+kdxGBFi8Su9PD/68VEl9JvXiSmjLg4gogiYbQfg
	 5DmcWHfBiOEZCw2goSfQ6lenB6VNIPT7WwUKWjubUH/ieKzQJf0D4Hzy48auYZ7s16a7E
	 AeXBA9Oi3Uh2yI8PSEpdxcqOTs5zmZu6DW/jJiEQ4E0T4iWjbKiviHgCgDDF8mFpNqc4A
	 IbFqSYnZE88hmakX1u/OvBHXQzbMKyFesZfnCO/VZ7WsMS4X6wlyHppFJ9e8nNLUMrA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q4otmE6V;
	arc=fail smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34462606A33B
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 11:53:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34462606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q4otmE6V
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6bab10842f8so1282302a12.0
        for <stable@vger.kernel.org>; Fri, 04 Dec 2026 03:53:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796385207; cv=none;
        d=google.com; s=arc-20260327;
        b=ZHLvVewON0Gj1/xUGT1CkkRs338Ku9aD3KkFADZ5iKXnAGSqJYShfWr0y8E+5Zy+nN
         yIOjg9h/zninbJ5D89Y/8lAaxESMesPhqdNzqx4bAyCG8EGdpNPURf3g+YLt90yX9vfL
         wk0eKiUVq2ysn++8kYDSBGoXncF9pKN59n6fhuFykGzzPEjSxDxHtVerKH96JREWLEpE
         GyWNOuZMnj9HiJp2T0652Xp/9e88jhgry1yVpQwi+wGeYL4yS68Mfmvqa6qbQDDG1k+7
         l0BSJ2S4pc3tbmA+LCq2Q3EuwMowQwYF3+XYeebkjB6MyORcryxtuSIjmcbPrFRVpEOq
         x/zg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=m7bXU+y2l0zlQolJvuSHR7EivtjWPEuEi31+NbLA720=;
        fh=Rju5T9+a255kjENju5H63hiFQhXlLQ5ndu4wIPIFHrs=;
        b=Sf3nIvmQe45MzaQ24oGm3COIkB0pocAj9nfvZ8znBuTTllmp2YZVeb74KRidAd52Ea
         vrbRlQkGfwCugVW3uOn312QXgNR3Tm89XO00GAkittCldopyxkzPoQo2TZdxhL2Qn7Ks
         nRAqQ5YS5NdfJelJn4wsTM+z3eudApkrcO4HnXvUHEQ0iqiVp9C6Xr6U+9+QrbiCXks7
         n0SiRfF1Pyx149rWwvRv1HvcO14ICNgTjvTznr7i9TUD9nqW6lZQfsTKfczXAQg3zjQk
         LlYc2dvQ3xa+MFq93KRwsw307M2eVXTDMAFizemyuiATf1HJdsOontAoGPJytOpZMmp5
         3VKA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796385207; x=1796990007; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=m7bXU+y2l0zlQolJvuSHR7EivtjWPEuEi31+NbLA720=;
        b=Q4otmE6VpaqXYH78uiRHs1me7gZQsFudRbog4Cw17plnD8VeWzhotkTAaTEwjQ4e34
         Bx0nGqYCNST/i3KzCiyXReO97A+CzjX0H6Sg0Mr9PWlnHq6vtuDcQL2/2nr2tc242SzT
         48n51ydR6Wc7oBKWQx+FLBV69rBWMg7OE71tWSoX9mmVwoT/dors/1wwqG6TsUn+YT69
         hkUZa7DSlU19v2KJl0GdOoY9GG2dfZXhm4b6NGDxcv8HybNXACdXM4HK5E1NMH/wJlcC
         9AQQ6yirQbTu1ixmit5C6da1GMu+AF8CSXxz5mbH4A4OzfSddj56Kr5kwHAu1ykFfwOD
         f30Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796385207; x=1796990007;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=m7bXU+y2l0zlQolJvuSHR7EivtjWPEuEi31+NbLA720=;
        b=O0pAZmAjWCLQXo0s24hPWzT/JuNjfVKStNhRd6C3XcM7UCbrnT2FWv0FeT4pnIY0Qz
         0cxhkOGGqBvZv3QyJ9ANSS2HPAJ6g03Go+wIiRDl2JvlrDSk4n++3BZvmBxmOuWlCJMP
         uAs6lojfWXq/2j+gJMy92tpB+NVQtO47GqPavkZLK+ScqzpAUnfG7DR3pC1W8iMY3Q+U
         iIwEc7xgoBkxw8U0OlDSn45XZTuxQHOrAIycSvi8x3fvs9TLxLN/tU0hgOFqN2Obczkt
         lIzzdyNwQms+dHkjxn1QAJ+d0hcTucFhB9tPUGK8/tYFayLliTk4EEjLVTcVZKDdRph2
         pZ+Q==
X-Forwarded-Encrypted: i=1; AL+hErFGvgvbi6J0lNDM2LcGOGFX8VBDUq8X1nFIpVzPxtZss1LXTdUKxRfThVYZWaGb3FUi1LibRfI=@vger.kernel.org
X-Gm-Message-State: APuU4Z8JaOF6ffAVWssbw4ADYv5pXbu23Mknodb1GoQQv6Mxgoai7bXs
	YD+2lUEKvOoj24yXtPpTJHiODyqvg+Pz+3ry20cAWeqjbW0ysFcUhGj7P3db1lxgNXuMU0M9m16
	I4TKNPHCwfo8xEGFj+hv26/EsR7otmEI=
X-Gm-Gg: AZFdTZdOJiqStLbByFDtPlR7mheLYbXFnfb1VXDcfsVucjgUmCyCeo0XHYsXGu5TEkH
	JFa0VCnjmX2D5pg3Na7J7U02sL0WGfCmhv99nd7xkZq/+/n2ovTKWcmd1ty34HySKChAL/jyxAR
	9rYKyXHzT0Z5ub18rsQ+EMhUo0vGFSDqbv15Xi/NTLiBLLrbMX6KA2l9SLNil9XjxekIxJri/Sq
	hIhSWSfaNTaXXPVHM8kXPARCF5LU+NkYxplILPtyziFMoe2s0cKXzWLWGsa9fd0RGqcuGGPEFwx
	nsxuVBJNMGHsaWDry92pqfiwi261FeNzZsfAUws18XtBFUBdtvfD9bYtHh2yT1VDEMIiV0zOVDp
	WJP19wOau+u51A2B4N/5AjTmQLNMcvAAfC3g2cvZcfuvjw9N6dR8kWI64thK069blzyfFdA==
X-Received: by 2002:a05:6402:104f:b0:6b8:968e:a07b with SMTP id
 4fb4d7f45d1cf-6bc9c68ba90mr2409457a12.10.1796385206229; Fri, 04 Dec 2026
 03:53:26 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204-b4-ovl-disconnected-revalidate-v1-1-f9bf277d1a43@gmail.com>
In-Reply-To: <20261204-b4-ovl-disconnected-revalidate-v1-1-f9bf277d1a43@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Fri, 4 Dec 2026 12:53:14 +0100
X-Gm-Features: Aa3M54qyWxjuSlKnDpWFMi8aONryy_cyYPQXGNDNGTgqOx5yRnNbhZf2jKTXwp4
Message-ID: <CAOQ4uxj=9YRXBSHnRMre8F-RE7y4DzZBRHCNGtwwwo9JwN8Vjg@mail.gmail.com>
Subject: Re: [PATCH] ovl: do not revalidate disconnected real dentries
To: imeoer@gmail.com
Cc: Miklos Szeredi <miklos@szeredi.hu>, linux-unionfs@vger.kernel.org, 
	fuse-devel@lists.linux.dev, linux-fsdevel@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 4, 2026 at 4:19=E2=80=AFAM Song Yan via B4 Relay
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
> lowerdir this fails persistently with -ESTALE: since 6.16 (commits
> 2396356a945b and 5a6baf204610) the d_obtain_alias() dentry has epoch 0

So it is since v7.1 (when both commits exist)

> while fc->epoch starts at 1, so fuse_dentry_revalidate() returns 0
> immediately; on older kernels fuse_get_dentry() invalidates the entry
> timeout and fuse_dentry_revalidate() sends FUSE_LOOKUP(file_ino, "/"),
> which fails with -ENOTDIR.  Because ovl_revalidate_real() turns 0 into
> -ESTALE without dropping the overlay dentry, subsequent accesses keep
> failing until the overlay dentry is evicted.
>
> Reproducer with a FUSE lowerdir:
>
>   mount -t overlay ovl \
>     -o lowerdir=3Dlower,upperdir=3Dupper,workdir=3Dwork,index=3Don merged

index=3Don is not needed for the repro AFAICT
decoding of origin happens regardless
(I don't think we have a way to opt-out of it)

>   echo copied >> merged/f
>   sync && echo 2 > /proc/sys/vm/drop_caches
>   stat merged/f   # ok
>   cat merged/f    # ESTALE
>
> Skip ->d_revalidate() in ovl_revalidate_real() when parent =3D=3D d.  The
> upper dentry is still revalidated as usual, and a disconnected lower
> origin (or mount root) has no parent-child name binding to revalidate.
>

Thanks for reporting this bug!

> Fixes: 5be1fa8abd7b ("Pass parent directory inode and expected name to ->=
d_revalidate()")

I think the bug predates this commit, probably:

   Fixes: a9d019573e88 ("ovl: lookup non-dir copy-up-origin by file handle"=
)

> Cc: stable@vger.kernel.org
> Signed-off-by: Song Yan <imeoer@gmail.com>
> ---
>  fs/overlayfs/super.c | 9 +++++++++
>  1 file changed, 9 insertions(+)
>
> diff --git a/fs/overlayfs/super.c b/fs/overlayfs/super.c
> index e61aab199..51150b4e8 100644
> --- a/fs/overlayfs/super.c
> +++ b/fs/overlayfs/super.c
> @@ -104,6 +104,15 @@ static int ovl_revalidate_real(struct dentry *d, uns=
igned int flags, bool weak)
>                         parent =3D dget_parent(d);
>                         dir =3D d_inode(parent);
>                 }
> +               /*
> +                * A disconnected lower origin dentry or mount root has n=
o
> +                * parent directory or real component name to revalidate.
> +                */
> +               if (parent =3D=3D d) {
> +                       if (!(flags & LOOKUP_RCU))
> +                               dput(parent);
> +                       return 1;
> +               }

simpler, before dget_parent()

        /* Like the VFS, do not revalidate a root or disconnected dentry */
        if (IS_ROOT(d))
            return 1;

Thanks,
Amir,
