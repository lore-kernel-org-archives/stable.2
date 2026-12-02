Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796251000;
	b=CIMPxk/yz8VqhKn2BIE1IRICbhngbzy6/S4aWPJJ/WgYMSFeAmq5QczdSZqPn8yx+djR
	 +wVK+YV+YKRtNM93nHWAu8gI8V/1kVzGjENdgbqBDeOEWQdsAuJa6amvqfBpAbNRHXB2+
	 FnE+n3supnOxar/jLjtfMyKg855vYUQJ/cPIBwkicVJTbaPF6XHBSE7aBnbcG1NlkqAsy
	 5UaQn8vlbYpvBTP2BJr4zAOKUdQ6YolPg45MQRO+mZ0d1a/RtNai34V67lvqGINUY3rQI
	 h+6M2XBZ9BYXny42akL6ghQCXthAF6auU0z6ycj6P1zzU7jybogw/9F6xt6MllBE0kg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796251000;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:MIME-Version:
	 Received:In-Reply-To:References:From:Date:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=vUsk/8dVgcqOizwkTDEmRZK4jdCPD+QZMF6uxbqZMC8=;
	b=Ha/DwMkRIW9Fjb6+K9Wq1E9i8YMdKQP7i8a13kMJv4GoHk6o211N8ladCg2BdAbtFTJW
	 If/oXCVCtnATEvExY1VAdSMARrYd+o5mybGXrPR7xvPUHcXhDLT/VQmVUcl134P0cMpeI
	 7ZSb8yn12Eid+Mm0ucSxUFoSb/fv8cUzntMQHFWHP+SVXgKpc+sJRMA711D+lKNdo0dWR
	 b74aP0tb3XLrSuzbDnwCdTZsu0qdsyNpGyLyk9dw2OGKKr7iN8dAZaTjQqIcQ/q5nq6Sz
	 +L9fP2xPrOMvy1Ql2FYM8xoGBFMUt0r5i7FwIkmzyrBxRDiqr+sIX0L0pDFk5yBns+Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=certik.com;
	spf=pass smtp.mailfrom=certik.com;
	dkim=pass header.d=certik.com header.i=@certik.com header.a=rsa-sha256 header.s=google header.b=jqLi6cGC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.41
