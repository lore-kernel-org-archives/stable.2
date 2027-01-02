Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798878837;
	b=1WUM5cdcRbUe0HmMNbjI/TygnFUHwErmek8hrEX/sY82PzAwEhBSaL++CxLj50QBA5Fm
	 cFiSqE4a80Q1Z9q5gIuT77fwTynhFLh0X79KpQA3nBW6ZMdRBqWStrJ4i3Iu/MRmRvupQ
	 n4v4b1raJ2+WxeukKUdnni9trWQ4z3j2gaOTfr3nxNaAB2AVIueMu+/hjqH35wt29+fNT
	 fOT1kNKso3qn9AfbcU2PVoBzEpMErkZj4tgLEYJ/M3QdRsuyoZ63p7xB5spl2bJB1YoNs
	 TV6+xD7UKaAfts/QAxcOcmLXd1LkSOd/OlNlO54orFahGYvFW//WxUBrANGFGbidOqQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798878837;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:MIME-Version:
	 In-Reply-To:References:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type;
	bh=enLn/lwEnb9yAwgVKkwd2gdW6XRtURqc4/yQCqEd/Jg=;
	b=Mg5kZJOi17LKTJ7UCOSUawJhYBMTxcVctBxeMiBtBSz/Zt8dzyfb7rGUmiawyehKR74m
	 7otmcag5rk3aTwexNAku2ROU/PZDDdFbLIk+aFXBUFT8bO9ZOWr77DV9RUKCXQmZG+9WK
	 Q/jkujkVX0byLCBV2kcnzoDZOaj7fv4dul5245U3ti0CXex9pU/xCN+q+Q8UwKQJcUDIA
	 J/83PQ8SAeASRB+5/sG+XpXXKWvD2lut1oNy6WG7U+kdknocxBcjAdVbIIEuhbfX2sz7b
	 k+0eumrqTpOJ2cObdqcNPzpKG6DRPMiyFgm3GtNmGIXHp+KLMW1L/wOfXUM1cJbnFcA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lKveoRnN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.43
