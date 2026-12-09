Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796847907;
	b=YSG8cy0NJMkK8l6LmxIZwKQhah/XC6fNQm6Fst62nXsladIHk8+6IY0jTXVRZ+omKP9+
	 RHtsFIYt3ZVofdUbGnLCEODFlYTO+XRj3hR4oLAEkGZN0AvzlwYjQHvTxvroUaElmNdZE
	 oMiQGE2ihdO/T3eF2fRtA5G/PVsL0qlE9AApflvr3WeNwhEUiMzESUor1LfVu2g99sMGg
	 msBNAxRufNcgYD63/3sgvlUT0J6kzAo1cxD7q1K/DO30G6J8oK64/9IKX8/ZjynXaTKqg
	 tXdodTXaPWJ0/9+YOw1he7vJSn0D6cqQC1ksA/ZfjrvDa5dIes6SBu/HSwgxU8m6n2w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796847907;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=Bd8fQJdTB60iQhwX6QXVCkEP+ndgLUjEMhHeK2vpOs8=;
	b=LQijrY5LMoZAjHJkLCSoJjRu699Gu9MGkS2XvY/U938XZIlQBoatGePFr2gNlxP9Xo7z
	 3XJAo5Y5Ql6Qv3Gw8tcV0A2UmN+ZZMYX0uHJCpxbkP+quRWvP5XRolxm0yfgOspfeMRVa
	 m+SGrBMNHViLXPveP42TmPfoyuqWPU5mcexsRhChMz0fHR73yVSXydVPQ+zJtKQB4QEs2
	 5ss7nGgVm8Qvd4G35RJqIapeIif6lRAOGCe7/d3xRjPuZjDhP2uZJbbjR2KSkTNCZgmLV
	 ad4titrOsV+uTm4wtcdiohXrL62TjllqZqMOopyQoXWE58nu5vlc/OS5IKOsspS10Dw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aSBwtL2c;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.44
