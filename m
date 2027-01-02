Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798886164;
	b=ZTijV841dFU8P7pNyIoQhDGF7HMrbycv0emeJA+TjadQnMyfIE9kL/CehY+Xjvj17tJe
	 /CORWO32fumuSsIkDrJ6XSx3BUBYcwrM3/dJGEhEMbpWrclJvjdaZx1QLMs+/Q++ugHHE
	 weUkKz8qHGvdapD4BiFWz+TZ4gza5I1aQN+P+QZyF/24AscwgeoQuyT0m7IP/MOFKqtFm
	 YNP23od284qIQaHJpy4KEGsPRN1Hb8fgMBzgIfmoZGD31Q+xMw09cQrHZUvy9lDlwrWLK
	 UaBM6Z16Lj9k19oRz+Fyz8GD3/Mn80iWqImDZXKjQisIqJawRi6H+4y/a3iPEOHUcbA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798886164;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=m88evznYz/yvBvvjvBEZ6i5JyU7sTbLWl4vW2LWqVvU=;
	b=GDyEU5lzOf25gDdgaDaFk7vcs8RZwzDd/+Yz+u2/ek0E/PvUlJX9H4ezpFU52vWJi+sd
	 G7RLWeLmc5z3YmJnCQSfJoCcv6IpQr2SnzW7Bo7Pe+yLmJ6RPUpQklwx751b0e4ih/Evq
	 D4R26N7ktdqDlxwgwUN+k2hg5tNF7rkDGUFP7GB458znowkyKTRr7q1WgBKseDJcKYnwJ
	 PbNhpA7ndmkmjj6H/gle057iDTHVTb4rkfcjYkutgnCOmBEtdSRHvvEb0/+A3boS989xp
	 VyONESHpWBHPodifccpjTaL4NNxyoYY/UxTwzgR3VJNjFIH1MOyuuNPVYlZm4NDBAAg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Tgl8pTuL;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=mC1MAsKc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18E97606A31F
	for <stable@vger.kernel.org>; Sat,  2 Jan 2027 10:36:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18E97606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Tgl8pTuL;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=mC1MAsKc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798886163;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=m88evznYz/yvBvvjvBEZ6i5JyU7sTbLWl4vW2LWqVvU=;
	b=Tgl8pTuLILz1L1dM0T9c5aoVpJsFTIerd024kS3ty6HkjShkGFPgVVnCoHAWrk2VIt3zrQ
	nk8Hmnw6P5Jkt4ChFegjdxcmL2WWIxC0tqcL4Myjbvo3h3z9A4Bn641oFfHNhloo992Ra9
	bLXRCW2ojRGtD0Xt/hKlJI/q+0YeHMA=
