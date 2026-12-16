Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797420391;
	b=f+v2VLEpoUcizwZCvUGzVsWdPqYqqZG9ZCIY6PvrgDcAt+TR8ApQ2LmxEjhjPNE+g/Pw
	 N3kPfDgRecqKTrm0Gifh1nT6H6Tjixnvu2VUJ67hTxZw2Bsq9Cuf4C9aWzurdPUB2Md/+
	 0yQo8EtMgm3JzKwlppMoy44BQHmI2LK79zx9oKrqHnHRgiU+iJbzm1dWiBXLk1dhHIOwT
	 EYq4IYl/0vmdBRdwbUirgVrqjvHlADfJ//GgDesnVvlgJBx4WGZTRwUOfAG2jtHJZ4Izk
	 oafPSjRxEMlsE7vG7UO7CmB+lpsKSx8ZxXCtKQdMR7ZPaGNnS1/INySJE5sbM4Pk4jA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797420391;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=V3oXFEwIdSDPzDr+JeIIG8IdkEzNs2fR2JkcGMEDL84=;
	b=fYvnluUJp7HMCQiXHRkAsZph8b2nX5XNDSvin99DRLIuLHiqg7f6ePkf3l/oYUl/f0Cg
	 KGY20YQqoNwiOOE7ETCainE23GQVVx7goRh3lxH5O69hHkud2wuzZUbdMCYfCHOMUQMI8
	 bWnLtafvlPz2k33IT+HjRF7bDsLNBxe2BBu2F9VhF5kgk4xPNG6ndZHkTGSiS+FmQdrd7
	 YmZ4VZk2+k8cj5YBEF/MX/+J36AO1Dw9rLhOJ5gxU6Tgnsc3L2jTsNlEO+59jIRgBlRne
	 6t//sIRTfP4deH5DyDixoexrES9oNKrkcuUOzW2j1YGe3tzVZ6a/aT6ig0eKqz4M7bA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=gjmuoAs+;
	arc=none smtp.remote-ip=209.85.217.98
Received: from mail-vs1-f98.google.com (mail-vs1-f98.google.com [209.85.217.98])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CFA1606A327
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 11:26:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5CFA1606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=gjmuoAs+
Received: by mail-vs1-f98.google.com with SMTP id ada2fe7eead31-7db06eacdd2so628045137.2
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 03:26:31 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797420390; x=1798025190;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=V3oXFEwIdSDPzDr+JeIIG8IdkEzNs2fR2JkcGMEDL84=;
        b=EXYlW6kMyvtk2NjnpvVHN4Y+jPh18Oqk5PVONO+UkSMP9nX9YATUw4kYKx90MojO30
         ew0/qhvsBLsIYYJjUMxImWTHKZBig1TUDsNXcqlYK2S5TGtbLPh7JPA6InZ30YgLXcFO
         W7oa6KMvV0LVZclMYaaJCYaAWO7Ix8K3Q44PKTCMvwLfwCBPuBbJgfSEXx6AbkbOJlcb
         pCvZLJPoEDNFriqmZ3Kd0zweR9rMJYhP7x+3i+xgAlnRt55s6xhpLP9oCjzZ5hyDxdpc
         NDw5dz0K7AOcOui+0ZAg4izQoCJ+X9cF0/DhkkB6cMMFRcchcqHQ/55Dajwo1zINpJtU
         Knrw==
X-Forwarded-Encrypted: i=1; AL+hErGGsjORBRIItmsCnfjOHCEXqRIy9L32XDLnoahdyjXfoQVl2emSjbydqNsoAeWuP7BjPYUO6E0=@vger.kernel.org
X-Gm-Message-State: AB4q+uF3Xc0QGvyt+unOhvG5/mFp2scPJvHO1EPoT4w8wVQV8pJ5wKdY
	PcwCV8M0LvQDVgF0hCvSrDVv2TtDYK4ZUlGL8iv9ejFcnRGJX4ciryfYYBVP5QixvtIK0zgnQ1z
	eyQHo9/i34GR+yYZpQehQ8S+jAodrKbyaXTNkr0KltYa5iT+iu5TG0gAz8DZeqCGIDllCCNzIt3
	+IqGqWAgBWDEyIErKlT48vLgDmZunudyxBRrk5X3e7rj0XGGswz9SuvMoXsRH0u3ERAhmUpnUiW
	ekDwau+NNeGdsKjaA==
