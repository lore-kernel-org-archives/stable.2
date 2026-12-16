Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797456447;
	b=ucqwxBmVxMlXtNFXs238QTnkRqw0uBlDn+jVJKFHV0SdFAJKhY9qivPIcauRGuBQOGe4
	 6Mo+nP15M4B9Sj1rj03BIUlvLRSEyOuwKhCOSkq6QVq1oS+lmI1uYLJU74jCVHb6vR1lX
	 aPcVZcALjGKwlLEGyG1swVn462uL2+MOG3RdjG0+6p8XY/iI5Ybt8es/mXdw9oarOKeaD
	 5SKIHlO51Mdiu1ql0kFNCEZrQk66bp2JNalOlY/QP3/LJxkMvGjITVD+VR0hAY6Yd0udG
	 2pjd+f5G99QfbDp2zjwQrUaE/5XKI567W20gfqGj09n3Ze0cGhfkKQQvZI8BxCWqpUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797456447;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=J2lhviGpSyb7pOS5uJeyOw8q0af0626dmmITCVh2v5c=;
	b=DRvQTMHYOuLF+IQA0RcKrU4aevUGK+VRiCaxALjpaFQBtptjkDly8+WgA1/dyJRc41QE
	 0J1CMw1jL+LS4T+C7CgBXPbhHEttpLM9byOX5uiqyrzkD13fgYk/Jv/FZPmfpAFRAEjQ7
	 FvULq9E1uds/LixYsJuYWs51Ynv1T1zuwiin+yWEyTabZm5kE64RKP86lZNpHqNIwfosQ
	 zGp9g7o2wSTnQhhI/e/pWfy7s/5XBMVWKQoRdstK9e9DAke9+VJ6qtp49he8gJOKGrfMX
	 EOiKh48/Liz2kQ5thpAt3VueQQBuOdPahSvrOo8zEo5RC2w5dNOXuQcOnUCdAfIomAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jvbUCWXW;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A20D606A33A
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 21:27:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A20D606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jvbUCWXW
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bd88ecdb6cso975545e9.0
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 13:27:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797456445; x=1798061245; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:in-reply-to
         :message-id:subject:cc:to:from:date:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=J2lhviGpSyb7pOS5uJeyOw8q0af0626dmmITCVh2v5c=;
        b=jvbUCWXW+cVduRxCN0oPTQFNmd1vWcwTWA5lFV5GuDw5C0gplu9XcqOqZuGhGLZNGT
         yDfzPHZg8NIGn4Jh+RY1GVRVEdL3SpYN4MvuFTPrcFOjrIjCnmGDblXA8uLkUCvw5yM3
         Uem6ZCn74aFAYw4lKqHj40qyGawdsOVUGKQiPphWibWNUWMzTgyQXpozOG1sbj6t4Jcj
         VsuaXupwpJdUo0nDKOpoJMTmGzr2JOlOJeIBNlPkFFMy/56YKKYpi/eQn2+kFXt15ezI
         uL1rFQvZ3AOqC1d+NZ68SBkysUHFnuel03szclDAUf0C3sjqMEtdU0bwRVxb+8BgeuYp
         HwRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797456445; x=1798061245;
        h=content-transfer-encoding:content-type:mime-version:in-reply-to
         :message-id:subject:cc:to:from:date:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=J2lhviGpSyb7pOS5uJeyOw8q0af0626dmmITCVh2v5c=;
        b=idW4VTG/V4D6nHYDfWAqeNlmMYLZyxqHeU9tHYPHW7PxytxgbqEZ1ik5JAdfUDMaE3
         wcVbAKDEICTQeGSND3AePSqUc9YvVSi6/65cemXg+rMDiS+U3EZJejfA9fyf/EBwa/Vd
         aq591+Mr+Fpj0RKsp9SQ2GRPdNlZapVnyqeDx+rfQ2M46eCdIwhqmu5Kk5L2Pxlqai4U
         TiRrFRTJeG+d9WTKS8/j1tBoFd6uDlzwP8VvKzPj+LlmYb44d8y7t2DkRxMWeJRmada4
         ftalEIsMsFF6gPm+UHuC+WATXpfsXUdTsBOm4MmvE8WBM9KVwqPeu86Snoy467YTk0Xp
         yBuQ==
