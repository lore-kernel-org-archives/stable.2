Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797275569;
	b=RU+7HK/99bskPx9/tPHtX81JG+FYCV3ry7qyEMOPCx3q3Bv8DMYSyt62vnKuHa9LzOsT
	 xbrBh5CYfQwECaGzhTZj7wQSiColTH78kF+E4UYU3KjYXQ4gg80ddiCkXm3EpnQe9LAm5
	 QpKu+J1F+5FiNlxMnEHRG+4OsaSbEVjFs0Kx19RgHBLELB3Jh/jETvk+6glWc7UXPyaKr
	 VNLTN0Khjw2DN2rnwbWpc8EYqIgaANrEUjOUY+IN4bcWUaH5WODG1Hk6xN3XdBa0QoIe0
	 szqR7iYlqGlMtrUvKzuTK+Ed6ChIl9pMoatESXPrDrnWffuhXq/dcRkUDRbM4+P+YWA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797275569;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=Ums99SwivOmXLWQw66Bn/TWdz9/LUVxfnyekbmsLktY=;
	b=UVANAQUC7XSa/Z4jHALOnuL4yFSacm4dZMVIif98BrYpFI+oGxL3VLJBZ/DovqNkMxx9
	 C1qTKB43BGVM+ybk9RVXECx6m25zDKPxfobo6NaUs58pJPKnfGlH4fFPbZqlDMNN6V/Yp
	 w0Kn+XhepW+wrqfUbOKDkWYuPaX5DVB9zeWegIuUW70dbENj0bTlFfLN8VibAL824fCGb
	 MYMkDXI0OfV7PBLpdsXRm72rutJSCq15HED9mHHusCXNLs/IUo0/2Aip4iPqgsiGxbLTI
	 kwv062/vYNOe47fBnOXwI1Bf+JovzQ2FvJnL538ErXoMcH9tkS2NKOUjAL/iRP77H0Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hANysNNS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.177