Received: from mail-yx1-f41.google.com (mail-yx1-f41.google.com [74.125.224.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42915606A68B
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 22:36:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42915606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=certik.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=certik.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=certik.com header.i=@certik.com header.a=rsa-sha256 header.s=google header.b=jqLi6cGC
Received: by mail-yx1-f41.google.com with SMTP id 956f58d0204a3-67da62357acso4351520d50.0
        for <stable@vger.kernel.org>; Wed, 02 Dec 2026 14:36:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796250999; cv=none;
        d=google.com; s=arc-20260327;
        b=EffrL8A/ovX/kCg4l1dm6doUpDUkur358wYofi2eyz7a6UqPmrl3QjAMEKPdafmf6X
         AKFCdBZB0r85m23gLZ59Z6HclBIjWR/pJ7uadGBSAbXaLX/T9tk+urFOigvh2RrK0gCj
         271aCCFM12dC7fbTpMXk7XkKRTdeFnruzxhyjiKOhFZOBm7pu1wqXuiZ1gXiO+PjoT1e
         SvF40lm15T9Mo6wk0gnP2TWBl6UJAAvPqYTHt1MRd9gDnHxhJP4c4zYq8359AUhTBGt2
         tV91jMcc/yqQxfAs5osq5ByuCHudm27Y9JpA0WAu98y3Tg+MnikHdwpdjvB62I6zXzL2
         QyGg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=vUsk/8dVgcqOizwkTDEmRZK4jdCPD+QZMF6uxbqZMC8=;
        fh=E8ZRqnfkBh+4Foo7f04Dg8J3LxMw4tbqB8xWMMs4yQc=;
        b=SLr+kG9PRICxK3r2cRBQmD0D5A0ekSzx1jjBcN4KrXIMCBw932i3GjnWfskIfS5SKA
         C90HX96eFI1fWKWG8gOO/GzCsF2rXDS2/kPz2fylgG7fz8zL6LftRQhRE9jwUf6CmjFN
         kQIzTK6KDIYE4vj6yTxNLr1r28wBDz05N1HhVF91c/bwqe+vdFR2hBSPXHPNIowAsmCy
         x/mzd07H12cV5cRP333XeWoMc8ac4xqlMaVeeNjvP/MnTNEwnjE2mV6eSEYs9nBvYYuM
         wUpjc8IBi2pReHCWIVtUSApfLhihr+4PYKq90oBN7oCCgDFOVsut+7vHmXLrMwWLUAqs
         K8ug==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=certik.com; s=google; t=1796250999; x=1796855799; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=vUsk/8dVgcqOizwkTDEmRZK4jdCPD+QZMF6uxbqZMC8=;
        b=jqLi6cGCwpG73LR9OfhN4OoBP+fjIkQ0l7utSUe5Z8vSihycgWNo7+pdhkgKM6lWkK
         aML/7YMoRy5saYclwvjWZTm9lR2cYbKAITE0CLW+rSik3RQkzqsXKs4M1cgbOjHM1INE
         N3AGYEAnX+3EiEVby15+D/6pMZS4k3thsJ9Ik=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796250999; x=1796855799;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=vUsk/8dVgcqOizwkTDEmRZK4jdCPD+QZMF6uxbqZMC8=;
        b=h6jHCAD7W2P5nVR/I5nc9tS78H6vIcZ5uOf5mHaw8LH+NuMeQVeILrEtVABo+ZHM6n
         I0dqdCCVVKSSbwbGLhD2P3sdxNQO6qCGWvLHro2TrMe8hvbk9PTvf8FaX4jBapAi1pXo
         73LmUBVxmgShu06clgFFSNdKH15Buro+du+ytqstutcINFAQhG90TqGJLt4uTIj0o007
         HJl7oBRogKkj9q4S1SEWBSUkBXVRAxadiwJyf4/6kOFP3UYeCqYlEgZKAY0qYoKdClDQ
         vh22zWJeEAqojMLy4cv9WceiCVDOez8gzRXfDueepz2Xdx9mCaUiq4niUg0AkktTbiZO
         bHmw==
X-Gm-Message-State: APuU4Z8okPGZbnoEARE1jk8hLWkt79QJ1PfncTdbY057sFQ+SQxXJXzf
	UIpSH6bo7E4YLrNt9ZKHyNFHP37c2cz95aoJ0UD0C+uZlLChUysinjr67I7ixcGuKCLqXtiQFC8
	CK2R1Sz4I6t8QOrHWTJ3f1wkVwDfBS7GcZBD8wozZzjQOAOn3Q+bTu+o=
X-Gm-Gg: AZFdTZfX14O3hLU5jnUZLRcb6edvjwbTVhPH6xtGunc5WfBgqROfacwmTGYQZ+Lqd4C
	SAVifu7Fa/EowTrquR5M/Z6IEXCOjO0Qa6w69Df76eJS436mHlU486q5RcwqKuDExSJjFTPc9lT
	cL0eOu6nbdV2ztORKWQLOzgYQJ/DMhkqEh/wL8RZZ74+21Zc8hVIi2breaMrnTWjCqUXSyBb1na
	yO3FoW3aXLbdmbdrEXVGOKLw4rOTIUJ46uEI/GsmoRjoPYC1GtswURXjIep9UHhguUgn6dqDLns
	QQJZ20RKcYsI0dyE/ndGHolXrljuS4k742G8PIJDdH4R4vjmNpkirnXtkbrhzoxTZfCX/R4utDX
	7KXCOnucn5E4Xtat9LVOrB7vN+wyMRUhYfV5KbnTR6gOeTfZcsUKXUikjBU8HVWJE28XgowvFzW
	iMHHJKeU0ASEwWlh+NrLx2+aGZI5qvkMDPdeUDAVNWqY2FXOAPF6wlp8LP8mHcsTKYEPt/XAMUt
	4wXhBYKrxPtUfIEn7l8fiLv6doloOpH2Lcv
X-Received: by 2002:a05:690e:128c:b0:67e:8104:676c with SMTP id
 956f58d0204a3-67e81046993mr8986678d50.85.1796250999293; Wed, 02 Dec 2026
 14:36:39 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Wed, 2 Dec 2026 16:36:37 -0600
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Wed, 2 Dec 2026 17:36:20 -0500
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
 Wed, 2 Dec 2026 17:36:16 -0500
In-Reply-To: <2026-12-01-1-daily-reply-0018@kernel.org>
References: <20261130-blk-612v2-v2-1-135ec32566d4@certik.com> <2026-12-01-1-daily-reply-0018@kernel.org>
From: Dickson Wu <dickson.wu@certik.com>
Date: Wed, 2 Dec 2026 16:36:37 -0600
X-Gm-Features: Aa3M54rigaftvfwgxoAQICTKHLdx630IhPf0PPFgdEtyKIk1H-zWS0pi_Kra0uU
Message-ID: <CAFaZ9epC_aJLzY+fUhe8na1DCrOju0-4v6hbWy_mwKnMWOWHrg@mail.gmail.com>
Subject: Re: [PATCH 6.12.y v2] block: Remove queue freezing from several sysfs
 store callbacks
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>, Bart Van Assche <bvanassche@acm.org>, Jens Axboe <axboe@kernel.dk>, 
	Nilay Shroff <nilay@linux.ibm.com>, Christoph Hellwig <hch@lst.de>, Ming Lei <ming.lei@redhat.com>, 
	linux-block@vger.kernel.org, 
	Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>
Content-Type: text/plain; charset="UTF-8"

On Wed, Dec 02, 2026 at 01:48 PM, Sasha Levin wrote:
> queue_ra_store() on 6.12 took no limits_lock before, so could you send a v3
> that drops the lock (keep the WRITE_ONCE()) and names the two folded commits in
> the backport note, 5e40f4452dc9 ("block: protect read_ahead_kb using
> q->limits_lock") and d23977fee1ee ("block: remove q->sysfs_lock for attributes
> which don't need it")?

Good catch. v3 drops the lock, keeps the WRITE_ONCE() and names both
commits in the backport note:
https://lore.kernel.org/r/20261202-blk-612v3-v3-1-ac10f766d1b5@certik.com

Thanks,
Dickson
