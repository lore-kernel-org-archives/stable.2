Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796132761;
	b=aT1Mpdc3qzFIMQBE8423tN8HT5vuQJAjCCJfBInFZ+X4RZ0vSeE9O3D840uXdrPqlUPe
	 BisIUgGc+xi9Fbb6ob/fuvBGecGPKNWfByEQSC1NXzJmXol8KKcpsJOQf9U+Plo7rq8c5
	 C6GIlZNLWwSn2PnKyxFYoOlAtBmv2X16ZFw1lX/Gz6PcqwoVg946FTVrGmX5QExvVX0mO
	 MEVjs7/E+DfSyobr85rIZLvTJuDaMMzi7fFVXCZudhafOPMCQskAY3j1ZxvQHRov7szxv
	 BgskhTnPAjp4q51geBkBAUZD/QNbz5jH+aTIOzIvQMaUH0cvAV8jwb036MXGjq4dqyA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796132761;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=bVviRCJJ4kSh5LP4znLn06InUuVg7JLaVNT/YbtYOU8=;
	b=BT7HUcQEUA53gulN0arKKcCPfBB6ZiUq7knbBrQLlmqPbiELD+OGypNL4PXN3IFDWGpq
	 U4fClOdG7Wixn5HtrsLENdqoSGCvt68g5yi/b1zL30eeeocMViDeAL46SlZyksUmddv5m
	 VT2E4eZgghiwbd11y1HtLWYbUyt8MWEpjzl7WDpi0K0FVoB0CBSeHiWIvFNtYAs9rcQ3X
	 rcXBU8kBRD+WxDm61AtbrutNkhD+RY2tu7aB1I3rXUQW3YPHV0MY0xxlP9iWGEoz6GdaP
	 2od+WAxL6FQgb1C6OsaT3lIYdRIupAyc0jChvnSMtyxU1ebGAM6wrJo+VStE0fAzVVQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=DwlxXVa+;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=MHWIBqIE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3ABF4606A320
	for <stable@vger.kernel.org>; Tue,  1 Dec 2026 13:46:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3ABF4606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=DwlxXVa+;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=MHWIBqIE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796132760;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=bVviRCJJ4kSh5LP4znLn06InUuVg7JLaVNT/YbtYOU8=;
	b=DwlxXVa+Dt+pDOHm3nJKlowcaLqp3tnZmle/HFH2npAQ1k9fg8S52k5aUg0E13lgNCwzWv
	HUbIgdEaBR+6LDhRFcxW0EdqmGS5JsRH43ZlUYJ3tFw6Nxi0bzoraqZjoQ1B+Q0vPD3Y18
	dmmXP47GQaXj6PREufxBJfMzykLmJ0M=
