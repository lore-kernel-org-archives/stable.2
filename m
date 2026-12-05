Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796440373;
	b=Z9mgReQJU0JUOxW2gRYGUGuS9o3AikCFkbjVg1zyFHwJwZ7inblJb8mIHcNkLexzMFJC
	 SB9kKgX5jsiy2QAJnfp0zEVpbFE74u2D1ditZzWPIOU5z8HbE5uBbkTndcsknwmRo0NuO
	 rjvS0h50/uGDDZ2Qh2N4FhGzbBfGFrbG7NMSUH8Q2ZD1nctDrujeOfbGdYLMypcws1B/y
	 Um4fpPWXGAJ1bbsEE9SRRnLls7K7/DbKZCYpQoqRvJBj5x9gonL0sVyfpXNodXBgAhc1L
	 jNMvmZHhA5MeFeVRa+GQVyDOKkCRK1KVcFTvFT+pw852SDC2JssgMqZBlfZ7hneGGpQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796440373;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=EmajhGSdpAGpR/jv5w+SkKhBS4xJYbESeDQ/WZRdpK8=;
	b=er2glcNElaMTLGplAV5GIlSOPrUw6kp+eBIvZ/swslpRdy2AJC3Br1xxmKBOFg/wNwCW
	 ToM5XR+iXcUVE1/G6n+bCgobaLvJvtGMQ2OBMQ/yCHNEV8E0Hyw7KrA8TqImyVUZHATQg
	 rxPKhY4bGQlD4Y9aX3u+Zj3YPWcYwoYOD1gdrgRrqxE5vkgRcNApHwRaSt142gPNRVL5E
	 WYrzBvXl4danKkkoneqlwjo6TWD4Dwwgadfhjh7QJI0KSNg7u7Ntie4lx+vE5IGKsn/PO
	 JaaCw/chx+wbsRB/FYXRyLkGgO9WyCi8RP8QJ7qjTt28IaI3nKN7/vaZksw6wvqOU4g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KG8u9+tI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02F4D606A322
	for <stable@vger.kernel.org>; Sat,  5 Dec 2026 03:12:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02F4D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KG8u9+tI
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6b87a1a2babso4335807a12.0
        for <stable@vger.kernel.org>; Fri, 04 Dec 2026 19:12:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796440371; cv=none;
        d=google.com; s=arc-20260327;
        b=AuaKth6V97pDpHTLp6NA0z0/LrrCKmN7UmnDDDtCGqcF+VUlNBn38r3q9uGFHrb2WT
         d/1tXaIIvUT+46OvHOLosClZf/7oh3GxMAkCOD0sMpXdZx2d5ij92jdA0m+KV2Zv47uC
         DDQCquav42UFluHJouN173Z2NsNjkTbiWXHi1wuL6U2wxZi2+vbN5eNX/m9YAQZMtqPq
         DSQJcjkuWyAI7RdvzXXSw7lMibMVI4FpnrhlCd9q2AS+dwzHZ7MgMF2d0ryYPquN3nLA
         iMviaczmH5VAHQXDzCq2ckKdLjdueXxQ75h8LrTVVRuCWIFD3FokKR9IK2dNtp2wL7kk
         9zfA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=EmajhGSdpAGpR/jv5w+SkKhBS4xJYbESeDQ/WZRdpK8=;
        fh=w4bzCRrYx4wn2GG29XJub3U+L+GLqxnFT2yQE7fAj8g=;
        b=YXob/sQNptLeCZ05welaCM2Ilv9XIM884Bcidf5KmVc+EeUSjjhjiNHyCzWXr31gR5
         irhqUOBWt6d1a8kSCvJjvDrDlryW8y6pAcOaoZBr//psYDT0ge750qcNWYry+LFk4RAA
         VdHqGcUhwQ3oettTtuNrmsc5FHezzt8nTjhrCppYu769S0poyY+h4HK3i/wdTqyOHxMO
         eaixNzh3V9QSfX48RU1eRM4qotO3+6yJAm3NJjFDRHZvJ3iENE6CctbYH86fqxxbbueb
         PGyrhFoumcAV6+Dy6HsGoTFoFo93nwQn7PSsog1WJtLIDHIdvyy7e3tT8fNLidWERTtr
         r4iA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796440371; x=1797045171; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EmajhGSdpAGpR/jv5w+SkKhBS4xJYbESeDQ/WZRdpK8=;
        b=KG8u9+tIl8oY6J1j0WqpMBu7vUWSxFAfN1CU/bqxu/KSlC3JEpprYc3dNuoXQm0ghE
         1kBGqVnj2NrzMFQoQsNBnlcHGoWqD6LLM+N6PSF3Lj8yROAKyZ5LPCvg/ImB7j7i2wFv
         DJZyNNv9uGsJkPkTxfZ7mNP9+Z12rJX1/eghD2Gopp4+lzD02ZMch47nx5Y71z/gwIE/
         zk9Pu5wr1BB7wxvMURuRb5sTFYeDIXOdZeML6BAwG3mh+Vez3BA/0rWoFLO6q0/lUw0+
         nQ+dSJDLVqX0n3GMX9E+eoOt2wvXJtVM8sh+rUwKnoCgflcxT8sZDlg2Po13mVoRUD8f
         zbtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796440371; x=1797045171;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EmajhGSdpAGpR/jv5w+SkKhBS4xJYbESeDQ/WZRdpK8=;
        b=lnO3jQERF62oNWttfIl2KUq1mvJek61v+xPZuxLE/yCGsXSnhc+4p9L+Rjizipwf+S
         cQVcsRDrzNZA4iTV3kMRZmEPOirVvcBonEyviResqfdFcjEMz1kAa1+KbxpPae/5x7yT
         r52BT8IH3bV2xqa0DgZdl5qPuuH/xP167Iq3tjTJ/4IqiT6IHN+dVQM9cUepZjiYwzVY
         f0IF3Ngrnz17aSPEusLu6PHYGjq0a8TPs7RfuVKzV/GTPrn3JZNrwlXyKS2byjKoNx1I
         vLYEc/3Qzm+X6XLNUEEwhp3rCTC90cHoS54zkeg2prNQS6RPwsMRu7jXPiesSgSQjf0G
         vb7w==
