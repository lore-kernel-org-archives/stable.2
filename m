Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797839731;
	b=eDDNj6Fl5PZrGxNbuk2O7IToK0YD0jYNFrOrRBq6q95oIxo/Br3WuY2nk7hnWq1tbOe0
	 JnaqFFeoNsxn2OVKpxaS6lOF8sW9XaC7NsDdYidBcazGWvAjXGQazGGK7rK7/oRJ/OhCT
	 FPdWwcvBA76XzjurM+xBqwrSPq0l6H0BviO4JY7wkdKxHuaYQS6kbVrnfaOPdkBs/X9d7
	 kVl6uDnsyTbDWLT4i5fVfCpWKGR9dTGgmvTnsZy3y7+by4YoeT0+j13K6fti42CMVZ4St
	 uMkIiQjH4maFIYvq/UnG5jjvEj2oC8dVNWmdEYJ8w8job3Ppyr8G8+BMpcf52AOjjNQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839731;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ZylbNlU1bVRZJnj8uzsSd21lFUHDG3D203F/x5+eZEM=;
	b=o9Yx/4PGkWjBBt0E7IC8v1+V1ys0M4j7tuiQRMqOJvDEem5ZWq6ZjkzLQ1PMETAun2ah
	 EO/QAWU55+zKeRI2qu0zpR+823tF7nxPfxAiQG8GORYrK90CXL4PEivZKD/LGBkxI34na
	 dUbOEBx0CemOX8AU/wt1MuHJz3oypiKtSzsT3aVCD4Jgu8QAVXnT2njHD/75HCWNC8f02
	 BgIlIzg8XIW6jX3VBinlfHEqepMQVjBohiSfQBIVOzIt6kvuBawLhGkt2Hc/8VZ4IBeE7
	 P1dRC8JanSqMn8uZ7S6fnpp17bctjGrKqH3cgNyBbTqkdvMkObK2mFr4QfZOphekD2g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b="XR/SxHFp";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.51
