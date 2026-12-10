Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796931089;
	b=k9HiSOgzw09H7waFxy5rji7EsNYHNAZs27Qx8PhC8nMuyhqPQjk6JQmPJB4D7RT3ce2W
	 q7aVC4eFB+4niOrfmlXJGFze/Ozp/8vSNdJ1dBh88XmLLQdrJWAh8Uq7A3vTIn+fqsj9T
	 mPmwh070RB9+rWDDMaDmXKZcSXf+G8LDW6akwUjJMvQU6LtsN0LeLnso9a4cjL6plrgbS
	 ylhOSK50q/Q/qKt1p2XV70B7sh6BRSp0lblbjLJxJhxbe+rqnO8TsqUrigxIrf4pn/0SS
	 mlr34mlkmOxq6wuWhFPfEmjq91gZiqNukE0A37YZvfsAQZ4xQnqruS4PmlZxOYS/uhA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796931089;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=6QKTpSojEnAR+m8+OwewY025nCKThXvXEoxq1RXdgFw=;
	b=arYF/4uH/HsmM/hIa5soqV6/Cts2C0wUgSotlQkDjIAKpOyvN7YKLsUw7yS5bqCa0RnT
	 sUnewRtoLueCrdSVVGyGv8+rJU0PUQrkQBtoqj5SdsyYf+h/GF8sdev4CCrd/F9Z7tpqP
	 CSLQBlwAPH5e3/1FRMdXZPuDxvWlN/W9f7AMkHw7fOIVEU/MoUwwNeX84iP3igoTwSeDg
	 qkDi9uEk6v4u0gyMHdE8Cdh1FfuBE3DJ4NGHSfUOeV0Cnb83QPstVQnjsp4pamHPW7UHc
	 rgpbYQD4SGqC3I9gKET64LcWIPofKsZHtxtJavhNT7tditbFA0UYct2JmmBrF0ozWZQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=RrLUDnbR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6682D606A31D
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 19:31:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6682D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=RrLUDnbR
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6ba4ce91e21so1906a12.1
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 11:31:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796931088; cv=none;
        d=google.com; s=arc-20260327;
        b=VnzvLVd6FhRltOvGLBKK0vmYPuvLJwy/qX2XCPOxqDTqEhU6Hx8+2hvg2uGC8DU45E
         qG+qLEZ/D80czKyfvzoRU/iGr/IlA87KnUbz62+iZkNIdzFpYoSLBxAy/8lr98iezvle
         N5UO9M6PpZ15W3ihGOb3eUDkPzmNOQU2kb2M7XlvKeinPhwhvcX66ipTxRLfvuzzrLhW
         hJ4aDH6b38PWY9P2n4wfZM0zF/4UsBmqTwL6y1pP+G5NIP11TsUPE/s6fdmQEiJAS81M
         25N8ZwQBOsc46AxxCtHB7qdHkwP9nSElxMix+j792GlDElEm3oe28bAFXnpjNL1aZ+ef
         c9RA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=6QKTpSojEnAR+m8+OwewY025nCKThXvXEoxq1RXdgFw=;
        fh=e12KQ3h6pFbvFxgQfG00mt2wEt6tuVt5SF+JAP+YkWI=;
        b=ARFg3TVXp7z/7H4GLQZREsB7jT/VuNR5z1MVoYYx36WklHII4dntZRY8X9HiReepDS
         Qdi2Pvt20trWnPnM4obOThsz69UD6erbx4HfEqGHVHyDFCtxjOmaqgfrDgLz5R81ciKw
         4vBtuKl/gdqT2KnzDdYf0jzhpNF58wmIZcH2optElGRYb1/sU9BlXXYy0uMFmgozZWcV
         CGFtA9+kvRpzLQqHoIrwqY1XR8lLVhxU9aqDBobZvlNZyFqQwdfQckP17HJ+8u1wx16d
         X++Mw7TrYBt9D0hO93Cr4mj8bEanyTwxKeQmPIPQ+c/R/nhje/0XYbAJy0GuXfbxRtmv
         +pdg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796931088; x=1797535888; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6QKTpSojEnAR+m8+OwewY025nCKThXvXEoxq1RXdgFw=;
        b=RrLUDnbRojV+zRT4nusHNPVbiEOexMDQDaTBgr+KZZDqE0FPlscbWlADaBjIXFbxvO
         LUjdBVStCxKeljazMuU4iZiFyTgM9/N5t8YPLBVZQsb+2T60ASKY+pCztPditu1VLE16
         LoUwIyQ8G7GClUpHSIz79xes8DDf38sXtAhC8lG64zH8cz8CIVhx2MkmCFJkiYbZx4s1
         9iy6PqtVft+y0mFkf3jX9hb+DAJ7mcggbWlcApClHgUE7cpyVNwCuCYxWfmEsykck6hN
         W8oy4sCkBJEoFSRulLV6u2lCH1XYsGwhHEIHx4mYy3r67m3SmMOpVkXxl0/aJtLnZ4vq
         b47Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796931088; x=1797535888;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6QKTpSojEnAR+m8+OwewY025nCKThXvXEoxq1RXdgFw=;
        b=Wr33ax1PjcxLVjakmxm/5BntJ8wxFxPNNf4qFQizJWEAL/iz4BzQA/GNt2JceNw5c1
         uWbU0QZnq33js/lI7tMRoFkW+VwCxWVYwBj8eRbc4lyE908j396pNEjackwlw2xmQ0Jw
         pvnSklZEjdbh5zLjGsk9s6f1OqoD5GZ75qwCW1bpR+D3TDTQIBKVYbNzKS/8z0EoYNwB
         tMNcgfrRtGV3Hl6xfpD6f6zmVSIaLM2aTGOG77WYvhUNIEdckO9qaEyxuap0bRsNd5eb
         rl6KL2hqm+yiNWf2t4bEtMKtVzlv2WnmhTKUU9ptPovqw9DWywDVhClHVgkQd7OUgbh9
         mvqA==
