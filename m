Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797775105;
	b=JmTxtjONLabHleZZv1TZPEBHcbTo5uI1gXIAfbx6TNcuIETIAF3K9dtaMWyNayEMW2px
	 Fht8z8r4kl8N3xX5u9sYX4XA5jwvcf3hXknVHN961NkZt9SnMPWNe33uuOYiKQ35EKRtH
	 m+Oig2ZLP8qjBQ06effDIGmCRg/AnLtbLXy25M3rgdZ3gtsWjD1PusURD7UQuG2h72H5A
	 YHIRXlZlwbboQ0UTWxP3cXRtT65JloGcfo6I2Ynvj37ezRyJU61GaFhlAD2+iFpnLlwMd
	 8QP+VeSQb8RlHuX+rRxquHsGXTp2ZSXwNuRABkC9sAEtRCgmzoyVK9yd68RKtJ7e7Xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797775105;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=Dpb4SirQ219gEf9I2kuxGaK2z/E4HfZ1x4QUhcisj/I=;
	b=tc2Poy3eso/MV7Gyajs+D5VVu2UuY/MUdI9l4JzWkhAxPUWhrJN2gpkr24VK3rQ/Q/Fx
	 22lfye8s45oJC2YyuZB4QrjbyuVfz5CBdnXb3MpioWTO3WzXoZXKx6PaOxW0LR9b6lQmk
	 8bhZyXFZ2bphRr7KeLJ8f/eMzUe7lxV5EOzBG1F1CyhRrC1UyYFBn9AW2W+UJ0FOfzDD+
	 NoiUCJGS7jzChXn0hgz/NQXGX0+p2ofpdIjLILfJDzUKGLIShpzjv95zR0kaPIz2xvr3X
	 N0jeDE0d/am8E9bo9v/5Q/RulE2HvLyrSHRDNyeObYfQ8CHbdjd7VV/ixvlYo/EtZOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=Pt8PR4Pg;
	arc=none smtp.remote-ip=74.125.82.227
Received: from mail-dy1-f227.google.com (mail-dy1-f227.google.com [74.125.82.227])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E79EA606A32F
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 13:58:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E79EA606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=Pt8PR4Pg
Received: by mail-dy1-f227.google.com with SMTP id 5a478bee46e88-3282db206d3so8802756eec.0
        for <stable@vger.kernel.org>; Sun, 20 Dec 2026 05:58:24 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797775104; x=1798379904;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Dpb4SirQ219gEf9I2kuxGaK2z/E4HfZ1x4QUhcisj/I=;
        b=FzNQW2D5pz8QY6A4VrrK6XXylVGuP7uxNnCEnZ5WU6jEbNXOU2LhptUhT7vctiwDdD
         FRp6Gn4hxhTZiKJ/m8BA4xf2beqLdG24j+CjviipCObCz5UhGXZ6okxV5Vi9MZ+KDvJs
         rxivd5q1yEXO7EIv8BBcj/NCTinmlWlBql69LoeJ8HAOqFDcW1f1aDYM4+OtWxCl/KrJ
         5M68lvInntx4VHAceDNDpcMCYxQWPpUkDBJFSRsP7rbb186R/cZoIjGF8C2n6a5TkTSg
         COIqh9LoYzeNQams7jSEDrjrMdC6lm1WC5RkB9r9eoeIQfIBwHwe0bybfzBffM9YAr/K
         B3tw==
X-Forwarded-Encrypted: i=1; AL+hErGE2P4cQ8WDo1GNpt6n1o+iCnRsNQbRd428sybTgGOpEtb7duebcB79P4Fhyr/eZlusWetNv7c=@vger.kernel.org
X-Gm-Message-State: AB4q+uE7WaRGJyAgVjbzi9MCvMCo5KrRHEO10sL+kkM0+QrEQpJjJTOM
	o9SqqV9U9ZGDw2uEwx3BWlz2mxeS3UhAXcCFXQv+jLKOOYQ9I0tqbnIszYJ25W9qE5vztpSm6Jv
	k2dj2eJ2zRd7iKghQuO7LQeveJb1XKjU63v+GZY+GzFRm88GkfVgWVZR3wFAyoyikQunR0jqvoA
	PkjGcFMWyZTlOjb6uf0zdF2T8fPrNzR8d14ByPgVu1utCcwu0jN80zEEc8paEI6mRe4NL3OxnN8
	7MITounqtIvymLkqg==
