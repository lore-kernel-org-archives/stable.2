Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796320484;
	b=vJ/TawYTipQ6w0W3TTykecSKXWZ3L3do+6zQgWOjwPqXQWEx1Yihvnp2zP3IN1oXqlyJ
	 uZg9UFKDqNyIhii+d3ueOMcGjtfU1jy9nMOx+IwI1orXRNdwPAWz87wylYtKyjVJGBDgl
	 mLVYGH2n1Puboi+7qWVdmEHYmDFXmwTCw+qi6KC+PVtOc5kCEo+YjHQIeQN0CUziR3yj/
	 bcJJeB695DQ9ZDXY2Jq3TkxmyaJtPXEAf04fZ7tfganLUT2uESFV6Qi2JFoEJXrWD8RX1
	 mAQfvx3SlCJmK7+rHSIsvNDFbIPVrdv42gm/u2GHiMeAZ2W7mV18E9Vhi51im+e/7Qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796320484;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=S616KVkarHoVt3/B6RHXEb+coHSNSEVzBGN0P1Txwug=;
	b=enzw1s51hIZIQUYTwCG7fSeMqAVfzSNdZ7fXtXr26Vj/jTndlPjIC+4C4mIzeOcJxu0T
	 8q3cun6vck48dOS+o6psT81aBz6v3ReWy5QghuzjImH7JOOHeZXaOHY6gr7WmRCmHvhhj
	 A9KFh7cdaeKLmK4sNINjanjvyrLxRHzWRiixL/GWpMVmjXxt8W1VKJwH2dquB1rtKSwLN
	 2eBKlh5bUkrOhPNP5acWdoFdjI19tISpeyKw3Bs8khOctZtrR21L53xKEoU+5vRcjviRF
	 47ewAZfkWzkkwQazfz5UtEOk6pPNaam5qu+UdWMrvneoIDIlvtX3BRcQ0/ctUpYU89Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=husquinet.net;
	spf=fail smtp.mailfrom=husquinet.net;
	dkim=pass header.d=husquinet-net.20260707.gappssmtp.com header.i=@husquinet-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=fhqCYIkA;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D76A3606A32C
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 17:54:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D76A3606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=husquinet.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=husquinet.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=husquinet-net.20260707.gappssmtp.com header.i=@husquinet-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=fhqCYIkA
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4cf418d85bbso106919f8f.2
        for <stable@vger.kernel.org>; Thu, 03 Dec 2026 09:54:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=husquinet-net.20260707.gappssmtp.com; s=20260707; t=1796320482; x=1796925282; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=S616KVkarHoVt3/B6RHXEb+coHSNSEVzBGN0P1Txwug=;
        b=fhqCYIkA/AgsG+dC5kkbfEUYUrqX13NcwCGSpluQtBycIKpaVexUdz0+5lnQdR43YZ
         ffamoC9vdZz0cYxiBr+CJPUD5s5AzsURB6du9COoLUQt2n1dm6oa3zNylgNR4BZpPGhi
         F+t4XaJdx9y27fEn7YCTX9fZXr4cgn5WVv1eqctBQO5Uc2J/EC1lagZHK8Qs05h5+aSY
         YfeCVg21jeEJIZnNSYZN8de6y9xhUudsYp8fnltWpbOq4v3PNscF6KlruxOJc4vjipjY
         n0MTH9vnDQ4jHuF6mStoA/s33kd34ufZdgmJH2yhNkXpXP8Nh9BRGE6O6aJv3lo+L6fj
         Xwkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796320482; x=1796925282;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=S616KVkarHoVt3/B6RHXEb+coHSNSEVzBGN0P1Txwug=;
        b=IsyURGRBHnlyhZGOXC0t34bVe8zp85SQROQcDdrx/OgZ/Vgik/f+JDouF5l+5s2AUr
         Fc5uOlUAwHdw85lrPg3lz2lfEteszA9XPwQz8/NNkOm8H3FoDEi3eUmrbtA3Vgu2bHVz
         TlEyvdHNr6ExQlYzthrnJ7MKdfJk8eRm2A2DJfM2eDJiZfoohM0sVKNfUw5VhBi//bpu
         1zMwtb+OVR3YcyeLE828yqxorDGKq5YoIrLFHW1fRK5C0SqsHuRCaAH0r0TQsjJLaXsV
         Rf9Pk3of74y4dYu8NZ1xNZHcqNO/DSTx8bs3z4wlso4aX26zMROOl+ZVJc40K4rnZKsj
         vCKA==
X-Forwarded-Encrypted: i=1; AL+hErGSrijFXUUi+tiRrDqDfWQBnj1diD1CSP7uASKxcswhJ8Ux6nvBARh2UfeQLdPyCi/thx/E/U8=@vger.kernel.org
X-Gm-Message-State: APuU4Z90YX9Ppk1jz0bREDZGmU84ThhGIGl3wHCpMIlkxxXvCI/E4JW1
	yB6n7UyiFqaltZgE20zrV70oCpYMoL0QLNUQg9lLBha8dl1jFpJ5C25sx1d40UQNj9E=
