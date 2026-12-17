Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797534684;
	b=WRM6UaCMuqsHapYle4O/8vGmm54k3XTucYAHUKO44ysIkWxZG1l7XeXYOKzcBuRPPkwk
	 0qESHT7tMo1dwmoweBzIx5RhWfqhhABdP1jrSJqrw9S21H3AudS8eSsSfErzTa2xyx5ey
	 BuK5NA8P26udmHIi1Cr1FXvRMxtjL+0X7Kurbf2VAA9Gbinn4i+sF5OC60ZryRT+EhhIn
	 zWlSw/OI0ZnwGyRfYcmwn7A9Ytk4bBP7A0njIC/ESBPNPpsk5ghb1hce788WZzHcWW7Ag
	 93gZcgZIaFPU9M5ySta4uUEtDSIywfKDmVQweTcXjMexIBQszvI5GzZ44+TqKeSkK7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797534684;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=GnYbrzrrEaBaG1ncpwg4UM9WG1c8G2vWyNkv8RjpbUc=;
	b=p6/bPXqon+Caes10xOKgZGyiOejv81d1LsdC/M8F5JAJ2FPW4fkE9g5nnWcxZB0nXHXq
	 81BOojD/3fQWAG1mbOw3V+sQVmm+ALnE7xExZP1Z03H4hwS6OXxq4mwj693lCLFkHAKeC
	 YW9B/1/Kopm5Izv4S00HSya9D+tIqHUx66ZD3qxhGwDkVBCcTHSSBPdYjRd3Y1OfBOolQ
	 ZepPEOa8DW/T09yb2CXNdRNchSmwNlLadDW1k4iqdygl6wpSlBiTT1uqOSqw+UAxMZfnw
	 4jC5wg4/qzb+NwTMdvujspYNCU/OzXg1Q6FluEEofF5t1b0jAOrCX4b1zRwDIyClf3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kjs4tzAp;
	arc=none smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BDE2606A32C
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 19:11:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BDE2606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kjs4tzAp
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8e44359a6c7so520313b3a.0
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 11:11:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797534683; x=1798139483; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GnYbrzrrEaBaG1ncpwg4UM9WG1c8G2vWyNkv8RjpbUc=;
        b=kjs4tzApO8vFe+R/UB8U0q27y03LnXr/w79hWvTDFWDdPgV5+gMzOTNviyt0A87k/K
         UyRghsJq9b3FS81DVJMbDEZLddJD3SZf+Fmk3sA4HRDaYf7PC4kj4tFsvYv2zGGgbN5k
         kE7Q/6BqkFUiG16FASPKONVApX5tS+oeT+CN6Ah0pJUk+8Q2OH95tEAJ2GuS3P+T18Us
         qZDVxD5HJKMUXyCIn1hS40QJyBTf5p6b+ThBjIiNh8mbb1XN6sF/CUlIuT1maobbYNvR
         0+OJofs2s38OKU8URHPHSmYVyV6qiOnh6KPn/aUJMr5nyqXTHGuHQCL40/YRRw5o+VVE
         6XYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797534683; x=1798139483;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GnYbrzrrEaBaG1ncpwg4UM9WG1c8G2vWyNkv8RjpbUc=;
        b=SmQli0NLz5kT6wxms0BzHrK9qIQqd+Zglixpyq5khTjnTrJp3ymuj6CzE59mp73ZUd
         yUPs5qlkdimDoMELy3PKHQcR0+7zsCc7mCHtBPQxiWX7wNfoSpzaFThXgRplr6OExOs6
         2dAocSzzn+q7bqMChHpNF1reU8iyaSzKJnBu0ylWSS+lAxt8xFTk6tTCMaoWbPd8Nnqv
         jbs7hZE2RNkXwLcoUsXHuuiLz/N2LoM/0IOBIKF4Nv/2WTqVmc21sNT98NBDGCuilP0V
         ts63yJ7MpPtLX5p8rWFfQPWsPkHHp4Qdhi86wbImOuojsc8RC/+E/efyk4HyzuxQ7jmk
         6nYg==
