Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797996881;
	b=fdbw8iVgmi7aUjBScTNpVl0EBxGKyI9eRmzUXZPtzvY1D4y66d0irD2b/hSgaThrXIbI
	 D5TeEEwyJnGeqIvKfM57G3YF2QuY5zRCJ00nUM5jycCiHKgecJvFzw8bGFe/gwf8Lh3Y2
	 F+E5d84nSt5DRndhdqsSnGAT/Sqx5jgI9cQZibYAobQwXPIE4U9Srbxh/i+OktOc0ytLO
	 kpk331Zq+Gaxpauzsi7Zv836yhZOxywxALgcmBPcboGznG5vLmDvFq7oRng/aISHKKqga
	 Do2063LqiX1XBxEk/gH+VCWSftHnOLBfghzdHo4Xy4+Jh2z2zGy/fKUlkr/7Xzpuh1g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797996881;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=5Ml61SaoE4R75gi8+4e7PCMLHuRLR3om4m8TOB4rnLU=;
	b=NbDmvprKfpuD2SqTGuxgKs3kWR9WGqGGKFHopu5Qxc+gS804tNTvRcMBQ31ZMSbsOhVK
	 TS8h2F0RzKbfEv2AjizG9iOSfpW4nF45TbrMOtYkmbCOBjh9e+t9QjMSexj5nVL4ipC6I
	 cKekSOHmt/ShWJiHMr4nzBdXS/6kCSxnz5XwjWTQVnzTVt84qvs0Cv9tkAPx4ES2YIK/m
	 v6VKeefNTw3dXsLt43DARwYzxlM3khYsAmUgUREpXLzPbNGVAURMBl+qngWV14340smvw
	 Ytp3oesp47BYiiB21gBaX1tIAcQcfUyTuvOPKZZd5H5HpRxFNK+r69Ngn//pOC9mrhA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L4YneuyN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.180
