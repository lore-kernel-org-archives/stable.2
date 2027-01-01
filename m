Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798836146;
	b=bvgPwcOABuV8licTMrXGT7loAK/Uc9GC99dbIL24rJAlAS5VITar1ahd/m0GgGAJSrDi
	 eS2bzrxWDzWbnbdlKSDazulZKeGIDJ8/wi3frL0rW6zoDlRVTY6b9JvRse5RpbZx1as/2
	 RXkTJIl+xncutFOgdZhUFJnlK4FUDSMWeCAdU4LI6Knt8Os1nXbSLSaobnwEn4PBuPbah
	 Vd5H4vyu8Q2JneI45Ct9YW5yeCoIjvuVEvQhWfufXx/HtngQ1SDKH5YFBui309flLlUxd
	 s2gxeBFcfjxU+PJU80DxLWBZrzB5PTjjbzuVYRY8/cJMyOKf/JZMxuORHhYOlBswmIA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798836146;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=AUJolgaQRyGQdRKYBi8mDrUIjOfnNfr+rMIw5Pi+Th4=;
	b=z6TYdB1F+8An7UmwtXi5Kss1fO4/+T3N3I8f691+Cw63DmuN0+R7Hm8Aknt702rdV7ye
	 CUSkzBGQPzH2mfVdDe2Oyt0ckyG/KQ5EVD7400/1c1ns1K+e+JRgUsyz91W3TgkFH2rSI
	 4aAZ9qSCaPXPV/LI7sMvcfwpzOObIv3eGd9WzqSl+QryZE6eXQ5wwDjVgP4KIvdaizZI1
	 N3iDmYEZv1+qhe8R/wgbEAnHMerEOywgGB/D7hAZ9CvrtJ+PrCi9A/thlDW/MbU4ZchGg
	 jSYlOwaYmncaScFuvEfz53o2WwSSiX6nGehuE3E0uVqwH4BHHhdGgCmpeBxdMCT8Dlg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=anyfinetworks.com;
	spf=pass smtp.mailfrom=anyfinetworks.com;
	dkim=pass header.d=anyfinetworks.com header.i=@anyfinetworks.com header.a=rsa-sha256 header.s=google header.b=gQkPGBE6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.181
