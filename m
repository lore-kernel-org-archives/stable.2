Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797623657;
	b=FpumqQgx54zZ8Sr4itsnziaxjVjo+sZ6XbI4DNWv8Hvg/PCAuUJq1BPgtMW3ccFyjs//
	 LsC2zusKZYHIRlRrR/3X/MA3XQcEcvIV4oK9DDc0fvgvUiRI3fPNB3tsl62UcSAHZz8A2
	 0ExXPOU1yhV3DVRrcXMQvs/nxVLIefJQDALorhHDorbhSF52YesZuhNuj2VA9yio4Boqn
	 WWw++KatcpGDHbuIWD7o+VCBGTnCmKr5j8PMku0tUkE2Zu3U5PBZI7Av4K2j3FZ8/JgKO
	 Br5ddNtTex1oQ94EfySF/MFeDFLLXsRM1v1BGBOYRQVBU2eV+Afh55Tbq0nieOhiQSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797623657;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=w+FrYx46JGNvq4Q9tKChCQVf3cH21fWF1VkLrVW4gVc=;
	b=3czYA+3Gb7pat5/nBQ+G74x+lc06Ko0FaPOihpVcli4uQcCcC2WhmYW36sV5Do0d+prv
	 EgvJduHjmxWwreU66ZXLDcoo2hA2q7lX1fCDVwwMFR+01tFaFUCg4dmKyv+02fXlDsihX
	 y4lOlH0Vec24I2t1GlhETntEnnLbrgLYHn+D1aHrB/md3HvYJqAXp0pt6NYh0xosBaQHw
	 PS4fZB4xjQ3ExDGDXzwFtsxJIbKTvrNyGR5CBQmULPVJA5+itL0W2aPXIWFsr7aSsUpt/
	 lEVTYoWwvkurU9grrQUUlDxkeUtDjkeo6QbBivdanZqPL+qqFmRsoT2rmRX6MfS9naQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b="BU/pqQak";
	arc=none smtp.remote-ip=209.85.215.227
Received: from mail-pg1-f227.google.com (mail-pg1-f227.google.com [209.85.215.227])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E85D606A32D
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 19:54:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E85D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=BU/pqQak
Received: by mail-pg1-f227.google.com with SMTP id 41be03b00d2f7-ce1bf5f41deso988690a12.3
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 11:54:17 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797623657; x=1798228457;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=w+FrYx46JGNvq4Q9tKChCQVf3cH21fWF1VkLrVW4gVc=;
        b=iWOiOoa3YyB2buvEpTQ/Hy4bhW/V1AhYBGn2lThQVdb7Ki3/7WpTKb7qDmM18IxBc5
         ajKiJQz8UWVY9PYob879CHcnAvT7JHegy195jQvGacuCjwgFD9mJoTpqQpA5PxJRmtqm
         ubDxl+j4v9RrY1sonyimeJgjE98Z0xJOIIf4YmBGbx0UjGDXJf1icqkmUdxqYHCYjyWx
         /MbkvofhomUnAMNdTCh4Iq+YEmnNUxfUQ/PqRSIkqVC+pUqOxRK3al+b0NKIff8+n3ef
         hFm/BT1BSmlJDRuIz74N5FXSMphsN8b4O7IlqW+HJi2/7SKrvGU7MKNDs3eEMQIHhjAq
         dy2Q==
X-Forwarded-Encrypted: i=1; AL+hErF378fbuaxsVmmEtQCorKhTTJnbmxl/QUIsQZ6t8W55fmlAYnLqdxQNuGPARfE4u9HqHSvsYlc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHkHmMLPNK+VbbdgUnOB5P01PZS9u6NXpUNGgmHHrkTmLncgHsU
	bdLwl9/3fuY6lSBSWrDWngY/aZ7XBKa2dM69xA7pa/d5ilVkQBo0+fCGTJ8bmoZscwrEPHzEqQU
	TILWOPF2vgBoNr92d+Sl1qHOMFd099hZgMXaoIs88+8qC8VEq84ePX+iCvjypTZqgojUTVWPSBj
	GKRWmuJ5b66WwfwS96FSk8ko6B2/GoASUS9w/6sJw+D3D2jpP7azPzoGDRJUNZWXkU/BuRl5P65
	P01DZpu2OVfHk+5yw==
