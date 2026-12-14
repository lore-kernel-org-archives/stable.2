Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797238848;
	b=j0jIPPTbVBiAwzk7DG23Q04H33pVXhUpNWNZbh0aikz6GuKUz8TLbmH6qTBUETP2Tt1w
	 tI/tuYOifN7SqpKsjoGDQ5TSSLcfHzTwhjgL9Rk8a9cDdqHz36OHdPJvMoxxvt5sy9Ycw
	 SaspJzlDjeBKjqwsyCizoX6AsQSFlgdm9OUNRl1VO8l6d45PQpRFxyec+XmR5/9tUOY72
	 OHMo9P6Xj4DFQbh+Y3Yfg3+kMd8S27hijS0sgC57S1hCRvIJPNjNPR9JhCBsg30glaJLn
	 yGkmfzv95OXKNU9RsJwfxEIi1LLto9SLrCWMm8AGnodd//6iqRrcktLzBs1IybmqILA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797238848;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=7e34nmnMXI0bM5HOelehneJmJESr+KV/aLvT2r1Ta04=;
	b=ndTA4q2UqNMy9CTZ3a7PB8m73zAR5pEr1DdT41r71jtc1pDXwQOI73nWJp3oNkl4Tmea
	 n7ygGLIeRlt0cBCxPL4+/g0vSDtMrVrl61km9BjQwXfDmIx9gIdb2CgApDWr0/ul9V5yB
	 gdiKOUFux2hvybgfrv0XDyV/TCynSAkimMcNbT2gduiUAcBRG8kRWBUIIz0Z+U2PiyMai
	 VLaiQc5jn6iGn7dBlrJIuPs8vD8YB/1IsYUAWFkJuGAZTpG+w7Et+drE3QHE0tHPn/ff4
	 UKOKay3Sp4YmQ4wNjK9OZnWjtwKSJuhXM7P2oI383zkGolisn6q0fcBO4Qc6dkf4tMQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K3ONsJIv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.181
