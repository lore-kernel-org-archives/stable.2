Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797958306;
	b=4vJdOyj2+iQpB+S4HsvLOcJhbGMtq1ZlJGazLXpe+/qaaTwDX8CGrBN5aD5EPj5l1Af9
	 CmnqfpLOQN9rZADc6jZntHflZ1f3+vwALcaeLydYAarkaNu9lJq1XWUjC6n4Z2rLrORXE
	 vZQ4zlG3SXmzoTyzU0aByneqNdtmjbdCDxJo7/VMhLL6LhIGJiDO3e6VR0tDLrHflwWDC
	 2dtLtFoP8e8EvC0qyTzYNbA9N6+YXkt8xc20JLfZ8KzPX+JLwjbirwWdCNjxsrFVnOyZE
	 9RAT0TxNw22rGAhJfB3FkSTJu2ho5xt8lJ1UlCwT5Ta57ASGM8R0aLRdjXPuRcfDERg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797958306;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9Yt6h73zJpWBk627ZzVuUr5lCbmZNxxbSQMi9Vxbrdw=;
	b=W1raSPlptdkELybh4iE/raX0RXA1JfQ6f86atZ/ii9Cvbz7Tw9pQBS6YlDjmtak3PXWc
	 LE1zCZD1ZMakfwPAwItKrTlIGBQrgRkJ9yylhkn/z9LlKqHC2+d2r0+XVOnNWlbo0UKTe
	 Rff52LDpDu/ylXDnQ/mJfAP6r2huot7ryRRr3GkOBjotQ/sOvGfP7g7YrF5qKTgQUyIT7
	 hDavLIsI/g16WflJnz5sjksEJtzsnYkuiyNgU3DqKMy+eVOjFnZahWQUPIa+5ec8y4nZL
	 QTKvbqc6BSgKeidS+mYvLpnm+yA0nPmz6ivBNIySGrFK7DkXN/82/wipvadtW0CopbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XDQ8vYDB;
	arc=none smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8234F606A334
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 16:51:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8234F606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XDQ8vYDB
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-ce1d4b727daso779296a12.1
        for <stable@vger.kernel.org>; Tue, 22 Dec 2026 08:51:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797958306; x=1798563106; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9Yt6h73zJpWBk627ZzVuUr5lCbmZNxxbSQMi9Vxbrdw=;
        b=XDQ8vYDBBa/DDjUzBM+C+BzQYkv/Jf2ZQPBJTcro3rjDYoxE6xOqShrC+/ltbMsxDo
         plJULBixNljdQ28Avls3cScR3SAWr2TTUTLP7XlMzOGiRefytAS4NdRXmYBXDWafZdRQ
         C6eyqL17V/aGGhR/q5JpHHsqumzAwbvCvQJmHmFLzeSVOs4Oxm7DiVdcL2//Yf8Tnhml
         hK9ndPn2B/dTRrTlXVvnpsXtaLWPFqq4ITang9XKsFwBfLSSWRvDe5skFW0ahGFZFsy4
         PB1i+C20pV8LCChrVBLwKMbBwpuCAKrxCY4gT026s/O4JL++W1tdzltOQLELYsKx2Qfw
         rrGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797958306; x=1798563106;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9Yt6h73zJpWBk627ZzVuUr5lCbmZNxxbSQMi9Vxbrdw=;
        b=hPj5/PvyJosHk0AiZ7QZjU4ScVmWzz8CrkMoj5m1XjqeW7+Q/sydnVrPppvvNbajp0
         x2j6osoW9EJxPnnyHaNfdhYIIzaIN+nZZ58m5dbpHDw/D+ViCAXfrN5LZMrIX+u++bA7
         nE55U8Qa4M3kLKcg2/FAGguySycaE+SWCMur9+tDH05HWoY/jXXvWuQfpPH/jLCiSgmd
         wdpPKqYt+TIbUnDJiy/HkvtTMWaiV0mcrfp+n7F2R3m3nvibwjEKyWQz75RWwFi5hd00
         CxI3BfPvcXXheNihmONPXiS8wt7QXk+da+J7tEGlTp3N0RMGJxnGmUCrnsPOdzbj4q0s
         BOGQ==
X-Forwarded-Encrypted: i=1; AL+hErEANwY/23NFB2RpfYhpPnR2SMroXD2qrftRrSWdjPIO8GZtiYX78ms6ZSWERjubgBHJDc4jWtQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFl2daDpz81nWjwMwgLk7CWejum8Mq/juSS8EUIb+n03SDCsSmf
	jwAcABi2PGJjPQ2xAykoeD2GpNSBdPCRKCbnj+dYaOpKryiyXdSFwPGH
