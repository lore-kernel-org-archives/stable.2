Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797446223;
	b=RucdUM97z2wv/qEVeZ5dDml5G0lXzT7zvG5MWr/eixWgTjd5BYrVVHUmXsrftT1Ijx7f
	 bPfPDn3pxjl4QsOnFBSUXgKcJT+wWh9zpy7NgMiSk9rjfzGADuBwj3PIvMXXmKNMNaQie
	 CTNlRyUydzcUDehxWgXS1NPBEs0tndWYp5IF5n9OZGTmXgBkm9hiRyG64+wH2jqhWYK9w
	 fZdU0Yt2U5o59ntAG/ickYBrNNcF8U3MS7W1VBSkMPgk4sJXR2Z7xO2C2rvXULzbAbGw2
	 XUSTymUkIFtXc8ev/eybSoRXV4WHaSnpEFVBjxB+RUJfTPtr5X0rE07t+ozoL+JpKiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797446223;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=JxCleyticfxpwLIAvxO3CgAyCrwV0QrlPf9rJbKVgHI=;
	b=C8JpgF7Gj8Vr1s3HcBfc0OZkMf4RqewyTIvHT3kaK6JzV+2BOlkx17mSDYJjCfXpzZ8N
	 rRpoUgYce/8f+jz5whuvhSkwhBmxOVcn5fvkIx/WVGGilRC4dZlQUTxzen4QCinriHHA9
	 jEwFmHo5RST4MnOeZnop2fLka32FtpNpyRHII/ucTcAc9zsP1Wd6R4NtDLZz/QPPFDfPl
	 ADsIQhwPaaNeVkqHnWorHwjqxSbpC8R3G4K4z2zAh39m/OxdUwfXrU2Zwnd4me/GsLeVS
	 9C69QvnNNLnxfRJ8RwK+wQtI4+lBRu1sD59BpGAlqLuSyewKl1CJX9xmUoHehCX1YkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=V8mgpJRB;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2A6F606A320
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 18:37:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2A6F606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=V8mgpJRB
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f429e7f22eso3145ad.1
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 10:37:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797446222; x=1798051022; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JxCleyticfxpwLIAvxO3CgAyCrwV0QrlPf9rJbKVgHI=;
        b=V8mgpJRB1yZkdELddzCInTLxq6bOKnqX7mUpMQT1ur54M6w3oHAdHoclGqkHbwNjON
         8rkMeDLq9kvHgLiCqZxNZOhGJbe/JbTnPt8EbnOdrmqnMo0IONraMpsCTFjRiRYiXCTD
         loyAujK0Qw9MCxi3xgvRCiJmugQmLRKmtX+0kTYYva6qI4a9/hRzC1A0Pgvnm/vdLoQX
         RNxZQmUAh+RGszr+zSMElIbqQsViZW9Dq3cWYzqaMrdAIWb1HwrQqLnJxrDaTjZw1l8a
         FTYbk3knBnDWTknC+FcuXCOeiHe62lb2TWKr1HoW9MhuCOG1QzNoPd4kJXrkr9ZtRGia
         XmGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797446222; x=1798051022;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JxCleyticfxpwLIAvxO3CgAyCrwV0QrlPf9rJbKVgHI=;
        b=Fxkom12bE9tkgnQi1s09wttO0Hk+TmJI4XAnmmBkAVZPBkdJ/KIZUNChmb7q+Gtk1y
         yKw4N7TKKC0c5h3LNshhFiNs+92TSMhykdRzoWcN3QdWZO4hzDYQfuvssp5ATHdXzBmF
         GJSoqrcyrH4pd+hRZ3ZZndC3IuW1t9X50a1qt2uqqLq2UF58F+yF84tO55DgpJhWaKKG
         /2bSEr0XytqfJpkUVVO6vA7xDXk6crGf4o6CZg6reG4fEO6vTZ8V6ugv2Ms/X0T2+6yn
         BXisxgcwWoz8nubN2x3FqvNJR79ABWMcQbJ9WmeKGNXoKgDHvOMsaGhJLaG7sykCs/oS
         zzPg==
X-Forwarded-Encrypted: i=1; AL+hErHCvC4oFnpq3apsGlaPW5Hl6qZMWqttVYAEt/G5Kk0+tymypCLTCK7JjeUa28TxFZIBf0mdJPY=@vger.kernel.org
X-Gm-Message-State: AB4q+uH8bDD+glZRUMpmR7UTkN9078WeNOt2Io5Col668BxogxUWxPMe
	3wRiHUU5xuPDzg7c6KsiHPmErbd4VpcjcJBrDqlx7yNrjevbaXUCAIzr3o7wZQa3CTZ57hnkA8d
	cfgrSvw==
