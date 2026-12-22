Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797914816;
	b=2TcQAdiRyxCHWtDJLZaurjdBTxbSriQvfKn/VZ+44mRJJvuB70Kcl2NrNW5xAGtOQ2xT
	 uxJj2OQggVvuYdjR8YmTu/2ZLzD3zM8xJ6K3PM4KcJgxla31DiYPZdQOHrAO5yatwZLd7
	 1/OWWt3motJ6UFMNfEw0OvYqLqXTog+2M3nj+ZMKwlyroa+8LMH0U6K5fOKTWT3PSd8rX
	 ZdaoayGoCNr+rfMP5lLxBHZAl2QMn6kplstV82WjnUcyaQ44t43DpfSTncwNCcnE/RfiY
	 iEVMrv03oMF3a4O3Vs590RiL3LESojSZftnQz50OK+kjFmInL6JruX0SKXhZYN9rifA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797914816;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=CYVhnZ0va0CQ1m6LIZ9peeF3bTT9XHoGknnJkNFkxaQ=;
	b=rOMZdbMmBo9Gwb+Ny7Zvuyo/P4OKken9iZWbvvGqcGGzPd6b6pRljxEVanK127cGU3Va
	 ywrw3vKnko7Xp0OdPlZ5wEL3Sy39izyhmsUg8RGKoLGkiP7kCt4VkreFaOOpkDk5Y3rLL
	 zcCnOf5uAPYcDITmElDRW/ipAM/CHGvnkIemiBgyRQxJnoyE8lbrxAHoFolDl1mTUJTQB
	 iFmeSX8D2koZ47o3GahQ+Rd4iUNARZfIxDyMi6+vTObtTOIVD3vZYNhN7VW26OFOvc7nf
	 Q2gnRC5vH14sPM46eOxyCN1xG9rI9wXbjmVyNTU+7FjxtB6HsE7G7yuLI4tYFohFB7w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ttaxjyCP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.176
