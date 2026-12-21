Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797854316;
	b=Y46DVnlu6DOrIX7R5XrCDNSQwA0l8XdppV0TLuLOCLW1/7Pk+iK5vkkUFqB1opICEqNw
	 1SSrEruWPgQRJrDcaSyini39qyTCG41i9VIKCF6Yh4og+e9Zbbzf2qGyXdW+oRusluBYM
	 LHP1LhKqUtXnv+bO6n9T9nEJAosT1/JW96f3684ciDPEflyk0/t4Sc31xAWZMUv0UmEkf
	 9d0WUSwm3/PLg9WCQAxb3I/MXEakvb5ZWUjYJKUIjWR5TtySj+5iR+DYEhidmfCQMmYX7
	 brlIXKjJ7gIvV/p+KCWe1qc/7n/Thpj3+LEGf47vNW293jWPXHx1HblWtnxEEs+uqJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797854316;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=fW9aOK0sKrWIFLPY/+NtA69JmT/9oBQ1/wBWxRWKUJo=;
	b=HkyYaQmZURy35qufjbdOPYpILTApj/N/hZlTgyLsVabDFr6dOkBj53QdgOfT9YLDSg0S
	 YcPOB3qoADUgYxB3qfts3U8WvgF3RzGGUHaljrSKepiOmw7sjRS1dSbtwVvvLW7N6IfH+
	 slxLVK00BysvN6g6QXFpQbiPCGMZIHug/HhJ3kMIcyjSWa9cs8Fo/ResCLZvw3fMsVSSZ
	 GJbHsFDHd7Jt9nIIi+4RXbScofe70D1De4BWazm/IoxWexANrCs6n6WUO0crg8iW8fhJL
	 77jll4BS1YG8N9NFptQzI+s3iIOA/gVTrxUMOlFt7CBLtY9YopE5/7HHz1b50kPQFbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=amutable.com;
	spf=pass smtp.mailfrom=amutable.com;
	dkim=pass header.d=amutable-com.20260707.gappssmtp.com header.i=@amutable-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=aFLmFrWl;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BD1D606A333
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 11:58:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BD1D606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=amutable.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amutable.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=amutable-com.20260707.gappssmtp.com header.i=@amutable-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=aFLmFrWl
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bc287e4799so42126495e9.3
        for <stable@vger.kernel.org>; Mon, 21 Dec 2026 03:58:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amutable-com.20260707.gappssmtp.com; s=20260707; t=1797854314; x=1798459114; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=fW9aOK0sKrWIFLPY/+NtA69JmT/9oBQ1/wBWxRWKUJo=;
        b=aFLmFrWlUZSfQ9KnikONiR5p+A/byGQu2vE+yiDHLoHQu1yRB/LgKUZ0XyqbJjuNBp
         OqZMDSNMWgMyy2Q6ba0mUfRITpx++jHajDgVtsJzunrkwN10iHImZ8qWffyKERGpln/J
         kLRQ4MHNVgEa00MkV2zu6Od/uGIqTj2fyipIzsVWc3kcXWwc52Fn07pAlV4xB9+qUpU5
         EmGRvoOFhHqRwwv9N8bkoYSHJpaMsUEV71GD1twTanQXmjLZKjtdquLgjgfL6v0dEXvf
         Gl1FA9G2EwxCO/t6B0+QiM7ab4Jynu9wXndcyn4eBvurpsXi1WfmXM0hps7Hs1fpCkA3
         I6DQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797854314; x=1798459114;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fW9aOK0sKrWIFLPY/+NtA69JmT/9oBQ1/wBWxRWKUJo=;
        b=e10Aokq560MToxvf1mi2wVpXMm/6D9DvQMtOBQ66DSIfjXhXbjYMRRQaGQd5UUie0c
         BY5wCzVEeDhQg5i4yHTr2foqVBw+OKItPYM7fVlp681ymVdunvhExmrxHKyVUDxa/uLw
         gLunK7gVJeNybDE+raZbujF/lfEl6Qi3lPVZ+3h8893Wv7nG/oH7AcmTLl7H47hgY3zW
         PpaTe6WA07nCAJHMycRzQ3kpnfA6hwZTevnXpRPQBrxv3o3FDAbCMkpkuk1on2Yi7ksa
         armk2W7YNx0dd0cwU64pJpcAdp2cJ/XKhOI6miWNfq3vW0Cqt90rcawoBj1NRXaT07kL
         Jepw==
