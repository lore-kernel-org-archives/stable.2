Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796054570;
	b=htNvAgFn3Xx4gTDsarLORkH4cHAE0xkAbVenzED0wHZq7bORc8XO+0+vXcQh3gdakmZr
	 3vCw4JCz2RiU4d1cYduhxoEiLwusYczp3gOrG6n1h59oTPYR9UxKgjDmPQjoiUpMzm4hv
	 Lpw4AydbzFXc9KbbvBQV4xTcGI+OcKfs/v8ovk3QYEVjvyetOmWk98p/PUggcYPyGcw5t
	 iw4EKDAzGuquuiChCpafW9TM4XKYbYlTf/zlahZKcZ34RKJ1gtEcVbmGuAZBGeYXI1rXv
	 J3a1EO/6HGFRX97GpdaV0fliDlmYl9fCs6jd9CLn/+E8ZIwVHCix8+fLE7joL/Y98tg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796054570;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=P1kNbJ5ndPmVR2x2BRSyzqnCMd3r3/8BRwUq2NOh7Aw=;
	b=us5DO54NjZjEplG4Bv7E53OSjKeC1BrhGjlN6HAmnSLLuJd9rxAo1vJgtbNxoq2I1dzs
	 p3LCPZ3TN/8LF1loUETjxGh9kY8R2LDu2x7xJbgtXRhXnHv95XmmiHqq7AThstzZ+SO2S
	 8djFqmKePwfwDHRcrV8UwYp/MqqCLepEV1ndsS9kB+QzZl/DXB54iD20ad1ZiJZFYkg7O
	 o0r21xFKxT9Yl1QnryAy/CtWLOaqHr2lwJcrOzrGvJYxTNf7WbejtJP4dlJp5uZjc6GWa
	 6SE2V9DbsZciUhdLIxisiR34OjbeG2fUHkdiRWt5gXAQD786NduMOK+4WLbW4HZ/WTg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E1ymNvtz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.48
