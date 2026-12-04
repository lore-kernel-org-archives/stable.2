Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796356333;
	b=Rv0BLH8itC6FfeAMGzRdm5pYXPCPLaxYXuGjysPRl89T4qh974Zd1sfSjhtYlr06FN/B
	 ke/vCIoRRlB5dv6AIk7VdS2jinP447iUgwHBoiFSbnpW2TJSLbgq8ftzjsQP4MeG8fygm
	 9Fk/eCvwFYgQVDxRgnRJqPeoyv/yLAHSbeT8RdcxOfiPRGE1hxEYB9GhKYaVgW7sTHMyb
	 QfBvYHZpyWMl/IWgipmMNZICeqSexrsPkyoFAmXqIfEITBrTm6GPWkz6cP0gI5712/nSO
	 xB9e+Agu0j+qoiDAe4aM+yi7jCWQn3uvuCd0fqJZTouRtNaSpn4SmrgCWjc5SiQQYKw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796356333;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:From:In-Reply-To:References:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=r+rqWMRi0PQKP0jwk5jYuJrjpqEgpqun5vJyQRYrr2Q=;
	b=txXfX94fiVXWRFtijjEp96Ck/pC1Z7EaY4I5bjaNIlKlMBjA4FW6qhAWyrX+YEWl2u2/
	 btD6cAoSvfZc5VBfgFql9IcaT4s4gSVo+nhw181zDh5FGCmSJ+a1Q8j/BDsUzziU6rC3S
	 6QEMIHHu7I2KOhKf+cQ8mqPgnBUQ+fuXP4SnFnqUOPLWwIXxsXY2WONoVGhpuUl6ijze7
	 wUbOU+8D213DmyPhPZgAQo5vj7wI+dugeFwiYkOvgAtO37cFIQvRodXpbRIHHXYAr1P4b
	 NgnQeO2ilfcFFvvjZRNclaMmIWzI4f18oA4NtfkmnAbNOxm7ZnquI1pYXvCwHvc8Ijw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q5CqrXWr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.43
