Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796668232;
	b=wnhFATg05eV2aqdRjx5Mqen8+H+Lm2sfFeFJP56/H70uL7G93hN2dxcO76JaoFDIdwll
	 DIE+mSTnEu9WrOpFai5musq8mnN/zoRKtQBzNkLo3hSEz2wxtALbT50Ik8BFPoDGLmXjE
	 p6mkBTKN6xeKwOEy7Vi+3XJPNu5AJ/oiLDq72HM8aDbsRrVLHcVvxaZ+3Uy5i5/CoLL/A
	 /M4MeHNOVe7Xc/GnIsMHaCP3rxSi5CqWPKc77nmnNxJNxVKoD2qUyptLor+XOuTh5Toj+
	 aZ3RHLPyHTuCidfnbzsCns8m3Qaxn23u1BQvoFgEZcK4XFLtxQspmsPc9nWboZPOMXQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796668232;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Ykrs88HVW2A91wUDMl5X9n+x5P3vSOY0csHh3zJgaSM=;
	b=PzzTnJYoNkHNR+p4chPkozKWMFsmDxEfD5B4F/9/ULouYZ9nxXRusAN6QgBVKRGv3Qfb
	 SPwB3FMk+APWx+CHykEEjZXIM1DBAw9+0r3zGWDlokgYQOGMdsLWBrBVutTYM9AeITz1v
	 fYBLbQQBIHa4CDq2Z+lI0Wezy6pGVXJ74SIC5wsEjwoeai1tpSLaq9pBzKwIFOLxI46aS
	 0CnPQ6SQHz4WEo1wy/We5V3bX9EYiy0+cT5N9tVHXsFFqFEisJCfLyrmUA1ELLVYz/kh9
	 +gg3xFGd1TJrghNFE9S9YrZLnozeROGNoVhuwchMfAnA1Bf/LwcLDjWZcSr120WNyzw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LaYfDQGQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E9AB606A334
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 18:30:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E9AB606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LaYfDQGQ
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-49412eb1474so2054219f8f.3
        for <stable@vger.kernel.org>; Mon, 07 Dec 2026 10:30:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796668230; cv=none;
        d=google.com; s=arc-20260327;
        b=PXVccdaEihZ/Of4JejUaziuxtSHzrmQt2aP7Bs2W5XJZvHRvDXmgvFvU8kXBEHnwHu
         17pJBkPm3ei8COz07v6tqQPyUCVZ3PoyCiv7vI/XRDQ3rShGOLfmI/+CJZx1ZkGHqwr8
         AjBwU3Ys/V4qyBV0IWiouLjo0nQJ6jiCRXZROYfauQbKOo51l9AARuSlqBOB6B7oGJAS
         3JQFqH3Kt+sPW5SmRgo/XXwQJHgRg6Aj9geHrH0DQ1g7EVI2rQ8Srbuzhiz01/z362wW
         ztHM2boN8yOWsMPGVdu7bNY52LI+YiMW+cQBzJwb0ZBd7EuhLS4jUDgey5oLcB6P1eVB
         sZHQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Ykrs88HVW2A91wUDMl5X9n+x5P3vSOY0csHh3zJgaSM=;
        fh=0QNoMrQPNKf2v2Dp+o3sMTmtIXUq+KRa9+7E45XaHT8=;
        b=gjGq0V9j0RKMF+Cfm2CWrQbVGdK2RAk4YymLi8kY6UEiQB0vlmEa3psDhh3iM1/2b1
         Rid7kcF7moxPd4nARro5lA5atBfi8+qpxNeldRzqp10Hmo+r11HNrIQaDE85z+BydJ9o
         8diSt/qdN0S6cUhgMT9Kui2J3AreRlCyieKqYpGD635VRV6+jvPKmLfeJMsYcCOkcVLn
         GHQpYyxqqZ4LjU1bUZDjo09d0Qx/M5w13nEtQ/qdbTZjy7G3SntfIcd8QPSeszbwWP/d
         yC8XV3UTvhJ0BwfDHJxWGFaqkslcYcfXzjaU1q0VVkeGyLvykMvK91ljf/t8VxchxARG
         fcgw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796668230; x=1797273030; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Ykrs88HVW2A91wUDMl5X9n+x5P3vSOY0csHh3zJgaSM=;
        b=LaYfDQGQ3ZX+BQ3JWwW6ZN3DNkaam7ve6IiWvPtEWq8JeCnk0bBTGMOnzgKNnnTMUJ
         iBTLeVxSE1n7RTBshPtcdlKxMuSbQZhqMBW0CsCBa3xaJ9Q6OAjd5QS/9G309sewCsVI
         Cylt235Y9AW32gqBZ/pUR2V0jDZ1U1qWRR3xUjI9RWMRkVLbvZv7xjAOTYMPzArJ0V1H
         SOxzBtBySI5H2pj/jhF9wM3R0hoBAmmMUnt0DlQHazKunIdX7Wp9130BiR9R/226A3l6
         lndNmxR6gC1mzwcDDK6YstblFzxx3nDp4s5OYk9oBl7iyynHEpb1Qmd7nQlMcW3LwVQ2
         wdtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796668230; x=1797273030;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ykrs88HVW2A91wUDMl5X9n+x5P3vSOY0csHh3zJgaSM=;
        b=jPq/1YN91b59THSDlFOp7gg8QGbagT19PmVFew6XjCJA8IuCpI/IN/dEcL0oCOrqIn
         cNlpOfGmnlo7M93AFVN+N3JilETtfxYeg9JadBKVAp3qIEhj3Hx6a6hGoh+dOerWOIh5
         G+S2B1UM9V4x7DQOZgABgzVNUgFh30vRfMNU6dgvBHeNMhHrK7NiTVEvssXijhkDnNTK
         hniuj0TpFT8sLnNmvtj/SwdIVIUd8GdHF7Qh6GPuaTdyz9WYpmRrkGOQJ8BsRp43S3mq
         V2FviktCAYcCSd6mMARsL2JDYGhA7burp4UhVIMG1G78xPhex1s3eKlyhkeuz43oCks+
         Xiww==
