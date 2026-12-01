Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796132649;
	b=PoI6VsFt2kNi3aNwf2jP/Iu3UDxpL08QtLnpIPeDElWUnSNAVJYVuKGMzBG7j2aSO1po
	 WPPDScUPEggTx++p4Uehh2DirzZxIzvQm/BpjInyQI/fB+gcA1mN12C4MBH4rGqlhlLG3
	 40Xg/kISWQJLDEVHkL28Gq2X2zNCEFd0nb3iRXvu6vPJfRAVcYS027q5fkV3IVouSNA7d
	 jagc1KXrUtdTcTBSFEsvv1lYnyY2VsckqgpmJVikn5JUJkGpiiDNM4Xq5j1fsrXXXD7cP
	 VHmM/7jU1MfoRl1ZdfK4ZgW/82hT0Fp2UFGvSzrnxDoyLjUlKUiyQJFhlaMjTXI5cGg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796132649;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=m5FT0E+me0ArJRv5Fc/sEDPE6yNNgR6iwvh3eM3AEvk=;
	b=HOly+ChKfPW7sRAQHb3DX3OxH8xc4K8PxY6g6QVE1bPKrbCiTH7Om2Hfn3pfcvg1yPce
	 6f4dA5VPsBCsiaN4lcB+9xExnsj6EVDQLrMVLJnkwjy3iX46OZtM2G2BthWLJnJd3j6Ig
	 5mixhUsI6eHabl5bU0QQxqEC354fRwh1U1E2KBuQulb3GVsSXtPexRXIYn8NDNZNVJ0uE
	 vMbzmwd4Ce4xLunEc765NBKsfGPg1HasIE565Q8ISwWmRw+rT3eeyuU6Nc1liFQhGnMK2
	 jbW/Gm8WYcsYe0g4EQbr5jYFI7m0qsP+VJZHgIt9ELnv26VRO7fC4cUEMZXOP+uVsFg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=g+QG7Hfd;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=rFEEEPgD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2C1C606A33C
	for <stable@vger.kernel.org>; Tue,  1 Dec 2026 13:44:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2C1C606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=g+QG7Hfd;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=rFEEEPgD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796132644;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=m5FT0E+me0ArJRv5Fc/sEDPE6yNNgR6iwvh3eM3AEvk=;
	b=g+QG7Hfduuw09RYoV/SSho5tv3Ryvk6QHwmiA+wvCPTps/ZFiJ6KtWVRqxpIAn2njGhqNX
	9H1Fqvb71h2t+eH5lbpSIKuo92wIsfckIGfTc9GPgLBK5L2mGVLjiaL+U3Y8bYK+OJhOum
	YngZfxvlyIV6cvAHIrZ4HpBdBarq9Qo=
