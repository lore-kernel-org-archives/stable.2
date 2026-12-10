Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796882005;
	b=tIE8z+o00+ZnVSAC1wAng3Lt21cCZL3/2EMe5CHu0qmvy5HHDuuxQz1rG5Gaxm7jWu7b
	 XyIo/biSohibWDJ9frcL4UY63z+RpuQwRgxCvLyD9RJgs8flZ40Q0Wkm/VXQR1RfLSen5
	 Bwfi4sNfVlvyIOwvo0uq6zJjQ3wWAkBedZA66k/NVaGlL3UstbQHO+i9Zon0S9Knd/yI3
	 SV7BJ7qEWnsuyBWObI7M7DgvpWUoIAVHkUcQ4yw2fvVsmElGH6ZQ2gtjbKtd2srzJqYd5
	 ePG5uTnJh4ndDMxJ3ffD7hJSLS0O6UwiMIlVXPJlA3KfJSZi8SZ4/yZSFMR4vsI7YRQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796882005;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=EI7G4Q/V3+62jFIXDIrVP1EF5eKSYynbY3bw5WPvl8E=;
	b=FgZdzwBg89U/Y5mqprp3Dd5FQa37Or1ylYp3ffH/IzwLu6RZXtUMgxcfO3OebTTZ0eN3
	 NANT6+6CKy8GujY0s0eqKnqpGyM/Q7M0+DiQu3QTjbsZlMqiO9Ge13pugOhMVLbYcGPb6
	 Insyv7uIQWa6Li14h317qOu2HXKIrpye1hV+VlQBkmLvXhblyxbxLDcqfs3jWSm1tpoyP
	 dwFU9Ry52kMGylixBX9hrsa20EDtR5DsQWabIcTFTxsCggbzAf9In8tTYjNosLFg/IdsY
	 vWW5z86yagdyN/QvKvy9p1yMhXoWj/igMECyhCHhIbGXZ+yKyHjY6kkW8s7GvnJnMMQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=flipper.net;
	spf=pass smtp.mailfrom=flipper.net;
	dkim=pass header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=qs7LimCn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C036606A31D
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 05:53:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C036606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=flipper.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flipper.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=qs7LimCn
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c521de65d01so266561866b.1
        for <stable@vger.kernel.org>; Wed, 09 Dec 2026 21:53:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796881999; cv=none;
        d=google.com; s=arc-20260327;
        b=siL0tPYnbkeBjnYEneT4kktDBWCbOuStFX3M07J1olGJdet8DhiGKPSBkgvJj74AGQ
         Jre16sDcTcCZiYFjcP10mTbY53bXdVSGCiuTMYg34MsPMTIAZHg22L3mqdiDnIlw5BEJ
         0e/0lXLzWiJOgXMX92nY+PkocQxrFM5i/Ob7w3qLBcyP7wQiJDi1CTAPCDDBJgtNQevm
         Lqe3vu/r8yHRAp+xdLO3kbIUMK8RkfSU/qKIPXLrvLx90k4bcO7OhdNSkqU/IrJTdmMO
         Bgua2ZOySlJ6Cdf6Cp2WUin8dfWqTKecQ/KHoC1GkFqLIfUJdNUaHKlaGnMpCa+HEfLQ
         pBwA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=EI7G4Q/V3+62jFIXDIrVP1EF5eKSYynbY3bw5WPvl8E=;
        fh=qJ+kneI29b8ENnI/sYjSqALKPeISJdI1UUdmXZmWEls=;
        b=Kj8GkWnbnhvd49wMJ2K9adoH3qxJKfk9sk6WRHDQ9hvq2c/dPw8Gzn9fEKFpWk/nX8
         oqIbhB6qKZw7JiVIgg2QCWNZz9Svn/GsJ3OTReb69QCdh8aDl7CjOhrPDMoKi588t1of
         Qz2zJx2+NM0SLh9wfebaG+MAg+kv/u1dCg40oJXJcF8DEnTp6mXoMcB8gZlEmrpntyLc
         vhQaJtg6a6UvUMVH6skPoVYoxq+9PSbO1W9nzfEcCW//ZeO3gGxA6tKAEFi31n46uG8F
         zP82SInG6zaQ92kCwCriq4q6qLy26PQB97KavGNv/nzib2ajM6doIHEfXMaX2ZXBE5ND
         OIvw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1796881999; x=1797486799; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EI7G4Q/V3+62jFIXDIrVP1EF5eKSYynbY3bw5WPvl8E=;
        b=qs7LimCn8Jy1JMnOLBYmu1Wpwxhhu3Fvac2Wk0AAFBHJU88Bed2x+ribr+Ihts+CaH
         cEcHrKfd6xNlh4VMbACje6+GtpHPov+t+5XdYCQikejVcJefYpXrCjG2Vly4RdnnFxX+
         m0DXNVXve6n9TVeslY+IgvjBPZWai/sS3HDMoPIO+YFWgs2CQmXIq89UPvMVB/0VGF1m
         0QZeWlR1apET25L7XfMI72yi6Q1rkRvvFayrnfHoj7s8YqMtG2jn+5WIc0kfyf66NUAE
         845bq6cpc8jc+uihxF+YioyAv1v8Pl2ij6EvMb8iXcnthECbnquaNz1vtv90GSjLlpgT
         4T7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796881999; x=1797486799;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EI7G4Q/V3+62jFIXDIrVP1EF5eKSYynbY3bw5WPvl8E=;
        b=MDn2dT91PnSMLcMeEHxzUX++4PIMcwwTLNX8iDn1TpFrqssd1QFQeXl+I+edw+/7O6
         RF2W8jQI/m5fbRADd+W7+/U56vOWHNTaR1wYU7kAUVU2gmbyVIUJG0sV3AVnvTCdQ22q
         F4TqgKhdg2MXgeXf/jl9S1S9GhfdDYgecZxcuFOmvmmJ461ItWUID+NII8cpJU9i+COL
         pAhdQ+A8PhMc1NH1P6T+wa8wHzjiDx/Ph2fs4Ht9HLtx2hR8OY6bIpStalBPceTaCsep
         /vP4CjMhPMdbf5vBFQg7pfTcPr0NPbqMI7c1E/bm81AvlFHFXc+0AuTfsV5b90qfoW0U
         5l4Q==
