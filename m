Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796904925;
	b=dXTLaPUftoRNW9kvctNh+iQ+fG5Rg4u6KuECGMbWFg9B6e8p/AILhhFhzKq/JZF6s9QO
	 cA/Si+Ln6cMY1reipR16ZuU3xrkm3Fp4MiPkCi+982SL+DVbi4+OHj9W4C6BeaUiilcqG
	 sCuPrXurAtfjiKsLHKDJqv7agXpigDjgH1Us4fbtodZlNsCi+tSsmMZk3jnbzHS5X4b2e
	 97xBY64fu6kQmQB5Ea6Q/0NHiWwd6pj1XwnKnwZS70bCmMKCUjuAqiVprMYPlguNuRcwB
	 BcBYNR3zW2s1o62qu3dGVktiNr2opzv8bNTyBjVdULQAalberWk2PaVidnT7TqSIMSw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796904925;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=D7Cw5LjaiPk7vAO7JIBVJdv6iIvW/vI5hfmcjckT3Uk=;
	b=JvtY8ZPyYhK4XjwVXin2sT28q8kn4mQhlHN1cEj8S020Pp5UZ4ihbXwNBI+8OgXip4Uc
	 LIHJAEYPYTOCa2+mgxfT6zpCAyNU9Rdg3QIRW9EOPECIp339RnnE+B+LJtf7iYkFT/Bs5
	 0p5wtrgtJuKRJqRVjFYyphO6EUlNN7YfbU5je0C+dM2idO1O4riGYg4J9HISPtzV/ag/0
	 l8DVWlrOuF+FhQLLC1dCPCGu2FOaNhjhifMgavCxjTu6CdAlwbhVXWHcBkx84/NXjWVNL
	 0dUDA5Qrbr8Al8xDnniuTqtaNl+CiC6vRsaXNzihwotFcVGVOjX4PJxQp+Rg8PLRGtQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kyt1tR0D;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.169
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00065606A329
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 12:15:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00065606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kyt1tR0D
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-ce16016c6faso1185120a12.0
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 04:15:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796904924; cv=none;
        d=google.com; s=arc-20260327;
        b=EkpM+QU5hmsAjUWxlQPvL7toWAzcVGFJ186gF0ssMAmd1N72ve10wR1oBG1v/u2Bdm
         nWUyODiQAALV8gO85OgxkXuB9IMUHVNKVmT3V9/1oS4gji06kCuhkwjdML2ko+AcAf13
         AlTBd8qT5QlV//cpnvFNqYjjCUf1VQ/S6NPq4KDSYqlGt6KHkDR2DlaSMsSNTAPygeCL
         tXy/EEg/w48iCnU/n8rvx5iMUFoFslV/ERO4PymxdqEVaaX/xHulY12D55WsaBa9fCUl
         C5FNxbL841mkQVbnBmE+Og7dmt3rJnT7IOcKYeMTxqoOvq5YkHzXnyooJt3CeHaVExn1
         fa/Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=D7Cw5LjaiPk7vAO7JIBVJdv6iIvW/vI5hfmcjckT3Uk=;
        fh=/bJTMXzlB0odse96pW+3V7VFmTaYHVepFrYiL7kivZE=;
        b=ACi7fsSJ7tknDna3+tJJM4yMr87kqbHv1/q1jYobbn9P1l7zg5aIPyOL07ERGuODjx
         T8su3n9VMJL6bNJrxc4xuoYyVEZkeTFZffLo2iY3yq/PhTFxdqd40U01oRVVhM5HCv2e
         e4r+Ke+STuZTEnm5+Tr3XfbQDCbYAr4y0cSLatslEBv5NJOS6OXwzoDL9Ss13Ll9IoeF
         xQF1F5HFdHAqczOkR43XDyB989Zi3VPpBITknFRa+VtKC93vt0h9c6zg4atMTP4EDW+6
         JQ56HBZd6e8RTE3+eZ1P7UNg7EsMODZlwXsA8A1REhKvOnMid1neCGTkCrKpFXFeb7iW
         msUQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796904924; x=1797509724; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=D7Cw5LjaiPk7vAO7JIBVJdv6iIvW/vI5hfmcjckT3Uk=;
        b=kyt1tR0Dqk4LLtd6qQfZad4m/5SIM3KadOhETiB3pjlbsgeqH3WTnxiB21CCAd3ajO
         pn+uPvgQ0t7YmkDQMxs2RegD/gjy6ONOwOJFdoYtU96lLn7DacKPeFoLt5mDCNpp1Zwz
         NHN5dkkLeDcbqs7McCdIhih0Cb3sFDIPFfV1VGTiHfhTRNYgWZWWhUPzVAL0aRfIjc1+
         F5xaAZPoMkus15e2ZqrPeG5a6Cvyr+YgFqMrrcgS8t3W/jdYumwz4tJkg8ex6yFAeVOw
         rO//7hWZSl3UhbewkPl/CsDFthYlMXNrfqh5EuHPmFN2coXx5dB/ZtsB7QCb1LQN9Vj4
         FTrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796904924; x=1797509724;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=D7Cw5LjaiPk7vAO7JIBVJdv6iIvW/vI5hfmcjckT3Uk=;
        b=vL6Fpx7qj+nVHhTZb3DH+8sbqAqXPcCfq0NooceyJLqP8C77x8R5Y64EawaJYaJIbm
         7xuC9aEtMG5jgQdn/DEBFEzFffrMzmtWyl524g1+ztkzPPpxQmMIEspuX+jFdHH1+MV1
         wxbK5B28/WvivTnOOqulBTZhTcu7RMgxczETVas1/qqfeSUXa6rjkdCo9kjdZjg2A/Ew
         WUoeODFVP4JuNKVH6wSqYvKjxjU5VA/tCT/sr8dHSRiLtxa7iDNWsws2VMYxaJE8T0ez
         27yASC+PjoFOQGqlI/cplOhp9giskyPpPtKs9hhIQrEV8VX75Sq7o2K/TCiwBBHNmBF0
         qtbQ==
