Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797533027;
	b=NdseBF3pim9lbYVT4pLE3gNReD0KRZHiqoySmAL1JhreFB9hvkwiksiG8++z2Htr+Tb7
	 JkLcb6fNT0gmjJ/ivniS9ZYwbGmlzhKcj1gne4ksHq5BBnVvC7T79jhgwUAD86jQngnAp
	 AastoSRTWW3jzhyP0BuATv11GVVoqb2NYE0+4jKbKQYYw99gENRNZzFl1GQK9VElwe2zg
	 EHX0ni7IDoX6L5SYsCudTY9NqInTkAvAW0SRguqGYnffywnQsgYYVBidkh03yGaaoNsJ3
	 YE84StOnLNGHCjgIHu7oTa+TVpG8v315Ostrdb7NJ9Yd4w+7rS6GBWjT4GRrsqEgUaQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533027;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=SPfG3UgfubRbv0Xkr0ArALum9OeePgraTkNTNUQtPW4=;
	b=VHlbWkE4/7tulWAenFf+5ETWMsXclaoaM9vLuhU+jmrqPr6Q8rwAm0qDmAm0dQCObsEd
	 amP2mSngAJygrFjHt7JtFiV0tNzplcRmXn1ZDkNeBZnYNbeLA/NRf8uH07E0l5tJvbRzp
	 zt7JZo0LCFN1XSy4GRYmk7bgq5xlQmAbr5Xbe4vKW/rb1MkxbcUPtSJKHKgw9X8PvAMTD
	 9cPKwkQmJdy9HkO0JY2H48q0yR4N6iCkFn2L/p5MW8TIMYqhGhno5V0YGEIV3P2XJZgy5
	 tVU1hgFl6Cr9yLo3rCuu5scJenqFbE+bRxfVefmg2zVWw2OzKC8LBH2kb/TXmwsgGTw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EINikgLb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.173