Received: from mail-yx1-f43.google.com (mail-yx1-f43.google.com [74.125.224.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19548606A31F
	for <stable@vger.kernel.org>; Sat,  2 Jan 2027 08:33:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19548606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lKveoRnN
Received: by mail-yx1-f43.google.com with SMTP id 956f58d0204a3-682574db753so5151618d50.0
        for <stable@vger.kernel.org>; Sat, 02 Jan 2027 00:33:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798878836; cv=none;
        d=google.com; s=arc-20260327;
        b=KIP00z5+L79axBbrYq775LEPnLGig+zOkq43DI9+j3rp5CiEWXEfzaebHAvPkzzbWF
         gV8TEDpck9m/NcPEK6STgXJVEwQ/CQI5QWA4nHJ9DqrPNIrU8OG0GFly2OqCpUYBsm7a
         D3t3JTIsgBNnrQmDalPIey3eArdl466Dzs95SYhbtz9xqgvVUTixZjh/s7ZCtCn36qdd
         hcuM2zKtIM8HdeZV0d7X5bO57x+xe9uSi4fO5MqZ0aD5kE9IvGH5xAT+2NxwDYEqYZcf
         6Zsuac39rVgaZzchN4FuAREzU6NAjn5276EAhU0QBtneK2gPhzPHi4uUhGq7G/gVwX0l
         sUxg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=enLn/lwEnb9yAwgVKkwd2gdW6XRtURqc4/yQCqEd/Jg=;
        fh=91ulaPDI5YhiMokV6VseCFDPeWlguHMR5xj6TgoCa3U=;
        b=Ajq7yZgZe05Kj6WjEr0JKtKTr7lYfyZ6l0S1Y0EecogoIlk2VbMtsvitL6ATr2QVi4
         e44fUE9ckfjzkqdl6wsXs09NhaHz/QOFLE7FC44VtFFgLIo7dwIjd02Om9ZsuAhL0USO
         RmKPxSZAuh7N3QBfj9UAZHGz14SslTG5v8aHP7kz65cf3MkDaJLTVrAXtuyKLX3I9X6u
         ejoRCq5KnDuJmXxq9u+bVAH5HYU+f14PRr8ElPdo8x5WedSGXSy5QWRCSSTTMk77pt3A
         lVBKFVFI0L8alrWH1hC40oAg8bDMS/ZXmWSQ/hebhTikIZ1tjyX0ncM5N68Iw/JgT7VA
         YI9w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798878836; x=1799483636; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=enLn/lwEnb9yAwgVKkwd2gdW6XRtURqc4/yQCqEd/Jg=;
        b=lKveoRnNsB08QX/vl4YZXeQDZXOWwWGndK10toIdIcJHXAu5EdN3rm0yoDSKt/DthZ
         iQIW/OmchRLzYbvyP+Fp0OhPpyFmsMkG8j9XttOzrppT7tHhkBfvHhYQO1cU1bhzoboA
         JdlVKyK+ZfAD0kWwDcfWUU5R0oyb/pDUtq8p4exImLHA/WmLEGhuyMxlt6/9kjLGGSbx
         jql2JqtlVHI93PpnFqx25fqSKGe8NH6Or1lvDtuVhWh2upm2oJpSzBzXwfS4lN6+lVXa
         98bxR8EbNrdmbnZiketS3u+3yPBuFXuECzrz+cpMEXcQ3sRoF96DtgfOhaPULhuAZj2P
         3GpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798878836; x=1799483636;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=enLn/lwEnb9yAwgVKkwd2gdW6XRtURqc4/yQCqEd/Jg=;
        b=Q5HfqOWovFXtu/0UJYdsAqeosr3MvFfyoTWXeZ9R6PHVgWhQZQirV4IHTwghrMoqbv
         xRSomLqecHUJcEOX5lYZsG0liN3eozlsYwAjL/qLacpjJPYmsWjqJMFgkHge/Pcm6P3U
         DipP1hOEVzyUNn1K7Ppf60H/H132jmz7hpZBnbH1EiFoxvIOk6X3Q4ghMMDWPU7khC2Z
         4mfH295mO3wjITtql1EXUXW3QJkF+Ph6+FUm+W5oBqjBodCO3uUDk3Na5iY6fJ98yG4V
         tYZX7wgQ4T1p12GCdsanec9+ecW9zK60BjvQ9JwRd4SSqhrYlrk7z7cDxEIW5pkLBGPO
         UqEw==
X-Gm-Message-State: AB4q+uEF8aYo7H4jbJ3ZDaojT1nnWOrhJ2ksB0F/xcw6tvrIQAXYfUE0
	IeSKLN/nic1VUoYlYOUXmeCQIWrSnAe+PBH7oz2Kxj0ddUsf7YyMSFwEp9d5jo1FYUAWhgNTLiX
	j/8QGniTyrw0TDybwYYsEiBMus7PrONtmL4uQa30=
X-Gm-Gg: AZFdTZdn2yxD7NjjlL6dRkypyvVLN2hr8/FJYhCAvtLosLPnaSwKV0DZe6T8surGDlc
	3kgvclQ+P0UXFopo4oQjObAHhppu8MZx8HPCAKZEtBBmYwIXqOYmC1LCHnTlc/nqbNdVmerxqj3
	rD9kOKUxJWGEw80nk+RSdKlbvsXSOyxWJkIzuGjokdGqLBA+LcFyatc6+ROmer4Chn4sugLDgtw
	OvLfN4qb7nZx15361ZTMAL0IQM7VtXh/NQf2SeUkWUcTyI8iYcx2rSuchNelvivfluGXvkO/psq
	JC/VVDjjF7VT+13rTId7vuI7yeMfPStXiwnfR9mH3gF5YBD63FtJWqT72iI2qL3L06yHEvhpfau
	Fa3LQKcZfkDe5AHyDqQjA97H1RVyOwfiH2dcB9oeRLm3bre3QlUsMkPsA
X-Received: by 2002:a05:690e:4807:b0:67d:ac2c:400b with SMTP id
 956f58d0204a3-68208ae21eemr6851860d50.22.1798878836163; Sat, 02 Jan 2027
 00:33:56 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Sat, 2 Jan 2027 03:33:55 -0500
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <2027010143-onslaught-emotion-c2c6@gregkh>
References: <CAAoS0mBcXiKU32UZUjNFZiipxTeQ57tx0t0hqop518UsY2hCag@mail.gmail.com>
 <2027010143-onslaught-emotion-c2c6@gregkh>
From: iNJiR_ <sasaspicin0@gmail.com>
Date: Sat, 2 Jan 2027 03:33:55 -0500
X-Gm-Features: Aa3M54odMTiHwLF10sGPXsvXquMfMKpQVYVukTVnNqMNG_pEdH32DXB9pz35NIs
Message-ID: <CAAoS0mBJcj3nTUhN8zfMUxrTaqhQqyESj+x0p_H-34i=9wOJJg@mail.gmail.com>
Subject: Re: [stable request] ftrace: backport 976c208caaf2 to 7.4.y
To: gregkh@linuxfoundation.org
Cc: stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Greg,

Sorry, I accidentally dropped the mailing list from CC.

7.4.y is actually the branch I was asking about :)
I checked linux-7.4.y and the stable queue, and I couldn't
find 976c208caaf2 in either.

In my KVM tests, tracing showed that ftrace spent most of
the amdgpu module loading time in find_kallsyms_symbol().

On my ASUS Vivobook with AMD Rembrandt, the backport to
7.3.9-arch1 reduced median Linux boot time from 9.6 to 6.8
seconds over five boots per build.

That's a noticeable delay on every boot. Would you consider
a backport to 7.4.y given these results?

Thanks,
Alexey

On Fri, 01 Jan 2027 15:23:27 +0100, Greg KH <gregkh@linuxfoundation.org> wrote:
> On Fri, Jan 01, 2027 at 05:40:14AM -0800, iNJiR_ wrote:
> > Hi,
> >
> > Could you please consider backporting commit
> > 976c208caaf22187bb19c0efbccc73da86961584 to 7.4.y?
> >
> > The patch applies cleanly to vanilla 7.4. In my KVM tests,
> > median AMDGPU module insertion time dropped from 2.774 s
> > to 0.242 s over six boots per build.
> >
> > On my ASUS Vivobook with AMD Rembrandt, an adapted backport
> > to 7.3.9-arch1 reduced Linux boot time from 9.6 to 6.8 s.
>
> If you want this new feature, why not just use the 7.4.y kernel tree
> instead?  Loading modules is not a "performance" thing that a normal
> workload hits :)
>
> thanks,
>
> greg k-h

On Fri, 01 Jan 2027 15:23:27 +0100, Greg KH <gregkh@linuxfoundation.org> wrote:
> On Fri, Jan 01, 2027 at 05:40:14AM -0800, iNJiR_ wrote:
> > Hi,
> >
> > Could you please consider backporting commit
> > 976c208caaf22187bb19c0efbccc73da86961584 to 7.4.y?
> >
> > The patch applies cleanly to vanilla 7.4. In my KVM tests,
> > median AMDGPU module insertion time dropped from 2.774 s
> > to 0.242 s over six boots per build.
> >
> > On my ASUS Vivobook with AMD Rembrandt, an adapted backport
> > to 7.3.9-arch1 reduced Linux boot time from 9.6 to 6.8 s.
>
> If you want this new feature, why not just use the 7.4.y kernel tree
> instead?  Loading modules is not a "performance" thing that a normal
> workload hits :)
>
> thanks,
>
> greg k-h
