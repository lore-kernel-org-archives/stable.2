Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797331604;
	b=omtLZPZyjhU0mhqQvQLWZH4ilvmu1xfdQ5pl03dnBus9lkYD2KvV9TCYE8Fy303ORJDH
	 XU1ZZvVx4DWGR5zq8ohI6HqQ7YowUo41I2q4xShnkYjjUgBo9mJIabiahf7JTGapSitM+
	 C2cuc0cexPUxbKSJ6u+YHlbO/R5/xtGglP3bIsCGZJ3+n2eVX2KYL6aBx0bspjO/DA7Qw
	 0BJ/Xry86bXIYIFGbtMidSkvdV/1q4yFI/F2m7hvz2k1iy6Alm6O5P9XWij+2Kqnj+ZkZ
	 pVrk/Vj17G9hDIFE9kozAEne/6JPfGzne3/xj9CttHg1OtSQxXpcB6mhI2w8/JEmbTw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797331604;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=IEMJ8OO1+zfiDFNHeq46iIvIblp9spBWESSAfrUqR9w=;
	b=zi/1kleoVAGcdM7bjPkZ9HVAIgayShHflrfuMjvDzvkN6grA+/o5pzVUwEibVwMVMOIY
	 dxMYOnAdQw3zkiUwSFGS/joVNlso1L9XK49NET0Fz4Ujt51NOwLXVbrJP2TieGDtOJ9iA
	 V+V5ehPKsFqzwL/u+8AWFoKqYSKfpnmW3y48KLAQAtq0iSH9QSYQM8noCjSevUBNVKD8P
	 3KpCnj9RndLrJjmqQLyz8MyEx6FH7n7CnR+7ZwrXWzkoRp2ua6j9kvQ3mZMbFMMomuwgX
	 q+q3/1P595YQz/dQ0R5lyyVOUxDZa7N5L/76U8/VMVn9YB86CcYa7K75bQ/Q4LnYVZA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OWDkGA+O;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.49
