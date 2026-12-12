Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797091271;
	b=5YppWvhjYPHcwg01vW5fBuf2XuuQXuXY22I/7E7qUKFbCZ1Ws3+dO0/eXOGQu9ArBKv6
	 dYN369yMoHKQVE9Cn5Nbim+q4Mnbue+Pjooz6IZgz/hgg+kEYRI9rZr4LENukdrUBLcQA
	 aWDakBeyTZoBVb1oM323DJn4fgdXbRSoTGZr7/EsyyDeESG7FrhL7iGcNNZjGJmrghJh7
	 ZuAlJhGVjKHpihpBhJ3q/DYN3SjiyvBb7j0DXdzk8w7Ufd6juGdUhuk6JAvM9CL8+ujR8
	 LHyxXhUovV7fJWw7iaSPccxMZt6f+NgyZ8tUNdqU8u4K3C1bFWFg19UxRUdcx6VFbBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797091271;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:Date:
	 Message-Id:To:Cc:In-Reply-To:References:X-Mailer;
	bh=9mzCQh9NyqoBqCiGSyVWjSkk5k5EVUQIWynkaFrTY8w=;
	b=JiIWW2vPs2RkcMUH5yRdONv7U902nq2ErKPT2H5elSlI1hTKJ9XzZy2QOHLLAfoSax58
	 l00BcB0IfdN3HiRqe+eNdec7xBw7tAkKpGyaAvrN3jDiTLEgiiCiTxVJtQ57xOUQ79aL5
	 g3Q3SjwMGBsVZ6M6++7GE+jHgPx9t7YIaKu56QEctHws8shnEjT2xixj4zMy6GRCic5dd
	 lAwR8UU0Tm8jj3cNoK/cstk9uAXvl8yTmeL0H0FymG0+yvqeTwus1TgLJFQHQV/AGT/ni
	 LsBmlx9t4XpinKPZ/clqd2kl/ijYfmeH6OPlYZ075txotWJkk5dJpcbUSvGYRGnbDJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="m/sTsnpo";
	arc=none smtp.remote-ip=74.125.227.130
Received: from mail-pj2-f2.google.com (mail-pj2-f2.google.com [74.125.227.130])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C30A606A681
	for <stable@vger.kernel.org>; Sat, 12 Dec 2026 16:01:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C30A606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m/sTsnpo
Received: by mail-pj2-f2.google.com with SMTP id 98e67ed59e1d1-3b542ebfbf1so604981a91.0
        for <stable@vger.kernel.org>; Sat, 12 Dec 2026 08:01:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797091270; x=1797696070; darn=vger.kernel.org;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=9mzCQh9NyqoBqCiGSyVWjSkk5k5EVUQIWynkaFrTY8w=;
        b=m/sTsnpouoGZWD6eZBFfEEf+UOK7DF6g/bj4woC5tmmO3w7QtFhzyJ30Q9piRj8CZn
         kkCJ94e+ldJiu8rJAlzDyg+34PLBiFQD/RZQZtuybWB2kCmi5tp3XyhrINZ0ESl1jqLg
         TjC0dRN0YYsuktsLYa9NzXXmDoYJXHM4suUXi0dg7wHB1ie/aKpvrwfg0SBBfkxyU4Vw
         HSsYeo0wyHR/tvEEEPp9NYnI4etAdojGoRLiE4680H1wKy+p92X4pSYXaexMM2RsIPsX
         YXzvlSs3vKKIqEiVAtZzV+HWG9q0haa0Y0J4NJZ5WdlotAAzzvB1XLiuVCQd3MuWHVwb
         3uKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797091270; x=1797696070;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9mzCQh9NyqoBqCiGSyVWjSkk5k5EVUQIWynkaFrTY8w=;
        b=KHaGmxuh+mGwYgrIo+i3CAhD4GB+x+n135ZL8ssV+pN1+KHUSp5+/kZ4EkE7XmFg/F
         GcEj+rH7roKOdS77z+flhtCDChFwWilJ7BPDl3cJZpUu/TgeYlH3li7cD2e3rdvk3j+3
         UVsvkUk0vXbIZf2usguJHz0t7s7qubf2gPQnpvJk1f1/LH4SSqqah+hd8UPWMomqyLsx
         KVBUqkiXBPESbpxH4NZ2rotSis0hrLGcXcxJ2m0cMbG0Rfv3HWgKgWidBCZqlaDj08lC
         wAiI7uSxvM3JqnFQ3IzO1YtCLZDuxXaIRWoeX2sjbchDmapdjnQr950T/x9Kz8Bh3DR5
         yEjQ==