X-Forwarded-Encrypted: i=1; AL+hErHBY9z9v1t4ml1IpUZSNk5EESb7s6G8aZhE8vt4Jc8rf+z3QT+9bXG9oIZipqTmi79StoiVTZU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGobxLLQC4YX1WBQyuDOImt7tKjYoBVC+Wq779KjKfyYURknOhO
	YNi5BmRTlUYl6TxPbk9paRbsYeXB7m/azAmpu0sonfLA9fPEBt7waNxcYs9iFOfMjid+
X-Gm-Gg: AZFdTZcoi5znIX4pEaDAnvFcam/w0k4RdyzYY7zXs+wTpd9AingnvHyWrfXA1PXq/rK
	36sMWJetsdtCUdcmdLfxCEvgIEMIxHDRSlT2cFVMBWt36OJitjCtYDL9UC8PSvePXO2+vtgDH6m
	P7ypFhA1z6kVf154aK8y314A9I3pOuAj8ruzpjVK7yDKTQ4jmFWEbNE6un6luZcms6/3lbN9TnT
	lFSyV3idiL8NRsrVqbXxav2L7m7jqAs1vibWvPPInQ1N55+h6NJ5tisVNHrLyGihJqnQe5IgkdE
	0M+PUqFN5PbNxD/b71d9WSBX+yxvEqpqgdkk++A+KIq5uosDQBl571jl+eHh516uYj2Nl6697IN
	2xxPr/cki6nheeMT+pmbBawaDeB1xiDfMFfqvDR1VuWsBbg2NEY41ab1elzfLTZqt3Mfgwexe0m
	GdLnjVp0UCiZ9ddqPZK5+b3DgP/7TXQxr9vFu99bw8X0hFXmfCqk1R/CsqSWzu5oJafIkAJqYb8
	pn/dQsWYjmMX1Tr4u8MMdhccZTWZGRHV7TsrJNcXZiM4Yjffagah0agNFM3gwbf70eDzDqw/Wai
	CgjSGDVze56UtMtg27/6gIZWT5R3xREldPgXp98ANyQ64/95MpZym3GyMvrKU88IiMs4j6Q//xe
	XnhNVOu9Z
X-Received: by 2002:a05:600c:621b:b0:4bd:ca5b:aa59 with SMTP id 5b1f17b1804b1-4bdca5baae2mr17052365e9.32.1797854313752;
        Mon, 21 Dec 2026 03:58:33 -0800 (PST)
Received: from [10.0.0.233] (tmo-074-49.customers.d1-online.com. [80.187.74.49])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2e934bsm210049315e9.3.2026.12.21.03.58.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 03:58:33 -0800 (PST)
Message-ID: <514aeae1f2ffe189fde2ec485d4e2d6c0678b7dd.camel@amutable.com>
Subject: Re: [PATCH] ovl: check ownership before changing system.* xattrs
From: Alexander Mikhalitsyn <alex@amutable.com>
To: Amir Goldstein <amir73il@gmail.com>
Cc: Miklos Szeredi <miklos@szeredi.hu>, Christian Brauner
 <brauner@kernel.org>, 	linux-unionfs@vger.kernel.org,
 linux-fsdevel@vger.kernel.org, Chris Mason	 <mason@kernel.org>,
 stable@vger.kernel.org
Date: Mon, 21 Dec 2026 12:58:31 +0100
In-Reply-To: <CAOQ4uxgvR8BFUC26pJrRoH2YV6PmYfzZZ4CkCFCx=+QrJABEEQ@mail.gmail.com>
References: <20261218112032.4010454-1-amir73il@gmail.com>
	 <94d1fa3b92a60cdb317efd610935d81845ff3bd4.camel@amutable.com>
	 <CAOQ4uxgvR8BFUC26pJrRoH2YV6PmYfzZZ4CkCFCx=+QrJABEEQ@mail.gmail.com>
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

