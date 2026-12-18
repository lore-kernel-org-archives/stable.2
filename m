Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596652;
	b=tGA47QSKTH5hM4zo519JHyQ+bbefy7P8Q70qkPg66o/GwXa533Xa8wO121Sgn5pl3zNk
	 BxRxerAfh6Zj8cRLxMseM0+0fgk7DqiE9Eloe1+Vdem7uLQEAuQBqm7j0EjBJhCi9cGON
	 Ju3PU83gw81MzyNRlFbbJN05lx0HIdwD+F2ZVuiDAwI5WDZbvX0ocMIqn32XEs2ubLfXL
	 XcoS5cwtxlBNFF8OZ1HeqvSXpY2OrBHcptwYRXwKHerB66cmwp0bUMb8OorTWOEna1dmD
	 AwoxpqfzR0MCotcPAZp8NEAl9SNy0ySCBhbbHNhuuh3qyHBovb9bMF9OHvEJhljOL4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596652;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=NxCo/1+VyYe56TlBqLbj3Fc9OKui3UgIxWrSyryq4bM=;
	b=C8kWeNAIKO0XDqB3984W7cAM9AYDUKbNhSzZYXtleA7lJBS76oLaDBwje0z9ZZkVSGPz
	 kDxyrDwx7s6QMmYzQpARSx/lC5aRSK1VsHprv6w52XoQ+kiYAieudX1XPI4/M1thf0WVR
	 CdQL1wXWNiV5wXljUj3LpyLJtf9dNYHdFNRWQdXEfozoVBvXnZNZ7f5gKKSf918QJJfOf
	 MDZ806Ig+hcc4Qk8oFq4o/TUieO26hf44KfRoSMs+ZoWOXhLRLV5YJwzug7vP7V8i7DkX
	 vcgd2m1cwTIvtRLP0v28jXGd0TB0cFG7uB9MnJ41yu7Vp73NXnS4yi5vXJtoMaVi/hQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PhsXWUpr;
	arc=none smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF1E3606A32F
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 12:24:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF1E3606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PhsXWUpr
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6b894a5ce3dso2412172a12.2
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 04:24:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797596650; x=1798201450; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NxCo/1+VyYe56TlBqLbj3Fc9OKui3UgIxWrSyryq4bM=;
        b=PhsXWUprh1Ekphbigf1gymyWOvhM36An0xVK4v2SYYsh04UiOcvRt2VxFqYrSZMkby
         g77Dl/UbaHkxCXLFDGZ88bWe+XiHG1+NCCAsnOq0/R89mys5XK+37qR2YAl42HmhRiBB
         n/UNJq7OLDx58A8vzyV+dZjIXHmfY1YTg9jvNliPBqD2s9ye3zYPIVAWvfIJH4r2bMVZ
         6+CBIcK/ig5bz5sjPX39YXwdPQ2o1VoSf2yHPoc1DdBxKXdi3/8BCDdDYl7zg+HcNDo+
         01m/Sa8Obef3NHB+ag2zcU+b7FCXuuhFah/eiQzfK8dblg0Cwz1d1qACXMrAUwyToRwc
         KDGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797596650; x=1798201450;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NxCo/1+VyYe56TlBqLbj3Fc9OKui3UgIxWrSyryq4bM=;
        b=hGaeGCn04RY9UX2UFH2qwZPDbQLrdaUtaAcPob937YWi+oJjOTCGiKZh89Ko21hrwn
         mLI85BKGw3nYImrVNnC8sAvMneXkUh8bcMDDfyrtILPCTezyhDwdOFAHtv8RjGfSkEY8
         KP0MW+tASdpeZr/p62+IY9Cg4ifnHVqj9M2m67bn7/cb8ycZCoMoget6s82otDUCV/+d
         m47B8uqZ2UB14GC11zdUO27Cr2RCF8aqHBmntrxhIwkPAS3OD00aJXvV0rTra/4dBACU
         O48JmRzCVfs6aO8AAnqEHC2dD96F8wVIbDm24oyvdIbz0UCcC/qsY2PIYfl2amizufxX
         tZug==
