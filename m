Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795904782;
	b=OjwUTgPaD9oZsW9g8qUZ9gZN/JkTNsQG3eHoLSMcC0GOVzsrqr2buP6flzrCd/UjPo7U
	 PD/hJEDFuo48xvTbNZysg3P40ZABcG8iQsRjBzRhxn4+H229GW1zbMM+4WvB+cAGO7nAh
	 Li919MfeYAZKKfjkQsvaxLB2J5HBaz0rveqFQAbyNjNcs4gSscyxwXUZzHOXihvY9RWiT
	 hwzvywk+Bmm/uzeti+GMBZiCK21awQNBvWCfBzI3xecmJuImXCO7niGOPtctOwV1+lgSi
	 sUCq7h8ZBgAphJzl++cQ44HrMfW+98ZlbVlJkGoGmJx2pWopsSfKLk5nw0YIaQTBODQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795904782;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=O6FbT7Nime5bVbnH7IhGl8EigJl0Oc8RyHcErtd4jp0=;
	b=Sg36mtEMhxLiO8pNgzOr0iHbvFzPvQ8HjiYfKrLpg3DwH2NVZwjQpo3k24jPPgvR/uC/
	 aVONoOOC5AxrXOqYbXDDBub+vvkEaRQhc0NGIa3BKffTUNKS/7+k1N/SJmNuMnvEVr/Bf
	 tbykCHCxL5KM6kC04knsLa93shv/RncV+Ww4W00Dc1sS+xI+IYy6QXxIkUfvDUr5wqAMC
	 QVLffzxQPiHCZgBRKZDKiaaWLkm9lPA0MMyjiwGeeeEaJp52fX+dPXWOf2G3iOMB2O6wU
	 rM9l5BBo2zbFYYYG19S2ndlxNwaV/qbvQTpyTrlpkwLudfRBEC4GjZFgJ8PNVJBC/yg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a60ZmWIt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 890AF606A31C
	for <stable@vger.kernel.org>; Sat, 28 Nov 2026 22:26:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 890AF606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a60ZmWIt
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6bb06dc1fd5so7409910a12.1
        for <stable@vger.kernel.org>; Sat, 28 Nov 2026 14:26:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795904781; cv=none;
        d=google.com; s=arc-20260327;
        b=WjYhhxY+sVLmmGJ1ec6+vKZzQ4NdB52+fOU9jSy8xeF0oOSFNFmfj3DN6L9q9wvUc/
         E9bo80gEqSHCCp7JPNc0Vbxxww16tZ38pqT4+ydlxMB/KbmpKXiOg3rJQg7CRPLYtKg8
         1h4jVwUsUfmEMAUVGdsdRO1vF2Wf3q3ryCmPZg+0HrllBfHwqdb5WY6UhGj+VZEWyowU
         N7gSvTRj+md+Zz5YFdvCIQV7J6R7C5NXVzbVJO8erhqcjt3hok8/JzirmpqFigM1EY+6
         ZWA+kpkSzxtaOeXCGAvRodYCo4ud7DAVXucJ6mI/bTI0SlKqVjx7xG2rZQ9NOrNNM9aU
         KOpQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=O6FbT7Nime5bVbnH7IhGl8EigJl0Oc8RyHcErtd4jp0=;
        fh=pYqbr7apA0cKMOxhGq3jsEeA+W+mM6+sL4BGSIFYMa8=;
        b=s/qQQrr9D4T6spcRJ+/p+37RdrIJpuvhc3RQGGwJ4EBHg87ewswwLbdW4kgNR3sR2h
         EIkE6QWCeyQvks5dk+SqxWXseirLtQ+/GO0jf7MvorN6N/FZSB8WGKF6r1tJf3GSDAL2
         jHVJgoAwlW+78XG5bfCmvoh/5njjtPpUe56hnmCGZQgxWhenQWtf07bHntJcM73afmlA
         VSM4dETaFQJ6PjDqj1bl26O6b6xZHiBXICrH4cmmSuunes4XjGU+8R88y6vBVNwzMjRK
         +TVzwXgaum7iJX7cOOGiHtJztGTem8rIDNcL45iylU2QRwhamljPspCnM6S1CAhWjCyB
         DlOQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795904781; x=1796509581; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=O6FbT7Nime5bVbnH7IhGl8EigJl0Oc8RyHcErtd4jp0=;
        b=a60ZmWItglzAjOj5sDAPmvlsgOIOn9wNIf/MgXLB0jmPqiSby+J2HISkr6Er7hlIjg
         AwAU7Rv4AbSL2+z3P4wFTz8nmoPF/JS3yRE0IAXNYvwzn0bQ09LLDI5a+uQgu7GHP48I
         aIB6ommF3fCmaLXPj/bpf/r0zXB1/fI1Q1XQaUVfcTZTbWrNwm2/O23gCztuw4NYik+g
         +FcVczO+K1s4de/Xr1B3ASQ74ciqKbn0Q+23AF/v/EafH9XE1OwA7ju0+P2UVUyLIelr
         Cg8qCfGjLCgWivuMGjkFN0YnrWFhHPrmWPlh/+j0BA4hrTKZJe1yq0xAVjub4RNhW1r3
         Bppw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795904781; x=1796509581;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=O6FbT7Nime5bVbnH7IhGl8EigJl0Oc8RyHcErtd4jp0=;
        b=qcyOssZ1oEOQSb+APqHaBEJOy3jm9xDQmZsHgWnXIeyM7jKZkYlhh4lRWSyWOlT67g
         Wlj6tGJo4kWz1aGCXOqDOzQDEnDTJNi7a+XCF0ROsRAhsnzUcXKnbaR7wZ3lXuiBPq9C
         EKQLb19+tEkKtOopREckGEShZ2IQBTxeIvk9T/29IRokF7LU3aEvisCedIYiO3t8qTFf
         7oPMpdCw1uWXwNJ0wHnqWBb0muR25sUsEP9V0/6/xsHfGp0aMSIS4Jh1J2E0thsBXwDe
         ya4bA8dOHO6xIdJWA4PjD8V5J68IzfKG7wVE0Ea1iy277y68kn6c4BN5wJ1ymUvNtuHc
         R1Tw==
