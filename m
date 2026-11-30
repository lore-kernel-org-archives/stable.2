Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796064596;
	b=gWJQqrtS2wXx6NRmIE39LpVhL6AreDJsxvYo/PYxCgKVHkLYdzZqvZ3uRZU6KyGgEfFU
	 vQuPFNtFuNPYoqZEyY46DHW9OCasM+BiMLxPHA5msQDSA5b5l8IrHKnJdwYjphDGhG1WD
	 pYHgX6JW3w7VXkwzgBlo6I7uiTS4bP31UnMtuBKfhtUmCbzBAc5ZDwcGqffH8U7fFhwyo
	 76AakHGjwUtK7gn5ynEbYdELTOGmQCwSTUSb6l04DXIjcNPcvlzAvVNLHEXY/Jg4EFZu5
	 tBgdKHEHH5CfAMDeLC8JI+GQBzLBRif2lKNT9V5Vv3wd+0u9RsTvNZjNHEhfFIVQWWw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796064596;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:MIME-Version:
	 In-Reply-To:References:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type;
	bh=gvuEUBdlnCtguS6+JFfoCzSWlGLWwZSqU6Iun+obYgM=;
	b=D/nXQZX2vRgZgdNiTGx+5b2u5L4fvgnMdBxjNUjEAi77KrC9dSnv82XI+KIGvZlwnDdM
	 OgeqJdX7MjcpqljqdRWmIkx2pPNIXT05r5dxyFOBAj35aGeMdc8wHDdKI/aeKcQ3tgCzD
	 t1tiPyOmKLqUDvIXuUsPW68L3uj1d7X7fYJw9TowjjrLjbO2YWOslSLQNJkHrl6eab+fC
	 wGBJrVw4jZevARAIPJTufks+pbhRf3cnJjqc3tgnB4RIMTLr6iyzWBO2c8i2vPAzS60Zn
	 OlXir/RelhqJqUkG4jCI4aL7bYD9tinEEAWCufu37dv7lvChUmErWlB12eFADSq1aDw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=certik.com;
	spf=pass smtp.mailfrom=certik.com;
	dkim=pass header.d=certik.com header.i=@certik.com header.a=rsa-sha256 header.s=google header.b="WC67gUI/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.53
