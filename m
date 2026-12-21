Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797851462;
	b=m3+PKdKcaRqyuyusuMHPcdaJYP6BSpq259SwyEZPmgZtxFaEY0Wz9XGw3THVOXF5gB5f
	 GELHQk26GPDIOUyaeEE4NF7k9LMqUap7mbcRStRxdLtjhUVQY6olDmTQteNdHBXf1eI5b
	 57Ipy8cdstgCLxeZ9Y8dhC4N4jJbIyvA+kKqRL11gMsJXY6RqeRKlEKJ4R8+BJDeZyRvR
	 cayY5mj44q8zHpMdUluO7gwfgr9ZNagth/qTnqLipCG67QGUQ+lo/POTQqaU6OjXYTqsd
	 qaEyWHFuOzEnYloX324gZWxbycYlMPZah05nX4i+iR1e+bQmEnopGQzlApd+iF7yTqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797851462;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=YQW5x3oasT7KMWmXq5jMmp+NBcNhCsjlch3nmheZeWA=;
	b=seQd8fUADndHseW27eX8yWLyy/2kcZI8nEFOS6TCcYY7cWsBvwedPKrVCJhXofrC1wsi
	 WKElZ4WhxYcTilEUuj/boTQxvUHJaZihAMSno14hjJdbTSL5QHSLpspVzqvwf8H28FuhM
	 wdSVPBOMQtJ4HToyfpwB/kJ+1mZ1Ilt/gpc9tVVxlDluUMF6wo5Q/L0eeeep/iyXBHlDy
	 w7ZfpSlnZq3KfBM2iqqoCYQmCKEeW/w91IGrhwxx/SNtZgrJp/VS+Y1iXYlGFvkke5W0r
	 Kr7+4HYidYVVm/XzZK5sPF9VtQtX9u6RZnY4hpgmHGLEWw1dK2iIIxy5bAIH/g62flQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=oZkhLjLA;
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7DE8606A334
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 11:11:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7DE8606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=oZkhLjLA
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c530a7692bcso580471266b.2
        for <stable@vger.kernel.org>; Mon, 21 Dec 2026 03:11:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1797851460; x=1798456260; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YQW5x3oasT7KMWmXq5jMmp+NBcNhCsjlch3nmheZeWA=;
        b=oZkhLjLAHvGkCX4if0L1C2oDwqE5J+jMCf7UBgEv0gtm04MiyRck3zXCsfElA3b61I
         oBUmopjqnejdKcQioNcTzEKc5QVN2simUaUZ3MR3WfghKKlmgidunP8YyDYYu3L+sLGP
         018wv+mY93H7Ag/Jk4JpyBSqGUYpsvMkRwvntEIm92I//rC4IFlwBEY+oEk0l05NTssq
         VjMYurEfJFU9NfKMDLShaLABKJkJwE27X66SNMPlMzxTK7vVWIiaIHlLhXqQYCDsdal3
         buhlQXdGYAeR7r9JK1HEq9dbxRP7aymIDuKkpyCyl5w76CcSAcSdDWnXoOOVRRAUn9Xg
         nUaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797851460; x=1798456260;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YQW5x3oasT7KMWmXq5jMmp+NBcNhCsjlch3nmheZeWA=;
        b=I4oulWN1kU4CWBb4aWpAp0WGsTdJW3WYfUIYN4noFcPt86oG9k7Uj8k8tJKoaCIRrC
         wyHLmcGl48bOS5gl44ts4rvr154BmiacLaMXTs3L/je/z4rJEYTVR24fqmFhs0p1xhLX
         Pp4M5C0pqie9AQEn46eG2ZeirkO7CVvj6aFYdPxjvTDwoiiaxLB5iWndicrVWb3L2CvS
         kxCfAJlEGn2MPcPiPKuV/Ii3p29n0WPMJEeNlexlcYg2pINCpPwP1GMgsA+HMKdAZyjc
         sa+CQ9ocKBZv5KdZpE8YAyc5Gsz+556xOGcsJXzUBogawsYFzPkRvjKB7w1p98piFibH
         8hfA==
X-Forwarded-Encrypted: i=1; AL+hErFuSYn9wO0rWL4N8takSWHT0IAOKVKjIQlzp9LvO3lBKCS1ugukFmAoTByUAw1R6qwdE/j6Pd8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGJZhmoyaw5Toep6t1Y5hLs6fxi2hh1RHUzAcEmw1Oc/Gi8Eh/1
	MWqTpWzO2TGBaSKvmHKKDHpYn6ey0r3v9ouJ+lluq++uMPbVzmeQoRl0f6csAH2UGYs=
