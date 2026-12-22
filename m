Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797938487;
	b=SUhXvZEyXJqt4ALaDck6qOiebXN7+R5Oy/gK0nGvP1LQKSrcpsInwn30L+jvqhzUsN84
	 1EJaLEQMaBu+B4T0FzZt10ftxKbm0BGjeH4D73Oc/NlY8ZCqPsMy9Ac7rbMXwe2xKIDG3
	 uq/c8GRiOlKTNbYTVKR2BKLclqRVfWAr8U7q1mdGAXTWVmM9zU7uKG/972aqm74j9oXKP
	 j8nwO+5asybZ0v1foX8iOesW9ZsgIkgx7Sln07O7fwZ/XQfp0EVXaV/5YrbPEUKT0G4BE
	 cZosyjdMtq30EsqWLQYw5/EmVASGLAj3NZg286q8i4JlWOTEU64CHTMbOoMJD2nWMVA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797938487;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=I7B/0cKVg9txRIXwxkjdbYQatsu3Mm14Lrds10J80jc=;
	b=v+35vB3dneid1vlOoj9MavEFp9ZD46/g3CRNuJ3JU5wq0BKPqHwMYCeaHOn2EX4gyVHU
	 vEh388dp0SKhIqnDoZmRXPlnGePvM5AqjdpDtcOAnPw9LFVA1K969cQ8nV/TocR7k4hQT
	 UFwBW2wRdCGmSD+BO3n2zquGCF29bHZSwcEOmVipAWST04CVaWBW7emN27I6CPRmOyRJ9
	 KvcPB25+8hh0UAIF2XdM10ZmUIF+RDsE3BpWtqMSDIjlwmqizBl4ANm7BAZ6v171QjwHH
	 50izrzWj6o4L8qK/Rh/C8Rmo65/5sQP5K9rl4ADJtuLAQk9o3xPC9Uih1y+aTOR+XQg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=D0ZENWdm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C27E606A31A
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 11:21:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C27E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=D0ZENWdm
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f761231c6cso42795ad.1
        for <stable@vger.kernel.org>; Tue, 22 Dec 2026 03:21:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797938486; cv=none;
        d=google.com; s=arc-20260327;
        b=DjFjuy4sCtPlubYqv0tW6qOeNh5XMvIbzRUdrmLEDnNEgpujCtXO28FECfHBzOoq/l
         h8Pxq/1F1nHzfdnwBvz6F8eSypkPCsAS9Jsbr7yG09uzIKWPMIS53HFDKBOiHUCH48UM
         I5Ms3FHULoihj8MK/fhsnDVQcOXj9+Cy1hzozMx/IAEjkH01TlLUdBoTu7jYnywBmRTn
         UwCODD+QLo0XqLaZycjn22Ur93Y2d33xVNasOeTHHeBs35k88JVwDtU52VY8Sc8w4mO0
         SJCoAOckqCXYv9BQeEDff4DTHSkRGGuWHZpdPuhRVf3DABdac9OqaBwKNRPHgrvq64YT
         foHg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=I7B/0cKVg9txRIXwxkjdbYQatsu3Mm14Lrds10J80jc=;
        fh=9HgbkztDoW08YgL56dZCQ0Qa5zOiD8DVQbxnYwEHjyk=;
        b=jBaRlqL7UhqeNlqPQb/+pCSNRE+GRARfFI4gsGXneFdorFG9PYYTiaI7+OcxhsXejg
         S1TD0WEStgMPJw2r8+USo4NHJT7OtIQgm8XXlW0Qc0pzBYsnDTNF3YEkQqHPn+1whYgL
         azGCrBSJazT52OfvuMtv1lIW/cgNpAvgRlXEM4thYUiqEgVu2dyrhsPla09qCySUpL1q
         /Yg0iXWsXFoaskwA9z8il+h9yVnwjjyFRyYDAPgbJB6p46b2lknG/xWnEl2dF518fwuZ
         hmUFOLsU51t+9T/iOeQpDqWD0jEIrqLYvrqnp85hmAu/rVFxaP9a/PnWuet3iNdzw0bu
         XLMQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797938486; x=1798543286; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=I7B/0cKVg9txRIXwxkjdbYQatsu3Mm14Lrds10J80jc=;
        b=D0ZENWdmnxJZ0fj812eIvL6199K0l9Pl/PK5/orjStbZvC1SQHVPZPDI0RWgj5T4X/
         t2U5t1QJO2nBA3PIddLKqCxUH0CwnuYUksywOC0kTAZBkwG4OJXHBYMjenfAe4Osy8ei
         EbMCwVBYYnCvcSGQJo+EGUBdyXbd0aK7v5ncSmVcJADcB4Jh8yNMFz9naqD66eJalmKL
         WOB1WuJGvNUeJ55R7g1VQ0XwJiW0B4ZVK/sjgZS9ZLnE5w7GxIqw0lUc7YHw8+eIXCPL
         2dIcD97mBxvaBlt7s5bHgX76BVd/H0hND3kkSlMordkDnj6nU6u4KY/GQv2Qf75d82OH
         4s7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797938486; x=1798543286;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=I7B/0cKVg9txRIXwxkjdbYQatsu3Mm14Lrds10J80jc=;
        b=qFEwrFaEfd7wv8hSZeM6K9PqKNim77Zv7FmkOrC53ac7XXcKWqFMYc8A5EMs580SiK
         UTXhxUz49JPEum1WiJGA7NKzPQi9wOZ8B4ihXrq7PeKaZINHm82/mZU82iRM0+1RuAEH
         6tkK8XDHJSGzkoU/sQAZwxXYTdA5q/2ZLjHXuPSGIXwp5o9Tj4e6Vjq1SSRVgy7+HFUo
         5qkk9QSy30TgIlIdGPem4IXbbfcG+AapvHpz99FgMzNb9GHLsLTUu4NBUrvmFej/SEQs
         WCWgyajBlFdiLi3ttLO1gv/fUdPSZDlDobDU7p2HLKrJ9p/jc/xSIstXH8yxTVgU7XZP
         8yAQ==
