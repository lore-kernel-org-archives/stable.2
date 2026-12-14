Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797249123;
	b=46nARlyI6lTyBQ3kLJ9PdoFDTf0x0SF05ASJkPtk2rtsOlCSxikmI0mOkWVjYmwki1/h
	 KfREkyAQp025CXgYkOLv6OgPG5IXUhBDlnwa+dN6wQfKHFItv21dQeWP/eOuJkUhLbKmW
	 pidsTcYV/BEtKaW2oE5e3unMEv7U/9zIbRSgr3UzbRlzN/3NfKuvk+ws8eA+qYjUT9N5X
	 uSTpC2Sk9kgRrNcZTO+fEHHdiMsilSrJS+MJsbjjiMgSUAv9r8yWwsWRTXSOXFWaDXTJt
	 orO9B3ZHLhAPRJvQ30U8iEdHuVRdbaUG3qJ7oG1Go5Gnn45Y9NExuGTFaKhbz+JbQhQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797249123;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:MIME-Version:
	 Received:In-Reply-To:References:From:Date:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=xKCWtYyJCluCQNlL2Cx05Pn4E4yPe8KZkWaS0RHhK1Q=;
	b=ekGKyy7RlLKjAI7U9+zoW9IIYaVL6WkQbfUn3Lu18KkBmBP8QT5VT+rLTYmzYyZzGjJ3
	 KIMbiDV8EmKUQtJlW/Gu7dYfK6do6wMcyLxJe4cqP2q+fu3ZKiIeeB0gPZhuSznjAc5pb
	 ZQ+Un+nhJlGOWs92azn2BRbc11YaQblo3CYyAzcVm2wMkL5W7vyYnLyFr7blryGh8X42Z
	 K1WWqCfcNH0GRZiZXsTVjU2gvUhj/W1LaHXerc1G8VN5U92lPTgJjeJ994XxWz/6+tlcb
	 Q2bWN06MA6NsZysznuiLhVU9PxqJN3PAwaAASSUilh2nVjgDwVzfo71f5YtKant2d3w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=certik.com;
	spf=pass smtp.mailfrom=certik.com;
	dkim=pass header.d=certik.com header.i=@certik.com header.a=rsa-sha256 header.s=google header.b=co15frrG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.41
