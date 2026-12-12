Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797084144;
	b=lXtnVQTEUv+VrnwkF/HYWvnqEAStPM/QvdXRa3oVJsIiasSh+2CpjSClvfC4Fb7bYVIX
	 OG2W4hYyTKtUal9yaqq8ojT9qJrOoxp/e+Lyw9Fp9oMgNqLJ8AOk/pbx0OvdckV9jzEOz
	 MJtxYLHku7L6gVawhhsbsvYVdsg76VXJpXTyQf+caLmH7WgxWrZPg/zTdhAd2eW1eTTE1
	 OXPpoEN8ybDGKNPVLkkUBYwCpiNlNWHQpJeFq0quJjMBlLZJ+FF5Mlqjha6iVxZVSemin
	 pK9kCsGNmFSN7KDF4NlQnZ4n5FgMokFlJ3LLmBkuM53DFO1tRKb8ZYMaEzkG2a1be4A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797084144;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=88+QYQMVBxF8VnRYlra4a/hrmCeXjAFMwUOrZFm39Ek=;
	b=C/GjERIJbSzHiK0OOf7t//bHQ+SHpsRxD9sppM7k+AVSvKyucnOeiTBu0S5mXJ5jk+Nj
	 u0fp9iJM1x9tM5TsROBLNbp3yGWszuXWI/DMJCdrMKPBqFKOq1JunNCDOPKWNTFarnPMW
	 oGwI0829aBdu41IsIv9dEMORBejnMmTg8V8yj143cazk3fmQuGhr5uKzB8NNGcPow2mv7
	 ejHbDl+taM+WlezYOKlxZNo7YawRHRQr64trNKXtxuJG57eIk7/kkNgQbqXYdmmScfl0u
	 bc8dc/CGMyUhdE8Iy4QDzyIJSPpUDxvG4O8r6L0nKxtxChL5yaGqC3StOlW8HyFF9ww==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zVRsZ7Cd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.172
