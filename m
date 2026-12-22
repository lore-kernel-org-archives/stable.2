Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797929879;
	b=wFg+jUjC8o2WDnN+oDYkvBVlj0GPW3k5uLAZkcmxthBSJoQu3yrDAEJWrklTnVZLFpbF
	 FkydER7vr1cECl5GcIF3dLRIqE6gLw/HEkyibVWZXBrafga8mZJaUqVKYNlooccWDaAL5
	 aIrx+JNM+Derc5aDUjai2urQXilnsv7muB4pQSzqzG6jfICZVfwvn7ysZk0wpIPjKkjp1
	 eHGTMxMAoixg4T87HLjZjdDNTDnpp6pLbhj3D7oVApwHO/SXofGR9tnlnKjkyu0zG5KTd
	 16fqmPJISsaZobaNtP/0xM3dzQSssz6x+YwdWjCbBEAm6lpw8M8nf5sq2DeaiKuWdwQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797929879;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=M1xn3yaYe4Kdca1N6e0TyqkuQwqVyTj+x8HoTzc9CNU=;
	b=YuoUaM/11TxZoHsNxxn9/wJbniDfOu4JlEExP5hCmF6FlGEtZOWuwOXu3nUomabMGLXz
	 7EBYBME3oI7W7I9lR2Fe2BdV/8ZIUq5a51JA5/XkL5zMNFHJ6mN7US4PUdJ6gOL+T6JTh
	 4Q42Adjsnq565JFCWQtJD2Wox+mgTlykQLoeKntCwCoqav2wuo+vGGZXNGe1dbKmsGohY
	 J0o4+77x93UqDKY3r/u8X4fbGOSLNq1mgwoe9D4KdJPx38tYHhSZbofOGzQhSmA22FNmg
	 ZIotsVGBkIYljBWtJ2S1X05jK9BVMV5uhnKl8zLUFYTPWIFlHiYayQWGsKeFVUS9GBQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ou6PNccn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6E0A606A333
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 08:57:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6E0A606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ou6PNccn
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1b5d5f9938cso302945c88.1
        for <stable@vger.kernel.org>; Tue, 22 Dec 2026 00:57:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797929878; cv=none;
        d=google.com; s=arc-20260327;
        b=IlJFmYZ4EjKstAQBQvH5Hj4Kwhsc+ZZxwcsE6xae/A3MoWgbshZMGbW1+cpcOcD15D
         HdcZLN0GPt/ySOEM++BI6FCB2uNjaAUCGSdOCJf2RlwQ3piMjLNg0Lf5WRGi0iY/OoSq
         ZLXUuOiRYDM8sV+Fz9UInXu0k4z2K4ABVBz5et9GCsHZCWakeqhrH1gf9PskN9p3blJP
         wE8hiNgz0h6Z/rDoh091N7LSoR47+xRd5kBU3cnMZw/MCftsI4rUzzYZgfmAHllc9OlF
         R9k/nsqfvd9ikoQIG3ZsYtTxyhQOK+S/tTi+Xh/kJLKQ57ClQ4GBzC4Lsqx9psDmFxSk
         RuFA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=M1xn3yaYe4Kdca1N6e0TyqkuQwqVyTj+x8HoTzc9CNU=;
        fh=ZgdQiJw1omZuSCRSUX0+FDg67HxVD0bE0Q/mjB8lG6E=;
        b=LOWTufGxAXm2CQgzrgJPkTJbU1ulJMZH8xLIezcp3m+WNZ/HlFqis63bUCUVkVRBvm
         v6GyvyFYsH54ab4agfxfqf/GllxkykivpkOZg3QN9Hw/bYs8FlNZQxiQUD/zEXLVz7G5
         51/JGod2SxavqABxoO8NxU2mcfDcxrs2eyMG+SwJSfyaTJOuQSVi+D47/5zwxNM1+c8C
         Emr2Z+ztI4ofG/MoQoHxehfHF4k+HguXgMfUDM5XfoWI9Ygv54ZhJuUdetDV61gSBBIk
         Gp7wf6oX9NN0lDV0OHsbJr2hjSW9DZ3phntk9URpv05Co3nyleLaPbKdL9dLvm7w6Kw3
         MQFg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797929878; x=1798534678; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=M1xn3yaYe4Kdca1N6e0TyqkuQwqVyTj+x8HoTzc9CNU=;
        b=ou6PNccnAJpkDkMZ5xhPJd76m/lB5j/htNwdrgiaXFp6cQRnAiHI+CyASHHHJqqOgz
         OtSQ66wZOLPS10CCK3Ca2QwJVY3nhA4y/8E/RwSN8GzZfoFxxDPAULKINpqvc1me3E2E
         ceRQB0lY4EI1IbeDeB2iDZv7n5JEhVYBwJwxtf8Q76AdJ8FX9DWiQQiHzOz7Bg76ysKM
         kXQqYTIn1XmmnZayKL4MU1/o50Bs0kTSgGv4rPUPzujiB8FC8uh5CLJaFaTaDC2xJQzO
         Paiebmv/tJXWRnAhCjrwUFSwX15n/bYF9WYKLm7xCIVolGs3lK7ui2uW7HUcygOZRFFs
         Rw5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797929878; x=1798534678;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=M1xn3yaYe4Kdca1N6e0TyqkuQwqVyTj+x8HoTzc9CNU=;
        b=vtZog76k7LDRWtk9T84j3LLr/va5jfL4iZY2365M/FCVGzH9V5VB8sRB26KNvBI4so
         +VEClxKcXJ9e4XWqIdOt2p8zUn53HFK/U0cqkCJajEe2HUwgIAbHV/3v66xnon8rgLpS
         rImrBvkcJvz9N+V5y1Tv7b7nFo4rfhKIBBCz9Mae51V/fv/jhl+XZTPIOfG5M14EjRje
         XylGui/ouqRzZbE3rC9QyfOyU7O2kKsDg2Q/GziCBUqCx1NZlkNryZSXCcM2TNfk0PVH
         gk137s0djE2ggLTublIXBjzbKd/qBbduT92o+HlfqztsfC9A6DLGvT4WL1ld2n4AjOpw
         KlPg==
