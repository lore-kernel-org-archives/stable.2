Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798421420;
	b=qhsrsyHmqS59QTT+91sF4neEz7/TjDh4RstxG0M8bAkIxOBTNWB4btLEMzg53rsBTEQE
	 ognrGQcHPIsMqA9+yHEboEeeHw00+I1INlQMq0A7JGKugiGnwyLemmmuR/mC5NVZQeGRG
	 N/KLS91E3CwQWHAkAAx2ngV89jUQo2UypNGIjEzMscfza2cjZzgqasf24wjxRwO2UzIJv
	 uXCLJHCM/MbneUH3s6+aeU2ymqkn/ja8ewTXpH9VCMCDe9tFFUjqVI1ZMdp/ojGmw0fjy
	 DIe7Qb0dM2IAsYmvZiebOB5lMul/ncKb3vj2KF9EoI5EugkFf99r8r08XSRPI0q4qMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798421420;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=D1gEeyRZULQ1PVpeLkRue5sejd9H+la8mxd7P4b/r5k=;
	b=5TVZ0JEMn+8tWapNSgrfFp92a1BgZ4MR29ghDQknjlp/U4pZJFM8LNKeQbuXniaqJ+Pu
	 UE/7RvkzVOvKvrqS+6eL/+qOikf+uYWhpi964pBLZgmIh6qgt1XvVNBZpu4FCmBtzzVum
	 hq6VjC8vIKhW9ZzS9Fs6SDAZoFwtj1+GQTm15jNKpaTaZ5xIOiECPfxQOlZQ7LbrmGQXo
	 RkHD5+FwOEdXgxn7e3V/lq5hwQAMDb0MoRVeTOJnfv9L2zUmZwq1oMBfFKU/WxqhCdOeR
	 9wlTKY53xYVV9ULPaSrl/Jm6ZM6G6PneBHLW556MDkRF14K77IqXBBRi8CbmphbHt5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=jclark.com;
	spf=pass smtp.mailfrom=jclark.com;
	dkim=pass header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=fcGNRYxb;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98663606A32C
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 01:30:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98663606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=jclark.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jclark.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jclark-com.20260707.gappssmtp.com header.i=@jclark-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=fcGNRYxb
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38abd922fc3so7413533eec.0
        for <stable@vger.kernel.org>; Sun, 27 Dec 2026 17:30:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=jclark-com.20260707.gappssmtp.com; s=20260707; t=1798421419; x=1799026219; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=D1gEeyRZULQ1PVpeLkRue5sejd9H+la8mxd7P4b/r5k=;
        b=fcGNRYxbEdE2alnn06AfGb9nlSp8j8Ash3CD+JgfvVMtUD1HvsU5XL52efePTWomFZ
         RETK7boNKPyU5gsBO3Or7LIhESnVpRtcCC1f+uUK0e1kVJ9G5/XZX/oAyYu8qKhtjA+/
         iOWE37TeFOLtaySWqmEO7vBvH08h+mJroxVK+6k/fCzy6NLEh/f6J0wEyd6ZbxHw6Oub
         4z4OdJwduEu4fDDsoVmXI7zvDGOhqSAYouQZAYL4oo8/PRh10plqxck8OVRWxO3k7Eqv
         RMGKwLX0YLCysptK5kYg69NPKG9nKbJ3anCAOz+rxtgnV886Nm7ME8D4GsriQoOx61LU
         fx7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798421419; x=1799026219;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=D1gEeyRZULQ1PVpeLkRue5sejd9H+la8mxd7P4b/r5k=;
        b=neLtSW09wLxpW4HGqZQ/0J4fpSCOvJgmSH40QSNsZMbWFxdcxH1/brsNfBBA4pYfva
         k/UMnkt4G35RGBKTaaIPptVeCqTgCP2wkKzZL+69FV8X2EH7m2fjvdpmB/zDkIMGEcn7
         DBuxKYu9n7GwBR1HivXq4LMamep9vgI9Y2Dg5+PQpBzY2Bt/OxZ2G2NaxxDl/3yjdWGE
         aGOpESeJVPh9MCyzO7VU1z0WTCuY5FHAh8zBvEB1BYux1/lmdeKyXBtNpWvHbAr6r9BB
         oeR1zvvajd9zACDwSp4oSyQL1MdA7id2QyWZx1Rca1fwOhsjDOQIS8fTHctrSkKFeUTX
         /RGg==