X-Forwarded-Encrypted: i=1; AL+hErFcvEWjvO9s4H1z/CYu7zRtcxuXYugIB0kgk8/bVnQlGe+6bwmmZMFood0N3Q7dHMwLr+B9UEA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFNBwlIxW9s2rt721mK4qZ0DYuWwVGPEqHnbBHm0V4XPWLxQa9y
	SZPMG2KewIOn5NQ2bVpsPwvwHzvcoyO8HfXVm5pmQiutuTA/tciGhTzk
X-Gm-Gg: AZFdTZclY2fZUvdOMM0TTFhOfo79tYoUE00E+K0HTJ7quUYQhmVNd7trqpZniPf2CZq
	EWboazx+OYr4zDJ64a/zlHR6DBmvWF/LmMtcPdS8Z6c4Qm/18GDrh10+9TYDCquIP+nVaS1jGSe
	8zIOzPCdQ/xqSZYNzHPrLMeLyU6ngKn7htcCn+kLysIQ7YHVJSyDCZGi5HMy2Dphz9sSO0B6DCo
	5+W06HFCW16H37FRZaUZud+2cpX1G7fYXqs4SNE041cVSJN0CKMHGLMtDJ7qWywm1ets4U518EI
	HUnGnvz9xQaUo63Ozr6eVXpLV8jBfGDmUnU8PO2l/smBzSW+8NztieNmgr4fGcZOc0fybuFA2JX
	eHLVkwyJQGuqmt1Iy6wPeWPah6YgcG9MfFd7J1PwDh9ip9FwzQOip82E3KOvQ2A5eLe6sbE/k4U
	LCDUQ40ug768xY3nv+PPLmwCR0pDail52xEgGmJ5mr1UvTRsLXmniZCvV3bKho/6ixN3Jj+b/n2
	VSlta5dWI7ecYj0RrrvHB8zq5+EJd7Zol/mMMlglHDkaCup1eV3ANxm1AeM6VaeMgW6Mz4egD4h
	4hiFADS5OF/RSneD6G2KZlkQhxg6K5xrfrlFDFlBELwsO8DuAlCVXQaZvlEvfCxOnxGlqFL0D1w
	Sb0k5Bgrc14AxqiVVkQWByfAv3oFX
X-Received: by 2002:a05:6a00:4fc8:b0:8e4:dc51:fbe6 with SMTP id d2e1a72fcca58-8f210636f51mr2305261b3a.37.1797534683315;
        Thu, 17 Dec 2026 11:11:23 -0800 (PST)
Received: from localhost.localdomain ([112.158.192.173])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7970363csm9143442b3a.10.2026.12.17.11.11.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 11:11:22 -0800 (PST)
From: Hyeonjun Hong <hyeonjunhong330@gmail.com>
To: =?UTF-8?q?Niklas=20S=C3=B6derlund?= <niklas.soderlund@ragnatech.se>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>,
	linux-media@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH 2/2] media: rcar-isp: Fail buffer preparation if the ConfigDMA buffer is full
Date: Fri, 18 Dec 2026 04:10:56 +0900
Message-Id: <20261217191056.3522347-1-hyeonjunhong330@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261202170606.GL3157946@ragnatech.se>
References: <20261202170606.GL3157946@ragnatech.se>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Niklas,

Sorry for the slow reply.

On 2026-12-02 18:06:06 +0100, Niklas Söderlund wrote:
> If we can't think of something smarter I think this. Or do option (a)
> and switch the writer callback to void to make it clear the return value
> is not used.

I'll go with option (a) and make the write() callback return void.

v2 will be three patches:

1/3 account for the header in the bounds check, with named constants
2/3 use the same constants in core.c (a pair is 8 bytes)
3/3 keep counting in the writer once the buffer is full, fail
    risp_io_params_buffer_prepare() with -ENOMEM if the count is above
    the maximum, and change rppx1_reg_write to return void

I don't have a board. 3/3 is build tested and checked with a userspace
model of the writer and prepare path only, and I'll say so in the
patch.

If you think of something smarter for the handlers, I'm happy to rework
3/3.

Thanks,
Hyeonjun
