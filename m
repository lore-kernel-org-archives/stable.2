Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798571433;
	b=Z0fNB0KuUKeJPDWhsZQy8CEf+P9+Jgu+pegb3urg4alDpgpWmWDJE38ZsGmQ09MtCCAE
	 T/RFfkvVtEzjYDpTggSKJdtV56sr76EffLAevGAjj2zzr6MYaf77DuOF6VXJX9qaJaQTj
	 7bA/GL1dinjr9Ofgxbwe/QuLFqnUW+ShZSRkZQu8Xt5YkKJQAqba8/Hz3S9oJ2MdB5XZj
	 umLcEXCo+TPKj+bGxpDZexH8520GJ6gLp8yXXhJPFTauItRSEXrQs5TZit+QNR1Hu1oim
	 2+ffxGqHtz9jzRjyp0fG675nESX+akxwqx9dbkEVT5RQUxZaCOeituYU4rr2AxzQOOw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798571433;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=pLHKdmknMWdSUDHuKI5EmkbDtpKWOmfHkJeiwFFM//A=;
	b=NnRwNxiqbleRHyFMM6kZ+SXYEYCGj47E2C0XAil5Rz4+9gxQ+9DmJotS/1KTvIoffiBE
	 y5i98qGnj5vPbAOREa0VYC8qb33zhcs2OCYPjqCr1v5nTHOA/D5n47OBg7CuKJbJrkBOf
	 2/9tKc+fJrIO1qpOUpEMzgwLSeH96U3xvyEeZ7OZA4ki9bBCQ18A7v79tF7X3xDwWTisc
	 zuVU83XvfEGfQIg20ZAIy3pdVrJFWAD57fcXp14qZ0JXFRjDi6zH/Yw+5akzYV/wE1sOZ
	 VpJvpZBfVrqvTQgFgbdGWWclcTx0JHsYSgZhpLRtTN2sgNnsy6QgaSf58ZZlyO37y7w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AQVg2D7q;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2CAB606A31F
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 19:10:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2CAB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AQVg2D7q
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6d3b66201ceso5815181a12.1
        for <stable@vger.kernel.org>; Tue, 29 Dec 2026 11:10:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798571431; cv=none;
        d=google.com; s=arc-20260327;
        b=foM7pNby64nrtor4vqNpTvPBWIayQp0OG42Bytjd0SRdJL6QkTqV80z/MKCfUZ17xu
         JhA96+xG3LClgZDR0hgv90xzq75gVpdMLURoNhbsAxynU4zHGTJ+2AXhtY4sZclbruwT
         QoPMcYWeTaPF2Yqwk4nO5vgHkYJs0/QAwBfZAPBCQy3RdqPzcgicf7KgumrGACoxmdkk
         1DzlNaDzKJqQBn4sObiWYHSBNXWUcJvwVtfk9leHlVWulZGoLfxI5PVucGzpOnI2Rccq
         1in4Fq/HOdV7+vDyRv787wu9X2sayHUl8EMMDOYt6nsq2bZASn+m7t+CkiniygNZKybJ
         eDlQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=pLHKdmknMWdSUDHuKI5EmkbDtpKWOmfHkJeiwFFM//A=;
        fh=0ZpWKGPKzH88Ptib78r7wDAq8SYCvwJ7xByQbGPI2uw=;
        b=KTU9lDk+f1zfC0ZDMbT5AozA1mkBMU64VSQtAOZJ086nFo98goZOlUU4DQ18MTF6H1
         JdbaJSEp5/6lu9O9pABlMH8nMdzJ1K0AqytHQ4XzOFQthrR1jYNUYCtb6OtPAZE9yPaD
         c/PCrJ/BgaD5C1XJ0CixA+1DJ+kmfjd6O6AeKWmmUISfXX+qFwV78ekk4RCEfuvw96vf
         mxey1Gvtrg/Msl5WDiHTC/ysYcphdyOjrJGHt5EM9VaCppaZJ5zX63y4imZ1gxoMzxtC
         zzHOFOQeOWD0zavgdqOGK57SQat+lKZG1tnCj53X8CZc0xfzWklrYX7E+5gViOJoqhkn
         XI8Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798571431; x=1799176231; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pLHKdmknMWdSUDHuKI5EmkbDtpKWOmfHkJeiwFFM//A=;
        b=AQVg2D7qm6h9vKgXT1IC7Zs80U6S2GCSKZcPn7Q+2WHO3w61ulDorKqcbfvt7oT918
         QDjzAZgIkEYBgIuLAw7tOCisRjQwXBu6KoPqyNrLP6cLod5gOPnMAecSqDCff9EytMna
         j6DPVR3XIL8w7KT9yo/gI5TA3/7V24oNJ3xD+N1c/MQmAoWq2hMdAtzvG/GdzgKgB6n/
         Zip64wmvO4zWtYz3r/cJCbHXlgVdJrfrPXysbYUAEsVXAJs1RiYH27oBpuYOYjG2vn47
         l8lkIYaDqkHrN4eVyKa2ANsjQ7XkSPTtfrTHDgOn+c2XGzBUKlu+oLmm/CX3+BvBJcz7
         0NFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798571431; x=1799176231;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pLHKdmknMWdSUDHuKI5EmkbDtpKWOmfHkJeiwFFM//A=;
        b=xQ4LKCWtkAiiYtG8hTVTk5MzuB66Tocsv83aAAAFvcxfh3fLZqqqyCiLrPFu7ghO4x
         pMMxDA8C79J8u64TlebQYmG87E0IPhB93Y3wdSoGNaPWwnr/AYMXvdNajX0N1IB6Mi3O
         ZhiIdLJqqj0OSalPCSENYii9+Z5Uqf2HyFRCQityA06qYCag2nxyHvJu4bY4KH0I4YMb
         B408oNj/v0Uop5SaUj9nQr6oqGH+/J0nk+YJ17O3mPghZvvneiMBh3O5j37fRnVkOjLR
         udMCfiJtw0GWef4L94Ckqd8SkJWxJ4q4zOSvR+r/PiXU7/luXgO2JCbpoB/YhtRx+gdn
         6hzA==
