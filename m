Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796675376;
	b=PkkWd4xObckbRqjHMXcnOS+JOHoNh0eyX/uw7aJDHo/RMogbfedaNpzMskYTGqlgCrWU
	 Wy2yAL8nGPJzOWU2a0uHVc7Jtwk7OBk0pP9B6mNNXirfp/Gs2l3JqxXuotBeYsT94KTaf
	 OcfFs7kA/9xR9ZFPMhAJqPNnodMKveqUnXPkwPJF5G8biQCHae3rkvbVy9wW21JBEOa25
	 5Zrr7cQhwKwYCyC6msKwc74y/CK0q/B0N2wjKXxgcvhCNvkYWjflJB9JTK8pXFdpzVUmZ
	 TTU33AohMDniNQ+7rzJsDpYtPLlcE6wz06exoq2ihnLf/g9EjGiOM74Fnm0Vlao9HOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796675376;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:Autocrypt:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=smPt2fe/WapexWg0OQp8pgrx/FaehIsJYS6iTRXtWZY=;
	b=1qHTbibpeHq/hV8uRDz1Du/IJqteHmL0BOQuCneYdqen3lKj0+gjQKhsChMhPaN5JPhR
	 +uHihtAcqAQfDsc+bKKTc5fSqe3oxHu0M2hYTT7NteyI3iq8Mu5xBuHyMnjypDQ+g0jix
	 3KliQOEJvwThXb3902kSwiRW+ZVrtWk+3w6cjKv3o8N8CJtDmPc2b+nJVGGgI2xKaX4go
	 o3fWIBFndmr5XoYKhcykd5K45LOiBbAUaPmbRY3PP4PESzkz127/B1/zs631eCG5akFXY
	 xqEdS1E3l1EK4ufkHoIBpaVPIPAltwbzb+H3EoMzKGdvL6qfo0+oYlhHk5vtGSkPyxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dubeyko.com;
	spf=pass smtp.mailfrom=dubeyko.com;
	dkim=pass header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=cC+adChb;
	arc=none smtp.remote-ip=74.125.224.42
