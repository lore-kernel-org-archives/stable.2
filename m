Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797404449;
	b=Dt3gVm7KpmYfya0cEUYBgd5v54zE3datL612y2ohcoUR7wZZFj1nIokzYX7/8HVtOtHw
	 NAOq0WXhiLTQR4/mB5QZ50kt/mLsnEVpZVVDFl1uZmEZxw/HhpXsaAyHAfA87fIdoaHbE
	 5LFEzD2x7T849xwlCovog44ndPuWlGyIsUv8C4KX80WUSzWMXVbwNy782eYgfmA8uBrLN
	 uiroGY+0Uagp6udJZOVGEx2Khm5J/CeCXJVecC3B3ERdL0wxAd5x56SnQKDHGaSxlTjAO
	 G78IouL4ZZB06m9sQg+B6SwoUbnA6+M48ZgLQVFnfW680DUIXRDhYn/Pk4OMKaODd5Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797404449;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=GU0rG4TxJoFJs/LoUq6x/DboT563J2UvC9fPgVkOdfo=;
	b=Wmnd+kmp5CPBxER1n46fVm0KYMQI4p6Le9o7H0Qr3QJYXjFiUz/g04YWilTmREZs30ce
	 C+r1aKKqXCXK94PqbDxyRMlFjn0i2h7fbdA/735sKqb2cvoteSr0n70QdoehWsCGFHP4P
	 MzUg8ubKfxI1On9WADRt7z9gn3KXuJ+9UMLrQwug7CDBKICPWJh4KJQoMvfa5BhqCgGBf
	 i4A0ACHkwOl0/fNT5xbc3yOhd8qN4ArRilhKdkcVOwMWp30lGazdKOkeh4XEmgQdW7yaB
	 BWTX9nZ4dh8TfVz/A7gFqGZfI8hyHYHXF8lyHF+qQnXvP5C2KDx09lp/GtxY2coNIRg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F1qEZSqD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B188606A31F
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 07:00:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B188606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F1qEZSqD
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38a18d15c4cso2487682eec.1
        for <stable@vger.kernel.org>; Tue, 15 Dec 2026 23:00:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797404448; cv=none;
        d=google.com; s=arc-20260327;
        b=Nw4ZZj6OmLaS1sggvPvdfnXpRJUEu0Dunxf+lk5UvWMEgWDcu9laN/nm9x0cHrc6z4
         6e+lVeN0o/60bqqb+inwZbO+z2AWfr2Cg1q+UiEKeLVUp+X5hQnZk3cU3XpiK8W1x1kZ
         TYyV81D8g7SekB0A7dr1W3WqSdQM7K+QMLaG/lnZdErc+x8mS0g2gvVSnN4DYUQ67cgM
         Yr03UCMXk2B7SYfzOvrbwV9GiSfy5Xwg3vVty4MwhNYH2sYx2yFOxyUbF5SvTudolSWk
         RS7fix5AH379Ujz8G10IUVmlL+PyEM5smEPtQA0ct5TfZ4mXTM52+Vvs1Uwax86uJU94
         p8ag==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=GU0rG4TxJoFJs/LoUq6x/DboT563J2UvC9fPgVkOdfo=;
        fh=SdyPnW3w1jk99geN1xTwJZ8uyp7vijOR22jVrA4MGew=;
        b=oCrvQkUgx2mEEUH0UgnUfV7QSId3sAg5Kg53sPqW5DZtfAcB5DAikQcDN0bjwS7wCh
         xytt6lduw2ecnTNzXPBpC1bybMO2S8cPRpAXANzODRmupk2wwCWNF53PM9lv8ZVEOdR/
         +baS2IU2KpeovT7F7jlQW9zVyDeYqmbyiGk/0KLahwvzhBKQqxTAxlehXDRBGg8oAZje
         u0dq6I7LMzk6p4yNiurOHKRYGFNtIaO8JrkKJhnzUKgccxW9wxtJx3m+pdHQxowRuW3W
         VNVZWvcuTjDO0U5mUmPOGuZd3W8AFyxJxcfRv5HizATrZLnMFxtH8D7XiqKXhJVzc2Q2
         kvMg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797404448; x=1798009248; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GU0rG4TxJoFJs/LoUq6x/DboT563J2UvC9fPgVkOdfo=;
        b=F1qEZSqD1CVeCAwNO08WyJ0dQIdDdaLwLkKqhY+xduGxfSpb3ok7DTkUwk2jCKEe9x
         e/8hJvtCD7fDxCVV28nz05yz64m9mQ2dI4sDuEs4BP9dx906w/6sqH32Y+8fd6hejb8A
         BT3B0XPE4BNM+Z1nukKJgBzDBR3G/R8aI7xqhqTynBlqnEHgIGvrUMFtRgPyPK6jSGx8
         SV6Q99trklkhgp10bm8G/cXubbhINU2MCo6zBtCWfH9UeQ19TEStLbhDwTgzltr6q+tU
         jU4MZVVYP+FJW4800ADGHmNf7iXw0vE/vdfYvmCI2mQMWsBzPe6HyM2sWJSmQSZxxJ9I
         CMLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797404448; x=1798009248;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GU0rG4TxJoFJs/LoUq6x/DboT563J2UvC9fPgVkOdfo=;
        b=abpSa6RhOUP6DMitlAAu1VFUgSF3FA1NasPv4MM1LpS5QqWR0Pa8uCsrY988yxJw//
         4CvaRw38nULE/h++d6YeZFIHIyXnaBcFAnhbfPnQEzisYg0QLCdgkJDhqUH16r8Tazbc
         t+xhxlyZ293AH58mPJfo9qpBNTPGuFU3athUQ7NaAUVDe9HvshZWfBDr5zQ3TqvbNJP5
         wGpKOb1hJ+Q+7yEcBy/09EnPDaZ1iuw1XIsWB+mhdu/5YPiRWwj23GsnOYuc7ILQZnkM
         EdgFr/+TFu+gXZ/YIZdeIXLlp89x2Io8riTCQWk0lUjZ49/HN1VJIMMdCuCx7YSzIaG0
         5adA==
