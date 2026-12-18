Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797620237;
	b=0mYAHOjJkQLwuxDlnB+mShasVurVj3xNagen9VFS77eFQhB6lQN44Aoa3jDRh7YC622Q
	 zVSn4mGWm5gfPe10MZmLsjpcBiBuV9i1r4fZVCyi3wWk9IA7RNmATLruoTnA+HUcJQBv0
	 x/RgnFeGhnOgaGRQh1JEJKgApNyGnGCd3dlU2H9pZ77NnpnwCWw0+w4bjbHi4wjLUTAuj
	 jgY4gFNYKJpyE/iaQ0OuikHopbDTLxwKzEwi8gPFLkUu1t66SjibSeEUCD9sDr5MhBtOm
	 SyDEKwPfpaGuocxzMQwjonkUgPaJyiechT7Far8RCJf4eUac3GBo7Jw+RKZjnB/rozg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797620237;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=eNWCrrdF78Iby4XxCzDleuCxEKW3WL1ukRjCBarUZLY=;
	b=eKSC5JM/N1fgfxQtLcSMXr4Zo1CSzHbSXp2EFRjn0OQI5wnb40qaO4CjSu2V4kpYaIQL
	 uCTcpS1YwpFhQ8Ml9tKVTaODPi+BPCmWOgzOixCm8AD3S9eAZozNke1guNwvzyGpbDga8
	 xfheWpAVFl1zQtB15zltXqBzJkS+IRkAT8OGKI5wv7bU7JUkoEXk0MMZ0YoOxoKPGHbGZ
	 imHIHg/DTqSavtwpnPjofIl5GmUT8wNGb02df3K0wVjD6w5Jqg7m83Q+cuzPhJmFWNn6F
	 0OISpAI06m2CbwpY1494AZcQWDjCC1vef5VVDveR0iTPpp1VNQCtiHuRtTXRxwue1Kw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RUH4ACsh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 555F8606A689
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 18:57:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 555F8606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RUH4ACsh
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6b8b20b2538so2637313a12.3
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 10:57:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797620235; cv=none;
        d=google.com; s=arc-20260327;
        b=ADBFcMPEkcfb5QgRhQylNOwHH/2VnnNt8kshEMSPBdoYHaiZbJ62auoKEuNo9ntA8U
         SJNp/9X5mx6h93+fEPlWWYY+qJ8W8czuikuK2FdyDckfxFyfADBylFEz+HBR30Q+JjAR
         q1uoty/UIBcy4t37ZjWBTxTFuEsUXqBKoAFEveWEdPtT/YO6/NC2oVnBv8bAuADAjywZ
         39BZyHllvUhrb0UarK69R6eO2hF9d8nB2Hc3syiUCVN8vYz3mX2KUyPfcBQv7Nl/KNY4
         RpfdksXNg6BcKaqtj04pW9Aoi++OzKxGhqeI5rQXlGgA+6fLv5gFejoNjYHcRLmsjdAA
         IQeg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=eNWCrrdF78Iby4XxCzDleuCxEKW3WL1ukRjCBarUZLY=;
        fh=z034mAE/NGoKT9MJoIWTzFFxaU0HHbqc4Vg3610BT7k=;
        b=KxtwVh2qVG/CXEuHMZ7S7UDnM5n/TKqMW5kImFrCkdsZPx/G64SIb7ZZBot59aN702
         ZAg6R+HjPdSdgBFaLaVJ4j4cbBxXBrdNDUaOuxhdiqvtdPX6U9ZGL+o9+aHuHO97MfKA
         1ZfX7nrms/ONAiWeIhJz4Z2Sv4WA2cuY+5OVKNTYwW+Uqx7PCfGydtQmR8RXA9rgO8r5
         ++TEuy/4WLIN6A8lBScX07qzG6CdcY/mWC87bKnPsxucRV6vExsMuJA5U4/hxRg7eoNS
         /WJfc27UOstfnI6kyGmRHlqCjyHfgRHb4RE/FkFRrHX1jqfFlYNX6ciJLRtfgfajnDZ0
         RWrg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797620235; x=1798225035; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=eNWCrrdF78Iby4XxCzDleuCxEKW3WL1ukRjCBarUZLY=;
        b=RUH4ACshLsJ06N1Br/qiDBnuCCOATOcERYmc6FBwtnX47IlE1MC//vDNLRq3bKN+Ue
         SdzY4WkJK2bN7sr6WGkMiYJh2MHOhTT3HOrCBiGb9Hvdl2NKro+NHhJP/L0DoIPvC3Wf
         WiKluqJQbBnaQWfajPXZVQTG9riqIn8KcMJQZF/UJia8lSmhzwYXXlyVfnCwYltP+b1e
         lH44C1JxY4PVh20CuoMQ91XmTEPWPu7frjFQ5YJvhRa5My0ExwHxROA3Zmw9J8ge28n/
         +VyOovknYWTCsMs6mf+GmpjrThMx4LUqPyFkMX6M8J6mbdg9VUGcyPV9CzK7xA/4CroH
         bIrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797620235; x=1798225035;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eNWCrrdF78Iby4XxCzDleuCxEKW3WL1ukRjCBarUZLY=;
        b=jlbxr9furJ91QgtDAtXeSQH+HvyJVYnbbQZ/HECj+lAb6JEpA/qwhOlG79TZtPyz+5
         j/D/WWuKu6IfHVc/btlCVfdMtblGXxlmZ3/od87pJaBmsfgxYxdw/9aDJNrjaaoGenh4
         AxrHjemJJ6a+dMU8PRQEfKDWo4owtElpK/J0ZJh2srXYY60qb4FcxOY2FVNq9JAN7NmO
         zvtG5p0EncX+F9KECcV7E7Xh6dvlVMx3Vi0lIwuaBA8d2pJUxSoG6/SE7jRvSGxFW7bw
         bb4SEujFwC0zMt1R5UDVEOVpkd5dbKxKpJj16+3xpKcV4JDKd8L15EO63Tw2kS5PD53c
         VRbw==
