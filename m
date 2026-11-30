Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796065673;
	b=CpFvkQZD7gdwBUeKrGNPruF4Ol46EPt+274jw2bZh5c1RIHGqpEM/BkOKzy+Wi+6pyej
	 qYxGRNjrUEow7q1mu2pBEbO0tu7ogj6B/j4Gzm2hIMHI/rybDyTo6a6oot1RppyzEDOY/
	 60lgNL6XFhldpPQsC0k/BxedRCuyQ8e5niQA5WHsY46M2Zacw57Ns/v3Fi1IUcBzXBcEY
	 G4e/hlFXVauRJoWWrMLDmxjCMIBgS2FQWkrtyVmrc5wv4LKDfo5YBHZRrxNSoiz/ZrNf0
	 bE9n5zev8Owh1hiicrjTpvmkBQA+LTTyCod5n9y33sJX6af1RB9acQ5b00z0SvL2IzQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796065673;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=jWNzm0xVD8BTEnq2laHMxXvSwybqfzhxcJOgeeO6zrE=;
	b=MltvjKulrN4AZkkj47o8DOvc/TWq1359i346nVjyhhuvVJGu+kXFK+1CvYuMtXgDFwe1
	 Mic6SYI1Hbx1WRrbEDEvuzFkDr6oeF856hoHYfVha9vomTzEyIY+em/sazQ5qb1MvQ3JT
	 DWxt2uitM/MlJse98yLWRQC7hhoZ2S4lOUWOm38MfBHEbN2GrNOqPLmKJZWx2jla6XRWK
	 ER4Ihj6a6KI+ntdMfztZRZn2UJHdtSaxo0iDsU3QRs2wD1NR3EQuvIwldOzj2jMsdFpK3
	 Idu8E+sothRplj2Q5hJGnGIEnrOOLpz7b48LoCBsJzPrCTWCKiXCvbbjylZVohLurEw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=ZgUnbuFo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 717B8606A320
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 19:07:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 717B8606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=ZgUnbuFo
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8a594d313a3so7101164b3a.1
        for <stable@vger.kernel.org>; Mon, 30 Nov 2026 11:07:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796065673; cv=none;
        d=google.com; s=arc-20260327;
        b=rbFJJM+fxI53UbKXgJIahHbABZJsvlIjYQOPxnTgsY93ypDoktkKeEKOnl2Pl6/MPH
         PQEt6Z8LjQQDgUZZcHvr+EGXjYxH6DJHLbo4rUcCBpWwQel9LFcNBF9SC9Q19EmrjDtw
         2ReXJZUUMC3Fh0QbZ41xNvf91+GniJ12NKg+tCQQ3yxWKW2zT4ENtlvVy5M4OF3NkhyF
         L3NkpaODdpAjHlPyqhxEUJbp7E7qsSpyz1id5oMnVHyMiExJkzJDnR4zXSiTIJeNV0w0
         CtgXMacssEpFzr3yoAGgthh36oCGkd24VWvUYw9qen6c/qExeN63J16IqTQgrROfoAi5
         8tyg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=jWNzm0xVD8BTEnq2laHMxXvSwybqfzhxcJOgeeO6zrE=;
        fh=Oh/+QGQ2tzSCtcKIhDOG3+RXZ/7n0eX3CXqcBkMU2fY=;
        b=bf7eqkoE8V6zdHi+y5/2CKXu1FkNmXmG0wmuUK4akYcsjkRSbCp6RuTqOuQuQb6ns2
         3OvjJNg+z47gNFYnboY0wsGNyXK59Go9IT912o3BNlyVQbq1i2PlcJ3uv3ED+02lUqau
         5zLHPVZuzY1T2V4laY6HPSiNTIqQqIrYJja9hmFps4Z+Kq72LsWUjvrqchbS1qSg7rWb
         mPL6Ykt+aM4FjaMVE5mIODrgt9E5/BFUg5OzlZKFQktLWgsv4HhRzamxukNAz2jmSG6W
         3tLd1jtJIxUXher5cTfDhlgGnuCLuEEw4a9AbrexkAIC1/E5YUadGaqSWyVL5spbeyai
         xOug==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1796065673; x=1796670473; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jWNzm0xVD8BTEnq2laHMxXvSwybqfzhxcJOgeeO6zrE=;
        b=ZgUnbuFoWUxSpLyYySwZZf3PI3IVnVa4p+SL4oLFWsgxzt4/2l+fC+rpqdRu7Hl+oh
         GQDBpu1HHjRTC+A5XCwlwgFElbswU9lXCvWXeaLjJejOxWl/lwnNuVAAlWlvtQ5feYgB
         VEde8ft6KFZzFLxkFY0p0wZgdO5+1M0b5UrQg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796065673; x=1796670473;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jWNzm0xVD8BTEnq2laHMxXvSwybqfzhxcJOgeeO6zrE=;
        b=vkYfEjBD4gIVimnfDkIq7cK4uxi8K0FVwJm3q4TcqoI8YfdnQgmY4Vwi8fCubedhqV
         Fqn0cWvitzWwh17gk9SkOaYUGgcnen5lrWrzBLtjZpWpCJuSY611I3tQ+hVqdxIaHWE0
         KzoqTlYeyK9I/KkS22wbSZIg2rDvING60GPDcWT/6idnpy6rErger7xSXGopH6H2LLA3
         hGyo+jf3jMwxDlLxGfZhO3mBZ44R67DEv2oTwHQuJiIKwtYjJK0UrK1pve6CL2LmAESh
         1MJ5P+woiIT7OfSrhFuOJgGAdbcEtEYIV+3ZTQXKfWEG+mZdIa0gjZVPfV19haTdc3PC
         I4+Q==