X-Gm-Gg: AZFdTZfuhaCWH/kRyjciuA5EOGAYFormbZKoqMsJLguQLvibEM6LeqGmFWDtU1Cq5Ds
	8HI8DoDTDcbyma4vhCnYVkX9gg4J0GuwyYyzLkFFeUrSvZ1+Ww7+Q9l3gyzBf3u3yeW6g/3+Qw3
	wN5g0z9bsbfhW3SKguKlQ+WqZrs1RkJeoi5KaY2Wvb3EJdbtLGUAP9iP2vcKKuhJafsfFeVHAKV
	+nFU0aOVofYbGegt64dOIBaLPHmt9zwgngsQYlQAa9A7DKZ2ONTuTlIdzDo2JWRtZnRNw5NAqS4
	X49FboEy/NEr98LGQdD9jD4ypMts4ePB75oYvLg5062YJ24S9X1zsjvUE4cTE1URN13cqjLkgPu
	duHW8CnDrmqZ9d0r8dU0dq44OJ5hhB0uouZbRsZm/GWOsf5jJnorBjNoN4VTZMO3uaQao1jdBde
	bredcBeon8cQFafW86v8SZfwmQsbrFw+7ILRxtXc2Czzb/CSxtFg==
X-Received: by 2002:a05:7300:e68c:b0:385:ce95:2e14 with SMTP id 5a478bee46e88-38a9a4c71e8mr7192009eec.30.1797775103888;
        Sun, 20 Dec 2026 05:58:23 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-94.dlp.protect.broadcom.com. [144.49.247.94])
        by smtp-relay.gmail.com with ESMTPS id 5a478bee46e88-38a9a1024ebsm217058eec.6.2026.12.20.05.58.23
        for <stable@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Sun, 20 Dec 2026 05:58:23 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-38aae88a7b5so2278776eec.1
        for <stable@vger.kernel.org>; Sun, 20 Dec 2026 05:58:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797775102; x=1798379902; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Dpb4SirQ219gEf9I2kuxGaK2z/E4HfZ1x4QUhcisj/I=;
        b=Pt8PR4Pggx70afR9lwJWfCjRJUDaeMEm6oJ5qKhqNKuX/EOjr+fIqfA+YGmybcCw8N
         wvTcDoh//naK7MOUFuD50gArxKdvlZ6lMHPlJo13WLUwAztMfc4IXH10eQ4anXkdsXzg
         u10FjXBi3TR7xCNkEUL5MwyXfNDkcCbp+I9oc=
X-Forwarded-Encrypted: i=1; AL+hErHORNv4+Yr+EOx1y2qN+FzH38INll1RIh4Ga8zjeKj0LPxC7/RS/dxmP+AOGHNIIcD2FG15lus=@vger.kernel.org
X-Received: by 2002:a05:7300:8191:b0:389:cbb7:257f with SMTP id 5a478bee46e88-38a9a4c05bcmr6382638eec.26.1797775101810;
        Sun, 20 Dec 2026 05:58:21 -0800 (PST)
X-Received: by 2002:a05:7300:8191:b0:389:cbb7:257f with SMTP id 5a478bee46e88-38a9a4c05bcmr6382610eec.26.1797775101147;
        Sun, 20 Dec 2026 05:58:21 -0800 (PST)
Received: from bld-bun-02.bun.broadcom.net ([192.19.176.227])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3375b8sm15504231eec.11.2026.12.20.05.58.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 05:58:19 -0800 (PST)
From: Arend van Spriel <arend.vanspriel@broadcom.com>
To: Tristan Madani <tristmd@gmail.com>
Cc: linux-wireless@vger.kernel.org,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	stable@vger.kernel.org,
	Tristan Madani <tristan@talencesecurity.com>,
	Arend van Spriel <arend.vanspriel@broadcom.com>
Subject: Re: [PATCH wireless] wifi: brcmfmac: ensure tailroom before zero-padding SDIO writes
Date: Sun, 20 Dec 2026 14:58:14 +0100
Message-ID: <20261220135814.1928924-1-arend.vanspriel@broadcom.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202144422.4187803-1-tristmd@gmail.com>
References: <20261202144422.4187803-1-tristmd@gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

On Wed, 02 Dec 2026 14:44:22 +0000, Tristan Madani wrote:
> Check skb_tailroom() and call pskb_expand_head() to extend the skb
> when necessary.  This is always called from thread context so
> GFP_KERNEL is appropriate.
>
> Fixes: f935e48bd9a60 ("wifi: brcmfmac: zero-pad SDIO write to 4-byte boundary")
> Cc: stable@vger.kernel.org
> Signed-off-by: Tristan Madani <tristan@talencesecurity.com>
> ---
>  .../wireless/broadcom/brcm80211/brcmfmac/bcmsdh.c    | 12 ++++++++++--
>  1 file changed, 10 insertions(+), 2 deletions(-)

The commit identified by the Fixes tag is currently only in wireless-next for
the upcoming merge window, so this fix cannot be applied to wireless yet.
Johannes already mentioned last week that he was off for the holidays so I
don't think it will be considered for wireless-next. Please repost it for
wireless after that commit reaches mainline at the next -rc1. Please also
drop the `Cc: stable` tag, since no released stable kernel contains the
regression. You may carry my acknowledgement into that repost.

Acked-by: Arend van Spriel <arend.vanspriel@broadcom.com>

Regards,
Arend
