Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796210567;
	b=Mj0uxplAtD9QKwQu0JLLzV6FXq+cnGtmCMhwgEZ+MeRRzgjOCOo8SFSt14SpFVTFlX+a
	 2gHlqb6OY4ngYuVPrceo6SQouG1BR3/6MZVkzBAklubghh8WJkGjFz+F9g9UQOXSY2D48
	 fFxfr2Os/wfr4Iib3OGnh2cA5GlvYgVJ6qaeExPYLiRukcHjjQxlvA3JIi2K+gsAyEYNj
	 +7RP2jR4ChgvCcAZoPAB6Zppm+SXeeoetRpWhyRzFg86Mtkg0wCxZZNzqJ/+R+kNpkjdo
	 eNI/0odGmCyA9XZD8vuiCkO9R1AFsohPy0kNttMlQPQ/CC6UAJE6spi0MemRaNmMkSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796210567;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=Qp/7AOfsJAUxF9HPk2ibpc3bG8RBjJXXTPHx4m5kNyA=;
	b=jK06Fn9f5b0BJ3dYlY2eK8GztS70OMJExK6zlJCZ1SE3lpsaOhNovjE2W9oYzBMMso+a
	 +llpxZdV1sXTskALLvbUuD9gz7dg9HJ0FNCDD6eY0zepRyALOUHyspbnC9N7P2hzgCYDT
	 ocDVV+U2Mvifv3oscBGm/zCtaLRZkEzEm0jRpzc7f5cPaRK+yugKoiTtEhgswmaYUc4qE
	 jlUS18u1elVhFkzzNV2UFzMHzuSel/a8zpjFxAf+w0GWAc4RSmhePf2RPiWKgoDgtSamk
	 b2yV6rFr658Rx4yoVsrRwV08GBTMc7yy8vS01cR4pNAFF9bilbEbiSy3eKGUiAyDKhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="v+YoMT/5";
	arc=none smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD9FD606A31A
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 11:22:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD9FD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v+YoMT/5
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6b894a5ce3dso9141598a12.2
        for <stable@vger.kernel.org>; Wed, 02 Dec 2026 03:22:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796210565; x=1796815365; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Qp/7AOfsJAUxF9HPk2ibpc3bG8RBjJXXTPHx4m5kNyA=;
        b=v+YoMT/58727bahYaMN5IFYtyidslIhFrLpvfOCsxP3cJifqSdlnqiQ+HGraMrq0/k
         2AbBXMi5xaFIuI2l4jXHkTn6BfDvkSP6JDzIfPywFlX/tOYn3MPjIoBAxnUIt+BzSxKw
         SP22Ko34fJP2o6Ghfzu0B/ghX6/caj0aA32uP/k0MaEMlYQmeBWiECI5/FFBBeYyIprx
         g3JryNBsvSO0a6FKi6kd4RAomE6DR/U64uOYpvwiePc2GeNuJciHzyUhOo7usEkD5MKY
         nlj1DqV5PD/GJczBh85B5HVm3o/sJYV36D9NySrTiUl8d0oMPhcTNYluMvpeik+WnCd+
         a+KA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796210565; x=1796815365;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Qp/7AOfsJAUxF9HPk2ibpc3bG8RBjJXXTPHx4m5kNyA=;
        b=YYANRWnGRt3aGAmn2KTLPOlwNEsExbNuAB1bVIVNxpgwi4KAl4s1FLmO+ZR5ksMecR
         2N0Dh+b+/tK2P2mjvrR6dHxcKdxyPfX8MElSM9E/zOK32kPxzYfefT5hsRUArn3U4wpS
         mqcfLB4jQ7vTtv+1/SFPpawbJ638qf7ukvLh5CtWhFdCHwPRg7NiYqjw8K556Trf50S+
         TRvJ7cQMPOVwb+3cMaNnfw29R1rbwQqHHmu2FvhumXFX8e17obSXTBf/Mt6+cPD63COh
         sFcg0Gv/LVAKUnWi84CyYNXLNsgx9uDb+0WANkall2/aErLbJeJ8s6zmzufvhlKjPiPX
         OuPA==