X-Gm-Message-State: AB4q+uE9s8hhPhwkcsPcjCjL2y+dUq3r5qepNS/3SOKWppYyhcPS8NcQ
	bJPP1neZTqtxu3YPBPat2IJ5STGUDcXwvcuxv34/WM/Z+GuLCpAGEjY5W+RqJ8wjJbZ/daeFDI9
	ADP1iqtpnnzpYTG1oTrTyQeUCPstkn2bTixuRK45z
X-Gm-Gg: AZFdTZfp7aBhjWwNfU/nimIATh7VTyjLHmEIu0Q9xs/7Uso6WCRM3GIISL5aAh3i2/L
	M2VKJTpAY8qQ2VxFxqt/X7oxGdRtxpNXjQS4IILmU5M0J0LmbeNpKSAz7F/Cb97JDSqZFw79+wz
	3+aUP5H0yZ1EZteAA1DElEuCMwpf5Bygzr2blHwOi81+S2DPc3AytnVgjwK+yByLzW3WY2JSYgS
	Lx0MnVmexChu1vm1K4O4+zkXx/6V9XF/3MLnbuIdGYRKS8IcefRErDepLD+KSqw3edy6arKKaNM
	gwdYdbkH9tE7a4BKzd4z6XVJQerysuKOaX4rRBeucIEBnuUjUCzPU8x/ttX9nPzHA43q+Oj1BqZ
	KSXygAeeBLhZ0BFhmBCcckEwEMYRRqV1au5MDGQKDnx6DDtRnLLg4PBH8TjsT
X-Received: by 2002:a17:903:2f81:b0:2f7:1cd1:eca5 with SMTP id
 d9443c01a7336-2f76be1f47cmr1756575ad.36.1797938485625; Tue, 22 Dec 2026
 03:21:25 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261222083919.1847464-1-kaleshsingh@google.com> <2026122213-energy-unlovable-adf6@gregkh>
In-Reply-To: <2026122213-energy-unlovable-adf6@gregkh>
From: Kalesh Singh <kaleshsingh@google.com>
Date: Tue, 22 Dec 2026 19:21:13 +0800
X-Gm-Features: Aa3M54rg8q9BQ-17t5wtLTJczJxQoEHt7IZ1dJz56AQD87WQR-ZuZDq8NRsgldI
Message-ID: <CAC_TJve+KiWeu7XeXM95ww9f-vnXeyeCJPU7E0EmD0o7JCckHQ@mail.gmail.com>
Subject: Re: [PATCH 6.18.y] mm/slub: tolerate faults when reading a stale free pointer
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: stable@vger.kernel.org, Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>, 
	Sasha Levin <sashal@kernel.org>, Hao Li <hao.li@linux.dev>, Christoph Lameter <cl@gentwo.org>, 
	David Rientjes <rientjes@google.com>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org, android-mm@google.com, 
	android-kernel-team@google.com, Willy Huang <willyhuang@google.com>, 
	Martin Liu <liumartin@google.com>, Suren Baghdasaryan <surenb@google.com>, 
	Mike Rapoport <rppt@kernel.org>, Will Deacon <will@kernel.org>, Quentin Perret <qperret@google.com>, 
	Oreoluwa Babatunde <oreoluwa.babatunde@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 22, 2026 at 6:13=E2=80=AFPM Greg Kroah-Hartman
<gregkh@linuxfoundation.org> wrote:
>
> On Tue, Dec 22, 2026 at 08:39:19AM +0000, Kalesh Singh wrote:
> > [ Stable-only: commit 17c38c88294d ("slab: remove cpu (partial) slabs
> >   usage from allocation paths") removed this code in v7.0 and cannot be
> >   backported on its own. ]
>
> Why can't the whole series be backported?  Why this one-off?  It will
> cause problems in the future for other fixes and backports as well, so
> we almost never want to do this.

Hi Greg,

Thanks for the quick look.

17c38c88294d is part of a 19-patch series [1] that replaces SLUB's
per-cpu slabs with sheaves, and it depends on sheaves support added in
v6.18. Backporting the entire series to the LTS trees seems riskier
than this small fix.

The fix stays inside get_freepointer_safe(). Mainline no longer has
that function or the cpu slab code around it, so backports into this
area already need manual work, and I don't think this change makes
that any harder.

>
> And if you do want to do this, we need buy-in and review from the mm
> maintainers that this is ok.  Please get that.

Makes sense, will do. Vlastimil, Harry, would you be ok with taking
this as a stable-only fix?

[1] https://lore.kernel.org/all/20260123-sheaves-for-all-v4-0-041323d506f7@=
suse.cz/

Thanks,
Kalesh

>
> thanks,
>
> greg k-h
