Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=64.215.233.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796671330;
	b=BLbjQCel7ww4XmOf8Bx9lsXWAHancpRmJzcXLhSkk6fZAkmCsEy3143Dnrld+rR6turA
	 oHAGqD2dHDCdakFY/qg+mImyWFFcNBg+3KAxua2el3em6h40lzpMrZyPEQ4A5QojqUxyn
	 2pzLpYuTCdp23OOHDJI5GA8I8/yjJVglcOJus78v/I/E45i56Ks8dZbisGX9MULgesggF
	 emcKtxmqLW3D4BlkfVBNbYwjhWnYRvicjnxlOborZEbvebI10LSlW60wNE4WCSEFWfpK9
	 5bMHwbW4JRaLD5MXVDhvdZ4as8woSGCQxpS4dwcQPp+Nq5AnusaKiHpzoJ78LUy6jgw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796671330;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=VW+8PxVTq4aPg4xO2Sm+CKRs3RKR/wzQGmaghvt5FOQ=;
	b=aLpoZxnEpkRY3kFoIcLK+IHLwinsLF5tZTj4vCuquk5hz2lrhnw9hkST2bFtiKLwXUeK
	 eDqenougJobxd0PaVEUJpnhd8ybu4yMXG8Zm3TNd4T246/naU0upE5yi0BiSmAll8UXoa
	 Pbum6/vXoY2fTajSdZzN3fZMza6U2Omc1xjcJKKO1Bp2d+gOw7q7vhpAaH7j1Cc1gOy8h
	 994TPLm2T+/7gg6S+CxojLs1W8KBuVS1llet9x+yUbfi1XjnYWniKm2VzeiyWz0H5blmm
	 69GnKCA7R9xX/kiRB6ePZZf2mJt8OukLMVcAujWayixr1HtU0iB+eEniE7/3ZokFrzg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=janestreet.com;
	spf=pass smtp.mailfrom=janestreet.com;
	dkim=pass header.d=janestreet.com header.i=@janestreet.com header.a=rsa-sha256 header.s=waixah header.b=y+ZBs8DO;
	dkim=pass header.d=janestreet.com header.i=@janestreet.com header.a=rsa-sha256 header.s=google header.b=S1t2sDzy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=64.215.233.18