X-Forwarded-Encrypted: i=1; AL+hErHjUCexql1Cct/UGmC+zi9UMfNaamwPjGE/gxHYvqUdMcS7Ycz6Bi7CvHKSAE5JS2N0JSLjZX8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGSHttw4c7m83CI9L04TyoeeRPz89TMyIuWiiVE343eOUAtihGv
	x7FuCEKU19E8SSKcO2sjWdcDjTs1P7yElaGFDbZcKUVkknykHT2E2GoYl0jhelfkcQT3rt+oqUg
	nspqQDHX2FEazeDfKVlDyMd/3G3idsaH5lyZvTbR+yw==
X-Gm-Gg: AZFdTZf/hyGctKIZOEo9hgSjRJkGrEY4iQBQ+q2Jtp6zfKeVbH/cRd2NWsyX/Up+M0z
	AmE57fxxBxEyG0Ht4wo01hhl0ri0Hqa9bQOrewsF8sPTqZNIIfj+EE9YfqS/5T+KcRoFgmSrXYL
	Dn7DgzmXtqEdiEa1cpQrCbXJRMp56tUelgoMYv+BY5MNqo7vXaTWXXBVSMQBLNA7k2agaR1pGLI
	i+9To3s31qhWkSVTvFgu+cEnXNIC26RjCoJvakeafxctPKmoaNQH4m+I80J9Zhd2YE5HELlSSDk
	ow/bEUHhbYW9RnOVlVTDoRBPyJl+W+Ae4caSloCVXciJkmHaJfSi/KRKTXTQTfmL6EhiqKFknlw
	uPUdrwh9hrDl8gvYYJBiQlJN4idhvDBWuNSLLKTBt6uPY8am7N5qAuXPPmYa9TKSy2mjm7A==
