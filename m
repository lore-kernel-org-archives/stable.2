Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796655668;
	b=hRYvOvaeynGF7xv8Mnpa3ILY9XzqzWj6zkBktH5+rwIen5+ZDPHzS4ScbkiO4kmFzTye
	 t3q5a/8FRSfI/pudj0dXgrl5fRQGj5vQ5c2ylYs7F7g5US5V9WgCzeAobiwl2J8rfWeTf
	 ZlGLZzO6kx86EyrLBmvcu9cKVi77Y9TR4xoTF1V3EIKK291ro1rKc1SNoq0yAcPWnO2wu
	 dcayRbnq08k9KSfR4aWfMjxaoFwDvl4Ckup7RHzMWZsFq/C67mC0RFRyjzTf+h/OWhKQg
	 GrLzsNhaiyoq6IxeITMAAp1ySzTiXREfzIp1MBv+SvJZ4QbLPwvW3o+4JTx05+6F8Eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796655668;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=vSzDMrXSZU0+/xCh9lTwEikFypNT7/exM+a/PdUtv0c=;
	b=32Y2klRVr5bC/6LiaDOvO/orNUBbDXbpcpUgI/bUM59fd36xN4tRdetKH2+0MNJ2ssnc
	 hHOsayxY+AgBvyDS3SKsuCzdizkkD1sfUQ0f9JJMts1nxDEs0hiv5WxDByNIJxmzUzRE4
	 nH1yDTk3uk9iPoZNptC21gF3/hWDkiLhOer2ocjNYm5a9H1qg/BGa04y8+v2iPArLgoNl
	 3HwlEjce+hjF4AMvAr4lCmxi3hxDk7zk49YTdSpriuQFKrb4yZvO+fAKBSopIQqg+ec+U
	 uXu5EE/XyxVNFm68KTr1IU4ObM41hFui+x5/wn0/isml88JAjiTSygMWl7Nj1AR26UQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cg2gYdGS;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2CA2606A68B
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 15:01:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2CA2606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cg2gYdGS
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f04f61282dso20881775ad.1
        for <stable@vger.kernel.org>; Mon, 07 Dec 2026 07:01:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796655667; x=1797260467; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vSzDMrXSZU0+/xCh9lTwEikFypNT7/exM+a/PdUtv0c=;
        b=cg2gYdGSeSwztPz8NxPe67J+B77m0AgMMQ6/uF7GRPi47kYf+3e8GZ/OinPcgwZKLX
         chkTMCxr5pP2TGkTwcDqZAxLJ+vQZxQl2sdJwykDu4ERbSbh12Y7Ans/rddtvu5Xv76e
         zvIOaWNB0ORovzkW0Yi50JNcBR33VrB9wugP3uAH4Au03s4N34j7fhdAzcTj2l8lHnZ8
         RZ9hLM3zEIxE8CYX7Zzs01ZjM2X5nu0cw9VsJcprChfbR6SXk6cpClW5f+rIZC32iwH1
         In0VGX2sQ89cLguJxJIx48R5sWY7L0es93KzakIZktrvoCtzQkBsUWZQ4gmkCzfqHZJV
         y2AA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796655667; x=1797260467;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vSzDMrXSZU0+/xCh9lTwEikFypNT7/exM+a/PdUtv0c=;
        b=a0AhbnJF+ZzDT3nNwQdZ5Ywz55NNWxCRtoNvHefYGnnp2dAa68yQs0R1ZBWbblt8VR
         iHpHGq//hYHXjYahnckilE2hv/lmi7+SzVLUY0yHPWkN7eS58EVOng5MAXTeDnsct6Cp
         OtjRuuvCOPyUsvNQk0RZ6bJu+YP+PJN8VFPd+vlitjtdiXbLIedUEfX1gWKY7BsGACX9
         71ig50Yrr7Q67s9DQEipBnmhZOnQ5cqDdwrhr/JaJN3XPHSxiqv1i3XIGVgPGE6pjnYe
         bH8q7LcBNdCtgGjpK6Ixamxd3bUkw/5Ruu5uFHWk+N4vYEtLcMlax7QHr9K5KpA5Jga8
         4jzg==