X-Forwarded-Encrypted: i=1; AL+hErH3D45tdaHvWM5U6/lRS1fl5DjIVD1pYButpWWGB6p+8VNJgi3GT4mEoJtObaEsqYYyqaWA2r8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHMSi+hdcGq27Fmg8zCJAFSZoeGQ2DIkLNkVtc7hUuRJNAXUZe0
	ym4/FIsj8pWpCbVBfyBcPIWUAIGty6P+9krMXJIZaMtOJs7ISD8G2A3U/mlUuwOZrfharfqScWv
	huLEzqNbXwx2ZCLuS44v8AFDSOg3P3hDGIA==
X-Gm-Gg: AZFdTZeh5uCsW8RMJN8aaRbvmRxcpCG5gqQtvlvfOjEMUwdnV9K0yUsK/pOvQYuftmP
	92ZnQdglU1RIpT/hEVj7rRxizGITP7Kocc/SppmCzAYx1CJoab7udrVXdQsPt0wmw3lBhmuCXJe
	1q130y3azYMWAJR6uYpNoeiw6DTAaOlQ1Od0KisfABuKZY8URJkwe9iXdWFEFN/tabrqCuLcgS+
	KL57q1lufJEvYrctD6/sTzNbZIHso7CnbFEUMyFnUH8v2THlMAlSg9Aawhe+uPs3lbcFykdXEi3
	Me7wgSJHjUftUjN+bTteqx9yvgPKZ3x67wNImbG/I5/95qOYU3e4imtuf/s8OdA5mUJbccdJ86e
	obvhGx/oLcos2FRcY1WfdciL8i+Dg4xbHlYCTBxqpkXon/s5LGlrcvdl25lpB5wcjx9uj05rDa5
	4ALCJbnYHZPLabjx17FNHec8ljp8G/txBYUnwRdFaEzr5fWqNX+K28zBtMJangGN+t4aIIT+SCh
	1BCBtxehXkGU6oyAOJ1snvJjepRJPebpVK9Ch6Vx8Lqf6IZiQ==
