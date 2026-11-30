Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796005559;
	b=wYPSqZuF0WT5QFoAUmpH4h/QIgbYcs3uP9VUrids5wyZxPvVhBVyPIXgWzCrRe0BUSCp
	 du2t/12FW4+47b+2Ka9bVGAgxEtFOs7B8EEPP09XZ3kaKEzOg8Pv++bZO05NMlJMhsPhM
	 ZiQMkAQdTOdHvRFlh4NsL/DIz+nRLrZONFACw6HN7kniM2p3L3csa/GkPlscrKT6g1rEF
	 Omib0fWDp3VspFyMPWrOtwVfSL5+fp5FJTgvYrfPg3FzUgHef2Mz7DJMmqqoEyfpnoNFr
	 qbWVv3QZVNpmPmMtxE5i6DLt0raur6z4iYhl6udbOM9WM6m3MgSXepV5nY/bZ/9MHzA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796005559;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=fqjICWxpAWmn9q5uebEl4XzsC7OdLQ5+LuBgAOMjjY8=;
	b=j5XkxwEwrGjaKegQPG91EdjNz/k4S52/jiA8AbGnwgxv/GFleCFJiZ4Y7Bth9mL+2syE
	 i2o61UKm9NjoqKeZnsVovi30ZZocBkMl8WiBXsgFUx4WrlQJYNf7rSnYfLttp82ZHxwSQ
	 P1YlZ1E0dims7raegopqri0ywi9F+pqnldsYHSl0skKLnjyDS3yR0DF5D6NLwug8syJGW
	 JP21pg4WTJL1c0O23odUkUAVSzr2a5NaXg9GniRZDzE5YVktUIt+SNlrPj2iAgvuVsKKY
	 AKt3gY+ATJfjZ6yGo4U1rSbc4VLhK9271bn+jnnKeMa6QwFzpb5DegK7vM/sBeXQSDw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=mqahIGbz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48564606A31D
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 02:25:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48564606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=mqahIGbz
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6b87a92c17eso13959281a12.3
        for <stable@vger.kernel.org>; Sun, 29 Nov 2026 18:25:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796005556; cv=none;
        d=google.com; s=arc-20260327;
        b=a3856c3MEqG3DnRJgM1tC5Ez8tQukPZDR+UR7l72YcTweyFxdz/KtRWK5PFa+/FbMO
         WG2SIMljlwmfUy3bNWsgqIPBEl/BEbeFvbCMYggSiaG7BCMeFsLG8KACLo4kXtqRO3qP
         9gFyEPz3SPnbYFBWRrVqDrgKOMzDOB8vtUOBydwUVBFrhvELDO5zdVgG08eWfKoSE5E/
         4HseLYBT28hipSnsKHilhJBkpS4ePaQFB8W+OSEwkmrKVnnqwKiCF71gXiWW1JxKQfzs
         tYg90RtP1sN/lsvyzyirJx8zNryW2cQ/wrt0ef4DwY7Pq11ySvg0viUmwyJaYTEpb5Si
         jn1A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=fqjICWxpAWmn9q5uebEl4XzsC7OdLQ5+LuBgAOMjjY8=;
        fh=y2lz2O9b/jl1b+LbuO/fcaICfXg4aAFjCZs3tewRbUM=;
        b=TpuawPKzUBJSFLynfzOnieEz4cbxq56Txoc2oxbgcpIr1UzDVkLaKwC/0RJ4W0HaRj
         nnP3NA/5y4cIL9HrsFdA75fKnxPCfynbOqzoze+IP3zLdqr4ADmfqhP3o7ZWq6gshXOp
         jjK3JedUS3RwV9Od1V0YLS00nbbPRSd3yt6UQXZCDYB7t0k2NdjEP4pp6LD8U0pKQDxq
         mCF+bH0yQj0gyacDrZQp7skBi2wmUij8TPYdZi71SEaeNTnsaMzk+f3SeDOBQc12i+zc
         N76J2RMYIndVn7zUFxOOPRUUOAP9wdqQhT8cnJykcg4CjaZLAsXyxBBYA6A1lyI6KItz
         FfXA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1796005556; x=1796610356; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fqjICWxpAWmn9q5uebEl4XzsC7OdLQ5+LuBgAOMjjY8=;
        b=mqahIGbzA/bSxoy1VCismpMHxELxWDsWcx4+LC4WBxXr+qAqq9iBgqYn53hUVxsV+E
         i0pJyqyBnfHcxYiMpzOtOIXC5oryLnPXzs5cl1xdmTdfFkRq4Q17vwB/0K5zitPAe1ij
         cksSZBoRmZ2ejs1FaCrhxj1/fXVPUF68ZZWVuV1dMv/kMf7WzdGYaxSjbrnUCa/+tDnC
         C26r6M/HL7xLzLngzfWfHZLh3tNX8ZEz/hWBMMOvwB4GwXVuSEjchBPqHGG46g+Kmnbi
         eWNZUrfkq3ulFsU3oiTC7DI1mdyT0pMeWnwuWzpp3XGrQr7S7N8FDn4wqAJ7RJhZWxeg
         gjXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796005556; x=1796610356;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=fqjICWxpAWmn9q5uebEl4XzsC7OdLQ5+LuBgAOMjjY8=;
        b=URfAESucg4g6DtdG8oDKTmeLbM5IcapubBqO2jxFDST48oxAZtsDJp/MVMnuMQMp5F
         R6VJtGLl66ClqGLidLli3FMcAvEvuCq84fxvzuZnt+l6QXIIDjAiyH0uoqG4tWinRoTp
         ryuvQIFN91ISfEJfeNtykPvm6QUhxpKKAXdfMbCXOgrL43arYT4zZqs3r0cvtpTd7xq5
         7vm7vUBdqGhfnfbV7TY7BE33LPeX6bn83hblyFkN4gyerDmCe8ypVpl9AihwbBHSslB5
         moWSkHAtjv7ZO7os9KJ5dzMLhmGVgmbslvcnZZhcMHtVzi6LM181UQ1rLnKCK6KV1lLs
         Yy3w==
