Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796819596;
	b=wM+lgzLa+vCuc82E862AZOCNJ1CgCQIL0YM9rXspJddhd14YFS2/l2zHp8jB+0CiU/3u
	 MYJDwIX5Ife5ZaDDD8+cNa/AAvt+6AJ5/dVScJdQWQ8LQlpKvtoYYQW5zl54fEXiYdAbO
	 pr1+zJGQ/8NQYhRLvsP4AZtN57ieWFMGd87SNTV6FmOHekVmSn0Nsfll1mwQsdzXh+ld5
	 TPJ+BwZA1AwJ8J9AuE23BywlECUxRgM1tsH2ElT3q36XA8PKUkA7Bk8/OQa2wcwzUAybG
	 CPjGyjxWfHORnkRt0TEQB68ST+W08MRk6j++aqnge9YtE3YVYRECNFGy1roXHNY7Rmw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796819596;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=SmZDnQw+RNEyStH5pkQdYF19qQscZZYGA0jE8bYnZF0=;
	b=qVGW0B0QPXm1RU5WvmwjE1eiAm1QHDJkWAjMxkGJqIIT1aJ3xawPd/6iaI5upvQRn2uI
	 JrfuZiScq1aSAoEMLv+SMtYYbnX/4bSzjhQolovXevfNhJn9C01rJh2n+bgV44qPeVs+b
	 w7NN6Paisx9c6IdM1VOHnxsa4O4fFXek7YyQRw+zPHReRMvpZtaUuDDem33tff54NBUXg
	 DGZOLPwgR2rQHwPvBSPNw3RzMzMSvNq9tz37eNyKhaWxUgkDYurWsHLLqLCG4Y5R7o9YC
	 jiWqjjEdiLQn9HVltTKmF4p+VrXE5dxxty9EaGl4w42NW6s6jDTWK/gNicYsG864DpQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YBG7fITo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.176
