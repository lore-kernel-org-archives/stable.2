Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797237275;
	b=s+PR75qJnk/Tot38AnjxqovOMOJIoszR/iDUUDARnPjPhgWzOmXiQVITrFUOxzSrGAOE
	 YMb1NmKr4xFbhA8/PsQb4zqxDJtkiHtoFC25pqAO9D9FtJh+tJpxaZjYIB6bpU7o4tmgG
	 zNO4nhTBrAmOQSgqSqLGwSePWKNrDlAqmcenC/qnjpzEj2V+P6IqcSl1LDqZe/Hxa9pfQ
	 M0yw8QX7mfJArGPd2sFKbxYvKuzr7WNS6xxzoQUNL4Yz1T+ZIOF1F0lVWbBdvszv6x0a3
	 Pd8DTIh8oNwn8hurg7+qKh0fc27w05kDeSMO9lYRdMk9abEoG3ymn7xRcq3Q+pzamsw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797237275;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=QkBUF6HbeONPKxQmZsEaqH6elJqy0El6AmJ35sF6aIc=;
	b=Htb5Hn+WrTri3LBgrIHW5crNJNQeAghiQE9QgL3bHLcV+AtjxqDgq0mhjPvzcj28FEJd
	 WSqgCHP7IJsP8mGs5kMLIm90TzNGFc2HG4+W9CNpd+KPGPafWngC34gr/U5QIOFs3QYXI
	 ncRKfhRQkUZeSKQK2fCv2SdDGah4uboBTLVySDjx0OyKEXyKmdddhEBVssgqSumHB7T0R
	 zDKbWstOolWopclOQg7oOmLf8AYjgYhfDmoiJ+yxHltFUihXRLsvuWoDVFY3lO3ZhqVHQ
	 307LqdaNWtl6mPhpS6MSUpS/T8nt1tqn8PyBbN8sehIE+NWp/gcD2uED6s13FfYhWRQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0PWXCGIX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73520606A327
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 08:34:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73520606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0PWXCGIX
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8e9fb9ca464so646250b3a.3
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 00:34:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797237275; cv=none;
        d=google.com; s=arc-20260327;
        b=Ho9Q88nTbBaPnKzomfZVEHL8R49+72T6hBnnQ8Cq8dYLF6iOnKiOn6V+KYxgOR8adw
         fhJO4CDcDnsB/W/h2YWmdK5paxmWsH8LdWjDSh7UMv3+ZqK1l4T97RDyyBTdwSOMqGnM
         enmJ9WDCgyBJgIcXubl8ZjzaAjlhGk6zmMQGDOdYqPOSz3Cnw0TUqABPT+Py0rGnWU81
         TDoU6KBQpBUP68cS8W+F10aL4/zhp62lIYhOW4e7xlnuAjLom0G3xcjb48rvTr+mrNVW
         DpuspHwGRRpJpguay9RZmuAGfBSoM+hAb4byEpXvrxP6q7TWFV9M4xRTWTxQaZ9a77Z7
         aghA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=QkBUF6HbeONPKxQmZsEaqH6elJqy0El6AmJ35sF6aIc=;
        fh=jbiCLJHfqj12EnDCtKgL8ORjqqhVs7i6lLVt3MP5sWo=;
        b=f643MLohxLPR8hPx+30OAMd5ZhJCKlN4hyCV700G/7omzN7KTMnsy5hu68OLw5xru2
         zBIhIk2wEqUkQIcqetrroo8CvVJwzt9wxobthUt2BP6h2PP3N1UVGxTb9DW74HagDUzr
         fAtIc2jikujiFDrtuS+xK15Ym/4czDIvfGWJK9HOjtvmwYoBGfk2I/pLacCspmSwZj8E
         Y0A/BnPuuDswFdx96Da01o0D7D9vuqbGI/AUJF1blsxC5INgGcxYo+4ZPP34LL4RO99I
         mvUrSa/8DrC70HVFaVDz6ZXgbN7D/blN4nlgsUFIOGcjwmzc8uKWgqYQ9tles4ZEu6py
         Q9ew==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797237275; x=1797842075; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QkBUF6HbeONPKxQmZsEaqH6elJqy0El6AmJ35sF6aIc=;
        b=0PWXCGIXUMkxw/yJZSgafCH4z3lnxsvz4aIi7Mj+I9cK61XmTaq2G5Y6EKc39fl0i7
         4Q+xTxjfDAzyAy8E5jg7u71Ke1cnr4e/XCLl/eCa+g0o+y5VUN/eK05+Joh4dcdXNXw0
         7EYsEEo7xEtVxNoqG2Jy8ywmOcVaJd3fYBXpvjh49JWsFY7+fhLqVzBae1wuH25OPm+I
         oBKAH39PnT2jH3U3RfqeGWeabfhSkR0sz15WahonJwjmYvDPj8bw2o2PFSdmxOPGZJTU
         ZhxX9df5bKkrFD8xb2Otv53OT4EsHx0URWnLGuTLE1U3kAhOeefCO/xDqVjh0tiZXdSZ
         c55w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797237275; x=1797842075;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QkBUF6HbeONPKxQmZsEaqH6elJqy0El6AmJ35sF6aIc=;
        b=12rU/So+CEa39Lh/7EuSIHaFvpmNtFkIAYqSDB6d5RCGQcsHQSAsED3S6TrQ4Uzx90
         F6xrcjhuivd5vorD9sC2RyTioAne0fiCfeZ1fRrDToxFr58W9A3RUL8OStGSLBJXKCW2
         IdL9GLXD6mZxnVtjyCW/AXVL/hrfBzcqCbni/llTf0D1iwNuYE7O1Btdh6qYfczRi//7
         C4kzNTh/AcoXJXQ888VCAl3NwmL/AktjJOA3ftgJiUY9mEg0Cy58I71fJsxbl8mbWiWs
         MBUpxL9kKj8fX7klSHTPPXrmf1ApFX8BE/OYLD8kSpOx/qNUSNBFqpZdLTaaE5wyq6bS
         jwaQ==
