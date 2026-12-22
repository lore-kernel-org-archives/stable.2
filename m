Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797903181;
	b=rGhImGWvsu2Zf3BURhu7robF5srV55yeZjrfo6pZiIeQF7W/olW+vB9cAzKdkafcS4Cu
	 PPGYc+dQFf14TiZ0CPLEg9kSVnyq3WbMgzRLf3cTtfIMDf4kmgHpaS9F0uiUGW6amUE/A
	 JOipZbwbJEOZn+TdBdMgpVEFDGqfV2TZuqfuyftN0qsclxe6R9Hxy6r6ciS6EBgUCHfF5
	 MgptbUrjkvYJoPWxz9XeLGlv7Ipl7lyRlqHqNRwxlcX6sdYefzL8s9jNdCbgyzHcJgbUn
	 fhaOBFS9C04mFH0KQ9OekGuUHLbFxhcWNN9IM6bkpTO6hP13sVnPcfS74ihitvgIHVg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797903181;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ApArB23hwYhY8Mz2HV6xFVJpUXW2d7THdIYHNZSwYCI=;
	b=X3wqqzv5mP0EAJKCk/rUcZnHuCMJTDNwjkyNEEuHolnXIwDB1SHat/hNWJOr0s3aVX/L
	 q3WFkOTx80nspJ2RhDZMxbzp3/9CNuJld7/e9cPk5jKgjt3lEyyKGFjVzdaIdiWZBYH9j
	 bSTGvr0WL+4xTjl0uhHSDfYAgZOFwrYM+hyaonOIIcYaP9OZnpEfkkMD2CpvmaY1ojd7V
	 JYZYIoYddz0yEaF5OfsRoh8I0e84j1zHMXFWfK9OL7U5eXYS8NUy9PJAglWnM76t8fcdl
	 YOw+4yEfm/1Qs491mVcpFrcxc90HCfazVFihzRKsza5aiIqlGCGJW5GBUnXXUvKW07g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kj5dcAWD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.131
