Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798042347;
	b=45RD4zBatYHsP5S75kaJ+6jE1Lrl5BlFGQ6sBMnxhDKnATT/tPK1BLv5wV6FAXAj5MSa
	 N33AigVNZLpJhU2NHJCr5OiCujl4We5pE1bdyZyWzS4GRuX+Z2E4G7pCtSJYIbXNioxK2
	 k6ji1K1jFkTNHf4YV2e25iDFuPu+u7GaZDl1YQTw1rU/LLMaG60vd2g80OFP24ZAGUi6g
	 nCNnx3uBqjGmX9t3PQSwy3zIweR5Oj1oXkEmRAl2UFU93qaPDbFB4JKTXqVA73/WASEFO
	 qthX7HHAqQJPm0k0UgrhHF3oZhTn2az+lZrUlRl1wUNIZ/6f1ZixMtEQebYOrCHYJAg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798042347;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=cIeslZwyJYy4YoHzrocpHxjW64c4ne1oxkCVhDf8ycg=;
	b=cdAJ9FQN8KQLtKu0ujt0a/ipdyhuYcPsf2yj+nciyN0+ypJljbuE0tunCbNVAKNFeyRw
	 +oG1SfkeqsYajYbbJwHYXiP7xTd5+vnpwhVlRO5A8hvUfyJXmkBefuyd38AeqNDjSPu2P
	 pyjZ1NiUzBsfXkjOUpr2u0DKo//rMQXuNXfv+ckxFKTRWtmBstTb+24ALLLfDY/U2okXl
	 JLdcLvRbMzGWXc7WBCsm4b/T7WPnQ47UEoRXm3Irn5kmLTwh1nTATdwybPBBp432gCwaa
	 Ltz2w0279HXF4xoKXxCiuTwcW2MEPef+Q5TvD5y2keBt4GQSqMg8l9zotsaOSwtYIag==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=0x0f.com;
	spf=pass smtp.mailfrom=0x0f.com;
	dkim=pass header.d=0x0f.com header.i=@0x0f.com header.a=rsa-sha256 header.s=google header.b=Q8QMtuso;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31F97606A31F
	for <stable@vger.kernel.org>; Wed, 23 Dec 2026 16:12:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31F97606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=0x0f.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=0x0f.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=0x0f.com header.i=@0x0f.com header.a=rsa-sha256 header.s=google header.b=Q8QMtuso
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1b589050416so1850704c88.0
        for <stable@vger.kernel.org>; Wed, 23 Dec 2026 08:12:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798042345; cv=none;
        d=google.com; s=arc-20260327;
        b=U9Yubb7cV9NhZYmiR2rVV+38W269vLjLiFyQsTyyxXVGIf2Nqt7lsPHF4aRa3KXcqb
         RMGnXrjZXYWo7hf0Hf+P1KTqoNfds8MlatK+gOWMhN7o5yAi7xtmDTsL2GhYbawKoiwV
         4/FNbKTEHaAUsLRxjuk2WEcMDiGnrnhs16IrlUgAprHk0WvDlLNn4Os/WPPYH/8HiZxQ
         9JbJoPNV1mNC6j/dnrIIuknjMEIku5oOKDCyHdP2rib9+uiMghRNbnrIro6ClFZyI8Bb
         6ABJKDyMAqLoUjxDWQYGCx4SllCKikPOg5WyGAtenC/9QNo3PajSNbbC2Wvvyi+3bsb2
         0xzA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=cIeslZwyJYy4YoHzrocpHxjW64c4ne1oxkCVhDf8ycg=;
        fh=kLR4r9UIkE7Lv2HhTIFrnXm9u/QzR0id8I1PPxFsFa0=;
        b=kIlzOi7aXFWpEpQVYhEyaAlzCVfZBLvitJxvEpRe0FdBdajmvSoBThp6BOOe40SQjz
         lxrrtQKGRctvUpaFJUrY4SZPmObtt0Cd7hDxdPdJCXQPinXjtq2ZAHoO4Aw2rntGYIIA
         CiGZ8en/N0F9/h3AV9Vq7MZFL6k0uayCZmK54bwRfQmjhNgZKUaobq6YG84gWLIGWGAY
         8g7aRQDMlIY5V4y9xF2kVpKBMuqTWqo7f2gxshpD152Y16F9/e0wVYD0uGTGdVRO6HWF
         /oFgSaf0NqvrG4bt99CVzVHoJPMZmJjCJGD3onWfHkU0TUselnaH1PDsKQ54+VfyHadO
         YMHw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=0x0f.com; s=google; t=1798042345; x=1798647145; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cIeslZwyJYy4YoHzrocpHxjW64c4ne1oxkCVhDf8ycg=;
        b=Q8QMtusoAcfD58b6FNvzvruo3uHII1bC+Ba4XcplRbdnNyhLryk4tB0Q+4iCaj4rKL
         anpDjJ1Tv7KfuwZuau7S+Z5sHF9tgkOXFJiud9IBe6JiR3rE6qu6eOeGmUn3t9A8SguG
         uEOEvRf5NDl1OTPL2pVyjumckWL3gYRZQTpHk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798042345; x=1798647145;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=cIeslZwyJYy4YoHzrocpHxjW64c4ne1oxkCVhDf8ycg=;
        b=ve4lcacZRVokt14JtIXD9S4jm6dUE7XdsFBfcIQv9vJBITBY6XZG7t1LhRBDjO+++n
         yz+d1ve2Kkcg7E+qBUchVVCRhegDsaElZqUIUMZlGYKYSEJvPEPJhBSE/REwoQYT9Kgi
         OpsKdqLzlFcAr2K3a0grgS6XdsmrQarjKGKi9xUFWDb/ITGzjasA+GawXeWDTi1ovhsr
         xP5mquz/Hz4oVAANIWmIvCJMMb7nz2kKRSS1wyyWaxmBYgLfcD0Hvd3m38GlgnchUEf2
         b295jhq/BQb/S7yDJ7JlrG2TEyZ4rZ+XucNizMAvPtGcrgVhxDLlJt1ja9rTFEojWPmS
         Os8Q==