X-Gm-Gg: AZFdTZevgDkM941zEI0TiZaUtxAKcRPXotG3jMS6eWrd3T/f9qowYTKyNg8gVE2/Y5w
	Y6Cnmt9jRM0RWkN1aVrM2SWGsmYwB77bh1kWEvqqeKsEkXC9ppdWzJXMZJB7VJfcdv4pq8UzGGD
	HU8YvhyQfVH7O6p4s7d+M3c8OvSJkxjdwSYZKxD5yypvs1dxyZpBa2kys9D4WCa/uBHYH7ODQP5
	Te3YIkiYCZQDc/YnnVvl9d1C2cY4F2+gNjpfidZGshVTCbtm9qpGjeZOsedahSI5Rris6WwWg+Q
	kdZB3Yzd9iPP0YmXDnJLv8G3CDrAJufUlf8L7JkqPbvhdZWxJtTnHTgcxpHsUtPin0FXZ4X68FX
	gacXBGI1Jac3fm15XmWBusQULmXxgVscAL9ZPKmG6aOxweVnQ1ynXAkn7NZdNN7F6u1wAm6yML/
	D8AIZlU8uimwpSYsW+vZuRIqTaDIW60oy+pa7bqb4H2bQ1LzyGlUu6rb9nKHu5QsoHcP41y20qJ
	SqQyPyXvd4jZ3cNFjCeRB9CmPEp+0x4GlPd7rsbT8D+k4CUZY7DBgiU65GLoedaGPWC652LDsFx
	2yBZHZnc5AaubgMzsGB9NmPBCOa4jwM9ZvMEih5T5tmbkM3gbhgUD6IG+dILNKls3n6i0bnhEYa
	uPuVCmpaOBw1JM9B+zUWIvk9Xqtkrp+gheQRauMgqOnUtk+4ks0XU8QGBCnAsJQ==
X-Received: by 2002:a05:6000:2893:b0:494:6f49:246d with SMTP id ffacd0b85a97d-4abb47b24e7mr86358028f8f.24.1796320482182;
        Thu, 03 Dec 2026 09:54:42 -0800 (PST)
Received: from host.dynamic.voo.be ([2a02:2788:15:fabc:e0a8:cd9:d9a3:55df])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17435d9e6sm450293f8f.48.2026.12.03.09.54.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 09:54:41 -0800 (PST)
From: Florimond Husquinet <florimond@husquinet.net>
To: sabri.alperen03@gmail.com
Cc: alexandre.belloni@bootlin.com,
	linux-rtc@vger.kernel.org,
	jstultz@google.com,
	tglx@kernel.org,
	sboyd@kernel.org,
	mlichvar@redhat.com,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] rtc: class: Do not inject sleep time without a suspend snapshot
Date: Thu,  3 Dec 2026 18:54:28 +0100
Message-ID: <20261203175428.7248-1-florimond@husquinet.net>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261003163138.14221-1-sabri.alperen03@gmail.com>
References: <20261003163138.14221-1-sabri.alperen03@gmail.com>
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

Hi Alperen,

I independently tested your patch on an ASUS Vivobook K3402ZA
(Intel Core i5-12500H, BIOS K3402ZA.305) running Fedora 45,
with the RTC in local time (UTC+1).

I built patched and unpatched kernels from the same Fedora
7.3.6-300.fc45 sources, using identical reduced kernel
configurations except for CONFIG_LOCALVERSION.

Using your reproducer, I obtained the following results
(clock jumps per completed test cycle):

- Stock Fedora 7.3.6, rtc1: 7/26
- Custom unpatched, rtc0: 0/30
- Custom patched, rtc0: 0/30
- Custom unpatched, rtc1: 7/27
- Custom patched, rtc1: 0/27

On this machine, rtc0 is rtc_cmos and rtc1 is acpi-tad.

Forcing rtc1 was necessary to reproduce the bug with my custom
unpatched kernel in these runs.

All seven jumps on the custom unpatched kernel were accompanied
by calls to timekeeping_inject_sleeptime64() from rtc_resume(),
injecting approximately 3600 seconds.

No such calls or clock jumps were observed on the patched kernel,
despite several short timekeeping freezes.

There were occasional automatic wake failures with rtc1 on both
kernels. In each of these cases, I had to intervene manually to
wake the machine by pressing random keys on an external USB
keyboard. None of these cycles exhibited a clock jump.

Full results, methodology, logs and traces are available in the
Fedora bug report:

https://bugzilla.redhat.com/show_bug.cgi?id=2543517

Your patch successfully addresses the reported clock-jump issue
on my hardware.

Tested-by: Florimond Husquinet <florimond@husquinet.net>

An AI assistant helped with the investigation, build procedure,
analysis and preparation of this report. I performed the tests
myself.

Thank you for your work on this issue.
