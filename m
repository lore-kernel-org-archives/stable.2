Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796882766;
	b=cdE19rb43Kclw5T2ofp7jsO8wzGfhh5esL9SNxsGHzN1Gli8Rk179YRlg0KpGtBfxRAP
	 sTAjiPsMUgpUUDURBA8DKjuU6qPvBVzhgl4sUuJGmR6T4bwmii7tigQPu7PrT8LGol2A5
	 604xIewQLhWYpE89WkKuqFrg7TkZGEGC7hSYQTIuGAp7QorLtik3sqYRYA31KNSfZFHgP
	 ABoXfSd3pysGp9ZAsOCKX9lHl5KJs5uAs4rdFGcIExh0oYrsywiFgFf4fFM+SeO6fGIXZ
	 9xE6r4oo7aBxhmgvJmBvB2KdKXblJh6AEOPt1ezwOvMybR9TbMnStkqxU0cUjP5pkvw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796882766;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=g7GuoeINcIet5ecMxaehSSc4+2LUVaklkXFUcqCrBME=;
	b=fh/ZDakSmcFArLy/L/hj9xQEJiugEFaICWnA1QqCIYpBY66ypRJUwjuXBf0c4rmw9D9w
	 4PLuL72i7nScFleOX2g6a6mRN8mrkRFsbFxROfurXSaQACxAIK9UD3hs0Ch+mFjYU9EBt
	 riPhuM08E/ayMKmm3XSr1qHP25u/uGVo7xr/YHJaTVJYSvQScI3SdhYMOltZvTxx0xGuP
	 74s2c9qtTXST+/umRRrxTHjGBnyRO6DUb9Y8R/C4o1S1kTXLE7G0JrhlXQiby/NOIgFvG
	 sbEhkhtd05S3bi3GI/qnp4yR0xlv9gnwRBHpJSesll0QWBdTExaG6YT/bAI4Y5FVOpg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=flipper.net;
	spf=pass smtp.mailfrom=flipper.net;
	dkim=pass header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=nIaM8I05;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55B8E606A31D
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 06:06:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55B8E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=flipper.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flipper.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=nIaM8I05
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c5545be0390so261620366b.2
        for <stable@vger.kernel.org>; Wed, 09 Dec 2026 22:06:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796882760; cv=none;
        d=google.com; s=arc-20260327;
        b=mJTJt8AcKHmr9KmiHlAKZkYkYvDd+muH1hHIT1EzZXMUbhP0krcrcwG02P0WpJpVYF
         MuBdYztMLNPOLq5nrtqz+tSwxYk2mceptTPF4i0T0CGtOUOT+xJiRLkts+C7A6ql4xWG
         C+hqlSh2+yaEnhvoqCwTF1K0BqaOr232P25qzUSlnOFHzGL4dONzuGm9c+qOBFFPOmM4
         XhDdvcBP6o5ijGpEN0xwsFCYu4GquUZfrbNex0mL5Kvm1T0N8HSEkuiAy5ZI1e/2a1Kx
         hlInfCFQjt5SzQTKxK26ZHadQCfzB+vM/NGrTqG7PWFbaOwY1eIg7zb2RzNON6OwPNsa
         NZbg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=g7GuoeINcIet5ecMxaehSSc4+2LUVaklkXFUcqCrBME=;
        fh=d0USHwHjixlZb1qRsLHpv8+1GkxKjNEuqLM16keCdDI=;
        b=CiWLywzxFiEhA4eKH2SxqBqqlORFwrmKMlmkPIhQKse71W91upEmT/oZugeP4nl1hK
         HQPV/T2WEgfdTnMDAaaZVEkYvMFrQHVYD37zkQaSZFaMPjEAUXGTSy3x+VdOpm0tFI98
         4LoEGgTPD94G64jM/UcSIMEyPT7t426EK8s0O3tjwmQozzrsAWbtFBMX/spC+MLesA44
         9c0ZdYW1123pRbUm8Ucx7dfaGO9Qi1MS9Weu1mh8WELQtKqANQWn4iy1M9C78TATi9om
         hFD8eNoNX0TVt7GMtkJjd9I+g8te99Oa4EElY4XG/T1MCk7Drg90Rd6CZl2s3vuoEN0t
         qqAA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1796882760; x=1797487560; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=g7GuoeINcIet5ecMxaehSSc4+2LUVaklkXFUcqCrBME=;
        b=nIaM8I05uw6xmMnl1MVU/Lt9vJAhpJJZOxNeNelwV7A2kRItf7n/XHVagyjBdsKAkO
         7yAYDribC4oNsZIeh+s3KeRnGmzViS6oghSSf3ChobFe+IiAfNq0/1K4uEbJfHp7LVDw
         PWnsHiNYgNml2wgIQgGnMgxBp+SIkykunU8/9kXJCwZkCTR19zIZT1e9rvoZi8FGVrHD
         pXpJxhcPHWO3P/aYMwArcPB/7hPebN1auhqj3MzKImAZ6emY57D3J9/0dWZlU7y6QwvU
         ygD9dei81ntF0FODgw/SJolDh3MA83QFN/JWs19oi08k4mEvvjiGrV5u0H2uunf3vNkI
         3iHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796882760; x=1797487560;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=g7GuoeINcIet5ecMxaehSSc4+2LUVaklkXFUcqCrBME=;
        b=FAnj+ZIPubjJQ3r0pXgrxGPo7LU5QNbKjIHx3aEKTFt1vCqX93G1bciTdUOicRxugY
         6PmnWPMun4kvN3XvnbNGI16IMxZ+RIgsZgOJJXsVHqmSpOEkezYf0JDVBW18cnDeoVqD
         c39W3vsVKzJUnmw+PHuF2jr/qPkMjKNpQWOpABxD+6AvKU2LiCds++z0fMjjBiJpZG68
         fag4LLOlu1VR/dX1ZGXJ7rrt/KnMIUQKaja4ewTU54JkS7/ZAh3UJ74PZXezD5AVMzBI
         gWehzKvpjzVEaf3xRYiZeIu1Wgo3i/zxk0/cH8sXJTP6VqxXR14JT6oty0wq2SPTgM8u
         prfg==