X-Forwarded-Encrypted: i=1; AL+hErFnoVMPqZALIXCWJPR4l0R/Na411kKFyKnqzySF8KjbeEHEkKtMCHEibkKt7sp3On57qixCAuM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHB5l9GcCjJ/VvpsOnWfkU1sVyxAs/R2ku81rLDVtRU8BTv6UOw
	VzaYelB5PBP30TDPP2RnpA5CTxduXNxxxqvdKSeybTXgCrNKDUyosmtNxokSMfGDN5ZemNnCvCX
	9JfpNs8QML7756iptDCBMCv0QCiAWqn8=
X-Gm-Gg: AZFdTZeSPNSRdd6pP+eK24Z0C1HpCGgAzG2nbT7tUMFpNbcA6hbPGfuHD3MWQVOGn4E
	Nf7goO8YWbFLS33MGh9t61rIHaP/yLKE81d1deJBsUWcQk/QA/c9IId3+6qL/aXrZCjrOIoXHMK
	hx9ZXr0E9cEq+QJHYtmX6BPIUNTh90N3r40a1PEy9nxueRY0PyCdUChy+yS5OF2cOxPIbimjL1M
	TXgUJlMnfqqDh3UIWyreakyrqApoJDyU9PhAfYaHcheUTJJkdnh9lrJfUULnVv+ZPhqu2of2nEc
	bbMPuUPx6/JYs76aeoJ687dgLwvGWg5x3sYNujKuntpFMQCJNKswuHhNQWkXC46KhF40tKzZYl4
	ngmDOCbMz7p2FclAjn8Ir/w30eD3RKcJvJuY4BOH07sbcl4XYd4C797Sd4OuPK35O60t7xXJylU
	XPZYy17aJiKaDojA==
X-Received: by 2002:a05:6402:1e90:b0:6bc:5423:2976 with SMTP id
 4fb4d7f45d1cf-6d2fcc616c2mr11380792a12.2.1798571430931; Tue, 29 Dec 2026
 11:10:30 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAKy8djRxp33J0PgR3yBhefF93Ma1Yv6riNC+1Q3ab9gOsgR+Vg@mail.gmail.com>
 <azJrwjyrIkxkaK5I@gmail.com>
In-Reply-To: <azJrwjyrIkxkaK5I@gmail.com>
From: Vincenzo Palazzo <vincenzopalazzodev@gmail.com>
Date: Tue, 29 Dec 2026 20:10:19 +0100
X-Gm-Features: Aa3M54oR5SJK0qfUdf9kSfGO8csrvrbPZqz_J8X63T0GZ4g_4WTAbKxAeh0i1go
Message-ID: <CAKy8djQSiYUQHZBS+NLn8M-Z8WpR9pH9TMKsDE9a1ZGRFZQsaQ@mail.gmail.com>
Subject: Re: [PATCH] wifi: mt76: mt7925: fix NULL dereference in CSA worker
To: Gris Ge <cnfourt@gmail.com>
Cc: nbd@nbd.name, lorenzo@kernel.org, ryder.lee@mediatek.com, 
	matthias.bgg@gmail.com, angelogioacchino.delregno@collabora.com, 
	stable@vger.kernel.org, shayne.chen@mediatek.com, sean.wang@mediatek.com, 
	mingyen.hsieh@mediatek.com, lucid_duck@justthetip.ca, 
	yu-ching.liu@mediatek.com, leon.yen@mediatek.com, 
	linux-wireless@vger.kernel.org, 
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>, linux-arm-kernel@lists.infradead.org, 
	linux-mediatek@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Gris,

Thanks so much for the feedback!

I checked the Ubuntu nvidia kernel again. The patch does not look
landed yet. Noble is still on linux-nvidia-7.0, latest in updates is
7.0.0-1028.29~24.04.1, and the changelog does not mention
e238cb144718. There is no linux-nvidia-7.1 package, so the stable
backport to 7.1+ will not reach this Spark by itself.

Cheers!

Vincent

On Mon, Dec 28, 2026 at 3:01=E2=80=AFPM Gris Ge <cnfourt@gmail.com> wrote:
>
> On Mon, Dec 28, 2026 at 02:22:50PM +0100, Vincenzo Palazzo wrote:
> >
> > Adding one more data point, this time on aarch64.
> >   CPU: 9 Comm: kworker/u80:6 Tainted: G O 7.0.0-1025-nvidia #26~24.04.1=
-Ubuntu
> >   Hardware name: NVIDIA NVIDIA_DGX_Spark/P4242, BIOS 5.36_0ACUM027 06/1=
2/2026
> >   Workqueue: phy0 mt7925_csa_work [mt7925_common]
> >
> > Vincent
>
> Hi Vincent,
>
> The bug does not impact 7.0 vanilla kernel(the `mt7925_csa_work()` only
> introduced by 7900da40e315 in 7.1), it seems your linux-nvidia-7.0 has
> backported wifi patches from 7.1+.
>
> Anyway, nbd has my patch merged into his/her branch:
> https://github.com/nbd168/wireless/commit/e238cb144718f05f637162aa81b2e83=
d78ae5e8f
>
> So I would assume it is on its track to upstream. And the linux-stable ro=
bot
> will backport to 7.1+ as stated in commit message.
>
> --
> Gris Ge
