Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796391467;
	b=4yENjRmuUE5coJuWRGV3DuAxsdqD9xKkcJmQkZUPYElTpFYxtiXpBmFDmHpUfT/q4nW4
	 l87UdeT9zRiBmFgMUc0ignJ27cKGMbTFZ9IV5ey8v+axPFwXPJdCHLP16TLh+isM3Yb+6
	 nIKdnwqaoXMMtVobBPKJxlLac3FfLUm1o+UHuqyA7xMdfQadg78G0FFehU5ow2m+i9uPR
	 eCuvyNMU+NRsG+IyYug8UE2SZNsxMuJ9xpY9bcd+fawIqx8eO97MzcGWqsC67SZ4M+hfm
	 NVoPuGqE1UNOQ8jaGW/uOUMEmOBABnBJEWuDEU9MEEJaN4WEPA3x1eTxN/beRuorN7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796391467;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=R7dDUSi9xXR45++Zd/DHat9E6MiuMOhi4BE+PBEjPxA=;
	b=uAT/BVJjtTXYHmv1IMLxPjBTXQPEbXLTIwKpcXxSvWyunHgl5YA+zq/6gzoT1kkHPh3u
	 /jQeHi147CmqlTmcPoPbcErlQwr7aRJFng9sWUojGwjjdnBIgjdERWF+gQ5ZY0NfZ2c7G
	 171Sh3TBzVGMJNqQz4idg3Mt28ZHDhhvJLiafwlogSM+79YLedYgzcWErzgPkUE9C/c1Z
	 ChfnZRvMUMPyKcQvvTlO1uYlwaxYVRnOZOcGSLtjqsNAXBhxScc5ftFFboi8fqrmjrGVY
	 AjQwrZAQyYakmBatdfga3EcwK1ND0bqx/clwgu6v2Zku4U5NFd3OuYGN44vWa39K7ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="DI/LccLy";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D589606A322
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 13:37:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DI/LccLy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1A3DC1F00931
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 13:37:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796391467;
	bh=R7dDUSi9xXR45++Zd/DHat9E6MiuMOhi4BE+PBEjPxA=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=DI/LccLy2Lhjb/L2Qra/Svq271wc5O8Jk4lLHiSH++bMnbpxNvyKnQX8VdWkSKgE8
	 q9lFhRIjyNr7n04e6M6ozVBUMv97vHZMpZbROyy65w12lsvlLIp2Bh2LwzfYHJXe2o
	 EB7FFtRve86kEfZS19TZrpKDhSY+S0MQ2+yhYSYFOnmjgKO+mHhGyKcfJELwtaVm1l
	 K9jjcS/bxhaHLZocdP0CnAd9a0Ak7IRbOGi7YN9D0sPmU4niO7JxuoAsGjBjTjOQfr
	 JoRO+pSi9ODoABc5qKLBESIz7uwLtjaOZ/SeHfUiOJ4yRgRGX1l2x9xnwQKd7VV8lE
	 y2l9B9nJ8syGw==
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c51a14bd405so130232766b.2
        for <stable@vger.kernel.org>; Fri, 04 Dec 2026 05:37:47 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErF2YQhY2FLlBMHHWsEU7N/PKBIl0qHLibDnkB7ag3DOGIktV9lUDH3kiQYB949vJz4imXcdLs8=@vger.kernel.org
X-Gm-Message-State: APuU4Z/qMf3LaEppQNa+FOFqqV4MFrVSsA5LYahYKl1tLOyLIsg+x+Fo
	1v9JeeKJO2RADDeEqDTfOn/p2nTyWeI3DOp+ddqM84cfID3/eSwtWULK6aaBkZQ73BIS+IrJ36a
	9TGPC1IRf5MaqQgu9nYMLbHYmMU9fDuI=
X-Received: by 2002:a17:907:3f9a:b0:c52:5646:aea2 with SMTP id
 a640c23a62f3a-c5261a3b3d3mr125615566b.7.1796391465802; Fri, 04 Dec 2026
 05:37:45 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204055442.3619912-1-hyc.lee@gmail.com>
In-Reply-To: <20261204055442.3619912-1-hyc.lee@gmail.com>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Fri, 4 Dec 2026 22:37:32 +0900
X-Gmail-Original-Message-ID: <CAKYAXd81d_CKHKL81EkDRroMJFVE4Jqs27gizTsCOVOmkJV4Tw@mail.gmail.com>
X-Gm-Features: Aa3M54q-2UAEWbo_qmWb2_oWv-JNG8JQ74ZjWV5NpdIKIbGEERrEo0NBhPv1UwQ
Message-ID: <CAKYAXd81d_CKHKL81EkDRroMJFVE4Jqs27gizTsCOVOmkJV4Tw@mail.gmail.com>
Subject: Re: [PATCH 1/4] ntfs: validate phrase output before advancing
To: Hyunchul Lee <hyc.lee@gmail.com>
Cc: Baolin Liu <liubaolin@kylinos.cn>, ntfs@lists.linux.dev, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 4, 2026 at 2:55=E2=80=AFPM Hyunchul Lee <hyc.lee@gmail.com> wro=
te:
>
> The LZNT1 phrase-token path advanced *dest_ofs before checking that the
> result fit in the current sub-block. On malformed input,
> ntfs_decompress() therefore returned with the caller's cur_ofs beyond
> the failed sub-block even though no phrase bytes had been copied.
>
> Check the phrase length against the sub-block bound first, copy it, and
> update *dest_ofs only after the copy succeeds, so a failure never leaves
> the destination position past the failed sub-block.
>
> Fixes: 1e9ea7e04472 ("Revert "fs: Remove NTFS classic"")
> Cc: stable@vger.kernel.org
> Signed-off-by: Hyunchul Lee <hyc.lee@gmail.com>
Applied 4 patches to #ksmbd-for-next.
Thanks.