X-Forwarded-Encrypted: i=1; AL+hErF6JnLDfkRf6XlN+HqxNdh7pIwCwl3GYZXRlI89kPr98JmzogoR36+8lLUIOZWQ6LW3A45ovVI=@vger.kernel.org
X-Gm-Message-State: APuU4Z+a6SpixPbJflgmuekXHOexs73JBVJWAz6N42cmvj39BNor8rkt
	/5Lu7e46SxX5p2VGwR8BA0rjQVasKrKg3Qam+chTuW5Ee8OvdQE7l3A9RCvj9kX34jJovo9BNvv
	Rlu+mdcI8kcDIE5so+e5/L1zl6rCLAf5WK/945fY7
X-Gm-Gg: AZFdTZcOs7xeDVxkBz/bCklo7Y5qMMoNtr6LFaqL0esPHvUqKFHJ4l1s2X/eXMOdyDu
	qVwlAEDdJ3iJjWUdAD5DBItnX7WgYmCNNiscb9WCkacnyPB8/bTavNV70Y4NOn76igr3R5qPOnr
	59IBGBh29+DjsX1oL3Vzss44CU7Lm899AWntMy5s9Msl4F/DxMK2fovG/xRDjvx+kTx3R8xxK70
	cBU4Muf7cF4d6dYnjY7VbpUJGiNfhDYDZ2wwOcGZpr4SQOPvb+DptgRh52hUjI0PM4kLBlteEK9
	PKAG1qhJMkPtvTm4PRDQguKd3X2z+7BkPijUrQzn2zX3iWfrtq1o23oS0m7pvyv6Bj8WW7W6LJA
	0KrxQWqYpx3pGbHkVpMop4BQDN/pxVbmB9m5HrWUsqPYuGJh8mpjWEGuFErhzl0cUG5VTH0rAT5
	ZRcBBsIAhbGIpAgulJi4TN74jnew4CPsIc867GrbSFM75Q6D6vt6mONErtnnNvCJFdrzwRVqqa2
	WVT2dsjNA==
X-Received: by 2002:a05:6a20:5f96:b0:410:142:dde3 with SMTP id
 adf61e73a8af0-4100142e405mr3220456637.65.1796065672811; Mon, 30 Nov 2026
 11:07:52 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130123028.516696-1-jedrzej.jagielski@intel.com> <20261130123028.516696-3-jedrzej.jagielski@intel.com>
