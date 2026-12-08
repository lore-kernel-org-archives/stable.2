Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796731208;
	b=IfUyRzKpBORU25YctDQeJJoGGm/Hjl4YkAl0xf/tJ/+8GRos9MFBUQcuqYoiLPsb3IAl
	 pQcrFTX5xRjhw3pSUYTBtkgU8yfDdPD/QpND/u+Eow37ESLxoNwN1zTQ9xEUPQc3nqLTV
	 zrHavqV/wipernae3x5tFv6PPFoINv6R7aaNeclFYYHkxwOkSM8JRAgcuMwNqCH/pmS1U
	 lC8fj4Gssme7/MtmHaC/sA/hrSpmY2/xZdo4fDZssaMJcCx8ya4HKhqfSRj4NrWalFpsK
	 Xl1CWYPeUl5mSrPLQBLd/18N4pIav9Xo5W+ry1OvvznfnTl/FUJB1G/kNfVUEf/NcbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796731208;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=HXWVG0fjIRsZ9L0+SQnpARs3mo7GXrgbJPH4jUX605A=;
	b=tvsy2kLnUBigetzla43dlMP9XoHU/QoHDK5JgFSLogMeqcNA/RzfC3bkX4UOUu2brO4u
	 oskvbzX4NhocrEiZtesgOHzplYKZ3DB9mq9xpT93nlNaMQV24vrs6tPnpsBqK09Q8HBiS
	 vGlx7Yln5h6+uDih7X7V0I8UjSElx1OkZZWf1fqYMLS8rb4s9z0CvAZnYn/Nbgz1SZnNN
	 +xxW6c/CdIV2zHz0DIDKjv/hZ4290tJTtonE7UtYzwjQDKcvlHguEOcFiCiP3BAuQiEml
	 n50s6mTQ3j85wO7Hzm2BdkngEs+VP4iBA+flWvXTYOg9LLpiXLJiptexWos4DYnMm4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vduzCNmg;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC231606A335
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 12:00:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC231606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vduzCNmg
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b5489c6b26so2515101a91.2
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 04:00:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796731207; x=1797336007; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HXWVG0fjIRsZ9L0+SQnpARs3mo7GXrgbJPH4jUX605A=;
        b=vduzCNmgB4QTtyaBV+igkjtI7Gt+Dh5HI1TL0Pf+kOcZaZJ0z/EikJsjVHbSmfO06+
         C8X0ssxohr4VXhzKx3fxw8UTvQ4MzgDPxwK0xz0sHSuU65/yOmQP38BwQxL1ur5KB+Ra
         Q9rb8pmD6tzcfbbaXFC4l7v78dLLN8KExC4rGyw035Q+7FW/V31CIDSNARXZa+O6T1M5
         R57o3c2VUbeB4p+DO0Ke4qPs7ET59pkDjqRuaFX+uW9TORN/Rqvcqr4dcHzK9YBUlVVi
         wqlA+m2PK3arBx7vkDlX0eKx5qBFLjkvZItCtSw5Q4WvcXaJc/LteIzWzLMpI0+CYYvB
         cXQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796731207; x=1797336007;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HXWVG0fjIRsZ9L0+SQnpARs3mo7GXrgbJPH4jUX605A=;
        b=K8K9w8VqDQuN+Aab3vjd32aYle87a5gXGraHiN7AWRGOaPHZXzuhVI2km3GceyH6aq
         +wX7elc5Hr+1vyb4MpgM7VKZAOTLvhwkyozN2kfJW1qjKptLdmvLKSAaZigWNEOQ8koD
         X1na8I1xCrzxurnhbxoFEdHlrszM5qvIrIsOK8Edt+RQBriRLgBdcC69KecQJaTyDH1r
         B2ZWGXpKAkw13bYnoDdRj+AlBtX3uZCZUBndLhbtl35Dm+0CBSSO/x8RoYmdtop0p5gh
         Q/8mADQuWZuF5/XTysJ0CeXWYce8sljU0SIF78NM156NsAERWkvuquNh4fuFqDYkMgRx
         hq1Q==
X-Forwarded-Encrypted: i=1; AL+hErHBPsMYKUNliYxgeLFtRYgi4HybIEo47FrfWUW4l/TT8TSKocajXW0cEl58mVC9lbazpuk6IZw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFhxsnCnIyW7MnqLdtLIGdpqXomjaj/2+pUM8zj+KDTuZC6Wxt6
	09yCCydYdhZMTsj6YLClzoBXZm9L9ANSaVmddkbJKYpu+V1D1OLGu1op
