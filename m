Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797902264;
	b=2ufAlYEFp7SEY+dGybrQBgJW2/E90qGIH9ajm+beKbNXsPKvaZFB3VbsIKbr8b/LQ+BT
	 A6dX6tkwgMQFr+tLideIZA+CJ7s5uj041iHjOhGtM+VCzOu2n7CWRTaeKBZzlZqcXGzHQ
	 pTh+dwufdb9atbraxi8jEHzTftVQasDq8bTuFlqC2d1n+jL6rznO0FQPtP/4W34HOIj5e
	 98dXplv5QjrChR+pQpuS6H/0TNOMnllEadt5KyJTZv5dGxaqJV+fVS1mmK/WAAwaOb7oP
	 BNOToyUwHz0FEtuMNcFXpg+d0rUhR5SNwd3AJOiFswbqRbLJNLAfcjzsu8wFRsi618Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797902264;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=QkI134iol98+mjl8evlFwzhV2tKsj97eqGQ2p0gEDVM=;
	b=gkZl/J3vGkzfYzNUdkCEQKsG+c5ZD/q6aDtVJludn1iZOMUlz11LE2b49oFoT99kj6nm
	 FkvEWZ0hKuMbWKXSzbXWv4EaFvl2s4Js3VcrsjNEdVbSqujAiaHABHJQvr7DnzU9crg/8
	 7rp3i6LG2AIJZ/7vPQpndx16cx0UUYdSc/7Fa8BhFcEmaV07VxOK43VColWRsZTkIVejs
	 TKclbEuIimbAzfDheGH1IWraO1MW4ZVqkCL7uJAPMX2J+x1ysyldbwWXYUYpEjXT7YY4z
	 3XoGKBqxqWgdUhD5iwZ/JNoIF6Dv91JZ1LUrRZfVwdbafzz4jJlbXuBxXJ5k9NJcIrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=7xz.dev;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.170
