Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796233308;
	b=J0q0yx2l9NWP7v8EZnviBlp7IwjMxNDu5iGK43y0Mz8g88m+27MLMkJzlLI4SHt0QrFj
	 BShADvQsIId4/6a04Zo/vncpFzynx1km9ctNlL9yPRK7kZHj4mUZLrkMgv5yhDTvi1vel
	 AAz+qjpknda91jsBpZP08SN+XSSadpffFEEq0zl1TrnPH/z46dlgyDoRpCfjZG019rWRi
	 1grLbONHnMijPNB76mDpFLiB8BwjDci4V57nKmV9sYG/pkbvZVHOZBMah94hj0+kAHRC2
	 lufQ5eVlI/u6bgtnYhApKi+NKExTvYDQZofxLLKqEf/b1du6Wig47XxIjY1Q8V+O1cw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796233308;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=uAdkx6VhZLwLvSOnD+zmMnHcLFe1hKC8qbziXsvIhP8=;
	b=TEApb7ui+M/AEIYv3VLkEFOvfOUktQ1tkVSBc61nKcrn4fKci3/qqa6tLvIOuvIbBFF4
	 /tGk9wv8Fwd2k4Yss5k3ReHhCOY3BptDodQEfZNYB4GfPNef0xPVT4jbRLYtHqouceAQ4
	 cQvbe1Dqy665/5JYA9A9GyA4vjDaAfaeKQpqcOyPhNuXubWujdZICLrn//75S1oQLveOo
	 PwT8HlD9Vhn/aM4K7gGGdCHV22Ptofzz1vwSXaWvcNJe+kHplnEuKtkdM3wF/sGewfKKk
	 ew+Y8+E2sRqL/Jb4ZtZ1FbCbE3lE+e1X/ceO0IMXmqSj69y/xihTMqLQwPoaVP/uRzA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XuVa3aM0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.170
