Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.128.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796789508;
	b=tYDBkziAwaWPP5JOU+P+VbyKyxUN3ESnvHMRHFj0B9ijWxnnxqPVmtVjsIdTgQaMPNXk
	 trF8HgjVX2yITFyXG4RsXnhTVuzqSawo/+4pNIHVRYkLEHdJuMkVtou7Zd13hd+dPaZrv
	 u69ZwpZOFZG/qcJWBhxp3JpzdqmE7coFSpYqt3IFABiL0cLktBALCu5HFokgeQLGyfkfJ
	 8jGZLJsT3Nc3hJxfwSth4DJqUpcPc62BZDABYZzPZyGgzUcw8rENYJaq9HqCxqehTf00G
	 uFBGvv4VsOrsjRtqdJkaxHWe1CgRPojFvgIEOMMRPaAgE5GverxRYT+la6wmBSpDyLg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796789508;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Ls6HfwYPZsoyQ1b8dfvQRlWdmnenfZWksyqqe/kIWUs=;
	b=qc0BnhvAdH84AZbkDngz6fXdV9aUmvRUtN3Vofgdk/ylgKEipRxed/sE7IUiPqaxf/ay
	 8MO4zUm6iaXWN6iJ1ZVy05wjFhKRMx/PbDaGZvfxyqRu9dyrs7atQywHHnzPEaWNbzEaJ
	 kgytwjbYLw/N9khx42Dp5j+PkWukNT/qgG7zm3UOGyB0WCtvR184JjWBOoM+YA+ApUYS7
	 loT3+otQrlUhRMkmVQbSMr+zlNEi2Id2oA2vz79lK3kjncFwP5FfE6n1gJ29Ln/xE8RoI
	 I2VRaKUNPNOrCeoEDbSnVLTFoRn7Y0T9+NY/+Dz5064ozpeuA1eDiGN02iFCUTEppeg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=mKjY0GDi;
	arc=fail smtp.remote-ip=209.85.128.176