X-Gm-Gg: AZFdTZeOA2UAtfJw5k2m/kp6FDrqyYRWDB6S+Qh7UKoirBi0U4h9e3RBD3mexRSVXmq
	ocQxVEKc0io4B8tqbhwl1ZcQ3NmNKpZ8R8cRMq/U1w2GQi4OPNY0OBwRX14GQ5dOihtYZtRFzJf
	6c7NsLmTCTnDzYOobuDXUfLOphMcpgEwKu7VsJWDbj3WOnaZefr31s394nswulFUU3PtKjVK6IB
	OUDxMJZHXA6LI/fhWmb0wqdVd37jgRL48iQ2MEhkNnpRX0x3RV3VVLykhf91JosLl14TYWqu4si
	jVZ3WZYEFog/+fXdcEVRKznWkBRaEnCA09Gg9zVkQfu6AYjtG7rFligidZzSTZSWOGNWAiCyn4D
	hxVmu70NQTWa/368knV0vEc0CXe6eG5PdOm7LFD3N25nafCZ5Br9nTXZeP3CjtEyBk0o+rKbzKA
	==
X-Received: by 2002:a05:6102:5123:b0:7d6:864a:5523 with SMTP id ada2fe7eead31-7dbd046341fmr921678137.27.1797420390146;
        Wed, 16 Dec 2026 03:26:30 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com ([144.49.247.127])
        by smtp-relay.gmail.com with ESMTPS id a1e0cc1a2514c-9a16fea7d68sm279391241.0.2026.12.16.03.26.28
        for <stable@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Wed, 16 Dec 2026 03:26:30 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-382af5cfc58so4425492eec.0
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 03:26:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797420388; x=1798025188; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=V3oXFEwIdSDPzDr+JeIIG8IdkEzNs2fR2JkcGMEDL84=;
        b=gjmuoAs+OAgfh7J40h9ezvbuPUB08hI3JDjrz67hsrDjfKgt9yUxi136BFRjGb8sJe
         f36KvhXiqb11dR9OFWwBYVoaN9m3V4H3XQYYthnPYh6OVWQ8JX/JRTTOZCN7EzKtLFP3
         O++sI+YlYJOF/0EafK5ye//MTCbsRPZPDC/vs=
X-Forwarded-Encrypted: i=1; AL+hErGJDynVeYwoy520RNzJnoeziMBtfp75s8z6E+ZbscgpVmeLFATH/T++jflLlfChmHoweim/T+Y=@vger.kernel.org
X-Received: by 2002:a05:7300:3249:b0:385:774:fb23 with SMTP id 5a478bee46e88-38a545dce11mr3389846eec.6.1797420387889;
        Wed, 16 Dec 2026 03:26:27 -0800 (PST)
X-Received: by 2002:a05:7300:3249:b0:385:774:fb23 with SMTP id 5a478bee46e88-38a545dce11mr3389561eec.6.1797420383276;
        Wed, 16 Dec 2026 03:26:23 -0800 (PST)
Received: from bld-bun-02.bun.broadcom.net ([192.19.176.227])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a682d0sm12435628eec.27.2026.12.16.03.26.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 03:26:22 -0800 (PST)
From: Arend van Spriel <arend.vanspriel@broadcom.com>
To: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
Cc: Hector Martin <marcan@marcan.st>,
	Alvin Sipraga <alvin.sipraga@analog.com>,
	Russell King <rmk+kernel@armlinux.org.uk>,
	Kalle Valo <kvalo@kernel.org>,
	Linus Walleij <linusw@kernel.org>,
	linux-wireless@vger.kernel.org,
	brcm80211@lists.linux.dev,
	brcm80211-dev-list.pdl@broadcom.com,
	stable@vger.kernel.org,
	Arend van Spriel <arend.vanspriel@broadcom.com>
Subject: Re: [PATCH wireless-next] wifi: brcmfmac: pcie: Do not leak Apple board type strings
Date: Wed, 16 Dec 2026 12:26:17 +0100
Message-ID: <20261216112618.2011275-1-arend.vanspriel@broadcom.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201-s2p-d63-v1-1-9d6aa775e58d@mbzuai.ac.ae>
References: <20261201-s2p-d63-v1-1-9d6aa775e58d@mbzuai.ac.ae>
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

On Tue, 01 Dec 2026 02:56:23 +0400, Arina Kharlamova wrote:
> The strings only depend on the board settings, which come from DT,
> ACPI or DMI, and on the OTP data, so build them once with kasprintf(),
> keep them in brcmf_pciedev_info, and free them together with it.
>
> Fixes: 6bad3eeab6d3 ("wifi: brcmfmac: pcie: Perform firmware selection for Apple platforms")
> Cc: stable@vger.kernel.org
> Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
> Reviewed-by: Linus Walleij <linusw@kernel.org>
> ---
>  .../wireless/broadcom/brcm80211/brcmfmac/pcie.c    | 92 ++++++++++++++--------
>  1 file changed, 60 insertions(+), 32 deletions(-)

Acked-by: Arend van Spriel <arend.vanspriel@broadcom.com>

Regards,
Arend
