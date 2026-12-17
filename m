Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797532418;
	b=5JpdTSULJBdLKzuS+GqKVK8IQsCRVqBpUrhAHdJE65s5dOt+Qr+lWlxtvLYZYJNpYjFG
	 FRzfNC/32F58FYnCSaPcKAHhzbu5JYABesvh9DWSiumX2jjTMnFGMNnxODwaYsQY+lZcC
	 6W77gD0ddvrvlxiLGCfSaXslIeyvS0Z2xvqkkn3zfl+DXLYMkm5FolD2OeQOEeDzEUu8g
	 tq8W9kG7jzORIbWYtxsuXcDjZA9PZJiFj2wRR8E8urs7r4bqM+wpDyxXblMU9AHEOx77K
	 epadiRbDC3edn+ludbTO69DNaTNcMLRcb+Huh9XJMCr/MsAn+ddDikzSaL3AaqfS1mA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797532418;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=T6grYt3bwiUtz97eMSqrSE51Hde8XZ+WFMbrQL9gdWo=;
	b=BAPsmA8XJw6qDlTTfEYUEvpXINIuKSdBp+xnEceM5b+ahs06c2ql+QOLYYcn8Mcmak0g
	 KF3D+2zdwhapMD0Wb2CpGvJo3X74omYr+Z21Qu2yjOypKuFr0ZdpMbJQG0raxbipivoIR
	 onpKCRCTndWDRfiv0SKVXjDlcLU7AOx245jJhfX0ofGWsfgxCD+0eSh8VK4gixKwPykPf
	 9xc046Wbi6u/LdbiOaWPoM3RSF1A6JZTSBUgZYBf1GbKbIknhWUnwXaahfCVIi9PjC8g4
	 LwvkKyyEsbk1G21V5Zv2eIjlnJYXbeQKXL3lCxwuUVdhDlydAPez69eKj9H4kl5PCSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=c3clRZmP;
	arc=none smtp.remote-ip=209.85.214.198
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74A85606A31D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 18:33:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74A85606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=c3clRZmP
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f08491d837so7431055ad.0
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 10:33:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797532418; x=1798137218; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=T6grYt3bwiUtz97eMSqrSE51Hde8XZ+WFMbrQL9gdWo=;
        b=c3clRZmP+hcfBXoyhPZaw//qVuE01miFzCQ+qJzGGE0Sq1nGm4NQuVTMVeq6K/2VmO
         /KjGOhGDoRoZNQ6KRCkqF9cOs4Ssv4V3mvgMqgRm69/pxVBLuaFXby/Ay6nAFn+dAnkb
         UeFeLpAw+aMD+Rvw9FaocTRXSxWlot7RYrVsH0wYY0Phd+vXECvvWMt7UENXB6QE3OOS
         hhE/OxzjtNe46ZDLjjgQ9mGmqLciQhOPKo8Vb9W2VdjVa4jAP1FKosw0r2Obc25EK1pA
         jgej6daVchXZakzFLQpe2xvfThFgh9GOeaPhBG273jOfX4lyAHb5pDzE6lFh5e0+pEwK
         kRzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797532418; x=1798137218;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=T6grYt3bwiUtz97eMSqrSE51Hde8XZ+WFMbrQL9gdWo=;
        b=PzNwCQrIUiWpBk0PpWALuz2Z0UL+xl9/m0Qf7f/q6AX02QVxIQA/M8hEqUKed21qDM
         /X+1hVh9lGMCiglJ9RJOsyoKHBms/i5+CDWKgU7rSc9S6Ga1ce5L+3BvZx0E6i2BRWnt
         VQR7KNiE78YINg4g8Nv7E7ovKs2Ln2dAQ/7dZDvHJa4huO3WNkf/4U/bCqRXUF4UeaQX
         nTdRtm7/LyvoTRKs532R1U0B/jka5GK45KNAYaAAU9HHi1Yb9xzlhSCJWkrWrRBCc76f
         bBfdd/KRMJHR5dFoNhLE0PTuVy8c48T6Xqy96D6T/862VEeRmm4OIoKJITgzwvQx0xbN
         1Ipw==
X-Forwarded-Encrypted: i=1; AL+hErE6/2dyWbc5DHl2o+NLQYlYaJ/eAceGudvBVIg/vbB6T3skAcmb6fK+yOuUfsHSvGC+Odp06PM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGRDXhQBKNp7aQOalchtfAwzbxFao30eMeH1R3vdjchlpkh8XeR
	CCfMNZu+fG6as7aIN/cRpWIfmzvV0xBaeP1bz2Ayxkfe8kFqESnue38OxPQFY5bcF/96VHjx7K5
	Lnx2c01t0E3LWRkVwIUsfRHmP6glAESyviw==
X-Received: from plbml8.prod.google.com ([2002:a17:903:34c8:b0:2e9:4bb7:2719])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:903:252:b0:2f5:4756:5aa8 with SMTP id d9443c01a7336-2f548a01eabmr21073605ad.23.1797532417615;
 Thu, 17 Dec 2026 10:33:37 -0800 (PST)
Date: Thu, 17 Dec 2026 18:33:36 +0000
In-Reply-To: <20261217082106.2056676-1-runyu.xiao@seu.edu.cn>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261214055035.643728-1-runyu.xiao@seu.edu.cn> <20261217082106.2056676-1-runyu.xiao@seu.edu.cn>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261217183337.1294062-1-rathodpriyank@google.com>
Subject: Re: [PATCH v2] PCI: shpchp: Fix poll timer teardown and cleanup ordering
From: Priyank Rathod <rathodpriyank@google.com>
To: Runyu Xiao <runyu.xiao@seu.edu.cn>
Cc: Bjorn Helgaas <bhelgaas@google.com>, linux-pci@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Jianhao Xu <jianhao.xu@seu.edu.cn>, 
	Ziwen Wang <ziwenwang@seu.edu.cn>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hey Runyu,

On Thu, 17 Dec 2026 17:21:06 +0900, Runyu Xiao wrote:
> Snapshot ctrl->poll_mode in shpc_init(), mark ctrl->releasing before
> cleanup_slots(ctrl) with timer_shutdown_sync() in poll mode or
> synchronize_irq() in interrupt mode, and skip slot event dispatch in
> shpc_isr() while ctrl->releasing is set so CMD_INTR_PENDING wakeups and
> RW1C slot status clears still function until cleanup_slots() completes,
> then mask global/command interrupts and free the IRQ.

The ctrl->poll_mode snapshot and keeping interrupts alive across
cleanup_slots() make sense, though cleanup_slots() still looks racy
during drain:

- list_del(&slot->slot_list) runs before destroy_workqueue(slot->wq)
  and pci_hp_deregister(), so a draining remove_board() can hit NULL in
  shpchp_find_slot() and dereference p_slot->is_a_board.
- cancel_delayed_work(&slot->work) is non-sync and runs before
  destroy_workqueue(slot->wq), so an already-queued INT_BUTTON_PRESS
  item running during drain can re-arm the 5s slot->work timer right
  before slot->wq and slot are freed.
- Masking SLOT_REG(i) before timer_shutdown_sync()/synchronize_irq()
  can also race with shpc_isr() doing a read-modify-write on SLOT_REG.

Thanks,
Priyank