X-Received: by 2002:a17:907:a4ca:b0:c24:4128:c19f with SMTP id
 a640c23a62f3a-c559645612emr396623166b.11.1796881998957; Wed, 09 Dec 2026
 21:53:18 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209-pca953x-level-reenable-v2-0-cc0431b9484c@flipper.net> <axlveP__WUTct3uJ@ashevche-desk.local>
In-Reply-To: <axlveP__WUTct3uJ@ashevche-desk.local>
From: Alexey Charkov <alchark@flipper.net>
Date: Thu, 10 Dec 2026 09:53:10 +0400
X-Gm-Features: Aa3M54oyTtsvJfnla_-kHj2_g4gwSYafvDB3DS11GK1C4lguKNIjQizK9wfEXCY
Message-ID: <CAKTNdwHWELc+E310BjvfesTPqqnFPhP4uhPje4PSeKK_hT3uGg@mail.gmail.com>
Subject: Re: [PATCH v2 0/2] gpio: pca953x: Re-check level-triggered interrupts
 that stay active
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Linus Walleij <linusw@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>, 
	Potin Lai <potin.lai.pt@gmail.com>, Emanuele Ghidoli <emanuele.ghidoli@toradex.com>, 
	bui duc phuc <phucduc.bui@gmail.com>, linux-gpio@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Andy,

On Wed, Dec 9, 2026 at 7:10=E2=80=AFPM Andy Shevchenko
<andriy.shevchenko@linux.intel.com> wrote:
>
> On Wed, Dec 09, 2026 at 03:37:07PM +0400, Alexey Charkov wrote:
> > The pca953x-family expanders only interrupt when an input changes, so
> > the driver's emulation of level-triggered interrupts misses a level tha=
t
> > is still active once its handler has run, or once its consumer enables
> > it again. On a Rockchip RK3576 board where the interrupt of a FUSB302
> > USB PD controller goes through a TCA6416, this loses messages in most
> > USB PD negotiations. With the FUSB302 handling its interrupt in the IRQ
> > thread [1], the driver stops getting interrupts altogether after a burs=
t
> > of USB PD messages.
> >
> > Patch 2 makes the expander read its inputs again after handling a
> > level-triggered interrupt that is still enabled, and when one is
> > enabled, as a level-sensitive interrupt controller would raise it again
> > for as long as it stays active.
> >
> > Patch 1 fixes a deadlock that is already there: suspend calls
> > disable_irq() with i2c_lock held, which waits for the IRQ thread, which
> > takes i2c_lock to read the inputs. Sashiko found it in review of v1,
> > which made it far easier to hit, and patch 2 relies on the fix.
> >
> > Patch 2 does not cap the rescan. A consumer that returns IRQ_HANDLED
> > with its line still active storms on any level-sensitive interrupt
> > controller as well, and a cap would drop a level that is still active,
> > with nothing to retry it for an expander nested behind another one.
> >
> > Tested on a Flipper One with the FUSB302 interrupt going through a
> > TCA6416: Ping floods from another board at either power role, suspend
> > to RAM woken by a single Ping and under a Ping flood, and USB PD
> > negotiation with an iPhone 17 Pro. With a 50ms delay added after each
> > nested handler to widen the window, v1 hangs in suspend under a Ping
> > flood, and v2 does not.
>
> Do you need to add anything to the documentation?
> Documentation/driver-api/gpio/pca953x.rst

Not that I can see. The documentation file describes the hardware and
the driver's intent; my series here only closes a couple of gaps at
the edge cases of that intended behavior. I believe implementation
details are better explained by the code itself.

But let me know if there is any particular aspect you had in mind -
I'd be happy to expand on the doc, too.

Best regards,
Alexey