Received: from mail-yw1-f173.google.com (mail-yw1-f173.google.com [209.85.128.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39921606A683
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 18:43:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39921606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EINikgLb
Received: by mail-yw1-f173.google.com with SMTP id 00721157ae682-8b7d25a7276so11367267b3.3
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 10:43:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797533026; cv=none;
        d=google.com; s=arc-20260327;
        b=aTd5aRK1WUXq/TLX+YWn8jhxkZ7E7qsc4sYJ+WuPeTj/Wzqf5h6ppilYTksuqfwz41
         yqDjt91uVzjjgoBH+RpqjO4Ki3isVAvlCcZN0mP9ZS0mwcdvAMLsCCQzn2Nn7e2gydST
         lslgKSP/oVIcLUE0iBCs3a8xL0WEHaz96xxkH5CMZyg/Ec57S+PywJz3OLDLKagaY+Xb
         cJ27PUnh+Kihy5bAxq6+lNHQ5cOL/Z1M6Pg9AB29sksNEV0zzAxS7kOymAzPNqef8fqq
         QzWakpSgOhcSR3uPFWq0qneDQviKiNKPRDoxKSS9Asa886soE1HLFL+egaXoITJM1r7n
         nGkA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=SPfG3UgfubRbv0Xkr0ArALum9OeePgraTkNTNUQtPW4=;
        fh=gHD7lKFtR+z/hEHF0I60DHm+re3r28AgYWbDZFsuiHk=;
        b=HswV5NLvBkJF47u2nM+BE4W8OVg4WlIMl1NlVvdIfEM//4Sr5/KMrKXs1hsED/1C9+
         eUVwqAdRbI287J17KEURNN2kKFSZT43HpWQnimvEgL1RxdS4GZ/1FbxludYtk+Ffdolw
         ByT+XSEhCalN6+XJSuET8WK8++jGLdn9RzaGqEHM7eqs9VJrz+wLwKzG7qH3IbsFqOYT
         JWCYzRvA343xE7ycU191QYpz4AMelg1i8KYsPZCVIin/Qqcfy1JjP0B28vFVZaA2deFy
         OQjn9X0YC9PZ6rQRSbu12NKGKPzIGbKata5c/SQJhkhrk3Bll3o3Kb9vjuHTZeFcYED3
         Skhg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797533026; x=1798137826; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SPfG3UgfubRbv0Xkr0ArALum9OeePgraTkNTNUQtPW4=;
        b=EINikgLbb663+1oXXOnHl5/MU2WSzl2CX66tkpeABuaGgwPlYKXqkhPfxgxkg3VAJ5
         EBvapVZV19P1JIPwO+ab61t3t4TsI8sx5ebnR9rjvWRrL0FaCfuhS3aoVPD4zgg0p+IA
         xXH2tcNdt46YBYKAbb3q3HeZBR8coig0UBB6JpOyp5OQ516GYYVqUY64oxgzKThGP5Ei
         eDn9lcG98TiekPo6Ajb8HIwKswscdct8wCsfvs7j7ip4XokspL9+CDxeRXlj3nJ/lTOJ
         8LK53jDg6c7oQV1Ny8rjciyH29QSojqgBvZOcB+fQb136GFM6jEAEEgncF2KvIvRl/5J
         61Nw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533026; x=1798137826;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SPfG3UgfubRbv0Xkr0ArALum9OeePgraTkNTNUQtPW4=;
        b=LEILYmXn0uloBAWY+zvdL/IKrV1NCkF2nqQX2l6Wsn5jVN8QxFWzJOFEQ1ZIIlma5n
         FbLBR3oG2rL4GbBS6bxfCf+YmHEUOQOH47i5H4f3Ek5E8pm+BLK3CW+nnN/iFNFS9aSG
         ACNQd+dcUYnF+/ls6gcor7kE5bnM/3KpU8r3AuLvrqJy1j63meraGd1KBiKi2EigErng
         v78o9boYUu2r470ot29BYvwYzOayeI8Ss03RhmToVHZRXB6tVBPUo/Ki0FuJq/3ciOHn
         XGN0whG+WaK6o/4ZOoAX7EbeO5uy1CFz7uHRx5pq0sd4cLABssXpfToutN0iRPYoiPlK
         4JVg==
X-Forwarded-Encrypted: i=1; AL+hErHnZXaQVx7pUIKgMzeeHh7ogRjtWLYnbU+DXmCnYRvnIYqBV33SNxFCK/U/hY+1AmOdgLHpI6E=@vger.kernel.org
X-Gm-Message-State: AB4q+uHT3/h087otEVoLTy3Qr6B8RxZA2IOP3qPiWMRFz1eTwlSH7cvP
	rC7lFmXcXTLs6larkHDeSpGf0h7uqVdFcI4ekpUgBuhxR7vSB/JWmM22PYSHjV2fMqEZDv0kofP
	6rf8FhusL2OeVaIUklCTAvqfmglR7/S4qxYoh
X-Gm-Gg: AZFdTZfJDfjKhHIoT0p0EZaLs3mhU+lr/Smxwv72Nv3krRJblcUDaGfrsQCKc8fk3zU
	Ez/PbaptIuGmXRwREHJx1riY+zoY4I1KEju+yNYTg13/ZCRY2oyVFS/Dzp6Dl04WbynJ05g3+Zi
	fFiM2W8N1gGSzxTbkmG4tuT4myFxQ1EcGfRiE+Kn2CmsI32WodvK6yFtCWKZdHRh4HE85m05Q/K
	1TUtmzc4fBk0j5y0ZJ+md6co8TXBrPa28MC7VCjDFgdGVGFNryUO7X1agEjKhsluN3FFnkfo1yw
	slsej4LR6kfpP7D+zSYWHlbnkEBpyU+cL0UzqFnOyPli2CFsHPNCfhPwx2ot9uaR2iwtXq108gj
	6Xc+cj2v/5qkZnOG585PohmP0B3F0N4YR9odB/OLiaFg591juE8paSgq66l90DHucxvJWUdX83s
	AXP51+nlmqp8cu6HGWLaDxsPMbzQiRyd1E7iw5VJnBVv8//Wup9ZqqADxUXddxgnRy8r/DEb3x5
	ew5z0aSOw==
X-Received: by 2002:a05:690e:803:20b0:67d:b66f:dc96 with SMTP id
 956f58d0204a3-680bd5f89efmr695889d50.118.1797533026007; Thu, 17 Dec 2026
 10:43:46 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215-fix_hfp_0a2a-v1-1-c9462f4592d7@oss.qualcomm.com> <24b3c354-8d55-4d8d-98e3-1ce91e572f55@redhat.com>
In-Reply-To: <24b3c354-8d55-4d8d-98e3-1ce91e572f55@redhat.com>
From: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Date: Thu, 17 Dec 2026 13:43:33 -0500
X-Gm-Features: Aa3M54r39GFhLg_xAP4ARZBml6A64Mv2EdcJ3o21o7S5Lguc8NK_ULaoQ9zi8zc
Message-ID: <CABBYNZKUhAXdLTjNWDGbdAo43nD5=c_s+8HQ56LjRxoE_L-nxw@mail.gmail.com>
Subject: Re: [PATCH] Bluetooth: btusb: Fix broken HFP over HCI data path for
 Intel 8087:0a2a
To: Paolo Abeni <pabeni@redhat.com>
Cc: Zijun Hu <zijun_hu@icloud.com>, Zijun Hu <zijun.hu@oss.qualcomm.com>, 
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>, linux-bluetooth@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
	Marcel Holtmann <marcel@holtmann.org>, regressions@lists.linux.dev, 
	Kiran K <kiran.k@intel.com>, Adam Reeve <adreeve@gmail.com>, Jakub Kicinski <kuba@kernel.org>, 
	Willem de Bruijn <willemb@google.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Paolo,

On Thu, Dec 17, 2026 at 1:37=E2=80=AFPM Paolo Abeni <pabeni@redhat.com> wro=
te:
>
> Hi Luiz,
>
> On 12/16/26 03:31, Zijun Hu wrote:
> > Broken HFP over HCI data path is also reported for the Intel btusb
> > controller 8087:0a2a
> >
> > Core spec requires [Input|Output]_Transport_Unit_Size of
> > HCI_Enhanced_Setup_Synchronous_Connection to be 0 for HCI data path,
> > but this controller rejects 0 with "Invalid HCI Command Parameters".
> >
> > Fix by setting HCI_QUIRK_BROKEN_HCI_TRANSPORT_UNIT_SIZE for this
> > controller.
> >
> > Fixes: 3efdadae3a25 ("Bluetooth: hci_conn: Fix SCO/eSCO Transport_Unit_=
Size for HCI data path")
> > Cc: stable@vger.kernel.org
> > Cc: regressions@lists.linux.dev
> > Cc: Kiran K <kiran.k@intel.com>
> > Reported-by: Adam Reeve <adreeve@gmail.com>
> > Closes: https://lore.kernel.org/all/20261216005717.114512-1-adreeve@gma=
il.com/
> > Closes: https://bugzilla.redhat.com/show_bug.cgi?id=3D2596766
> > Signed-off-by: Zijun Hu <zijun.hu@oss.qualcomm.com>
> This fixes one of the few known 7.4 regressions. Since we are closing the=
 net-rc8 PR
> right now, do you have any objections if we pick the fix directly in the =
net tree,
> with your ack?

Ack, please go ahead and pick this one. I assume the one from the
Fixes tag has also been merged for 7.4, right?

> Thanks,
>
> Paolo



--=20
Luiz Augusto von Dentz