X-Forwarded-Encrypted: i=1; AL+hErGbymd1JEYo8RdUij+Bx2OMh+PmvZfUarb0Dknk7AvqlioN4vHEn3RdUnrZ3+MdqdS2Xzkvz9A=@vger.kernel.org
X-Gm-Message-State: AB4q+uF2dgM83a5lPDOB6JOPNgzLJgI5tKQ2O6LhOGdmhQWv0BcIh8dd
	yREgDVbIRKMcRVtNQX0qQrGf6UBwvY0ny0ssLBPSj3PgFlsOa8waGyTkp8pT/t3A71I2nUYXfdX
	3pq4c7T4KeAj/hW/cd3OUGYQ+6qzr0W+Q++eSTUZw8A==
X-Gm-Gg: AZFdTZdxmtb+wo6uuEcqXXG4aFdRbPvn+e9wWWp/68Uq6nvIPEY8Bpe5jJsU6x3gcRV
	wNxDGyxcydDqSVPb8Ut5m9MlkSmySt+yWx91OLWJbRGGMl3edghVHGirEmGYDRFpGbyWZ84eduX
	EzKSKlEXzGTlXDYJonUAg6D+7MTpiR8i6HxctHQ/0JdBLAC941X8o3G8WRjITG84/eubvKV2bQk
	/sP0Fqm6CImths4qaBp9UAh2ZyToUGQU7SHxXpAzYVW4hwwkz3tIk+l10J/NBvHSIpuYq3jx9n6
	aXySBMDSEAEWV4VH4Zjv5X26adnjGg7FF5rr/nVHcAbTqgJscPNNjoZDmwwTRfPlrcOLJZIjacY
	4wkJjlllq0ioLGfrHTcaJNQKnHPL6Gk4cxoeY4xUUhfAoK49a3MlGidNZo1nMc1TXzGk3N/Bjd4
	5S7MHCuUlbfeJ6cyw=
X-Received: by 2002:a05:6402:a2cb:20b0:6ca:3d42:f063 with SMTP id
 4fb4d7f45d1cf-6cb350a21cbmr3414057a12.24.1797620234496; Fri, 18 Dec 2026
 10:57:14 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218112032.4010454-1-amir73il@gmail.com> <94d1fa3b92a60cdb317efd610935d81845ff3bd4.camel@amutable.com>