Received: from mail-lj1-f198.google.com (mail-lj1-f198.google.com
 [209.85.208.198]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-529-IE9FrpOgPrywk8L5QMCbtA-1; Sat, 2 Jan 2027 10:36:01 +0000
X-MC-Unique: IE9FrpOgPrywk8L5QMCbtA-1
X-Mimecast-MFC-AGG-ID: IE9FrpOgPrywk8L5QMCbtA_1798886160
Received: by mail-lj1-f198.google.com with SMTP id 38308e7fff4ca-3affa60157eso30881601fa.1
        for <stable@vger.kernel.org>; Sat, 02 Jan 2027 02:36:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798886160; cv=none;
        d=google.com; s=arc-20260327;
        b=ftHFHD/WYZkt742Nq9zrfhvSaWmkGqF/o+BFFa9DNoSUpqZLmRntTfufxXkTruU5LT
         t4T1viRGvVee0do5CYD6JZM6yefKv3cBAX9S+6lKWDR49C04sTg/7pImEjeUrxl+KnXl
         wYmz0hi7lmDVHi+eWQ/8leZN41O9dWJTxsBrPzjh1UbIUyhfDWKg7o4eB1Bc9fArBISO
         fl3S8XaHskyOz77RqHCkSyLme2fC0xDME8Nd+N3Wgp8xUYhuKR+IL8MHQOSf2oVZj7eq
         OkewXX54lU+wiFjCA4+0jMKjkr1qdznhVRH33Wo3aJcU0K95y69AeEP58HFdc7p5Z5yT
         Ngsw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=m88evznYz/yvBvvjvBEZ6i5JyU7sTbLWl4vW2LWqVvU=;
        fh=Z1ISBJm0xmm26nxfEPM/ppShZzDqdfOgOQEmgfaHJ+I=;
        b=CRf10GUb2pccFKBus5YAdCdTU5tdI6RG2DWYE0dWWft7PDXpoFzgxsjt8fQGEHF9us
         TTfkPC1nioBO6FdhTLbZ2qY/2IMJj3GkBRI3Hh4Ox+Qk/9aonxKjpvXMaH7IgkmuV2ni
         NYMLKeF+zFMU4llE0M2Sge1FClIE3+JAQ+HjFRI7WXrZzhgb8THKp/pGYmeetyHWGqyc
         Nha5YseJqhLdmDXLY8h6LXTjLF23FEQ6m/HyayVDrsEiofgPXK4ZiUKhWbMfRnKvCAv3
         9rv67nn2hjRe2z/fmw0j4BcNV+VqZlCEtgE3fZJr4LmKu4M/rFEp1IAjwh3/TjIWakjv
         Uy2Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1798886160; x=1799490960; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=m88evznYz/yvBvvjvBEZ6i5JyU7sTbLWl4vW2LWqVvU=;
        b=mC1MAsKcpvdW73SzauiiYrJ8FBBbfPeF1Iev9Wr98ZJLXktmWyC3vVcjF5gMrOTRUo
         dHkKMq97eWAuX9DNMUEePQKQhpifzCY1kB770GQzddcYYlGYACO/NVYMoQHB9+XDA6zk
         mW/RVq3+D9mjmTFFlvx+J6O39CKnLxcBh0AV8Ha44jCgn/RXL8k78auHb9iKmyxpQtZh
         QFNurC8TSFmJG9lOM1HlRq3CmsTMX3fXNkYgk561mI3/opJCphNLxw+ASmP5bnXKrv2c
         mm1kCCNFAETPVqiQSVHOiUbXsX3cZRthD2RES+LQjb0DNMosq5Mw2R3RIrS/mMf0jQlo
         xCHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798886160; x=1799490960;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=m88evznYz/yvBvvjvBEZ6i5JyU7sTbLWl4vW2LWqVvU=;
        b=1h83gxEyokXjdxtnrdQlSShVRGbIcEejrKFfIeu72CDvCFC8j6n4afcZIHfgcrCOUI
         q8zkDKnLutKhTkoN7fvjtLZ+hik4/giPTgr747uXAMycwfQe1NaXcVc7BpLBbj51RH94
         AxOqYJZBykReNBoZlaygy9Sycw932ni4xD7zpVNxCveUicHYJeuQ+Ehv6CJNQriy1Iya
         BCwzY1RL+j8BKgYnvhhq36P7ik3b4tLvrcOnoprcMSZihhxLoegSMDs1Hdvv1cfWy0oo
         oEaWy2UXRNknnF8E358Hii5Bq6KbAMj8nwiT6zZFiK7EfryKrO8gHIaGA3PR/aX/1TxI
         u7lg==
X-Forwarded-Encrypted: i=1; AL+hErF74KBf3OebcSndm6rGSvO1fLrpqmrFjQCMECr0+o60tJijDohSasbBoPxI3ZTUPzEq6/VN1IU=@vger.kernel.org
X-Gm-Message-State: AB4q+uErnJMWnTB8f5YAASnLS1eAoS3DBHQnfBLm32OBkfx34KcEN203
	iQD2iornbE0kIO1af3QVcQPoNfRD5Mo907P8kwhWUomkPf51ftP3xC1Afzx2xSv4Y2XlTIPK9Kc
	pTtLEZ4uFY8PQdILe5A1oMNTCYrTz8QwUQ7cyyUdC0szjUPH9CrnxWTF+s1LQ2AEayeiJxAIQL1
	RPPhSdzS9A837DjzuuC8VW4VIVm1plRQUs
X-Gm-Gg: AZFdTZdRPUKJCBfVoo+lHr+LtZwTFFHCWdG41iH8Z1fTKOqn4jgl2kWc2spyh3sfyZK
	EB9tmt9YCAAP4EKF4rn8ZURhh7iuG8ldwkQE6BVS+xoniO2IpBear69sVEHU42kQU2XBrbMudR+
	Ll+KqYIW++lR36tLAIGAML5MaJ/A5HrDiPgcGV+1eA8l6xmvm8SXcLmR7mriLKGHROOYk15J2VX
	MFkPW5QILNvi8ok3twe3rh0FtjRxGXR726PmJ2bIoOmoCkwsILdixVWLc96O+Jte4G+kYTEPHvB
	uKfeQ6Fy3yiTLlNa
X-Received: by 2002:ac2:4e09:0:b0:5c5:ccbe:3070 with SMTP id 2adb3069b0e04-5c5ccbe330cmr6742286e87.11.1798886160137;
        Sat, 02 Jan 2027 02:36:00 -0800 (PST)
X-Received: by 2002:ac2:4e09:0:b0:5c5:ccbe:3070 with SMTP id
 2adb3069b0e04-5c5ccbe330cmr6742284e87.11.1798886159787; Sat, 02 Jan 2027
 02:35:59 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261228171513.467827-1-sashal@kernel.org>
In-Reply-To: <20261228171513.467827-1-sashal@kernel.org>
From: Andreas Gruenbacher <agruenba@redhat.com>
Date: Sat, 2 Jan 2027 11:35:48 +0100
X-Gm-Features: Aa3M54oiIfXkOIfgN-Wcwrbzlkl8fmDZBFVZRVpSs2Ra5sKGF5hEO93qETx1MUI
Message-ID: <CAHc6FU6sQbNA+bOgj_kesy2ciTeNx4gvAS4_YgAB_2iNW0TTTg@mail.gmail.com>
Subject: Re: [PATCH 1/2] gfs2: limit the fallocate chunk by the journal size
To: Sasha Levin <sashal@kernel.org>
Cc: gfs2@lists.linux.dev, Benjamin Marzinski <bmarzins@redhat.com>, 
	David Teigland <teigland@redhat.com>, Steven Whitehouse <swhiteho@redhat.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Mon, 28 Dec 2026 at 18:15, Sasha Levin <sashal@kernel.org> wrote:
> On a filesystem with small blocks, a small journal and large resource
> groups, fallocate() of a large range fails with -EINVAL and
>
>   warning: assertion "tr->tr_reserved <= sdp->sd_jdesc->jd_blocks" failed
>
> A range just below that size is worse: the call never returns. The task
> loops in __gfs2_log_reserve(), cannot be killed and keeps the inode
> glock, and gfs2_logd spins on a CPU. With 1 KiB blocks, an 8 MiB journal
> and 2 GiB resource groups this starts at about 900 MiB.
>
> __gfs2_fallocate() allocates a chunk of up to half of the largest
> resource group in one transaction. That transaction reserves log space
> for the indirect blocks of the chunk and, for a jdata inode, for its
> data blocks, and nothing relates their number to the size of the
> journal.
>
> Limit a chunk so that these blocks come to about sd_log_thresh1, two
> fifths of the journal. That leaves room for the bitmap blocks of the
> resource group, which are part of the transaction as well.
>
> Found while analysing a report from slockdep, a static lock-order checker.
>
> Fixes: 3921120e757f ("GFS2: fallocate support")
> Cc: stable@vger.kernel.org
> Signed-off-by: Sasha Levin <sashal@kernel.org>
> ---
>  fs/gfs2/file.c | 10 ++++++++++
>  1 file changed, 10 insertions(+)
>
> diff --git a/fs/gfs2/file.c b/fs/gfs2/file.c
> index 3798ac4bce6f4..4c8971349ba85 100644
> --- a/fs/gfs2/file.c
> +++ b/fs/gfs2/file.c
> @@ -1286,6 +1286,16 @@ static long __gfs2_fallocate(struct file *file, int mode, loff_t offset, loff_t
>         bytes = sdp->sd_max_rg_data * sdp->sd_sb.sb_bsize / 2;
>         if (!bytes)
>                 bytes = UINT_MAX;
> +       /*
> +        * A chunk is allocated in a single transaction, which reserves log
> +        * space for the indirect blocks of the chunk and, for a jdata inode,
> +        * for its data blocks.  Limit the chunk so that the transaction fits
> +        * into the journal.
> +        */
> +       max_blks = atomic_read(&sdp->sd_log_thresh1);
> +       if (!gfs2_is_jdata(ip))
> +               max_blks *= sdp->sd_inptrs;
> +       bytes = min(bytes, max_blks << sdp->sd_sb.sb_bsize_shift);
>         bytes &= bsize_mask;
>         if (bytes == 0)
>                 bytes = sdp->sd_sb.sb_bsize;
>
> base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
> --
> 2.53.0

Applied, thanks.

Andreas