Received: from mail-vk1-f176.google.com (mail-vk1-f176.google.com [209.85.221.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2453F606A31A
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 04:46:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2453F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ttaxjyCP
Received: by mail-vk1-f176.google.com with SMTP id 71dfb90a1353d-5f1c65634c3so155250e0c.1
        for <stable@vger.kernel.org>; Mon, 21 Dec 2026 20:46:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797914815; cv=none;
        d=google.com; s=arc-20260327;
        b=A3NU37QEfabqse+Y1Icbdosqj5s0HZs8EG+P8D2VeTLsiBh4wxlBfZh+G/m4UlEGok
         L10SvwMDgubsSGZHtrcB5OUVEL/aiVtD4YeAUlVb8mD1i6wDuASPZ394bIQb7CDK5mpX
         LMbBxciTjoI7gBeiB2RkZ5X6/IXZOb967wj1sOzQQMDYUZOXH50lW+YROELYNvHw8G4v
         XPbCUh9WzONEt8oqeXbjsIlgFgucad1mW0P6fwJZbiwPp/UKbBZdL5eSjEqYxirEePtL
         oC1NNsGL1K2umUakZ9N7DRll7PAkTu3oomlZZDUmMjLej0nqNizKVBsQBID5e7k+bewC
         q2Bw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=CYVhnZ0va0CQ1m6LIZ9peeF3bTT9XHoGknnJkNFkxaQ=;
        fh=g7OyAQYuybvHEFCI2WWqDJqEgh3btisQHSS6OXuOmaA=;
        b=ORnoE5ArLCYjZ5mB3ODC58UhOiFhmgd+jddGStVVbCOIuUYmCHz2ezVcP8y3LmKVRW
         /SMCzqvAcxoSJqOJ+41wFL9zQ7MsQEIZq27ePdBX7xwJaKPa9xNCJ3gGbtKJY0kC8zlR
         VDXR+AqGyZGeFI36pUhMPLaJh45K9oTF0+qVup0dvG9H+gyrA1o2d19coYwt7aLdj6oZ
         PuDyjLb7nX3te+u4iSnBlp9VmVBirneLmnm7BfLd/5i/Y/epZPv94CT6eKQIgVVulkxs
         snWZGI87/aTGRM/3XEjR8UeR/lPbzGfThrCziTi+PcCDIc6i+ppb1nzUv856jYj3l9Jl
         DWgQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797914815; x=1798519615; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=CYVhnZ0va0CQ1m6LIZ9peeF3bTT9XHoGknnJkNFkxaQ=;
        b=ttaxjyCPjW/pxHqJDozUoXk406zhfodVscLmVrtmskXw7SM5c4nUHlWV1QvVbh5fzF
         +0DnhUk/27LqmUD49s0I+EiT73ZkLXNnfO3iHe69LSLlBkdGFMkcBdDg4qaXQ7JfsnNk
         cXg00cTwMyVkLDGA17NJOZM3K+VlAggLNViqIDvi045sf+J6IfxP1DMI4bTdtApYSCTN
         lMJtT24A1k4JeCdT9SvY5CgP1sIqCAZgV3r49V66zVtjHyzzpzgKhavpLGwK/NY+o9LR
         xFYa3Zie9RXXePImNMtSJfP9wR9/5LCkhNRjrHSfiXaofklN6JvdPSCGO+9Ajb9BZIb2
         5vAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797914815; x=1798519615;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CYVhnZ0va0CQ1m6LIZ9peeF3bTT9XHoGknnJkNFkxaQ=;
        b=Pi9oVm14eAcM5U/o8LCaNvuL7iteHzoihnpZelIG2DNyUsF1BHKLqN6vU2cv66qDRO
         FjD2Z+ZJFkoY05sYDpWJq/uOKyWibgGNKf6he5E0mdPKBDwtMcg7gZqquC8b3oq9ZgCv
         U9z+ohnvmCQ8zbR3knFFR6icE0E5hzKc4WjTSCzSNqMCJjgY9pKD2pIQR7NbjRRr01Yl
         MkR3bVfXaq9pSwtD9oGNBEi8jTPQQINzsqdDlQ2aqiMPAu3Qg8BVKUE1MgE5y43t1cAg
         BMC/Hd/lQ8Th9AKl8/51jpPS8SS2L/8bNr6kGynrzS+E00siMFjO0bIK0MXTXuIf2UV/
         AtNA==
X-Forwarded-Encrypted: i=1; AL+hErFEspfprrSAUSPR23J1Xng+KaJCmX2+0IZQJWor1//n6jGs9vDS1cfOVqBau7TXO2TCpx0yM0U=@vger.kernel.org
X-Gm-Message-State: AB4q+uG2mnwjeawLptp/ldOpUnjIVrEWfSrdYnUx1wzCX1mIDBa+MJ0B
	Dom7o8V/AFXJQgN7Csrfkyqc4gVZ1MbeNuGWMa9bivoRbkAYWsiVdnnyAmcP3kDTr15M86ABuGp
	wj4/rzrmPTGqp+Mc5oTM0WENYvTiQpRw=
X-Gm-Gg: AZFdTZfUiKlq4ScjJ9aqvxWV1Gf8pnPzZUob1Tr66+BbZrhmAn+tKi0JkWb5oKgPRv6
	kNB74GoKdFtqUF2lfLFxg0lGGbKz60oxiA0ua6OvZ4gEWJPFQi52g7br6HQOu60Ve59KYsE+bOG
	qUltXW6DwmJDJdj8uu7XeNFR+dWXIolaZiOAinVdp6nKOAUZn5g5OpcuXF0ueWz2Kq4uzgAnj/p
	x6S8nX9A8TgNgBiHPhsK/8wii+uTns1zIda7wRwbNpKFITygwy7QdDDRAWEvN5wX8pItx2+iVvr
	+n6RGIBSEhcaA2TIYpWFwHNemXeXg5kcdroLOPsFcbuyRe8s9qlYxlDTa5xpIXS+yjl078d0L8Q
	uwjPr/1uPHpsxfRJI4PMgHHfrftg/GAoTc82Xw6FJ1CLYdm4EGcZMR3wGsjNFUHaYoQ6wqQgCsl
	YvOJEIr/+7RnW/X2DTb8Q3VrGg+8f1wPR4dd3G1BYa0GW4XhWvi3rVz+SfPadxSbmSkcz0BA==
X-Received: by 2002:a05:6122:d9b:b0:5f0:4c45:79f9 with SMTP id
 71dfb90a1353d-5f1f4b8a429mr170950e0c.5.1797914814914; Mon, 21 Dec 2026
 20:46:54 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261221051409.1009-1-sid753855@gmail.com> <20261222043850.2458-1-sid753855@gmail.com>
 <20261222043850.2458-2-sid753855@gmail.com>
In-Reply-To: <20261222043850.2458-2-sid753855@gmail.com>
From: =?UTF-8?B?7IaM7ZiE7Jqw?= <sid753855@gmail.com>
Date: Tue, 22 Dec 2026 13:46:40 +0900
X-Gm-Features: Aa3M54rJsBxpLG7vhzpcUVNTqMWytFiCunN3r8IPFfd8SLwgNYi6FMiu48JZlF4
Message-ID: <CAEV3vCRv-3wFZQQDOHWqNv=DunXhXXOgsSSKgXdia494Y-+FKg@mail.gmail.com>
Subject: Re: [PATCH v8 1/1] ksmbd: strip NFS mode ACEs from non-POSIX SDs to
 block SUID injection
To: linkinjeon@kernel.org
Cc: senozhatsky@chromium.org, tom@talpey.com, chenxiaosong@chenxiaosong.com, 
	linux-cifs@vger.kernel.org, security@kernel.org, 
	Hyeonwoo So <sid753855@gmail.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

> [Medium] Can a non-POSIX client still persist sid_unix_NFS_mode ACEs
> using num_subauth > 3 or another plain ACE type?

This is pre-existing behaviour, not introduced by this patch.  The
original ksmbd code also matches only ACCESS_ALLOWED with
num_subauth =3D=3D 3.  On the cifs.ko client side, sid_to_id() rejects
num_subauth !=3D 3 (returns false), and setup_special_mode_ACE()
creates ACEs with exactly num_subauth =3D=3D 3.  Widening the match was
attempted in v7 and broke modefromsid =E2=80=94 this patch intentionally
preserves the original matching criteria.

> [Medium] When a non-POSIX create sends an SD_BUFFER containing only
> NFS mode ACEs, does setting sd->dacl to KSMBD_ACL_ABSENT wipe
> inherited POSIX ACLs and skip inheritance?

An SD_BUFFER containing only NFS mode ACEs and no Windows ACEs is
not a legitimate client scenario =E2=80=94 only an attacker would craft thi=
s.
ksmbd_vfs_inherit_posix_acl() runs before smb2_create_sd_buffer()
in smb2_open(), and store_sd is false when type_check && dacl =3D=3D
KSMBD_ACL_ABSENT, so no stale SD is persisted.  The unpatched
behaviour applies SUID bits, which is strictly worse.

> [Medium] Can a non-POSIX SMB2_SET_INFO without DACL_SECINFO bypass
> the -EOPNOTSUPP check?

Pre-existing behaviour: the !dacl_requested guard clears
cf_posix_mode before the !posix_open check in both the original and
patched code.  This patch does not change that ordering.


2026=EB=85=84 12=EC=9B=94 22=EC=9D=BC (=ED=99=94) =EC=98=A4=ED=9B=84 1:39, =
Hyeonwoo So <sid753855@gmail.com>=EB=8B=98=EC=9D=B4 =EC=9E=91=EC=84=B1:
>
> smb2_create_sd_buffer() unconditionally passes posix_open=3Dtrue to
> set_info_sec(), which allows any authenticated SMB2 client to inject
> SUID/SGID/sticky bits on newly created files via the SD_BUFFER create
> context, even without negotiating POSIX extensions.
>
> When posix_open is true, parse_dacl() honours sid_unix_NFS_mode ACEs
> (ACCESS_ALLOWED, num_subauth =3D=3D 3), applies the full 07777 mask
> (including S_ISUID/S_ISGID/S_ISVTX), returns early via the
> cf_posix_mode check, and leaves the ACE in sd for ksmbd_sd_encode()
> to persist in security.NTACL.  On a non-POSIX create this has four
> effects:
>
>   1. SUID/SGID/sticky bits reach the inode via notify_change().
>   2. parse_dacl() returns early, skipping all subsequent Windows ACEs
>      and leaving cf_acls/cf_dacls empty.
>   3. Inherited POSIX ACLs are removed by ksmbd_vfs_remove_acl_xattrs()
>      without replacements.
>   4. The NFS mode ACE is stored in security.NTACL, letting
>      build_sec_desc() return it verbatim on SMB2_QUERY_INFO so a cifs
>      client mounted with modefromsid reads back the SUID bits, and
>      smb_inherit_dacl() propagates it to children.
>
> Thread the actual posix_ctxt from smb2_open() through
> smb2_create_sd_buffer() and set_info_sec() into parse_sec_desc() and
> parse_dacl().
>
> In parse_dacl(), when !posix_open, skip mode application and
> nfs_mode_found but still set cf_posix_mode as a signal for
> set_info_sec().  The original ACE-matching criteria
> (ACCESS_ALLOWED, num_subauth =3D=3D 3) are preserved so that
> ACCESS_DENIED NFS mode ACEs used by cifs.ko modefromsid mounts are
> not affected.  After the DACL walk, an O(N) compaction pass strips
> only the matching ACCESS_ALLOWED ACEs from sd->aces[] so they are not
> persisted in security.NTACL.
>
> The early-return check is changed from cf_posix_mode to
> nfs_mode_found so that non-POSIX creates continue processing
> Windows ACEs and building POSIX ACLs.
>
> The existing check in set_info_sec() (cf_posix_mode && !posix_open)
> remains reachable as the signal that an NFS mode ACE was present:
>
>   - On the SMB2_SET_INFO path (type_check=3Dfalse) it returns
>     -EOPNOTSUPP, preserving the behaviour of cb19d0ef4513.
>   - On the SMB2_CREATE path (type_check=3Dtrue) it clears cf_posix_mode
>     so the create proceeds with the Windows ACE-derived mode, avoiding
>     an orphaned file.
>
> Tested on kernel.org ksmbd-for-next
> (commit 14be9d75aaad ("ksmbd: do not overwrite a delivered ipc response")=
).
>
> Cc: stable@vger.kernel.org
> Fixes: cb19d0ef4513 ("ksmbd: apply POSIX mode ACEs in security updates")
> Signed-off-by: Hyeonwoo So <sid753855@gmail.com>
> ---
>  fs/smb/server/smb2pdu.c |  7 +++---
>  fs/smb/server/smbacl.c  | 52 +++++++++++++++++++++++++++++++++--------
>  fs/smb/server/smbacl.h  |  3 ++-
>  3 files changed, 48 insertions(+), 14 deletions(-)
>
> diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
> index 7539955cc29..9a3f673200c 100644
> --- a/fs/smb/server/smb2pdu.c
> +++ b/fs/smb/server/smb2pdu.c
> @@ -4128,7 +4128,8 @@ static int smb2_creat(struct ksmbd_work *work,
>
>  static int smb2_create_sd_buffer(struct ksmbd_work *work,
>                                  struct smb2_create_req *req,
> -                                const struct path *path)
> +                                const struct path *path,
> +                                bool posix_open)
>  {
>         struct create_context *context;
>         struct smb_ntsd *pntsd;
> @@ -4148,7 +4149,7 @@ static int smb2_create_sd_buffer(struct ksmbd_work =
*work,
>         /* parse_sec_desc() refuses a length shorter than the SD header *=
/
>         pntsd =3D smb2_context_data(context);
>         return set_info_sec(work->conn, work->tcon, path, pntsd,
> -                           le32_to_cpu(context->DataLength), true, true,=
 true);
> +                           le32_to_cpu(context->DataLength), true, posix=
_open, true);
>  }
>
>  static int ksmbd_acls_fattr(struct smb_fattr *fattr,
> @@ -5480,7 +5481,7 @@ int smb2_open(struct ksmbd_work *work)
>                 if (posix_acl_rc)
>                         ksmbd_debug(SMB, "inherit posix acl failed : %d\n=
", posix_acl_rc);
>
> -               rc =3D smb2_create_sd_buffer(work, req, &path);
> +               rc =3D smb2_create_sd_buffer(work, req, &path, posix_ctxt=
);
>                 if (rc && rc !=3D -ENOENT)
>                         goto err_out;
>
> diff --git a/fs/smb/server/smbacl.c b/fs/smb/server/smbacl.c
> index 25a7e3c5e66..cc91c081821 100644
> --- a/fs/smb/server/smbacl.c
> +++ b/fs/smb/server/smbacl.c
> @@ -385,7 +385,8 @@ static bool smb_sid_equal(const struct smb_sid *a, co=
nst struct smb_sid *b)
>  static int parse_dacl(const struct mnt_idmap *idmap,
>                       struct ksmbd_sd *sd,
>                       const struct smb_sid *pownersid,
> -                     const struct smb_sid *pgrpsid, struct smb_fattr *fa=
ttr)
> +                     const struct smb_sid *pgrpsid, struct smb_fattr *fa=
ttr,
> +                     bool posix_open)
>  {
>         int i, ret;
>         u16 num_aces =3D 0;
> @@ -431,10 +432,12 @@ static int parse_dacl(const struct mnt_idmap *idmap=
,
>                 if (ace->type =3D=3D ACCESS_ALLOWED &&
>                     ace->sid->num_subauth =3D=3D 3 &&
>                     !(compare_sids(ace->sid, &sid_unix_NFS_mode))) {
> -                       fattr->cf_mode =3D
> -                               le32_to_cpu(ace->sid->sub_auth[2]);
> +                       if (posix_open) {
> +                               fattr->cf_mode =3D
> +                                       le32_to_cpu(ace->sid->sub_auth[2]=
);
> +                               nfs_mode_found =3D true;
> +                       }
>                         fattr->cf_posix_mode =3D true;
> -                       nfs_mode_found =3D true;
>                 } else if (pownersid && smb_sid_equal(ace->sid, pownersid=
)) {
>                         acl_mode =3D access_flags_to_mode(fattr,
>                                                         cpu_to_le32(ace->=
mask),
> @@ -499,7 +502,31 @@ static int parse_dacl(const struct mnt_idmap *idmap,
>                                 ((acl_mode & 0700) >> 6) | 0004;
>                 }
>         }
> -       if (fattr->cf_posix_mode) {
> +       /*
> +        * On non-POSIX creates, strip NFS mode ACEs from sd so
> +        * ksmbd_sd_encode() does not persist them in security.NTACL.
> +        * Only ACCESS_ALLOWED ACEs with exactly 3 sub-authorities are
> +        * stripped; ACCESS_DENIED NFS mode ACEs used by modefromsid
> +        * clients are left intact.
> +        */
> +       if (!posix_open && fattr->cf_posix_mode) {
> +               unsigned int j =3D 0;
> +
> +               for (i =3D 0; i < sd->num_aces; i++) {
> +                       if (sd->aces[i].type =3D=3D ACCESS_ALLOWED &&
> +                           sd->aces[i].sid->num_subauth =3D=3D 3 &&
> +                           !compare_sids(sd->aces[i].sid,
> +                                         &sid_unix_NFS_mode))
> +                               continue;
> +                       if (j !=3D i)
> +                               sd->aces[j] =3D sd->aces[i];
> +                       j++;
> +               }
> +               sd->num_aces =3D j;
> +               if (!j)
> +                       sd->dacl =3D KSMBD_ACL_ABSENT;
> +       }
> +       if (nfs_mode_found) {
>                 ret =3D 0;
>                 goto out;
>         }
> @@ -772,7 +799,8 @@ static void set_mode_dacl(const struct mnt_idmap *idm=
ap,
>
>  /* Convert CIFS ACL to POSIX form */
>  int parse_sec_desc(const struct mnt_idmap *idmap, struct smb_ntsd *pntsd=
,
> -                  int acl_len, struct smb_fattr *fattr, struct ksmbd_sd =
**psd)
> +                  int acl_len, struct smb_fattr *fattr, struct ksmbd_sd =
**psd,
> +                  bool posix_open)
>  {
>         int rc =3D 0;
>         const struct smb_sid *owner_sid_ptr =3D NULL, *group_sid_ptr =3D =
NULL;
> @@ -830,7 +858,8 @@ int parse_sec_desc(const struct mnt_idmap *idmap, str=
uct smb_ntsd *pntsd,
>         if (pntsd_type & DACL_PROTECTED)
>                 sd->control |=3D DACL_PROTECTED;
>
> -       rc =3D parse_dacl(idmap, sd, owner_sid_ptr, group_sid_ptr, fattr)=
;
> +       rc =3D parse_dacl(idmap, sd, owner_sid_ptr, group_sid_ptr, fattr,
> +                       posix_open);
>         if (rc)
>                 return rc;
>
> @@ -1478,7 +1507,7 @@ int set_info_sec(struct ksmbd_conn *conn, struct ks=
mbd_tree_connect *tcon,
>         fattr.cf_gid =3D INVALID_GID;
>         fattr.cf_mode =3D inode->i_mode;
>
> -       rc =3D parse_sec_desc(idmap, pntsd, ntsd_len, &fattr, &sd);
> +       rc =3D parse_sec_desc(idmap, pntsd, ntsd_len, &fattr, &sd, posix_=
open);
>         if (rc)
>                 goto out;
>         if (fattr.cf_posix_mode && !dacl_requested) {
> @@ -1486,8 +1515,11 @@ int set_info_sec(struct ksmbd_conn *conn, struct k=
smbd_tree_connect *tcon,
>                 fattr.cf_mode =3D inode->i_mode;
>         }
>         if (fattr.cf_posix_mode && !posix_open) {
> -               rc =3D -EOPNOTSUPP;
> -               goto out;
> +               if (!type_check) {
> +                       rc =3D -EOPNOTSUPP;
> +                       goto out;
> +               }
> +               fattr.cf_posix_mode =3D false;
>         }
>
>         /*
> diff --git a/fs/smb/server/smbacl.h b/fs/smb/server/smbacl.h
> index b14bbae6ab4..43c0b484e30 100644
> --- a/fs/smb/server/smbacl.h
> +++ b/fs/smb/server/smbacl.h
> @@ -84,7 +84,8 @@ struct posix_acl_state {
>  };
>
>  int parse_sec_desc(const struct mnt_idmap *idmap, struct smb_ntsd *pntsd=
,
> -                  int acl_len, struct smb_fattr *fattr, struct ksmbd_sd =
**psd);
> +                  int acl_len, struct smb_fattr *fattr, struct ksmbd_sd =
**psd,
> +                  bool posix_open);
>  int build_sec_desc(const struct mnt_idmap *idmap, struct smb_ntsd **pnts=
d,
>                    const struct ksmbd_sd *ppntsd, int addition_info,
>                    __u32 *secdesclen, struct smb_fattr *fattr);
> --
> 2.53.0
>