X-Forwarded-Encrypted: i=1; AL+hErHuuC1Io9ixnYGinfS+DfgfBNNJ5kJOybNj4pV3FP9oItJary3SgBIkfZFpgiHdG0mYZBUqX9I=@vger.kernel.org
X-Gm-Message-State: AB4q+uF4uy2Yd4DPoyQZtEx6yDamomS9OKe2KwtH6pnE7eIjOcOPYRMv
	A3EEotjWCejevI7/00nLLee8Se1QhH/KtKbsDDAkj/DbRPk7WiktU37BGauaBiZck1W8+zRWcUt
	kS89nY99TVnK/RZmyP0Q6I9mRQc9TbfzZrA2lE2MT
X-Gm-Gg: AZFdTZesD8i/z4CrA6O05jgiYALbe/uFkOXbVtc1LPvGL6eSB/LHVN8Pw8jriivw+6M
	LO81eCYpvn4HO/GhFyNg3IvMHIn7V8OIWFIagReNAOzQRX0XYtnp4nM+hjVPxtpA/NVM+zXl4fP
	ICtVLMsRVLqzZZzZZw1z7YSdRc1sIk4fFeyBPFYEjbzdFmxXPryqXhrx69tpDOspdKP/khMXZMl
	U0lKiaU7N77VSCyBa77kU1l8AB4T19qKvPAA/+E2HRmOtm8sshlVzmCFYc32iHOxIHm69+3NQJ8
	RbFjLLto6JtNckUz5f8aBR48s2s87G+a5SI7X+K3pjrL4yUc87/KCGsKUf76fHQ1GCWTKzl8Fs1
	rxJqOFbPi/htCyrm+GAWu5CBncF67gk+1SyDPl+uqYuAgf7BbAvx8Z/N/DF6UbIhJNgeiCr7YIV
	2xqCmx+4Ya1f/I
X-Received: by 2002:a05:701b:418a:20b0:151:2e62:fe6d with SMTP id
 a92af1059eb24-1c9b731b855mr1320806c88.22.1797929877085; Tue, 22 Dec 2026
 00:57:57 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261220134402.1021531-1-glider@google.com> <oftmq5smv5qvrypgpuwquhlaatiomsl4qyhmfmsrimhqcvfphl@patxtuwrpep2>
In-Reply-To: <oftmq5smv5qvrypgpuwquhlaatiomsl4qyhmfmsrimhqcvfphl@patxtuwrpep2>
From: Alexander Potapenko <glider@google.com>
Date: Tue, 22 Dec 2026 09:57:19 +0100
X-Gm-Features: Aa3M54oPMaSgJj7O8YljHRdSSqMs6WcgBFp-xNY95SaKcFSzrW79cCepye7qVGU
Message-ID: <CAG_fn=W6tFYVY_MJjDf6MYU8ZQJ1XsgBgm1Uqg4Gu8n+TKNGnA@mail.gmail.com>
Subject: Re: [PATCH] maple_tree: fix out-of-bounds read in node_finalise()
To: "Liam R . Howlett" <liam@infradead.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, Alice Ryhl <aliceryhl@google.com>, 
	Andrew Ballance <andrewjballance@gmail.com>, maple-tree@lists.infradead.org, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> I have the same fix in my branch.
>
> This does not affect any user - it is benign, as you stated in your
> description.  So we shouldn't be sending it to stable.
>
> My patch also changes the kernel doc to make it clean what end
> represents.
>
> I've been holding off sending out unnecessary fixes until after the
> holidays but this is the second one of my fixes that has been sent out
> recently.

Cool, thanks for taking care of it!