Received: from mail-qv1-f48.google.com (mail-qv1-f48.google.com [209.85.219.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14388606A325
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 16:02:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14388606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E1ymNvtz
Received: by mail-qv1-f48.google.com with SMTP id 6a1803df08f44-92123f02faeso113913676d6.1
        for <stable@vger.kernel.org>; Mon, 30 Nov 2026 08:02:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796054569; cv=none;
        d=google.com; s=arc-20260327;
        b=fKTcFVojJEhHUDs7vB0VOsc+bw2hDdNWQbPs19yUa5/2Lm3s7gxWD5XDazAZFj15Fs
         YM+CXdaaE68jIkbErLKvqVxHHb0QLz/IhO5tdKhhMWGTEcN2Sq1AsElO56Zk5O4FupEy
         IOSUIBxB65OvJ0oaoVE+g2qoUecUeHE3Vl9npQcRZ+v8BmZf9GEpX7jpc8VMdwfCKazz
         QmfycSr9M04ujIyilzFck0re3AyHvASAEPggyIrQGOlnhuOiw9zHALpSMnoG5eqDVOnU
         TdNihmWB7Uxx0T6ZOAIE/szADZZDJBzGOQu3Kc9LeQ02Gf6iQBZvmStrtCmlxCMJEnhG
         Ab9w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=P1kNbJ5ndPmVR2x2BRSyzqnCMd3r3/8BRwUq2NOh7Aw=;
        fh=B1WD3wEDZrl0uL0CAEPSfIHZbtfMKdRyJFdBT5O6RhA=;
        b=cv1vLKtxjGgUUggGiDqKBRqXTSiXXTkbmPlmHsaIt0ogtVXsIzyiZOoJSrOyzvPsZl
         IkinVsuV7tQGAYz65PI2QLZstHxWSjDmOd8SU+ztKoLjoq41ES+VIYdjFBn0m/Ihb2Al
         qoi+LC7owrq/uplpMk6rWphkZjBuKnQxOlXON5v67EfZUZAOMIfdLW6RkVylyUzF3qRk
         F7bIAG5niONjKUl8yanA4pFBvFhUrMxsmoVh3y1oMxM2J7FqnvC63PL3M/UiZLPeJHRv
         Kq7wbmJkz/m21GSt5JM/LAfEnqFdJiUNemAwA/bPiphdmXuVvE1vMqQCxoWrcca6KZX2
         PTwA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796054569; x=1796659369; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=P1kNbJ5ndPmVR2x2BRSyzqnCMd3r3/8BRwUq2NOh7Aw=;
        b=E1ymNvtzBhem4sTQABmJZxe5PcRUdUCfwLXUaVdd3/M4g9GV2P+H9btqqyItoivZ2w
         fwEBj7Q/4XtLqgoBKV8EAnHX0dAG/gF22scrKgK1H6Y6n6ATdbbD8JaKZw/RRyDScOaO
         tOjCIm0RDI7686qsfrGM+IWE7JN4pvPBPYmY5TEx3hBkw3sIr19LvY1wYTW6ecdTiEmy
         uP1ndPLnuzlTAqNNBVQDPmkx8GE8HYHgkdxC9VWI0UuISU5Mrwwk1rDZ7j86NApvN6Cj
         H7sC7oXGCog1r7doZJs30zwDgDaRZ1YSUT4PyWUljJNuVO9vmQ3ds3S+Hh/HD8z59vdA
         gJLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796054569; x=1796659369;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=P1kNbJ5ndPmVR2x2BRSyzqnCMd3r3/8BRwUq2NOh7Aw=;
        b=RqERikbtyyP+XB/sAfzZDhVq8XpCUfeOF/O+XhJnDUMZbQMh+vgxjTAqx1R45kpAGC
         3KDzhIBX4+biaJLBel076XGFdsGt2bfxJKkbGoLjfuaHKqozkipqmPBShlUSrc+eM+jE
         vuOQg61V1RrqGHahaUDLVRD/ceJ5Ya1qHoonbM3jphbjp/SoAWM6EZ9NE6RxRdcWFhHY
         x2uAF1mJ78yZxswdWnnccItcwY6oyi7eoKFMFTGZCtYpS5lLWoSOox4Myhr31CIZMvTu
         faMEUjRNUHY6tmP30SvQlM7OakGIGNIapRH06uOzcxPT/2Rz1zCHu87KBzHmSyGSKnPJ
         dEbQ==
X-Forwarded-Encrypted: i=1; AL+hErHHEuq8ooY+BuAySuu3tV4MW169UDxOaMU2/hm2XrHCa7362acz1FiOGlNhWfNZwnJW9K42oD8=@vger.kernel.org
X-Gm-Message-State: APuU4Z/AU1zmaj5yKRiyxYqUtuuSWyr1BDdhq5rEcc1on+u2KWsiKf+x
	eVq2mGNdxY3VMD7bkOWb2oifCTSgCZjPygSnQembkWf9C/T4OmabHNkIdr0Bp0PYVRso5nv3gG5
	JoBHcxcjavECq71QMljy0htOd79znOA4=
X-Gm-Gg: AZFdTZfRKbHP4LYpThLwqSQsO2MlEMg8V4YFgtXWMSzdsS8Nht/nkmoqCfJMOPxZhcK
	4IB51PNYQTKxqxtKOkXnWC2AbKcvHRY2KOtFco6fYKJkS9TcbSz2f5ERthYWFUezn/NfE1ssp65
	EZiPrqvE3fytBgqRrcRCFgzDwj9cX54ZCGr2CWlHIk3F+XRFNz4QtfC4mo6TwZVURwUTR9YdVza
	TGb7zOgMZh8SrlbBbk+O93IVZaK2Ee9mv4nO2I4qlKsRzFIaGPHNEyn6DceaosBnrkRKvBwEBI8
	eOJgQikaVoFswQKO2BasjrPXCoN64dV9dibl9f7nnY1ejgrbUecyOeDXdZZPIMbi6KDXDQEU3pR
	k56EI0apDVF5LYUw4GYF5m2gjVcl3fVgRLS2Zb/9U5JN+qS/jzihR/Uc3rO97V1rgW11E+fIHBa
	Eq5orO6DOYEiDwAQec8ywFWmKW8EUcb2uoxVQJgJ29dnJmL9/DVtCvmFCiMUNLOEwbrs6YarsiE
	b5KZypViY2y3Y6RdQQUZcvPA92UUaSBsw==
X-Received: by 2002:a05:6214:1d01:b0:91e:f8bb:bfff with SMTP id
 6a1803df08f44-92134a695bemr652232136d6.10.1796054568687; Mon, 30 Nov 2026
 08:02:48 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261127154157.3541-1-kaynak.oguzhan0@gmail.com> <aw1hCuLuy095Js8m@z790sl>
In-Reply-To: <aw1hCuLuy095Js8m@z790sl>
From: =?UTF-8?Q?O=C4=9Fuzhan_Kaynak?= <kaynak.oguzhan0@gmail.com>
Date: Mon, 30 Nov 2026 19:02:37 +0300
X-Gm-Features: Aa3M54oWbpDLGV3vUAHcABRWwH6rg_tViVGgpqPiFORa-nj37VFCC-tqVAlaE18
Message-ID: <CAAKAQ7LG8hws9tFJpyvxqhC06VOWvfMES+Vp+mDPV=uBkLWEfA@mail.gmail.com>
Subject: Re: [PATCH v2] ntb: ntb_tool: accept hexadecimal addresses in
 peer_mw_trans again
To: Koichiro Den <den@valinux.co.jp>
Cc: Jon Mason <jdmason@kudzu.us>, Dave Jiang <dave.jiang@intel.com>, 
	Allen Hubbe <allenbh@gmail.com>, ntb@lists.linux.dev, linux-kernel@vger.kernel.org, 
	regressions@lists.linux.dev, yangqixiao <yangqixiao@inspur.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Sun, Nov 30, 2026, Koichiro Den wrote:
> With v2, "0x1000:0x1000" now just clears the MW and returns success.
> Shouldn't that only happen when the whole size field really represents zero
> (e.g. "0x1000:0")?

Yes, the size is still parsed with %zu there, which stops at the 'x'.

> My first thought was to use kstrtou64(.., 0, ..) for both fields. But should
> "010" mean 8 or 10? Looking into it, it seems that "010:010" was (8, 8) before
> 21fbdc4d0b1e, is (10, 10) on mainline, and would be (8, 10) with v2.. :(
>
> I think the choice of base is the maintainer's call, but AFAIC it would be nice
> to document whichever rule we settle on.

Thanks, good catch. Unless Jon prefers otherwise, I'd use base 0 for both
fields in v3 (kstrtou64() for the address, kstrtoul() for the size): that
is what "%lli:%zi" did before 21fbdc4d0b1e, so "010:010" would be (8, 8)
again, and it matches every other number ntb_tool parses (kstrto*() with
base 0, or %lli). Trailing garbage would be rejected in both fields, so
"0x1000:0x1000" maps 0x1000 bytes and only a real zero unmaps, and I'd
document the rule next to the usage example at the top of ntb_tool.c.

I'll send v3 in a couple of days if there are no objections.

Best regards,
Oguzhan