Received: from mail-qv1-f44.google.com (mail-qv1-f44.google.com [209.85.219.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09828606A32A
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 20:25:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09828606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aSBwtL2c
Received: by mail-qv1-f44.google.com with SMTP id 6a1803df08f44-921d59aa5d2so11063716d6.0
        for <stable@vger.kernel.org>; Wed, 09 Dec 2026 12:25:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796847906; cv=none;
        d=google.com; s=arc-20260327;
        b=TPYjs63PHv0Z+kEf6ryVXfqkHtuXnFciT7MBWVWsHzSejKvEP2lpWjkj5UCaNUAYuV
         MqqkQRhOlJ5fRvU94FqBWZfGpWnJNXFUUfavJBALdCArn7fn3bPAOGkYy1lWwTrPo8yT
         dd+UE/3jBya9j288ocuvucBnCE44qPvJPMr94ej+Xh3dMzhwEGmENqJMr8mSpP9ixvWU
         xOy44Vz2h6eoKF19Gaz1oQDpeUYXPs7LqhCyjQmxrfIfa0FmxA77HLuqeGbFv9uFC93m
         Rev6mmscT26lPifcrbfQMirLV10FW+lRkwWR9Fv1laaDD5iw1wR4ZM366ASxCEqtxpuS
         rc/Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Bd8fQJdTB60iQhwX6QXVCkEP+ndgLUjEMhHeK2vpOs8=;
        fh=2LhoT+ApPOwnmhimI6RnMbAXxq84kJ5nybaYT2m2Z+o=;
        b=ZV+BWj394HOZspLeKboWa5NHUE7094hxdh5H9ETbwTJ8fka4p67AomUFUPpAUIeqrS
         BBOVI5j6r4ojejtI9UTGtqwYRL2dgyjj5fowBUPoaJoiriINuAhaBYEY4BbMsXXltM0u
         9dZAyU9HjePDKSAmn/rvYeINN+FUQVLYfdHE71an+GekVeq1WffLkowhl0O+xjh5XXpd
         Z290zrGuH85NVPbmWmKHDIqrfpj+DxQaKyjfGXNTf4H3eTqmFoo1JkANLU1j9gOz7oj6
         VBqv4DloCugp1qlvEvpfBGG0362MsiZjEY+23QQdCKhiU7FzXz1WC4FFZ7zkWP4uWVa9
         QQUQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796847906; x=1797452706; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Bd8fQJdTB60iQhwX6QXVCkEP+ndgLUjEMhHeK2vpOs8=;
        b=aSBwtL2cf0rQXrPlWhFFvFcQVfjw6pmKc+pVKLxZ6ggdGHCM+YGSuksqpe659J/0sQ
         FC9ETU1PtLrdbYqXvCz3GAIg9x/f6eniPOZ8ytD/81/xOmrJWHqw6i1TGJmC+mdpfkWN
         bnvuSn3WSH5XZuYEu44VOk/Xjisj4gSu2bf955X9X0T3Yybx5+izmxlDA1f5dv+GhqR2
         Q5GZKMJe4VpCaASEFFxVuUse3JxDlNK6JrpD97mDBb1UWhM8C0Li0DpfeIUqdU8Seg7z
         RdPo5Vx3GXDqm7JhIvHw6nSAMzrsloriV6xS8moZkk45pcdq51eu4ZGzMMpNm9SrPqoN
         i8tg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796847906; x=1797452706;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Bd8fQJdTB60iQhwX6QXVCkEP+ndgLUjEMhHeK2vpOs8=;
        b=I+0eDSBS7XJpYdSAjaXlaM/5fRjreVD1qBYpcgm/8yG96Qkhd0w7+pvHtsqOMc2yz+
         UODjDSnZbVXjmGZ455hEmK/xDe5kERZ2WWhq54u1cgMqXuoEi9Em8+pBDpSTYN1IkHMX
         2aTeyQM868+Y2t08wpwZi2h4/2MvTpwjpQLyXfkP2/L1C3GM8f8qnF/hzkQZdlDm8rDY
         S/YwPJVfTaarLLONs22WZbuC08zT3D+5etpgUib/ynkyUL5Q5KFbakUaXwr989q7v62Y
         tk6AU7YgPIwLPY6jo9nhU27dTChy5B9wrZegzflQEzcljYCZza/FjkKv2hjA6SdJBo9c
         mAEg==
X-Forwarded-Encrypted: i=1; AL+hErGsiEl0ut1HwzXr0gIQvig2oDIIQE/uo8dyTTtTADderswB6rgX+qlxzZIQT6fG+y3sWK6CfEA=@vger.kernel.org
X-Gm-Message-State: APuU4Z+7d9FRUWrzlmfHTBKkBF9jfNNcqdGu39eh3yg6ety65hOC96rs
	yepFiI+kaAxWw542+wKuqEtSExijPuCWih3NPQYJi4JlnRm62PIUSzB1jTx9Bqpa2n9KfjYwosH
	qcYYmSr7XuXsQXqUOqchDiRgRuWxavO8U0baE
X-Gm-Gg: AZFdTZc4cPZdF7q5OYj9gxu6B8B/aaJ0S3N01bmC7R3Dz3jGptA2NYyy7916ZjR/P3m
	t6MgOu31AlgUUpZ2YW/ZPKR+Q4iQ1eyRha6FjonVDu8iX8955nl1BXjim04BWyQSsbIPE/iLfSM
	tuk4YdsMPDgatr9JKvbkoT82kpy/57945nmyIQEFkb3s9xq8+N3cyHtHtPTxbIyoRo024e5d850
	CreHNpkJ0mK1t6QbNX3WG2XWtKuencrnj6iRc+PpBAEPwiGW28MiSDMaaeFee7vBvLAK3xq+8VU
	81RbmOpl70ZIP9WOQBSC5jn77GPujQ4C/oAi3uQnNr+qwEItNGWKtxdN/UdjALBwI/KfJBJ4obw
	45tdbFoXhnVyqTDaOgP2fAhatE5A3xtug7+nkFVhPO7knxAy7y1+7EnQg5Y7MzmWbvJYz3A==
X-Received: by 2002:a05:620a:44d6:b0:93f:2cf4:e6dd with SMTP id
 af79cd13be357-94ac2f26a9cmr734103485a.51.1796847905926; Wed, 09 Dec 2026
 12:25:05 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203143607.7351-1-tvrtko.ursulin@igalia.com>
 <72b87606-92bb-4979-b56f-fce1c7684846@igalia.com> <CAH9NwWdVrzAgdmqdP9pcdzKUuRb4zjJRe7VWf2vSqaJ6Q95SwA@mail.gmail.com>
In-Reply-To: <CAH9NwWdVrzAgdmqdP9pcdzKUuRb4zjJRe7VWf2vSqaJ6Q95SwA@mail.gmail.com>
From: Christian Gmeiner <christian.gmeiner@gmail.com>
Date: Wed, 9 Dec 2026 21:24:52 +0100
X-Gm-Features: Aa3M54qlJjVpa1VcHMveWvUhr7AkvpXqmPQcmF16EcqSeKWww0MIRqMyNJMY1zg
Message-ID: <CAH9NwWeM5qLYZGs-_eO=YMY=NRb4SdjE9YqJC9Hy7P+cqYYv-Q@mail.gmail.com>
Subject: Re: [PATCH 1/2] drm/etnaviv: Release context id on failure
To: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
Cc: dri-devel@lists.freedesktop.org, kernel-dev@igalia.com, 
	Lucas Stach <l.stach@pengutronix.de>, Russell King <linux+etnaviv@armlinux.org.uk>, 
	etnaviv@lists.freedesktop.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> > Gentle reminder if anyone is anyone on the entaviv side would be able to
> > give these fixes a smoke test and r-b.
> >
>
> Sure, I will start with the smoke test.
>

Reviewed-by: Christian Gmeiner <cgmeiner@igalia.com>

-- 
greets
--
Christian Gmeiner, MSc

https://christian-gmeiner.info/privacypolicy