X-Gm-Gg: AZFdTZfYy8fFjcdGRaPGMWE3eDTem8hoXe4Ec2vMspgPMmzgWktmd4oYLZYWtO6Mln+
	GPDRxbsz6vSXVIil0VdE7fjrpkkOwGbW9bCzI5pAQzAbA024+x6Rs8uJCQStZWy5Rsyn2QrDV5d
	8nZHq65XIRNdm8UYMKLociNDsCZR6+0xUpk7I6hwBOejZi8ZPGGLLk/PaRg+sbgNdm0IHxv+Ci5
	A2+zXUW5OSI1bn3ONmWM0D8Q/rwX7NjReGSLr3uVPd955QuUnqUFAGWBtmOj9xKRdkXFWP25mRR
	zSA+ByLOnezGs1YTlsk0+0XMI0X3MgSNC/mEp5jILKSXug7MN/3/IzlyglfGgqa8Cy370NrpP7N
	If86R25XOQvTPv9F1vugeW+x14hrJS37RfwnQ5KuwAcUF90kDbJGuO396MP7naY+T0SuHJez2fN
	ak7iTgl3/PtxylTWPLKC0sYisMUUmTqgA3uymRSe/5dp9alMIPA6R9uCBIimOtvwUv13JI0qeB+
	n823zANj8RpoyURr4skt14nX7bYUGvHcQl8l2ayB2PaE2G6L6Na6uis/aV2w27KwjVuyhYX8clr
	UCG1yJvH4inQakcOzmBR0QaL7u0jqk69hBVZfBT6IHrOjgkVJiI18/XX6CVCsCCdzauwUlMkexe
	y/16JJtHQubJvuxUjYQguiohWBSb3
X-Received: by 2002:a17:90b:3d90:b0:3b4:1926:9e9c with SMTP id 98e67ed59e1d1-3b5e06370damr11651885a91.30.1796731207166;
        Tue, 08 Dec 2026 04:00:07 -0800 (PST)
Received: from reply.eml (n11212090147.netvigator.com. [112.120.90.147])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bd8c8fasm4312088a91.5.2026.12.08.04.00.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 04:00:06 -0800 (PST)
From: Yuqi Xu <xuyuqiabc@gmail.com>
To: Simon Horman <horms@kernel.org>
Cc: netdev@vger.kernel.org, oe-linux-nfc@lists.linux.dev,
 David Heidelberg <david@ixit.cz>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@google.com>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, stable@vger.kernel.org,
 Vega <vega@nebusec.ai>, Ren Wei <weir@nebusec.ai>, xuyq21@lenovo.com,
 Mark Greer <mgreer@animalcreek.com>, Uwe =?utf-8?q?Kleine-K=C3=B6nig?=
 (The Capable Hub) <u.kleine-koenig@baylibre.com>,
 Ian Ray <ian.ray@gehealthcare.com>,
 Dmitry Torokhov <dmitry.torokhov@gmail.com>,
 Thierry Escande <thierry.escande@linux.intel.com>,
 Samuel Ortiz <sameo@linux.intel.com>
Subject: Re: [PATCH net v3 1/1] nfc: digital: fix use-after-free in unregister
Date: Tue, 08 Dec 2026 19:59:59 +0800
Message-ID: <20261208195959.18336-reply-xuyuqiabc@gmail.com>
In-Reply-To: <20261202153135.109610-2-horms@kernel.org>
References: <20261121181620.57904-1-xuyuqiabc@gmail.com>
 <20261202153135.109610-2-horms@kernel.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Simon,

Thanks for the review.

> [Severity: High]
>
> This is a pre-existing issue, but with this change, can
> trf7970a_issue_eof() leave the driver stuck with a stale cb_arg when
> trf7970a_cmd() fails?

You are right. v4 returns from trf7970a_issue_eof() immediately after
each trf7970a_send_err_upstream() call. A failed FIFO reset or EOF command
therefore completes the command once, leaves the state at IDLE, and does
not issue the next command or re-arm the timeout for a command that is
already gone.

> [Severity: Low]
>
> Does this conditional store change anything?
> ...
> So ignore_timeout ends up true whichever branch is taken here.
> ...
> Could the commit message say that the abort and shutdown hunks depend
> on the trf7970a_send_upstream() change, so a backport does not take one
> without the other? Alternatively, could the redundant
> cancel_delayed_work() and conditional store be dropped?

Agreed. v4 drops the redundant cancel_delayed_work()/conditional stores
from trf7970a_abort_cmd() and trf7970a_shutdown(). The unconditional
ignore_timeout store in trf7970a_send_upstream() is the protection point,
and the commit message now says that the abort and shutdown paths rely
on it.

v4 is now sent as a new thread.

Thanks,
Yuqi