X-Gm-Gg: AZFdTZfHnHv3U+EU1QpI5P0xVrkDdGTrfppMyMyy8xPdzIReVfRe2yANRweXhmCN7qU
	vRMQMQEnRyZ7l++oB+19G42pI2Lv9lqVKNkQ8J9GSlA3tDxFzKOVQMot0Kh7PKfBoo82XcXpzWi
	s4Squk7vrqGUo1Ej3kTLyWuok6k4JB8ie6uj/F24fHkER+8Bbl9aa37HboJjtduRW6kgSLDoKRV
	SeaGqxPFdAFRcf88ZoAOzwDrPlrGNM9MCwg7CDTApnLRFNOVEoRg7QliGVkSv0yEylsVK4IK0G2
	hlPIW3O7xz2ycZ9Or8uZrOcbtEHtTYITe+UwSOvfOjZDXaBsCnciYV8Gd/lQPZpjx3s0rI0xa76
	lonzyPuP5fASXY5mOi+QedluulfpF4yneCJlGTJsTiWjPQ9ULxYWv9np4s365i9nwz/pMnBJ2Ab
	kWTPwxryWDwBe5XK7nxXFgOPk3VHH/tg7RA3+kRvOqJyAsSB/9UWv2
X-Received: by 2002:a17:90b:53cb:b0:3b0:aaed:48d0 with SMTP id 98e67ed59e1d1-3b96ffd06a2mr5865021a91.37.1797623656686;
        Fri, 18 Dec 2026 11:54:16 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-122.dlp.protect.broadcom.com. [144.49.247.122])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b9a6a1ebf6sm296459a91.3.2026.12.18.11.54.15
        for <stable@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Fri, 18 Dec 2026 11:54:16 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-389fc8cd3c2so2747663eec.1
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 11:54:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797623654; x=1798228454; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=w+FrYx46JGNvq4Q9tKChCQVf3cH21fWF1VkLrVW4gVc=;
        b=BU/pqQakt1Md7GVTu2MKXObLIp3mrxFzFOSiWVDtHQAtBVzBACDW8Nw9QyJR/97Tzy
         GhFpsAioKuE0qR57B2jMx8H52lx9SiimwPe+AAwHJkGNT6Bfvbec9T3zGfZgXXd/ImXi
         bSkr+l8xy6iif6TOjPM/1KjCHIhNVjKkVvZBI=
X-Forwarded-Encrypted: i=1; AL+hErHZPUzOJ7HeMGKsnZFITNyqd2wz+qX1n9VEPNTZ9fZvA1pfqLPgKMIHkTLAd/vxyWjVeRxrAVg=@vger.kernel.org
X-Received: by 2002:a05:7300:df02:b0:38a:500b:e0a7 with SMTP id 5a478bee46e88-38a72585177mr9207600eec.9.1797623653884;
        Fri, 18 Dec 2026 11:54:13 -0800 (PST)
X-Received: by 2002:a05:7300:df02:b0:38a:500b:e0a7 with SMTP id 5a478bee46e88-38a72585177mr9207571eec.9.1797623653270;
        Fri, 18 Dec 2026 11:54:13 -0800 (PST)
Received: from bld-bun-02.bun.broadcom.net ([192.19.176.227])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419f9dcesm30849909eec.12.2026.12.18.11.54.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 11:54:12 -0800 (PST)
From: Arend van Spriel <arend.vanspriel@broadcom.com>
To: Tanuj Sharma <ertanuj96@gmail.com>
Cc: kvalo@kernel.org,
	linux-wireless@vger.kernel.org,
	brcm80211@lists.linux.dev,
	stable@vger.kernel.org,
	Arend van Spriel <arend.vanspriel@broadcom.com>
Subject: Re: [PATCH] wifi: brcmfmac: validate ie_offset and ie_length in BSS info
Date: Fri, 18 Dec 2026 20:54:07 +0100
Message-ID: <20261218195407.1967645-1-arend.vanspriel@broadcom.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130212432.85591-1-ertanuj96@gmail.com>
References: <20261130212432.85591-1-ertanuj96@gmail.com>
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

On Tue, 01 Dec 2026 02:54:32 +0530, Tanuj Sharma wrote:
> Add validation ensuring ie_offset and ie_length fall within the
> BSS info buffer before using them.
>
> Fixes: e756af5b30b0 ("brcmfmac: add e-scan support.")
> Cc: stable@vger.kernel.org
> Signed-off-by: Tanuj Sharma <ertanuj96@gmail.com>
> ---
>  .../wireless/broadcom/brcm80211/brcmfmac/cfg80211.c  | 12 ++++++++++++
>  1 file changed, 12 insertions(+)

This is a long-standing hardening issue rather than a current-cycle
regression or confirmed high-impact security issue, so it should go through
wireless-next.

Acked-by: Arend van Spriel <arend.vanspriel@broadcom.com>

Regards,
Arend