Received: from mail-qt1-f176.google.com (mail-qt1-f176.google.com [209.85.160.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51B7B606A335
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 12:33:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51B7B606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YBG7fITo
Received: by mail-qt1-f176.google.com with SMTP id d75a77b69052e-5365d26ccbdso9326961cf.0
        for <stable@vger.kernel.org>; Wed, 09 Dec 2026 04:33:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796819595; cv=none;
        d=google.com; s=arc-20260327;
        b=cJKGG78W/0CzVqWYWOX5nrqEZRetLnj2Y+CZm+Y9tqVXnOWQ0VaIn6yc2ge+k9o4Vp
         4piclI/RG593+JldqZQ7dYcFYicwWhDeUEWUHTbEsNqDtXjGdh/A40wGBnE+Wj7Mk+mm
         ZC8yhhvrGzL4FrEKTgYDTg2hzISl4ZzSE+x/3WG930KA3Tu+x/qOaoa3CrJ2r/oTLmDC
         yceycO1QOFYFNUOhnqgBNBbZl2EmTUQ51+OSaStWu0BvBfrTjtxUpTBR5isfPmZ51NzJ
         U9UY9ROeXRaZXMIgrf1Yq7R0Wqyg95hWLGhlj9PudxFqk4XxBCJFadpMQrDu+wYXR7Vc
         SjIA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=SmZDnQw+RNEyStH5pkQdYF19qQscZZYGA0jE8bYnZF0=;
        fh=DReRBizM7jOwpdbmwNaa0sGgyFlRN/BTo4JRR+sdNs4=;
        b=NQBsRs8We1TPzrqsLcz55I34I704C6YGErEX7K80MGX5XwqDo0VJNCNwT5XpTLdWYi
         4sOLV7sERJ7S9BdPNQnm2K6wQA7OGwETHkG8d4MyOqCswAGTFAhEc6/TxX/4Rc4istve
         iKEawCOn1VA2rBch9+dbQqb3K+ldMl2vVlzb+lrnozj55qH6rLQOEJfZs9KCLI5fd8Z+
         NwduaLeuq1dcDgo/Ppaqk43mqFKIJKDB3IJxWkKb28mn6SU0FeJd2rOtzqCAtuMdR/E1
         3EVgGuBLP0HeHDHGbSMeNadrvdUEIxzeKYSlkQKTJbPEWyXwRTY2WF+YpUHhrU/ckmWl
         8g8A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796819595; x=1797424395; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SmZDnQw+RNEyStH5pkQdYF19qQscZZYGA0jE8bYnZF0=;
        b=YBG7fIToIXX/g8FHQ2AKulL8xIQpVXkrYS45DL1vGkyFjqt2QH+n4IesElpkLYY1Ly
         lINIphCu6Ev30M6jXv3C+MdCGnEpjiU70RfI4VXbEaptS2OdpeAfQcKqDLcEJcWrEHLL
         6i39NkK4VRxkzJAwdhQhdUJFGCjHsfH1LhJLYjAJ6AbNN7wQY9eBRSmn2dL2CZpbrB+M
         ul4SezQvX+qa1KmNSc/Eyu/VnucdWf2dIE6AsEhqvXeOC33l2TAEyCAzYCOOTM2SCbce
         smv+YWKS/wc3iLUD66QcIHlx6/F8x8XwWjauxtoeELATMHL8FXRcm6hVWlpmkrQk9KPr
         4Ixg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796819595; x=1797424395;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=SmZDnQw+RNEyStH5pkQdYF19qQscZZYGA0jE8bYnZF0=;
        b=AztuHs6pHo2wGFOSgvvQVXW1xSSJ71gTAV4DWpbL+bkU9DUNyL91WbW1yO55X6G/sw
         l1R/tooWHeJf9VsAnLDJrR+lIx0lwkEuHlZ8b/Ogiq+adEgRvO+BscunH7U5+XeGaGFp
         ezijHbIMHg8hX0M2imszrTFmjqu9tbRnz5GmWkeL2ZgU/C8+7ApfJhiP+9N41EHXsXlo
         E8eg/Wo2xd4kl4PlxeQO2YBQJM8TVmrNetPp7Vnxm508TZCSkEG4wOv+hdF6d7PKruRX
         ylJHs6HRj5ZIupd3huSjJU8th1U08hc8bP8ML6iXD/O47dpd3m8yutPis1AZvY0HiDEK
         0lIg==
X-Forwarded-Encrypted: i=1; AL+hErFOEz+UTCFtLPZpOY4oGMzGcWMegya/RHI4Zpo/kq9t2P8am6KElN+w+450yFT7fRp6M3iKiEs=@vger.kernel.org
X-Gm-Message-State: AB4q+uG3sa83ckN9EFp/DN28fdAEkuZoZGKZyGvh+hFxW7rpcPnUMsR1
	gQZflLSvLKpslIXvovPj97E7qtwH1oqStuwVNVKxvj531kzkX9ABUG6VXGDtxISbfQ8wa+aTeyk
	/6rqes+GJqrUShEYgWGuDJ3Fr6BWuiBw=
X-Gm-Gg: AZFdTZc77l5Jc4ke7JteRjpGI6GolmbNYWeL2ECJbRqRQa9Lp6Zy5E8RY0AdZvhmKQV
	NT1sG7NDt8DzJM2+5MTOIE6DsKlwB1duzL8Kyrkv3m0OSSm6E/GrRYQpAfiJeb5RAEVs8Fy8LVu
	sRakgbbfxi+llam/aUALa8Pw4edUP3i5lEOyC8FJGAwKnp1zLSqh4S2pf+cnlD2MvUnl350fSuP
	INBoFLzUru1a6BqQVVhos5SjOsFNSV9mXTwzJlu3D+W3UyDzsdgLH9az0y7FOa5LczLZsLJAdSo
	db+bVutUd2JkXuPCD/HVNgTRLuSNgx5uZXbTpsHsFUN9l0fTC9+eS4FJIx615SjQ/iS1Uu1rizi
	k+Lxrz5JylVXwLGiXYeWaNjxnzuX0F0hjRbt+l87QtJwNl0lEsm+mamjRDvlrGrChKAHneQ==
X-Received: by 2002:a05:622a:261a:b0:536:83ab:68e7 with SMTP id
 d75a77b69052e-55e7d8fc598mr30042231cf.7.1796819595202; Wed, 09 Dec 2026
 04:33:15 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203143607.7351-1-tvrtko.ursulin@igalia.com> <72b87606-92bb-4979-b56f-fce1c7684846@igalia.com>
In-Reply-To: <72b87606-92bb-4979-b56f-fce1c7684846@igalia.com>
From: Christian Gmeiner <christian.gmeiner@gmail.com>
Date: Wed, 9 Dec 2026 13:33:02 +0100
X-Gm-Features: Aa3M54o-c9YKpVCw3n5rGxeqWuCBsULRN4NwTU6Dz-ZnU-5E-9zOMaPab597CWA
Message-ID: <CAH9NwWdVrzAgdmqdP9pcdzKUuRb4zjJRe7VWf2vSqaJ6Q95SwA@mail.gmail.com>
Subject: Re: [PATCH 1/2] drm/etnaviv: Release context id on failure
To: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
Cc: dri-devel@lists.freedesktop.org, kernel-dev@igalia.com, 
	Lucas Stach <l.stach@pengutronix.de>, Russell King <linux+etnaviv@armlinux.org.uk>, 
	etnaviv@lists.freedesktop.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> Gentle reminder if anyone is anyone on the entaviv side would be able to
> give these fixes a smoke test and r-b.
>

Sure, I will start with the smoke test.

-- 
greets
--
Christian Gmeiner, MSc

https://christian-gmeiner.info/privacypolicy
