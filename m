Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797543593;
	b=c9bclMAB/gZjsaASsjbIvOuOHAv0rrdLGAEkib34yuA17ELyThSIJnIVncD/mtZpvPJn
	 WrR29vRho4oPbtwUo2Zn1VkEmn9U4cCt2rKKrZo+kUeFZxZntxnz8uMcajSMxjKYNTGcd
	 xf37paor/1BRWw2txitGKpfqEAux40bkwQYO6sYy+uQR2xlpw3bKrSeVBO4FHbwCMtHtF
	 3kdy5gGfDQiuksSzOgL+GrJva+hvpj4HdPcqmt2YChmNe/lZleb81UXEdv6gX4+6Cj2bc
	 VWBQQn44TceMhSWVSMe1VH9rjyAasw3lGaXhD5nFfiTtZcUK3gZvcrZ74TQFxTyBg1g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797543593;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=rmGzE9KcFIm6hi4L62yKQH4PlftmHfnZDTb+Giv0Gfc=;
	b=P5S13s9jCFTvbppvVzn/DwjHOiSh2IygANPTK1hsq7jYg4uI6EcaOz6hOsk3uMhb+gqK
	 OQLh0w9CqCwbFeXcV92fnl2iDvqmF5YCBUY3Dknjm3dDzTlrzXjgp5f1ijKzV7Xr0d2+e
	 +aQDw8m4qhhzHtuqjpsgkd6Lo5wzVsPuG2HTRWkL6EmPLiGmW4ivlRhXBRHQTBmSzdt0N
	 iLap0dSWaPWDb7ESjJGgDG1bAOlNaWZgIf0ctHrD9CEOqHscGaBvMcq9v2BqsjNnaOQcO
	 3Soy34QkVjD3MRWW2gMDB+QLzeoVkZPgRWBnCi1OiRNtGU8aJCziqTpBCqqjTiz1kAw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=dklNs9Mi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02F58606A31D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 21:39:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02F58606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=dklNs9Mi
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-498f5fa4f70so932720f8f.0
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 13:39:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797543591; cv=none;
        d=google.com; s=arc-20260327;
        b=EpiwN+ttQYo6sJuPnvwZhCChNOlZQST0N4fVQEHhcjto6TolReF0KuOCNXcfwoZdsc
         xbapYXHkwe0Skf/MCMkryVQ0/NXrepVvq+/ijNZu8T+x9SvzT1mHm851ENEAShe6VmII
         4hONyVhr1fLVl6zQw5oHGwh3hnMZmN1d/ZncTBDC7Z7fZktUwploY9r3YbI5hBi3AS03
         qsa7AbDxZ8oZQjdXZcHV3ObghiRjy8g0vfo8Yw52mANrcdXwDRpfDcWOjgeGjNhw1l/+
         1cPvRvb66lbQX2fZpfsu9Xd52ynZwq7s2YaBxZKny6vWK7ekWqiNFXeTPCWTr3Md8DQj
         wb1A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=rmGzE9KcFIm6hi4L62yKQH4PlftmHfnZDTb+Giv0Gfc=;
        fh=1Y39FNpXLF32adGjRMyqKn1gWJBtsKBiq5l3hGV9WAY=;
        b=hQh/ye/nwLYnWvAVb7wRQgJLVnP4DyL5m+XA8iggk4M101NqoSp3avsK6bHjTVxAzQ
         lXgbOnwhTL5XDgQixDcknsaTJ04whbCXFpLoUkToRQr4/45uCz7FCr1DhW3XZiuOEXOd
         gj1Q4sM0rM9ZsdY7wiS6mHoZoDiWrwJpypuKWm+TBRumG5tbfHEU1EHFX6rtiihu7puC
         MQBCHXMozvVXtSk24QZixPn75zLBUcLzkaVnnOgBfi0bBb9ISQb+zOweLpB/ECn9O5MR
         gXXXtkP2mvH/cvx3l/98qmKqWksyyL3+D7813yib+pNknxl0jpPty2gcB3ykzJ0Pv7Fi
         dzMA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797543591; x=1798148391; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rmGzE9KcFIm6hi4L62yKQH4PlftmHfnZDTb+Giv0Gfc=;
        b=dklNs9MiK74gehnz9rvegpxdVNhWTvhYx98rDbubZ7qeINKUYTxAudz7UFrvgGUES0
         NpF4DgDrqDex1Zl+5aVqxZy+TPVhTYTIB1z6KHKI85okqV8g/+t7F1jX1zYZGfbDkpz/
         E9IXyDYHYBquX6/75G4H0qNDZuye86usSecLuBmOI/aELSpZo0l4B85a1xw1mavE311m
         kETFumDO/0OxX1J1Ntxp8IpAS3+7taHR4OOirtg1xkdm1H5yW4mLQhep3Rd6xFK8XJE/
         Ts5VIQgwUFSp15ypnUj/8SQD+va9AtPqCKwUdj5BWDirWnwQbRiiAH25pvKB9dJnV+TW
         B1mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797543591; x=1798148391;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rmGzE9KcFIm6hi4L62yKQH4PlftmHfnZDTb+Giv0Gfc=;
        b=sQKzqpS1NPhGt9oCWpb3AIzdAUtAUvPfJ9SEuGx/Ev0dWWw1K4aeafAARiVslnLsHt
         BEGFmmwhJrJUH7djcd5YNnBbJyt3nUptzYg4ORoac1XxVZlvYwka9X9ObWqbMga3OFCB
         HmRzTGngFbIbfTlyBZ78IAp3d3JxUAXg6aN3++hYzehG7eKQfSL4VGiyUI3mGgLa4th8
         S6FnijYm0disbFbPz+AnqAbk9RW7JXyzzuabpsF02Ul6Nn95r0xIyYSTpSUiISRly3R0
         AvJld5yfDcy/NbWAgN4B2WXgjLNjfXXXf+2BrbEICqOL96Ih7UkKwkbRd51Qyryqy4tO
         MSOg==