Received: from mail-yw1-f176.google.com (mail-yw1-f176.google.com [209.85.128.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8604606A32D
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 04:11:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8604606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=mKjY0GDi
Received: by mail-yw1-f176.google.com with SMTP id 00721157ae682-8b5c0d8a835so6060667b3.2
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 20:11:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796789507; cv=none;
        d=google.com; s=arc-20260327;
        b=OflVA7i6dPzd3M7GMGsPes3UAJBbElT3THlRTbHTq7M9LmiR86qKVtC+1+ReRO2t7Z
         bdaSCqGX9RTrLRLN7boqxUnMZGrT+aLOVicsW62yN1O2HWniAEkRtYB+E8X6yFdTLHko
         nGrmrhvCs+MgXOm1dYn9XuBX/eCOwD4tysFNrGgL2EpVANP6n5OFtc73etYdP+brR7WY
         ixVJRL7rU8YW1iyjXgAo7JjSfcIhhGKkv4NgQTeKEr0l8JXPELYVQKpcVTX1MxX6fWqF
         /zCFbI1XN0NPYcLp0uvrQ29RHZiRgSU2Z5p99iFRpIXP+wIdwlJWPS1PbJPgqYgido1n
         2LPQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Ls6HfwYPZsoyQ1b8dfvQRlWdmnenfZWksyqqe/kIWUs=;
        fh=CyBylzaK9K8QMKX0EJh7OheT8TPo1ocssoxh9qNtASs=;
        b=aOGSiFIyYv52h7socxP6D1Ym23nDrWGtRUOg1WMMdjdojZloIT/IwdIm0lKlisD4BR
         SjyL46xo9RN9BvkoaTYzD4kOvK3z6KZJSKHca82y3fzYhOg9NUMGVXfDmCTU9u4xureh
         B5FEc9NMPsNEDVWHMfZqzsZQxCdSrWF0ypvwI7lbCizJVKxOEGJ6O+hG0ZPMQnQUneUN
         WheAvZbSYVVFuku1lwCGSgpO3vQFL68+a6PPwwkoWdP4Mg+sw7aqke8QUolIGLAENGRm
         JkVy1/av27rel7WyeObHQ1UiTqLi89dyZp8Bv+HTIZ6xTVncK6ltz7zSJZbnGcmRAEBM
         cLAw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796789507; x=1797394307; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Ls6HfwYPZsoyQ1b8dfvQRlWdmnenfZWksyqqe/kIWUs=;
        b=mKjY0GDif4W2LfWPMWaZp+mgMAYm1/O2kinVg/LhjtIMVYhQR3iNNQW1v2EEByQc1J
         d6aPca7QcNOpGiv7blknw0x1T2lYngGJWQM1bYezSptaZ3BovTgvQe1XtuTvqd2xgWlC
         Kf/LIYSzpoqEKzD7jBMtZ3XvU1meL6tH09leg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796789507; x=1797394307;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ls6HfwYPZsoyQ1b8dfvQRlWdmnenfZWksyqqe/kIWUs=;
        b=g2NtAG84ax+7GNCU0Gpq67bBsGrHjYYJs86rtFexp9rw4RyHtDNVUrsQGgFtfnKMQC
         NnD09/Z0iJrxsTHGRGuuEoJtNUhk+IzXct+3tJLpEJu9OpgUqK94WzOTgW46RQVmwIGT
         Xl1OKpe6HkVcHMVExkuucKA3L0+75kIme33gV+YTTFaCbr97RgJBBQpyw2VrmJQ8RVu2
         xD1P4NlsNPGdWNnfw3GLhOatTtIPNJV9xlAzvacZ10fDViD11Wa5DLyX1a7MlGuS+Mwc
         /jlr7HwaOUNrUx9RfatVlWoSENLpRIXPiBhxTKwHTHDVYB2+xxK7UzlcPvpZNxYetWFb
         wE/w==
X-Forwarded-Encrypted: i=1; AL+hErG133B0mytEIGJRs+qp8s29kUSqASbImzKrPk06Bsk0hfru/gVZRQ4BiSb/3cQzvvbt8xsm06U=@vger.kernel.org
X-Gm-Message-State: AB4q+uFiP6RNDGrtsOPJCFiEzk0fLWWOwhm+x/cCvlGjtmg2L16r0jLm
	etnkIjkM9XAggSh53EXYG/tIZnclP3gzNRJB/YOgaZaQEdRjNnWPjcmS/qNbfiy+JbmPD5aV04m
	FgQVuBEzwM70GLkPMd7bqod4fjExXYrwAH26WvkYT
X-Gm-Gg: AZFdTZch7Jq3IyS5GpmrK00h6WsyvmIwG88r7VUzbg5gCCz3CVC2mdgEFRkriaKXZya
	eptGyycRtbanb7cI2w7WDiG2Dge0gsahSgVfRG87ofkfkQC8cJCuBd8em97pTbehKNjonGlcle9
	BPs6lvwMJlPso4QtNi9mu1DYZh0O2ttEgqwEzJtzL3pLUkFakIuc6U7RITInet43QGGoHxyGTSd
	lbtUbtLiXJj9vyTdNPuzBrGn8oG+5vqED+SOlgjNYtpggaqo8Hd9MwVQWOwjr0jZoaZi4HofUze
	eK7CMdCSHGLccXKCvAbBGM3HPd6kgX91iymNPOAlSt8QpRA05mz8wt3ZqGjRZBAV79T+6puhupr
	YUqR9vKr1TteQH8/Xt7JHYkNLSq3+D/1lED/2
X-Received: by 2002:a05:690c:6602:b0:8b4:ccfc:e397 with SMTP id
 00721157ae682-8b7359e56b3mr6976967b3.11.1796789506786; Tue, 08 Dec 2026
 20:11:46 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201-gl9763e-lpm-ordering-v2-1-85e6bfac7f62@chromium.org>
 <TYZPR01MB42608E41EAF3CEFF8C611B7FD74B2@TYZPR01MB4260.apcprd01.prod.exchangelabs.com>
 <CAMdUbCNRWm6RTmAF3Hj319ri1Sg_pnoHku_BTzEZwiz9SBr6qA@mail.gmail.com>
 <TYZPR01MB426037CC656711F45A2818EED7572@TYZPR01MB4260.apcprd01.prod.exchangelabs.com>
 <CAMdUbCPA4uk-ZyRGaKJZwLvpBtpJEdjkYZD0qwUF7EPTci8D=Q@mail.gmail.com> <TYZPR01MB4260BE328B5DBEB196641F90D7562@TYZPR01MB4260.apcprd01.prod.exchangelabs.com>
In-Reply-To: <TYZPR01MB4260BE328B5DBEB196641F90D7562@TYZPR01MB4260.apcprd01.prod.exchangelabs.com>
From: Athira Palliprath <palliprath@chromium.org>
Date: Wed, 9 Dec 2026 09:41:34 +0530
X-Gm-Features: Aa3M54q28DSzRXDjIAK-edsjYs7-BjkGHnmEVXinR9pwpILASsRCpmUtlqlPeDg
Message-ID: <CAMdUbCMzPm3WeEj5XVtK3q2fFdB3EU3=RC50423szfjWexieBw@mail.gmail.com>
Subject: Re: [PATCH v2] mmc: sdhci-pci-gli: GL9763E: Fix LPM ordering and
 restore hw settings on resume
To: =?UTF-8?B?QmVuQ2h1YW5nW+iOiuaZuumHj10=?= <Ben.Chuang@genesyslogic.com.tw>
Cc: Adrian Hunter <adrian.hunter@intel.com>, 
	=?UTF-8?B?U2VhbkhZQ2hlblvpmbPlrqPku7Bd?= <SeanHY.Chen@genesyslogic.com.tw>, 
	"linux-mmc@vger.kernel.org" <linux-mmc@vger.kernel.org>, Sven van Ashbrook <svenva@chromium.org>, 
	Tomasz Figa <tfiga@chromium.org>, 
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, 
	"stable@vger.kernel.org" <stable@vger.kernel.org>, Seth Coulter <seth.coulter5@gmail.com>, 
	"ulfh@kernel.org" <ulfh@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Ben,

Thanks for confirming the 0x888 behavior and for being okay with handling
it in a separate follow-up patch!

On Tue, Dec 8, 2026 at 3:28 PM BenChuang[=E8=8E=8A=E6=99=BA=E9=87=8F]
<Ben.Chuang@genesyslogic.com.tw> wrote:
> I haven't noticed any obvious issues with the v2 changes.
> Could you also confirm whether the PCIe configuration
> space has been verified to be properly restored after
> D3cold resume?

On both system resume (pci_pm_resume_noirq()) and runtime resume
(pci_pm_runtime_resume()), the PCI core runs pci_pm_default_resume_early()
-> pci_restore_state() to restore standard PCI/PCIe config space (BARs,
PCI_COMMAND, PCIe capability, MSI, etc.) before gl9763e_resume() or
gl9763e_runtime_resume() is invoked. Our patch then restores the GL9763E
vendor config registers (AXI_REQ, HS400_SLOW, L1DLY, HS400_RXDLY) and the
AER replay-timer-timeout mask via gl9763e_hw_setting() right after
disabling LPM negotiation.

On hardware (brya/taniks Chromebook with d3cold_allowed=3D1), I verified
across 10x s2idle + 32 MB direct I/O cycles that PCIe config space,
0x8a0, 0x8e0, and the AER replay-timer-timeout mask remain intact with
zero I/O errors. To be completely transparent, our brya/taniks test unit
typically stays in D3hot during s2idle rather than cutting Vcc in the lab,
so while standard s2idle and runtime D3hot were tested directly on
hardware, the full Vcc-off D3cold restore path is verified by inspecting
the PCI core + driver resume sequence above.

Best regards,
Athira