Received: from mail-yx2-f3.google.com (mail-yx2-f3.google.com [74.125.224.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9300606A333
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 01:33:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9300606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kj5dcAWD
Received: by mail-yx2-f3.google.com with SMTP id 00721157ae682-8b8f92dbd76so1153157b3.0
        for <stable@vger.kernel.org>; Mon, 21 Dec 2026 17:33:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797903180; cv=none;
        d=google.com; s=arc-20260327;
        b=sLlZe/zgg0ySbtlWx0kOkpDkaqb4iAm6SQbwy7FI7a7KpSI7qJgJuj9SyTbLGIh4Eq
         EDETCjZTvcL0c0TAqokGtO1ShFamqnitqGBHit48fK3h9C85NWAfm0jY4Bg8rr8HlyoK
         97jyuQNziq2TEhR/sAzWHAcS+HKpGlOdz1QIFUTx01TA/I55VlvDWEpoh2Lecgxa7wxN
         yN5k0exENGy0Zdb5a27ju7uU3k9gx0Y5o8cGkuxJLAXCGfgPgz0ogIZkgKL68KLOKK1g
         RCi84ev1BHtpKMKboLqnnG2iOL4RYG4PmYeLfWOvmyt3NnGabnoAU6jxhyrpsKz3CQun
         3EbQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ApArB23hwYhY8Mz2HV6xFVJpUXW2d7THdIYHNZSwYCI=;
        fh=pqbIWZJmy9r9dBTY4bo6hcvicbhm3dK9jlzYC3v4XZU=;
        b=ZAIbI0TFzQXMgHJkN/gkAxDcCGyW8ZgwnswwswqYyo0FTVN0rRP+tVL5/ZpUVcZpPG
         wEaxvel5lMTWPpz0JjfXkAnI3QZW2gkUgzsV8/iN4EXPJgJ1SoeeUA650ElyRg90EqMT
         j8jekGQPeBSfjpF678f0z/p+WQYy7qmOVPv+Djcum9AB4oYCSrHCbiUDiPIuE5sD8mYt
         2C5fyphV4dx+UNJG+j4Ss9fUoTBdm0utwR90WjtPZ6CFct4dUWuaV2yc3d3+RZnFVeX7
         CmE7hL/RmCYyLlayUVrx9AR/fVy8Wzr4jiQvs7AJOZxKEsgcXwSOsUA2NazYe9EsaYRm
         A1gg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797903180; x=1798507980; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ApArB23hwYhY8Mz2HV6xFVJpUXW2d7THdIYHNZSwYCI=;
        b=Kj5dcAWD5L6+siJ33SoLNbpENm70IBJiUS//LExVQTRBfO1ctHK2n6VtTpoEvCmoLe
         4zr//AD36gvzxw6AOz341+QR4U+EDlYjbvQ3Lcl6HeCF2cErypqOT4vTelwlnv3VVYJe
         15KzYJilwVV5/2aRv9wgV1gygf0tYVbSLIduwNMnDUaE93+bXg0NgGlcoawcaWcDenwV
         z2Sx5ot/E16uoxthB+MLXPxMgxWmRLD9kA84x9mv9xmjvzAuJ+Ny7NDW3a7fP4Ek+GZk
         MOMss8Ab4VxK+RArA2p+F4HWyj6oK7/uOZ7Z17aAIH956l7QMiN2iC+8mNZuRbLG7MHg
         Gs1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797903180; x=1798507980;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ApArB23hwYhY8Mz2HV6xFVJpUXW2d7THdIYHNZSwYCI=;
        b=HdDkfkZxRoCNQ+m4fTkin6xB6vHXflys4N5wBvRGvWaLlZOpZbU3FglDwavkLCI8WF
         56RWhlicOvunmYbmBbkmVjNGWEym6xJ5rGfjMBtGsOj90UtWcw8s6vgsLM1rlquWSxh+
         0Xk60g0s00PNyiP1GsWpWDL7A+bL/nsmDrUW7vtOpfrdVE3vM/rvM/jHtzLKYa6SqWmF
         mu8SGK+KGmn9k6H9ZMK7CFjVWhObtbgc1WVOzhFUz8UTAzi2VbkzU7UH9TixR96kTfTl
         YJAlNQ+9gVyawHQ0HVqDqmF1P5oYj5/TNgnfF23peIQB0WKZp8EjILasOo8pEcW7w9sM
         pV7A==
X-Forwarded-Encrypted: i=1; AL+hErGd/fxj/aET1IYXeStw+EuAlBvypupdXV5Wj2kniMhPN3hGDoXWe5aUUBYxvZ5fYu/D4HdxSyE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHprTmOpeIJXzOyrR/hbDRyW7sYH6NTua94cqRkNKOpY1p3QMd2
	RvmeQ3AZfbHUVeVPloUSlXGitrjH8K+9obBdj6QNjsBUVT/e7D+fPHBUmHjvzVOc2V2NBbScJMC
	GJ+9H5NWmdCHtmV48Lsgfi6cuDapUDLk=
X-Gm-Gg: AZFdTZeGUzyVGzOiIhXH0PDNs483oCtNhF5sBQWYD2NE8K0uVZNpFphlHqkO1vV7M23
	4WYHJWtRv3XI8r3ptHJ5jU3h+6nJhVYPPzOuV8Y6h/K/CDp2snWisxos6eTNlbCmrJkS7jMaOK0
	HyMLOVFX3klrdA3liD+k1tWjxqcLG3eaZi96LiEMsAPq+lB5O8FQoIngP2E0v+ZpppD/i6AZjYn
	tgN/ZVtyKfOjIgPpxDRSH7rnXRqIBy4iFJOe142v/+yhu85TIBHypZcjKM9Dgth1hY5WS6zKI0q
	UL4v6hvEAhxOXDaYqWVii6XLRKK+EHb5AnSzAZSFqWUvyHNjNzdpZLvSEtoNKvum2+tXu3nOCFd
	lzQ3MQHIQflApiMdcpN9gI4EUq3c/06Ecamu/Vvn08abglZAgk3TNf7Ns436IJAFVs7UH2E9JeG
	uxjL0x
X-Received: by 2002:a05:690c:6f85:b0:8b9:2a4:373 with SMTP id
 00721157ae682-8b9192ca520mr1582687b3.39.1797903179900; Mon, 21 Dec 2026
 17:32:59 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261221112817.585657-1-l1za0.sec@gmail.com> <87a4lyiyc1.fsf@bytheb.org>
In-Reply-To: <87a4lyiyc1.fsf@bytheb.org>
From: Li Zao <l1za0.sec@gmail.com>
Date: Tue, 22 Dec 2026 09:32:48 +0800
X-Gm-Features: Aa3M54rZ1GL88snHPz9RTG9fpyx_jy2gsaAwD8qQMz5jeeF3-UtYc1hXQQOUsy8
Message-ID: <CAAwbnpeK=LsF65W1o5SpF86tTnt4FDhG3RKhD8fa4t9XODXsYQ@mail.gmail.com>
Subject: Re: [ovs-dev] [PATCH v2] net: openvswitch: only export ND data for
 zero ICMPv6 code
To: Aaron Conole <aconole@ovn.org>
Cc: "l1za0.sec--- via dev" <ovs-dev@openvswitch.org>, aconole@redhat.com, echaudro@redhat.com, 
	i.maximets@ovn.org, davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, 
	pabeni@redhat.com, horms@kernel.org, netdev@vger.kernel.org, 
	dev@openvswitch.org, linux-kernel@vger.kernel.org, 
	Yihe Zhang <l1zao@zju.edu.cn>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 21, 2026 at 8:59=E2=80=AFPM Aaron Conole <aconole@ovn.org> wrot=
e:
>
> "l1za0.sec--- via dev" <ovs-dev@openvswitch.org> writes:
>
> > From: Haocheng Yu <l1za0.sec@gmail.com>
> >
> > The packet parser initializes the neighbor discovery fields only for
> > solicitation and advertisement messages with code zero. The netlink
> > serializer currently emits those fields based on the type alone, so an
> > upcall for a nonzero code can expose uninitialized key data.
> >
> > Use the same neighbor discovery predicate as the parser when deciding
> > whether to emit the ND attribute.
> >
> > Reported-by: Yihe Zhang <l1zao@zju.edu.cn>
> > Fixes: 7c988176b6c1 ("net: openvswitch: fix overwriting ct original tup=
le for ICMPv6")
>
> This is only partially right.  It is what was explicitly zeroing the
> data fields, but the actual issue where we aren't checking ICMP6 code
> value is much older, all the way to
> ccb1352e76cf ("net: Add Open vSwitch kernel components.") in
> `ovs_flow_to_nlattrs()`.  I think it is probably worth flagging (I don't
> think you need to make any changes) since it isn't strictly-speaking
> correct behavior.
>
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Haocheng Yu <l1za0.sec@gmail.com>
> > ---
>
> Thanks.  I think we similarly have a point in the netlink parser where we
> don't care about having the code =3D=3D 0 as well, but I'm not as concern=
ed
> about that since it is just checking predicates, and it won't
> meaningfully change anything.
>
> In future, if no code is being changed, and there isn't a need to
> rebase, it probably doesn't make sense to post a new version.  Just
> posting a new version to include a reproducer that won't be used in tree
> is excess load on the CI infrastructure.  You can just post a follow up
> email with the reproducer.
>
> Reviewed-by: Aaron Conole <aconole@ovn.org>

Understood. I'll keep this in mind for future patches.

Thanks for your review and feedback!

Best regards,
Haocheng, Yihe