X-Gm-Gg: AZFdTZfFXLOxnIJEIaFIzwTf6rD9bq6/9vw2+Fn/dUBpr+H7nUe6qT31Q6bzBW0l0Yp
	luRjJAI+WAq0lwFchYYDAk9Ns0/y9vOt3qu7Y/XHPvvd0eYWCHDu7M18haDW5vCMQlbeL1ONKaM
	NAtc2L1l6kRKTJT2EYJ0jTAjq2mN87BLSnj6YYcuMaDR6JS8dNRuF8J3snlzLdkg5Irz5xl1TYS
	r4xYPIKpyegTCY4lJXARwquJvubrP+/ZaYiO2NV4n/VdYTaOAAJ6WieJRS4waIJAWz3IxhXkbSU
	mOoYydRjP5rKS8aJ8nAvylgxIWvCCQMLqJu287Nyggv6KIJyYaa1dzKU+xbPuBAZ/Gg1KjirE9P
	qCzBNXPQHG/vkQrhXWp/ywO//67b6uNRc80DiqvU4WBzoD1MXLRQbU34pQypqbTvawMjj1MuxQ+
	KIl+pDEvM6TUT9+Jxm4fUw+KjqYSkp/bG+j9cYkCIK9slwjYS4JZC3fIdqufGJbniyFEF/0pTMu
	njCoNNybJzPlO52g5ePkEhX3ykf6KzOkNcw9/R9GCXfjVQAUg+SwwC75d9tl2Rg2lFxHJEwp6JM
	QwhWB6vk3XHUpTpTEFxJC0pkLj5I41Qeo9Umfli4ySgXvcefhpVVzCkIzJ5XRPhnf8q9JFEA5yp
	Ww9UJSfKaEYV1+qgyM51ioM718gL3CLwZwk5gHP1PIRL7KVjzEuC+PhZmK8mdwdOJiyTw/PwCrH
	IuKuUGOsk=
X-Received: by 2002:a17:906:8e17:b0:c50:5d6f:df2 with SMTP id a640c23a62f3a-c599c7693dcmr430935066b.45.1797851460052;
        Mon, 21 Dec 2026 03:11:00 -0800 (PST)
Received: from ?IPV6:2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce? ([2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246098690sm5299695b3a.2.2026.12.21.03.10.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 03:10:59 -0800 (PST)
Message-ID: <3a3b6606-c3c9-4d47-9b28-a970c1f7ff58@clyso.com>
Date: Mon, 21 Dec 2026 12:10:55 +0100
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/4] ceph: fixes for session teardown and request resend
To: Alex Markuze <amarkuze@redhat.com>
Cc: Ilya Dryomov <idryomov@gmail.com>, Viacheslav Dubeyko
 <slava@dubeyko.com>, ceph-devel@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261211-ceph-session-reset-fixes-v1-0-63caba1e7917@clyso.com>
 <20261218161629.4034173-1-amarkuze@redhat.com>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <20261218161629.4034173-1-amarkuze@redhat.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Alex,

Thanks.  Both points reproduced here (KASAN kernel, two active MDSs plus 
two standbys); v2 addresses them.

 > In 3/4, handle_forward() drops mdsc->mutex before logging
 > req->r_session->s_mds on a session mismatch. A reset can move the
 > request to a new session while the old forward is in dispatch. The
 > request reference doesn't pin that new session against another reset,
 > so the debug print can dereference freed memory. Please move the
 > doutc() before the unlock, as handle_reply() does for a mismatch.

Right, fixed: v2 logs the mismatch before it drops mdsc->mutex.  This
was the only req->r_session dereference the series adds after an
unlock.

 > The closed-session case you mention in 4/4 can still leave the syscall
 > waiting even after the peer responds. If CLOSE aborts a request waiting
 > for a remote xlock, request_start() drops the same-rank retry while the
 > old request is still active. The lock ack then lets the MDS clean up
 > the aborted request without replying to either attempt.
 >
 > Please pair 4/4 with an MDS fix that queues the retry until the
 > detached, aborted request finishes, and document that dependency in
 > the resend patch.

Agreed.  The MDS fix, "mds: run a retried client request once its
aborted attempt is gone", queues the retry on the aborted request's
waiting_for_finish and dispatches it once that request is cleaned up.
The aborted attempt never got all its locks, so the operation cannot
run twice.  I'll post it as a ceph PR; 4/4 now documents the
dependency.  With a cross-rank rename whose peer rank was stopped
during the reset, mv hung without the fix and returned 0 with it.

One case is left, and 4/4 says so: if the session closes after the
peer prepare was sent, request_kill() detaches the request without
aborting it, so it completes without a reply and the retry is dropped.
Queueing the retry would run the request twice there; that needs its
own MDS change.

Other changes in v2, from going over the series again:

- Patch 1 also covers a session torn down while handle_cap_export(),
   check_new_map() or an OPEN waited for s_mutex (KASAN use-after-free
   in __cap_is_valid() and ceph_kick_flushing_caps(), or a CLOSED
   session marked OPEN or RESTARTING again).
- Patch 2 needs a second MDS fix, "mds: don't assert on a retried
   create that opened an existing file": a resent O_CREAT open of an
   existing file hits ceph_assert(created != inodeno_t()).  ceph-fuse
   can hit it today.
- 3/4 sets the cap ttl before it handles the replies it kept from
   before the open.
- 4/4 doesn't pin a resend to a stopping rank that closed the session
   by itself, since it drops a new session open; a reset still keeps
   the hint.
- New patch 5: drop a session message or reply that comes after the
   session was torn down (BUG_ON() in __unregister_session() on a
   CLOSE, or sync(2) stuck on an unsafe reply).
- New patch 6: take the MDS's message count on the first open of a
   session; otherwise the MDS dropped our close ("old push seq 41 <
   126").

Each fix was tested with an injected delay that opens its window,
against a control without the fix.  A 15-minute stress run (fsstress
on two mounts, session resets, MDS failovers and pin flips) completed
every request; without the series it hit "got corrupt reply" and tasks
stuck in D state.

Thanks,
Xiubo
