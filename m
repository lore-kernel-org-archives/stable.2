Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796122380;
	b=GVvIlHyHJKQvCyH6SZj0qJcDjJdIC16dLld1syNBJ7HK2zwLuTbih268VqOnuXEvw2ns
	 ZCD6cA5HXq96Xg6SC/GFUkf4ZYNqUQAVOCHTZ8fOwdC9szUdCZznCRhKI96B4h45/TnI9
	 46Ne2drBriiOc1or1C7MPMHsRL/RpzlQbkCUGkd/OW8rjhdKuXyyy5wSJaGLaClCWaZYs
	 HZtCwToZfC6jW8/4viJLnS5EjE861pNU/1BrR2uXOqCGPkYgkAmIJbyRJ+Pnf6H19SSEm
	 +owdfp9YhJ+xQaXH8VyxaExCsMeFhgOhj6qaJTNcqPFjI0dwzfy5oHrg8mMoO//r8cQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796122380;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=wIl5nwBHduJpqQNx0ndeQscohUyqOARINjvdO7bncnk=;
	b=PdnsPORfOlULl+ImdrvQXDxFLWbLBoV7JRbOS2lgEIVa0D1d6SvqPAduG7zuCa+np6Ri
	 hSj6wbZ8OO1JGbaSlTC6fre5K4o9/hAQj4rvrJ/qReO03NBZ+pEqupZ/ROI8k/z5Rmnz5
	 2epGNsAtXqCWfwHQXejqa4Nb85t4q1BwFDTXfmntXjLrz06iAAbAeTtoqWw5x0ClNiWar
	 03MZ/iH1G229Hz42M52tULC1cMSvmA5SNA19Jauxu5ShUvL9+aK+NmXzSq5ZsHvUHoBnU
	 WSQKpb5m3NC29CVTWZTafL1nCsI8AQ7yqyZnOcLiVi/+71wXCW4D0y9YKy1DjxCELCQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="LiBec/th";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.54