In-Reply-To: <20261130123028.516696-3-jedrzej.jagielski@intel.com>
From: Jamal Hadi Salim <jhs@mojatatu.com>
Date: Mon, 30 Nov 2026 14:07:41 -0500
X-Gm-Features: Aa3M54oAeQLnuBtvyVI7Hq6XGuhXW6it7Qec4wNIJf4MxeQtK4uJ7Nmll8csqpw
Message-ID: <CAM0EoM=py-CnAn3kCarnAHXE8ok-u2PL-jUPgFMVorv4PLvd2w@mail.gmail.com>
Subject: Re: [PATCH net v3 2/5] net/sched: cls_u32: remove erroneous refcount_inc()
To: Jedrzej Jagielski <jedrzej.jagielski@intel.com>
Cc: netdev@vger.kernel.org, anthony.l.nguyen@intel.com, kuba@kernel.org, 
	jiri@resnulli.us, edumazet@google.com, stable@vger.kernel.org, 
	Sashiko <sashiko-bot@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 7:52=E2=80=AFAM Jedrzej Jagielski
<jedrzej.jagielski@intel.com> wrote:
>
> Remove the redundant refcount_inc(&ht_old->refcnt) in the
> u32_replace_hw_knode() error path during filter update.
>
> Commit e8d3d78c19be ("net: sched: cls_u32: Undo refcount decrement in cas=
e update failed")
> added this increment to "undo" a decrement performed by u32_set_parms()
> on the original node's linked hash table but apparently this decrement
> is already balanced by u32_init_knode(), which increments the same
> refcount when cloning the original node:
>
>   u32_init_knode():        refcount_inc() on the old ht_down
>   u32_set_parms():         refcount_dec() on ht_old
>   __u32_destroy_key(new):  drops new->ht_down
>
> These cancel out, leaving the original hash table's refcount unchanged.
> The additional refcount_inc in the error path has no matching decrement,
> leaving the tc_u_hnode refcount permanently elevated by 1.  This
> prevents the hash table from ever being freed, leaking memory.
>
> __u32_destroy_key(new) already correctly drops new->ht_down's refcount
> (the new linked hash table set by u32_set_parms), so no manual refcount
> fixup is needed.
>
> This is a forward fix for currently dead code, which will be uncovered
> by the upcoming patch "net/sched: cls_u32: feed u32_replace_hw_knode()
> with correct set of flags".
>
> Fixes: e8d3d78c19be ("net: sched: cls_u32: Undo refcount decrement in cas=
e update failed")
> Cc: stable@vger.kernel.org
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://sashiko.dev/#/patchset/20260807100356.1083774-1-jedrzej.j=
agielski%40intel.com
> Signed-off-by: Jedrzej Jagielski <jedrzej.jagielski@intel.com>

Reviewed-by: Jamal Hadi Salim <jhs@mojatatu.com>

cheers,
jamal
> ---
>  net/sched/cls_u32.c | 8 --------
>  1 file changed, 8 deletions(-)
>
> diff --git a/net/sched/cls_u32.c b/net/sched/cls_u32.c
> index c544c8e4e876..ae1b6476f921 100644
> --- a/net/sched/cls_u32.c
> +++ b/net/sched/cls_u32.c
> @@ -954,14 +954,6 @@ static int u32_change(struct net *net, struct sk_buf=
f *in_skb,
>                 err =3D u32_replace_hw_knode(tp, new, flags, extack);
>                 if (err) {
>                         u32_unbind_filter(tp, new, tb);
> -
> -                       if (tb[TCA_U32_LINK]) {
> -                               struct tc_u_hnode *ht_old;
> -
> -                               ht_old =3D rtnl_dereference(n->ht_down);
> -                               if (ht_old)
> -                                       refcount_inc(&ht_old->refcnt);
> -                       }
>                         __u32_destroy_key(new);
>                         return err;
>                 }
> --
> 2.31.1
>
