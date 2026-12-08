Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796736227;
	b=i+6ET98pk8G9tMFVCLvDryGr+woQV4GW3RjPa8tS+70BsSsi4bWDEqczPKgsOx5Aa5jx
	 yUeePL/FOkannDsnHi4zyz7L5vxLRvX+NjqA6unnEeQbpvkE+FQQyxYxnOVuK4kL3N0r9
	 g5BoLAOOf4RFJAVJv90uC2zmACga6p/Xm5sa1qdpHFzSCw9RmQ/b982AgfszaW06CNXqA
	 kICu5rZMxdUQyu6sVoF1x0gSgxfEUPjt2KG/AsmGCJRzDOpf5MG98SZNH6OXQVMqq9h8Y
	 IJ3uIFNVrarQWsNsRbz0LvNknHRcJFeeWA6MvUdHFm26Z2kj4+s+nEQlzPV7Kfwqwfg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796736227;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=+0EfhdjiO1doPMhwKcLew7OSIfvL+2ZhIadhpkraqAU=;
	b=Ood4Jda8oDKqAHol1EkSaCbC+FhhMaWT/GuUjGqvgSuHoKS06EPgVA6W8GCPTKD69yCN
	 5vAx55btLWT9x/GjTL5uMGgUSg1JkET511X2nuQ8/dILdGh8o8VRFc00+RTZ0F6GRO+dC
	 JAvocWomPfNV4aJH2qvaNu5KjVjXymwxxoRG4ASJmZ9KUjA0tpIHdvfY+tpenkhtzWUqy
	 KLeM4jdUoBeYkbCfuvjrM+yw7ciKiCFboLuhtHuV3JuGfxRpYtt34Jk2IfMli7ZYkqmTP
	 TpPCSgfvjV+VoGik//4/j5K+Cf+lDyBNolDUhgt+ahD21OMw3yJkuyqObaY5wigD79w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b="ClsVjO/E";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8655606A31D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 13:23:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8655606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=ClsVjO/E
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b3fb193c03so2282161a91.2
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 05:23:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796736226; cv=none;
        d=google.com; s=arc-20260327;
        b=lI96bYNkpCNOX5dgY3zp0Pb+69hYxugbDZ08r6x7jWH9mh7KOgCbu4llA8Bh1Isbzs
         wKPKEk9fw8lL4Jw11+JFTC4UJNM+Pfo9LMyQ4wTP+Uyg2SIZ8ri9VfLSfCFeSareXUt2
         RiiTas7GAa41BSi3mQWWkfk/6S5dqWkQCV5lJ1K/7rqbs1GBcOCJDpVxHL08AXCx9vT1
         LMIdDJ9zNFrvL/GiVNIvc3K4K/Kxgr7dgYp+dshi4/aVFCCwpfTeYY7uzKDMaJvLacPa
         tBC3ioz0m4BDyoAWdTAW0HV1bQj0SYrYXu64gPvaP9lfbQbPrhqrNu4fN5O8ZVkd0jrA
         OCqw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=+0EfhdjiO1doPMhwKcLew7OSIfvL+2ZhIadhpkraqAU=;
        fh=q++ULwA9rnP7LuozoPSK00+P6tQhjslDYZzDQgDqoOM=;
        b=JEXoIY+Ra4BTk08Hp8h5zH/FclsoaOhmzaSON1QmtvewD0+urRABU7OQv8v9riXg/H
         ZkZO7BKS6LMWUq6ZiEqGL1x1OHPcgxdDj0dlqUGGtlXInyH+55V9NBMfHYnZRRficwXM
         B4TAomDqrgdCOkNnFcBsaTQEJHt/u2UDPFr2WGH6TRyf3fHFlcX9N2jgqmflxYqDUt7v
         yrUj+pr/prp3wovzbVwFzEtx+Jj3Hf+wUDkQe/w4n9Gbfh2FZG/8/sHlVxo6hXne300f
         CprxwqXIO5VVjt7Oax2ADVq/mgG7nwReKtk0tBU1rrQwM+qzrvR4YoxOpKV505lepHpr
         O4gw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796736226; x=1797341026; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+0EfhdjiO1doPMhwKcLew7OSIfvL+2ZhIadhpkraqAU=;
        b=ClsVjO/E//S95Coo4WDtqkIOGthAg1G7dzqs32AC8XxvX08zXT1g7R9Mb4ZoJBCv4t
         S/tNijz1cSqKOmmt+wZ/ZUYNeWOjGXXnKyzvyQ9eYIYzw/fLMZAvR6d9cLGbJUkCJPtr
         pZxBHKMkzkQDvkvFnBn96VxFlcNe+5ZA0W4bM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796736226; x=1797341026;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+0EfhdjiO1doPMhwKcLew7OSIfvL+2ZhIadhpkraqAU=;
        b=EId4e9Fxs6LzlHtuU25rZn+RkDoA8UqzyHMv1YAf3CNmSIQLGpsAYyOS5MTypHa6eX
         jPU75bwJkx8+C+bfYCayg9rm0BZaFKZi6EW7QK42gwElzA6mL/ORBDgpzujbK6zM3/SC
         DDyrWKDth8nspb3sEybjd0CPItORAM4jDbpQB6poXWbTLlR6sTfX80rEk4aTkNuBuEwH
         6Fe/rFehX8pAUJW7e5gHjAsNL9KEkVyHNA0bmTrpwOY66OJFxSxH3bndAWnXgDPPfQvl
         G5QdOc+evm9TVW+mEzNU3oaHg55nJm+aQwfQklJME06gjxG2Ij6M6uJLilhKHgDldEeb
         /UUg==
