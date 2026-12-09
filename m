Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796789686;
	b=kj2VOQG1C+ZX1GpaTZrPlDOkGQPnj9BhGaOfsejHq5dczm7lZslcjksXRpvyRpMwFNXN
	 3FWxv/izfoWvGPXk0YL6PNal/LOvyPXJyNMpQC+jpvGcvj7whLx7hOCv7gpMdbQJYXpGh
	 +3UwwHFFxJUiMuBMD7LAR9Jm1r+hQToaVbrMWalJZH/2t00kMqZdYPuMZ+NKXYJKGr6cl
	 TH/L0s6aOzAgkZDgpnTzAZ+gv5jNm64jgeXirpxV7BhSLAsLQPIJorJMXv7pKxk4pafAL
	 XRTTfSJZr7wHQu2KlPVy+dJJkPhaZWd5QAsM10oqN6UkE3/ZEhcnmc98i5w36GXp0Ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796789686;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=CUHMWalWg+z3LFlRMgMNDFIRFZpuWM0LY0cK4oQmgHQ=;
	b=djsf8rw8nEKatyw1YuDDLexFdtl10/oL6WCR4gM303LIun10DbQdOkkGZgZ0/mKHIHqw
	 M0Y8P2/CrpVAnY+hZHUR80DUFgWFv7T9RPVOdAQz7h0O3jBdi4KgNiP4XilqlaunL9tjU
	 7ItPwYjTgA4YyNd86QXxnI2FBcYLo/zKk6WHD4yvMUBHH+Oz4BNy8laO371pkRrSJOwgf
	 meOKr1+98lVnpwo60J6QGmCvsPqr5WJvJ6Vu4gluKndIvbmH6bI+gCDJNTzUqK7BnrKVK
	 IReqOV2pBa0m0lsKSFyEUTr1L0NT7uWcqBTA845xXzU5XgkZqlxtoV7tbwHJWdzX7TQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sifive.com;
	spf=pass smtp.mailfrom=sifive.com;
	dkim=pass header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=dKVSxp+K;
	arc=none smtp.remote-ip=209.85.215.181
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 138D1606A333
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 04:14:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 138D1606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=sifive.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sifive.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=dKVSxp+K
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-ce175672d40so121058a12.0
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 20:14:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sifive.com; s=google; t=1796789684; x=1797394484; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=CUHMWalWg+z3LFlRMgMNDFIRFZpuWM0LY0cK4oQmgHQ=;
        b=dKVSxp+KxNQGnHvZL62i7JZySLhBzc8xT0BSeXf+0Y+SSgaPrqs3y3mzc7WzSziAZP
         UO2dbpEjZSEswHtQFwPtqQ+K26SD7BQssa4tmr303AuWb05aCIeb3MT7m33YUtE/2CW8
         wfEvHiHrlyKj2JQ9j/OH/OsyEEJBmvVnd5z/G27YrquSEnEMYu1p+sU80BV0k/Y73u47
         ELDQ3FINRVygF93uFyRWVH/g60X5oIl6soFXyjNlmzx204rlmqVpT/g6zKFA4iqshtO/
         C4FHr6T9InvNjirIHRXIYUQ+JlPigLAkixBfC8768XlLbxtoniBkmrsBpRXFuggLrFTx
         pcUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796789684; x=1797394484;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CUHMWalWg+z3LFlRMgMNDFIRFZpuWM0LY0cK4oQmgHQ=;
        b=ChwAm1sF/YVY1NzyCqnJ0bB3OHL3w88OoSMTBOuy0VnHzLpO89qNZWP402ISzwTg8g
         0mIJPJPF5D2HCxwcwnhMVgMCZYyzDnrs5D1LEL8I7kw6QBkdoy2+2OIdvfWFSlLiLyUL
         1nyFWI1UNyf/P/6fpf28HJgXOUtfQ1Ls6IEyLEmU8JazSyrzvlmX3TgmltXnVzznnJ6C
         C7yb9yYfaM2/oHxJ5XSkCNtKIqZ3kml02S20cAcf/Ur8vM/RuuthkvtFoabITI54ZXq5
         M2UAbXctt3hoyCaLe96wOHSpRYzyfZpDh35wEALANGFqL53iCUpQW+/MkD02Pdn5pDdA
         8QZg==
X-Forwarded-Encrypted: i=1; AL+hErHD5h3rdqvpUp6w0osZzszAaV0og1p6XGRw8k72UGuIc3CIHbQDv84sWQkZ+HkAWRQ7E1by+NI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEn0uagV3LsZHFdZYcdypmaQvIKlGY5Z6UBbJxsaQnLmighIs0M
	NfIaeMuPuGxXERRzzqLqdr1gwx/DQm+u7lZSDV8rSqEcijz5qT7500+xe5uuDxlXe3g=