X-Forwarded-Encrypted: i=1; AL+hErH0v4Tok3bti5mWpES/J/jEUMYC7ncqWj3t8HTwxYQsthCI+L1NGxkGtWc7yzdk+eYixQz4n3w=@vger.kernel.org
X-Gm-Message-State: AB4q+uEycHwec5qcW2QhqMQ8lGcFMCptAvNNLiZzXchiIM8zycCr+dYa
	2ulYIryRZMOlUu1jsoPiMX2+2VvPvINWrrbBV3QRE5DFWg67jLoOlKx+oRF+zW/SceIIADhyh10
	/uoTS3As/zPo7lFLvmSQIR46uqWg+mmc=
X-Gm-Gg: AZFdTZdiXhWZ/F6ulH4sOirSMRzybIEPh72aYFNO/CdqY0/5Ltri0GrXXh0ZtnM5mSu
	4JyOhbZnD2tcemZRT9QIiid9AbnkfMX/iJ0SWQTvGON43S0rKi8Qe530VvwZRuzfaUAbwX/BNLU
	dZKI5mdv61l4Py8agBboWf/B5RlW/05IfkdWeBXEQEbTx+aJN+8+8VLItVDpcnDyynRkflfJh89
	FpcqMunejABrL2jigl1c7nF3Yl3ju4I7BHp6ppBzMy8hapfUjMwl8DFpFWwS89zVltB7x3O8n2v
	MzfQkM9BFRoPSIfCBbfT1pn5KQLm70luRjFw8qGT0MDgQ0tppYHL1z3hTYR2kV6R+QApXgonqAu
	Ogsbv0o0kVjW6+1reSFhLAlXDuRBs3pKIOBFioryZ3B8YE8GirZHPPwGnKIA7LOX+5/3rtQ==
X-Received: by 2002:a17:90b:3901:b0:3ac:b867:81df with SMTP id
 98e67ed59e1d1-3b8ea011428mr4216707a91.39.1797237274744; Mon, 14 Dec 2026
 00:34:34 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261212091933.58467-1-baohua@kernel.org>
In-Reply-To: <20261212091933.58467-1-baohua@kernel.org>
From: Kairui Song <ryncsn@gmail.com>
Date: Mon, 14 Dec 2026 16:33:56 +0800
X-Gm-Features: Aa3M54p7pSsVjm0m6x1Ar2qc27357DBNSmxmceaiCbayh5Tln5f9Ia9EkJD9BGE
Message-ID: <CAMgjq7DztGp0Byvm_Ri8U5OkE6VaRxyx_V3A1agjQt30NzBj-A@mail.gmail.com>
Subject: Re: [PATCH] mm/mglru: reset the Bloom filter under mm_list->lock to
 avoid a memory leak