Received: from mxout5.mail.janestreet.com (mxout5.mail.janestreet.com [64.215.233.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32F97606A31D
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 19:22:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32F97606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=janestreet.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=janestreet.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=janestreet.com header.i=@janestreet.com header.a=rsa-sha256 header.s=waixah header.b=y+ZBs8DO;
	dkim=pass (1024-bit key, unprotected) header.d=janestreet.com header.i=@janestreet.com header.a=rsa-sha256 header.s=google header.b=S1t2sDzy
Received: from mail-ej1-f71.google.com ([209.85.218.71])
 	by mxgoog2.mail.janestreet.com with esmtps (TLS1.3:TLS_AES_128_GCM_SHA256:128)
 	(Exim 4.100.3)
 	id 1xaeHj-00000006L8k-0Hlt
 	for stable@vger.kernel.org;
 	Mon, 07 Dec 2026 14:22:03 -0500
Received: by mail-ej1-f71.google.com with SMTP id a640c23a62f3a-c525afa7494so260781566b.1
         for <stable@vger.kernel.org>; Mon, 07 Dec 2026 11:22:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796671322; cv=none;
         d=google.com; s=arc-20260327;
         b=REWxfQJVuVWxB9+TNdOmXArpjs6/gSi8cnFoXM3aFFlVK8f2VqQSIsjoZMx2jNuSIY
          WAoFpsotBJ73EhiGK57kSfw4/QWXFLsk7JfSldZHw8WXZbx3n3dvoX2qIZ9Lt6IotxI6
          oRdaJmh4u3Cc41NiaOxzhP7as4wpgPziAIzVlpxoHIBB2S9qTXP0cSPZXicweUpPadEe
          xWrP9muAtaB2DCCkHbDIQtSKbeoa151zbyFqHB+jItH1grPFHJHlwGE4gp/mKcQ6oSoS
          oekRa6sBWGibV/H8zZ4CPqXXH+EQfZF3PVNsjjXRHnXrPN69lCcyADlTF/W0gj6elaAK
          GHgg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
         h=content-transfer-encoding:cc:to:subject:message-id:date:from
          :in-reply-to:references:mime-version:dkim-signature;
         bh=VW+8PxVTq4aPg4xO2Sm+CKRs3RKR/wzQGmaghvt5FOQ=;
         fh=HHV3PBLE1Hj155fhM3SoG881N04Z6VI1XfieFB2/t0w=;
         b=jy1sP7SnaN2vdKAMwxNFqmWsjNE9b3xNwPZt4ryHT9tR9UMlUryAb87FSl65CEc97b
          hwST+hTJF80c/reGqB9ukC1BvEc1libaAEsCMCot+uRFMkMbjCjTM2nQqeJRU7nOoyGs
          d/8EBAh8qaYJOYKK+IcMEBRWQzPBlUwhFy7yMgqyRNTMPqrw8ldIF2VFk6eVPjFc3LaB
          U8istJgtMZzD3kCgOVDrYj5tdsYeksa3UlQ61zyb+kiURZEoBmKXzaMu2bSLHrDVOyP/
          h9Gbm2t1uoVPd3hsbnVHFcMmwLeAj6RTbVCtyQnObjX4v5if3c9h1yG1TD3sUipgEXsm
          JEQg==;
         darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=janestreet.com;
  s=waixah; t=1796671323;
  bh=VW+8PxVTq4aPg4xO2Sm+CKRs3RKR/wzQGmaghvt5FOQ=;
  h=References:In-Reply-To:From:Date:Subject:To:Cc;
  b=y+ZBs8DO3NWm0WMxBPdrk8lCwJcXPz67UNMMcZzkdFnTJD3xtk2T53oBwgBF/ra5z
  i3w9x9HhIXmlOVEZkXDq+wQo1X2U8Fjkwrhyf6o3aA5+prv0VU7zpaIPqo4S2yAh8F
  hndrnOqjN8RrIMuHUGm5pXRb4iv5zLsZRy8e64yrj7aHW6OWEX9PtBotcO8uNNBkeo
  J+B7xU7iIX//cCSTGlgKtCLXuSDMX6iOlzpr9ziBrIH6M185/NWTKBaJKacl3nICFW
  QEf1TalB26kUly7JWD9j6DKO1TwKLScP4zvUYjn6RNWh1Ra9T5rNzwtQsQTJ8F1qT7
  Twg8I+hBUYSMg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
         d=janestreet.com; s=google; t=1796671322; x=1797276122; darn=vger.kernel.org;
         h=content-transfer-encoding:content-type:cc:to:subject:message-id
          :date:from:in-reply-to:references:mime-version:from:to:cc:subject
          :date:message-id:reply-to:content-type;
         bh=VW+8PxVTq4aPg4xO2Sm+CKRs3RKR/wzQGmaghvt5FOQ=;
         b=S1t2sDzyFmCtlB92XmWWRUXj0XGu4h2/BANHs0OBnSl2xh2HfYwEGkeo6pBl31ByHU
          +rNltyLYBAVCq/7clzxSJdrTH0kpFOEsMf4R9PwhAUf6kr+/6N5rKQNZ3VaWRx7+ZLWo
          21d16dySQ9k5CKe6QQUW7/mjzfhNrJHo0UTLA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
         d=1e100.net; s=20260707; t=1796671322; x=1797276122;
         h=content-transfer-encoding:content-type:cc:to:subject:message-id
          :date:from:in-reply-to:references:mime-version:x-gm-gg
          :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
          :content-type;
         bh=VW+8PxVTq4aPg4xO2Sm+CKRs3RKR/wzQGmaghvt5FOQ=;
         b=nbgAcycFVJApHRMLSKr3I05KQE7EvFV8nadqQlSVgIuo/y9uoxUJ2/I+R6YfxDqtqy
          /QFPndUhJsqPn7QQ7MjN66yrwEcml68QuWK6IQfcJG9REPNz60ofII/hb0LPAqoiaPRj
          2EERSl3ClzM2JSdnmhxs4w814heufx4WQHrsDOIDkcX8IliawxyDYbzsP5NpU1wix2MT
          zuA43/qgMcwDl0rDmtzKui7I9jrGEHpCyFlf+q9oAV8EUQNzEC01j1Hw0YA9W8ksP7kM
          yxsMoyFxBhK1dAu3pcx2TQ25wRul2co+YI5PBPLdvYrGoGeKxAaioJ56H4dN/hxeUo+j
          Sgnw==
X-Forwarded-Encrypted: i=1; AL+hErHeWxUTAuZbLFn2k4UcXyrnjtCENQv5bAxkZ+UerAgTHmjCxQV5exQtjriIqmGFOV6Xnh8go40=@vger.kernel.org
X-Gm-Message-State: APuU4Z/JWefecGmx6/KTinKe7AuvYjxDRYfhfA2BM2LSwRkFA3LU06Aq
 	3HO4+EW0CU9vMEWcErklIwJ6hiF5CPWQMmfO4mVH3UVAyuC7kKphIH7sNxVqYCF1OjnouEv37gd
 	6Plrdm1jKPoGsDypjvRItayCQ8sB6okxn9r0qSGdWj+CCu7tDv1iJ67PnyzoV9jiZ+ATV7FDQMW
 	KIqE7gjgy1FX2uAAS6mJ6HJooUBj2zDSI=
X-Gm-Gg: AZFdTZdOytNksXsGlLYjBuSskIVTJta3OLSVu6k6pRDGp0pfGNpytJha9Nn3p/ManRa
 	pFMv0hn0sp5UuBqJqXaTS8DQYYKILeDol8sTUObtnvJF1O9XXhdAPUCy9uyBAKACrkSEFHccdW9
 	r7NTIsBCz4+ZLAGxwzeFHTyRjv1Ng0YKo4q/et1Q8aOIMB7yywWeWyh2zN
X-Received: by 2002:a17:907:7289:b0:c4d:28ba:f221 with SMTP id a640c23a62f3a-c52624d20a6mr728675666b.42.1796671322134;
         Mon, 07 Dec 2026 11:22:02 -0800 (PST)
X-Received: by 2002:a17:907:7289:b0:c4d:28ba:f221 with SMTP id
  a640c23a62f3a-c52624d20a6mr728675066b.42.1796671321855; Mon, 07 Dec 2026
  11:22:01 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130193139.1401044-1-ehagberg@janestreet.com> <9831f184-7a57-4c99-8871-79f555389f24@leemhuis.info>
In-Reply-To: <9831f184-7a57-4c99-8871-79f555389f24@leemhuis.info>
From: Eric Hagberg <ehagberg@janestreet.com>
Date: Mon, 7 Dec 2026 14:21:50 -0500
X-Gm-Features: Aa3M54o42sBIIQy7LiFJVS7gaL-u_qKl2jECDciqXuEDzDSjyXvWFVyReymu51Q
Message-ID: <CAAH4uRDndufn49akadOF7Mx_NyOUM5N_WFMTnW+s6St-Oe0WDQ@mail.gmail.com>
Subject: Re: [REGRESSION] md/raid10: far-layout member left with stale data
  after bitmap re-add (6.11+, 6.12.y, 6.18.y)
To: Thorsten Leemhuis <regressions@leemhuis.info>
Cc: linux-raid@vger.kernel.org, Song Liu <song@kernel.org>, Yu Kuai <yukuai@fygo.io>, 
 	Li Nan <magiclinan@didiglobal.com>, Xiao Ni <xiao@kernel.org>, stable@vger.kernel.org, 
 	regressions@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 4:35=E2=80=AFAM Thorsten Leemhuis
<regressions@leemhuis.info> wrote:
> Usually the stable team prefers to stay close to mainline, so they
> likely prefer "backporting 7435b73f05fb together with the patches it
> depends on". But note the "usually" and "likely": if that would mean
> huge changes then the other option will likely be preferred.

Thanks, Thorsten.

That is what we plan. While testing the backport we found that
7435b73f05fb alone makes interrupted recovery worse on 6.12.y and
6.18.y, and that mainline has related bugs. We posted three mainline
fixes, written by Jason Chu, on Friday:

https://lore.kernel.org/linux-raid/20261204174621.3475573-1-ehagberg@janest=
reet.com/

Once they are merged we will send 6.12.y and 6.18.y backports of
7435b73f05fb together with them. Both are tested on bare metal.

Thanks,
-Eric