Received: from mail-qk1-f181.google.com (mail-qk1-f181.google.com [209.85.222.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48787606A329
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 09:00:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48787606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K3ONsJIv
Received: by mail-qk1-f181.google.com with SMTP id af79cd13be357-949dcf80821so314284685a.0
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 01:00:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797238847; cv=none;
        d=google.com; s=arc-20260327;
        b=JvB0gA8sZ81tU7LH+Ljzan4hQKiL/NiUfgTeNbzDEo06cUZ1Wi3yuxXVDcTfnafL2s
         X1s0zQzGxsQY6opyGGScXaTlCSSKSvKWmgXtUBQaq7ZJWjWhDNkvTnhYngVw3C/VAShJ
         hUJkbd4QflPo5Zua0yyCCX6t6U1NR+ORKeo/YmwjXIV+D/9GJYSO2ilarrjeQq8DOLtk
         StynY6vpernWzkYnT1bjTNISrL6d84zEay6iG1Q0HPq+jp/fQ4m+/jgWSPFTofnvnb5H
         ONryyH2YC8A5b6QYlBEm2cw+zkEf6K0K5i4QPFPrXR4mFkKBvQTu4mkNrb2b+M6w4oCc
         SVow==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=7e34nmnMXI0bM5HOelehneJmJESr+KV/aLvT2r1Ta04=;
        fh=5jyjeKjQaCappCHl9xtvmnn2HOjBKPDHTZfVaTaw45w=;
        b=CFWZIjW0z9HZV0+wkuy8OO9BQG2uXjLWvAlFyU961HbCaunJ+lIJiIFeAUAJCujNfS
         cUbs9sgKU7zZPS4L51cFhfZPvFN1L+ObKNGu93zkB5bAF0vDsSrrBRq1oYN1/0YyFyOe
         uSVXjTE3gsMzj7JR/Ua88xSXESafuFIGydcbsUfJEgyBqnU8eJkF7dzgQoaGcX3qNoKc
         aPSTMdBhxyoIVhM2ZeNLTWGH4InJfhe/F9iQb0qeUUZ47nlcwaSLbit3JM/d6DRF0dtf
         5WMddA8pJV90Zd9bd1Wae06zCutXbZkFRqnkCmHyXk8U3nYhEgriiDfnOpfx4WbsdizD
         B9vg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797238847; x=1797843647; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7e34nmnMXI0bM5HOelehneJmJESr+KV/aLvT2r1Ta04=;
        b=K3ONsJIvGj+nsMtiLThg0fdcKFi76uTR5rtfVY60E1mo4xuZMYW6EWurUVRpIuB0BR
         vS2Bg9Fj3SLATcf5py44r0uAqexSyKg7wH7EhiEjGI4cB1ShHNhlEjkVS5qkkZFPbS9K
         iaO8w08kGcp1BDFRUx9W080T0YSST5NGeX4wbxxqV1yEovBsU4toCVjOfmb+pYaBGkvt
         7eMrYuOYq2nsLfPAp+qOsK5Hpiq8Fysb04jNLF7317ZSytmo6/J0gWHigVCuiecUYLI8
         6evkb2hijsmM1roMf6dwIW0qG1TBA9InhovCuzd/kBeTMJIIUeRAMJEdA2aAfJtpt3Dp
         I7Pg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797238847; x=1797843647;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7e34nmnMXI0bM5HOelehneJmJESr+KV/aLvT2r1Ta04=;
        b=Se5jSVSsHICXJcUjsOYfwUcD+Cl5p4TtGeEDlTiDeSfvbiRW0V6pbCwFVjgwDD0lPx
         G0QZRNKiQuDaOG5OtWiry1SVStOAeeB/PJxwGAtVHS9x0PpdjGKd6LYB9T0TcorUVGRe
         uUOH5XPl6uDgYjPgnfGMAaFwaL7LYvX7hxLCENcCPs8bRc+VtKoygbuaZTmC5ogiViyF
         7cB0jwg39/23mg73YVbVtgnbZMhqFyAaBm5bAI17Kr5lTbEth5aJOFJgrxhRaUJ9dNsV
         TvnedBDhNtFV2J0hrpeB51z2aRjmBsrXxR3JZvGR/XvA7i5/i6HK+J6lV1crpfCw9r4Y
         U+kA==
X-Forwarded-Encrypted: i=1; AL+hErGEpwCfElI+rOhbaHd1RR63DfP45+58Ex8ybhyFzcV/Zh2Vp4/j921yWQyys6BSHs1Z7i16BNI=@vger.kernel.org
X-Gm-Message-State: APuU4Z8ORIVOxolFZn8ToF2m9sJuuf+z07HMOCrHUydXpKxxKDYPQR5/
	KdJuYuvb/I0l7q3XQD99dHbMEVuN9rozeUFmRKou7RACoAjJSxap+ok+SOKf0tGMjn8g/MnkCVx
	dApZSrga/S9qk29EoK2fSGX3sSlnp1Pc=
X-Gm-Gg: AZFdTZcQZ+emY6R2SrJ8Peh+5vjRo7MvIcEF7IfWIPycPe2fuDFUnvyMMQJV2BzuAln
	9BpVtKKdQ++ekfeqrwEUSz0YiPu2HZZfxpRugtJADGU0FijB72dkf2Oa0f+M7A9n2p3r+f8fHGQ
	7GhfulNlNbarT+dmDtlHZqZd/W4/IvgCdtiPe6AA8EBL4d6An5alW+YtIQeMpfFgocndZwrsO2s
	7ojHGblIDBh4yrmsPaf4ssHdUg48BZ5r31xX0NOhHS5leQ8gbPROcwWMjDY2IjH4s8rlR7l8xJW
	pieAh7cqZQdfJUDSJ2FBY2ct/spx5piTx4VOicIoU2dvTXdqfX0/KLyUORY4IbxK56kKDEY8sd3
	RhFCS2dhoM2e3WU5inOHAkD5YIHG7LXCUzKsjMk+nIlouLtdZ4GswP0q77y4qKrPNd4G06q4Zek
	gERKxwQ5ZPdsmY0z2/ClTi4AduJIfdMLuo3AhS5HXuUYSP2ZjtQhgiixw=
X-Received: by 2002:a05:620a:480e:b0:947:7857:bb7c with SMTP id
 af79cd13be357-94b003a7f4dmr1148324385a.33.1797238847003; Mon, 14 Dec 2026
 01:00:47 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214082318.3538175-1-guozh23@xiaopeng.com>
In-Reply-To: <20261214082318.3538175-1-guozh23@xiaopeng.com>
From: Max Filippov <jcmvbkbc@gmail.com>
Date: Mon, 14 Dec 2026 01:00:33 -0800
X-Gm-Features: Aa3M54ri04pWxaW6b2zjwYO-Rw8y36r4sFCLXygSI9zuDSim--c_h3H6bZYd83I
Message-ID: <CAMo8BfKm6vcOJgPwqG=GGiAH9rTAHWODEZDWFKEqodYwh_Awdw@mail.gmail.com>
Subject: Re: [PATCH] clk: cdce706: reject a divider rate that has no usable parent
To: Guo Zihao <guozh23@xiaopeng.com>
Cc: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
	Jerome Brunet <jbrunet+clk@baylibre.com>, Michael Turquette <mturquette@linaro.org>, 
	linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 12:23=E2=80=AFAM Guo Zihao <guozh23@xiaopeng.com> w=
rote:
>
> cdce706_divider_determine_rate() searches the dividers that bring the PLL
> frequency into its supported range:
>
>         unsigned long best_diff =3D rate;
>         unsigned long best_div =3D 0;
>         ...
>         for (div =3D CDCE706_PLL_FREQ_MIN / rate; best_diff &&
>              div <=3D CDCE706_PLL_FREQ_MAX / rate; ++div) {
>                 ...
>                 if (diff < best_diff) {
>                         best_diff =3D diff;
>                         best_div =3D div;
>                 }
>         }
>
>         div =3D best_div;
>         hwd->div =3D div;
>         ...
>         req->rate =3D req->best_parent_rate / div;
>
> best_div is only written when the loop finds a candidate.  A rate above
> CDCE706_PLL_FREQ_MAX makes both bounds of the loop zero, so the loop make=
s
> no usable iteration, best_div stays zero, and the rate request divides by
> zero at the end.
>
> Return an error when no divider was found.
>
> A userspace copy of the function, asked for 400 MHz, is reported by UBSan=
:
>
>   runtime error: division by zero
>
> A request for 1 MHz picks divider 100 and is unaffected.
>
> Fixes: 0c7665c35602 ("clk: TI CDCE706 clock synthesizer driver")
> Cc: stable@vger.kernel.org
> Reviewed-by: Guanglei Zhu <zhugl3@xiaopeng.com>
> Signed-off-by: Guo Zihao <guozh23@xiaopeng.com>
> ---
>  drivers/clk/clk-cdce706.c | 2 ++
>  1 file changed, 2 insertions(+)

Reviewed-by: Max Filippov <jcmvbkbc@gmail.com>

--=20
Thanks.
-- Max