X-Forwarded-Encrypted: i=1; AL+hErHcByGCr1B4UPYEdpe73o+QKayVqzSA9uCNJUc4vc6xQLGOCaVuPTecdypKi7hTgicRH4d/DfM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHSfyLu/4P5xpdrpQaD9DIQfv5J2qgc42I32imfMGNrfkqLeqAM
	IDZdGh48SmxvW69Rilm7UkSV3vFdMV//NXOOvkqr1IkuH7jX2vAoBLH/MA2mSyDzHii1VPVoZua
	9aB+nOj0IQBWeV+xtoTNJCnjaqOjsAzc=
X-Gm-Gg: AZFdTZf2WigwwIX6VgBKj8CgsyqgFBiB9hvXAimxkxYqBDvGCoEC7Q8DtuStLIKfXy3
	nNqsyzm6ndtfj1hq/caisS4BxkW4KvG1/90lG711kmj6BDXr0jdPZoM8MyduTidjx0wLVa5teJ9
	0BDU2MGp7sdBF4BywIXRSh1sl9XyPSW+1Itf+9Vcd3I9rLdk5fdJT3FUXK8rShSh7xv2lCuGs8i
	VjPfjjb3ZegsOUjGJ9zBUzA03aTbhkf461cZZGtaeRozMRema2mvwqrhLzntD/IscVOPnsaW+yI
	YEoMGq9S2nZsrIjsDGxmYT1Bq23V05MCnYGqWUPYI9rICjwwC9KENDwC3XiHisTpCDNPi0glmLr
	sADnXULQlGYPZH4MN8I/0aPe3WWyV/6XQyw==
X-Received: by 2002:a17:90a:fc44:b0:3b5:776f:b4e8 with SMTP id
 98e67ed59e1d1-3b86f5841e6mr5919445a91.65.1796904924163; Thu, 10 Dec 2026
 04:15:24 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210111950.852198-1-studyjinhuang@gmail.com> <EC7F5601-8F53-45C9-9F1E-7531EB0048F8@linux.dev>
In-Reply-To: <EC7F5601-8F53-45C9-9F1E-7531EB0048F8@linux.dev>
From: Jin Huang <studyjinhuang@gmail.com>
Date: Thu, 10 Dec 2026 05:15:12 -0700
X-Gm-Features: Aa3M54qCkGG-j9mgRsSuILy_kw2TWQuoO5vTBdyROvpcHkZYz-DnEMypcnC_7Mc
Message-ID: <CABj7RUqjVwocgLRSTZ0qqaU8FjdyhyNnxsvPJm2ya5Pvy_VxJA@mail.gmail.com>
Subject: Re: [PATCH] hugetlbfs: fix stale i_mode in hugetlbfs_destroy_inode tracepoint
To: Muchun Song <muchun.song@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>, Oscar Salvador <osalvador@kernel.org>, 
	David Hildenbrand <david@kernel.org>, Hongbo Li <lihongbo22@huawei.com>, 
	Christian Brauner <brauner@kernel.org>, linux-mm@kvack.org, Sashiko <sashiko-bot@kernel.org>, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Understood. Thanks for the review and the ack.