Received: from mail-lj1-f199.google.com (mail-lj1-f199.google.com
 [209.85.208.199]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-583-3iIm2NUbMHa_Ef5VN_qq2Q-1; Tue, 1 Dec 2026 13:45:58 +0000
X-MC-Unique: 3iIm2NUbMHa_Ef5VN_qq2Q-1
X-Mimecast-MFC-AGG-ID: 3iIm2NUbMHa_Ef5VN_qq2Q_1796132757
Received: by mail-lj1-f199.google.com with SMTP id 38308e7fff4ca-3afb7371f79so17851021fa.1
        for <stable@vger.kernel.org>; Tue, 01 Dec 2026 05:45:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796132757; cv=none;
        d=google.com; s=arc-20260327;
        b=omj/x5qe+B1pSjBJPGf8s6HTmHeKaaYYIS7Fjft2vq6D+2U5eNJbZVLy9yW+czO4hc
         m9Y5Gkmu1kYJ0tmcbBDH+3f+tuGWLcQuCUGDDRPw2Fhb3Hjol+1mEw5waF1wYsSFcMXC
         KcXu4WrgVTmhQdy/cN0xNd7SeV8abhT56r82inJYC2v55EvLH7I2Ggfvt39PKHz5ZwzW
         JZzQmo/4EHscIAJDQP8KyJubjEjjLXXYJxnqEUC/MPhOVzEw6CPs9Jv3DnUNEYQZslEu
         Ch67N9Pi0TK6O1lU+qk4lkiac7ALgL6813iDrUBmZcamJYmyAtGTsHTYmP/6Gt8QqwbH
         mOpA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=bVviRCJJ4kSh5LP4znLn06InUuVg7JLaVNT/YbtYOU8=;
        fh=51DbwFoX5dicaK/LzsIxN1D4QzYlvUJ+xagixtAAs+E=;
        b=A8luc8e5PluaK+EZc7SZaRGNvLQvN/U2rG+DogyJy0mBd2w8d2pph2hR/n59864/oq
         9UzAJCWK5mjKU68E3/06yYQ82gz4BV9Amhf2/hc11b1BhuZuNm+eglpyPubZAberArST
         s9w9YP3bLmqXcGLbjx0dFUVq5aAkoTIfjvrMxKQD4qXi1KQCVZBuaWlGlszpCc9RnkEV
         LQiFIFXo8Rag1LxzOaOGs32vmf2rkGH3t2OzkIuge1TCOmwKEcHVEedzjRAqyTlBV5Tw
         dOq2mAy/O2ZfSbkBnD8bh7pHvWteuquFxKiw8vUTN6vhW0/QSr8LnhHt97r/4ZxC/7QX
         hngA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796132757; x=1796737557; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bVviRCJJ4kSh5LP4znLn06InUuVg7JLaVNT/YbtYOU8=;
        b=MHWIBqIEMZSkbsT6S3BuIf+U0w008cFXKK3u1s3/9nMc3XFr5TROGdUlhEBn02sSPs
         l03M/9FZHDnXmfVwXfnlAGGbXoqf7Jmp0mkj9r0mjFqqmKJHXJqZ6TA1kN4BFrHdRMaH
         EYchorS6Vy0koyh6MY0yCeCWcY04UldBB5HtjZksDyMIPtahYytxs3sGAZ6MODUOKX/Y
         WtxQ7r+WeFq75EqiXyTz18rnXQYujrlmXeeSTTxrG108qh1SkylmlpwBfLz9VmZCs6aE
         gYdnaLH4t/t4Sk9tRvK/Ug+5wUxP+LDl8RJiN8Fnp76/YxCOT8zVU5TFSb1NzDJefMvX
         zNmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796132757; x=1796737557;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bVviRCJJ4kSh5LP4znLn06InUuVg7JLaVNT/YbtYOU8=;
        b=Hd5lmCUgCn7KtA49Odi9w5J4VUzH8KsqKoF6fh+3MxkWh1CEMNDevLUTtYVLLaO+J/
         gOU6ldN61oo3iS3UqSyUT860g1waapxb83PDLWsoEIPlRKDVQJkDwtoZ5ZEbiFo+sGFU
         9QKPem5RqzkHnLMRRv9VWUnl1aZihEyMS8i8STJVm2HChaguz5uvDlG7t/6IoxcW/ZgZ
         nK1/W7tYfKYhil7FcimNpZAXlj//K9TkZwSxobjOTVV9eX5TwMn5Er/qMofboUN/9uG6
         7EelejRu1LO389QdSzQpCxoU8znxqzNh5ka32JK5twpBwkxInWnX3tVmBSJRK6RPVPaq
         vQLg==
X-Forwarded-Encrypted: i=1; AL+hErEdLlNMyt/GeeUgjsWCOWmjs8YTYRPF4PEXnFp8PtlQ6UR3H235KXKKkP8vn83U9j7xpI8anS0=@vger.kernel.org
X-Gm-Message-State: APuU4Z9EeCHwB4Jsjic0IJQZoUmNpQOjIcpQJmLj3X48LSvCfiOcpES0
	3z0TlAH8GPgrulecV55kcUXJKjKcRYnfuBh7H6BVAxwlHzMqWkQrUq9g6mflUGgHUnXKTycy43p
	H5YL8JPD9yZB3SSLvVManRWPd7gjFP+K6FxX9SiSAYf/JDgirkstTYm5lO55WCGVhPpOI/smuqn
	nUAc3KvgyKqhryX9yPWNSOVf+YDWX63a4=
X-Gm-Gg: AZFdTZfXXce2UqMXOlBOfmt0PmBDD0O12h6hUx/Ymt0Ivi4Ns/DGPxTEuG0hDlBTyBS
	F4TZQG1wcwJI2i61FV5HWrsMQ72arv1GvwXVRye+OSr/4IUGfa4mt0Go7irGspuLb3vqVRdpX9e
	LkngF/n7cK4pgDhJjGb4dhF45OzY4KK4iQ5AF/TSYsXiP+NcNq9Z4Ga/yTajlhftsw8ag/u4+gA
	ncs/NSS/i0VYSfwP6ZHeezS8p6cIHs8nt5fi+tzxgzzii8N3XA=
X-Received: by 2002:a05:651c:3617:b0:3a9:9eb0:de86 with SMTP id 38308e7fff4ca-3ae7b7e86c3mr85227761fa.16.1796132756977;
        Tue, 01 Dec 2026 05:45:56 -0800 (PST)
X-Received: by 2002:a05:651c:3617:b0:3a9:9eb0:de86 with SMTP id
 38308e7fff4ca-3ae7b7e86c3mr85227711fa.16.1796132756619; Tue, 01 Dec 2026
 05:45:56 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130182704.2728591-1-den@openvz.org> <20261130182704.2728591-4-den@openvz.org>
In-Reply-To: <20261130182704.2728591-4-den@openvz.org>
From: Ming Hung Tsai <mtsai@redhat.com>
Date: Tue, 1 Dec 2026 21:45:45 +0800
X-Gm-Features: Aa3M54rAyQMufVPwHoLMo4YHlTieaBclwdehb2W5wsym2CfrGVwU9j31FufgYiI
Message-ID: <CALjSBEu2d-YEMq3v1NU7Sk=AsPgbZJkisuWOYVRD97_cjDwD4Q@mail.gmail.com>
Subject: Re: [PATCH v3 3/3] dm era: construct the target suspended
To: "Denis V. Lunev" <den@openvz.org>
Cc: agk@redhat.com, snitzer@kernel.org, mpatocka@redhat.com, 
	dm-devel@lists.linux.dev, bmarzins@redhat.com, thornber@redhat.com, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 2:35=E2=80=AFAM Denis V. Lunev <den@openvz.org> wrot=
e:
>
> From: Denis V. Lunev <den@openvz.org>
>
> era_preresume() resizes the era array and commits the metadata in the
> thread that resumes the device, and starts the worker only once that is
> done. That is safe only while the worker cannot run, and nothing makes
> it so: struct era is zeroed, so era->suspended reads as running from
> the moment the target is constructed, and an rpc arriving before the
> resume wakes the worker alongside the resize. Both allocate from the
> same space map and take the same metadata block, which corrupts it:
>
>  device-mapper: block manager: validator mismatch (old=3Darray vs new=3Di=
ndex)
>  device-mapper: space map common: unable to decrement block
>  device-mapper: era: metadata_commit: pre commit failed
>
> Every commit after that fails the same way, the target reports "era
> Error", and the writes it tracks fail, which takes the workload's
> filesystem read-only.
>
> Userspace gets there without trying. multipathd asks every
> device-mapper target appearing on the node for its status, over its own
> uevent socket, to learn whether the target is a multipath map, so a
> target is asked exactly while it resumes.
>
> Mark the target suspended when it is constructed, which is the state
> start_worker() already assumes it is leaving. The resize and the commit
> then run with the worker held back, as they must, and a status query in
> that window is reported busy rather than served beside them.
>
> Fixes: cca2c6aebe86 ("dm era: only resize metadata in preresume")
> Cc: stable@vger.kernel.org # v5.12+
> Signed-off-by: Denis V. Lunev <den@openvz.org>

Reviewed-by: Ming-Hung Tsai <mtsai@redhat.com>