In-Reply-To: <94d1fa3b92a60cdb317efd610935d81845ff3bd4.camel@amutable.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Fri, 18 Dec 2026 19:57:03 +0100
X-Gm-Features: Aa3M54pPiia88Ut2wnGK7QV3UNlB1aQD5zxatPFibY1ViGrOeeHuoxb4UM7_dJs
Message-ID: <CAOQ4uxgvR8BFUC26pJrRoH2YV6PmYfzZZ4CkCFCx=+QrJABEEQ@mail.gmail.com>
Subject: Re: [PATCH] ovl: check ownership before changing system.* xattrs
To: Alexander Mikhalitsyn <alex@amutable.com>
Cc: Miklos Szeredi <miklos@szeredi.hu>, Christian Brauner <brauner@kernel.org>, linux-unionfs@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, Chris Mason <mason@kernel.org>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 3:32=E2=80=AFPM Alexander Mikhalitsyn <alex@amutabl=
e.com> wrote:
>
> On Fri, 2026-12-18 at 12:20 +0100, Amir Goldstein wrote:
> > From: Chris Mason <mason@kernel.org>
> >
> > A missing permission check for system.* xattrs can let a task copy up
> > files that it doesn't own, and change xattrs that the upper fs
> > reserves
> > for the owner.
> >
> > overlayfs works on the layers with the mounter's creds, so it has to
> > check the caller on the overlay inode first. But xattr_permission()
> > leaves system.* names to the filesystem, and only the POSIX ACLs get
> > a
> > check, in ovl_set_acl(). ovl_other_xattr_set() passes the rest on:
> >
>
> Hi Amir,
>
> >     vfs_setxattr()
> >       xattr_permission()                  0 for system.*
> >       ovl_other_xattr_set()
> >         ovl_xattr_set()
> >           ovl_copy_up()                   as the mounter
> >           ovl_do_setxattr()               as the mounter
> >             f2fs_xattr_advise_set()
> >               inode_owner_or_capable()    tests the mounter
> >
> > The copy up stays even if the upper fs doesn't support the name.
>
> nit: Isn't this something we want to fix too? For example, by doing
> probing via vfs_getxattr() before going with ovl_copy_up().
>
> We already have "if (!value && !upperdentry) {" case in ovl_xattr_set()
> to fail early with ENODATA (I guess for this :-)), right? We can catch
> EOPNOTSUPP the same way to avoid useless copy up, no?
>

The ENODATA check is for removexattr of an xattr that does not exist
in lower, so there is nothing to remove. Whether the upper fs supports
a name cannot be answered by lower and there is no upper inode to ask
before copy up. This is also not specific to system.* - setting user.*
on an upper fs that does not support it also copies up first.
After this fix only the owner can get to this copy up and the owner can
copy up the file anyway, so it is not a concern IMO. Not stable material
in any case.

> >
> > The fix used here is to require the owner or CAP_FOWNER on the
> > overlay
> > inode first, as ovl_set_acl() does.
> >
> > Other tasks can no longer set or remove these xattrs on a fuse or
> > NTFS
> > upper fs. Where their calls failed with EOPNOTSUPP, ENODATA or
> > EOVERFLOW, they now fail with EPERM.
> >
> > Fixes: 1175b6b8d963 ("ovl: do operations on underlying file system in
> > mounter's context")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Chris Mason <mason@kernel.org>
> > Signed-off-by: Amir Goldstein <amir73il@gmail.com>
> > ---
> >  fs/overlayfs/xattrs.c | 8 ++++++++
> >  1 file changed, 8 insertions(+)
> >
> > diff --git a/fs/overlayfs/xattrs.c b/fs/overlayfs/xattrs.c
> > index acc54f6138ef5..8f3d3f51fbeeb 100644
> > --- a/fs/overlayfs/xattrs.c
> > +++ b/fs/overlayfs/xattrs.c
> > @@ -222,6 +222,14 @@ static int ovl_other_xattr_set(const struct
> > xattr_handler *handler,
> >                              const char *name, const void *value,
> >                              size_t size, int flags)
> >  {
> > +     /*
> > +      * The VFS leaves system.* to the filesystem, and the real
> > filesystem
> > +      * only gets to check the mounter's creds.
> > +      */
> > +     if (strncmp(name, XATTR_SYSTEM_PREFIX,
> > XATTR_SYSTEM_PREFIX_LEN) =3D=3D 0 &&
> > +         !inode_owner_or_capable(idmap, inode))
> > +             return -EPERM;
>
> just in case: For XATTR_SECURITY_PREFIX we just want to rely on
> security_inode_setxattr(), right?
>

Right. It's just system.* that is not checked by vfs.

> Despite these 2 questions this LGTM. Please feel free to add:
>
> Reviewed-by: Alexander Mikhalitsyn <alex@amutable.com>

Thanks for the review!
Amir.