X-Forwarded-Encrypted: i=1; AL+hErH63HiGyvUxLwYsKuJjnM11492XiA0BTLG+I34Gds2LrQ6La4xgwx49Gbg26CfQivpOe01+KKo=@vger.kernel.org
X-Gm-Message-State: APuU4Z978SkMEZDtos7QGuDhOgJYwE3rvC7O/GL5ssTQmsaNUKhi9YAk
	UGiWtRpvxUnTIEW38hlVVtyZDafDxmo3k6QEc9qWorLRp3MkwL/osUwW7khnqv3HVcV/WWJ6Fiy
	4rsPRzfhqFVM3+YEYkIwf1z6PzIaPQGZnb7SbI35VG6Vev+N2wFU0tb4UVg==
X-Gm-Gg: AZFdTZdtubSMHGRcuRNVY+BkdrKOnSXpJFBwU2X0pWHMB+zfGL7Yo4DEfTo0+ufP+Yw
	G5FpTX0qqLtC0WB4q3Jw7Qrrh+F+EFhzfudMxiw93TTXyr3pAV7xNTTZj3kG5jnKefjx0nuu+CP
	boBQxEUrySb4u8GFyu1KqDs04hGmmP7A4aYdGwQ0flO59BLdt1idVxAZphHyLzi51xourC7SjiM
	+8mYr6QwdQsRMbzKrsKQDI9A06ezwB2qqqE1r3K9rqzRZ+BY+pwA1Xp49kaLMofGzvAMM2JdL19
	VfE+ghC7I0GHasAMbhCiz0/UESDINWMsST+wYrz22EtJeV4NYZdJFPyNXWrwi8lPh6alSahX48f
	0NHf1UWzvofA49xll29xG2/xM0fOVl4qQjsNxSYNGy3oilkM5hFBiw1HLZi0wXxL1XNwgOvMCsm
	TXD7x/go41s8kJq6TvFGMYWW+Vfbg=
X-Received: by 2002:a05:6402:42d6:b0:6bb:3e3f:2cc5 with SMTP id
 4fb4d7f45d1cf-6bb3e3f2f7dmr10946830a12.3.1796005556271; Sun, 29 Nov 2026
 18:25:56 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261116103502.20414-1-hdthky0@gmail.com>
In-Reply-To: <20261116103502.20414-1-hdthky0@gmail.com>
From: Xiubo Li <xiubo.li@clyso.com>
Date: Mon, 30 Nov 2026 04:25:44 +0200
X-Gm-Features: Aa3M54rNff4sG84v2XAhUZYf2J8_A_oIVcRcWwKYBiDfQltfXeLOdeXjPQlIk7g
Message-ID: <CAOJNxRLf0xqppMtGhmnzp+SdZSAV5w7fsTq8EURuuk_H19rjkA@mail.gmail.com>
Subject: Re: [PATCH] libceph: don't reuse a middle buffer that is too small
To: Xingyuan Mo <hdthky0@gmail.com>
Cc: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
	Viacheslav Dubeyko <slava@dubeyko.com>, 
	"open list:CEPH COMMON CODE (LIBCEPH)" <ceph-devel@vger.kernel.org>, open list <linux-kernel@vger.kernel.org>, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> diff --git a/net/ceph/messenger.c b/net/ceph/messenger.c
> index cc7db8c61db37..754d051fe771b 100644
> --- a/net/ceph/messenger.c
> +++ b/net/ceph/messenger.c
> @@ -2098,7 +2098,11 @@ int ceph_con_in_msg_alloc(struct ceph_connection *con,
>         }
>         memcpy(&con->in_msg->hdr, hdr, sizeof(*hdr));
>
> -       if (middle_len && !con->in_msg->middle) {
> +       if (middle_len &&
> +           (!con->in_msg->middle || middle_len > con->in_msg->middle->alloc_len)) {
> +               ceph_buffer_put(con->in_msg->middle);
> +               con->in_msg->middle = NULL;
> +

Hi Xingyuan,

Thanks for the report and the detailed analysis.

The same fix is already queued in the ceph-client testing branch:

  5d2e1e3b4ae8 ("libceph: refresh middle buffers for incoming messages")

It makes exactly the same change to ceph_con_in_msg_alloc() (the
condition is only written as "alloc_len < middle_len"), with the same
Fixes: tag and Cc: stable, so I think this one can be dropped.

For the record, I tested both versions against a fake monitor on a
KASAN kernel (7.4.0-rc2), with libceph built from testing with
5d2e1e3b4ae8 reverted ("base"), base + your patch, and testing as is:

 - msgr1 (ms_mode=legacy), two AUTH_REPLY messages with middle 64 then
   2048 and 8 then 256 bytes: base hits slab-out-of-bounds writes in
   _copy_to_iter() (Write of size 2048 / 256), same as your report;
   clean with either fix.
 - msgr2 (ms_mode=crc), MON_SUBSCRIBE_ACK messages (m_subscribe_ack
   singleton) with middle 64,2048 / 8,256 / 2048,64,4096 / 4096,0,8192:
   base triggers the WARN_ON() at messenger_v2.c:3089 in
   __handle_control() and then the same out-of-bounds write (sizes
   2048/256/4096/8192); with either fix there is no warning, no KASAN
   report and no crc error, including the shrink-then-grow sequences.

So your description of the v2 side is right too.

Thanks,
Xiubo