Received: from mail-lj1-f198.google.com (mail-lj1-f198.google.com
 [209.85.208.198]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-187-RS8OxO_PO-OnZdNO8IjEOQ-1; Tue, 1 Dec 2026 13:44:03 +0000
X-MC-Unique: RS8OxO_PO-OnZdNO8IjEOQ-1
X-Mimecast-MFC-AGG-ID: RS8OxO_PO-OnZdNO8IjEOQ_1796132642
Received: by mail-lj1-f198.google.com with SMTP id 38308e7fff4ca-3ab36a71c66so42834901fa.1
        for <stable@vger.kernel.org>; Tue, 01 Dec 2026 05:44:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796132641; cv=none;
        d=google.com; s=arc-20260327;
        b=NXifpr6dIf49cP+rF2Tu67kyF7Pd66HxwYHrVw/1iaDJdF2tFc4PV3o1KXwWjiDk10
         yEGWfPw+Z6i0idgGpD4S5R7HCg/bPzLDDiwQ0I6gaw918c6DEjqbZyl1rNkH/zwQcWIT
         r1k9LgSC8Ucs4hJO51oU1jdPNby8NYeY0GXlwBl/ayIHqFet1BPMvx5UmRfO7PtVjIUV
         mviPCTheTTkNeRTwNO8HA659zYyHSjDZEsLwx/dXi0YiR6X6tsp0+eGIdPHG0lHYdOji
         H5AgnArwfc98OpddRld1RN/SwnNZh6RW0FEzEZF052FHdSlrY1Sd8bHVgRhm5TIhVjDz
         Hcyw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=m5FT0E+me0ArJRv5Fc/sEDPE6yNNgR6iwvh3eM3AEvk=;
        fh=x2uY2OH8WvzVaq7oxMdNz6NdpuWVHDQBhuR15yyNstk=;
        b=fBpp4B8usK7NVVPKX/E5VW+B2gbUeorqiwgFW4/oGMBDPtvCAnV8LcUb2EIOWxGFHO
         bslMivxOTdNdJLwGeSVb6yZ5Rc4Z0YFVILxARU9bXOa+nkW1kW+Bds8xzm6JFIlHmtjy
         CG8U22KQECThyfn/QE3co5pJumeeMRPlu/kIcMtHtdUig8yeLM2NCVqV+jvLs9oOVUio
         DZeo4y/nHzDOufJg98GzRZPX3KLHB/a64wSi2wzGO8OrMvW5Ege1RMKgom49DNxugehW
         gl6dolLXLiaKYFVRoxuMbeIn1Mf56910/fI6padB9tjV0TPpaGmUlUSJuZh74YzOUCWn
         7D1Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796132641; x=1796737441; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=m5FT0E+me0ArJRv5Fc/sEDPE6yNNgR6iwvh3eM3AEvk=;
        b=rFEEEPgDWaK6Py5dqcj8wsioCZmiC1+rl2aU9sYPQSXhJSrwYLjV2u4guqeOENMLCX
         w8PfMJ1oaxnIcuZB6Fveib87Tg0ZWkfxnOR2QYebOOJuF67LLl8s+z7uiTVYLVmSIH4+
         lcg51jZKEF72v3vtSWKjKm24CjI7+onQRpdAMWUNvgnm3ExUtGvbQ2yGMO/l2x9QPmhJ
         ymMG2NlBzBMEOroXwKAMwf+Dx+DUiiEvBwKoKVA4Qx4ozzgjudp67HrCgTcQGtzH6dks
         3vqmqUCnbxiv4nX6ga7BIllC1ZZGBo06zf0KOESGLmgLCCGMTKTIz3WTl1xo9TnlKNQn
         gOnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796132641; x=1796737441;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=m5FT0E+me0ArJRv5Fc/sEDPE6yNNgR6iwvh3eM3AEvk=;
        b=eGjmCvsTFzqom+c9Mc9TKkAGPSgT+tqMrfy9YWjRhl5fXuyNtVgV256X8rNDpiFmVD
         74oDCTKZwv8rUr4NDxhTDfZaBwRAT2WSshXhUc1lqZMfa2lLqMFsWOO29yC+/Om1tsQz
         t/xpdyqqmhQnNPaK7iMjeYKs6ThQ1v/56mGVWUsXKtJwt2oZ+t+w6Kr/RQmoFccY7Ozk
         z/97ilTd23VWD2ImkUcQQKjxrLVb+BhUvZnXOHtVaib18r9MurRoLkRUDHq5/9ND/nId
         RAvW0WuNNE87cIrOqM5AAPLl3HR5+rr+Vtwam597sZo+uhqu2edShKVGkg1ayKo/pGSY
         OHnA==
X-Forwarded-Encrypted: i=1; AL+hErHdG2C/Q6R2+JcH7Ze7z2NdWeuD/sjoqdRT695gLzLz7Qi4a/Sph1d6tjqZv9r5tlE6BZyglqc=@vger.kernel.org
X-Gm-Message-State: APuU4Z91OPqcR0JhiNDipIna0sgz/OMMlZruAQQmmx+O0OORa5LyczYt
	2Rx0b3N//uY5KSohW87DR3cTO+HB1vFnvKG07qHM0XU4gMSVmks+b66cGhKXT+/1wfHjsmugFHa
	VuV2F6RawIkH4TH+I6Y+1CQbaWV/pvcAMYTtarIA+PHPlAQ/5SvE6rAThMch160PYN5huWPRozK
	YTyXQsr02L6HFwkFFgad62dl9RfUXqi64=
X-Gm-Gg: AZFdTZdxR4J/esUxHBiMuv1iLqWXBVxJkx+a1QjTfnWRTj2gIQXTqcGqO75l2zqm1eD
	H69L0UOrAawAVkBPC3w6qV/DCatodpHzNnGg0GgUIhp185DzQ38XI7qhKCWFtHKuTrHf6JOFn89
	Mox33qEt5MSGaPFWYTJxvJSCh1bWOT0TdLHBylr2VA56kzYjYe5uEyR3T3RDZrrqnQhnl9i0q90
	WJRZ0Vh/qGiRnFTSfg8kYC7jlvAV4R9rEcdbbg1WYKKOFR/pZU=
X-Received: by 2002:a2e:a98d:0:b0:3ae:7eee:15d2 with SMTP id 38308e7fff4ca-3ae7fa63ad1mr119760971fa.18.1796132641469;
        Tue, 01 Dec 2026 05:44:01 -0800 (PST)
X-Received: by 2002:a2e:a98d:0:b0:3ae:7eee:15d2 with SMTP id
 38308e7fff4ca-3ae7fa63ad1mr119760831fa.18.1796132641104; Tue, 01 Dec 2026
 05:44:01 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130182704.2728591-1-den@openvz.org> <20261130182704.2728591-3-den@openvz.org>
In-Reply-To: <20261130182704.2728591-3-den@openvz.org>
From: Ming Hung Tsai <mtsai@redhat.com>
Date: Tue, 1 Dec 2026 21:43:48 +0800
X-Gm-Features: Aa3M54pLY3YHeaB-Fy831fC2b_BeRlMXpZDLrg4RASiYVWotydjj9q2SWz2PgIM
Message-ID: <CALjSBEvjx1AJCiEp2pvY_9uU0HNsCd1SoRwMUfGwmVpCCq84jg@mail.gmail.com>
Subject: Re: [PATCH v3 2/3] dm era: refuse metadata rpcs once the target is suspended
To: "Denis V. Lunev" <den@openvz.org>
Cc: agk@redhat.com, snitzer@kernel.org, mpatocka@redhat.com, 
	dm-devel@lists.linux.dev, bmarzins@redhat.com, thornber@redhat.com, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 2:33=E2=80=AFAM Denis V. Lunev <den@openvz.org> wrot=
e:
>
> From: Denis V. Lunev <den@openvz.org>
>
> An rpc reaches the worker in two steps: the caller puts it on the rpc
> list, then wake_worker() queues the work unless the target is
> suspended. stop_worker() raises that flag and drains the workqueue with
> no ordering against either step, so an rpc can land on both sides of
> the drain.
>
> An rpc queued before the flag is raised, whose wake_worker() runs after
> it, is never served. The caller waits for a completion that only the
> next resume can deliver, and it waits holding the table srcu, so a
> reload blocks in dm_swap_table() and the device can no longer be
> reloaded or removed.
>
> An rpc whose wake_worker() read the flag as clear can instead queue the
> work after drain_workqueue() has returned. The worker then commits the
> metadata beside the commit era_postsuspend() runs in its own thread.
> Both commits allocate from the same space map and take the same block,
> which corrupts it, and every commit after that fails:
>
>   device-mapper: space map common: unable to decrement block
>   device-mapper: era: metadata_commit: pre commit failed
>
> Add the rpc and queue the work under the rpc lock, take that lock to
> raise the flag, and refuse an rpc that arrives once it is raised. An
> rpc that made it onto the list is then queued before the drain waits
> for it.
>
> Userspace sees one change. A status query on a suspended era device
> used to block until the device was resumed, and now reports the target
> in error.
>
> Fixes: eec40579d848 ("dm: add era target")
> Cc: stable@vger.kernel.org
> Signed-off-by: Denis V. Lunev <den@openvz.org>

Reviewed-by: Ming-Hung Tsai <mtsai@redhat.com>