Received: from mail-vk1-f181.google.com (mail-vk1-f181.google.com [209.85.221.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A49F606A31F
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 20:42:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A49F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=anyfinetworks.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=anyfinetworks.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=anyfinetworks.com header.i=@anyfinetworks.com header.a=rsa-sha256 header.s=google header.b=gQkPGBE6
Received: by mail-vk1-f181.google.com with SMTP id 71dfb90a1353d-5f1da282e4cso6447806e0c.0
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 12:42:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798836145; cv=none;
        d=google.com; s=arc-20260327;
        b=RVW1rr5hranrwCh1tik+iqUSXYRNoeZ64PBtaIM4mc95myOccVIpHfFChsLJekMCbC
         7D6rIoGfq/stq3oL+r/gwkEf8ynu4yOsQ0lY4KPNxrKClUf8qMmip2awDVs69I44qndu
         MSd7BVOuJh7xaSi2hb4+3uoNJK2ZW4tYdTquSko3rBsNlTqfC1oOBXNSeInvzzrNfoTF
         N0zF40QzbqHv9cojRXaB7wxxM256w3zM11k5VgDSNeGTNwUmX9mct2F4jCvsd9Mg+NLU
         8Kgop24oeqeOevdR5VW9EZIngJPQcUbryFM6QwODqUxoY/xqgb+0aPncaZ/Cft4W6IPM
         IyMw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=AUJolgaQRyGQdRKYBi8mDrUIjOfnNfr+rMIw5Pi+Th4=;
        fh=II/yIEFM7xlevanYvcNFCCcivS5WXIZ5TTZeJ9sB7A8=;
        b=akyXqMmvxwVD2cQC1ZDDGQMBYj2PDoQtykWm1igJGCL2jI9nBSSkcTq0mnFhw+XBEv
         VIrat1OVsHlS0TU8Bq93nYtQvOW4dPMNSGJGiPtMCEy8pyPcMbm7uvzog1AlbX4lJGNg
         7bwo+IrHct3r/mXOXALW7uOVKUjNf9uWIORbe89bAkzbnJa2ti2TIHpwCm441z/Xiqt+
         7jO0PfgbxmbS6oMj457Ywj72hBLxqerK7LzGK+FzYoK1PP9Q5lT/7bQH/zhO9W4uORIr
         cvMQxrtT26sKIIY2xd7Y+4esGbIwbXjEYBYogScx3kQx6GsXRUpzg2Qc/i62ylaCbbLq
         QDlg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=anyfinetworks.com; s=google; t=1798836145; x=1799440945; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=AUJolgaQRyGQdRKYBi8mDrUIjOfnNfr+rMIw5Pi+Th4=;
        b=gQkPGBE6I5obm4i59a23w0SjqLdv0mcY+dLjS3A8w0OprHcFt7WLMKBNnLG1Qbn5BT
         miLy6CEIoJTW5xFP1ToXn+82/x3skG1L9HRByZ8bAWe/Vy6svRum6gZ0v5RW2xQFJfV8
         1vZlfIHrpzPs35NJEz6Xydd5GVBFM3ierq4kB18KLAb7Y3R3tZCxR/1GEO0s2+arTGNc
         3pNTx6qWSlp7nx/niC5PlJ4xZ+HzXrzNuqbSQOBczHR0/fTbQLsJNzzWonDYgM65BqAL
         r0y6rVIa5Qh3xu2DXPHFKeWzaUwEID9XDLnxEFvdKZ/qjnduSvW4q3NZLHPBkw7zfkvi
         17ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798836145; x=1799440945;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AUJolgaQRyGQdRKYBi8mDrUIjOfnNfr+rMIw5Pi+Th4=;
        b=y6sxnl2xyhFFPQg5fosNWAku1cz/8pFVoEdmzuucJNnXD0LGsSpwYWUQz01wDfs1yK
         C/8T5PsqCAPo4KLBT6pN5s/SJS/RqMe6ump7yi0R2Fhtnw74+mQFAY4efZShHTkB8/FK
         sSJWMC2+T8BRLjUA6GrtuAOJ3/gQxmIsg3+aCBvMLngDMB9Q65VJBwBAKDVaHiUzuK/d
         UNlMrhrkPj4WVP3XAUjBQ1JFU27DU7z1aSN3j5/wm0Knhs0AySMd9xC57ZKQqotmFzfe
         nQP1BDcdsF0dzeMqBNNMK4cdCn3o1XA7SLMqVdk9AfuE4mLUh5IWYgAfQ08GKKpenLGW
         LqRQ==
X-Forwarded-Encrypted: i=1; AL+hErF0k8N71/WDsQUZbp3zVKrPOPMwesUOzxOyMf4E9EkR+EqvEx4NczOgBZPEK8k5L9zSH6JaUcI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFptOpNKe56gdVA8xOPrN0vmNub88eocEl7hJbxK0oFZ8ZVfqN5
	x8l6eH7+UEZ5qJ5/+1Hd9LkFnFDkp8T7HTRwHhve40hTXLUAj3sbpQNX/yt5XmVGDk+Yv+KeQPL
	F/McCVd7keM5e2MHkwIKsj6dsb9wWX2SEIkHKAXFM1A==
X-Gm-Gg: AZFdTZc59iEMCivzwFJeV/nSfGX34SHU8KpxX9tBm61cFVuaj6gAhlAHgpHbwXyJ+WZ
	7ApxYXIhMZwjKP+XOZFaGWJA+TvpnA1yDa8KAPjoPI2MvEbfSiirPB4ALZHwSmOQRCE+98Vd3tI
	U+EjrAZ28z69q/mofT+yffLTH2jQoRiWsPe8rYu05SdGgYEUsarclAbhdhHi57n8c2k9w05GHQV
	enUDqlp77L01FsV9eTpkyvfqoNuP5J8nnCjyYBFefqraupJ6z0/3lf+oc60sghTN1iUzoyZbycv
	IaRWu2KaE0GELMOXpc+PDQAYRVZBHtNnhjZgWgQXc8e63vhMXMpQpGIManwf8HurTD91R5CasNH
	0kfBh7C9P0x16IvEin4H3brkQwger0VzEBs/gMcYgLTTbXeqRPFXR+bPMmw==
X-Received: by 2002:a05:6122:45b:b0:5f0:2b3a:3882 with SMTP id
 71dfb90a1353d-5f1f2416877mr4908233e0c.3.1798836145648; Fri, 01 Jan 2027
 12:42:25 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261229193312.1130089-1-utkuerol71@gmail.com> <20261229194206.1132404-1-utkuerol71@gmail.com>
In-Reply-To: <20261229194206.1132404-1-utkuerol71@gmail.com>
From: Johan Almbladh <johan.almbladh@anyfinetworks.com>
Date: Fri, 1 Jan 2027 21:42:14 +0100
X-Gm-Features: Aa3M54r31mamS4WQqnbQtvqQeZ7dvYDqhEPpxLVtrdI8EgjhsWNJ_VaczyHbII8
Message-ID: <CAM1=_QT8HVW4yBncPb5TfQ76tsw5S2T5kEyYvOF6CBfUVa6w3A@mail.gmail.com>
Subject: Re: [PATCH bpf v2] mips, bpf: Do not count a NULL-slot tail call in
 the MIPS32 JIT
To: Utku Erol <utkuerol71@gmail.com>
Cc: ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org, eddyz87@gmail.com, 
	memxor@gmail.com, paulburton@kernel.org, tsbogend@alpha.franken.de, 
	martin.lau@linux.dev, song@kernel.org, yonghong.song@linux.dev, 
	jolsa@kernel.org, emil@etsalapatis.com, ihor.solodrai@linux.dev, 
	bpf@vger.kernel.org, linux-mips@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 29, 2026 at 9:59=E2=80=AFPM Utku Erol <utkuerol71@gmail.com> wr=
ote:
>
> emit_tail_call() decrements the tail call counter and writes it back
> before it checks whether the target slot is populated, so a tail call to
> an empty slot still consumes one of MAX_TAIL_CALL_CNT.  The interpreter
> checks the limit first but only counts a tail call once the target
> program is known to be non-NULL (see commit 3733f4be2870 ("bpf: Do not
> increment tailcall count when prog is NULL")).
>
> As a result, after MAX_TAIL_CALL_CNT (33) tail calls to empty slots the
> JIT refuses a subsequent valid tail call that the interpreter still runs.
> After 32 of them both still run it.
>
> Keep the decremented counter in a register and write it back only once
> the target program is known to be non-NULL, so the counter matches the
> interpreter.  Load the program pointer into the other temporary so that
> the counter does not have to be read again.  The same problem was fixed
> in the s390 JIT in commit e4094d56c559 ("s390/bpf: Do not increment
> tailcall count when prog is NULL") and in the powerpc64 JIT in
> commit 521bd39d9d28 ("powerpc64/bpf: do not increment tailcall count
> when prog is NULL").

The 32-bit and 64-bit patches appear to address exactly the same
issue, but have different commit message titles and descriptions.
Could you submit them as a single patch series and use consistent
wording? This would make it clear that they are two
architecture-specific fixes for the same underlying bug.

Thanks,
Johan