X-Gm-Message-State: APuU4Z8yP+C8iNMxSj9daQvVnjCrKRP6BIVP2NKpvxrOYSg3Oa8ZNB1O
	VkGLj6bI2L9p2iHSpBB1qbrBQyP4DlhapO6Nkfdu9fHWynPNTMLbNcMiT/+50JtfPOAe4pvP/BE
	vceBqTXDKhD7UjTL7psnOCs3aorpPDOPrCoy6piY=
X-Gm-Gg: AZFdTZf+B+gJcrH1z0zuzDpBIW+nPCAM56qYI7O/noVwfFrnMy0habw+ENRbVThnRGR
	IA2Wi22uiQy/euVfgyRa5xVeZO4AYvNTlsuD/cGOkR7L8Oe2u0STuqRbpPColPPBWGnYbXaTDb/
	5zLUIXxNZM1AZAMWt6dD+THZ4KJRsOtudK7B5XcmkC9PW0JTG2ChcI/6DDetYIto0bPPkRcSdIj
	iSmc+q3mIOKX2BU/VCLuKSzbf9lTQrPTrEEJL5kC+n14nr3igVY7Wwjn/K+4gyRK7hTIVmarPrG
	ITeZHc5XjKxiNs73l8xdulfXQgX9XCpvLu4wcJMMlT2rG/OA95r5l9Ph6PM/mOVRwRWHXDdo+jR
	g+sG69rf7/ydk/OeYd7LsLcmjJn/Sl8nppGxnmtS211MVyXeI9nHNVaOgI5is9jLUg4SAOA==
X-Received: by 2002:a05:6402:90d:b0:6ba:6f74:981f with SMTP id
 4fb4d7f45d1cf-6ba6f749c2cmr17326260a12.15.1795904780652; Sat, 28 Nov 2026
 14:26:20 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125143849.205329330@linuxfoundation.org> <20261125143856.607580328@linuxfoundation.org>
 <0f55c0e8-f7b1-4707-ad8e-654b176f34ad@oracle.com>
In-Reply-To: <0f55c0e8-f7b1-4707-ad8e-654b176f34ad@oracle.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sat, 28 Nov 2026 23:26:08 +0100
X-Gm-Features: Aa3M54pomBX6sT0UndE5hF3qGu43BclCCfe4DLd6xx39DCFbCQlkTAqBaXCZpmg
Message-ID: <CAOQ4uxhOsNBBKOwqWis7ykvC=ARZ7x-D6RVuCaa97CBWzpW9+w@mail.gmail.com>
Subject: Re: [PATCH 6.12 320/816] ovl: allow idmapping overlay mounts
To: Harshit Mogalapalli <harshit.m.mogalapalli@oracle.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Sasha Levin <sashal@kernel.org>
Cc: stable@vger.kernel.org, patches@lists.linux.dev, 
	"Christian Brauner (Amutable)" <brauner@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Nov 28, 2026 at 6:30=E2=80=AFPM Harshit Mogalapalli