Received: from mail-yw1-f172.google.com (mail-yw1-f172.google.com [209.85.128.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66BE4606A32F
	for <stable@vger.kernel.org>; Sat, 12 Dec 2026 14:02:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66BE4606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zVRsZ7Cd
Received: by mail-yw1-f172.google.com with SMTP id 00721157ae682-8b5f67966adso16415457b3.3
        for <stable@vger.kernel.org>; Sat, 12 Dec 2026 06:02:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797084143; cv=none;
        d=google.com; s=arc-20260327;
        b=kaNbmVWJ3iomPF1EfTYmh9sb/u3NOsNKoJPD/o618TIzNRTWqMtQ4OEvJEKHDXD5ST
         59RvOHS37e0wAL6AZ2ucsthOOPsU9eLeLGZMAXPeAiCRc3aMazJOk4gIcQw7cqMF3Y/t
         OzgkynXzg71O+ybcheGbD85YR+2pw/QVlAYKxxx8UrJhSV0NR+tAaOsuZLzSeckAhsSY
         22LQjYpp7YiyHylyBv5cYhB68NC7Iu9uYKJh+0BesGM2zFBL4kWdNTm8htGfVIZsxcuv
         t+y6sxipskiePwQ92I4mGMzNdOLEJ7ibdqoBQ3d87PMbF/yWQ+R3JJ+a1lZRNOIdPTvS
         xb2g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=88+QYQMVBxF8VnRYlra4a/hrmCeXjAFMwUOrZFm39Ek=;
        fh=dw7LSltLCaG2wMpBmaGmR3em/2p+aLR+yCZPHBQo3sU=;
        b=ejZfdLp/9xTZUA8JVhnmOpKLvLqxsLM7EYq5hxy9PIYfBRza1R6f4xnoVgsgWhpzGl
         mb5JRkJm8Uo8ayVrf+hOU33qvqYFWsE7dH+eFPcrLxHESDYEBVtN8QRlge9XTp6R42k5
         F98gEsuaX+ZEvELa9H69q67I7m0ba+cJytXmP9xMZTwpsXCvlXYKy94FauksIf25v0aw
         lvdKtL6MVa4QNaFMcMxSZYdnv1jEf41q6UFhFm93RiP7JI3hIJaXiZ1Vr/vw8/2rajlk
         COD3ywhpo2C2fpST0rpjsjhuoMSLmQRhBGvbDxGFnomO11q1PkE4aIQZuAgdds7V4gUx
         lTAQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797084143; x=1797688943; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=88+QYQMVBxF8VnRYlra4a/hrmCeXjAFMwUOrZFm39Ek=;
        b=zVRsZ7CdsunkR8WwqZOTj8Al+MGniZLb3zMMEt8AvAUv3OQPaFmEuOxhOEd77zi362
         pi/1Ul9lSbm2Q6kSDbPTlx2YRVuZ4jRUgGGoYkWl1I+tvdSBXLRERVRTZSEr7BBGpSAa
         VvWJKufF9G9kjXLuzDgIX3sja7PTkhbzZbI5ldOiONVqYY+rwnH/+wzgZEZY5MnOjiLW
         9niLHLg5Z73jdFaQ3RpdrFCQYbBHopSFAMqElBZxwicGLtbKoOyoq4BNrFKejT2aNaOA
         549+jUgRFVp4Z0QhJwwSXROSaPpd2dRIkWGwysCxIS18SfHB9na+BkRIFIODQOc5KLuo
         iMew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797084143; x=1797688943;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=88+QYQMVBxF8VnRYlra4a/hrmCeXjAFMwUOrZFm39Ek=;
        b=dq9eUx/zJebA8vcHu90eCjzbjE4DoCPSzF+saGh4r7YI+7mljLfuOw8s823dpi8im3
         PFAmSm/oPhA5wLsq4J20Ctt3bfBzxdv6eeBzsnYI14KU58ko+cr8rjK19fsv3vfLO/tu
         CBXzoHt2PNsB+MlHuJSyV3iNU46eKjhmubrsSHOaR8KSmYBOaXJyWlwQ+T1LltayYpf3
         l+nRzTwOX/P1tdCpI4+0N0iUjC1eY4fd3J+ZfObCZpF7AZDUvgmXdSyqbAYK/NbMGk32
         2sNv4yv7ZxqjIwfKGKzsz8jM+jBxXLgeyddFQLvRsgefDzmHRRxqHMSvUUm/08YnLYX7
         M6bw==
X-Forwarded-Encrypted: i=1; AL+hErGOZ832V3QfsK0lG7V/CATzzagdcaTFZTer/oUVHb0Wq7Qxguz17nzmyh0YBOKd1CBQc1vEO34=@vger.kernel.org
X-Gm-Message-State: AB4q+uHcwvqJ6LmhMi9NB5OALjFlLk5kTeBG7YnTmFGA41kzYXdkSc9V
	CZ0p29BJshS51LthyHW+xcHneis3y9WJyNKNebJM29KmkDEiuetLZIzArE31xCM7OTdnYi1/BEG
	NwklJB9hSigs+5gHfTjHNVNLz1QcxLJg=
X-Gm-Gg: AZFdTZer1w1G+mbRX3ALTPiNi5Dmq8UViILojPmS8bsJ117xsV35QrA8IIR3feBRPtk
	fdJizna1+0K5vM9MzGhUZLAU/ZEqVnFeqKsH0IsUkj3pfrCJdDHunqv6ddZn0VCiUqX0+WGa/QH
	xnG3tVAwevniVB7r4vyc6TSNpEVKL7RC0wHApzGBt8eoT/ofLknPr3fkQuRPsHKWhTCc1oo1yWd
	jc5CvwjrxJ+4B2te6/82pKAIaXrJcN5y7ASiinnsyQMcxDAdK9s+1JfsNbJAJjNkoU7vZoVKMtO
	x5hBBsXYZoWo7sSJQOBJqGnUytanFr9D2+/xluMKqiAGxzmG8bVi3chTX2iONWzRfrbJIZTT9FZ
	txxBBMvzU2LX4YNxkTVDPY72Lqpgi5JHFu3XHEbA=
X-Received: by 2002:a05:690c:348a:b0:8b3:5b88:a21e with SMTP id
 00721157ae682-8b77781fef0mr3437207b3.31.1797084142944; Sat, 12 Dec 2026
 06:02:22 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261212-pvr-unmap-all-loop-v2-1-e1a86e3d491e@gmail.com>
In-Reply-To: <20261212-pvr-unmap-all-loop-v2-1-e1a86e3d491e@gmail.com>
From: Gyeyoung Baek <gye976@gmail.com>
Date: Sat, 12 Dec 2026 23:02:12 +0900
X-Gm-Features: Aa3M54oUXo4NBUJUyG67hklUZI14j40b58XhGuI_SBXrPNY3QoyygQQq_BUDGMs
Message-ID: <CAKbEznsmp3MfRkjtE1GMUBPBTxAKgb3yptd+ENM1h4b-u4w9HQ@mail.gmail.com>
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

Sashiko's review raised two points.

Point 1 (L1/L0 table leak) is the TODO we agreed on, so I'd leave it as is.

Point 2 (GPU DMA UAF) is new with this patch: after a failed unmap, the SW
cleanup drops the GEM reference while the PTEs are still live, so the pages
could be freed under the GPU.

A proper fix (an unmap that cannot fail) looks hard, and I don't know how
long it would take. Until then, I think we have to accept one of these two
on failure:
 - keep the VA and GEM ref as v1 did: no UAF, but a leak, or
 - free in SW as v2 does: less leak, but a possible UAF.

I believe either is better than the hang we have today. Which would you
prefer?