On Thu, Dec 10, 2026 at 4:55=E2=80=AFAM Muchun Song <muchun.song@linux.dev>=
 wrote:
>
>
>
> > On Dec 10, 2026, at 19:19, Jin Huang <studyjinhuang@gmail.com> wrote:
> >
> > If security_inode_alloc() fails in inode_init_always(), e.g. because
> > the LSM inode blob cannot be allocated, alloc_inode() passes the inode
> > straight to ->destroy_inode().  hugetlbfs_destroy_inode() then emits
> > the hugetlbfs_destroy_inode event, which records i_mode, but nothing
> > has set i_mode yet: hugetlbfs_get_inode() sets it only after
> > new_inode() returns, and inode_init_always() does not reset it.  The
> > event thus reports the mode of the hugetlbfs inode that last used the
> > slab object, next to ino 0:
> >
> >  hugetlbfs_destroy_inode: dev 0,62 ino 0 mode 0100751 size 0 nlink 1 ..=
.
> >
> > Zero i_mode in hugetlbfs_alloc_inode(), as xfs_inode_alloc() does.
> >
> > Fixes: 014ad7c42a69 ("hugetlbfs: use tracepoints in hugetlbfs functions=
.")
> > Reported-by: Sashiko <sashiko-bot@kernel.org>
> > Closes: https://sashiko.dev/#/bug/linux-e475efcf-eddb-4811-8c0f-aa346aa=
e02fc
> > Cc: stable@vger.kernel.org
>
> When to Add Cc: stable?
>
> Must fix a real and critical bug: For example, causing oops, hangs, data
> corruption, genuine security issues, build errors, or hardware quirks,
> among others.
>
> This fix doesn't meet the requirements for CC Stable since it's just a de=
bug
> info.
>
> > Signed-off-by: Jin Huang <studyjinhuang@gmail.com>
> > ---
> >
> > Reproduced on 07aa4b02beee without kernel changes (x86_64 virtme-ng
> > guest, Landlock enabled, slab_nomerge): after hugetlbfs inodes of mode
> > 0751 are freed, failslab fails the next lsm_inode_cache allocation of
> > the test task (cache-filter, task-filter, ignore-gfp-wait=3DN), so the
> > following file creation fails with ENOSPC.  The event reported
> > "ino 0 mode 0100751" without this patch and "ino 0 mode 00" with it.
> > The normal create/remove path still records the right modes, and the
> > hugetlb mm selftests and the memfd hugetlbfs tests pass.
> >
> > On this path the event also records stale seals.  "hugetlbfs: zero all
> > hugetlbfs-specific fields of new inodes" [1], now in mm-unstable, fixes
> > those but leaves i_mode stale.  Both patches add a line at the same spo=
t
> > in hugetlbfs_alloc_inode(); with both lines kept, the same test on
> > mm-unstable reports "ino 0 mode 00 ... seals 0".
> >
> > [1] https://lore.kernel.org/20261208-hugetlb_fixes_2-v3-22-c58829b0625c=
@kernel.org
> >
> > Tool use: the analysis of the report, the fix, this changelog and the
> > tests above were done with an AI coding assistant (Claude Opus 5.5 in
> > Claude Code).
>
> Using AI tools is not a problem at all. Please make sure to check this be=
fore
> sending it.
>
> >
> > fs/hugetlbfs/inode.c | 1 +
> > 1 file changed, 1 insertion(+)
> >
> > diff --git a/fs/hugetlbfs/inode.c b/fs/hugetlbfs/inode.c
> > index f83c85caf874..7425aa662390 100644
> > --- a/fs/hugetlbfs/inode.c
> > +++ b/fs/hugetlbfs/inode.c
> > @@ -1194,6 +1194,7 @@ static struct inode *hugetlbfs_alloc_inode(struct=
 super_block *sb)
> >               hugetlbfs_inc_free_inodes(sbinfo);
> >               return NULL;
> >       }
> > +     p->vfs_inode.i_mode =3D 0;
>
> LGTM.
>
> Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>
>
> Thanks.
>
> >       return &p->vfs_inode;
> > }
> >
> > --
> > 2.43.0
> >
>


--=20
Thank You
Best
Jin Huang
