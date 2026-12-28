Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798493735;
	b=NCaWo6JsOHVri/xgM6+K+0e1qvI7EYL636Lhf5W2ZDXwHbFNgD/iLh4ML4tp4BTWEKER
	 J1Y6SfvAAlBqnxBkJvGUqRVNab7egen1nbVggDSv+RlV17dSQrZsD1JFZGZXUYbUaEcK5
	 xivDsNCHlS1Q7ff+FEWPB+DnvxniRcxBdrClDVOgpT+ANh1m+48CiZvyWT3wkBDpSXPTQ
	 exSSChaLvpiaMDmEyc75PXbET+Ew4ZOCZOmUiTDM01u6Jzhz8rnNrox7a6IW54WMoIL9f
	 lM+mC6HX3Nn37T7315DoVpDYlQlZSbja91215agG049w9UW30cqJcT4zE1jdce5Gpuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798493735;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=AWIC+vhvkvTfT2j670yZQvCQoTiKv4wxULOTtELVj5c=;
	b=2BsFl3scMht+FeyWzEBIk4vAxKlRsikWh3QS/DJbEGYS083a3i87urkPjPR71BXQccqZ
	 Zbd6yxNLCVqS05gUpuI+eyxQD1mRE+yr0+jGXVbP7DS80K+sAMpDB++y+xkPTYuzkfivn
	 8lRlWkGs3/qLIDxyjxxwLg4Oz/x+b6ICYX2Hkb56iD/78u1iQq/SkVpnNVCPrUX7e20Cq
	 jMvYL2R3VY821x4R/Eocuha+/pRwy3Pbjl4EtU1wkTwq3m3rZ20FEZX4dfjsiKNWqwuIj
	 5GBF0y/a7B4niK2wtyd8eoKfZz0ijvet/EkEo4dpuUQtKAOJ8QwSWcVXAgulOE81PDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--eugenehlee.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kKJXLyMC;
	arc=none smtp.remote-ip=209.85.216.71
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C54B2606A31F
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 21:35:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C54B2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--eugenehlee.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kKJXLyMC
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3bb93a6b92eso7160756a91.0
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 13:35:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798493734; x=1799098534; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AWIC+vhvkvTfT2j670yZQvCQoTiKv4wxULOTtELVj5c=;
        b=kKJXLyMC4HlySrmg6G7mzQ12R93HpkXlLPltEEIiUtJAFfqgW1i0hP2PX5e1GslYhy
         93qUnqjmGC61zOrUdihibiinIZ8yb8YdEdpDVdYWjON3CB6gcVOCkzkckq43tqLjIQU4
         NyzEU1DAYb/qyH6yvITGgVJeeJiDizUI7+wPjiu64DTc9QQuojbCfUj+PjMCheEeKCv7
         7hD/tWcgE3zrp1lFYeMusyiSdvSv55Yc5oL0vmMTgKBsfXklvmes5PU4wM9BEbXk6rLI
         JABvDb2ggAkBQ9b9yyq1SyBLBrsqT6bTD4deC09SOC01a7ElodvOg/c4NSbDzBVyCnSr
         VRRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798493734; x=1799098534;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AWIC+vhvkvTfT2j670yZQvCQoTiKv4wxULOTtELVj5c=;
        b=tWzsyEkpjF03pb6M25lJrlTFUFQsk4rKD1haSeIBd8UBQcsSNn8BqY3lIUZ12JbVvA
         RNYQXO9IlFyG1YAl8coP6zzudbV+4uPj5dm/GNrYBEhf3DxnE1LB8k5IBWi0rcHQEsNj
         E6JkbLK8FyXa59tjLUyCn5Qq55s6JyXjzzoLJbqgflceHrC1bOQL+5voPF04lu2Nklqk
         1FwMZTeWGE8Mupw6wbcwg08ss7rRUwYY9cAmIe2KFLQ2NUbkBzdstHXzIiZe1LyDVy97
         j64QO9DG8UhMqzQxFS66/vcRkeXPzAxGdWhsVwjwvJJnzzxEbsalMGP5Z614YZI5/nJF
         l8eQ==
X-Forwarded-Encrypted: i=1; AL+hErG3Ql08CKWtVgT74MmGjzqYriiSwVbbESOuNI+QQ8minEKxD9nn+ws6h6qgTCV9iK8KQl9hcI4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHJmmfSLMH3X2ApgTuOm5TRX6kCL7l820XvAiYktrS1n0ak9J5J
	uTHa493aleitJAMCd2/BXWL4VGj1sJP37v9dcKJQEXdMkF19AOUaOIjq+0xer7DIkDfRZZ3gR8w
	otIMutFgJTLpbWuupIgKGMw==
X-Received: from pjbgd14.prod.google.com ([2002:a17:90b:fce:b0:3ba:9f60:465d])
 (user=eugenehlee job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:1c09:b0:3ba:d4f:77e8 with SMTP id 98e67ed59e1d1-3bbbbbcc91dmr17712712a91.67.1798493733933;
 Mon, 28 Dec 2026 13:35:33 -0800 (PST)
Date: Mon, 28 Dec 2026 21:24:19 +0000
In-Reply-To: <179841796616.179043.9278933439432256707@kernel.org>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <179841796616.179043.9278933439432256707@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261228212420.4131798-1-eugenehlee@google.com>
Subject: Re: [PATCH net v2 2/2] gve: Move XPS configurations to preserve user settings
From: Eugene Lee <eugenehlee@google.com>
To: netdev-bot+sashiko@kernel.org, joshwash@google.com
Cc: netdev@vger.kernel.org, hramamurthy@google.com, andrew+netdev@lunn.ch, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	jordanrhee@google.com, willemb@google.com, przemyslaw.kitszel@intel.com, 
	maolson@google.com, amaan.cheval@gmail.com, nktgrg@google.com, 
	horms@kernel.org, jeroendb@google.com, awogbemila@google.com, 
	csully@google.com, eugenehlee@google.com, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Sun, Dec 27, 2026 at 4:32 PM, <netdev-bot+sashiko@kernel.org> wrote:
> [Severity: Medium]
> Can the default XPS maps and the vector affinities diverge after CPU hotplug?
> [...]
> Before this patch, gve_tx_add_to_block() rewrote the defaults on every queue
> setup. Could the driver track which entries are still driver defaults and
> refresh those when the vector affinities are reprogrammed?

Yes, the default XPS maps and IRQ affinities can diverge after CPU
hotplug followed by a reset or queue count increase.

For resets, the kernel does not seem to provide a way for drivers to
read or detect whether an XPS mapping was changed by the user.
Reapplying default XPS mappings on reset would overwrite user-configured
XPS settings, which defeats the purpose of this fix, so we only set
default XPS once per queue like other drivers (i40e, ice, ixgbe).

Reprogramming IRQ affinities on queue start for ethtool -L would have
the same problem since IRQ affinities can also be configured by the
user.