X-Forwarded-Encrypted: i=1; AL+hErEQvwKZ8HZ22q5TbuQW8UCK8zvBjjQi/8dotVAaI8+Agkl0/QmODMC1ofGA04hs+Ak7xlXV+24=@vger.kernel.org
X-Gm-Message-State: AB4q+uH//jh2Kb/rMilN5B6CsAzdNzaKCvnFSyqxUe3xroiU2Y6S9PFN
	nY/fO0+WA0cJ9Ipo6KmuZOoTe86mTs9KIrP0XYFypgMqR36EwImdtJ2avFzOT8UaDaX4k9fw4Us
	5zBv0z/wA6MgXCNKaH3MLrcRpcF1NUEM=
X-Gm-Gg: AZFdTZflcyUWEN0r50RBDZYteWSzPW1PcT4PErMa19iLMUzYGIF1fozrfBb1QDjXnzI
	9601UZLLP9srjLwyQVfupJhVud/M29EtFvOlFJQ9uGEy9XlV0oeu7lkVMLi0+jt9QTs16T+/wnw
	O5EgYzn5v4P/38jxjx3ZlrvHco5TEJEzhIeYL2s1BAs5qLHYDsuONjScdKBkYckFQSsw9m/Qona
	sGvZXc+ZoJ3kX5tf6q1jDps0tEHeBIpMlqkdmO6wN4mAh3faGHro9Y25z1cTNMrvvZW38hLwNBV
	Ube84ilNArGbYh47mM0AzfUKBs9E6+s47Tmpxr8Slix/kD612FZPSPUVucOr2nCGcWNMl7QBwnF
	VrS5pTTlqKWxUXAVvoCnco+05vrEIYW2WMqblEQ==
X-Received: by 2002:a05:6000:184f:b0:48d:f470:6b3e with SMTP id
 ffacd0b85a97d-4d1e8dbd2efmr21979949f8f.13.1796668230221; Mon, 07 Dec 2026
 10:30:30 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207155107.3474802-1-x-professor@outlook.com>
In-Reply-To: <20261207155107.3474802-1-x-professor@outlook.com>
From: Ryusuke Konishi <konishi.ryusuke@gmail.com>
Date: Tue, 8 Dec 2026 03:30:12 +0900
X-Gm-Features: Aa3M54rO4VhzPj2CZ3KDiI8kAo4_jP_msJKiMPDhZLACc0Wmds_BuV3HmP1EQC8
Message-ID: <CAKFNMonCdOH9fPHEQZK1BbDLMcrJ_knecnOG0EyB2=7zZ9adwg@mail.gmail.com>
Subject: Re: [PATCH] nilfs2: wait for sysfs kobject release before freeing containers
To: Yingjie Wang <x-professor@outlook.com>, Viacheslav Dubeyko <slava@dubeyko.com>
Cc: "linux-nilfs@vger.kernel.org" <linux-nilfs@vger.kernel.org>, 
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, 
	"stable@vger.kernel.org" <stable@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 8, 2026 at 12:51=E2=80=AFAM Yingjie Wang wrote:
