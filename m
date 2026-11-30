Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.133.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796061796;
	b=rODU8tbm6Vv36M9jeMeAE2w8SeBPePWdRbQxb68lB1V8SOuyPXixUiG6DM6UBqLxQPqV
	 uLvIBZnD9kD1WksBtEAA1/6GsoeB4oy1m6S7hac+lQ6msoMeTUp2hrbAFhWUBOX11ylr0
	 32Vp5VjSMFah8O846VsgMhQWCNrdosEX5UCVH1n+S5J/gklO4cvgwDdDEcX8cti2ZvyYB
	 oxzC5wJbs9vnUPB3Ev4Fk4rwtc+F0mSnktYRMgmqA+rQS0L1v5pdw4Q4IiHI9LaLPsHvc
	 7lO1ritebn4jvtavIBwKANUxt0iBm4WvdVfoNtNroPM/i3X/zD5Nn9mnD9VoKIZx1zg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796061796;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=VtSkid6ElRvtxszII0ggWVMGsaL7W1uiFcIRf6mjUzs=;
	b=BGegatoBgNpMbevm4zBBEWbbFErZ8+L0jWOrVlrnAEE6so4wu7MUQR/IMI+iHnDeDbmE
	 1/9oG+WYA1BEumexCG7qS+q4G4S6/tjSO6uL/c8TXeJUIAz10oGAGJ1Uk9uVl0QI5GE5q
	 oKztqhM+mAEqElbj2VFEc8TDCEuqQy5HBqlvCuTQsShRdVto1xyvY18F5KWLf6T9u5M+Y
	 qnQOA3NnEZ301cdMT/cSfJqpi55f7Pr49lZ1mJ/m6BTqbM6gv/My9aTpfK/GCmVpDSqZn
	 xE8xicBlwswh6JtfJXf9IX/kvUvjl/2MtFZG1MqwDzT6AlUo2bquraQaYgOgNusDF0w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=A13oGdN5;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=fgI5+biF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF968606A325
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 18:03:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF968606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=A13oGdN5;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=fgI5+biF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796061794;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=VtSkid6ElRvtxszII0ggWVMGsaL7W1uiFcIRf6mjUzs=;
	b=A13oGdN5ttuG+eVmIi5Stb7WlSprxNe44G6D8/M7iimjD606ybLf/keTLn9amFu0SvjDrj
	+7dQcBCZUd88YrOGL9QXY7mLS//Tr7cILIqEGXOljXsip3qRYquzsEa8ZkJS6AeH8aEs2P
	v7gWYR2Nd51Ge7qW8KW/+B+pXxXrY0w=
