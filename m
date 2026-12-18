Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797614059;
	b=KZrZ+fEiarZQ0qv+CYxZpm/9x0AzukiEVxiCH/G1GeWhEfL32g2lPnFyg87kbH9104fY
	 uJvb5acotHLKnEKCWJqmFRt7yJS+k2sSyWehy4++BJkePFw9S7hv9+kdGD5MdonUhcA3m
	 WFEfAGjA7LMca0KU00NQz368kzHAmv3YrNLjFtU1rfHNR9TaGgnvvwT3LzJDwivC4OMiR
	 wxCpILEO8ndIepWe6shyV+AZe1ooC8uycYh2u5o78u8sq/cRHV34TFy7UiUDOT2pLXiiw
	 +oFqge7kKoBEzRmcT8eow0o+9th7AAfce9pFbaatcC/n4H2Lf/ULmknt3DRadw7boSg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797614059;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=7+vrFgb/5BwUV2ise/wtUL9mpNsS11nkZEPiyygJ5R8=;
	b=UyrD4ebLuVJLU6czx7GMq63RmbrZWtm+Uj160TX8N8ZFdPl42FH2a7xrkBt7xn9ob+ek
	 4tXPiLKsyjBRPyFLyq7iIUyvJmkNFriRZ+3QVUpiZizDl7ELZinQ0G4n3v5CVrLz/RIXj
	 afv2O3vUixxXuPQrAnfr4EJ7nVYhEgB+RdfJXoGJPyH22gMWsM6ySGIIEN9uG89mgD8dd
	 8nd+htWqjxS6cDTZVhAss2ksrZGbEnRa9DkDH0YkvmVjTEE3SNiH5GJe09fga4qnfzHbZ
	 XUdAOzwZmY4QTdXaKlOq50xU9TEcLQT50KaMmSq37BhIHZAV8pKAjxsWTq61cfrvKCg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EBMDPV5w;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.181
