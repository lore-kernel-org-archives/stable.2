Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796774307;
	b=VgAT0OQa96oZbEU+jiIxxjUhtuStlh3wvBwFXSyupIibD027005CnQxLiCH6BkjvDnr7
	 H/d0EbpX0KGkRN94LjVEo1V59qrt9WK9Wr6B5xhR2bQGl+aFJgoD4DfwVwfyi+kidFQQV
	 Z7ZWoxGZE1RQ5AxPgfrhu56Y2rNJF/UO1Hzo+rzyA0+6wRBfBcf4rDXs+xixxYhANrORD
	 wTH5ORPvL7gpHe4yEW2XSe10MbKIXuKbQHHKTW0QcG/uu348hbSdAXWuT6n/q/QlUBP+m
	 D+BVYCzr99+Mrh1KPbZjyxMeVpOXWCLcAuuCVs+PrW1m4RSzGI5gPxNl4C5v5JB5fvg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796774307;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=qmHHOvomdMpmeqs+0wsAQ6CKAu8BpK/30mDxQu/ID34=;
	b=4szGcr/MaI1Lw3PqwaCdbfEzvo0heyI7GmHpXFxchfwDHeKLoB1hgLYINq+va16f46aC
	 z40ayBc+CEbzSEj0qxy1raS+89Oji358b9cs5eWqrRciEbb0Kcx7EbYY1S3yjUp6HiWDi
	 ESO7gcdrpJaVgHf2kj8L28R2izu0VHTbWQ34Pjbks4ZGxQtoOc5g2xoLjY2JPJznbJpDm
	 RBZFLVlxKVZVbSngcfzJiluRsnPlJo59EBEEOhijDZZkHHWkZQiByUliCSo1FWUkqadM7
	 6x9puEx19hVALRtnhAYVELkCw8ZpZ0KM3viER09LQqqmO+8f9nzao6TBoo1So4hElaQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b="nBC96Nm/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B424E606A330
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 23:58:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B424E606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=nBC96Nm/
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6b88d143160so163149a12.1
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 15:58:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796774305; cv=none;
        d=google.com; s=arc-20260327;
        b=lwjZDpWN9h1TRSe1jZ+O6b8PXkuziHeBmVreVuDLW/m209IxGgeyTJWWuhFmvI1eXE
         e9bvBANj+xPKUcWV69xXnaKUr6E/5nPnBldkHnlB72KrqVlT/e2pSNzI8pRll85qqQhA
         Y5FnR0lnc4u1OoY6/S5sc2O8T+k0NDu+Ue/Ri/DzU6CnyCM9R198LrNl78kzo6aDCW3k
         8CAQJfjCTEN1iDI0qrG8T/V+Z91QeMyb1KfvxOMQqvEeXPKEuMGUQcongJCCp5CeNEEf
         poFRn0VPVCdWp1O6LVoAn1NmuwREB39f4G1UyI9cfvKXichk81B5Tld7MYQeZhOyERGI
         3yZg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=qmHHOvomdMpmeqs+0wsAQ6CKAu8BpK/30mDxQu/ID34=;
        fh=DWfVoA8q+VGLehtW7hSflHY+z81jmpGXyhkrIFRCpEc=;
        b=KjwPAF1487tZLgXX/My3yYpP2hyLx8vxwu+AhAX4pH0oz8JKjrKrhqzM6+MefEgd2W
         VhkHQY7E6Z3cM8H0OHymrlebn1cyb/hjXDhIKS0XUUDJPjob8KjBFVBh7Nc/lcNx3xI9
         oor+DbvfPS0qk1/ZvSTnDW7OLCVJ4RkdZa1CQ4XSPggFAc52scPCvfQgAt2gwpPtwLpq
         fnWcnSC7NB56CBwQz6xvfJjNsOfb8m92bBQ26N4Bo7X8YRSY0ha1JEd5KNBpngVSEKtB
         4GRjuAR05hrdps4A/JAKEYBGdok+G2/gqddu5dH/61gZsga7dNzyNw5uHEE121TEwc8z
         TK+A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1796774305; x=1797379105; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qmHHOvomdMpmeqs+0wsAQ6CKAu8BpK/30mDxQu/ID34=;
        b=nBC96Nm/CV0WaqOCijV77Gqf3ClzQ1ciOOByyj2qQwWK8aHuUrk0i9924BI1JOphGC
         QhrYzZgpkWKv6FodgLZfd8ahWqp7PGa+8atrTmvMz+UqJa9X65F8aPuvNjQSPJQoyv+q
         ZyL8jpoQ85xPbgm9pjPagkUJ9Tkllqw5K/GxS1K9xnSkDNDZ2hcoaumg7fL4v6vWykRK
         9hIo1HgUAvkAjPLAMx+A6YU698kri1VVCZCld/5AwJFGZ7gkQMm0ufe42PssgxE1F0R6
         CRO9i+WpDwdJ8qy+XOPC+1qMvDCVGG4brJTMb84pBA0e5LFIi1uAOVuIGXn+lfut96VB
         DOVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796774305; x=1797379105;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=qmHHOvomdMpmeqs+0wsAQ6CKAu8BpK/30mDxQu/ID34=;
        b=WqGWsJ95VQ4LdliTG5fNt2P0h/k6pHaagYDk93NYyYjlrTDMbBJPpc+YAhppOFEuIL
         Wq/nZscPzdCun6Ib+d5TP4qibTDz0Vd7RIKEJlHDnRPUe9ef6xesR4Q+Q1+K0lQd0Ai6
         5CGUhVKnfP3SOY1RYIc6XpO7GJY7DB55nDR/7A5Do6tbAKY8Q96lqZL0Nj4xlk5YWPm0
         /5bWrNVxYH8/wDofLaLuQ+vFcNSei8m1e7PZzT1N4wuvacEolYmw/19Eh02CZQRZXl3k
         t4P8UVwaqAYph37b7TFhUeTWAmRr5ns85BaS0XLn7OqKoP30CGfBsOjiKSMy2daOaFgS
         BLJw==