X-Gm-Gg: AZFdTZf6wuyH+wOg2gK/ILmGItnewLe9r6f0Bm0m3u8E1++1NGMaBpWU/yj52+qjQq2
	Sf0HFQ/FYGoRWmtNu0YSMh8fXTVufZx4bvIbDLflYR3aTJNDaao/qhmRonr9Z0KITZ5vRuULA+Z
	79SJZy1MPZ3m+bt9VR+Cn1ZU6QMvj9b+QtVUes+l3pUl0TqpIPmYRveNgZSD8/FYzcE2aHko8G9
	WFyu0p4pA1wDK9Yt+uK/U7+QbQaIO4JpZgvHTgvt5BqNvL46wo8OXdcVgzZMRAchQqN8GAtSs6z
	VFMI5X0+dodkJQuJ0+LZxn4RlYBLICW62vEc8lJqEzDL7KdMT27wGxEILAivNbdxeLOE8JAkGSX
	wbDGO1dNiXE5JTPcmUbglJKuPw9QT3X8CwQJ/yjpxcm3izr0M5bxUk40TM0IIx8xnLx9vaQ2rTf
	wHnCvdmALa/Zx1Wr7b8GsYsJ/ZRKVNf+grX6LwuIdYb3wcfMW8qUkjPryG2Rnc5PZjpn1emMydE
	amoFngPba0fGI4SMrS0tDCya0r0/cSFem9EbFIrXWWGGQYExF1iMGMI9M6rnkagia+nwnMWAetl
	thtF+48ivYR7kiY29GeIjxUdk+Znnwex0VAubVxtasY3
X-Received: by 2002:a17:90b:3848:b0:3b3:a1fc:136e with SMTP id 98e67ed59e1d1-3b86f378f89mr1826906a91.58.1796789684278;
        Tue, 08 Dec 2026 20:14:44 -0800 (PST)
Received: from lliang-1876.localdomain ([136.226.240.166])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8848218c8sm147794a91.2.2026.12.08.20.14.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 20:14:43 -0800 (PST)
Date: Wed, 9 Dec 2026 12:14:38 +0800
From: Leo Liang <leo.liang@sifive.com>
To: James Hilliard <james.hilliard1@gmail.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	Ilpo =?iso-8859-1?Q?J=E4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Raul E Rangel <rrangel@chromium.org>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	linux-serial@vger.kernel.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v4] serial: 8250_dw: preserve BUSY-safe fractional
 divisor programming
Message-ID: <axjVrjG9_njPxGfJ@lliang-1876.localdomain>
References: <20261027-submit-serial-8250-dw-divisor-v1-v4-1-41714a75e15a@gmail.com>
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
In-Reply-To: <20261027-submit-serial-8250-dw-divisor-v1-v4-1-41714a75e15a@gmail.com>

On Tue, Oct 27, 2026 at 11:10:57AM -0600, James Hilliard wrote:
> dw8250_probe() installs a divisor setter that makes the UART idle and
> checks DLAB before writing DLL and DLH. When dw8250_setup_port() detects
> fractional-divisor support, it replaces that setter with the library's
> callback. The replacement writes DLF and uses serial8250_do_set_divisor(),
> bypassing the divisor setter's idle sequence and DLAB readback.
> 
> If the LCR update fails to set DLAB, the subsequent divisor writes can
> reach TX and IER instead of DLL and DLH.
> 
> Expose the library's fractional-divisor calculation and DLF write as
> shared helpers. Install the BUSY-safe setter after hardware discovery and
> use the shared DLF helper to program the fractional field only after DLAB
> has been confirmed, alongside DLL and DLH. Keep fractional-divisor
> detection and calculator selection in the library, preserving the core
> calculation for integer-only ports. Let the shared DLF setter check for
> fractional-divisor support so callers can use it for either kind of port.
> 
> Fixes: a7b9ce39fbe4 ("serial: 8250_dw: Ensure BUSY is deasserted")
> Cc: stable@vger.kernel.org
> Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
> ---
> Changes in v4:
> - Leave fractional-divisor calculator selection in dwlib, removing the
>   platform driver's DLF capability check and getter assignment.
> - Preserve dwlib's existing getter callback through a static wrapper
>   around the shared calculator, as requested by Andy.
> - Link to v3: https://patch.msgid.link/20261026-submit-serial-8250-dw-divisor-v1-v3-1-7dbd194e1f38@gmail.com
> 
> Changes in v3:
> - Move the fractional-divisor support check into the shared DLF setter,
>   allowing the BUSY-safe platform setter to call it directly, as requested
>   by Ilpo.
> - Rebase onto current tty-next.
> - Link to v2: https://lore.kernel.org/r/20261024-submit-serial-8250-dw-divisor-v1-v2-1-032ca5338359@gmail.com
> 
> Changes in v2:
> - Share the fractional-divisor calculation and DLF write through exported
>   dwlib helpers, and use them in the platform driver as requested by Andy.
> - Select the fractional calculator only when DLF is implemented, preserving
>   the existing core calculation for integer-only ports.
> - Link to v1: https://lore.kernel.org/r/20261023-submit-serial-8250-dw-divisor-v1-v1-1-f452d4bb1b1f@gmail.com
> 
> Previously included in the DMA cancellation series v4:
> https://lore.kernel.org/r/20261023-submit-serial-8250-dma-cancel-v1-v4-0-e759de1839de@gmail.com
> 
> Changes in DMA cancellation v4:
> - Keep DesignWare's BUSY-safe divisor setter after fractional-divisor
>   discovery, writing DLF and DLL/DLH only after confirming DLAB.
> - Link to v3: https://patch.msgid.link/20261023-submit-serial-8250-dma-cancel-v1-v3-0-d78f9e4c4932@gmail.com
> ---
>  drivers/tty/serial/8250/8250_dw.c    |  5 ++++-
>  drivers/tty/serial/8250/8250_dwlib.c | 24 +++++++++++++++++++++---
>  drivers/tty/serial/8250/8250_dwlib.h |  2 ++
>  3 files changed, 27 insertions(+), 4 deletions(-)

Tested with HiFive Premier P550 board.

Tested-by: Leo Yu-Chi Liang <leo.liang@sifive.com>