X-Forwarded-Encrypted: i=1; AL+hErE9T5FVF0UBOLGr/ijKMJlYG2yzIGV63XyeE9LKcKUWBwQdqkbIYPEugSoBuVLG1Z/pjKYdSf0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGl1lf8667si9ubpMKqbrSgyNoIOFOBZEFgzCmm8SVtaNSu+mD1
	auHbNzSeeFVbxQtIBPp0hDLJ67t+dk5yfSmoqi3+NGxgjdIYJ2qaq1Pw
X-Gm-Gg: AZFdTZcsT8qtywW+SWKgMzdPBMxhDztJNOLn7YuvCbtY/TrgeAbvKVn3tB/zabn6sWR
	W46dkjoRquYgcYaxHT18GYBQ94TbNHYzdzm/moLqq+DwWbMAX1fZBRxZKj2hJUv1z761SmZMoxl
	x7nV4ywXloSiRDLQIMNOPb3MwuXhEC45hkl4pxOr1UI4hXCd2B5ILHCM8trrYnSbnhC7XQ649Pv
	s1spK7XMyKLaOgo2oPfdu5NXk6dIGU/dBpuK7Cnd1O8LhgGO3tzZnUqSQJCd2lzzJJfPyZ0d0Xm
	k/GLumCBlWhPFMRp0gxNPytK1Rss60ghk2upQNFdtynbdIEDxPT2X2ZDZ9wd8iDymltvkw79JrL
	AcF+L/STwsSCwx95eQnKiH9tskQypuDNBsURroF0Q3pUZmOJ/dDGvz0j0QZjAFbDGjVez8gvp5R
	OGCb03wyRfaU0uKP/hTNX4wf/9J91gHli425wCUWKnNPUWn971oeKvb+Xy+JPNVYMI0VBburFOM
	cm90v+ichFlfDn1dpC66NOavTkKkvIzMvx1FtL9c1tc73pxRnQw/TdL8rISXXxe3173BQe95vIV
	w9UQGdvp94z4uhngzqqa0orsDkE+9Q2Ed8btgcVUa69ZJPCMP23xUKO+7NtLSL5Sgz9e4C3TMy1
	mO9w09/Nq1LkqZCcNemC685baR9YrbGm/Q0m/1fftIACggoP398Pa7dVKEVUtw8k=
X-Received: by 2002:a17:90b:33c5:b0:3b4:eb3:a34e with SMTP id 98e67ed59e1d1-3b8ea00fa36mr906589a91.21.1797091270413;
        Sat, 12 Dec 2026 08:01:10 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf00470fsm8843626a91.5.2026.12.12.08.00.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 08:01:09 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH mm-hotfixes-unstable 1/2] mm/damon/core: use pfns
 covered physical addresses for eligible_mem_bp
From: Aveline Noir <jm5905938@gmail.com>
Date: Sun, 13 Dec 2026 02:59:08 +1100
Message-Id: <179709114873.3.11840247103806270126.b4-reply@b4>
To: SJ Park <sj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, damon@lists.linux.dev, 
 linux-mm@kvack.org, mm-commits@vger.kernel.org, 
 Ravi Jonnalagadda <ravis.opensrc@gmail.com>, sashiko-bot@kernel.org, 
 sashiko-reviews@lists.linux.dev, stable@vger.kernel.org
In-Reply-To: <20261209142639.87202-2-sj@kernel.org>
References: <20261209142639.87202-1-sj@kernel.org>
 <20261209142639.87202-2-sj@kernel.org>
X-Mailer: b4 0.16.0

Hi SJ,

On Wed, 09 Dec 2026 06:26:37 -0800 SJ Park wrote:

> Fix the issue by setting an upper limit of the physical addresses.  The
> limit is set to the highest address that pfn-based conversion can be
> done without the information loss.

Looks good to me.

Reviewed-by: Aveline Noir <jm5905938@gmail.com>

Thanks,
Aveline Noir