>
> nilfs_sysfs_delete_device_group() drops the five per-device sysfs
> subgroups and the device kobject with kobject_put() and immediately frees
> nilfs->ns_dev_subgroups, after which nilfs_put_super() frees the_nilfs
> via destroy_nilfs().  kobject_put() does not guarantee that the
> kobject's release callback has finished before returning: with
> CONFIG_DEBUG_KOBJECT_RELEASE enabled, kobject_cleanup() is deferred via a
> delayed_work embedded in the kobject, and the release callbacks
> (nilfs_*_attr_release() -> complete()) write to completion structures
> embedded in the containers being freed.
>
> As a result, unmounting a nilfs2 filesystem with
> CONFIG_DEBUG_KOBJECT_RELEASE=3Dy triggers a slab-use-after-free when the
> embedded timers or release callbacks fire after the containers are freed:
>
>   BUG: KASAN: slab-use-after-free in __run_timers+0xae4/0xb10
>   Write of size 8 at addr ffff888104ae5590 by task swapper/0/0
>   ...
>   Allocated by task 83:
>    nilfs_sysfs_create_device_group+0x7f/0x830
>    load_nilfs+0x74a/0x1310
>    nilfs_get_tree+0x7b8/0xf80
>   Freed by task 86:
>    kfree+0x160/0x5c0
>    nilfs_put_super+0x8b/0x1b0
>    generic_shutdown_super+0x168/0x4b0
>
> The same race exists in the creation error paths: a failed
> nilfs_sysfs_create_*_group() calls kobject_put() and returns, after which
> cleanup_dev_kobject calls kobject_put(&nilfs->ns_dev_kobj) and
> immediately frees nilfs->ns_dev_subgroups.
>
> Wait for the corresponding completion after each kobject_put() before
> freeing the containing structure, matching commit 2cb947450e0e ("nilfs2:
> fix checkpoint root lifetime on sysfs errors"), which added the same
> waits to the snapshot kobject helpers.
>
> Fixes: dd70edbde262 ("nilfs2: integrate sysfs support into driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yingjie Wang <x-professor@outlook.com>
> ---
>  fs/nilfs2/sysfs.c | 8 +++++++-
>  1 file changed, 7 insertions(+), 1 deletion(-)
>
> diff --git a/fs/nilfs2/sysfs.c b/fs/nilfs2/sysfs.c
> index 5bb74a45ad..50876541bd 100644
> --- a/fs/nilfs2/sysfs.c
> +++ b/fs/nilfs2/sysfs.c
> @@ -78,13 +78,17 @@ static int nilfs_sysfs_create_##name##_group(struct t=
he_nilfs *nilfs) \
>         init_completion(kobj_unregister); \
>         err =3D kobject_init_and_add(kobj, &nilfs_##name##_ktype, parent,=
 \
>                                     #name); \
> -       if (err) \
> +       if (err) { \
>                 kobject_put(kobj); \
> +               wait_for_completion(kobj_unregister); \
> +       } \
>         return err; \
>  } \
>  static void nilfs_sysfs_delete_##name##_group(struct the_nilfs *nilfs) \
>  { \
>         kobject_put(&nilfs->ns_##parent_name##_subgroups->sg_##name##_kob=
j); \
> +       wait_for_completion(&nilfs->ns_##parent_name##_subgroups-> \
> +                           sg_##name##_kobj_unregister); \
>  }
>
>  /***********************************************************************=
*
> @@ -1055,6 +1059,7 @@ int nilfs_sysfs_create_device_group(struct super_bl=
ock *sb)
>
>  cleanup_dev_kobject:
>         kobject_put(&nilfs->ns_dev_kobj);
> +       wait_for_completion(&nilfs->ns_dev_kobj_unregister);
>         kfree(nilfs->ns_dev_subgroups);
>
>  failed_create_device_group:
> @@ -1070,6 +1075,7 @@ void nilfs_sysfs_delete_device_group(struct the_nil=
fs *nilfs)
>         nilfs_sysfs_delete_segctor_group(nilfs);
>         kobject_del(&nilfs->ns_dev_kobj);
>         kobject_put(&nilfs->ns_dev_kobj);
> +       wait_for_completion(&nilfs->ns_dev_kobj_unregister);
>         kfree(nilfs->ns_dev_subgroups);
>  }
>
>
> base-commit: 4dce97c6c265544342e716e62fd24bbb232590c5
> --
> 2.43.0
>

Hi Yingjie,

Thank you for the patch.  The changes look good to me.

One note for future submissions: running scripts/checkpatch.pl on the
patch reported corruption errors (such as "ERROR: patch seems to be
corrupt (line wrapped?)").  To isolate the cause, I checked the raw
message at
https://lore.kernel.org/all/20261207155107.3474802-1-x-professor@outlook.co=
m/raw
and found that the submitted message has broken quoted-printable
encoding (with literal "=3D0A=3D" and "=3D3D" sequences and line wraps,
likely related to sending via outlook.com).  Please be careful to avoid
encoding corruption in future submissions (for example, by sending via
git send-email).

Acked-by: Ryusuke Konishi <konishi.ryusuke@gmail.com>

Hi Viacheslav,

Could you please apply this patch directly to your nilfs2 tree?
Note that while "git am" reconstructed a clean commit in my environment,
the submitted message encoding is broken as noted above, so please be
careful when applying it.

Thanks,
Ryusuke Konishi
