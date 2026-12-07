Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796670025;
	b=tTdaLEykHLty0WBEzPm373jAnxSBm78NDzmzSPNzEbBv9qGNe7aPMgmQYSc3K6S8xx6g
	 KXi9W5L62VN23857RazSHUUKGlIaWq3+CpZ4XOZJAH6HEdf5u/n2Rn5cTG7XHoc2/FbCg
	 lyfPu/q50y82jJliaZgKrgBXTgR8BwKKVuOoh9LuhKLZHfvxA+vGjH3GW3p1Q+vAvza/i
	 Odx3qvCAhMLEjpRRE/jpfSm0lPfo28WzlOhy74TP7fovMi1PZOKkumSeKQo4aBqWNufY3
	 hMrU+4EZOKAkz1RM0CTGRMIdSGaIP7R+THmYZL4icacTdUkoTuO92MmsitoVeL4JiRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796670025;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=nxq42UBGWKnmYtnYoLNFvp+3axsFtBm4sDCS7J6sfP0=;
	b=K71cOJu6EZrJ1AKJwFEwLkHf/eZSJ37RqIjIOrTYDWlC9GQaRAoXjsrGz60sbpWWKMPD
	 ROSlgU1doX8gJzkgUZj1m+4Fw9eCIMhrhasv+WiVwnDqORL/EIgaqedR9mZEUsUlw92Mx
	 UlGtvs03tGsFRcUVQmayWO45+JDQXxm10Xtve0tWhPir5fBPRsEfl/2hSOz+/kXrbxnWq
	 +vbs0PkOJ2W2PjbIoYlcitclkhCwiCtuR4uildE3jvkswIn6Wh4VPGKahlBC7CPMS4aGr
	 Wll9gx54RtZ6O6fhMO00pRcsHMOD8C1v5AVrlYE6rKNQ2UEKbkwuzyOn7mfZeLGd2tA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--eugenehlee.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=AhQZk7Su;
	arc=none smtp.remote-ip=209.85.210.199
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42E5C606A33A
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 19:00:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42E5C606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--eugenehlee.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=AhQZk7Su
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e2f375c58cso543843b3a.0
        for <stable@vger.kernel.org>; Mon, 07 Dec 2026 11:00:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796670022; x=1797274822; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nxq42UBGWKnmYtnYoLNFvp+3axsFtBm4sDCS7J6sfP0=;
        b=AhQZk7SuqGQKRUpOJbGcE6gWxd7lpozcEZIukKl6AvOVr/868R5AsYQB1jbgyGnGFB
         +5/GMXrtafxbr3et1nsKW5cm0ah3ZnLIWJIluzxfkrf4ddgL8SOHxAjIbIrxp9q/LbbB
         O84AwETac+NKhwKtKf2Sz4vCeJAVJL+WQ8BN7ljYPnSbPteZZN2hW+LCdflZn5jfsUFr
         /+8CkU94FWWwXtu80auyWfbL44p0bCKL/ia/skCO6ddcuSjV/1HoiiacnFQmgd/YZdfr
         ExprCSbFqqIuUMf71Wha6iO+JrWiuO7RqNAeScdADRHYOXlFCfHtUWz0lPvrumTxbxRu
         u+2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796670022; x=1797274822;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nxq42UBGWKnmYtnYoLNFvp+3axsFtBm4sDCS7J6sfP0=;
        b=ZqW2Pltx/9BpVwLfpKwi1WrC289TM+spu4HVG6gm26ouQhfT1qOkOuU2ZtXpjVDEnO
         KVX7ij11smp+4chBtyCe4+A939gg5zMK5YTUp7kj2y5+ghIqM+hBMt+oORU96/MJVvZr
         0JZ7+6nDtUPrl4hJbA97qjvUsjRJrNteRMc1uMMlwZx5BoIi4rNUZhLjrvQJAYzXJ1AV
         2/QML1xc9zrKuEBcxddAEDmS9aBS9rxFn2lnLWOsglDM8WaA6vIT1M7hX9clrmWznIEf
         Z1fJuXPrg5u9bn1a3vpvLa7oe9vTK4d9vhSVQKVXiclKFAzCLklzmf0naMJLxVKNEiqn
         pUNw==
