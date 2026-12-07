Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796612544;
	b=JrgnT1CBv/MqvAEHUqbCNBcrE9xmknf+omKY5Ey2SCuOQF/5GU5TJcaiYXAUsCGmUslP
	 YK/7pRuEZJc4Kj7UpzjYHrrq986nmSoITKvjLAo2gE3wIFR2GdNeNkDmYgn3uEOP/IF0c
	 +eX8n25T9Nqo5ZTkRSL4p2r5BLXtcOK9MVstLc1ZdzcPBn4HAvvPBY36Kom/6OtbPdVM7
	 2EOwNGma4/i/TfdmME4NfMJUOMT8I+T8Pkye5KguANoA7am+XFUW9q2kUqiYZrHCxwqZV
	 xuEM/LKv3+sZoQ8acaWcESrJfwDguaHcp24MgKoRPeJsFnFrrWNa+AEQoh0srgIAX7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796612544;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=XYt7i8Wjkmj+uieb1mb/ZOjitcwqBJZCs/NnX87GYlg=;
	b=vjcVDMSPnJH9wW/nAGhFlcIGfBplPf0RtzQxxtQ2m//KtyjkqMQYazTs4djJUo55PfuW
	 67NwnCUUndyfd7oDNctywvyEkHpubz/oozMb2lnduXT0T3VzwPIsOmofWTc7gBTqCoq71
	 8XQkO7Zj4NVLXKoegiGqwE3LbalxdKdMUKclNK9FIvSA7KJdr3BCzVuc/TM9oUIQmVqsm
	 nshbqkH4qM1dxNbDRmSz9fqv3jXroJSgslt8pZZCdnZHiPa3DQD6c3LhZqM7YTHf0bOZR
	 8iHYUKwVEcNFQEAuqZxYg5axy3LhTwvNuDFxA46BIeW3CjyuN1hyMLKpc5DSnowJmsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=A15u4YuJ;
	arc=none smtp.remote-ip=209.85.219.72
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E18D606A339
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 03:02:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E18D606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=A15u4YuJ
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-91c6c1e082bso64670326d6.0
        for <stable@vger.kernel.org>; Sun, 06 Dec 2026 19:02:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796612543; x=1797217343; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XYt7i8Wjkmj+uieb1mb/ZOjitcwqBJZCs/NnX87GYlg=;
        b=A15u4YuJ9XiqJwK7qftgV8Z1QSL3Hoi9GQCz/C/dLEByz4XqevFchd7Y+5Wpn/o2o1
         qSa5WFGTgktKATRH6oix59VRxcONR7nrEed/GxdcD4sU4KScc2lUmPJS0bQqlxBvnD2V
         aeGgZw++APweowM+TwTKy8jQeyg75IbZOzMlxLH2QDlIY0ME9m7vg7svWIuzoBA9jOdI
         f5k8gQLcPb5Y+vvdF55VKMf0uaYD0K+BxWfk5WOuk5N9yThL5P2EXghkveVcxejodzhl
         xAN4uqAHgeFmIfKmCPvSKnWKkvKOe3Wsbjrco4lTHFlxvfSlRP/mcaqP6CFt7gP5wdRT
         AQUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796612543; x=1797217343;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XYt7i8Wjkmj+uieb1mb/ZOjitcwqBJZCs/NnX87GYlg=;
        b=W1RZddC3sH+uqKMtDnAFd8C3JdPwR2CySZkVS7cNn1ghTkX3iF0dIsIHZutmaQ3Xp1
         8B2i6d+eDpKYhja+39Pn1nIk/mwqB4poROXOJcm21QZ4BPUfZzMTJBThrOcgAd7yd3E3
         fS3OCgtSx23McapafJJfDnvOlz3eDWleDQEsz/hRzisp5W4MFCbIcmEb04nkjsy8eJrc
         Gy4CsIkmoGznqI1DuLEci4OtwDm1f2tzAifop8GfgcUmz0WKwJLW37SwetauqHqK1++l
         SLMVtYpVvgnEzqNuP1KlAF5RmDIfzrwoo1VqQ3EWfv1Mq4WKmkaV+blNYV8JAohV+Mlm
         xz9Q==
X-Forwarded-Encrypted: i=1; AL+hErF+0MVdQ98NYptanOSP/dieEbtnWItmn9OLjd/lIBSxZdeVr8/g4qCIhASKfD/0JS+ApjYfK/A=@vger.kernel.org
X-Gm-Message-State: APuU4Z8hmcOg7H7wjAUQDlLLofUT0gUgBYGcpr0uw6VuGwJxm2Ki5wwE
	4rPeKhl88HeShqQuQD1bWrrk88TgO8H0Cek65XCFjzODxmpScx/aL285zVC7yEfujHI9p1YgkEH
	VSxq+AO+LWw==
X-Received: from qkbec47.prod.google.com ([2002:a05:620a:486f:b0:945:c41b:315e])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:1b82:b0:946:1dc:a276
 with SMTP id af79cd13be357-94a722cf5b8mr1763149085a.18.1796612542831; Sun, 06
 Dec 2026 19:02:22 -0800 (PST)