X-Forwarded-Encrypted: i=1; AL+hErE5yYpM0NVlp4llzrbu7w+Z/aIR2q+5an71yADNu3Hd7V2AP+3ozZDJXuXt30XHJy81g2t6Ah8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFo7v2cL5JZhzi5ny2scXRwKwSq8+WvlT0amE6QxLuwiSBZk953
	Dq2qymA0JPLbcpZ4uO0LAdcRrJm0eoSiyVCvlfiVJ6+vVhmrHSkw7LqdJ1AQrg==
X-Gm-Gg: AZFdTZcnYPEzAlAjaZq5ftDEgCz7b4nljikIdVn3xnfdgpeuM32JycXudP8hYp6Kzap
	le0FTf0Fn/FMZ9D9HciJM9rh+Z4Jv4QPlNnwNIbGVHDjlt//gDzx9sURn5XqR7WpoOXE7NNiP1n
	FWw3CqVx28JTGRkc2bh0GeRjqgFkL5ASytbPcngYOSkevA2Y7Uzn1Jn2Vs3JX9JCrqMGSrDtTsz
	d+Lyxle1RH+XZbiw2CvpVaoR/m9YG2o//0LREEZ9hE+xUJx4m76fXZ9cpluPdPC561ltCHnBWfO
	+9ujc4So/pLXnKIdGhyycX1oDChpWfepUkpm5aKnp0j70P74hmvUfPLhunaAR5O9/xL8wGC8NUF
	R3/oiS3KYrE4C6fOffR9NyzsdpYffWok3s18lSoYxuhKTnmqTPbdlcKdlEYS4tiqF2iSiaASF3D
	AC62EpTMfXQSTcrtqN2DWXy84PpRFT+/9wk8JB8dfX3uo42kh+qxVCq0yW6V9PPjA9iULXeFnAk
	U8sgdtnxSN5FxIgW9Khccg7R+FX/CfuGV2/IryCGq92LrFKSQrX9gM7rHqQIvbcs01GDHB/6BCn
	9rKZWAdx7t3xvy7C28SeF9KdSzWJiA56VEsZ4CEm/I2cTpvhOGWPDXSpwFValxS2
X-Received: by 2002:a05:6402:13d0:b0:6c5:93f7:418 with SMTP id 4fb4d7f45d1cf-6cb344db77amr3316330a12.12.1797596649894;
        Fri, 18 Dec 2026 04:24:09 -0800 (PST)
Received: from foxbook (bfe188.neoplus.adsl.tpnet.pl. [83.28.42.188])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eb639015a1sm14404886f8f.25.2026.12.18.04.24.09
        (version=TLS1_2 cipher=AES128-SHA bits=128/128);
        Fri, 18 Dec 2026 04:24:09 -0800 (PST)
Date: Fri, 18 Dec 2026 13:24:16 +0100
From: Michal Pecio <michal.pecio@gmail.com>
To: Mathias Nyman <mathias.nyman@linux.intel.com>, stable@vger.kernel.org
Cc: Andriy Nesterenko <nesterenko.andre@gmail.com>,
 linux-usb@vger.kernel.org, regressions@lists.linux.dev, superm1@kernel.org,
 leungantoine@gmail.com
Subject: Re: [REGRESSION] Sony VAIO SVP13215PXB hangs at xHCI handoff on
 6.18.67
Message-ID: <20261218132416.45c72c1c.michal.pecio@gmail.com>
In-Reply-To: <c073fdd2-478a-4a2d-8186-586d9f05d7df@linux.intel.com>
References: <CAKt-kUCh+y9BeCnUE0S7j8kk9BFifVHUd-7kBRrbyGvhhxu57Q@mail.gmail.com>
	<20261217164910.7e56bb68.michal.pecio@gmail.com>
	<c073fdd2-478a-4a2d-8186-586d9f05d7df@linux.intel.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Fri, 18 Dec 2026 00:46:19 +0200, Mathias Nyman wrote:
> 555040535119 "usb: pci-quirks: always assert xHCI OS ownership" is
> the likely cause
> 
> After that change we write the xHC OS owned bit, and poll for BIOS
> owned bit to clear on many systems that didn't do it previously.
> 
> It may skip the usb_enable_intel_xhci_ports() call if polling
> for the xHCI BIOS owned bit to clear fails with -ENODEV.

ENODEV bailout is a very recent addition, not present in 6.12.121.

This has to be something else - a BIOS or HW bug, or other patch.
The revert is in usb-next now so we will know in a few weeks.

Regards,
Michal