Received: from mail-lf1-f54.google.com (mail-lf1-f54.google.com [209.85.167.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4AA7606A320
	for <stable@vger.kernel.org>; Tue,  1 Dec 2026 10:52:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4AA7606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LiBec/th
Received: by mail-lf1-f54.google.com with SMTP id 2adb3069b0e04-5c00c727a26so999441e87.2
        for <stable@vger.kernel.org>; Tue, 01 Dec 2026 02:52:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796122378; cv=none;
        d=google.com; s=arc-20260327;
        b=lsACfEiFJcXBxB9tks2bR6lhFOhbXGtM7tWIsbag9bUc3pIEQJr2J4Njkxw/pEqd6J
         tP0hMkr2jUzJ91pWQiTk35SHWgRq5mrbh70HpsLTrNHUSHjDUCm77013WOD4AMdk3Gy3
         Zcie7Ep0bYVfb8IJkxqPfV13P/p348bYbe9a+w9mPMir/cqEPkXu+lmm2IlifHgQlU4p
         UOeP1pUtQxOfX4xqd+nMcHDZMna2hjsdsBYV4E9NazkFN2jAzb2m1Taq83gxdwD1H35U
         uiSda340QugZD8GKyQFT9Ks5C4+zcD5YGxWXmFZLqZDGoPsezdKEVfJT0JB3c5yb7MhM
         k3EQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=wIl5nwBHduJpqQNx0ndeQscohUyqOARINjvdO7bncnk=;
        fh=FnNRSwmR8dv2U1Uf9V4wn9nnKm+c3Rz315nfJ3oRarc=;
        b=f7+G586Kg+B87KVSIwlv8uoWTO2ncg1+Bwe1zI5k+b9/aWT1Bg1ewvVcqxuo9o+QCE
         T6UVOYNF4k6CwQ4BDiL3uOOxVCoKgusrKJmOMEBLEKhltsHV9BFohPWR6PQuEq5Z79fH
         Q9nBgvbuxMog2c/O/aXwQ/ygaNZYNracvuimLLkIFGX51/8LqgoqloGtzMFgeoZoWBPE
         hBE2apa8RlUBF4T+ioYMYzXfku5QPALJqjzLsyApQj+FXUnbMYdbuTyWrdzPL1vz9cRH
         InnD4vQ4RcR3lKJ51OJ5t+7dMQCsYXkyHUjG6OxMqnix4QhrhC1H6a0W306MW40R6jLe
         2qeg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796122378; x=1796727178; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wIl5nwBHduJpqQNx0ndeQscohUyqOARINjvdO7bncnk=;
        b=LiBec/thA5aVsQKFBbphn7Iw+PoxTyn8WYt8RIilcf1O8YWCkk3bWs4RyWc/XwcjPM
         K30RAgz0lED1ScF74l7NWnOllT4F6WD28FuzZjyREcAPTKhAX9ZxcTuggDu3PP2EFm5/
         qS46bBwqOTB5WgCKh15uI6aXvUsRQuMAlaxQTbMHdoryAv5BqoaWBCPEIiljGa9JGIwF
         D9hMd6508EX4jTGxrn8sbtHWYl4RIo0UTtT6MiSxjOKkE2fm8z4+9fQZo60KIsDh313F
         Ikz/mt2muywHr6WoieXxfIw66ufltliS+azRgWdPzcuy4Q4MsJ4citaiHdFIcOARnEBD
         gANQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796122378; x=1796727178;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wIl5nwBHduJpqQNx0ndeQscohUyqOARINjvdO7bncnk=;
        b=XaeuCNSoPBKZ4WoIK/TVIrvZpsrLtn1ghSQYikxu/3rdSSIHHoLpBc7PSxwhOcF0LR
         6fEbwgot/eVCN50DbF1+0IzjzAsdbkSeKRG6NF9gkLxrKGGhCC6WIiv34CSQn7pqPazA
         mcLz0MLV5Lqpo74ZiSskL7+OzBa2iK6PiTaPAU3Oryq7WAGU1NAVKT7bNT3UlRjZH4+O
         +iAJbFvQ8sGkno7pGp/X7P5XW/4vXNQkYBFY3fuX3ARJXZXIBeuLXu0bPxXNSeGbnbGN
         YKogeWMGaFgjx5KMLm463J+/0iHOTHPx/XPnlxuXpGtlqoVsEAs3Jus5obKz5rGxLd62
         Qz2w==
X-Forwarded-Encrypted: i=1; AL+hErGo1pB+v1V+I9C7qO3Ukt8aw4Wtp6Hch/uFUIwr85u37NfNXgohBbTDZ4cOJdnzDS9BUH7g8Qw=@vger.kernel.org
X-Gm-Message-State: APuU4Z9QsTQM5cOqP/ExYRmoWcGL31y3n7O7M6Yz6qG9ixLauKEdM4W1
	8+2C+GrRAXosIe1sukCf3l5ZYJi9APixl9eAX3maWJswnEQNx2Jaaa80jQGx66l6Ldht44rzejR
	o4dVthxavQH4vjzQK3gOSfFTsuEIQROE=
X-Gm-Gg: AZFdTZdT3HkOuaE/D+ZnOnkw/WwEIR1xbnZrc1w7bWxb/N8hKBVVSHKtGY4++EUOneE
	ATcCHxIIoY4JYV4da4dQt77TMYmcbyP6A9KGq8fefmLpm28ZcbvT7KnrI6FrwmB1RhSbL2x4/8g
	O9EPSHmWfPkSHTDGjZuLXA+YaPA3LiaAwdEGrW2DR+ruUAZa/jsqW87EQzoFsP3Dl88ZzNUUIaW
	x+dHl4GDAggc7tCCiJ/9DV7IJWNnoiuzVBHQlUjV+rOymj/leA7nz7k6GWpYW/+aivb9L/7XELM
	gaZYgGdHn5iCmKDjfW9e2SX18qs0hxi0lfZTrLDXrZfUt5fPeTd2TL2kbarljgq/1LChxrj80pe
	jGjImOXLxdfotUJ06vQsoeEUuYnGOPSoHOWPhYXBJQ7HhV0jLivlnm4ahRTtvipwgKF2dZHFgDN
	QXhW7pJbqq5Ht6iN/YoXr3ZyHTqL+lGUBQJvFKF/98Nx5pvC7tYP3zCUvC17zeqj2P8Ab2gDs7w
	Mrzs2ZUBnsIEsz6bLy0Q6ey3lKLPdhkdYKuMfNwAFUypJINTK/ZRjS3fqxzPlIXoZ9XrqXe
X-Received: by 2002:a05:6512:31c3:b0:5bf:e6a1:3115 with SMTP id
 2adb3069b0e04-5c1bc76a33fmr14056108e87.2.1796122377620; Tue, 01 Dec 2026
 02:52:57 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <Mf9TNvNPTgERimoWnx-HXvSDdGaI4X1aH9iSG6qeVNn70w9dd_u0rKrIaSqNi8YN3O__uOmCDl8AWxrgV65JEg==@protonmail.internalid>
 <179610727734.137620.3884652165779521586@gmail.com> <87mrqps4a2.fsf@t14s.mail-host-address-is-not-set>
In-Reply-To: <87mrqps4a2.fsf@t14s.mail-host-address-is-not-set>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Tue, 1 Dec 2026 11:52:45 +0100
X-Gm-Features: Aa3M54qYnfzNUCv3z8YvSVkSJGwRCGNSzN_qjeJc6UCcx6c2B7ht9aUYfp0ha3U
Message-ID: <CANiq72k4ch4=wdpvuYfzE3-AhtH5YNngCg488-_Nf3Z=H8GVRg@mail.gmail.com>
Subject: Re: [PATCH] rust: time: keep Instant invariant when
 adding/subtracting Delta
To: Andreas Hindborg <a.hindborg@kernel.org>
Cc: Franklin-Qi <yusq77@gmail.com>, Lyude Paul <lyude@redhat.com>, Miguel Ojeda <ojeda@kernel.org>, 
	Alice Ryhl <aliceryhl@google.com>, FUJITA Tomonori <fujita.tomonori@gmail.com>, 
	Boqun Feng <boqun@kernel.org>, Danilo Krummrich <dakr@kernel.org>, rust-for-linux@vger.kernel.org, 
	Thomas Gleixner <tglx@kernel.org>, John Stultz <jstultz@google.com>, Stephen Boyd <sboyd@kernel.org>, 
	Frederic Weisbecker <frederic@kernel.org>, Anna-Maria Behnsen <anna-maria@linutronix.de>, 
	Georgios Androutsopoulos <georgeandrout13@gmail.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 11:36=E2=80=AFAM Andreas Hindborg <a.hindborg@kernel=
.org> wrote:
>
> I agree that allowing the invariant to be broken is wrong, but could you
> elaborate pros/cons wrt. clamping instead of panicking here?

+1, the key here is that discussion, which started in the issue.

> We could also consider panic if overflow checks enabled and clamp + warn
> if not. But this may be too confusing?

I think that also makes sense -- it is essentially what we do with EB
but under `OVERFLOW_CHECKS` instead of the other one.

That assumes we are OK with panicking here under a default
configuration, but that is already the case before this patch...

Cheers,
Miguel