Received: from mail-yx1-f53.google.com (mail-yx1-f53.google.com [74.125.224.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B642606A320
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 18:49:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B642606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=certik.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=certik.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=certik.com header.i=@certik.com header.a=rsa-sha256 header.s=google header.b=WC67gUI/
Received: by mail-yx1-f53.google.com with SMTP id 956f58d0204a3-67c0bd676eeso7515761d50.3
        for <stable@vger.kernel.org>; Mon, 30 Nov 2026 10:49:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796064594; cv=none;
        d=google.com; s=arc-20260327;
        b=CkzGDHO4T2b/5+F7EEsoU9CGcLP0vsGZLAiG8KX+rJn4B8/CyKsrV7JJIxY+o1yBN4
         HGn6dxu1Jh3tuzeqlH25jU9texO2KPExCBMuqdZ/zM/zmK8d3Y2lHLlikTvrFJPZ+hLd
         XEh+f1BgPnaUe097sHIIROjjcWl6Sq6j1mZe4tIUs9bwC5bjKjlN2pZ1pJcDoLQdO2Y3
         rx+qMJlz8lQ+hfu3MSGhO6zBueEkWlkN9Ejxv7A575MF4CAP8dLPTt3+gV82J7gZJvlW
         SVx//t4Kf5nTt5nc8JO4h8ihkpwYgb2AYUAI6HGybIecVNTWMUBQMolL1q6T3z1P6bbY
         +1nQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=gvuEUBdlnCtguS6+JFfoCzSWlGLWwZSqU6Iun+obYgM=;
        fh=YEO2aQ4wwQtpTZI0M2HoVk45zYngYUuQD6eX7s91H5Q=;
        b=fHyM7kQROv7uksM8HIon8CKKTOKEvk+WhW/nNW/Ku7clw7pyoc0zhDRTWyGtvXFnK9
         dabcjePRbWb1h+F1N4rATGAMBjiGZa+GgcZ1zwo5Cg0dAbn6KvnkACVl0IwvcIlJHxYp
         btr9QwZx4s2qSBiBO2vKU82GAMcfW6fmYQQ0+mRgGIdeb6o7yzoFJE6+vVLK+Pd1rHEl
         52GD736oaSF/TxiZEYZd1MT1TGEcjTCb+5Qnjl/3RLmp5ZXUUJc9qzZ01s0lajF876pp
         xJ9ZELfsn4W2ZEK7KqlR2I2oagGruBqJF/MP2XyL5rW7ZaWUKNxUmLJjsJNthi6QpC92
         Khqg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=certik.com; s=google; t=1796064594; x=1796669394; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=gvuEUBdlnCtguS6+JFfoCzSWlGLWwZSqU6Iun+obYgM=;
        b=WC67gUI/SwU5j5ycneZdjQOa48pUfztop63s1Z14sIxC7c3FGEvIl13iy4eITujlx3
         9EG6tB2fvESIcPDsOLNFIuyYUZc63vfmQ0UoARMehgU3UQ/+3A/9uhh4zET+fWjWI9k+
         VG2tdTHT30Oz0rp8d860Yx2dQRBQuaYu4oG/Q=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796064594; x=1796669394;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=gvuEUBdlnCtguS6+JFfoCzSWlGLWwZSqU6Iun+obYgM=;
        b=YzcgMIp443JHzo3PUmoDrFtppYH76cBspxD3AXHnYB7Vcrxjpu6zuJWBRmNZbdK0h6
         nkHmgEffQA50vHfShawr6x+EbIceemDV01B+drdUyh4YC2KqXTbYoqHI1FqizC9qJlOS
         x0MwcFjJkSxS933x1f3ZC09IKo10OEKi0KhMNarLPgh+EvmSZOjUAsGujhf3trncreDX
         vNdN1o/hDMrV5HGcaG2NQHAw8Ziyqk883+5fx47m0NorV6nflcQJ4EewR63ok/FBoSbI
         2w4p13J4roInTHhb4uPNH4yizVxerujGKkwxhsMz+m6a6kSuilWI5mwRMlcOu8hkK+fc
         P8GQ==
X-Gm-Message-State: APuU4Z+1GXTGGTuz5qZb/WEhggoN5Okzsq5DieGwy7XIAKDsJMRRupiQ
	vN1ByoVs4xmdHjP3KUJwctY9RuDuP8DBfT5DkFgjYQLhGYoTs8UNcA1BO4K1KKzL8Vde9qlFQel
	aOzFq6S+XTfSFFgIXKB/q6YCNn6uk/edLprxOCJNsbg==
X-Gm-Gg: AZFdTZcF2kfrBC4ADkq64aUjU94auWrjE6UVbxA+8xgvbgHlRIl3bU0vX21tJQP4+c3
	yX3wIakVcgXbbMW9nZ+JFUTiAjX0lQPZ3uB0DqekVyYQBUuUEE3yrD6ACfoYooEMn8QRri60V7V
	Sz+yBYHyAGRVNMFxd6UalzL1uxe2tD1aKhEK8thfBdE49F5ZVjVPwfzpt1kzvZGO9R+70Kp5ZIE
	gRhO14guyl2IT+63ZwrmP8S4gGjbu2FeBCdzvgysAPCQN6VrJ6GYlkUf89S/ixd4FHfKPNg/Khj
	gq7x9sQ5wsZ1HlBzXY0XNfbqjYShcy8j3I7j3nXW3RRpvzDig+7Td33mWIykUHwlbv7I7eN9rCp
	wobxdZQMR8J3fEBeG1MFMtlAqaKr8w0ulEs6nMqz+6+7CUEI+W+OkTWYGzMe/pEye39ZGuJzhs5
	yw1kD0YT5595fbh2WoDdicORpYsVSjwYxmb5c4KgoglPzlmiUUHhineMnakpXx6T8HEY4hmzP1Q
	NU70Oq9D8K3y495j9VYrvWgyqtzVNuJxXmp
X-Received: by 2002:a05:690e:12c6:b0:67d:b4d7:6351 with SMTP id
 956f58d0204a3-67df44b86fbmr16345498d50.95.1796064594467; Mon, 30 Nov 2026
 10:49:54 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 30 Nov 2026 10:49:53 -0800
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <86ik1exm5h.wl-maz@kernel.org>
References: <20261128-vgic-66-v1-1-42c9b298dd47@certik.com> <86ik1exm5h.wl-maz@kernel.org>
From: Dickson Wu <dickson.wu@certik.com>
Date: Mon, 30 Nov 2026 10:49:53 -0800
X-Gm-Features: Aa3M54rDwGRzAInxAhiQAv6xo5ZGhhZTfqsJbVRiQEzzQ5AE0LkrS-vz9_afrdA
Message-ID: <CAFaZ9eqn8egtLDD5L-ARiYyr=Buv_8ZzYdrobdTNt7g41H=EpQ@mail.gmail.com>
Subject: Re: [PATCH 6.6.y] KVM: arm64: vgic-v3: take an LPI reference in vgic_v3_save_pending_tables
To: Marc Zyngier <maz@kernel.org>
Cc: stable@vger.kernel.org, Qihang <q.h.hack.winter@gmail.com>, 
	Oliver Upton <oupton@kernel.org>, kvmarm@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"

On Mon, Nov 30, 2026 at 05:30 PM, Marc Zyngier wrote:
> You need to add a lot more about the way you have massaged the
> original patch and why it actually workds, because there isn't any of
> this commit message that holds anymore.

Agreed. 6.6 has no lpi_xa, so the upstream text describes code that
isn't there. v2 will describe the list-based version and why it's
safe: the reference held across the unlocked guest accesses, and how
the next entry is picked up under lpi_list_lock before that reference
is dropped.

> Then this code was never exercised. Unfortunately, merging untested
> code in this area is probably just as bad than leaving the bug
> unpatched. You really want to at the very least perform a live
> migration of a guest and verify that it works.

Fair. Please drop this version. I'll only send v2 after live-migrating
a guest with an ITS and mapped LPIs on the patched 6.6 kernel, with the
pending tables saved and restored, and I'll say exactly what ran.

Thanks,
Dickson

On Mon, 30 Nov 2026 17:30:02 +0000, Marc Zyngier <maz@kernel.org> wrote:
> On Sat, 28 Nov 2026 18:28:30 +0000,
> Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org> wrote:
> >
> > From: Qihang <q.h.hack.winter@gmail.com>
> >
> > commit f5b8f203bfc07a5a257dff859e66d2c500f9f509 upstream.
> >
> > vgic_v3_save_pending_tables() iterates dist->lpi_xa using xa_for_each()
> > and dereferences the returned struct vgic_irq in the loop body without
> > holding a reference on the LPI.
> >
> > The xarray iterator only provides temporary RCU coverage while looking up
> > the current entry. That is not sufficient for this loop body, which reads
> > fields from struct vgic_irq and performs guest memory accesses before the
> > iteration completes.
> >
> > A concurrent path can trigger this race: the irqfd cached injection path
> > (vgic_its_inject_cached_translation) obtains a transient LPI reference
> > via vgic_its_check_cache() without holding kvm->lock, vcpu->mutex,
> > config_lock, or its_lock. If guest ITS DISCARD then drops the cache and
> > ITE references under its_lock, the transient inject reference may become
> > the final one. When vgic_put_irq() drops it, the LPI is erased from
> > lpi_xa and freed via kfree_rcu(). Meanwhile, vgic_v3_save_pending_tables()
> > may still hold a stale pointer obtained from the xarray iterator and
> > dereference it after the RCU grace period completes.
> >
> > Fix this by re-fetching each iterated LPI via vgic_get_irq(), which takes
> > a stable reference, and dropping it with vgic_put_irq() on all paths.
> > This matches the pattern already used by other lpi_xa iterators in the
> > vgic ITS code.
> >
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Qihang <q.h.hack.winter@gmail.com>
> > Reviewed-by: Marc Zyngier <maz@kernel.org>
> > Link: https://patch.msgid.link/20260807025534.34125-1-q.h.hack.winter@gmail.com
> > Signed-off-by: Oliver Upton <oupton@kernel.org>
> > [ adapted to 6.6.y: pin each LPI under the list lock before use ]
> > Signed-off-by: Dickson Wu <dickson.wu@certik.com>
>
> You need to add a lot more about the way you have massaged the
> original patch and why it actually workds, because there isn't any of
> this commit message that holds anymore.
>
> > ---
> > This one never made it to 6.6.y. 6.12.y got it as 4000462866bc, but
> > 6.6 still keeps LPIs on lpi_list_head rather than the lpi_xa xarray,
> > so the upstream patch doesn't apply. The backport takes a reference on
> > each LPI under lpi_list_lock, drops the lock for the guest memory
> > accesses, then retakes it to step to the next entry and drop the
> > reference with __vgic_put_lpi_locked(). That's the same idea as
> > upstream's vgic_get_irq()/vgic_put_irq() pairing.
> >
> > Tested on 6.6 (e2bb30811e06): arm64 W=1 build of vgic-v3.o, base vs
> > patched, no new warnings. Both kernels booted under QEMU TCG with KVM
> > initialized. The KVM vgic_init selftest fails the same way on both at
> > memslot deletion, so it doesn't cover this path, and I didn't hit the
> > race itself. Build and boot only.
>
> Then this code was never exercised. Unfortunately, merging untested
> code in this area is probably just as bad than leaving the bug
> unpatched. You really want to at the very least perform a live
> migration of a guest and verify that it works.
>
> Thanks,
>
> 	M.
>
> --
> Without deviation from the norm, progress is not possible.