X-Forwarded-Encrypted: i=1; AL+hErHWwwS7Qu00ZeUbYDMQerC//BV8t7Aqd8lsVpvI4Tf2THq4oprhp0m85GNXF1Y2ai+mCKEtKhc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEiSOzpKRbpgjqTQbYHweK7BnjhpUBeaw8IR5xSzwi67nSggCjz
	ik1OfbGeaF75T1qvzQhmS8EiHdDsmrCL7QQrvBkt9IJxpeDK6ddZ7iPryVTPsPsl9KGjZmiakzd
	tNyaF2OP/XWUJIEQWLmH2BQBeue9UeoY5m8YfBEp1/w==
X-Gm-Gg: AZFdTZd3ucVExhuqdVff9xr9/9ECUlPn5SpRrDg22hlT3JGQDlj67ClRHI4qSF6Sk97
	mx0OglPUnGMvSWMI4S9pGAFst5yLqr6SS3o8ke4aKM2GefuIz0kslZFFhia3Op6OzU2HoqjkMdC
	QI+HzaMJBoGkuJwQOYqLoXDwfIXT8R7F3Phr1osagGkRdq/Tkm59UyklpISAdYZN7DUAqzCidk0
	kobAT7zhZpxOBbabswZw+2bJz5AIpHG0qEVGLd0gjSl46RBPp0RETgkkR0jsUmRhdBpzQ6+bgMW
	ux4Dap46UsZQ506YZaehu74zsnmuSq3EFUgMIR7ZVLvhdQAoOrvrYb7oCRpLoUtqgVdrRgeUAbA
	BlzCzxNC8wsqBpc4oFkE0ERLMPKFGjLIqsm6SDHsE2ZQ+/iSUfk6UZq248w0Gz75sapvurZ4nSD
	zf5OTdlXLssOSp3pIppcAMyS0ylBA=
X-Received: by 2002:a05:6402:5518:b0:6b7:8591:4824 with SMTP id
 4fb4d7f45d1cf-6be65ff5e04mr425002a12.37.1796774305083; Tue, 08 Dec 2026
 15:58:25 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207-b4-libceph-revoke-fixes-v1-0-9afe8acaf610@uk.ibm.com>
 <20261207-b4-libceph-revoke-fixes-v1-5-9afe8acaf610@uk.ibm.com>
 <20261208083615.2325217-1-zhuyiming@kuaishou.com> <MN0PR15MB534851D9ABFF2FFC3C48598BEC562@MN0PR15MB5348.namprd15.prod.outlook.com>
In-Reply-To: <MN0PR15MB534851D9ABFF2FFC3C48598BEC562@MN0PR15MB5348.namprd15.prod.outlook.com>
From: Xiubo Li <xiubo.li@clyso.com>
Date: Wed, 9 Dec 2026 00:58:14 +0100
X-Gm-Features: Aa3M54rSFQdrl7IioLqxH_50Viof9Pl1vY8-ku27XE_Ywq20QpN3Ts_z9qF2Wd8
Message-ID: <CAOJNxRLo6xAtZB=p9GWiew298-dAnJr6+uQjk6UntwLd29PK4Q@mail.gmail.com>
Subject: Re: [PATCH 5/8] libceph: don't receive a reply that was revoked as it
 was handed over
To: Alexander Ainscow <AAINSCOW@uk.ibm.com>
Cc: zhuyiming <zhuyiming@kuaishou.com>, 
	"ademaria@cloudflare.com" <ademaria@cloudflare.com>, Alex Markuze <amarkuze@redhat.com>, 
	"carges@cloudflare.com" <carges@cloudflare.com>, 
	"ceph-devel@vger.kernel.org" <ceph-devel@vger.kernel.org>, "idryomov@gmail.com" <idryomov@gmail.com>, 
	"jlayton@kernel.org" <jlayton@kernel.org>, 
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, "mchangir@redhat.com" <mchangir@redhat.com>, 
	"slava@dubeyko.com" <slava@dubeyko.com>, "stable@vger.kernel.org" <stable@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"

On 12/7/26 23:59, Alex Ainscow wrote:
> Let get_reply() hand the reply over with ceph_msg_hand_over(), and have
> a revoke before the connection takes it up withdraw it.

Reproduced with your delay (1 ms between alloc_msg() and mutex_lock()
in ceph_con_in_msg_alloc()), ms_mode=crc, no sparseread, 512 KiB
O_DIRECT reads, a reader killed every 30 ms: the base hit a KASAN
slab-use-after-free in __ceph_msg_data_cursor_init(), a
wild-memory-access in _copy_to_iter(), a GPF and a panic within ~95 s.
With the series: none in 58553 (crc) and 54851 (legacy) reads.

But keeping the handover state on struct ceph_msg is racy when the
request is resent to another OSD inside that window, as zhuyiming
pointed out.  I reproduced it with the whole series applied (KASAN
slab-use-after-free in ceph_msg_data_next() on osd0's connection after
the request had been resent to osd1 and completed there).  Keeping the
state on the connection fixes it.

So I'll hold my tags on this one until v2.

Thanks,
- Xiubo