Received: from mail-qt1-f177.google.com (mail-qt1-f177.google.com [209.85.160.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D489C606A321
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 19:12:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D489C606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hANysNNS
Received: by mail-qt1-f177.google.com with SMTP id d75a77b69052e-55f19d45cf4so19933841cf.0
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 11:12:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797275568; cv=none;
        d=google.com; s=arc-20260327;
        b=OCEUlSJSFmmnIXACfzH9Ur3//ZvhkC64widVNlBJRrS94MrvRmarnrZiiYU+RTSkj7
         YfHCvi90I1WzDHGZhzRqjDfvkAqYb8liDQLrRQ9GPVMf6vnQWSxRcIhRDAStE7/rXs/U
         TpesqupxVHD2PJidyz+hUR1qIqJ7Z88tw0ORqwWTzkat1KBYDH4B/yJWJUCGUSFm2trr
         syQIMkHQWxsitxxPZU1Pnp+OXLqjIW/n1ylcdDXoPFLiJ2UmsJWFsiGJp4U5wAvp7H84
         XkVI8DXY3JLv/XJiMFXWmURsbrp4jHrxiamd/rOdqylV/TNpXCF8ivHM5MLZCK/1+ytK
         bpqw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Ums99SwivOmXLWQw66Bn/TWdz9/LUVxfnyekbmsLktY=;
        fh=Ojd3JID5ruKCTD0HjrLhhqgWr4TaY+Ij2+OGgqma1qs=;
        b=S3lgcykEe0uEYDsyaolO3ZKWwnumPHsq9NSvZY/c8Bo216Yb+jYSgy2zyFjiCuBky5
         QLV8Jl2UNWacG6g457y6PfUa6ABVLNR7E28brT2gZO+euo41xLXd1q2C5bovhSTUkLvO
         gPVrK2jzFOKzW0utEWzEYnYbrZvxqDGSv8OcIcX7CRNL/fw9Z/5s1b+/A+QcBPD5wcDS
         vhspmdbiJezElTMJ+Gh5PrO7fw6XivJ4cRZtPUqEdCTvpYYYVQumlw7b3OWaJqnTTzjJ
         Kj9lNctW5oLx9mhqQ68AM6zdfVN7xnTa5lMxO+g8Xh+HlMfh6+rZbWNgybUIygH5qMkK
         0rjQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797275568; x=1797880368; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ums99SwivOmXLWQw66Bn/TWdz9/LUVxfnyekbmsLktY=;
        b=hANysNNSkSOu6SHod7wWARC1X/XJUlC0uRphajW1KqC3Zy2O8EgLofHrdGClt/AZqQ
         6qPTaBJuAirEHvIjG7y250f6gTeaPIVyy1q85dE9PZVtSn2jpY8AA0hUfU3V3qFVN8FQ
         WnvAqKSK0OUcNE95yefX3L5J4OKJvcUEIge8rBkUUbRMt5RhTr50fNi49seykEAFSGhz
         rRTSr3Q1lV3o1dyMXgt0BhQW2BdhfTf/O05zH3iJ3E7XOpZGQRVbjPFRPYH2uFynPQT/
         kC/lb6F958S0qDWGsqdFF/JenTHty1Fc55qbVXiVcvXdRKuHfSmqhrmx3/wjJdzgr85b
         eheg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797275568; x=1797880368;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Ums99SwivOmXLWQw66Bn/TWdz9/LUVxfnyekbmsLktY=;
        b=vKu7wxnJB37iXOWeXFd2UNrIWFQYlNwDKcuKAkPdGOasiOka18QP1AIOqBcbVSWyIU
         CQcPwT05j3ORrmrZs95EnP7bdL6UD9H+/ax1i+TEnVJZQNGx3ZmdSP6T0E0ddKAjxV7h
         eUkHfLh5oPaglMt6iE7AZ2suCZRjSzYtgy+h/6Cw7dthHKnABHc3pZZLpL+IrCrIzdfE
         0ZgYU15oX7Ew3smrgweLqniojp3Uf5jA3Pm3Nj2kNlzK7JoCcsQfCbWQirWZpJy/ROLn
         +DUshL4iBHnfczvz3BeQWrYr2Q8U+B54Xp3Yjz07IAh5zXSXbtUgJUzmbainjw/Q4m8s
         jyGA==
X-Forwarded-Encrypted: i=1; AL+hErHSlVbwluZLPIT+agn5Cs2P1LVd9ipdO8l80HSD+epOIyFfGL1NmzE0gYmRLzJggzRHDyLAVyQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z9Q4Rtiqh6Mixvo05ecc8EuKkFmBkuDtIJyti2tC2rjZTxNPiQI
	IkYic44UnTEN9Gbk8HRo42WlWZ7FYio32RA4LDvA73XZi90B1xpQFXWaTqGn10Mv4wQ1dcdvYby
	zM19A9eb3B+2aLSCxu7LlhVsKG1j6BiI1+ogl5JbmXqTBFIU=
X-Gm-Gg: AZFdTZc+Lr3DD4Hb1acs7fMMoT0rD8d0rm9NA6mlWooENqPEFY70iZ068m26LI/mWb4
	ayT4k0pN3Glw7KGBVu6ozfYg0wqj3l3bQAVRTAQultinIOny/h/8Jz7ct/GLcJ4WIhbNl+IlZCK
	dLkySoMsE6BkJ4/DWtFv3kW9i+mF3KcUCa+PmJdG38k7KJKQiJqgRcO0ebR7bhLuC4kazn2KT39
	t9RfOil4V+B3MbKJ6jPFWBG6WCYu3Hspb33i6PGbsay8C0jIS4UjaZWKi1Jg8M9OInGoh0GYDXh
	cLzxElcwCwuQnTTBkIdsaXKz5UKIBVcwUyUEKkfrUoecxpSwOnGWlOTVffdnDQ8OOHtXasfs+nB
	SPeKxTNKCUt3LiDL3WvaGr4xeSurZdDDnNzMKnW9xxxMXYE8JFai94nuZ6KDMZmFsAnm3lTJ66g
	==
X-Received: by 2002:a05:620a:370b:b0:93f:57c5:3e38 with SMTP id
 af79cd13be357-94afdf073eemr1541821085a.65.1797275567700; Mon, 14 Dec 2026
 11:12:47 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261213-iris-pm-irq-fixes-v1-0-f056af12509f@gmail.com>
 <cqJ7WiBeRvWjRYLwGdIA0qDGq1RTPaWvYO1E9RRwErbk-FA2z7AoYIfG621GUiq4jAOQ8BOSRob_SREUGusL6g==@protonmail.internalid>
 <20261213-iris-pm-irq-fixes-v1-3-f056af12509f@gmail.com> <9b4c91fb-84b7-43ca-9fa8-8d33db306468@kernel.org>
In-Reply-To: <9b4c91fb-84b7-43ca-9fa8-8d33db306468@kernel.org>
From: Lorenzo Golluscio <gollusciolorenzo@gmail.com>
Date: Mon, 14 Dec 2026 20:12:36 +0100
X-Gm-Features: Aa3M54pGttlsdMrYSjP7iKj3L4ntAGBY9VxQ_4zcSDgobAoRvQikuxHtSQrrlpM
Message-ID: <CALemegFWE6V6vb9QS=iF2BS46eyZjSAAVTxS4xOwruH1x4cSbA@mail.gmail.com>
Subject: Re: [PATCH 3/4] media: qcom: iris: Fix IRQ deadlock and race with VPU power-off
To: "Bryan O'Donoghue" <bod@kernel.org>
Cc: Vikash Garodia <vikash.garodia@oss.qualcomm.com>, 
	Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>, Abhinav Kumar <abhinav.kumar@linux.dev>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
	Dmitry Baryshkov <lumag@kernel.org>, Hungyu Lin <dennylin0707@gmail.com>, linux-media@vger.kernel.org, 
	linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Bryan,

Appreciate the pointer. I'll drop 3/4 and rework the locking separately.

Patches 1, 2 and 4 apply cleanly without 3. I'm happy to resend
them as a v2 with the collected Reviewed-by tags if preferred.

Thanks,
Lorenzo