X-Forwarded-Encrypted: i=1; AL+hErGKoDrgZ8Mtzu9t7osn4VaAbawKvnNj9RxQTYSl2SeXtxZ50jN7MkYcgJc55WcGgSacJbcpAC8=@vger.kernel.org
X-Gm-Message-State: AB4q+uH8zAsRaX2tStHj8j2tUhXlf0KUocm913ALUWF4d55tmUro3F1E
	d9OlBWvjqACj0mCb2OTqWbXHP9A27eQUp4QMFS6YVy9uRPBrQky9nVUDsjvLF5OV
X-Gm-Gg: AZFdTZeGaxvUxjEP0bZgTh2qwJdfXiigBwTmX0HV8d4fsrjslMMcNfVXtqV9MrGTeJA
	p3HqDX5dMdszDfCmL7UqvNiozyjFgmsJ5O2BP7Ylbe0fCOmi0td4Yy+jkPHEceNbiOBDRY/u0a6
	ZuAIqq7I5vNsdXJuYBS0NcXRmEx7pMIpaPucUS5Mya5FqVMbzaTUd1Q9Mss3XV7eNUrFF42+qGJ
	MaDIm2xpxk3jLH0KhLIup3r1uZAT1daTQ/31D1JJXm90FGMd3SuDka8HjR7aMLGwYjt5QTDb3nO
	8bwI9HDbyn9uBDu953djLG97DQB6fpbQI+4cj+64MzKycLD+xa58KTzTlErADKL1nBNnFyv7bli
	IBreCGQCSvmuyZvvqHR42Fy0BpEQ7aUnLEcqL2VQpu/tg+IFciUx41kHYOC2fUf6yA1ZMKcuZB/
	+px5W9jwUfUNXM0qN8S+ebtu3HayJns+JU+WIgPryP0MXm0HIdrHgzGx9PeK5K8d4zz2BVJHUYK
	jgpeS6bFgbnDUtR6gUkR8k3nWXke1PRq+PGCAlnUTOKBwYSlDPP5cqa3UiSiuZrI5H6bgS2wW8z
	SEgPydlClri1m2hVvyaz76wPh9iYyoD7/g2Fdr5gzXsi3Ygg129BbGey6SIvp3k=
X-Received: by 2002:a05:600c:c166:b0:4a7:9006:b176 with SMTP id 5b1f17b1804b1-4bd936b5204mr71988265e9.7.1797456444689;
        Wed, 16 Dec 2026 13:27:24 -0800 (PST)
Received: from foxbook (bfj121.neoplus.adsl.tpnet.pl. [83.28.47.121])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8970ee8bsm180008305e9.1.2026.12.16.13.27.23
        (version=TLS1_2 cipher=AES128-SHA bits=128/128);
        Wed, 16 Dec 2026 13:27:23 -0800 (PST)
Date: Wed, 16 Dec 2026 22:27:32 +0100
From: Michal Pecio <michal.pecio@gmail.com>
To: sashal@kernel.org, stable@vger.kernel.org
Cc: gregkh@linuxfoundation.org, mathias.nyman@linux.intel.com,
 oneukum@suse.com
Subject: Re: [PATCH 6.18.y 1/8] xhci: use BIT macro
Message-ID: <20261216222732.642c5a68.michal.pecio@gmail.com>
In-Reply-To: <20261216004342.1174380-1-sashal@kernel.org>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

> From: Oliver Neukum <oneukum@suse.com>
> 
> [ Upstream commit abe93f27cdd7838007703ff02d0c5f7fc0e5d7f6 ]
> 
> We have the macro. Use it.
> 
> Signed-off-by: Oliver Neukum <oneukum@suse.com>
> Signed-off-by: Mathias Nyman <mathias.nyman@linux.intel.com>
> Link: https://patch.msgid.link/20260402131342.2628648-2-mathias.nyman@linux.intel.com
> Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
> Stable-dep-of: 3a8ea89f0189 ("xhci: fix NULL pointer dereference of rhub_port in xhci_urb_enqueue()")
> Signed-off-by: Sasha Levin <sashal@kernel.org>

How does this meet stable rules?

And the rest of this series is the EP_DROP_PENDING stuff with
(partial) bugfixes to it, which has just received yet another
regression report last week.

And I learned about the whole deal due to to an email about one
further patch (for a bug in this exact commit) queued for 6.18.

I think that's a bit excessive.

Regards,
Michal