X-Forwarded-Encrypted: i=1; AL+hErExDlK/CLWpit2QaxqM4OGJIGoEmp4B1gF0bQ/p4UxRImGVF76PkDUrbk5ZWfWDl9rH7fqV460=@vger.kernel.org
X-Gm-Message-State: APuU4Z+pAPyLRGtYvL2SzWp3dL1bKBCEditkT15PJ/2ErVBBeVDPN5Ei
	TiOGidVPwjOwGz6QwwmnYru0XJGz64d/cddl5sVso/7ov68UMd7p1TfG
X-Gm-Gg: AZFdTZfpgRWk0oKt/86KK5EK9skWlG1L+YBKc+PJUTPDgqYhmoEPQAb9Q5cjrJA9ljr
	sAIzbE9el+A7qo6rQ1ynjvXFabzn1XxH82X4r0n8XOJpkyRLudtPheZtrK2UV/KbEBppUs+G0Ow
	UbAHGFgTJEiMgguHcR6OD37Plbi3MSTng1pI8lKIITrasZC8EWYTejSRyjgXZYNrVbL2JktuVoU
	rsZS1JPFPccfWtWHVk65w96WqPu4sxGzBfY7Cmh7i0zwjcow7ZK9oNmM6p9ETT+MqBdoIj/23Wq
	ukHv+KAhld+FkQ8rmr4yO53P3hX+FFWMKqVOMcOxCGbT52E8cyCLDtLbuxvxkhRlonpR/Sml+Tm
	eyPMBcy2BgeFDchfZ35nH6PhOjanCJC5p9smxE51gBvAIFZg5/+3lwGDDKpRs1dpJQ6r6mYfxgP
	nmibKZ1WCSxAR+tJzIh17l9RYqOEo03RCkehSg8pmHUABPeQh1UF5yS11tKH1V53MGcf676m3WA
	hrPWmskoDZ2xuM77/Vok3HwUTdJYSHngge69ha4hYBsZoL2A6YvU32BACgHo/alKtqMRs8VcPHz
	3dxu4B7KVMWRm2A56/CqRZdezri+FCarFq09/X9u3vc5LNhl
X-Received: by 2002:a05:6402:1d4d:b0:6ba:860b:b544 with SMTP id 4fb4d7f45d1cf-6ba860bb7fbmr25312435a12.15.1796210564992;
        Wed, 02 Dec 2026 03:22:44 -0800 (PST)
Received: from localhost ([188.146.172.182])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba370faeeasm16900091a12.22.2026.12.02.03.22.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 03:22:44 -0800 (PST)
Date: Wed, 2 Dec 2026 12:22:43 +0100
From: Bart Chronowski <immersa.bartosz.chronowski@gmail.com>
To: linux-media@vger.kernel.org, mchehab@kernel.org, mkrufky@linuxtv.org
Cc: linux-kernel@vger.kernel.org, syzkaller-bugs@googlegroups.com, 
	stable@vger.kernel.org
Subject: Re: [PATCH v3] media: mxl111sf: initialize state->d and fe_lock in
 probe
Message-ID: <jufxprtxlzwt32ve4px4w62f2pxezn62cehnrdrfzzq7yiad3s@4wyzko6bbglm>
References: <xbzvgut6eavjeo3q5cpysxdirlvgatcr7qjkyadz4eolcchfeo@rjhvhba7lvdh>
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
In-Reply-To: <xbzvgut6eavjeo3q5cpysxdirlvgatcr7qjkyadz4eolcchfeo@rjhvhba7lvdh>

Hi Mauro, Michael,

Could you please review this v3 for the media tree?

Syzbot is still reporting the mxl111sf probe-ordering crash on mainline.
A report from 28 November is at 7cd8495c0f16 [1].

In testing on 30 October at c03c1a14507d, the compat C reproducer
crashed 4/4 unpatched VMs. With the patch, it caused no target crash in
4 VMs over 240 seconds. Syzbot also reported no crash for the same code
on 11 November [2]. The code diff in v3 is unchanged. These patched
results are on that older base; I do not have a matched patched run for
the 28 November kernel.

[1] https://syzkaller.appspot.com/x/report.txt?x=175012bd580000
[2] https://syzkaller.appspot.com/x/bisect.txt?x=162d05a1580000

Kind Regards,
BART CHRONOWSKI