To: "Barry Song (Xiaomi)" <baohua@kernel.org>
Cc: akpm@linux-foundation.org, david@kernel.org, hannes@cmpxchg.org, 
	mhocko@kernel.org, qi.zheng@linux.dev, shakeel.butt@linux.dev, 
	axelrasmussen@google.com, yuanchu@google.com, weixugc@google.com, 
	baoquan.he@linux.dev, baolin.wang@linux.alibaba.com, yuzhao@google.com, 
	kaleshsingh@google.com, mason@kernel.org, stable@vger.kernel.org, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 12, 2026 at 5:19=E2=80=AFPM Barry Song (Xiaomi) <baohua@kernel.=
org> wrote:
>
> From: Chris Mason <mason@kernel.org>
>
> reset_bloom_filter() leaks a Bloom filter if two page table walkers race
> to allocate it for the same lruvec.
>
> iterate_mm_list() picks the first walker of an iteration under
> mm_list->lock, but that walker calls reset_bloom_filter() after dropping
> the lock. lru_gen_del_mm() can move mm_state->head back to &mm_list->fifo
> in between, which makes the next walker the first one too:
>
>     walker 1                          walker 2
>     =3D=3D=3D=3D=3D=3D=3D=3D                          =3D=3D=3D=3D=3D=3D=
=3D=3D
>     iterate_mm_list()
>       spin_lock(&mm_list->lock)
>       first =3D true
>       spin_unlock(&mm_list->lock)
>       reset_bloom_filter()
>         filters[gen] =3D=3D NULL
>                                       iterate_mm_list()
>                                         first =3D true
>                                         reset_bloom_filter()
>                                           filters[gen] =3D=3D NULL
>                                           filters[gen] =3D bitmap_zalloc(=
)
>         filters[gen] =3D bitmap_zalloc()
>
> Nothing points to walker 2's filter after that, so it is never freed.
>
> The fix used here is to call reset_bloom_filter() before dropping
> mm_list->lock.
>
> Fixes: 7f63cf2d9b9b ("mm: Multi-gen LRU: remove wait_event_killable()")
> Cc: stable@vger.kernel.org
> Signed-off-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> [Barry: Clarify the patch title to highlight the memory leak]
> Signed-off-by: Barry Song (Xiaomi) <baohua@kernel.org>
> ---
>  The patch was originally proposed by Chris and passed on to
>  Kairui and Barry by David.
>
>  mm/vmscan.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
>
> diff --git a/mm/vmscan.c b/mm/vmscan.c
> index 5f95176f7969..73ec56bdc4eb 100644
> --- a/mm/vmscan.c
> +++ b/mm/vmscan.c
> @@ -3428,11 +3428,11 @@ static bool iterate_mm_list(struct lru_gen_mm_wal=
k *walk, struct mm_struct **ite
>         if (*iter || last)
>                 reset_mm_stats(walk, last);
>
> -       spin_unlock(&mm_list->lock);
> -
>         if (mm && first)
>                 reset_bloom_filter(mm_state, walk->seq + 1);
>
> +       spin_unlock(&mm_list->lock);
> +

Hmm, the problem is, we will be allocating under mm_list->lock.

We will have:
mm_list->lock -> bitmap_zalloc() -> kmalloc_array() ->
__alloc_pages_slowpath() -> read_mems_allowed_begin() ->
__read_seqcount_begin() -> seqprop_sequence()

Here mems_allowed_seq is inited as:
seqcount_spinlock_init(&p->mems_allowed_seq, &p->alloc_lock)

And we have: SEQCOUNT_LOCKNAME(spinlock,     spinlock_t,      __SEQ_RT, spi=
n).

So it may grab alloc_lock, on RT I think.

However, we have alloc_lock -> mm_list->lock in:
mem_cgroup_lru_gen_attach() -> task_lock(task) -> lru_gen_migrate_mm()
-> lru_gen_del_mm() -> spin_lock(&mm_list->lock)

Or in kernel_clone().

So, a deadlock. Maybe keep reset_bloom_filter() outside the lock and
use cmpxchg() + bitmap_free() for the race instead?