Received: from mail-lj1-f181.google.com (mail-lj1-f181.google.com [209.85.208.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 291EE606A33C
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 17:14:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 291EE606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EBMDPV5w
Received: by mail-lj1-f181.google.com with SMTP id 38308e7fff4ca-3b0310a1be0so22400551fa.0
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 09:14:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797614057; cv=none;
        d=google.com; s=arc-20260327;
        b=Mn5O3wuLp+JsqS8LJ1xYxRcjPU3BclsfLw0G07Y4vh8BwGplFQwky+2MmcBIoDR89c
         01xPDx5RzDcyZjWuaUmjAXXhAs+qhgGEpr1eP83pLKe+RpUcNPFtm1eqgvEVIAG6Qy44
         BzfOm3HhgOMF0Om/IyAKNlhjs7vxJHK6H45Twp/Q8gFN4xMHWjLHnB69V/C0s+78RUNi
         qWmjShTZRPlMpvFaM7tPcS8+6qlbbOdm3PACbztF3yX9iFZjzcmw/rPnmga4hJvZvaqW
         JoQFVUB2fcZqmdDMvFQ3DAQTtSYoy9/kzDyDhETQr+T5d7asLSTlTAWmmml0ZJ995MEb
         mghA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=7+vrFgb/5BwUV2ise/wtUL9mpNsS11nkZEPiyygJ5R8=;
        fh=ro0rf+XO0fyjy9U8BDYFeH2u7mH9CXEh9SXwbHiGRt8=;
        b=jNg1WfLuml3AZd/pPnrbHslxonjpQNsn/AmKP5VT01rnoDXotRWtS4DwihB9wfHEsS
         AxQMz7+1Wdw+KocteVyuEnN6k9s/Vs39Tgt6/GCHNfoU5YS+rLUntydS+YCJJkKJ8/a7
         MKTGbZBqmUcctsB6QQfO8PiqHQJVslw5kwXig3Zu/6OdyxdDdNfWqVK3FlGyID9T2Ni1
         XTLyrQjC5Im+SDI3I36oaFMGYruEM83kXdadrENPAoxGKSUTM+yg7iC54RksP6mAye0C
         23w+360fsQ1Hkfa4Co0+lrGWBotSXm2G48iwqOBLjSwlxKBqo+QH9DRxQTkpW66tDchF
         y3Iw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797614057; x=1798218857; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7+vrFgb/5BwUV2ise/wtUL9mpNsS11nkZEPiyygJ5R8=;
        b=EBMDPV5w0Vn1ub3UedCb2liV3Ciq8XMx47OTPHlP1ESzoRx8Ts7iqrjcS7IIP0aqOO
         yoCfN6c4E7RbcKDl7BxKwOawVZWVDgyieEtqhDrWgFjHxaFqXKHhniMIn27ar0up00kA
         r22aYDcuxVlKonQQvkUtwANrTszTVuTH9o5Q++VJKSvnBh5WaQ0bYpyhD6MATTrAfHx9
         pc4wcwJNv+lWE91ILl2bxxsV0ZnOlGhRQ4+k303ONsP1aCdA020yx03DmnwZWh+ry3x2
         wH5vcGb8+yWjiOiko2CRJsLHWbcHeoC96gJnyPc8Gb9QRn14v+PZ0RLjd/AuaAOuEwBB
         iYgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797614057; x=1798218857;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=7+vrFgb/5BwUV2ise/wtUL9mpNsS11nkZEPiyygJ5R8=;
        b=O0god8J7Yw9OKrRJ7FYvLJgHYa8H3cJStA/ighkvaIQLevKPvn33/pOxsKj/31r1GH
         BKd6hdSEPA+f3dfUGf8jIkmrtu2EoO4K/kvJfqlrQf9kntmH95MwtJD8Q0SJvhNpzkkh
         QyaFSZoyqYEhod/RYNFO3Aqav1+vw3ugfBB96iGOE7xGNwvuu00FrlHKXWrwC3ZkRfwY
         mgLKKZC3qH6P2bo8kxZDQ4j7vLNh3XJpJn6bX4eMVz1ASEUc/7Vje0hrfp0asX0tpLQ6
         Kdmoq4gAiBFyVKqfuvCs7gA0mTxUCozntnnzvcbrXP6eV/946N04oGDgoFjHwPpxcXhY
         Xw8g==
X-Gm-Message-State: AB4q+uF2E+BcC7KjyW+Rz5Z2iKJpmBWlV4X6tVzW8JBrmChoRsavJ+cS
	HnKmymM2y51SwIvbxeuQY2uJohBgKZ8w1xQV8dBV17kOeY60eUDN69r4Wdw0PfSJg2YnEcqidHO
	9UYvG3pJYChyBbB+eb4M3kXkB+jG2YlTnDNyv
X-Gm-Gg: AZFdTZduHcC9eFWvHTM9APN9sv9DDIRf1lzZFixGmy5hBy3dANbLiW3OL4qjgSLkDE1
	UcUSbADSqFDxYFEQbu5nk9W/79WWIzo7cF57PbpnSAMg3fPX7vse0/nKqfxvqy+wWJvWtusGsgg
	s7OyNSrSqwbZks738HF7Luvn/gPl8H7qQaFok36cQKjyz4+F5LKBnCsg7O8XNXGRevU1dMSr5AB
	ybfTFPcnWHYioErn5KBthUt3gJItH567YhpofGPY9xnYLAlF8/7L40OvWwCb29MoXCbnbLAClRL
	rNlC8994QF4NaJpq2TS4jmV5SbgVK3C4Qxl+J7b8nIlmtLP9Jb1k1z4NCT9ks6RrsDyjwf8q9jN
	VmPVbqq2v5m9X2v+p6QaRsm6H2E6zbmug3kmTaogKS/DQ/Fyd4r/J8eVv
X-Received: by 2002:a05:6512:3b94:b0:5c3:99e3:2e94 with SMTP id
 2adb3069b0e04-5c55ac76153mr1531824e87.1.1797614057219; Fri, 18 Dec 2026
 09:14:17 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: dragan arsic <draganarsic1999012@gmail.com>
Date: Fri, 18 Dec 2026 18:14:06 +0100
X-Gm-Features: Aa3M54p5gw7wXAgUAbyq8sHzKHmbfww-s7oPMwvClcTZ8ycyZnW2EZSZtRnpfvo
Message-ID: <CAPMshkBSYPMRVuTfXvMwi5dFrKsBOKK5XbSPjbU4QVzTC47G6g@mail.gmail.com>
Subject: [PATCH 6.18/6.12/6.6] Backport request: ASoC: amd: yc: Add DMI quirk
 for MSI Bravo 15 C7VE
To: stable@vger.kernel.org
Cc: linux-sound@vger.kernel.org, broonie@kernel.org
Content-Type: text/plain; charset="UTF-8"

Greetings

Please consider backporting the following upstream commit to the 6.18.y,
6.12.y, and 6.6.y LTS branches:

0e60d9661664 ("ASoC: amd: yc: Add DMI quirk for MSI Bravo 15 C7VE")

It adds a 7-line DMI quirk to yc_acp_quirk_table in
sound/soc/amd/yc/acp6x-mach.c to enable the internal DMIC on the
MSI Bravo 15 C7VE. I tested this exact change on Linux 6.12.122 on an
MSI Bravo 15 C7VE (MS-158N) and confirmed the internal microphone works
cleanly with ALSA UCM2 and PipeWire.

Regards