X-Forwarded-Encrypted: i=1; AL+hErGhBE6qRAxuSaryJv/ZxPCaP8jVlXabx4030DKlBizzlGD+V+dgjv4bjRMcEeMqZDLDjlRFTTo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGiqhoR8ByxibGF9UxWIFkR2eRjWAxshs2zjhqwJJ6i0Gn+Xaix
	sHLJ1y5un8CPrfhCK4oP0oU+BOJe1a6UsrIRmNVaZgU0nntllTyRFjMor2LLT3u3ebJvrSLy8qG
	KHCBixESDQZEwOHmHlguv/6MOQtRyYBPqwqfq
X-Gm-Gg: AZFdTZeru+4fo+cVbH38Oep/zll0iiPrOjVTz1scZojL2e4NEqt4hYCCYvfpQnm+FxD
	H+ZGI0KU52zlYOJuOWaxzWluoX7B0jcTmOR6sukFfvTF43xZRXoHod775daflA4AMmHkrW4yMWD
	QAYOcQJIORdMBcwYYZO+OLbFrxLpdAL+B0IX+kwQj0n75OwhJcmA2/9DDSJG9/DhIbxv6Nq1YEb
	gpMd8GLMoEl2wenx5qAoGhn0Rt36x3XCgo1JbOxoS513IIMQrWFD8x+Wwb6aDeMbjZDGONzY3z0
	ZyQmC2vJgb1hsdu9kS+QTwvHFnCzZkm5VvI/rMJJcistR3Q/GwHTBue1siIHiMK3Q+ALrspxbMv
	do+r+SZ+CdsOUlnN+mZoDirdKs6+F0CXiYKH8Fc1YP7puEacOJUAABEwz8jHTT0PMzJbg24DcMB
	kwPriplmyxEvJ0HeWl