X-Forwarded-Encrypted: i=1; AL+hErFG1p9vph9moL0KSbqlbTyqrLC/Qc1fZaePIqQbl93KuVQKC0jnT0hRYlm9ezUdliUtHB3yKrY=@vger.kernel.org
X-Gm-Message-State: AB4q+uG0VFb/T4Zx5AipRKmiV7V+Lcw2eKpdDzVQ2jXWL3xfSl712gVB
	Sopubj/9PJiU5oKVJiZsZibTSFgZsHBsFZs0aRd+j8l6JhFoU3GqvzDC
X-Gm-Gg: AZFdTZczHRKAfGyEO0YlbWI0IKsqvZWT6/yLABoVyv/XZt3dWHkV5cVi/TgocB8+97i
	l7F8xjAlkoruH6WyIaz0IzB7zuXUsArCR9VhYhSf7I/Y9U86wVWIag55M05hqcohJjEdvZw2RlU
	nGfkv8OukdezmYO5U/KcqiYhIFOVpgMgBkLWL+CqRIer33wFUZDmvYDPh5uU4mnlpFlWv8H40+y
	vB5hAi1YvVkKNcTzVt4fkCUXxXdGpb0Vmz8T2O7QLeq0HQ/ehD2qQm/PWFzEQbgo45KU37jKbfs
	yrn9yT6XL+RxrkE2Qt5VlOryQ8gKTADQ5T28FQFU/LcAknMcXnHyGkKOf5xFMWU8/iluB9Elv6o
	+pW2egBLnJf/OqM0tVT+GwZnCWqEVCk7LZJNQ+aw91Ux3V5+D3tnReRPyqAL3HY9uYMzXVYTl0T
	SPcy0jivWM5/DiCqOioq3a5PJ2ystqWu9S0TpLc54/mH935Xkzdy6buTflvJ6+IaQlfuCGVEHU6
	E8d7wkz1T+0wzXw81m7IVBjkN/7fkekQah1SwqK8f3g8nRI8c6NGSJk1V3Rpbb+x5v+ZNheUwoN
	wR0Ku7xkRF9zPR/gugYIFIV5pJwuJSQM9iabDk0YYlRN8E24DStuH6oUKE2lXQesTWlxFO0FaVh
	IsiUOrFyiw7UC4JZGFDmctJkZLjYqo1Oo6QsazA==
X-Received: by 2002:a17:903:19cb:b0:2f1:6bb:55e4 with SMTP id d9443c01a7336-2f1ba1e5ce3mr93735725ad.44.1796655666878;
        Mon, 07 Dec 2026 07:01:06 -0800 (PST)
Received: from [127.0.0.1] ([140.232.64.6])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b7963436sm51591895ad.64.2026.12.07.07.01.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 07:01:06 -0800 (PST)
From: yusuhao <ryusoohow@gmail.com>
To: Sakari Ailus <sakari.ailus@linux.intel.com>
Cc: Bingbu Cao <bingbu.cao@amd.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>, Tomasz Figa <tfiga@chromium.org>,
 Qingwu Zhang <qingwu.zhang@intel.com>, linux-media@vger.kernel.org,
 stable@vger.kernel.org, yusuhao <2025461029@korea.edu>
Subject: Re: [PATCH] media: ov2740: release OTP buffer after NVMEM removal
Date: Mon, 07 Dec 2026 15:01:05 +0000
Message-ID: <179665566584.123156.61636398182335343@gmail.com>
In-Reply-To: <axauMmPpvliIKysF@kekkonen.localdomain>
References: <179646974929.118577.2587417512317364517@gmail.com>
 <axauMmPpvliIKysF@kekkonen.localdomain>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Sakari,

On Mon, Dec 07, 2026 at 15:01:38 +0200, Sakari Ailus wrote:
> You'll also need to review the output before posting a patch.

Thanks. I reviewed the change before sending; it is build-tested only
(W=1, checkpatch --strict), not tested on hardware.

> Is that how your name is spelled?

Yes, yusuhao is my name.

I'll send v2 with the changelog corrected.

Thanks,
yusuhao