X-Forwarded-Encrypted: i=1; AL+hErHllktdm8yb/cJBi+Jvv6hNe1AxnnLGYMpwITA/ncOz0CnzdV2598CshIExp0Se1pezx3m/G6o=@vger.kernel.org
X-Gm-Message-State: AB4q+uF1hACKzMPSYM3glZZh14+4+GXz1ZukCJOhyxXfehu6/x1viyKJ
	M3uG4ExdPDTBpvczUmPlvbO2n1Xmr/RGMwXkf6BX9QIGBETWUwIwZGAPqAwuH5ADz1WQz1OE8AZ
	WqZAFj9L53HK9iuTQ1G08Qq6jG8J5swa7o2MLShW/
X-Gm-Gg: AZFdTZebyLRy3PJqy08Z+L0sVKkEf3sY8ZQTRQFyCmgxwiNQ7I5Zt2cPP6I1Q6nnWWL
	Wrx6Azl7PiFgQD2AndB2JktXHa+tmuIiK52oRdi6BtGviOr0iAg+uIdEHrHALFEbvTuARYQaXZi
	hhpcvShT6AxBLNE3k8cNgPjB7COESslM6sy8h79GPs53fa8IEwn0SNPa2lJXYOPyzFBOY+Ilnsb
	xGmUewmrkKzxKkL+3VldbewZ5Fx1D264hGRRCTi4tUz/QhMalTxrRc7CfWxXsLhkCyHR4s64TM2
	2iwNSsXsbc0DZBPwgg4NhzUebDsq6Xab7OJimga7RqdBxXwwcT4SYZv1DuzLPsS0ZxUD3JSG7fi
	Lsvgmz67yIJAdxpV/Dwcyrapw6ImBrP37z8+WgqbwCxviv1K2TvPwlkRnGMyiXJyEdKj4kWUzJr
	gWpiIbVhz4ONBuj4b9b+fEmfr4LeXyqVe7zKhTaunKLXesTrcT3Cdfe1vZbZ9TtoVBo7iy1w==