Received: from mail-yw1-f170.google.com (mail-yw1-f170.google.com [209.85.128.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D579606A31A
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 01:17:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D579606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=7xz.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-yw1-f170.google.com with SMTP id 00721157ae682-8b7e7436bbeso2740217b3.2
        for <stable@vger.kernel.org>; Mon, 21 Dec 2026 17:17:43 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797902263; x=1798507063;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=QkI134iol98+mjl8evlFwzhV2tKsj97eqGQ2p0gEDVM=;
        b=mP4ZeeS4lPc8ELz50ub09wB5suew5f2x00J0rrG++qOXTppaLc51oaCq3lKUJ09SNG
         E/OYqzvWhAklQbRXcKEdYqB/Usd7CreGVW0i3sxhdFiDTxO5Q3Gd1cy4AIungD90HORi
         ryKB7eQWbrga1a19X76inJ6wyMudT7zd4IGeZ3uR0I6iwmC/O9dkWzaccq6LkaE7woGt
         ajOWH2OsuGCaYn/wSlotUImuJAJcltdk4dVf1cVmKT1wilFk6zgi+ly3FTcRGTaVQEje
         nUAg4je0bUDnCte5MB40Vv0zXd33jzn+vJC20jP06HM4cAkYwDE0+3ptESrY6BkYta8v
         Ffwg==
X-Forwarded-Encrypted: i=1; AL+hErFm2X409tsVkgopW2wtBYHse8CbBHbw9jH/gyBfyMA9NmAreag3GU9w/iK71YkIyOzZT7jHESc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGPBGdDTzhd0HKaZ+99IJbS+IxzhykQe946ptNsG0+HIBsOcrgj
	Nj9c+4mMNziRLvqTTI1mYEW+5xEgK0yj6kA5JWcT+os0XcUfcNb89U/bVCXVLbgR700=
X-Gm-Gg: AZFdTZdFKR00EcccQl/KKOe+pgchd+SntO2Lxel7KN2omcURhEwL4T2uLnnSkBKwGbi
	J2/SGF1zT3XoosAKRmSOqTzcL9Ks18RsEgk/NCbXLgzehgQxyAJk4JmPF4isNDoH5g6oMh8ChB3
	Jxnv7erIBP/FREH/UssM7UTowuBtgsiYQvawmzqKy8Dsr/Jyb/o0TSPRdz/WNjj2zsR7C4wgkPW
	U9T6LXF+0GOvXzGBG/eU8YE1/XLzw0epQ/oRgF9IZNrOeIuyLBiIWCDxgLJmBIL8UXpscVRIH8o
	Pej+P1orwKwYo89z46rzEAz0GbMxtaCnN7qNKXjLopVcwzIPMubcCHUMPiePT1ZmH9Ju1YE4uor
	bjE8n4eg7TSh/G21fES/wNpZU8Jf90VPeksyO8YH+VqKLjD1v4k0OHOM2SwXn1a08BN6Jk4SKXH
	zubpmMO/3pSjbgabyl5r8mFs082BU0MHjhm5sylPir2I5Gm6nn76+9QWVbjUgKb+sD/tecdm4ge
	lVxjxhEYyIZqQMtquLfGPegQVheUhN0L+bgltrfGtm7JzuyvnCkgkUkqOadPvH4LHFdeNmC1ruH
	PVKRfCkMqrsTeHgNZG/QnZ9dsdcTPlowBIKpxWPhV8QDdEWJFYqrMiyUOzkplJM3YepmbtnpPJ0
	Rf/t1zgOlru8j9zm3BRPnLLdnhJ9GAzY=
X-Received: by 2002:a05:690c:998d:b0:8b9:1395:2036 with SMTP id 00721157ae682-8b919304a27mr984037b3.108.1797902262952;
        Mon, 21 Dec 2026 17:17:42 -0800 (PST)
Received: from mail-yx1-f48.google.com (mail-yx1-f48.google.com. [74.125.224.48])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b900c2d90bsm20497127b3.13.2026.12.21.17.17.42
        for <stable@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 17:17:42 -0800 (PST)
Received: by mail-yx1-f48.google.com with SMTP id 956f58d0204a3-6820c8356e4so343968d50.0
        for <stable@vger.kernel.org>; Mon, 21 Dec 2026 17:17:42 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErE1batLvYK9XtFezKR4uFkfiXLvTMi2/grkLkHnNsEcXUmfrfY/P+k0q4qCxbDxC98BjfqzIVc=@vger.kernel.org
X-Received: by 2002:a05:690e:484f:b0:67d:a3f0:7d94 with SMTP id
 956f58d0204a3-6820e9a1297mr83226d50.4.1797902262021; Mon, 21 Dec 2026
 17:17:42 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261221-nvmet-psk-identity-fix-v1-1-917fc58ced1d@7xz.dev>
In-Reply-To: <20261221-nvmet-psk-identity-fix-v1-1-917fc58ced1d@7xz.dev>
From: Sihyeon Park <me@7xz.dev>
Date: Tue, 22 Dec 2026 10:17:30 +0900
X-Gmail-Original-Message-ID: <CAD6jxUeYqwrvfOmUh6QZJphBfDDk__YDAji0Q_ZBaYWnEGE7sA@mail.gmail.com>
X-Gm-Features: Aa3M54pg0glZ-qV-fGVDI4YIt8eWcfCUJn3MH24MrtiFuccJiaH_vhH0t7_8tDE
Message-ID: <CAD6jxUeYqwrvfOmUh6QZJphBfDDk__YDAji0Q_ZBaYWnEGE7sA@mail.gmail.com>
Subject: Re: [PATCH] nvmet: check the TLS PSK identity against the Connect data
To: Christoph Hellwig <hch@lst.de>, Hannes Reinecke <hare@suse.de>, Sagi Grimberg <sagi@grimberg.me>, 
	Chaitanya Kulkarni <kch@nvidia.com>, Keith Busch <kbusch@kernel.org>
Cc: Hannes Reinecke <hare@kernel.org>, linux-nvme@lists.infradead.org, 
	Mykola Marzhan <mykola@meshstor.io>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

Chaitanya asked me to post the analysis from my private report on
this list, so that everyone can review it. Here it is. The reproducer
is not included.

Affected versions
  Reproduced on mainline 93204efc930b (v7.4-rc7) and v6.12.122.
  Since 675b453e0241 (v6.7), the first nvmet-tcp TLS support.
  If the impersonated host also has a DH-HMAC-CHAP key, v6.12.122 is
  not affected (DH-HMAC-CHAP is still required there); mainline is,
  since fa2e0f8bbc68 (v6.15) skips DH-HMAC-CHAP on TLS connections.

Problem
  nvmet_tcp_tls_handshake_done() stores the key that tlshd used for
  the handshake in sq->tls_key. The key description is the PSK
  identity "NVMe<v><R|G><hash> <hostnqn> <subsysnqn>[ <digest>]", but
  neither nvmet_alloc_ctrl() nor nvmet_execute_io_connect() compares
  it with the host NQN and subsystem NQN in the Connect data.

  Result: on a port that requires TLS, a host that holds the PSK of
  allowed host B can send a Connect with the host NQN of allowed host
  A and gets a controller for A, with access to the namespaces of a
  subsystem that only A may use. The same works for the discovery
  controller, which then lists A's subsystems.

Conditions
  - CONFIG_NVME_TARGET_TCP and CONFIG_NVME_TARGET_TCP_TLS.
  - A port with addr_tsas tls1.3 and PSKs for more than one host in
    the keyring the port uses.
  - The host holds the PSK of one allowed host (for example another
    tenant of the same target) and knows the host NQN of the other.
  - The impersonated host does not need to be connected.

Observed on 93204efc930b, host NQN A with host B's PSK:
  nvmet: Created nvm controller 1 for subsystem
    nqn.2026-12.test:subsys-a for NQN
    nqn.2014-08.org.nvmexpress:uuid:aaaaaaaa-0000-0000-0000-000000000001,
    TLS.
  and block 0 of subsystem A's namespace could be read.

With this patch (on top of the I/O queue Connect fix v3), hosts using
their own PSK connect and do I/O as before, also with secure channel
concatenation, a configured PSK with a DH-HMAC-CHAP key, and the
discovery controller. Both cases above are rejected:
  nvmet: connect by host
    nqn.2014-08.org.nvmexpress:uuid:aaaaaaaa-0000-0000-0000-000000000001
    for subsystem nqn.2026-12.test:subsys-a: TLS PSK identity does not
    match

Mitigation until fixed
  Give each host its own port or target, or restrict which hosts can
  reach a port at the network level.

Open questions
  - The I/O queue Connect check was only reviewed, not run: a Linux
    host cannot open only an I/O queue to another host's controller.
  - I did not find whether the NVMe/TCP specification requires this
    check explicitly.
  - Hosts that use PSKs whose description does not follow the
    identity format are rejected after this patch. Is that acceptable,
    or should such keys be allowed through?

Thanks,
Sihyeon Park