Date: Sun, 06 Dec 2026 22:02:22 -0500
In-Reply-To: <20261129-net-atlantic-aq113-apple-l2-filter-slots-v4-0-a3dcbe04967d@jannau.net>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261129-net-atlantic-aq113-apple-l2-filter-slots-v4-0-a3dcbe04967d@jannau.net>
Message-ID: <willemb.104953c13b466@google.com>
Subject: Re: [PATCH v4 0/3] net: atlantic: AQC113: Fix regression on Apple
 silicon systems
From: willemb@google.com
To: Janne Grunau <j@jannau.net>, Sukhdeep Singh <sukhdeeps@marvell.com>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Janne Grunau <j@jannau.net>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"; format=flowed; delsp=yes

Janne Grunau wrote:
> Hej,

> commit 6c1ca112a6e4 ("net: atlantic: fix AQC113 HW init: ART, L2 filter
> slot, MAC address") broke data transmission on Apple silicon systems
> with integrated AQC113. The commit uses the queried filter caps from the
> firmware which may result in using L2 filter slots starting from
> `l2_filters_base_index`.
> hw_atl_b0_hw_packet_filter_set() is not aware of this change and enables
> /disables L2 filter slots starting from index 0. When the firmware
> reported `l2_filters_base_index` is high enough (9 on Apple systems) it
> will likely disable the L2 filter for the NIC's own MAC address
> resulting in a complete loss of data transmission.
> Another issue is that the number of available L2 filter slots might
> smaller than AQ_HW_MULTICAST_ADDRESS_MAX (32). This is the case on Apple
> systems with `l2_filter_count` == 29. To avoid -EBADRQC when L2 filters
> run out query the number of filter slots from the hardware.

> The fixes in this series restores Ethernet data transmission on an Apple
> M1 Max Mac Studio and supersedes my previous "fix" in [1].

> Link:  
> https://lore.kernel.org/r/20261024-net-atlantic-aq113-apple-regression-v1-1-b8305415a8b1@jannau.net  
> [1]

> Signed-off-by: Janne Grunau <j@jannau.net>
> ---
> Changes in v4:
> - clamp fw supplied l2_filter_count to 1 - HW_ATL2_MAC_MAX -  
> l2_filters_base_index
> - simplified min_t to plain min()
> - fix 0 vs. 1 based indexing error in hw_atl2_hw_packet_filter_set()
> - rewritten commit messages
> - Link to v3:  
> https://lore.kernel.org/r/20261127-net-atlantic-aq113-apple-l2-filter-slots-v3-0-b5efbc124dcc@jannau.net

> Changes in v3:
> - fix off-by-one error in hw_atl2_hw_packet_filter_set()
> - ensure hw_atl2_hw_packet_filter_set programs only valid L2 filter slots
> - validate firmware provided l2_filter_count
> - swap order of changes to avoid introducing temporary issues with the
>    main fix
> - rename added hw ops function and switched return value to unsigned int
> - fix typos and rewrite commit messages
> - Link to v2:  
> https://lore.kernel.org/r/20261108-net-atlantic-aq113-apple-l2-filter-slots-v2-0-0b988d031c78@jannau.net

> Changes in v2:
> - Leave atl_b0 as is and copy hw_atl_b0_hw_packet_filter_set to hw_atl2
>    to adapt it
> - Enable L2 filters for multicast addresses correctly
> - Query the number of available L2 filter slots from HW to avoid
>    -EBADRQC if it exceeds `l2_filter_count - 1` and use promiscuous mode
>    instead in aq_nic_set_multicast_list()
> - Link to v1:  
> https://lore.kernel.org/r/20261026-net-atlantic-aq113-apple-l2-filter-slots-v1-0-d72e99b69583@jannau.net

> ---
> Janne Grunau (3):
>        net: atlantic: AQC113: Clamp L2 filter count to [1, 38]
>        net: atlantic: AQC113: Limit multicast filters to available slots
>        net: atlantic: AQC113: Fix hw_atl2_hw_packet_filter_set for L2  
> filter base index > 0

>   drivers/net/ethernet/aquantia/atlantic/aq_hw.h     |  2 +
>   drivers/net/ethernet/aquantia/atlantic/aq_nic.c    |  9 +++--
>   .../ethernet/aquantia/atlantic/hw_atl/hw_atl_a0.c  |  7 ++++
>   .../ethernet/aquantia/atlantic/hw_atl/hw_atl_b0.c  | 11 ++++-
>   .../ethernet/aquantia/atlantic/hw_atl/hw_atl_b0.h  |  3 --
>   .../ethernet/aquantia/atlantic/hw_atl2/hw_atl2.c   | 47  
> +++++++++++++++++++++-
>   .../aquantia/atlantic/hw_atl2/hw_atl2_utils_fw.c   |  4 +-
>   7 files changed, 72 insertions(+), 11 deletions(-)
> ---
> base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
> change-id: 20261026-net-atlantic-aq113-apple-l2-filter-slots-6342515c5318

> Best regards,
> --
> Janne Grunau <j@jannau.net>


atlantic maintainers, PTAL


