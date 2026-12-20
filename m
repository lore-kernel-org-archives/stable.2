Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.135
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797751850;
	b=ygJmUKG+gfZ97FAm+uiOZEw5LQ9A8FC9AvC0qxaeqaIZ5dRd1cTokUb/dBZH42l92KEg
	 1SNve+kp0dIkj8s0A338tigzrnYsGGBTqvPk3Xq4ygFuEM0xEXWByPQ/kGZ0HwEylaaF0
	 K0XTYnyedt4W4+8zshMyDNbypqTQJuPaUcShJ/tY6XaL1RhUroMcxBD/DgYbXcrFVN64G
	 0a6gAVJhZ7615RRKQ/gexEKCKxNRFnVQeLY7CrkUCL/V6KGh2H6OwIAqVwXxt4ykikT34
	 GUhhwvHi3cTpjXDSzNhPnIagPgh8dzbfgjQcC8nIDH6edgmRSlkltmDLioLmatuKVNw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797751850;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=B4lkRTpcZzHBzibuMqL3oSfwSrVklSaeOB/FaFCH/do=;
	b=ZHLKq11fwsXCKTFYybznP7p13NXIcaO1DHTu5ev6f2aN/8mTUyCHJj/A33zYIkgFJCRW
	 igcGKBDIFdD8V63/O5W9p6Vdw8e33fYuqT4bgFEDLCY8wy4pWKBiM76n9etEfjuh4QKuO
	 Mttd9NG60kYL7PsPfCtlaZFAuR72sCRHbcx7QXmyAdbpgFGFS8Mas79xZWqguME2q9RAk
	 WO5Hl58rYrc+vqp8HWNqiAz8dbCocs4rGffhsV5xMVXVuB8xGbPXEOMSdF07TmdqFC+xO
	 Zxwc5DCmhpDwi/OhfZWXdN9vcnAtbSpfigYRmvc8AQMrUQhFvDw0G4XEyS2TZE3TpPQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pWKr1jiD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.135