<harshit.m.mogalapalli@oracle.com> wrote:
>
> Hi Greg/Sasha,
>
> On 25/11/26 8:01 pm, Greg Kroah-Hartman wrote:
> > 6.12-stable review patch.  If anyone has any objections, please let me =
know.
> >
> > ------------------
> >
> > From: Christian Brauner <brauner@kernel.org>
> >
> > [ Upstream commit adedb6a00a1e4c77b1de9ea1f63b5008ad0c21f5 ]
> >
> > Now that every overlay inode operation honors the overlay mount idmap,
> > allow the merged overlay mount itself to be idmapped by setting
> > FS_ALLOW_IDMAP on ovl_fs_type.  mount_setattr(MOUNT_ATTR_IDMAP) can
> > then apply an idmapping to an overlay mount, exposing the merged tree
> > under a different ownership view.
> >
> > The composition is clean because overlayfs already normalizes every
> > underlying id through the relevant layer idmap when it copies
> > attributes into the overlay inode (ovl_copyattr()); the overlay inode's
> > i_{u,g}id are thus "overlay-final" ids.  The overlay mount idmap
> > composes on top of that pivot: it is applied to (getattr) and removed
> > from (setattr, create) those ids at the overlay-inode boundary -
> > permission, getattr, setattr, ACL owner checks and inode_init_owner() -
> > while the underlying layers keep being accessed with the mounter's
> > credentials through their own, possibly idmapped, mounts.  The mount
> > idmap therefore only changes how the caller sees the overlay inode and
> > never widens the mounter's access to the layers.
> >
> > This is deliberately the final code patch of the series: only once
> > every operation honors the mount idmap is it safe to make overlay
> > mounts idmappable.
> >
> > Link: https://patch.msgid.link/20260615-work-idmapped-overlayfs-v1-6-73=
81632aa402@kernel.org
> > Reviewed-by: Amir Goldstein <amir73il@gmail.com>
> > Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
> > Stable-dep-of: cb6c084182d4 ("ovl: release the upperdir/workdir in-use =
locks before the umount sync")
> > Signed-off-by: Sasha Levin <sashal@kernel.org>
> > ---
> >   fs/overlayfs/super.c | 2 +-
> >   1 file changed, 1 insertion(+), 1 deletion(-)
> >
> > diff --git a/fs/overlayfs/super.c b/fs/overlayfs/super.c
> > index b0cf671b4200d..6a9db5b742598 100644
> > --- a/fs/overlayfs/super.c
> > +++ b/fs/overlayfs/super.c
> > @@ -1491,7 +1491,7 @@ struct file_system_type ovl_fs_type =3D {
> >       .name                   =3D "overlay",
> >       .init_fs_context        =3D ovl_init_fs_context,
> >       .parameters             =3D ovl_parameter_spec,
> > -     .fs_flags               =3D FS_USERNS_MOUNT,
> > +     .fs_flags               =3D FS_USERNS_MOUNT | FS_ALLOW_IDMAP,
> >       .kill_sb                =3D kill_anon_super,
>
> I ran an AI-assisted backport review, and the finding looks correct to me=
.
>
> In 6.12.120-rc2, this backport commit adds FS_ALLOW_IDMAP while
> OverlayFS inode operations still ignore the overlay mount's mapping.
>
>
> In fs/overlayfs/inode.c, ovl_permission() retains:
>
>      err =3D generic_permission(&nop_mnt_idmap, inode, mask);
>
> Upstream adedb6a00a1e uses the caller mount mapping:
>
>      err =3D generic_permission(idmap, inode, mask);
>
> Previously the VFS rejected idmapped OverlayFS mounts. They now pass the
> gate but can grant owner permissions to the raw rather than mapped
> owner. The mounter's underlying-layer check does not replace this caller
> check.
>
> Please drop this standalone enablement from 6.12.y. Taking this
> prerequisite commit to 6.12.y 21b9aa3b8025 ("ovl: handle idmapped mounts
> in ovl_permission()") is insufficient; So lets drop this maybe ?
>

Oh wow! Thank you Harshit.

Greg, Sasha,

Please adjust your bots/prompts to never pull something like this again.

Backport an fs_flags change commit as Stable-dep
This is seriously wrong and needs to be black listed.

Not to mention that the so-called dependency is a trivial context diff
that today's bot can easily deal with.

Thanks,
Amir.