Received: from mail-vs1-f51.google.com (mail-vs1-f51.google.com [209.85.217.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B75F1606EB15
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 07:55:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B75F1606EB15
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=XR/SxHFp
Received: by mail-vs1-f51.google.com with SMTP id ada2fe7eead31-7a6e560f580so2318466137.1
        for <stable@vger.kernel.org>; Sun, 20 Dec 2026 23:55:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797839730; cv=none;
        d=google.com; s=arc-20260327;
        b=JGzPHE3SUcsmuGduxbpfjN1ZucWTorELPLG6XwW2fs9cDfsM2nqm0ThJzbpIQDIS/w
         lmCeRt59eWJTK3zyNi/Vazjm8vRhDsTT2o9EjXY2rKeu1IRNqjn9Gs8UHqJTGWiKMH6i
         /Z/1reGz5YApX6cXW4is6yZJHX/lQI4EpuT8UUGoKP/3U3Q4J89YmUAVaSnkbtm3UWW6
         BzG6Hb6kbCTlaH4fgpYpj1h3h2EVBizLyTC2KnLC4HaSTQRVG74uUALrNAaHnh7IGr0T
         I/7AEbj1CG6fk+aazypRaHr1QK10ru/tFzjER9IXMzjT5vaZe3R1IzacC6VBTObrZ9Y/
         U0TA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ZylbNlU1bVRZJnj8uzsSd21lFUHDG3D203F/x5+eZEM=;
        fh=7MSj/fpx2vocbkx6LxkYKxqhSpeUjY0xqx1PEDGAhZ8=;
        b=XrWKS/sbqJtf7KDmY5Gj29TBJszNATAfjEdCbH1+Ur2vSAaAL/DMEinh2mMVoiedpG
         4uatRrU8/axqerSzRRptyoCHEpXWvzbsY7+QIIIU+ZzlFwGgdOPPWtULHaIdEyJgwwm3
         6Wlq86Vlx2inL9mZHVdX2/IVJJrEn8DKyCYB2w8nr/kIvaMSqdWqm8fEHVnlUOT0h+Kg
         qz4wRekUlvAyUepgl57lmwE1SjGjvy6AujSfm0zlnBhZnZD+IOGbdf8PkUnY94Ej+eee
         kGwwFd9et9KgCHcCrWluX4I6THd53QMTFEb4DcC7uBEMjP2FmJ2ljugKEefOKW5HieID
         OzKQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797839730; x=1798444530; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZylbNlU1bVRZJnj8uzsSd21lFUHDG3D203F/x5+eZEM=;
        b=XR/SxHFpLQyaJMDBtlSh2k0SJnbFXU+/Wnj9NyZw/YALdANrjNcqOBFHnVK1K6coYW
         cwHcSZQ1uBE0ylLC0EVD40vo0a+04JxWOipgJFgeRA4gr+j8KodKe4P3cf6rHjFpzrqk
         va2uhRLkVCI/nmrOlDNdoM2aXAG0js9MhfOY8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839730; x=1798444530;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZylbNlU1bVRZJnj8uzsSd21lFUHDG3D203F/x5+eZEM=;
        b=K4UpDxOaO7xBVYP7BFKa5BjUFcX5j2glTD+nriga3L4RWb1CxBvrGWC1E+WDUUEEna
         JQKmFy7pcRQBITUiWyCaWREJHzHVK7ksBMNZTlfrezsRKWc8p4zbRs24mrtF/bQ6/6N/
         B5cR2JsXeOrze9cFe0Ej8vnIQPuts4wx3KGozUFMe0tu4zKuIox9zG51KYRkjG6miw4V
         TGwpTTJ77nb09b3YppKtmzVnTpWyB6IvO+Pkx8QaIUUzrwE+wz6Im2tQ2frd2v429t45
         psLBa+Rw6y9CuhORaHjJ2Hshc9QFG7FPrKvJJkXRCrr9rx7SchhpgLp0NupNl+51/Oxi
         wImQ==
X-Forwarded-Encrypted: i=1; AL+hErGlrFneX4ym4kILr56SPqSyQOBlHqRGmCmxUCz+xLa8MNxwzaMw2DntPgBoG+gN/McVGMKNWvo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFzD1GQvowUQqomLSfmrCYmlshDN9ui6BvCsIu7zFWxcOdt7ej3
	d25nNonkQ/CxD6OtcHnw1A9c9vEkYiJuvYh36xZRIDZhMRHjegg9wtG7pN8E89OFmZ5SkZvw0rX
	NCasxgbGwjzuLp+U672Qr0kmXGrAmy8ngpdsDCxoV
X-Gm-Gg: AZFdTZf9wYYQz1sOKOX3sinPMx64eWDcR2vOKYsoORsXGchiC46pa4pxeBDc5YLLwlG
	YcyXluVz2S3ssET4YNTrC/1TopOsWkNQkJN15cgtFbY5jpDTOmr8tFiIfjUYKTTXYL4Ta/JkebB
	IY8GDmNjHUPsgk606a3zaZ5NlQLYkRt0Qd1q+Qj/u2ws3CJTRF/JS0Ivs9SVOO2GAtPKrxv3NHf
	0E96oyStEtJnypjGeL50PjywKnvW+CFpzir0S6WoXtO+gjWxafy7lSKBgJpXraBB0vxPtnWN/8o
	FQGUihfH+yKdWuFfTBGWpWBxPTT/pmN/YEX0Ls8+m4iJ1Teh4+cwVwIbRcoGjFvmkGHVHQAV7iX
	CKhhOGquv1RJooMAJiNfMKvbMKhsGivqGLK1gDMmTD+F1tQh+7ZUfnfSGG4o=
X-Received: by 2002:a05:6102:6445:b0:7db:142f:23a5 with SMTP id
 ada2fe7eead31-7dd9095728amr1993311137.33.1797839729706; Sun, 20 Dec 2026
 23:55:29 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218110615.3324913-1-shivakumarmar@chromium.org>
 <2026121817-scooter-unworn-7e06@gregkh> <CAJnA-v4PmK0PqDYXjpjgmntNHpdhR9EPod5sMAcUXnLFhT2_6w@mail.gmail.com>
 <2026121905-arson-making-fbd2@gregkh>
In-Reply-To: <2026121905-arson-making-fbd2@gregkh>
From: Shiva kumar Martalu Gachanti <shivakumarmar@chromium.org>
Date: Mon, 21 Dec 2026 13:25:18 +0530
X-Gm-Features: Aa3M54oJRUe9ZpSmjaxTSFwl-Jr-6RloPoDKRm_AyH0jD8AlMRjfQmXEddV2Fzw
Message-ID: <CAJnA-v7f6zu-3hKeFjoMAwF6rPf=5G9muS2xTZ3FfPEc3PghDg@mail.gmail.com>
Subject: Re: [PATCH v1 1/1] usb: core: sysfs: return -ERESTARTSYS when device
 lock is interrupted
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Alan Stern <stern@rowland.harvard.edu>, Griffin Kroah-Hartman <griffin@kroah.com>, 
	Oliver Neukum <oneukum@suse.com>, linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

> Please always do work against the latest kernel tree, 6.6 is VERY old
> and obsolete for any new development, you know this :)

Understood. I have now verified both fixes on usb-linus in QEMU
(using dummy_hcd + g_zero), root-hub remove returns -EINVAL without
disconnecting 1-1, and an interrupted sysfs read() with SA_RESTART
restarts cleanly instead of returning -EINTR.

thanks,
Shiva

On Sat, Dec 19, 2026 at 10:00=E2=80=AFPM Greg Kroah-Hartman
<gregkh@linuxfoundation.org> wrote:
>
> On Sat, Dec 19, 2026 at 07:07:50PM +0530, Shiva kumar Martalu Gachanti wr=
ote:
> > Hi Greg,
> >
> > > This change doesn't actually do anything, are you sure you tested it?
> >
> > Sorry for the noise -- v1 accidentally exported only a follow-up format=
ting
> > commit. The full diff is in v2, and I build/boot-tested it on a ChromeO=
S
> > 6.6 device.
>
> Please always do work against the latest kernel tree, 6.6 is VERY old
> and obsolete for any new development, you know this :)
>
> greg k-h
