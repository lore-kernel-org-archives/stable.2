Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796278739;
	b=4bNpo6Qjpho+xUhs4RKrkHq8gp4Ay0CeOfaw0p0V1rOliH7S+3VWiOAfoX73RPr0IF1t
	 psYpXdjg4WqHtUFU4iPmrIiA3wTISFXVk1c1Y5FGUwS3zVV/uoc917S+iqmJIC4ukKfyR
	 pv9gB6zG2Zm7DT9Cm/UeSi/i0ENq01dW7ci/KGrUBQ2X58IWUCEZWHhtdl8EmNoExgH09
	 QrkD9Ha5GbG/qkYWHxcH72QY7o8iYaFIBcKDC7R07cBn+cO90O0AeR4DIPppLEG1/Yl4e
	 j4gjK2Hgre7STfh/D1kbyw/fZNXRNGDcM0MEwmcFyaZlGmb7My/P+F8wUtZuhjiaJBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796278739;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=NMel4vORwaa3lh9kulHCx2g5uKsFImlnQmDP5zyTv0Q=;
	b=fi7r6Cb8whFR4UnRQk3LQgnRJrnPM+HTQCpoOlxJSLNVdkivGK68GnzK5hT8JWPnZPd8
	 Fc8tHaYk6mxqfk6adorJrF3UXcStpnbsdLvCaGPHK5/JyqC2jLwLe3SDsQsF49B2okDhZ
	 SvRxVN4dqXX2lFXo+til0ueCy2DOFW0+fpP+e73iY7+4YPzN+DF6jybYRiNJzvtkb4yLq
	 6lFG28quw62lNnQ33JhocqW8ZeiS0VplCsbWiD2BzKaSZlZ8mKsJoAcCRdYrze9x3wUY4
	 lbIELwlmyviaqR/4KkUzf0EneFdtkDQmYoQstfuak2Eg37qokeR/WXIQ7RE8YuW++Tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=ALxuw8Qx;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07BA2606A322
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 06:18:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07BA2606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=ALxuw8Qx
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4ac109a8a12so8248265f8f.3
        for <stable@vger.kernel.org>; Wed, 02 Dec 2026 22:18:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1796278737; x=1796883537; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NMel4vORwaa3lh9kulHCx2g5uKsFImlnQmDP5zyTv0Q=;
        b=ALxuw8Qxvbqrf0SRL87evYsYzQ5mMqmUvHzohzvIFuPRwOeNB7i9NIXAoD2SCdCp7M
         n6RyYvUwUIQzIJCI+NNOmyUTIdvxfXUDbJCw82wenzO0NWaUfP/jl9K2J0aoAifZ7cO1
         WrzP0IEFXZt96IRYG2TQlTxszRkn6nEHuPINsXIx31PHoglIGztd4IXKN+knrpAEi76g
         AUvdZ5AaB+Ey8TzdzHXwKEtEK++WlFIHJS7AIe+cnjjKIHVmGEFc67DnVU0DjqRXsmlI
         3bBchl14vPfXfP4Ls/8Et970d9CXmBmdLeoZGRvAWeM4QYSDE8OxLaeH7qo24WdaM7IS
         stYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796278737; x=1796883537;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NMel4vORwaa3lh9kulHCx2g5uKsFImlnQmDP5zyTv0Q=;
        b=yq2Dkf1iKX0Ac3JGhj+rs6gZpF78lNtRlCjk/7VW0GvkFnl1vFixLLupPtXyHgZGAQ
         WRc1pA2wDng2xxlGrMeoOxfHj0UyWoGQ1Lcu1fmEQl59qZG66Tn1XXPw2YFht3ZZmalD
         hE78HbNIJwT25B0D/yi8k85BjEhpQii5/RsFfHiETp1xoEKl/AngPqG89giLNDBWpX/J
         omo3WGyLGxHy6REX16ju145BNiQGxbTNMV+IPWQ5hK+6t35sNWGfjPRUPHtn1XRTLsSf
         YY+ckyJlyyCn8g8uVl4FCWcgJ6Dp3x4f4AvkeiWX6p2AHIweuCgMubdjpi0JzP8SLCrV
         l3eg==
X-Forwarded-Encrypted: i=1; AL+hErFFKMspvqX5o8JAQmC9CNFw9RVtmaP81rJfbayT62CdQPZf0jNWMz5cy4t6PhBMuM79/Ec/i00=@vger.kernel.org
X-Gm-Message-State: APuU4Z9pNXTqsuyP/oWtomPmAh4YqL/XySvC/Y0zlY9NXU+6fTIAlxpH
	Vn2335bjy9tHzBRPDyoQZhAuckxzo4AoUnKAI4TZBDN78i6x/eIl89uIwUzW/DY2Ajg=