X-Received: by 2002:a05:7300:4306:b0:386:1e2e:ce0a with SMTP id
 5a478bee46e88-38a543371ecmr2403625eec.27.1797404447821; Tue, 15 Dec 2026
 23:00:47 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216062550.2959-2-23159100078@stu.xidian.edu.cn>
In-Reply-To: <20261216062550.2959-2-23159100078@stu.xidian.edu.cn>
From: Elad Nachman <eladv6@gmail.com>
Date: Wed, 16 Dec 2026 09:00:36 +0200
X-Gm-Features: Aa3M54qs56EmOVKXM0K6e-yhdK_QK8Rfm5OlmaTuV8itv1tq8I-bd7YfN9c-rq4
Message-ID: <CACXF7qkL_a5RvTX+T3mREe4GGgGkA3DDdRcqbQkc8LQC7XfO8A@mail.gmail.com>
Subject: Re: [PATCH] net: marvell: prestera: Destroy the hardware FIB table
 only once
To: Shuo Qin <23159100078@stu.xidian.edu.cn>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	netdev@vger.kernel.org, stable@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Bin Yu <byu@xidian.edu.cn>, XinCheng Wang <26031212453@stu.xidian.edu.cn>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 8:27=E2=80=AFAM Shuo Qin <23159100078@stu.xidian.ed=
u.cn> wrote:
>Code review of prestera_router_hw_fini() showed that it calls
>rhashtable_free_and_destroy() on fib_ht and then rhashtable_destroy()
>on the same table. The latter calls the former again and accesses
>bucket storage that has already been freed.
>
>Remove the redundant rhashtable_destroy() call. Keep the first call
>so prestera_fib_node_destroy_ht_cb() still releases each FIB node.
>The nexthop group and neighbour tables have separate lifetimes.
>AI assisted with review and drafting. Compile-tested on x86_64 only.
>
>Link: https://lore.kernel.org/r/178952253180.22033.10137454952622538480@ke=
rnel.org
>Fixes: 1e7313e83ef7 ("net: marvell: prestera: Add cleanup of allocated fib=
_nodes")
>Cc: stable@vger.kernel.org
>Co-developed-by: Bin Yu <byu@xidian.edu.cn>
>Signed-off-by: Bin Yu <byu@xidian.edu.cn>
>Signed-off-by: Shuo Qin <23159100078@stu.xidian.edu.cn>
>---
> drivers/net/ethernet/marvell/prestera/prestera_router_hw.c | 1 -
> 1 file changed, 1 deletion(-)
>
>diff --git a/drivers/net/ethernet/marvell/prestera/prestera_router_hw.c b/=
drivers/net/ethernet/marvell/prestera/prestera_router_hw.c
>index ccf6cf98920f2f5fbe93aae3b28e0c81610be37d..63d34468abe49760f7b587acc4=
66523f088c5ce9 100644
>--- a/drivers/net/ethernet/marvell/prestera/prestera_router_hw.c
>+++ b/drivers/net/ethernet/marvell/prestera/prestera_router_hw.c
>@@ -102,7 +102,6 @@ void prestera_router_hw_fini(struct prestera_switch *s=
w)
>                                    prestera_fib_node_destroy_ht_cb, sw);
>        WARN_ON(!list_empty(&sw->router->vr_list));
>        WARN_ON(!list_empty(&sw->router->rif_entry_list));
>-       rhashtable_destroy(&sw->router->fib_ht);
>        rhashtable_destroy(&sw->router->nexthop_group_ht);
>        rhashtable_destroy(&sw->router->nh_neigh_ht);
> }
>--
>2.34.1
>

Reviewed-by: Elad Nachman <eladv6@gmail.com>