Received: from mail-yw1-f199.google.com (mail-yw1-f199.google.com
 [209.85.128.199]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-344-cB-fSxeyNzmKRfia7OMiTg-1; Mon, 30 Nov 2026 18:03:11 +0000
X-MC-Unique: cB-fSxeyNzmKRfia7OMiTg-1
X-Mimecast-MFC-AGG-ID: cB-fSxeyNzmKRfia7OMiTg_1796061791
Received: by mail-yw1-f199.google.com with SMTP id 00721157ae682-836c416b236so169747897b3.0
        for <stable@vger.kernel.org>; Mon, 30 Nov 2026 10:03:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796061791; cv=none;
        d=google.com; s=arc-20260327;
        b=d0GvPPLyoBYoZ8mD/7HGT3czj+hIUBbC/VAgpBgtpeFinNbz8x8fUXyV0FBnJqyr8M
         SkxpcA9Z5IEVKByGvfhOROYUgyGCRljRr83zxL4m4dfPpFu0XY5EyQ1W2WvuNUvU+C6o
         88GeMTAtTXD+6J7P92+0rtZWvZabA/xEWTjuLCiROB4/FsvhW7ovKeYJ/RfDTWXOKB2l
         h7SNrIsug8y4rRFfaT/Jie1Wr5CEnHK80b4SZNIjQBYna6VTktIFrFHCSFK3HeEw5JGN
         FQcEKSpzQfXSATm+e9jVIGIsN0+Om8fbyV136iQ4iKgQQ10Y9I73g0GghKA4t7d8ZHJh
         bR8A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=VtSkid6ElRvtxszII0ggWVMGsaL7W1uiFcIRf6mjUzs=;
        fh=nhgdSBujXePwb5ntevcOJZk7RpziFWUY1fn908wJssM=;
        b=TrfFnj0DmixWzfpeaLTiZ1K70TG8XysawrbRih8E4BKh3GFQD2BrBrYns8sUkupUti
         J/VX9e8fHAlRh4XLnfBE9jPfiTUu7KFrtfBO9tNi5c3wJ9vBx750ectyIOQBGZDLSrbR
         4ER0Zszf0Oj9s2ETDJnpKiii3eQqK6yRMQD6Yvi5We3+yq7AZANJ3z3gzt4Shq+iXT/b
         sQkqFSNrWkDYH/Ui4GREdStypg0zmIlnlFn5X/UnI2TbWFUX1lONNah+eEO4PoQElFZb
         c8DxQm7SZBcz2pO+dz6BJaFjMoSjEE/uPhw7MQ5E2b6TqMgIA2rVzTHkkTPUu/XD8hC4
         pxNQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796061791; x=1796666591; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VtSkid6ElRvtxszII0ggWVMGsaL7W1uiFcIRf6mjUzs=;
        b=fgI5+biFMbO6uV4QNr2harr/9CvHn/opp+gT7GF+Uf1OT3u8eL6ojJKMSf0KFuPCWt
         ppLBoCFwvspSZgyz1URKGIZPKVo3d2/PJWjgYlN+SSBH01UaBv6jXrwRnkVCLoWarTup
         LqWn929NryPIhrxZMG0Q95zsxumT7oSWtQPuNT8V2rYCwIiuOO5UOiibA81aDZeroqVO
         1Ikc5lYuxHEPIwA/UsOPc1InUUG26hwrc3L3VFU/k++XwmJ4ersk6/xEVpnBwS8YirII
         0DpcN0i2F9IY5EYI1PuAOvzo5/mPk/KQO0vXn8b35WdgFqwfZxPNtg2RgGakWS3+YRWX
         0Ppg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796061791; x=1796666591;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=VtSkid6ElRvtxszII0ggWVMGsaL7W1uiFcIRf6mjUzs=;
        b=tr0lYSz1NKCwNomlw7YS/BDTNh/wn1U8Tivbt+B+bD3pgREXR1bacwkEG6x8JJVYNq
         4nbOxqPeIj3kP9iqRXgmzGev89puj0W7rKfpXkrpIerAWaCIsaGuo2MCJemgBqLBTm+r
         1xW4GT9+gR/wACZkeFiJPRZIitO3nHOzhPw8svie9M6kp6bFQPD+aW0aIVZzKClwIElt
         hl+kVdJ42GJNwxFaWYeMFx2b40h08Q3sqos0dUpIAp/sl6uXilQv13uPG4WNhvwCVc+1
         NnrAyA7UIJzud2WGmQ9rOSohzWO17r3xo6hANGM4XKFPi6IWxRW4KHCFI8ZUx9uYcZCm
         YVwQ==
X-Forwarded-Encrypted: i=1; AL+hErGRf9Iki7aKnU4Y/44KKr5Uqf3INiTmDYfZNhvxp6gbP5PLNRpPZ2Ku/entDFaSpLydNX7MzyY=@vger.kernel.org
X-Gm-Message-State: APuU4Z8EP3NftOvPMfN2D04szIMI8WPm8Obol+oCqrcnMdIT8H3uDU2j
	kDWfR2FbeOuIvPqjjGjQYq4uuUM5DP7GecxdFbd+sEXSuCWxk0mZJIzLXbmytg9iFCsAg024bv3
	fku+N4UEwB0tmYbKwroK3IYFfpeeVxXXHY9LE+aBHDHXiuGjf0jvHFE+S+kvzydLMLpDsGrAylR
	DM0v9XNGoWZ2bMpfcKrCi1JmEjnrae+d49
X-Gm-Gg: AZFdTZdsBUS4Kw9SQUdK+GQk6hqwaLh+HrBgjSg2vm8tvUZaO652zaoW0mnJ7h8nfu3
	lWMEP13LtAeYZndMMS1lmg4e9G8DxolELpmlXri8u1wGFtHUEdyrB1t5as54eBPwmZgPsHoWTiV
	8xL0z+b3OE+o6aAEor5GOTNcuoZGn/pGts9W1YTq7KSmAGUJx6vfg8gcs/xklWBQ4uXBI+/hP8N
	zg3H/5R6ZhPIN7iJTkxOIvCiwp/kLIc0Hv6Jr/s8U06Bw==
X-Received: by 2002:a05:690c:6e8e:b0:8b4:e9d0:71ed with SMTP id 00721157ae682-8b520506d2bmr118477337b3.60.1796061790533;
        Mon, 30 Nov 2026 10:03:10 -0800 (PST)
X-Received: by 2002:a05:690c:6e8e:b0:8b4:e9d0:71ed with SMTP id
 00721157ae682-8b520506d2bmr118476717b3.60.1796061789850; Mon, 30 Nov 2026
 10:03:09 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130-work-xattr-at_fdcwd-misc-v1-0-ab8a1727f992@kernel.org> <20261130-work-xattr-at_fdcwd-misc-v1-1-ab8a1727f992@kernel.org>
In-Reply-To: <20261130-work-xattr-at_fdcwd-misc-v1-1-ab8a1727f992@kernel.org>
From: Andreas Gruenbacher <agruenba@redhat.com>
Date: Mon, 30 Nov 2026 19:02:58 +0100
X-Gm-Features: Aa3M54qBwD0VA7x001OjXWR0jL0cU4fAoyeknvXfuc2NQy1_UF8zKSbhJfPAXT4
Message-ID: <CAHc6FU6xwRYUgzojM+t0CENkwSU7n1MgVnutxuQnHLzj_Jn4iw@mail.gmail.com>
Subject: Re: [PATCH 1/4] xattr: don't route f*xattr() through the *xattrat() helpers
To: Christian Brauner <brauner@kernel.org>
Cc: linux-fsdevel@vger.kernel.org, Jan Kara <jack@suse.cz>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, =?UTF-8?Q?Christian_G=C3=B6ttsche?= <cgzones@googlemail.com>, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Mon, 30 Nov 2026 at 16:52, Christian Brauner <brauner@kernel.org> wrote:
> Commit 6140be90ec70 ("fs/xattr: add *at family syscalls") turned the
> f*xattr() system calls into *xattrat() calls with a NULL path and
> AT_EMPTY_PATH. Commit f520bed25d17 ("fs/xattr: Fix handling of AT_FDCWD
> in setxattrat(2) and getxattrat(2)") then made the helpers resolve
> AT_FDCWD with an empty path to the current working directory. So
> fsetxattr(AT_FDCWD, ...) and fgetxattr(AT_FDCWD, ...) now operate on
> the current working directory instead of failing with EBADF.
>
> Do what fchmod() and fchown() do and let the f*xattr() system calls
> resolve the file descriptor themselves. They never need a path lookup
> and the *xattrat() helpers are left to the path based system calls.
>
> Fixes: f520bed25d17 ("fs/xattr: Fix handling of AT_FDCWD in setxattrat(2) and getxattrat(2)")
> Cc: stable@vger.kernel.org # v6.15+
> Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>

Reviewd-by: Andreas Gruenbacher <agruenba@redhat.com>

> ---
>  fs/xattr.c | 61 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++-----
>  1 file changed, 56 insertions(+), 5 deletions(-)
>
> diff --git a/fs/xattr.c b/fs/xattr.c
> index 0705801a62cc5..8e7cceeb0d23c 100644
> --- a/fs/xattr.c
> +++ b/fs/xattr.c
> @@ -779,8 +779,27 @@ SYSCALL_DEFINE5(lsetxattr, const char __user *, pathname,
>  SYSCALL_DEFINE5(fsetxattr, int, fd, const char __user *, name,
>                 const void __user *,value, size_t, size, int, flags)
>  {
> -       return path_setxattrat(fd, NULL, AT_EMPTY_PATH, name,
> -                              value, size, flags);
> +       struct xattr_name kname;
> +       struct kernel_xattr_ctx ctx = {
> +               .cvalue = value,
> +               .kvalue = NULL,
> +               .size   = size,
> +               .kname  = &kname,
> +               .flags  = flags,
> +       };
> +       int error;
> +
> +       CLASS(fd, f)(fd);
> +       if (fd_empty(f))
> +               return -EBADF;
> +
> +       error = setxattr_copy(name, &ctx);
> +       if (error)
> +               return error;
> +
> +       error = file_setxattr(fd_file(f), &ctx);
> +       kvfree(ctx.kvalue);
> +       return error;
>  }
>
>  /*
> @@ -918,7 +937,24 @@ SYSCALL_DEFINE4(lgetxattr, const char __user *, pathname,
>  SYSCALL_DEFINE4(fgetxattr, int, fd, const char __user *, name,
>                 void __user *, value, size_t, size)
>  {
> -       return path_getxattrat(fd, NULL, AT_EMPTY_PATH, name, value, size);
> +       struct xattr_name kname;
> +       struct kernel_xattr_ctx ctx = {
> +               .value    = value,
> +               .size     = size,
> +               .kname    = &kname,
> +               .flags    = 0,
> +       };
> +       ssize_t error;
> +
> +       CLASS(fd, f)(fd);
> +       if (fd_empty(f))
> +               return -EBADF;
> +
> +       error = import_xattr_name(&kname, name);
> +       if (error)
> +               return error;
> +
> +       return file_getxattr(fd_file(f), &ctx);
>  }
>
>  /*
> @@ -1022,7 +1058,11 @@ SYSCALL_DEFINE3(llistxattr, const char __user *, pathname, char __user *, list,
>
>  SYSCALL_DEFINE3(flistxattr, int, fd, char __user *, list, size_t, size)
>  {
> -       return path_listxattrat(fd, NULL, AT_EMPTY_PATH, list, size);
> +       CLASS(fd, f)(fd);
> +       if (fd_empty(f))
> +               return -EBADF;
> +
> +       return file_listxattr(fd_file(f), list, size);
>  }
>
>  /*
> @@ -1117,7 +1157,18 @@ SYSCALL_DEFINE2(lremovexattr, const char __user *, pathname,
>
>  SYSCALL_DEFINE2(fremovexattr, int, fd, const char __user *, name)
>  {
> -       return path_removexattrat(fd, NULL, AT_EMPTY_PATH, name);
> +       struct xattr_name kname;
> +       int error;
> +
> +       CLASS(fd, f)(fd);
> +       if (fd_empty(f))
> +               return -EBADF;
> +
> +       error = import_xattr_name(&kname, name);
> +       if (error)
> +               return error;
> +
> +       return file_removexattr(fd_file(f), &kname);
>  }
>
>  int xattr_list_one(char **buffer, ssize_t *remaining_size, const char *name)
>
> --
> 2.53.0
>