X-Forwarded-Encrypted: i=1; AL+hErHSlYqjOk0cj1fSbHZA23+h4l94Zf/j2+GxIEdhnz5c685r8iog1Tby4el8nb8LDZ4kqt2UdoU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEdL18TJAjnOY89iOn+sG7UFtbzwuqm3X/3DbUQ1nPIACZ7HAml
	fa/xoEDiIXx5k5gh175leKo6n+7Is1V1MsiMgt3nuicC0i/hrJXmReAtMF+YjzVpbcOAYGcemiI
	AyXyWZIU4DtlrXmOKPQFdBlJWTdNMbOWv3W9XzZ74pw==
X-Gm-Gg: AZFdTZd7cOs1IMPQjaaaOtJYFikj+o+genbgOn8k1IdSwGpc1zk1nqCjbT1LI3E1Bot
	5S2J1qu27/UdhPrpFENlBecDJnUdXSla3lKa/+b0fR5eqq/aCL1ppU+fVTvUsJFd8eJ5AQeJF9R
	oITOWC6vWk3SMYe14djaUH3HB/C/MVjsfWuMACXX8nupFU2VY46mWP4eBAbjnWkoY2UAZEu4Ggz
	FIpHqkY9kuyAPj5PkTebcMOAGX+5b/Oi1sEQsCG3WBtEwZPtfn6msw6Jcke8lZXTcLKoFWqr0eU
	Cp29x3vxK0Vpr1R/2YhoKCM6xrOla5ALMz/A/aocfrpavc6kXuGWCTX/GZNzZ4AWFdjW4PfGo/1
	SwQCFWKt5Y6a7Kps2P5orkhBFBndQOD3qzv/bDCag0QwUj5OLUPekEfL/spxOsHfkpKfgEybPuo
	rjsx3lEk6c4Eq8x2T8
X-Received: by 2002:a05:7023:c9e2:10b0:189:d6bf:7eaa with SMTP id
 a92af1059eb24-1c9b6b6c44dmr4848304c88.16.1798042344856; Wed, 23 Dec 2026
 08:12:24 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261222-b4-radeon-fixes-v1-0-874970a1e56d@gmail.com>
In-Reply-To: <20261222-b4-radeon-fixes-v1-0-874970a1e56d@gmail.com>
From: Daniel Palmer <daniel@0x0f.com>
Date: Thu, 24 Dec 2026 01:12:13 +0900
X-Gm-Features: Aa3M54qUDG2wurucFOeHrLTuNycFwImecSS21cixb-S2SmWTseVRvUBSgO21yr8
Message-ID: <CAFr9PXk-D4Q=4h0qhzrukZ-R_TZQEZ-JLCUv12hk4ucv5UwR6w@mail.gmail.com>
Subject: Re: [PATCH 0/5] drm/radeon: bug fixes found on an HP C8000
To: Matt Turner <mattst88@gmail.com>
Cc: Alex Deucher <alexander.deucher@amd.com>, 
	=?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, Dave Airlie <airlied@redhat.com>, 
	Wu Hoi Pok <wuhoipok@gmail.com>, Thomas Zimmermann <tzimmermann@suse.de>, amd-gfx@lists.freedesktop.org, 
	dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Matt,

On Wed, 23 Dec 2026 at 05:20, Matt Turner <mattst88@gmail.com> wrote:
> I tested patch 1 on R100 and R200, and patches 2-4 on an RV730. The
> R300, SI and CIK changes and patch 5 are only build-tested. If you have
> an SI or CIK card in a big-endian machine, please try patch 2.

I have a HD2400 (RV610 apparently) running on m68k in an Amiga 4000.
I have my own set of patches for the radeon driver (big-endian fixes,
reducing the load on the CPU side, disabling any memory access outside
of the VRAM as PCI devices cannot see the Amiga's main memory) and
fixes to mesa.
It works well enough to have 3D boingballs bouncing around the screen.

I will merge your patches and test.

Thanks,

Daniel