Received: from mail-yx2-f7.google.com (mail-yx2-f7.google.com [74.125.224.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CCAF606A32F
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 07:30:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5CCAF606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pWKr1jiD
Received: by mail-yx2-f7.google.com with SMTP id 00721157ae682-8b7eaa6aad2so8770727b3.0
        for <stable@vger.kernel.org>; Sat, 19 Dec 2026 23:30:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797751849; cv=none;
        d=google.com; s=arc-20260327;
        b=kw8qCdrThYqkh7v+RqN3bBMoIcqf4NQoYJvjIljxqcqSr3khr3a47QvqbmnvfX1x9/
         89hYyqwmfAN0JDY98in41d9sv9bq2xLlnh68iTM+ezjKvrjQZTLruvqFP9NEQOjsXa3p
         GlWBIQtELRb0XaqhM3RcjE4U/ufSqO6DvLE94d0glQKO0rF1cCFayduPWLw1biaQcYEG
         ISP3VRPqcnqyleeCLIHeOgCjJN18B2B/9mAkRs3RZIjCiFXqMonCQy839dihDbCMUD3V
         5+jwgpKXWS6U2KxUIcfedJACGBiHItJhUPPqibQXvwuRF6E9q/c/Om07ZIAfJm8YxfD0
         c/lA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=B4lkRTpcZzHBzibuMqL3oSfwSrVklSaeOB/FaFCH/do=;
        fh=r974u6QFAdCM4LxAblQlwLndWC3ZYFYeYKlFemUEHS8=;
        b=KnbkWXk2wgBH4YpqlEiyrsJ75HQdYImMmmSh7wt/LZzjB42R94ThZMdXLYMLULZzaN
         N6oV942xYBJwhoPvCYFkp64POt0e3K+Q9n9F5gt2Bb9kfEP2Ammys2t2bTkRyEm7DR6D
         PFD0L0vxpZPRm5PN2usJioMsmDvW2WQ4TMwvuHGZ/nKqubhPqeuSxZQmmiRYRgWHHS4l
         OajkB/K5CLE5kH+IG4OmuGVvLkwBPtkdHSUmgTNBFFlyWOcxeo8H2FwBJnllExx8l0gH
         fRL0NuJFOFAVO0PFIS3eoIg9PXn7A7D1ohsxtD2502zuppz1Kc/OHPZzDbyF0qj9r50i
         7QsQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797751849; x=1798356649; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=B4lkRTpcZzHBzibuMqL3oSfwSrVklSaeOB/FaFCH/do=;
        b=pWKr1jiD2bxGq4KAMNjQeRRSWPPb9BJXelQZw4Gg2yIsudRO71NsR9gCnMrzXMlyCm
         9A4lCWTVBKaXkExYweB6WsH40WTB6HFC+lmBfm9nWDAKLxmVoCNEOupO2CzxUyEt33Bl
         CykYJzIW70J2KzIIyQjBHHmCyuC3oW0C5s/xMzwtToKJnjVLc1M0kljjqgcmI2zh7F0R
         HwnFIaB2dZffyJh2J6A8QtpYng6JHsZP93xvcRfLRQafabP4tgekjIeSRTTC6+J7ncIu
         dSuqK3RiFKtZOFsRXa3S/eUkQtmn1hUs+94zWt/YDpC3gXplxSP62tBsEqmqy40Hx3z4
         QHDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797751849; x=1798356649;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=B4lkRTpcZzHBzibuMqL3oSfwSrVklSaeOB/FaFCH/do=;
        b=dxwOJYZGpA5FCPnzKHyWOXwBh79R4/22G/vpX2b+DYrsT7d6Aq57QLaxeWO0BnQ4j6
         Rvt8Gw/zORy4hfPliARgDGUGlRwYI6sc+XHpduHz9vipFBuPUBpLXX3vCVPz/ch6C87Q
         +X8T60/oTPKDN0900dU2cTqm23pgDoaodtiNdsP62PVSZTnPrnyx4Y5r3/bXk/RsrXRD
         9GSm+MhRGqAwdFbZvEfC9xvOcvx6UDMB7RB4IXZxiFL261fTuHAx8FuiYtzePPGQc0qF
         WRtq7Opkaw2DdD5H8xbg7X5vD6DqbSjyZg9EqSOk/cbh8LJPDg+qw5GH0OtwTz0Bhsd2
         rMeg==
X-Forwarded-Encrypted: i=1; AL+hErEjq+ENlVGG9YsYJVVOC0MB2Ihr0bmsAzkjbDsJsrFozBcwNl4FOtP62pw/suWIwjN9AnimNVE=@vger.kernel.org
X-Gm-Message-State: AB4q+uH+BT6HvxdfS4OCS+iRnkKjIi7jTpxAdCaLy3nkGu7SqJkivawD
	RGwTrA9Tq6l82KnU/MJBc85FaJ9KDzNaP41xtnlpS7HFeKWK/9NL8RQwxAKMdplClGTSIsOQxbp
	Q4Ini15z6H7bVWr8MMDuTPbO6ynv2VBw=
X-Gm-Gg: AZFdTZeObQMAMf9+3N3Uo+8MJhbg0MkoVssd9bR/nzCWLIC6Y+h/EEmA9MK5qvar4Yt
	kXMIpWVf7hMsEFgT+g3xQYUNI9m6bAaxoC+vaKJsWcYFKcilUIz9apwsyyNASgy8zjnOHJG3H1U
	rYgL05A4ue0v2JsvqXOSyBfkJqwn9bl28Ma3rpvEMzf31YzHqnoy4ZNwOcikDTFAHnnHuklsnoz
	8iySo+9Z94mUXYXyHwKlHHMW1tzv17SyJSdixtPpk98z2CIa1k8adaXDbCtz6kAWo3c3MJg1rRf
	WJvnYN4ccLk6ySOv4xl/oDnplToppAkN1+xqs1M4FujC9LtuTA7aveCcKqMmeALm3j04ztrj5YR
	C8g96Dk+1g2G7hBCOXmpd/MW6ErBvDC7nAdmRVZdIlWGSUZOv2H1AsRB8HQk=
X-Received: by 2002:a05:690c:4f92:b0:8b1:6e9d:5e1 with SMTP id
 00721157ae682-8b8e2d8cbecmr11118897b3.0.1797751849462; Sat, 19 Dec 2026
 23:30:49 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261219044318.3905191-1-l1za0.sec@gmail.com> <20261219061005.GC989762@ZenIV>
 <20261219102809.1340911-1-l1za0.sec@gmail.com>
In-Reply-To: <20261219102809.1340911-1-l1za0.sec@gmail.com>
From: Li Zao <l1za0.sec@gmail.com>
Date: Sun, 20 Dec 2026 15:30:36 +0800
X-Gm-Features: Aa3M54rDW6-LXUUgkM_ByT6i578GfrIlo-RdxVwywP3ZVXcu2WrQNFidoxC2Y8U
Message-ID: <CAAwbnpdhhv4yr74P6QoK1qFj4mabe8T3EPRof9Rp1N08GyUDNg@mail.gmail.com>
Subject: Re: [PATCH v2] fs: defer filesystem inode freeing after
 initialization failure
To: viro@zeniv.linux.org.uk
Cc: brauner@kernel.org, jack@suse.cz, rostedt@goodmis.org, 
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Yihe Zhang <l1zao@zju.edu.cn>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 19, 2026 at 6:28=E2=80=AFPM Haocheng Yu <l1za0.sec@gmail.com> w=
rote:
>
> A filesystem alloc_inode callback can publish its inode on an RCU
> protected list before inode_init_always() succeeds. For example, tracefs
> adds the inode to tracefs_inodes, which remount traverses under RCU.
>
> If inode_init_always() fails, alloc_inode() calls the filesystem's
> destroy_inode callback to unlink the inode, but then invokes i_callback()
> synchronously. The free_inode callback can therefore free the object
> while an RCU reader still holds it.
>
> Use call_rcu() unconditionally at the tail of this failure path, just as
> destroy_inode() does. This also defers generic inode freeing, avoiding a
> special case on an already slow error path. Filesystems that handle
> freeing in destroy_inode without a free_inode callback still return early=
.
>
> Reported-by: Yihe Zhang <l1zao@zju.edu.cn>
> Fixes: 0b6743bd60a5 ("tracefs: Use generic inode RCU for synchronizing fr=
eeing")
> Cc: stable@vger.kernel.org
> Signed-off-by: Haocheng Yu <l1za0.sec@gmail.com>
> ---
> v2:
> - Use call_rcu() without testing ops->free_inode, as suggested by Al Viro=
.
>   Keep the failure cleanup consistent with the tail of destroy_inode().
>
>  fs/inode.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/fs/inode.c b/fs/inode.c
> --- a/fs/inode.c
> +++ b/fs/inode.c
> @@ -349,7 +349,7 @@
>                                 return NULL;
>                 }
>                 inode->free_inode =3D ops->free_inode;
> -               i_callback(&inode->i_rcu);
> +               call_rcu(&inode->i_rcu, i_callback);
>                 return NULL;
>         }
>
>
> base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
> --
> 2.43.0

Please hold off on applying this patch for now. I need to properly reproduc=
e
and verify the issue before resending it.

Sorry for the inconvenience.