X-Gm-Gg: AZFdTZflrlwewNgDEmqb1sD50Ki4D+C7kRxxpqiCeKE2WPitR+1B1dpjQQhoWwYLAEr
	8efpb9ozFYGAxeMoO9sTD0Zi8oocCOMKa22/lOjwuO9fsf43nhm/x747JACnyO2R85w9HssaVWP
	IG1YXvgwsvItI2od0jL06xHTjlp9vwLMiR9flq70FENMZOanwL70MfW+uTnVSuONau91j0XH1X8
	lTxMmcvl+R0fG17Nt3/fA87bta7IK9J1CY6z78V56NSCfOIECCYnNSv9zV58skLADFtYwFkRdIt
	056kDVuZ4nPSH4S9LvRQC6TJY6/sSNuwou2kMoPo9jR+PnmHaWsAeFVnbXfNjFOOs1bDgrxEhCT
	1cDZSEJX48D2toVfKHzhejcmUPkPlH50jlBYBzIrIysbhjoOft3Y5FOb4hNVBjcVeD5P5QbZqj8
	QrDfvYu2Y7luwDEvh7MBBZK3wS8MWjiUqJeoX9hUUYgVn2VFbJvhwdrYpvl8VlulAlSR3UbWdf6
	PEGoKpnVabjJYIPLoO+aFrDtSNC2wv43ENdNXAoDtlHhV1bmvCkydyD4Ftk3hqPFIWKshIh3Fl5
	RfLd30oJkmF5skTUEPpWixFJ1Cs0eS4zng2lu3zJno4MmDSpj82safuiwVg7XUPOQuAxfbfvWsZ
	cxPbJ8L6iBex/U/FbuobA6ZJW/jT5GoWP+ycVQDibZ7XWtQ0PdCXMXaLAKZyqWsnsd7xgIc/AKx
	cnDEWxe36MRH1uxcnY8olL6CqSs3ABQCtkGXs8Ic+qiIKwrnXnqw5ikXORTpqt/caZp4u65HvGA
	gT1/aPwaH/TOSMfvpCSs5p11W+4wv3mhhbiugkQ
X-Received: by 2002:a17:903:b45:b0:2ef:ff51:d7de with SMTP id d9443c01a7336-2f53ddb7e1amr442035ad.10.1797446221546;
        Wed, 16 Dec 2026 10:37:01 -0800 (PST)
Received: from google.com (130.155.125.34.bc.googleusercontent.com. [34.125.155.130])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b935319f81sm11795749a91.16.2026.12.16.10.37.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 10:37:01 -0800 (PST)
Date: Wed, 16 Dec 2026 18:36:56 +0000
From: Carlos Llamas <cmllamas@google.com>
To: Shengqiang Zeng <poilandgginchi@gmail.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Arve =?iso-8859-1?B?SGr4bm5lduVn?= <arve@android.com>,
	Todd Kjos <tkjos@android.com>,
	Christian Brauner <brauner@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Wedson Almeida Filho <wedsonaf@gmail.com>,
	Matt Gilbride <mattgilbride@google.com>,
	Paul Moore <paul@paul-moore.com>, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH 1/3] rust_binder: report death notification allocation
 failure via BR_ERROR
Message-ID: <ayLaSM4JYrTLNTqY@google.com>
References: <20261212-binder-batch3-1-functional-v1-20261212-v1-0-4b0c320f9aec@gmail.com>
 <20261212-binder-batch3-1-functional-v1-20261212-v1-1-4b0c320f9aec@gmail.com>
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
In-Reply-To: <20261212-binder-batch3-1-functional-v1-20261212-v1-1-4b0c320f9aec@gmail.com>

On Sat, Dec 12, 2026 at 10:42:45PM +0800, Shengqiang Zeng wrote:
> request_death() queues BR_ERROR if allocating the death notification
> fails, then propagates the allocation error to BINDER_WRITE_READ. This
> reports the same failure through both the Binder protocol and the ioctl
> return value, and prevents the read phase from delivering the queued
> error in that call.
> 
> Return success after queuing BR_ERROR so the error is delivered through
> the Binder protocol, matching the C driver's command handling. Failures
> to read the command arguments still return their user access error.
> 
> Fixes: eafedbc7c050 ("rust_binder: add Rust Binder driver")
> 

nit: please drop this emtpy line between tags.

> Cc: stable@vger.kernel.org
> Signed-off-by: Shengqiang Zeng <poilandgginchi@gmail.com>
> ---

The change itself LGTM, so feel free to add for v2:

Acked-by: Carlos Llamas <cmllamas@google.com>