X-Forwarded-Encrypted: i=1; AL+hErFaaVQVm+BDkYLNfOXgtK4sh941TimXfoUiynbEqJBJv0XaphLghzwSatKnU3LFENEYxupKxoE=@vger.kernel.org
X-Gm-Message-State: APuU4Z8h9iPcWFeDX77RzLFo8EP+JFmk77SnSZ8gVG8jwlwHTRZX9RwR
	Qcl3MXnPn9Ra933P8TNpIDEHK7wKBtIWPZhVm3We41yCheQJF00myv1UC7l97O3UThLkge9Z/dV
	UgD5m96Mr27yjBJrQCcSN7eCPcGtXWJ5Xo0i1CfpXBw==
X-Gm-Gg: AZFdTZfhdeUDv8wRfEqHqqaAjECHEX1PGhVPy4mP75XuFcgz+OkaoxVhR1BFGAAmnIX
	SsCH3ihGE9X/iFu7HNVcRwhOhvoKAPMX/W2KAouBKvRoM155f6UN5Qaf8yVcPdMMOPb+GtfXRt6
	eVWgcDTqAQJ4UI0bdU0/ca9gTFcw4VyPyoZDIaucrjaEyeCI/BsjvlX3XC+J5V/Ki06xNSN4MBw
	SF4sYWNxcIKnKMq1OiSC4lkS99qa+KSSJwALRnd+zADI7dUcMkhL5cUNpr+lpew840sWihJOe7k
	TqRusu8ENF9QgbDjDdDeEAcFNbxdik7d16FE9ohWHCgHBelpjWuJCQgHvwf5zB0+D6BQKSe0lT4
	y4mUdEY0+HjbriSU52hPfo/SS1967hE8Y948JG2Q9sqjdtOO2RyAgvBL7IfRMlfD/5MMwzg==
X-Received: by 2002:a17:907:7294:b0:c46:8913:d89d with SMTP id
 a640c23a62f3a-c55965d50a6mr358453566b.14.1796882759746; Wed, 09 Dec 2026
 22:05:59 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209-pca953x-level-reenable-v2-0-cc0431b9484c@flipper.net>
 <20261209-pca953x-level-reenable-v2-1-cc0431b9484c@flipper.net> <axlwCzshsLmEfqYA@ashevche-desk.local>
In-Reply-To: <axlwCzshsLmEfqYA@ashevche-desk.local>
From: Alexey Charkov <alchark@flipper.net>
Date: Thu, 10 Dec 2026 10:05:51 +0400
X-Gm-Features: Aa3M54rjtTVn-J7LoRT5jJFGq-5uMRND7rIg72qgDCa2N3HSPoluvpbt26CiL5U
Message-ID: <CAKTNdwHDvgXceeHi55Y4hB2CwqewsxWUCj2+KgWHm-c8x4geeA@mail.gmail.com>
Subject: Re: [PATCH v2 1/2] gpio: pca953x: Don't wait for the IRQ thread under i2c_lock
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Linus Walleij <linusw@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>, 
	Potin Lai <potin.lai.pt@gmail.com>, Emanuele Ghidoli <emanuele.ghidoli@toradex.com>, 
	bui duc phuc <phucduc.bui@gmail.com>, linux-gpio@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 7:13=E2=80=AFPM Andy Shevchenko
<andriy.shevchenko@linux.intel.com> wrote:
>
> On Wed, Dec 09, 2026 at 03:37:08PM +0400, Alexey Charkov wrote:
> > pca953x_save_context(), and pca953x_restore_context() when the register
> > sync fails, call disable_irq() with i2c_lock held. disable_irq() waits =
for
> > the interrupt thread, which takes i2c_lock to read the inputs, so an
> > interrupt that comes in between the two deadlocks suspend, or a resume
> > that fails to sync the registers.
> >
> > Disable the interrupt outside i2c_lock instead. It still stays off for =
as
> > long as the regmap is cache-only, and should the thread run on the
> > restore error path before it is disabled, it only finds the inputs
> > unreadable.
>
> Can you use disable_irq_nosync()?

I could, but it wouldn't improve the situation much, because the
interrupt thread would still fire and hit a cache-only regmap, all its
reads on volatile registers would fail, and it would keep the
interrupt line asserted. Only the deadlock would go away.

My patch 2 also relies on the synchronous wait semantics for its
suspend-abort decision and for avoiding a data race on the
irq_level_active bitmap.

Best regards,
Alexey