X-Forwarded-Encrypted: i=1; AL+hErGLfkD9G3AcgtebS7DcGHL4rkU7tLd2ATrk4yPnhgPhHHFfTY/XLPuZwHNEUr3SnuW91G0sfiM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFFx9ENrgaIxvr/0RFVXDhQLUNRvzCzVD0v3gO2Pgb3ACEupWbZ
	1v9NllJVBzCH6jruowsjpM1NQ66XE8238sl/dSJ1yQX5VIDy0LB+9VK3qTyyxR++1VSrpMydYNt
	vtjAG5XtlgB3KPTeDef0joIzk11eYAUx7XppQTaN5
X-Gm-Gg: AZFdTZer3Wn3dbmzY3MF4FMF6ripLJbCviiNWTz7pfUOCBguNXZx0g6wBTbAvXLWOIb
	9LUaFdTc9FN3Va+gwSBfwYwws4tTtvqQeJ2XTjMH/IWx/HzyRvQpbS2Igel+mD/NkMPz84XzuRU
	5waV687Cf+i3mMzCXKwscU+SYWQi1m1ltoEEAXKnw0NPX93VOOzsKoHGK/ZQfu8pyGZnFjhIE0k
	zucwfIK9h4CyqAkUumAwGtGehMelDDEZmB+5HAovqrMceDqem9FXipoWd7mbUdiTgdH3Lxzh5np
	2bYPnJn5ARnCxnl42br9HQj4mFbjZmIlpYgEp7KchUgYuJLTwuG8WSGORAcQCtL8sAngih7UnPa
	hInj0wvYWK/ILKUSyAJa6SYJtQOaPMqVjvXEsoiabU8XgfI52r56LDIVIiIoCOJK9eAJp
X-Received: by 2002:a17:90b:3d8d:b0:3ac:17c:6e89 with SMTP id
 98e67ed59e1d1-3b5e0603ab7mr11034492a91.19.1796736226138; Tue, 08 Dec 2026
 05:23:46 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207105439.380-1-luob87709@gmail.com> <20261207105439.380-4-luob87709@gmail.com>
In-Reply-To: <20261207105439.380-4-luob87709@gmail.com>
From: Andrei Kuchynski <akuchynski@chromium.org>
Date: Tue, 8 Dec 2026 14:23:35 +0100
X-Gm-Features: Aa3M54oi7w0m5fMl5GpNwsmHI5DHZv_iO08YBdu5RPpaGZPp5-4mXIeXix50C54
Message-ID: <CAMMMRMdk1vfR1wfyc9exgyymHDEdemGEeT-spqB7QsjaoheUoA@mail.gmail.com>
Subject: Re: [PATCH 3/3] platform/chrome: cros_ec_typec: disable altmode work
 during partner removal
To: luob87709@gmail.com
Cc: bleung@chromium.org, tzungbi@kernel.org, abhishekpandit@chromium.org, 
	jthies@google.com, groeck@chromium.org, chrome-platform@lists.linux.dev, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 11:54=E2=80=AFAM Bin Luo via B4 Relay
<devnull+luob87709.gmail.com@kernel.org> wrote:
>
> From: Bin Luo <luob87709@gmail.com>
>
> When a Type-C partner is disconnected or ports are unregistered,
> cros_typec_remove_partner() -> cros_typec_unregister_altmodes() calls
> typec_unregister_altmode() on each partner altmode while the paired
> port altmode's cros_typec_altmode_work() may still be queued or running
> typec_altmode_vdm() into the partner altmode driver (e.g.
> dp_altmode_vdm()).
>
> Because typec_remove() clears adev->ops without waiting for an
> in-flight typec_altmode_vdm() and device_del() then releases the
> partner altmode's devm-managed driver data (struct dp_altmode),
> cros_typec_altmode_work() can race with partner altmode teardown and
> trigger a use-after-free in dp_altmode_vdm():
>
>   BUG: KASAN: slab-use-after-free in dp_altmode_vdm+0x312/0x5b0
>   Read of size 4 at addr ffff88800a577448 by task kworker/3:2/60
>   Workqueue: events cros_typec_altmode_work
>   Call Trace:
>    dp_altmode_vdm+0x312/0x5b0
>    cros_typec_altmode_work+0xd4/0x270
>   Allocated by task 66:
>    devm_kmalloc+0x74/0x230
>    dp_altmode_probe+0x156/0x710
>
> Add cros_typec_altmode_disable_work() and
> cros_typec_altmode_enable_work() helpers and bracket partner altmode
> unregistration in cros_typec_unregister_altmodes() with them (also
> resetting DisplayPort per-partner state). Disabling the port altmode
> work item before typec_unregister_altmode() drains any running worker
> and prevents partner driver removal from re-queuing it until the
> partner altmode is fully unregistered, then re-enables it for future
> partners.
>

Thanks for pointing that out.
We already have a similar patch under review.
https://lore.kernel.org/all/20261018023438.3902617-1-mhun512@gmail.com/

Thanks,
Andrei