Received: from mail-pg1-f180.google.com (mail-pg1-f180.google.com [209.85.215.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42926606A33D
	for <stable@vger.kernel.org>; Wed, 23 Dec 2026 03:34:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42926606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L4YneuyN
Received: by mail-pg1-f180.google.com with SMTP id 41be03b00d2f7-ce1d97764b4so1088623a12.1
        for <stable@vger.kernel.org>; Tue, 22 Dec 2026 19:34:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797996881; cv=none;
        d=google.com; s=arc-20260327;
        b=PdlCELvbcY9J9YhDm46IjlCFHYAl0qpuF+r6dWIhdVszn80/2YH7yDAaWO9pMjiOtS
         7lafk7SZP+unqCSzaBeagqdjLTWJgFiijnPhscnZOPA8RvJMTp/pJUv4GZDEKGkQBxhp
         nKn1HmjXo/9OARgL0f4uEsBhuBZqQI83kOkRwax1oY71ov0Jms5tT7lY+Z3Mf6pLxUAR
         ZbXlm95O5LakKgN0aMaSnkXiVTplAvr3GGhK5w/FuSrkBiwQsTW6qMFdoMQzTO0F3t1b
         Qjzn9Ccw4VuHh1v6QLu01U5ni3bYlattFJub47GFFfVxlQ8n1QNYa/3j7ZRA5wPdFLx1
         8w1A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=5Ml61SaoE4R75gi8+4e7PCMLHuRLR3om4m8TOB4rnLU=;
        fh=ueN6IdJJKJnsqH+ZWLfOD/ag1sAfYpSeoyQg6AjRMxM=;
        b=CN8f+ciLlDc3cofErRK52d9ITFWhdOaXauEjxcwnnUYlGiaC78Ir9kRYKbijtIE58O
         rv6r+ldN8wRDAh/fXznU5iRgJ7cnRzuUniogqWSweRKqcKkSDdl7dILZ4joEOeetc+nl
         wwiEoEzFixjF+WqKFQfi6NGDzAWLg4hpA+VrJKaUBxcmM/0jytxk7cxUM1Aou3COjZAs
         LILlmg8tesaB95faxsTACS1xJOdPydXPxKA6llAxzNqokuVo2mNpPf/R7tKjCOYP4wRu
         dHhx0SLy1TlVEhvR64oBXWiwsObRH2wCd+BVcvhzuYBq+/2gd5X2QMk3Fgzw6FAZvlOw
         svMw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797996881; x=1798601681; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5Ml61SaoE4R75gi8+4e7PCMLHuRLR3om4m8TOB4rnLU=;
        b=L4YneuyND9xY2ZwMIXjrgfkkdOOsi4vvtT09AR6LuN4W3qXGs4zT8fKAzz5U9tfW2m
         bmctxy+Y+jUjAVClqsTvrbBZSgySv1wVxvefuIrDL/KJAWhV1CewGxG7CndDcAWOQnoh
         SstyqhqnXoS4RUkkhIFDeEIQopukqMGk6nkazs4QjU4YtTPv8X4i+RxPmFoerOZJCf48
         EEhYgQFt0tCFb0v7BSVS46wWBELwR8LEU1V9BSjwYV4Ygq5KR5jAshOeELQAeSjlJQt+
         DXGnVn4fYlzlfRaKP93tDvz2UtL2dxsTccHzBstQTzOVUfcR4Stk3GFJIURZ4gtO/fUZ
         0QGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797996881; x=1798601681;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=5Ml61SaoE4R75gi8+4e7PCMLHuRLR3om4m8TOB4rnLU=;
        b=D2WUiowcZd5GjF+EMIuIQuEEsp/3P+9JO9SUs6YAuvnsPMvsSziUxJhdifjXV6+4D1
         YJaNx//OceuEAPkGFRyeI9y9rbF+GeuppOv99lVIlB/Voj8DGjCLjX7cbFMp3ls9LH+Z
         HGUskNGUK2Phy4em/eCX3QSK8dAqoSJg42imJCL3RElIWNMT6LdLemPvrSPtxlNZxGEe
         5ZOsmA8punAAtqL+pUJJ2/lpTiMWloVi6t3aDx/DFaSIewvdFLyi4w1m75BOLH68Xzf7
         BL+6+7YTBxrcohlMZk1sFXRqzzX4IyB/x+bOKtCm4EwQNugtawxYbEQo1OVEq8fiMQPy
         d5OQ==
X-Forwarded-Encrypted: i=1; AL+hErEgM+os+kPvVSTTv1ejI94tpOXdTuwg2VoKYiFTKe1JDOoU/NToxFXlmtVZdG/Epi34N+cafPI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFApxrWjjqCmonSm6KNKSsQRjodjx3YleyI5BgO7r+zDsnET70s
	WaVZk8VHogZSEcEEwBunPfhM870ZOKsiCiLS9nS+WZ7dn/1OeHnNOmDXnND2MfMi0UypXuPBp2K
	kdXeeEiNLl3SUppY7IoWbn6q5gXC2eEk=
X-Gm-Gg: AZFdTZfgW1aIC50Er+cq+cT0fLCG4frQCPswK6WnNXBifuxr21nrC+TvWnQAaFhe2Li
	d4VqnQ8LLd24qjKlfp/mNLJPn5fqw7aEFGOu/RzI7bltmLYyx6N+VeOjZ2Ti9j2mwYZM1nBOwCW
	FFBZnPOudT//T/59p6EodNWEkCmGSJjzXofZrk4QNVxrMFLs0GfS0bg+KuEyVmLzX4UkFQON/O5
	+XDr5Ec1+5Sdaew6OohpOijwTjhBLRosz3n0hjgKZxI7A8lulxeDHwTGxIg7Ev1bGOxQacAONgq
	QH9RFkddQPtgryi0U5EyMaZsrq5+vC+nYuDMCLu6DGORPO0smzDE+kjQ5B5CPlg7X0Zq8Oo+LHJ
	sIXP6oqTmeZJXawFGK9MrlEGHKvbhU0XFBB/FXpPaxRT4xixHf4iBNuTJuswB8veaZrm+mSZ7QD
	isU1o2xC1k6Z3mxF8aQV/HOCGMxnkUyrXEII2YfVCqIrvYLZIj3sL6XvlUfo9V
X-Received: by 2002:a05:6a20:3c8d:b0:42a:1a1e:7ca0 with SMTP id
 adf61e73a8af0-430de8e4591mr3831480637.74.1797996880581; Tue, 22 Dec 2026
 19:34:40 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261222145312.54636-1-soovwv@gmail.com> <20261223102019.SUy93zSk-lkp@intel.com>
In-Reply-To: <20261223102019.SUy93zSk-lkp@intel.com>
From: soovwv <soovwv@gmail.com>
Date: Wed, 23 Dec 2026 12:34:31 +0900
X-Gm-Features: Aa3M54pFOE28nImt-aAro0VzLlTNEPKprsme7ru9jLWkx9rOkOI7xDccMvEyeLY
Message-ID: <CAHt6fQOM3Cawq5eVL1wNdO-OQ3M4oc4a-HMW1HySQdD=URvTTg@mail.gmail.com>
Subject: Re: [PATCH] nsproxy: restrict setns() via pidfd to the caller's pid namespace
To: kernel test robot <lkp@intel.com>
Cc: Christian Brauner <brauner@kernel.org>, oe-kbuild-all@lists.linux.dev, 
	Pavel Tikhomirov <ptikhomirov@virtuozzo.com>, Alexander Mikhalitsyn <alexander@mihalicyn.com>, 
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

On Wed, Dec 23, 2026, kernel test robot wrote:
> kernel/nsproxy.c:413:14: error: implicit declaration of function
> 'pid_in_current_pidns'

This is a base mismatch rather than a problem in the patch. The robot
applied it on top of its linux-review branch for the pidfd_getfd() patch
from November. In that tree pid_in_current_pidns() is still a static
inline in fs/pidfs.c.

The patch is against mainline at c912c0c963de. Commit 4348bb983c0c
("pid: move pid_in_current_pidns() into kernel/pid.c") is in that tree,
so the helper is declared in include/linux/pid.h. With the patch applied
there, kernel/nsproxy.o builds with nios2 allmodconfig, W=1 and gcc
11.5.0.

4348bb983c0c is not in v7.4, so a stable backport needs it or an
equivalent first.

I did not add a base-commit line, sorry for the noise.

Thanks,
soovwv