X-Received: by 2002:a05:6402:c6d2:20b0:6bb:c9ea:bb82 with SMTP id
 4fb4d7f45d1cf-6c17719c074mr4727a12.2.1796931087348; Thu, 10 Dec 2026 11:31:27
 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261206141144.713822-1-r772577952@gmail.com>
In-Reply-To: <20261206141144.713822-1-r772577952@gmail.com>
From: Mina Almasry <almasrymina@google.com>
Date: Thu, 10 Dec 2026 11:31:15 -0800
X-Gm-Features: Aa3M54oxU83cdmkKyWBTj_7Sn1kwHI75LM98MdDWKtY-wAcwjmY-kbzcpxxxp3M
Message-ID: <CAHS8izNs2S3QfDoaE2DqvzifXsWb+NuepezC7DCOTBBK3uhN1Q@mail.gmail.com>
Subject: Re: [PATCH] netdevsim: bound port_count and num_queues in new_device_store()
To: Jiaming Zhang <r772577952@gmail.com>
Cc: Jakub Kicinski <kuba@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Paolo Abeni <pabeni@redhat.com>, netdev@vger.kernel.org, Simon Horman <horms@kernel.org>, 
	Cong Wang <cong.wang@bytedance.com>, Peilin Ye <peilin.ye@bytedance.com>, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, 6 Dec 2026 22:11:44 +0800, Jiaming Zhang wrote:
> +             if (port_count > NSIM_BUS_DEV_MAX_PORTS) {
> +                     pr_err("Value of \"port_count\" is too big.\n");
> +                     return -EINVAL;
> +             }
> +             if (num_queues < 1 || num_queues > NSIM_BUS_DEV_MAX_QUEUES)=
 {
> +                     pr_err("Value of \"num_queues\" is out of range.\n"=
);
> +                     return -EINVAL;
> +             }

Wait, bounding port_count (256) and num_queues (4096) independently still
lets "0 256 4096" create 256 * 4096 =3D 1,048,576 queue pairs (>2M rx/tx
sysfs kobjects) in a single nsim_drv_probe() -> nsim_dev_port_add_all()
while holding both nsim_bus_dev_list_lock and devl_lock(devlink). That'll
still stall concurrent devlink dumps and devlink_pernet_pre_exit() past
the hung-task timeout. (Same concern with Hangbin's suggestion to double
them =E2=80=94 without also capping port_count * num_queues or picking much
tighter limits, the worst case just gets 4x worse; AFAICT the highest
queue count used by any in-tree selftest is 256 in tc-tests/qdiscs/mq.json.=
)

>  #define NSIM_BUS_DEV_MAX_VFS 4
> +#define NSIM_BUS_DEV_MAX_PORTS 256
> +#define NSIM_BUS_DEV_MAX_QUEUES 4096
>  struct nsim_bus_dev {

Two things here:

1. AFAICT new_port_store() -> nsim_drv_port_add() completely bypasses
NSIM_BUS_DEV_MAX_PORTS. Writing "0 0 4096" to new_device and then adding
ports via new_port only checks for duplicate port_index in
__nsim_dev_port_lookup() and never caps nsim_dev->port_list, leaving
nsim_dev_port_del_all() unbounded under nsim_bus_dev_list_lock and
devl_lock() on teardown. Shouldn't nsim_drv_port_add() enforce the port
(and total-queue) cap too?

2. This hunk fails to apply on net-next (which broke NIPA contest),
because commit c153da399354 ("netdevsim: support devmem RX and TX
bindings") added `struct device_dma_parameters dma_parms;` right below
`struct device dev;`. Please rebase cleanly (and if NSIM_BUS_DEV_MAX_QUEUES
is only needed in bus.c, it can live there instead of netdevsim.h).