On Fri, 2026-12-18 at 19:57 +0100, Amir Goldstein wrote:
> On Fri, Dec 18, 2026 at 3:32=E2=80=AFPM Alexander Mikhalitsyn
> <alex@amutable.com> wrote:
> >=20
> > On Fri, 2026-12-18 at 12:20 +0100, Amir Goldstein wrote:
> > > From: Chris Mason <mason@kernel.org>
> > >=20
> > > A missing permission check for system.* xattrs can let a task
> > > copy up
> > > files that it doesn't own, and change xattrs that the upper fs
> > > reserves
> > > for the owner.
> > >=20
> > > overlayfs works on the layers with the mounter's creds, so it has
> > > to
> > > check the caller on the overlay inode first. But
> > > xattr_permission()
> > > leaves system.* names to the filesystem, and only the POSIX ACLs
> > > get
> > > a
> > > check, in ovl_set_acl(). ovl_other_xattr_set() passes the rest
> > > on:
> > >=20
> >=20
> > Hi Amir,
> >=20
> > > =C2=A0=C2=A0=C2=A0 vfs_setxattr()
> > > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 xattr_permission()=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0 0 for system.*
> > > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 ovl_other_xattr_set()
> > > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 ovl_xattr_set()
> > > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 ovl_copy_up()=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 as the mounter
> > > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 ovl_do_setxatt=
r()=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0 as the mounter
> > > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 f2=
fs_xattr_advise_set()
> > > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0 inode_owner_or_capable()=C2=A0=C2=A0=C2=A0 tests the mounter
> > >=20
> > > The copy up stays even if the upper fs doesn't support the name.
> >=20
> > nit: Isn't this something we want to fix too? For example, by doing
> > probing via vfs_getxattr() before going with ovl_copy_up().
> >=20
> > We already have "if (!value && !upperdentry) {" case in
> > ovl_xattr_set()
> > to fail early with ENODATA (I guess for this :-)), right? We can
> > catch
> > EOPNOTSUPP the same way to avoid useless copy up, no?
> >=20
>=20
> The ENODATA check is for removexattr of an xattr that does not exist
> in lower, so there is nothing to remove. Whether the upper fs
> supports
> a name cannot be answered by lower and there is no upper inode to ask
> before copy up. This is also not specific to system.* - setting
> user.*
> on an upper fs that does not support it also copies up first.
> After this fix only the owner can get to this copy up and the owner
> can
> copy up the file anyway, so it is not a concern IMO. Not stable
> material
> in any case.
>=20

Right, my bad. Thanks for clarifications, Amir! ;-)

> > >=20
> > > The fix used here is to require the owner or CAP_FOWNER on the
> > > overlay
> > > inode first, as ovl_set_acl() does.
> > >=20
> > > Other tasks can no longer set or remove these xattrs on a fuse or
> > > NTFS
> > > upper fs. Where their calls failed with EOPNOTSUPP, ENODATA or
> > > EOVERFLOW, they now fail with EPERM.
> > >=20
> > > Fixes: 1175b6b8d963 ("ovl: do operations on underlying file
> > > system in
> > > mounter's context")
> > > Cc: stable@vger.kernel.org
> > > Signed-off-by: Chris Mason <mason@kernel.org>
> > > Signed-off-by: Amir Goldstein <amir73il@gmail.com>
> > > ---
> > > =C2=A0fs/overlayfs/xattrs.c | 8 ++++++++
> > > =C2=A01 file changed, 8 insertions(+)
> > >=20
> > > diff --git a/fs/overlayfs/xattrs.c b/fs/overlayfs/xattrs.c
> > > index acc54f6138ef5..8f3d3f51fbeeb 100644
> > > --- a/fs/overlayfs/xattrs.c
> > > +++ b/fs/overlayfs/xattrs.c
> > > @@ -222,6 +222,14 @@ static int ovl_other_xattr_set(const struct
> > > xattr_handler *handler,
> > > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0 const char *name, const void *value,
> > > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0 size_t size, int flags)
> > > =C2=A0{
> > > +=C2=A0=C2=A0=C2=A0=C2=A0 /*
> > > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 * The VFS leaves system.* to the file=
system, and the real
> > > filesystem
> > > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 * only gets to check the mounter's cr=
eds.
> > > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 */
> > > +=C2=A0=C2=A0=C2=A0=C2=A0 if (strncmp(name, XATTR_SYSTEM_PREFIX,
> > > XATTR_SYSTEM_PREFIX_LEN) =3D=3D 0 &&
> > > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 !inode_owner_or_cap=
able(idmap, inode))
> > > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0 return -EPERM;
> >=20
> > just in case: For XATTR_SECURITY_PREFIX we just want to rely on
> > security_inode_setxattr(), right?
> >=20
>=20
> Right. It's just system.* that is not checked by vfs.
>=20
> > Despite these 2 questions this LGTM. Please feel free to add:
> >=20
> > Reviewed-by: Alexander Mikhalitsyn <alex@amutable.com>
>=20
> Thanks for the review!

Happy to!

> Amir.

Kind regards,
Alex