X-Gm-Gg: AZFdTZc+CWzbJ9BO1vxTvqejzlJuKBP+wRclLJlaN6fPmLOqcG6zEAdvIByq7HzsZfi
	wZGyqPxIv79D7Ch+MqvV8Tfg7VLBpNlwkVrHYzM322VRbbeVA57M5Ltv46aNzTS3DOjV5H0I+eL
	6Kfey5ddGicKOqD4bGY04aMN1RG5n5Xi469qlgI4QgkWTcdk66Y0s1yWNJHV2dDm0iRWQjSQA/1
	dbyMM4EpbrDW95EFCgs4wztEo1++XbuRBIvbaGSqTFQIkh6J9DdyTaV0dqj8KSh+VaUFhv+zCl5
	qxbasu15/rijgXVbnug0aybTYCwXHVgk9Lw131tfq6KvmZaERznMf0rpDY1EfXZFQbtS1rczSDt
	Rf6ubJVYSucxO0vntFcr/szLP1ASRnu5CLqQflmH250Cx5tW5bGkflZQbAZiVlqJrTedmsciH0+
	s+Y6L0f6k9SwismJ0qeo4eMyPaS0bPkShyXx4dTmUeb2Fwi1vQGRrQNnYnbgNmGzLKtJl+j1HOR
	CTJB4jw371SGQlLEFVKmTnhBa1doSDj2xIfYAXRVPlHIpXK/KSNhzrRD1SsB7D3zV9w4QJ+E7S/
	2pXlmjwQoSqfrd8lZt9ZNJ82FbT2k9OsyCs9Sx0=
X-Received: by 2002:a05:6000:1841:b0:48e:6f76:de9d with SMTP id ffacd0b85a97d-4abb4c7ac1dmr97465997f8f.46.1796278737375;
        Wed, 02 Dec 2026 22:18:57 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a67fec7sm77777609f8f.26.2026.12.02.22.18.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 22:18:56 -0800 (PST)
Date: Thu, 3 Dec 2026 09:18:53 +0300
From: Dan Carpenter <dan@pereq.eu>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Herbert Xu <herbert@gondor.apana.org.au>,
	Nicolai Stange <nicstange@gmail.com>, Mimi Zohar <zohar@us.ibm.com>,
	Eric Biggers <ebiggers@google.com>,
	Karthik Bhargavan <karthik@pereq.eu>,
	=?iso-8859-1?Q?Cl=E9ment?= Blaudeau <clement@cryspen.com>,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org,
	Dmitry Kasatkin <dmitry.kasatkin@gmail.com>
Subject: Re: [PATCH 0/3] lib/digsig: fix some bugs in digsig
Message-ID: <axEJzXaPNmEYtgSG@stanley.mountain>
References: <20261202-digsig_send-v1-0-2797f094dac3@pereq.eu>
 <20261202125716.6d3b02ad55f627a480550617@linux-foundation.org>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261202125716.6d3b02ad55f627a480550617@linux-foundation.org>

On Wed, Dec 02, 2026 at 12:57:16PM -0800, Andrew Morton wrote:
> On Wed, 02 Dec 2026 15:20:27 +0300 Dan Carpenter <dan@pereq.eu> wrote:
> 
> > Pereq is doing formal verification work.  These are some bugs we found.
> > 
> > * Dereferencing an error pointer on the error path
> > * Not implementing the RFC correctly
> > * Allowing garbage bytes after a signature
> > 
> > Fixing the last two bugs is just about correctness and they don't
> > actually affect real life.
> > 
> >  lib/digsig.c | 11 +++++++++++
> 
> Thanks.
> 
> hp2:/usr/src/mm> scripts/get_maintainer.pl -f lib/digsig.c 
> Andrew Morton <akpm@linux-foundation.org> (maintainer:LIBRARY CODE)
> linux-kernel@vger.kernel.org (open list:LIBRARY CODE)
> LIBRARY CODE status: Supported
> hp2:/usr/src/mm> 
> 
> Someone please change this!!

Someone needs to summon Greg.  Say his name three times.  :P

Realistically, it's probably going to fall to Mimi or maybe we could put
it under crypto?

regards,
dan carpenter

> 
> Also, Dmitry wrote this in 2011 and may no longer be @intel.com.  Let's
> add his gmail.com identity.