X-Forwarded-Encrypted: i=1; AL+hErF4y4lM+tfRF/q7o8Do91hs5CsM1kTBdOt6bnKCgOuWwtzncCFkiTwFAT5Aur2imERkBZouwAI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHnDy/eXDA/Q3EM/rlaJtmN1oOxWY3ElKcLitF0kt3mwpg9kBRb
	MBrrFarx3TgFMXnFWD3nDEesMnkDDXQYRrDaTbMVrYaYlVL0pHPVcNEgkzpwpf2twg==
X-Gm-Gg: AZFdTZcK9C334us/kSb5gVD7iepQ3Zdf1Pt4l2l7YAYa2e+zRMD5siFtVVzCPsfZDmV
	seA6SMx6cwVv1TcY5TGkqx0jY/srVFl95+WkEmyQT/oCVz5nTKMRkJJKSYp7TVMT6wTeV1Os7jC
	0U+/XcQKTzWspOGrmeyQEmihkuCEprcQo5Dc9rRl2NG5Za1hPuRXRYsspvmir5aQETQ8RDxU5zP
	WRt8vhfaV/JsDPVNqmKQtrF64awzsG1aj211H7jcssv8KmGHZUSJFlFiv6zNivG1F4+ZaK/mMiG
	YYNqWqh6VejeQ9I0NXwVSXA0Fizumplo5S7b3nl4C2uHU92H5QJi/24DDrIoVwT6upo2v2XpgyK
	o6IJkj6oQJEQ/kxfU28dNBAkGLiXvKrKBmvzC1f/C1RmycX1Pxo+cvkPqbjV0xN5qBCQY6W8fxB
	ygh9wN2ylZljC2+c11EXBMafqjcJvKYo/GxF4dUrSpR3IvbB6HL95+AB9iaW6zB0oWV21X7eVEr
	oTnxhY/1CHnJI2EpExN6aaRtpmnNVnF5stB3RJnxxA7RWQi+NfMO80EBi/7trb0pWvecG7lRadG
	WCWgK3DKp0l4NiAJ2qLv1mktcfrlIsw/5co/dJe3ae5pOeUcIl23EAA8P4uHbSk7dMO4q5spD8j
	LwJ+e2lwBSoas3+LM1jUOApTo/oOkVcIudiYo4t0=
X-Received: by 2002:a05:7300:181f:b0:386:3e56:d039 with SMTP id 5a478bee46e88-38b2783ccdfmr28533503eec.9.1798421418444;
        Sun, 27 Dec 2026 17:30:18 -0800 (PST)
Received: from cantal.lan ([58.136.73.247])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d217346eesm37442845eec.2.2026.12.27.17.30.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 17:30:18 -0800 (PST)
From: James Clark <jjc@jclark.com>
To: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <ukleinek@debian.org>
Cc: Florian Fainelli <florian.fainelli@broadcom.com>,
	Ray Jui <ray.jui@broadcom.com>,
	Scott Branden <scott.branden@broadcom.com>,
	Gregor Herburger <gregor.herburger@linutronix.de>,
	Stefan Wahren <wahrenst@gmx.net>,
	Eric Anholt <eric@anholt.net>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Artem Martus <artemmartus2012@gmail.com>,
	Karl Mehltretter <kmehltretter@gmail.com>,
	devicetree@vger.kernel.org,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Arnd Bergmann <arnd@arndb.de>,
	stable@vger.kernel.org
Subject: Re: [PATCH] arm64: dts: broadcom: bcm2712-d-rpi-5-b: Add fallback compatible for brcm,bcm2712
Date: Mon, 28 Dec 2026 08:30:11 +0700
Message-ID: <20261228013011.720509-1-jjc@jclark.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261227142537.2488276-2-ukleinek@debian.org>
References: <20261227142537.2488276-2-ukleinek@debian.org>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Sun, Dec 27, 2026 at 03:25:37PM +0100, Uwe Kleine-König wrote:
> Instead of reverting the commit
> that switched from brcm,bcm2712 to brcm,bcm2712-d0 add the former as
> fallback.

v7.4 with this patch boots on my Raspberry Pi 5 Rev 1.1 (D0 stepping),
with the 2025-08-27 bootloader and without os_check=0 in config.txt.

Tested-by: James Clark <jjc@jclark.com>

James