X-Forwarded-Encrypted: i=1; AL+hErHc5FGaiEEVjx1tmZnxHImiOEQNWYo8osBgCJ8e2+SjizoH85dfLxTFPI/lIHn4zi5bgozV3u4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGcXDUYkpvsJDoUYVydZTt4KGXAXlOG7Vn8rjrE4mCleIxMN2Ju
	iCiarXRlEiWASx/kCaYNdxDSos+/buLldNzTEDKI8gw/uF89KYmKtBrJBZYbPgwOC+aNqfkb/OH
	x0sj6n0Hc73O0Vpf8AlpOXQ==
X-Received: from pjbgd10.prod.google.com ([2002:a17:90b:fca:b0:3b7:e483:45a7])
 (user=eugenehlee job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:2d4e:b0:3ab:5832:72af with SMTP id 98e67ed59e1d1-3b5e0622a67mr9061675a91.32.1796670022399;
 Mon, 07 Dec 2026 11:00:22 -0800 (PST)
Date: Mon,  7 Dec 2026 19:00:18 +0000
In-Reply-To: <179641106575.3146.8858224123043442972@kernel.org>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <179641106575.3146.8858224123043442972@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261207190018.1027426-1-eugenehlee@google.com>
Subject: Re: [PATCH net] gve: Move XPS configurations to preserve user settings
From: Eugene Lee <eugenehlee@google.com>
To: netdev-bot+sashiko@kernel.org, joshwash@google.com
Cc: netdev@vger.kernel.org, hramamurthy@google.com, andrew+netdev@lunn.ch, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	jordanrhee@google.com, willemb@google.com, przemyslaw.kitszel@intel.com, 
	maolson@google.com, nktgrg@google.com, amaan.cheval@gmail.com, 
	awogbemila@google.com, csully@google.com, eugenehlee@google.com, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Fri, Dec 4, 2026 at 11:04 AM, <netdev-bot+sashiko@kernel.org> wrote:
> > Store the CPU affinity mask assigned to each notify block in
> > gve_setup_notify_blocks() and reuse it when configuring XPS rather than
> > duplicating the CPU affinity calculation logic.
>
> [Severity: Medium]
> Is this only a de-duplication? The formula removed from
> gve_tx_add_to_block() does not look at the NUMA node:
> [...]
> Could the commit message mention this change in default TX steering?
> This patch is also tagged Cc: stable. Trees older than d991666b7b699a do
> not have gve_get_node_mask() or cur_cpu here, so would a backport need a
> different approach?

Yes, this is not just deduplication. Reusing block->affinity_mask
allowed default XPS and IRQ affinity to align. I will update the commit
message in v2. The older stable trees before d991666b7b69 would likely
need a separate backport.

> > + block->affinity_mask = cpumask_of(cur_cpu);
> > + irq_set_affinity_and_hint(block->irq, block->affinity_mask);
>
> [Severity: Medium]
> Can block->affinity_mask name an offline CPU here?
> When priv->numa_node is NUMA_NO_NODE, gve_get_node_mask() returns
> cpu_all_mask.

Yes, the affinity mask can name an offline CPU here since
gve_get_node_mask() returns cpu_all_mask. Will fix gve_get_node_mask()
to use cpu_online_mask instead in v2.

> > if (netif_running(priv->dev)) {
> > err = gve_adjust_config(priv, &tx_alloc_cfg, &rx_alloc_cfg);
> > - return err;
> > + if (err)
> > + return err;
>
> [Severity: Medium]
> What happens to the XPS mappings for newly added TX queues if
> gve_adjust_config() fails after gve_queues_start() has already committed
> the new config?
> [...]
> [Severity: Low]
> Does gve_alloc_notify_blocks() need to clear XPS for the queues it
> drops when it clamps the TX queue count?
> [...]
> Or would it be simpler to defer the offline XPS setup until the queues are
> actually started?

Yes, the new queues would stay unmapped on a partial failure. I will
move the gve_set_xps_mapping() call from gve_adjust_queues() to
gve_queues_start() and track the configured TX queue count in gve_priv
so resets don't overwrite existing mappings. This also defers offline
queue count changes until the queues actually start.

pw-bot: cr