Received: from mail-yx1-f42.google.com (mail-yx1-f42.google.com [74.125.224.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38599606A32D
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 20:29:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38599606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=cC+adChb
Received: by mail-yx1-f42.google.com with SMTP id 956f58d0204a3-67990a45e02so3553965d50.3
        for <stable@vger.kernel.org>; Mon, 07 Dec 2026 12:29:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dubeyko-com.20260707.gappssmtp.com; s=20260707; t=1796675374; x=1797280174; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=smPt2fe/WapexWg0OQp8pgrx/FaehIsJYS6iTRXtWZY=;
        b=cC+adChbj0D5CATesL2d6Ekk+DuMhSh6rrabiZak2fdc/q17KlH5he0Xsz4ufo6A69
         2eWlgJtD8NvI7s1FVPoy9PCsgOerZLT2KquYGMOfo7iOFOfIn5dcBkUseOuMVEo8CKPM
         uabCo4LY4uBPYR8qm1vzJmox/LOYuiQBXKKLiWGrBjSkG7duHZhxn8BKMbe4DSr1IdPX
         AbMLpQx5r/LuL6E2siZyC3SaVTrJ25jU/v5WzzWbPF9MzVfA5GJUiPgvG2a9ErFQWMcx
         2vddPlOB6kOm0WzsetSTqXl1K66/hUxWNql9SQkvTxAVxWfMWu1aUMdKQAAZvGQDlJ/4
         NrKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796675374; x=1797280174;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=smPt2fe/WapexWg0OQp8pgrx/FaehIsJYS6iTRXtWZY=;
        b=HEm4bqeqKw8rICy4nIWQBRCLZXoHk0mlYdrMf8wDJMXjL0H1popZm3VmPFvHoJpjNL
         tBIEU6BA8MoiHiZasJXokggZfe7XYsRYMoz+BvzPdYTEvys2wEwFdCn3BsQ26hs3CQrx
         4G1OMaYuk7vnKnN7md742sfBppoxbOGKyhCs8RAokL66WHEMC3LH1iEfcRLlUTS0y0ls
         rqdIp7IcJBlZl55/UedDejKqvxVF1TzBWuAFbkcVO/6FWLSV4Kc9xstpFxPhYDXxQ2WU
         PKsIiU9fGFMDlgOIbYSEnMDmrTJziwAPrUWN22vI1ifyC5hVD/aW5Srs4daiu2WAdeLd
         Mrsw==
X-Forwarded-Encrypted: i=1; AL+hErGcAye9TNcsWRdlYr2Xp8kjwZdCd+kV3AjxrclMwcO52+IhtIyUxkn9njQp2+u6iBFZJVlrgGs=@vger.kernel.org
X-Gm-Message-State: AB4q+uH6CIXVkmyDsGV0J0j+26nQVRMBh1wwOmVPOzPGYWWhfEtO9Gdw
	qWZngeubQ9gzbrlnQIU7Ap7wW9As4EZ3ia9y8vEHxi9N86xXcY+MloPmbeUkEj0Gyws=
X-Gm-Gg: AZFdTZeFwJ3E+btkxMNkJNcMXqwPHrhYVFMLaYNsS2XI0RZLh5liOfoYboybRzmPl79
	UFBuOowsg/DVUPesw5qxFqneybR5S3Q1rqSbgdBkDoTa8PK8K9W1EkDFmD3YaJYLVsdro58EdXx
	hUTfTcCYRH2WQjtczrCFkwZ5XdPM4lk+DBjgXnQYtjbhDISX/Xj30SG6DD4oj45ob/z0Dfdiofw
	olcQewEcldE380wfMNQVwK2MDF/USJpMounA4KJirRCWAwdMThRwD/S1H2/d2IP3b741v/R8CRh
	RVuPzO7wzy/8X5QhFVlgEkfXv7tm7ubeudtcIucU2YtO3sUkNjUz48aT4hu7zJ2dIsAqGYWOf52
	xjfJQxhsDqEpaidFzJitPQeJ7OlnHXUptL+r/NMZWCH8098jFAkWlWjoTZR64lP9LFORpOkwKH8
	iYVJuas6lWP3QDc3M5JZ6wCJ/cJhGvpoGnLER3IhkzdiClDZ+OuYZs5MBmN4ohTqSPzzGNMh2zD
	fdJeva0z6DgM74KC21MsoaWlHk0CwR4xRIEdutqQU1xzuOBDoeHI6rUiuWLk9QpzeWkTixsy3tO
	Dna17S+Qmvw5n5m/nPwFtcXnlV0dd21giNkWNn8vA+zGdHaP5S+nxqGKca28I5dL9WVsq1eoOc2
	Uu5U/YfqlEb4XShTTeF9ua+h6OFMgHL+YmTSSg5pUr7PJfFGygVfSZ0F4QE/6us20jS2s1qebp+
	hhclvs5kTPYMFCIQ8uaIo=
X-Received: by 2002:a05:690e:138b:b0:67d:bd3b:2887 with SMTP id 956f58d0204a3-67f6ec69dcfmr5903440d50.24.1796675374234;
        Mon, 07 Dec 2026 12:29:34 -0800 (PST)
Received: from ?IPv6:2600:1700:6476:1430:e6ca:1dec:7395:65b5? ([2600:1700:6476:1430:e6ca:1dec:7395:65b5])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67f0cd067absm5015504d50.12.2026.12.07.12.29.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 12:29:33 -0800 (PST)
Message-ID: <a227f77f67319409e39c1c97a54dfa279f8d8b2b.camel@dubeyko.com>
Subject: Re: [PATCH] nilfs2: wait for sysfs kobject release before freeing
 containers
From: Viacheslav Dubeyko <slava@dubeyko.com>
To: Ryusuke Konishi <konishi.ryusuke@gmail.com>, Yingjie Wang
	 <x-professor@outlook.com>
Cc: "linux-nilfs@vger.kernel.org" <linux-nilfs@vger.kernel.org>, 
 "linux-kernel@vger.kernel.org"
	 <linux-kernel@vger.kernel.org>, "stable@vger.kernel.org"
	 <stable@vger.kernel.org>
Date: Mon, 07 Dec 2026 12:29:32 -0800
In-Reply-To: <CAKFNMonCdOH9fPHEQZK1BbDLMcrJ_knecnOG0EyB2=7zZ9adwg@mail.gmail.com>
References: <20261207155107.3474802-1-x-professor@outlook.com>
	 <CAKFNMonCdOH9fPHEQZK1BbDLMcrJ_knecnOG0EyB2=7zZ9adwg@mail.gmail.com>
Autocrypt: addr=slava@dubeyko.com; prefer-encrypt=mutual;
 keydata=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
 NFdvziOa4FgUBC4X71upsZIoZJeii2V/Jtc3B4g==
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-9 
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Tue, 2026-12-08 at 03:30 +0900, Ryusuke Konishi wrote:
> On Tue, Dec 8, 2026 at 12:51=E2=80=AFAM Yingjie Wang wrote:
> >=20
> > nilfs_sysfs_delete_device_group() drops the five per-device sysfs
> > subgroups and the device kobject with kobject_put() and immediately
> > frees
> > nilfs->ns_dev_subgroups, after which nilfs_put_super() frees
> > the_nilfs
> > via destroy_nilfs().=C2=A0 kobject_put() does not guarantee that the
> > kobject's release callback has finished before returning: with
> > CONFIG_DEBUG_KOBJECT_RELEASE enabled, kobject_cleanup() is deferred
> > via a
> > delayed_work embedded in the kobject, and the release callbacks
> > (nilfs_*_attr_release() -> complete()) write to completion
> > structures
> > embedded in the containers being freed.
> >=20
> > As a result, unmounting a nilfs2 filesystem with
> > CONFIG_DEBUG_KOBJECT_RELEASE=3Dy triggers a slab-use-after-free when
> > the
> > embedded timers or release callbacks fire after the containers are
> > freed:
> >=20
> > =C2=A0 BUG: KASAN: slab-use-after-free in __run_timers+0xae4/0xb10
> > =C2=A0 Write of size 8 at addr ffff888104ae5590 by task swapper/0/0
> > =C2=A0 ...
> > =C2=A0 Allocated by task 83:
> > =C2=A0=C2=A0 nilfs_sysfs_create_device_group+0x7f/0x830
> > =C2=A0=C2=A0 load_nilfs+0x74a/0x1310
> > =C2=A0=C2=A0 nilfs_get_tree+0x7b8/0xf80
> > =C2=A0 Freed by task 86:
> > =C2=A0=C2=A0 kfree+0x160/0x5c0
> > =C2=A0=C2=A0 nilfs_put_super+0x8b/0x1b0
> > =C2=A0=C2=A0 generic_shutdown_super+0x168/0x4b0
> >=20
> > The same race exists in the creation error paths: a failed
> > nilfs_sysfs_create_*_group() calls kobject_put() and returns, after
> > which
> > cleanup_dev_kobject calls kobject_put(&nilfs->ns_dev_kobj) and
> > immediately frees nilfs->ns_dev_subgroups.
> >=20
> > Wait for the corresponding completion after each kobject_put()
> > before
> > freeing the containing structure, matching commit 2cb947450e0e
> > ("nilfs2:
> > fix checkpoint root lifetime on sysfs errors"), which added the
> > same
> > waits to the snapshot kobject helpers.
> >=20
> > Fixes: dd70edbde262 ("nilfs2: integrate sysfs support into driver")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Yingjie Wang <x-professor@outlook.com>
> > ---
> > =C2=A0fs/nilfs2/sysfs.c | 8 +++++++-
> > =C2=A01 file changed, 7 insertions(+), 1 deletion(-)
> >=20
> > diff --git a/fs/nilfs2/sysfs.c b/fs/nilfs2/sysfs.c
> > index 5bb74a45ad..50876541bd 100644
> > --- a/fs/nilfs2/sysfs.c
> > +++ b/fs/nilfs2/sysfs.c
> > @@ -78,13 +78,17 @@ static int
> > nilfs_sysfs_create_##name##_group(struct the_nilfs *nilfs) \
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 init_completion(kobj_unregis=
ter); \
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 err =3D kobject_init_and_add=
(kobj, &nilfs_##name##_ktype,
> > parent, \
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 #name); =
\
> > -=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 if (err) \
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 if (err) { \
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0 kobject_put(kobj); \
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0 wait_for_completion(kobj_unregister); \
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 } \
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 return err; \
> > =C2=A0} \
> > =C2=A0static void nilfs_sysfs_delete_##name##_group(struct the_nilfs
> > *nilfs) \
> > =C2=A0{ \
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 kobject_put(&nilfs->ns_##par=
ent_name##_subgroups-
> > >sg_##name##_kobj); \
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 wait_for_completion(&nilfs->ns_##=
parent_name##_subgroups->
> > \
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0 sg_##name##_kobj_unregister); \
> > =C2=A0}
> >=20
> > =C2=A0/****************************************************************=
*
> > *******
> > @@ -1055,6 +1059,7 @@ int nilfs_sysfs_create_device_group(struct
> > super_block *sb)
> >=20
> > =C2=A0cleanup_dev_kobject:
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 kobject_put(&nilfs->ns_dev_k=
obj);
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 wait_for_completion(&nilfs->ns_de=
v_kobj_unregister);
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 kfree(nilfs->ns_dev_subgroup=
s);
> >=20
> > =C2=A0failed_create_device_group:
> > @@ -1070,6 +1075,7 @@ void nilfs_sysfs_delete_device_group(struct
> > the_nilfs *nilfs)
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 nilfs_sysfs_delete_segctor_g=
roup(nilfs);
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 kobject_del(&nilfs->ns_dev_k=
obj);
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 kobject_put(&nilfs->ns_dev_k=
obj);
> > +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 wait_for_completion(&nilfs->ns_de=
v_kobj_unregister);
> > =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 kfree(nilfs->ns_dev_subgroup=
s);
> > =C2=A0}
> >=20
> >=20
> > base-commit: 4dce97c6c265544342e716e62fd24bbb232590c5
> > --
> > 2.43.0
> >=20
>=20
> Hi Yingjie,
>=20
> Thank you for the patch.=C2=A0 The changes look good to me.
>=20
> One note for future submissions: running scripts/checkpatch.pl on the
> patch reported corruption errors (such as "ERROR: patch seems to be
> corrupt (line wrapped?)").=C2=A0 To isolate the cause, I checked the raw
> message at
> https://lore.kernel.org/all/20261207155107.3474802-1-x-professor@outlook.=
com/raw
> and found that the submitted message has broken quoted-printable
> encoding (with literal "=3D0A=3D" and "=3D3D" sequences and line wraps,
> likely related to sending via outlook.com).=C2=A0 Please be careful to
> avoid
> encoding corruption in future submissions (for example, by sending
> via
> git send-email).
>=20
> Acked-by: Ryusuke Konishi <konishi.ryusuke@gmail.com>
>=20
> Hi Viacheslav,
>=20
> Could you please apply this patch directly to your nilfs2 tree?
> Note that while "git am" reconstructed a clean commit in my
> environment,
> the submitted message encoding is broken as noted above, so please be
> careful when applying it.
>=20
>=20

Applied.

I don't have/see the initial patch in my email client. Probably, it is
because of this issue.

Thanks,
Slava.
