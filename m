Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797261306;
	b=UaWreIcDfCKoXlyQ0kjihDm8mbuRSF/mcAqLD2Ls8RYAoyeOrCz17bY8cxwNCSLnYLir
	 HtbzYlfYvyA9E/iDNdL6djfCpm+7u6Mcef+YwwAZ1Df6MemN7e9YYE0bEI4yd6V/kAjLq
	 YYMFcb+zbQGx4En9qW5532WtFAU4tniBagNzvp/Mdu3km32l9c8X7oUgQJxA7esUXSE8k
	 vMmFHYL69meBJn1JpfMwns85x7IgGNF3dGMtXcKCDCqIzoe0vvgi+kV57VAdggi7kh93L
	 9EgK09VsOxb2FXgbzB8PUYT2+UbRaHr3jRyLvz6n0/tdbhQLwOOatRDqbeMi44PeC3A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797261306;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=h8E8cIN0gpCE8CcxPIdNvuE1+bC4Zxah5yrBKTYWoY0=;
	b=i+t5G0fIH9qUh61I2sYN8hEjNoesRQmTAbFsEW4Oex6xpggQ8p+bE1qDQtHxwqmcBXZz
	 +7XUdGNj+eiXR+eaAO29hm2bfj96ifUQhDWMthaaT++6hA1kKHfFOh3hiQdD10n9l1x0M
	 WxmYFDJ+93DDw7vJm7UEk+JdlFMyWxxh+V5wYw2FdvsvG7lGMDWJTk5IlUvJhX84OI9Ew
	 n/FI+BU8356zIa+crY5a9JR/Fnhw63+6/k0BlaMk+Kkx4TSt2mjHzjBjeiBr9el1M4CzX
	 28k1MDDN1o+Ust5xTJCvMBODmIqPi4WzF6qFW6zYlvtl2VWa/4FnuCBPedXOdDTrvdw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=VSg6rQ1o;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=fVcWeq0d;
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AADD6606A31D
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 15:15:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AADD6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=VSg6rQ1o;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=fVcWeq0d
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797261304;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=h8E8cIN0gpCE8CcxPIdNvuE1+bC4Zxah5yrBKTYWoY0=;
	b=VSg6rQ1oPfy41j59pYsOAL0NDgOXo+yJRmIJC0jvck4Vk6jsai2UxLmrkRiCipPoCbbT32
	4Bvf/DNhi+oiqkFrjB/GITDR6BDTIOoqIngjEVSn5zefmKNXg6oqlUchdXrq48UkjDX55u
	8nYzHCNMs/fzyUh1MHmZzUDlN2kOoT4=
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com
 [74.125.82.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-201-hQl3ERk-NhurBrCjAC4dkg-1; Mon, 14 Dec 2026 15:15:02 +0000
X-MC-Unique: hQl3ERk-NhurBrCjAC4dkg-1
X-Mimecast-MFC-AGG-ID: hQl3ERk-NhurBrCjAC4dkg_1797261302
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1b5d5f27b91so4050736c88.1
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 07:15:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797261301; cv=none;
        d=google.com; s=arc-20260327;
        b=aV5jRkkyZF5yTgbj53Is5ZIFrFp5hhVQyszym05AmWBLtCdncyy4OhpognFQt4HiW3
         Mfcpfe0EwSr5fWe67gnve3PVw8Iou1useQFbFbi29UpqYA71pBhSOjQWDop87lfd2V12
         v17pDdz/ZNro6Dj+hJ0FLczLjWbbibaztNy0T9bCKJuT5CCEOEGX+WrNlZt8e0svfenk
         iSXLvgduAhRl7dnoDIFiCy504JRUnhzGfZLROChPhb4My6NDI8Y9w45l/SrZpm/23lUc
         KYDMZRSK08VeKr9u+yGulsWyk0EugBvBM3rHQzOXo4sitIGfl8vc8B+9TFqW1Tl2C2E8
         HOng==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=h8E8cIN0gpCE8CcxPIdNvuE1+bC4Zxah5yrBKTYWoY0=;
        fh=5ez0BDDeZ5Q5nxHhVcykusMs5O/yYC0OqVvDjHqukr4=;
        b=Ew6K+Ou0fReL7a8Spea0DbQrWrJh59AvXWREXYxd74RZ0HPckABYmYpLnwVB5khp7p
         v2/cOv6zG6b7pmKSDPIqJt44AsU1PSZMHzOpIRVudWd9iq/IkEV8G97Y8H+Vr8wDsQ8D
         EyQ0lJVdzba6oCqcraphrjRlz5ENYaGWjs3xmnjLtqOGtY7kMjXRYzMTqH1rCG348XgM
         CQQSjvwcU9MoTP+X71xCLeRanceU3zqoDN1lSilgjlPJKSbmSE70bT8/FTb/fbN90TVJ
         uF9efjpBIc3ukLBGEctWUp/UR7hm/60lJNnJmP8Bt2YSe1K+S490WR8LUx5Giz/+tlEA
         NeGg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797261301; x=1797866101; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=h8E8cIN0gpCE8CcxPIdNvuE1+bC4Zxah5yrBKTYWoY0=;
        b=fVcWeq0dOlrblX9yCYzBeYZGMkVxVgYCRGO8H5Dwq8SCeOBDXlu07BvL/Wy/aJJjCg
         B0+pn+W73q15J63IxNDNk9JKD0MmWmF/zUFhffvJRtlX2a+vmLsNsWLDwwfAdNLUdZfl
         gUojrER2hVHgIzpXdiVNqhfBcPVNsGwepoJLvtvMhfRbmpwk9tg0VRkKRgydp+VkMJHy
         S6PnthczKjMyxPFbVKD5xvnZWHbwW/Zn9wyeJp6CDBzXEjTp7M+5S9euec0KB7PQ9FBZ
         7BBkgrCnnh7+bCM9Dvg38IMZ9iBDRsA8A0bjZU9a5x4kJC8NeOnnLhaFMlKDJsMZCW1b
         1XXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797261301; x=1797866101;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=h8E8cIN0gpCE8CcxPIdNvuE1+bC4Zxah5yrBKTYWoY0=;
        b=AxNGUNqh8ZtzDfVhlVU6xQTj96VY5HqJeU4J+jWg13y8kbzUI9t3jjFsEGmI1NYcI/
         /Zp47zHHz5VeqBqAc60hDHtD63XWTYTqrb1SuZNIRroZgSwrE8JUqjpbd9Y/rOd+Bxu2
         EUD3ng715R/l3l7qIKFMR/1Ctsm8saL/JEcz/vA0uWsUh86ENDjgNgGUeFkUUsrPrdmG
         VqStuSsTpC3ILeMBNkL3VdyAjkaBWpSVhzWfN+/tPsle6mDrJGthiPFlZ7jscuYl7Eu+
         hUbl5DrpSwfQ1CAcoS+TSq8XMmclYL/TjviiZMjnXspUtJh5hrVQxg5zWMpneuuT7TGM
         GrSw==
X-Forwarded-Encrypted: i=1; AL+hErHKIf20Bne/79VP6/SRY/XYLtcFYCCOQ7zLqF0PBkWpVEk+EHET6SQO/mZV52nVWP1zRMPuOek=@vger.kernel.org
X-Gm-Message-State: AB4q+uH2LvsaMrZVtcWzUWnEemLR9P8QU+XjgwmIhPMryhAjipv6Htg3
	H097tj/4O3TkDtB7Pm2olOki4j2LaLyxGfAD6IZklqOHHyE4AATOMOsIbGC7S7Hkx3lubmrOxNb
	rZb70+gya42ovaiGp1PyyNbBNteZWf3hLCMyKzDB4PDavIpdMODYF18vceRZ2S3NY8HEGj8jbEL
	0TPI60zy9XE46fu+EUp86JLGGxBPv+mJq/3fb7H7SWMw8=
X-Gm-Gg: AZFdTZedsoaAk3shMVWOkzCW69FCDheNZeHVSXyhIy1gAjCEtL1/6yH/ytpECOskIl0
	M4K6EKIYkwFFsBSIJbuFfcFhxgzkqwBu///B4Lzywo05J/ltSlgdYiqFYYyIke7NskovkdrtbG4
	5B+JVrVjZkgRfgqh1aq0V+k6tGzPMaqNJzFTy5sCeq2CZTXIpeEe6b0Z6CaCm3I5nnzro=
X-Received: by 2002:a05:7301:1f01:b0:389:ab49:60cf with SMTP id 5a478bee46e88-389fc98a332mr7166521eec.30.1797261301523;
        Mon, 14 Dec 2026 07:15:01 -0800 (PST)
X-Received: by 2002:a05:7301:1f01:b0:389:ab49:60cf with SMTP id
 5a478bee46e88-389fc98a332mr7166503eec.30.1797261300839; Mon, 14 Dec 2026
 07:15:00 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAL2CeByu46f48j8O9=237fvhpPUCsKjOZkFuuHU3xrr3wVF5Eg@mail.gmail.com>
 <20261126161526.1745191-1-jhladky@redhat.com> <179717324358.1220243.9439684244441016182.b4-ty@kernel.org>
In-Reply-To: <179717324358.1220243.9439684244441016182.b4-ty@kernel.org>
From: Jirka Hladky <jhladky@redhat.com>
Date: Mon, 14 Dec 2026 16:14:47 +0100
X-Gm-Features: Aa3M54riM25WzMuux-k3CjEZccVusbkHAezp6Zm0D-4S3bUtyPc8zGDy-RLaKiA
Message-ID: <CAE4VaGDYcAWRrBbmdTJU=hduJ0XNgY0y1aqp6aMR=XwY59Tbgw@mail.gmail.com>
Subject: Re: [PATCH v4] arm64: clear_user: keep alignment padding out of the
 zeroing loop
To: Will Deacon <will@kernel.org>
Cc: catalin.marinas@arm.com, mark.rutland@arm.com, kernel-team@android.com, 
	kristina.martsenko@arm.com, luyang@redhat.com, dockseed@proton.me, 
	jmario@redhat.com, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 13, 2026 at 9:16=E2=80=AFPM Will Deacon <will@kernel.org> wrote=
:
>
> On Thu, 26 Nov 2026 17:15:26 +0100, Jirka Hladky wrote:
> > Commit fe59e0358d9b ("arm64: lib: Use MOPS for usercopy routines")
> > restructured __arch_clear_user() and moved the loop alignment inside
> > the function. In doing so, the loop label ended up in front of its
> > own alignment directive:
> >
> >       1:      .p2align 4
> >       USER(9f, sttr   xzr, [x0])
> >       add     x0, x0, #8
> >       subs    x1, x1, #8
> >       b.hi    1b
> >
> > [...]
>
> Applied to arm64 (for-next/misc), thanks!
>
Thanks, Will! Glad to see it picked up, looking forward to the stable backp=
orts.