Received: from mail-oo1-f43.google.com (mail-oo1-f43.google.com [209.85.161.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5886606A32C
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 03:52:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5886606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=q5CqrXWr
Received: by mail-oo1-f43.google.com with SMTP id 006d021491bc7-70b875f6f13so413580eaf.0
        for <stable@vger.kernel.org>; Thu, 03 Dec 2026 19:52:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796356332; cv=none;
        d=google.com; s=arc-20260327;
        b=EQA+TkVOrMM6aMWm6JnNpa8/MFi7TdB/A6xMTYDGLn/JfCSYusTRihN4g5qrupKuqk
         3vncFPiFRIrF/iwj6W1FIgIn8DfN8ZSnl1m9GxD68mhllLG4PngrsCJNHpQv0oyURY56
         1gvf99Sz++ZgxHlvF7SLMhJ7UoZF/ErIRGPjA7wGYF1JrrTURAbTc0j7y4ObPmnFu9X3
         Gb5Y9IdxMkKvo+HSbr+WBmYAOGX9V7eYD6c3NmeRaFpI3XJtIzDRiCVj9hutabrHmG/3
         oOdx5uRRQBBEijeGWETAylKLCPBjGSvP7UHu3nRFdU/SD0MVYSFai4OixfYZW0/V+TOh
         M6Cw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:references:in-reply-to:from
         :mime-version:dkim-signature;
        bh=r+rqWMRi0PQKP0jwk5jYuJrjpqEgpqun5vJyQRYrr2Q=;
        fh=lb8PaMJ/YKJvhhdwvi8UV8XFyOOiNrUqotUXo9CvEFk=;
        b=IqBld68G2MlJPLN1XP7uHZu9Vff0WreTQTlpZ/k7IBQmZUAb247/lZS0ETWRDDogF2
         PspHp7NhLeHbJjuhq7aS9H+TKESb/7M0bXhwjwdpyjVHYuCLvv8MEXI2NtTY85/DZRfg
         R1EqheXxM4hk/CyFmKO5WpHi6lhZQ+9h6pmnSZoZoy/rsdyxygQvBKRWqBvW2xhI5Lw8
         s5TSMx6PMxC4iOWg+TgrkfQTPbgcZJv6CoEmXzBQyrzvhsqE7hRap1r/brlF+9QkcLhK
         jBPHy+9vyUGfSfRgxBCz4sjZp5XJq13MJDkvDcjKKQs3P4u9sMPMSBF4lXTKE6veSwNu
         3t8w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796356332; x=1796961132; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r+rqWMRi0PQKP0jwk5jYuJrjpqEgpqun5vJyQRYrr2Q=;
        b=q5CqrXWr9XhTt/xlrXyNN/j6EqCj6Vus7Qwtepxzi3QswFOV82fvdWRPStgo74Egza
         shl+KDtVo+qcW6Ay+R29pJsE1Wa2YL50d2Sq8T2NrCITtWIDNuXFMgviopNKl/1eR5HD
         ZPnbQTLTZvvTKoYIieB8ETc/1eaSBNwud1LcmHCwGqkrSKZYWj2SZ6nvj33XZ6OD/W4i
         1htGkteq3bFxinXC7CMxAl3zgYPK9BpHLyvOdmiAiHmu+HhewBtT3FIQpbN+wfz7ZeVZ
         JU7yd9ZzIsp+9/30c8FucegEH9F8tFGseJ1kA4dA/ROKUlk+4OSGZVceA/7/d7p93PwZ
         sZYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796356332; x=1796961132;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=r+rqWMRi0PQKP0jwk5jYuJrjpqEgpqun5vJyQRYrr2Q=;
        b=PBNlgODFdxJJe6GgVpJrMm4ENcb4q2JFdoFrMm9I5qNLonKEchOwto2lpqF8EoeIO9
         aELlo+U4uHSox3444EXEgVNHCf/V7xY0lv5M3bXgDycIgvuKfrRa0YPc34T5SWJVS4SA
         Av1M3w2c8TTmKcBQ1LRQEazs99TXz33xdU2+60YK3viKFGZGu2514qFDZ5uO/nWaYWNL
         DrNLmxBdUFizWs5VrjOCb7Tei0RwDltduW2BZlKgJjOfdZmQzk0QuMuEuXzUpdGKKLN4
         85MAxWoO/jg4G3rlnulWQKQkUVqaOjwoScbP3aotUV0AiZY9siIpkWvuoK95d8Yd/jtB
         5pVw==
X-Forwarded-Encrypted: i=1; AL+hErHby/xIcpqBqNSEKY1PPVa8ydBn4j28eoSNkPjed+5QuoIfuqPnvi0D+WfGXIxWrz0EDFXpJlc=@vger.kernel.org
X-Gm-Message-State: APuU4Z941DfqlABbkCaUqiEohWKMkIo1+11E3DK3DXKdSwaMFTHeD5bN
	TfYLqlFizlJWI8GJb7G9Owl4vAVijgC9k1meKr3ud2/zEfZmaKjFPBG68IcLcv/h394FvUFZOxv
	QPJAXnMADDpoBDQtceY2NnVFz1LalGhE=
X-Gm-Gg: AZFdTZfP8ygHjexUmRhc6GfRNRxK2ZM0nvBzhaBbJLPn4Mbzxp7XIi1MAMKWif/7uLd
	UejYmBzrm7rrxswLQWdItodRgsTwgfyFlEqsf5IqODRk4zS7a7qXO0TaYv+pVhUcRJcHoPpzdhh
	oi/6AS+hKwZew26TbAwEJVcPuB0JT/Z/8q2jrEMkiOQ/1QK3qPtK1cbJKXeFCxv2QGSx8vf0Rft
	c/dgsdI9B1Ts2pUrP5O7HrcZyHt3F3R6dBjGLxgkdU/Qx3cK35x8Y3gNlr9XEFbCu4/kzmfeN2z
	Wcx/gtjO+X5WVbeNFqZjzDQYrvK+LEmAcZG64bz1rX90nXkX+2x1pUvueRnWeB8jcsVsesFnTXt
	HNpZqZr4CiU6/4YTMQZh578uIIeOuQ6zFWsvFg69jj5ZTG6bRs413RJ+LILUqfGQ7Pa27c6Aeql
	6fGwGJbEWn0Eg=
X-Received: by 2002:a05:6820:1384:b0:71b:80a3:1041 with SMTP id
 006d021491bc7-71bf1ac3234mr734176eaf.5.1796356331680; Thu, 03 Dec 2026
 19:52:11 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Thu, 3 Dec 2026 19:52:09 -0800
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Lee Youngjoon <getfeus@gmail.com>
In-Reply-To: <2026120349-animation-eatable-adb1@gregkh>
References: <CA+m4KrDEqZ9zRUsTTEfPNbLu2jF5XUF=u30tKE4_Z98C594nPw@mail.gmail.com>
 <CA+m4KrCZuQg5s==m8C5HPOJcT9ZzB0LhnEkbWBgP2+1NeunXSw@mail.gmail.com> <2026120349-animation-eatable-adb1@gregkh>
Date: Thu, 3 Dec 2026 19:52:09 -0800
X-Gm-Features: Aa3M54oMsmC-iX6eFn1A3HdoA8I0USi290k8dXrZaP9dnvdDvv44xgKNI8oOras
Message-ID: <CA+m4KrADRYH9RJpa6=9TLVRPkZeoc6586Xx5HTnfJXgGvRsORQ@mail.gmail.com>
Subject: Re: [PATCH v2 2/2] usb: typec: ucsi: gaokun: Defer missing USB events
 per connector
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Pengyu Luo <mitltlatltl@gmail.com>, 
	Heikki Krogerus <heikki.krogerus@linux.intel.com>, linux-usb@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Greg,

I omitted my name from the From: header when I sent v2. Both patches
in v4 now use Lee Youngjoon <getfeus@gmail.com> in the From: header,
matching my Signed-off-by.

v4 of this patch:
https://lore.kernel.org/r/CA+m4KrBPvmBFxqrER6+wBPXvfUqAjUVxOVQJ=TVgpVwVrgn21Q@mail.gmail.com

Thanks for catching this,
Lee Youngjoon

On Thu, 03 Dec 2026 20:08:59 +0100, Greg Kroah-Hartman
<gregkh@linuxfoundation.org> wrote:
> On Mon, Nov 30, 2026 at 05:42:48AM -0800, getfeus@gmail.com wrote:
> > The EC IRQ thread dispatches both connector and USB events through a
> > blocking notifier. Waiting in the connector callback holds up the IRQ
> > thread that would deliver the USB event. The first USB event also
> > completes every port's wait, and those completions are never rearmed.
> >
> > Schedule the existing two-second fallback on a freezable workqueue and
> > return from the notifier. Track each connector independently. A USB
> > update cancels only the matching fallback. A newer connector change
> > moves its deadline even if the older worker is already running.
> >
> > Serialize mode updates and acknowledgments from the two paths. Stop
> > notifications and drain per-port work before unregistering UCSI.
> >
> > Fixes: 00327d7f2c8c ("usb: typec: ucsi: add Huawei Matebook E Go ucsi driver")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Lee Youngjoon <getfeus@gmail.com>
>
> Does not match the "From:" line :(