Received: from mail-yx1-f49.google.com (mail-yx1-f49.google.com [74.125.224.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E591606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 10:46:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E591606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OWDkGA+O
Received: by mail-yx1-f49.google.com with SMTP id 956f58d0204a3-67bee1f693bso438111d50.1
        for <stable@vger.kernel.org>; Tue, 15 Dec 2026 02:46:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797331603; cv=none;
        d=google.com; s=arc-20260327;
        b=G9RfLWfPW2MqhBlmUNubNjkzdsgTRKbtjbHskOzyUlubKTbexTZf4qNyIc4vgwTjho
         tul6L56jkkrhOfUKBKlP72RkQ0k+QT9pFr0wCb15oDopENTpjSlQXkTnN2h89QNH2ho0
         fiSu2nmOFTvdJWZ1IrGZl5Ntmj+JMg1wVxB8BFFFlvpn1ky++1b1HwXWWglofeMSX3dY
         4g/QBYeaQsg2RQaLbqBSiyhTfkfl5Ua5P3b97Hc05UDVRIPhtab2zK7R3eVg8jjyP/Je
         NC8xy81j4IkAyyZwVkPe2FYjnZJCJK505+2Sz+bFKSUQJDObB4hdQfvX/UHbKenUKuhs
         ccAQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=IEMJ8OO1+zfiDFNHeq46iIvIblp9spBWESSAfrUqR9w=;
        fh=zo45oxPXsmY/fFLGxz3yahxE+ubUxjQly+LyrkOSvbs=;
        b=F3v4eEtLxPfXqqeD1Bbiqzul041+cXg+6qPGELpITMiTQ6r55PUWfHULMCt29IMNAG
         jOLpDjuoK2kUjbnI8aa1tfgnvuRUyol3n6oHPFUrwBvHVJ528jHR8kTUFINn1lqRJ9Tb
         J5NQEhAfd8YT8p/2k9seTBDm+9tKOB+dV5WaXbMUuSBPe0cZndCIzWgqZqORBfQ3g8Mi
         pM0IIyBggYUuzJTpfPOxvLVsqPnLjlv2nQ8MA4s1z6MeFwlLz5+VwSXyIScNQwhcgxZq
         h04A/TzQfwb+iJf84+RT/1LfUYExOr04L0VHyge+ISNXQFPGFsLP84Tn+LwCfPuQH+nz
         8Cdg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797331603; x=1797936403; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IEMJ8OO1+zfiDFNHeq46iIvIblp9spBWESSAfrUqR9w=;
        b=OWDkGA+ODIp53gp8Fl+stkDx+LSG32wk5LIAx6rHPLZexAN8L/qJ1zWUlDA+H6z81b
         ACT7bbCUDmqCGlXHdIIhkpzi88XBbeSn/rkcA7SKTFrRVRGyjuSnTKd6gmVhUXzXhqM2
         KDPYBTd9ElT46viwa4Alsjownt+xBhTuqu+8/HkqAcTM8VsPMiOE9L7hZtRZienfI7Um
         Yozgvv+tDgeV9907HMkHgOaQrNIOTIBkz10JvlgketBNAHW1F5Uj1e8oE1oYLUbRw2MU
         XX3aPv073MsBhLWJInYbmjhNEyoISj0a8uanb6l8fYRQ2vFzLxDjIByKWVcNyz28qHH/
         uzoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797331603; x=1797936403;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IEMJ8OO1+zfiDFNHeq46iIvIblp9spBWESSAfrUqR9w=;
        b=WB8Ogt+j4vE1O0luMdilNWgFmye0XuqEdnOJuFiGnYRtGLzEsqkXmgX/vg6wSRkBFo
         rGPmw73offfCHAs3rNDq4JEyvlt1/oYGvSEaO9za1E+B1/YVHrYctGFLLjO7Tu7jEolh
         9juzsxby2ryANO68YQcTUSt2hrUG/Ff21wfTpK9S5X7diTxM64GIy6vX0R8crvXkEnkP
         9wep0L7TSa+a35ZS0MHndStjuoueYjdj02gXNQpz5mJK/RjJeYpDGSpAzaNYAbgp61dQ
         93xF/vZQbzJTNXk6XysQex/OxaYKe+GqJEJcoSd42iFxeQyrQyLhN8NZC+QE64S1b3nl
         3S0g==
X-Forwarded-Encrypted: i=1; AL+hErEHD90N2109y1s0K6HUUdGppqJnPCd5TFChZPuH/VXJO07h7ArJ8uOWtm5OL9+xDL6r6585ExI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFJLIeLCSzcvIG8yw/ZV17NRVx3lUIez08z/NV59DONOBOitJ3K
	QN/uh6eKSNdnGxl29BZZGoHTuE4OJgzc1xcQxwanmcLrtK4iQp6C64HtME5C9urLGRQwiVxZNF/
	ZAdEILIJrd29yFzP/XLN+crfx2+zXLNU=
X-Gm-Gg: AZFdTZfthFydHRZzrGGmiwlZOQ6GbpsKi12C2n/ffmDowuSQ05nF6r1vv5CNnBYWIHW
	yfeI7uRqPFuUWPqassBFogtEjTHOaVtNCjqsxkGS4E07OIpgHCxB1K884nA9U1HahSlot1EekH+
	c0uf6e8kr6ZHXDr+dnkrRwlKIRUHSl7bGHWg5dOE0kqi5zYeSeavOy2hvhji39nrp1f+6BGWEC/
	Oy7n6PMEC7RfwLKwaKT3ZkT7Q6yca0JDOopNhjbSM1sNUhyY3sANo9dkze9E1bG6LozqxQuJbsM
	FNjUw79UV0hAGrqJYn9vVW25fkM3l1KHGW2a6WLc2LUmSKiKi53vqj7/JHZroSNz0zmyUjPNnzW
	KH0G/RsmkR130M1ASc8fg8Y3pK8Zny+lmoSkoAMkAbLj1mgCm7Tf9vp29fQCMsaZKy9V/cpQm85
	xDIrOGaHgIu8S9xTQ=
X-Received: by 2002:a53:da42:0:b0:67d:a3f0:7d98 with SMTP id
 956f58d0204a3-68093d711d9mr565019d50.81.1797331603304; Tue, 15 Dec 2026
 02:46:43 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261212-pvr-unmap-all-loop-v2-1-e1a86e3d491e@gmail.com> <CAKbEznsmp3MfRkjtE1GMUBPBTxAKgb3yptd+ENM1h4b-u4w9HQ@mail.gmail.com>
In-Reply-To: <CAKbEznsmp3MfRkjtE1GMUBPBTxAKgb3yptd+ENM1h4b-u4w9HQ@mail.gmail.com>
From: Gyeyoung Baek <gye976@gmail.com>
Date: Tue, 15 Dec 2026 19:46:32 +0900
X-Gm-Features: Aa3M54orxetobHLGsyvjZvCwpTKVZOnklcqOwd1Yq_n8zDtvqw5rTl-npc3YnqE
Message-ID: <CAKbEznsd+Ha8Oa7hNRVz4=NPhr0OG=RNVz2Wkq3tFiyQg+V+9w@mail.gmail.com>
Subject: Re: [PATCH v2] drm/imagination: Don't retry a failed unmap in pvr_vm_unmap_all()
To: Alessio Belle <alessio.belle@imgtec.com>, 
	Luigi Santivetti <luigi.santivetti@imgtec.com>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Matt Coster <opensource@mtcoster.net>, Brendan King <Brendan.King@imgtec.com>
Cc: imagination@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
	linux-kernel@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>, 
	stable@vger.kernel.org, Alexandru Dadu <alexandru.dadu@imgtec.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 12, 2026 at 11:02=E2=80=AFPM Gyeyoung Baek <gye976@gmail.com> w=
rote:
>
> Sashiko's review raised two points.
>
> Point 1 (L1/L0 table leak) is the TODO we agreed on, so I'd leave it as i=
s.
>
> Point 2 (GPU DMA UAF) is new with this patch: after a failed unmap, the S=
W
> cleanup drops the GEM reference while the PTEs are still live, so the pag=
es
> could be freed under the GPU.
>
> A proper fix (an unmap that cannot fail) looks hard, and I don't know how
> long it would take. Until then, I think we have to accept one of these tw=
o
> on failure:
>  - keep the VA and GEM ref as v1 did: no UAF, but a leak, or
>  - free in SW as v2 does: less leak, but a possible UAF.

Looking at it again, I think an unmap_all() that cannot fail is feasible.
I'll send a new patch.

> I believe either is better than the hang we have today. Which would you
> prefer?


--=20
Thanks,
Gyeyoung