Received: from mail-yx1-f41.google.com (mail-yx1-f41.google.com [74.125.224.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50713606A327
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 11:52:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50713606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=certik.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=certik.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=certik.com header.i=@certik.com header.a=rsa-sha256 header.s=google header.b=co15frrG
Received: by mail-yx1-f41.google.com with SMTP id 956f58d0204a3-6767d92cde6so3278337d50.0
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 03:52:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797249122; cv=none;
        d=google.com; s=arc-20260327;
        b=jIUjZ8w+w2V8hCq/D0uKD3KDzjr5EIDeGMklHGQ+4o8sCwPh8qNdqB1GpGQcDUyIKh
         vJglXzWBp6G2P4aJ81Ma5A1WQRpjaVjaqcrWmxG65FRGSKr6E7TQoFTr8SPqV836tOqx
         pT87I1Aqqc8IEfj/xyJPLrSTHDA6d1lswFGVvHPTFez7QKMWTgRROYnF1KaozZ9g3Loe
         kYBvsHjZ4+Lxvp3T3/bbo8tUd/q10a9S46RammGkIUeaKXpxOmUq8sOdmnUNgYk7QNCj
         65J+jocW4egMSnXIWWZ92Zvfce3I0WNgVPoGPas8My5PT3kP6Q0QeSYcyn37za7Tt7om
         O+Zw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=xKCWtYyJCluCQNlL2Cx05Pn4E4yPe8KZkWaS0RHhK1Q=;
        fh=iwJGf1IFSBUT7kFULhsGnkN4CgzhMYXa+ZU1QlkH8WE=;
        b=jC6RVm9HFPkKopEmWwmmcX4YflgYmpNksCHPaRn45/1LB4FfcscNK6O83NpbZLjehC
         WCE1zSlW7WFYg29v+1G6HixvQPGDxWoMCb+pvbhlOHir8ljkE9FFBAqGxcSBDd4LzQH9
         zjlrjInlGi7YHIAGFYJ9hPXk//zCyBv7gBWSurFrAQ0gE4V3dg7ew7pVVx6XeC1InI6+
         fViechoMydLe3iKK7mFtxBGx7ggmJkxYJpMB87hPv18t6xVTYiDUxhp4gQuQyHUD+8Mc
         xa6prNboO+iCZ+qxVKk14FtusYGRLvfwryDWYVWurGgpvcoePNNUbRzQ5o31ZMBxc8HB
         VuHA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=certik.com; s=google; t=1797249122; x=1797853922; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=xKCWtYyJCluCQNlL2Cx05Pn4E4yPe8KZkWaS0RHhK1Q=;
        b=co15frrGE4acM5T4XY1Q8B3y8Sa3XH1g1gTvscE3ruoucAqHq+8xZJGT7cZCQFgePG
         s29qt3E9375QlMv6gsaOJ3A7k9SR44QFW9qhoevAiijJov+PWWT3Xu9+pqZCARS1wkOJ
         mJpw9aL8L9ULok61VhtdLfRrSkp6+PJqR4tiw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797249122; x=1797853922;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=xKCWtYyJCluCQNlL2Cx05Pn4E4yPe8KZkWaS0RHhK1Q=;
        b=IlP9DZ5frA5NzhDV0r1MjPSrd95xoYkc/QD6J9+TK9QGR9I1WDSo3bnX+0PG7AifzT
         /uCM6BagVXIsKORxiTLYEaU4sTLEf32wIQMfJhTMmNCmK341AQPIkX+jWnQ60qOhQ/ut
         uv3ks2JDLfknDhev3vRuus9/PEnvaezYvp3AwPE4TRiuyVczKhuVnxfS6o9flwmnj/pJ
         Tt8JejeDfotRwn79Cj0WVxEly5ovYN2vD4vgU0VbgKPkoZY8zu7IMEXfO8qbq1+w90JC
         HqclCSXyKBFzXc8sXDvfXhjrikWe5Sk3AlLqtPM6HPVADuC8nKuaLVwQAqSaRxXene3L
         AHvQ==
X-Gm-Message-State: AB4q+uEn1+ZHf+LzYFxOpgqnkU2i4BINeUiajgQorzR63EEzieMQZb3u
	xkdPDeP+znKZETTbCzeNZBMBJSWG7emk2+/nPXb8slCHrY6M+eP2Swe+JlKkjMVOOUM3XR5opQ2
	EwbsyE6Uyw6owbR47jvfXrmM11ZLIpRlyCRciEEP9ZA==
X-Gm-Gg: AZFdTZdoy4pIJ+Hidof14FvUekEt3QEV2pFSkpw11e1H9qa3YtTfv9MbGSwWNsX9Ae4
	P4dmql2O0/VJI4i1QMoOa7vl23N+yQbxRUXOjKM6GZ+TADZF7Ij7Y9HS0EeXe/RbCa/fdTn9Nj9
	hBnGSdJzP65+fm0DK0t7QLouqx2vFcL0XJhZz1ZHodDmpzHhv7Xi8oe3g3GAibKTIsgnmihO7tZ
	SGzjGzwX2uG3GFpz8FOAfYNAxMJxDSIOPYRsiMQ63IRf2JxpG4vFgdh54I03CR88luSxClbAvDV
	jhjQm4CS4kvtQpxF/SbQExH8E8nc0wUY94BBoSmuowG4/KVCZLYKK9redpzuNwTBnAb+WnW3gpj
	O1KfjtJ5tsrrPonXtpfW8np6TT1V+lq7SkbD7enGPj97bpVklPHEymrgIkLOLcCw1AnAJAqvsXV
	j8u94IwAAcZn/crXXNhqyBO+VN6397Jptmo571ojZYH+8kqbuNFe5kPRZYIK6K2xbko7/kHBmLS
	Ba6tm7TRtqGnOmIlwz39oGUXBqBdIt0J+Pz
X-Received: by 2002:a05:690e:4845:b0:67c:9cf:ad09 with SMTP id
 956f58d0204a3-68067e219b3mr1606793d50.82.1797249122231; Mon, 14 Dec 2026
 03:52:02 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 14 Dec 2026 06:52:01 -0500
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 14 Dec 2026 06:51:56 -0500
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Mon, 14 Dec 2026 06:51:32 -0500
In-Reply-To: <2026121432-anatomist-riverboat-7d7e@gregkh>
References: <20261213-bvecpin-618-v1-1-a0a59e3054de@certik.com> <2026121432-anatomist-riverboat-7d7e@gregkh>
From: Dickson Wu <dickson.wu@certik.com>
Date: Mon, 14 Dec 2026 06:52:01 -0500
X-Gm-Features: Aa3M54oc6rKldGysV5nzIpXVS-rQWGSEL7UU8kO8_qlHD9xlVJBO82cnwW-QpQs
Message-ID: <CAFaZ9eo_xhVq22=Q5rV00R=HKhFLW46tD7H2oohtKjxF4xFP6Q@mail.gmail.com>
Subject: Re: [PATCH 6.18.y] block: unpin all pages of a bvec in bio_iov_iter_align_down()
To: greg@kroah.com
Cc: stable@vger.kernel.org, tz2294@columbia.edu, axboe@kernel.dk, 
	hare@kernel.org, shinichiro.kawasaki@wdc.com, hch@lst.de, 
	linux-block@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Mon, Dec 14, 2026 at 11:01:04AM +0000, Greg KH wrote:
> This has diverged from the original a _LOT_. Why is this needed in
> 6.18.y at all? What bug does this fix that you are hitting that you
> can't just update to 7.3.y instead?

Fair question. We're not hitting it. I picked it up because it's
CVE-2026-139435 and 6.18.y has the code it fixes (20a0e6276edb went in
for v6.18-rc1). The leak needs a logical block size above PAGE_SIZE
with a large folio behind the buffer, and I never reproduced it here.

That's not enough to justify a rewrite this size, so please drop it.
I'll stop sending backports that need this much adaptation unless
someone actually reports the bug on that branch

Thanks,
Dickson