X-Forwarded-Encrypted: i=1; AL+hErHD4YkrtcZfgL3Tw9vSxTDSuSaUyFYhaOASmuF3RGIjnlJB731gQLyKd8a0CufvILIo49pJKtg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGOMTKPov4t3syE5bOyULacmFG4Qi3xX5Byhi3J/R3fBEB2AuYD
	vKzTuWb3h1hCxL5YODVqYGzN6u4+O6u/0AcLf4OMNn+2ZldpmOzWWsQZ9r582WP06Saxsa+U4UR
	wjYeTU7hVTefpXektzqU/8KXVEeQ0j3Ep8ZnWWYEJ
X-Gm-Gg: AZFdTZeG7vLwsV+LO+vXkIjLpCG6oEYYHQahfWQShKKn2MD5j3ENpbF+xVMnSPVr89w
	Wc5oNY2zO93DfnjfaQBpeJX8MCdBlwm3MkPoKgaPykUm4lJLVeHUZgpCNJwymMeGMoVY5A/sejs
	lB9jUd7fEWSMshUIi0cfwCGxQb9TsQoTaSSf9GJwujjdD/DXve/+8Ek5MHCIdndaTZWbMRqe3CF
	UMvx/X4MOnr5TAlsHNJKrFH66D4o2XegsQ1zVWr8ZprHsG6FBhbDijRfvLD1kIstpo7q8C3IPkg
	6E1AWXzTRBzEIn7smn5piD3JlGXjY5nRZpBqPEErV8PixivTcg36wL+Pv5FfJ60YquxFCil9+to
	j1LmVvNhvQqxuHmISZDguqeLfuDzGnxqZnW+fBTAtx7s2II9c00ot3UwjxeohjjSQHYpJh+ZCzB
	AvXOX175pG27jFwXdWLDTHh2a2w/yIUG+gTWUa1vgtgIInz0TGYxOmoEm06RCDadDblEghIw==
X-Received: by 2002:a05:6000:2dc9:b0:4ec:6361:e484 with SMTP id
 ffacd0b85a97d-4ec6361e530mr4896809f8f.25.1797543590833; Thu, 17 Dec 2026
 13:39:50 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215015244.962018-1-weihsu@google.com> <CAGsJ_4y6Ts=1RqQRWroiGrBnnk037bPJn3Fz0hbq=1Xnoq-PJg@mail.gmail.com>
In-Reply-To: <CAGsJ_4y6Ts=1RqQRWroiGrBnnk037bPJn3Fz0hbq=1Xnoq-PJg@mail.gmail.com>
From: Wei-chung Hsu <weihsu@google.com>
Date: Thu, 17 Dec 2026 13:39:38 -0800
X-Gm-Features: Aa3M54oxuucNhTq7Uo4Zu_ekl76K7PTZEadRMqwmDhjDAS4zBrjnKbDrfsU_oZY
Message-ID: <CAAaw+0UBA_4WxTEFTm1b0QEX7Svzyj7Zq_T_tnByGs6W82Cyug@mail.gmail.com>
Subject: Re: [PATCH] mm/mglru: set PG_referenced when restoring refs in lru_gen_refault()
To: Barry Song <baohua@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Yu Zhao <yuzhao@google.com>, Kairui Song <kasong@tencent.com>, 
	David Hildenbrand <david@kernel.org>, Michal Hocko <mhocko@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Lorenzo Stoakes <ljs@kernel.org>, 
	Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, 
	Wei Xu <weixugc@google.com>, Baoquan He <baoquan.he@linux.dev>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Kensuke Miyagi <kemiyagi@google.com>, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 11:55=E2=80=AFAM Barry Song <baohua@kernel.org> wro=
te:
>
> On Tue, Dec 15, 2026 at 9:52=E2=80=AFAM Wei-chung Hsu <weihsu@google.com>=
 wrote:
...
>
> Hi Wei-chung,
>
> Thanks for the patch!
>
> Have you observed any measurable performance improvements with this fix?
> Do you have any performance data from real-world workloads?
>
> Thanks,
> Barry

Hi Barry,

No isolated performance numbers for this patch alone yet.

The issue was found by code inspection while investigating premature
file-cache eviction on low-RAM (1-1.5 GB) 32-bit ARM Android devices
(running with MGLRU enabled=3D0x0001). So far, on real 6.12 hardware,
this change has only been booted and run bundled alongside other MGLRU
changes (including initial read() placement) and compared against
MGLRU disabled rather than unpatched MGLRU enabled, and broader
MGLRU-vs-classic-LRU tuning is still ongoing. In isolation on Linux
7.3, I have only run a build/boot and heavy unmapped read()/reclaim
refault stability check on 32-bit ARM QEMU (1 GB RAM, zram swap,
enabled=3D0x0001; no warnings or OOM kills), which I wouldn't cite as
performance data.

I submitted it primarily as a minimal correctness fix for the
folio_lru_refs() invariant introduced by commit 4d5d14a01e2c, where
restoring LRU_REFS_MASK without PG_referenced leaves the restored refs
count unreadable (and cleared on the next folio_mark_accessed(), which
is also hit via folio_add_lru() after commit 6cbdd9726fb5).

We can follow up with an isolated MGLRU-enabled A/B on hardware (with
vs. without this patch) -- or a small synthetic read()/refault
reproducer -- if you or Andrew would prefer measured numbers before
taking it for v7.4/stable.

Thanks,
Wei-chung