X-Received: by 2002:a05:6402:370e:b0:6b8:b0d6:53e4 with SMTP id
 4fb4d7f45d1cf-6bcc0c2cab3mr2280750a12.3.1796440371308; Fri, 04 Dec 2026
 19:12:51 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203205606.3905705-1-lee@kernel.org> <20261203205606.3905705-4-lee@kernel.org>
 <8d62ea51-d733-4720-b6ef-96ce81a3cbd6@lunn.ch> <CAKxU2N8KdVR34K7nM68D8m5UMHkE4bpsW4OkCfYJSAdGO2ns=A@mail.gmail.com>
 <765b6606-a22b-4a03-a308-f42336fef91f@lunn.ch>
In-Reply-To: <765b6606-a22b-4a03-a308-f42336fef91f@lunn.ch>
From: Rosen Penev <rosenp@gmail.com>
Date: Fri, 4 Dec 2026 19:12:39 -0800
X-Gm-Features: Aa3M54pEaX4wq2O5baBblMhmfaC9clj9ZAbMMYHKNYo-7zjTRdydCjTS6ZD0u04
Message-ID: <CAKxU2N8ysHQPssqPfAsO3DNE9J_7g7KV8rN5nUr373PayMv94w@mail.gmail.com>
Subject: Re: [PATCH 03/10] gpio: mvebu: Clear chained IRQ handlers on unbind
To: Andrew Lunn <andrew@lunn.ch>
Cc: Lee Jones <lee@kernel.org>, Linus Walleij <linusw@kernel.org>, 
	Bartosz Golaszewski <brgl@kernel.org>, Thomas Petazzoni <thomas.petazzoni@free-electrons.com>, 
	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>, Arnd Bergmann <arnd@arndb.de>, 
	Jason Cooper <jason@lakedaemon.net>, linux-gpio@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 5:17=E2=80=AFPM Andrew Lunn <andrew@lunn.ch> wrote:
>
> On Thu, Dec 03, 2026 at 04:05:36PM -0800, Rosen Penev wrote:
> > On Thu, Dec 3, 2026 at 2:11=E2=80=AFPM Andrew Lunn <andrew@lunn.ch> wro=
te:
> > >
> > > On Thu, Dec 03, 2026 at 08:55:01PM +0000, Lee Jones wrote:
> > > > mvebu_gpio_probe() installs chained IRQ handlers pointing to the
> > > > devm-allocated mvchip structure, but neither sets suppress_bind_att=
rs
> > > > nor removes the chained handlers on unbind.  Unbinding the device t=
ears
> > > > down mvchip->domain and frees mvchip while mvebu_gpio_irq_handler()
> > > > remains registered.
> > > >
> > > > Register a devm cleanup action after installing the chained handler=
s to
> > > > clear each bank IRQ handler before the IRQ domain, GPIO chip, and
> > > > mvchip are torn down.
> > > >
> > > > Fixes: fefe7b092345 ("gpio: introduce gpio-mvebu driver for Marvell=
 SoCs")
> > >
> > > Does this bother anybody?
> > The issue is, Sashiko is enabled in most places. If not merged, it
> > warns on other unrelated patches, preventing merging for small
> > obviously correct patches.
>
> I'm not saying it should not be merged. I'm just saying it should not
> be submitted to stable. The stable rules say:
>
>    It must either fix a real bug that bothers people or just add a device=
 ID
Counter to this would be that it would get backported anyway as a
dependency of some fix.
>
> I expect this patch to be merged into gpio-next, or whatever it is
> called in the GPIO subsystem, and then into -rc1. That should stop
> Sashiko complaining.
>
>         Andrew