X-Gm-Gg: AZFdTZeraUDgnfMzpbBgAWF+aQwuTsa4esUGIVTJ4FUmaF8+KgIHY6eW5ZfIvAHa2aa
	CMvoAjYZRLvhiKpDMemNRkeRwMVM1Ogf0tLtK1zjbWn6uTWSbXbIAIcIsimMtWH9U6hVvDFOh+F
	+9x3oSaWE0fJ1gVGVk8z9QFazEDq9w1QBLt0Nmaj4z5969MgmmMTA2gTW5nWQcFRY2MKl3KS6mx
	/CGWyKA8rGUfxtk7ofW+NxwzurVeF+yQiaxwi1Cwkg//dLewGTLEeAh8gc3mW1S4TlNUeR6pKsI
	WLNqEAWJnOM0ksNZYIFdMUovXONgKZou7kRMiAqyTw2h9vep5hjDzFapiOM/0c0twcl5J193gdF
	a4xOD4i3Lslf9ucgD8NR4Day4FigSfsQHVTMqFZ/gIOGhfZ4F0TiFANt+gBN9iB/0r7vvuvBESl
	nyKi4fDENKLMaTluuDvDMhZWlRiCRd1RPyOEeum910mj35KXEzPUi0MP06xFjpXiqKv+u8+aMPa
	ABTWcHvX31w2KIAP0Pjak3/AArivahKpj4jj9wvTGSffkjd+u83NbIylo9+u9jlPBMZfNuKkocu
	KYfL24ROpjZXPxeIW+OWpRMf+tIfKkxi501IxSPSqm7MlhW2wx2EKrscmh6F3kEBjhZlIxmgfzF
	NIrEDo10B4N+s+o0LGw==
X-Received: by 2002:a05:6a21:78c:b0:3e1:4fbc:5ce9 with SMTP id adf61e73a8af0-4306c3788bdmr2797647637.20.1797958305848;
        Tue, 22 Dec 2026 08:51:45 -0800 (PST)
Received: from localhost ([2401:4900:1c2a:7122:b8eb:5770:4481:42a7])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce43c716caasm3720861a12.16.2026.12.22.08.51.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 08:51:45 -0800 (PST)
From: Punnay Sharma <punnaysharma805@gmail.com>
To: hansg@kernel.org,
	ilpo.jarvinen@linux.intel.com,
	endrigo.pinheiro@hp.com,
	filipe.rodrigues@hp.com
Cc: zhenwenliang@google.com,
	meatuni001@gmail.com,
	linux@weissschuh.net,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 0/4] platform/x86: hp-bioscfg: Fix memory bugs and a hang on unload
Date: Tue, 22 Dec 2026 22:20:36 +0530
Message-ID: <20261222165040.276740-1-punnaysharma805@gmail.com>
X-Mailer: git-send-email 2.56.1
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

There are three memory bugs in the Secure Platform Management and password
attributes of hp-bioscfg. The auth token can leak or be used after it is
freed, the password can overflow a buffer, and the sk and kek keys can be
used after they are freed. Most of this happens when two writes run at the
same time. Module unload can also hang if a current_value file is being
written. Only root can write these files.

Patch 1 fixes the hang. It has to come first, because patch 2 takes the
same mutex in more places.

Patch 2 fixes the races on the auth token and the password.

Patch 3 fixes the auth token leak.

Patch 4 fixes sk and kek, which Zhenwen Liang reported.

All of this was tested in QEMU with a fake ACPI device, KASAN, kmemleak
and lockdep. Without the patches, the tests show every bug that they fix.
With the patches, those bugs are gone. It was not tested on HP hardware.

Report: https://lore.kernel.org/20261126023542.4161884-1-zhenwenliang@google.com

Punnay Sharma (4):
  platform/x86: hp-bioscfg: Fix deadlock on module unload
  platform/x86: hp-bioscfg: Fix races on auth token and password
  platform/x86: hp-bioscfg: Fix auth token leak
  platform/x86: hp-bioscfg: Fix use-after-free in sk_store() and
    kek_store()

 drivers/platform/x86/hp/hp-bioscfg/bioscfg.c  |  3 -
 drivers/platform/x86/hp/hp-bioscfg/bioscfg.h  |  2 -
 .../x86/hp/hp-bioscfg/passwdobj-attributes.c  |  6 ++
 .../x86/hp/hp-bioscfg/spmobj-attributes.c     | 61 +++++++------------
 4 files changed, 28 insertions(+), 44 deletions(-)


base-commit: eab8db4c8fd6cf14372469c2103d80e13bb2327b
-- 
2.56.1