Received: from mail-qt1-f170.google.com (mail-qt1-f170.google.com [209.85.160.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68761606A33B
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 17:41:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68761606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XuVa3aM0
Received: by mail-qt1-f170.google.com with SMTP id d75a77b69052e-5365d26ccbdso142913361cf.0
        for <stable@vger.kernel.org>; Wed, 02 Dec 2026 09:41:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796233307; cv=none;
        d=google.com; s=arc-20260327;
        b=IXRQKiEamlIyD1ddzpu9m9DVeKJm2gWvoCYozdZ84bBEqrGRPXNsvFh6uv3/gkabip
         EboLDQWTOQAOj7mrXIKBhjFnuvdS8MiuJ5RHUjpXPe50u5JhNPexv+qwGdZcLirJUClr
         wZCSDvEQRvIBh0PQ5JIwT7jP55tUweVNkQmmgFH+pb9EPhXJMqTgIYTRzVm9qHN7UHBE
         b1QIYnUUbj+E25YZTbyjtdDcUPz69eVUC/uHMA1rHs7dtst2+FnegrCK5B3n4BARRYR6
         qd9/gdYKOo89Bx+yv1Z8m1JTI5NnLsP62Wqg4NJSP3tfwR3hVju8v+v0i+1mjnst/cAf
         N+3g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date
         :mime-version:references:in-reply-to:from:dkim-signature;
        bh=uAdkx6VhZLwLvSOnD+zmMnHcLFe1hKC8qbziXsvIhP8=;
        fh=+s+QjTwZwXEfqLOosEuMlauJuZm5cgYE4gIz5ETB3rw=;
        b=PhDguoh7EWEyMo9yzLYglNYFEiOD/kPsnuAmCG4eQVTVX6gaQvO+5ZwIP2wWi52eef
         niMZjCPgufHNd8/d5PksgSBSh3RIJYQSpwYK0fcFdt4u0+IBKkOOpcgrUOBB1r2c9nLZ
         qoTPmKCQWlC1JuSYG7xGvUVs8TPuZxtCG0fK8iEwts6SWFXSEX+QflcNEX8WEur+WoD1
         S3Igroelk3qslSOgXBVRTSh5mrzqkKdpq7YsdjxCv6m1BBEMs8aCxo80CCteSKgd0kQB
         I8xCv07cLa2MaOog+N4NyF1kvDPnJlayVXL8rx0Y3MeIHOtL5rvgenrWpuLT91M6oxd5
         Q1fA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796233307; x=1796838107; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:mime-version:references:in-reply-to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uAdkx6VhZLwLvSOnD+zmMnHcLFe1hKC8qbziXsvIhP8=;
        b=XuVa3aM02VsA+SxDH8/K03AfRIrMJYZuZIpO3q1A0ZTdn92zWpEg6RsNCJOpZEKq9Z
         sYR9Q5ALe3Nn5JT3MY5aNOx08YK6ME/8n3BQs2QQ95UFlCbdbH8jTvxE39g58zRvrKjP
         VbIFZvTNrro40kdJQDktz/z4EjXacPARHa88OGvwkjm42edNt4o0YZczUUBF9GZDzawo
         syEcgeByXEEkUTHCpg171/t2Eow2E6JPI0kYzPz8a/ikX27xqnsXanSK+eR/nyu8d3XS
         bTCXQvbEY/taHxxqpBdhbZKeT7p6ic89ucnE9bCTNjcoxlAr7QHajkvCLRExqoIXM7gk
         GGDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796233307; x=1796838107;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:mime-version:references:in-reply-to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uAdkx6VhZLwLvSOnD+zmMnHcLFe1hKC8qbziXsvIhP8=;
        b=nDZDWPnLbGwYC+u67yiqkbPGWYrVNANZtBnqFS8TPEcQCFVWb8/DXBgZMQhgJxnpEx
         X0v3zAae5VodlFNxgmTxU/3szbGwM95pcqE2tJoRYm3AZodkFse5E5B50GoAxIZuS686
         6c5eZer64EnOHTL1/jEep9soNxJSw9e8I3QoKExlJTWTKJ7yxh3Ttf5rVlF9cBnrJI8v
         Z23ISiehwSbppWo6I8uTebVk+DZkDWzsagoki1CKoHg1Ly2xpzAxavyGpMQ5FS5KHT56
         7KNKotin8YDTUx4XF4r5EkhNkpw090d/QZ0DhlmrSmMgDIeB+vBw/KMjRYT+6uMY2vId
         mQ/w==
X-Forwarded-Encrypted: i=1; AL+hErH42MtjZqZtg+vLfh7ky2A9LP/XjUtq34wCwVsScZI4YcPqoxzgZm4SIzectDoMyj42FXeSB10=@vger.kernel.org
X-Gm-Message-State: APuU4Z9RxPjZzBgAFOPiGS+lg+XbW1tB70N2XTu0RcLWV72q6y8Z6dv4
	04KZtsYDaWhIppbbgeMLPDcB5hX6CBKFJTv1CRwhu1PULbcyWR6dZ/9ey3nz3e3PhYiNEB3gNrT
	HtdF5iZBuDqdzSzLcHlDsY+0ZeaK5wg4=
X-Gm-Gg: AZFdTZdK6uOprirXoMUZHugUElHzCQNthLwJ/SpZQEvzSIRfwcwegw2msnGoq7k6VtX
	4Ix7eW7XI8WEx+Y+/Iao/JeXS9W6DcstIJsBL/jMyhkeqXjMljyz4aQF/2UVfpEFjJT/3R9NEjy
	feOZNbtS2kRVeadA+8dmV//ZecjpDhg8fILmWL6p3qm9Xc09/lQkvxYOmhFfeX8XN58zA5fRIOF
	GiCSUyvIQAPA+7Or/He8ITwnRsESn9wpYkcrHkdmackTQSRbwVP0WfKm3e3gREBj2+MRwlxuBnV
	YYGvx74Y2AFA2mkz1YU+A9saR3Ihm4uoC75oDGqiSEqACXJ/EjN3mNgfmmweIfd7V/bitT99Vvp
	zwbEiYhYpeOrM0ifZcduU9pjxy2fxtCU362rZUrjd8aW9s4eL0xbVL2W7rglreHXze7IlE9MA99
	Ax2VH0
X-Received: by 2002:a05:620a:19a2:b0:93f:5f83:2ca3 with SMTP id
 af79cd13be357-949bab4704emr7052779885a.54.1796233307351; Wed, 02 Dec 2026
 09:41:47 -0800 (PST)
Received: from 138594053405 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 2 Dec 2026 09:41:46 -0800
From: thanhnguyentuan2007@gmail.com
In-Reply-To: <daf9e8bd-14ff-431b-8938-16f51a433cba@acm.org>
References: <20261202041507.603-1-thanhnguyentuan2007@gmail.com>
 <46018d9e-df6c-499c-adbb-4de10edc8806@acm.org> <CADjmwVVbxqiZg1eQcCVfhDSJ6u+df9q13TRQpMACfNYPdR3FRw@mail.gmail.com>
 <daf9e8bd-14ff-431b-8938-16f51a433cba@acm.org>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 2 Dec 2026 09:41:46 -0800
X-Gm-Features: Aa3M54r3BNVOJWTzP2UFQBlD8JFXD8rQ_yFUSj65eZTI11dHxB3tCcVndJFvuI0
Message-ID: <CADjmwVWfQ6wYqY02JiS46yOUknVC7Mgu6F=6g=YYETxn+7ZrgA@mail.gmail.com>
Subject: Re: [PATCH] sbitmap: reset alloc_hint to NULL after freeing
To: Bart Van Assche <bvanassche@acm.org>
Cc: Jens Axboe <axboe@kernel.dk>, Andrew Morton <akpm@linux-foundation.org>, 
	linux-block@vger.kernel.org, linux-scsi@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
	syzbot+4138704b4276d9a57251@syzkaller.appspotmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Yes, please feel free to add my Reviewed-by.

Reviewed-by: Thanh Nguyen <thanhnguyentuan2007@gmail.com>

Thanks,
Thanh

On Wed, 2 Dec 2026 08:59:00 -0800, Bart Van Assche <bvanassche@acm.org> wro=
te:
> On 12/2/26 7:18 AM, thanhnguyentuan2007@gmail.com wrote:
> > Thanks for pointing this out. Your patch is indeed more complete =E2=80=
=94 I
> > missed the dangling sbq->ws in sbitmap_queue_free() and the
> > init_alloc_hint() failure path. I hadn't seen your patch before
> > sending mine.
> Does this count as a Reviewed-by?
>
> Thanks,
>
> Bart.
