Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797506974;
	b=YrKMdQ/9/26oa5ZYoi9YU35QuvxTnwYLlAA7pVfovqSrtQ00pFWC0x7Z8HfGUXQvu5kq
	 5WhpOAsKpfSTYHzcI0elUfeEZj3mFE6FfVeR7A2TDos1aKBbhmk4gpN/4Qbm+cauiW3Lz
	 Ew60/HL0XrTmIUkmj6Jf3/XA65cqTvOeXFzA+l1y1IwpgZzaqsJqaGvHrZA5WAktPMO9K
	 VKBuaZgsa2ufwseLmhcDLAVf7hP8pX4pbYMSxSlXI6j4uzIa5D91VoQx5ISD4eIyF82Nl
	 OjECwGlOLYf7WvUo3WtO3pKTnVBT+B76N67oi+mniL3TeAvoidTDoNQBMevSu9oisOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797506974;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:From:
	 To:Cc:Subject:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=FbEmBxltZGOJf2gby9Xo4vCuiRF7JEIAQjTIWNVZFks=;
	b=Bd7hBZpNaUUMnLYrKVpYWCahMKYM/b5VUPO5U6hkv3y2ZY68/bhj+CFQdLy41YvsnTMa
	 EOGQN475a7H3GbmdWIOvuE8TzHKZHkRTKqVp1+QPMYFj7nuK5cyQBfojpS0zjcb8BBKjj
	 S/91M/TOMyHpumrqPOPj9/cqAJyoq5ji0gkp3JoZ6jNW4aI6URuoOF/kXqHaVTjBozb3p
	 Lw1cPd3uuaBN/cDsjO0mTC0sAfKgYGu5vnoCEKnA5+UXleqGyvI7XI0rcFHJQiQiD/U9V
	 3WM6zPDwyz5mWhd6PIpzGxvgrSvK+iNJOJYP8Xndcp30ApvrfT0iMtzXpeX4X49N2ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EvZDzEBM;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B4F2606A32C
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 11:29:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B4F2606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EvZDzEBM
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bcb9d0f8c0so8772205e9.0
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 03:29:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797506972; x=1798111772; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:subject:cc:to
         :from:date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FbEmBxltZGOJf2gby9Xo4vCuiRF7JEIAQjTIWNVZFks=;
        b=EvZDzEBMFhY/PcXJEOBXdG1/k6ZeaWQmsLrQMBPcjaq0KXRtL8f1IVq37snk6NZX0l
         dYNBOQB3wfhrwPDnmCAuB6wJnukHDtEv+Apaj4chI45CQaRzL++Q1X5yo4FgbT+dbQIv
         D7RlrZENESGbCd+JR0NGS2tM2dJpypfvrQg3T7HZrzLcck4Aa+JwsLfjaXfMMqzOwawS
         IGIpfkPfv+ZNFD+NRBp5YlMpDL2nt58SzH52tjLe05CrKskKwH5vEke87SwYVGVuLbMs
         LCjCBfEX/Tp0F/aJPf/Qg9eXRQGUiHioPFqYSBShPVfHQARQ0u7BFC1Y3l/cCGxn8KHe
         V17Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797506972; x=1798111772;
        h=mime-version:content-transfer-encoding:content-type:subject:cc:to
         :from:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FbEmBxltZGOJf2gby9Xo4vCuiRF7JEIAQjTIWNVZFks=;
        b=1ZL1J3v3OtDUEQtsczW8CymxtMyqOCT1DX/2w7VKMRaPgwQFJ9tzwuX/sAD8mG5gjL
         IvSEvgqEWzgwRE7FPsIWZTTDJc6bB50wtZkeYptq7OOyB7TT2Cc3bH0OlFCQMLpj2D31
         /wAz08Z65Sn+9ZIGgtUaKDZq2U5MfosuqYnWoHOSQrsmc83V96WvKTIwgmOhBDjlZwXE
         W5eIjbbG4DyLZQVVLphTlYiAnTjNw1W/Byi+/nfrak1DJp9mV1eOrX2UYn57T42cJcXS
         Wt8Wv97hmmPBNNCM0T0e4oN2LQxG21Ci/ZQL5f6uBF2F9FrT2KqPq5FMyyOrcqEWElTm
         J9hg==
X-Gm-Message-State: AB4q+uGpS176dD7VNGq/leayhxg/EJAv4VEWu+lmi/crCtifzkec5o9v
	tmPKTB0RiHyWfBzr9Ykp72p2MUFqzSVh/ZSZOaFGFQs0V9yf1zwzUB+kVyCljo8h8EQ=
X-Gm-Gg: AZFdTZfYwndyVNQGmPfNOfC1jDzRFlK1yzgkYdhjnggvZCsYj+MjQmlyLxOnth/fpAn
	Je8McCqOpqkBCRXo/2F+Bj8OF00C+62o48SuMjBjGr10Hf2wgkqDYuXHdZmPNlrPyPnXm8OBzW4
	biwJu9RTSL2mP+CvB33wx4k3LK141OioMAyQKBTLrGICFZZSamCgIVb0zIe4X3HiVS26L9VFv7I
	KSA2UXZjo23NymcUpxfuD9lKCjX9W4RAwU43g+TP3m2ThMstWEfoiqnLMYgW1Q6BYDU63j+MWAW
	HsicWKHOUVosAXWe1FS3LI8MHrDdPvK6qmdHC8W2jKyTnR6PaEFKs+SrHMBHFFi0Ue/CPZEfFD2
	Yg+rb+QQUIBxm6KNnpmRz1knGeDA8+XVEPIJh6CPU3WQcLCiLEVGXELYl+neoFI3cvo2J8GPqMM
	LZQnj0++YQXfLqUYwi0pZS7rAqtmbhj+MfqtfBf/cmUPnNJeAErI5p5RYwrFHX6vJq9YK8Di39B
	VqzcEIoHcqitETgy4ajMPPugGIKcn7CYfmUK3ioutnSmlGuyH3Z+Q6ObeQYXRBI4tK6bDSLoNZc
	HWbRCqiAEKFyFMZ6rKJQGQlp5ISoYeAQedKucu52BOAb4DqWgqbeZg==
X-Received: by 2002:a05:600c:430b:b0:4bc:1cc8:9500 with SMTP id 5b1f17b1804b1-4bd9901d5abmr43657305e9.15.1797506971795;
        Thu, 17 Dec 2026 03:29:31 -0800 (PST)
Received: from SurHub.localdomain ([196.188.114.14])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e530sm13041074f8f.10.2026.12.17.03.29.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 03:29:31 -0800 (PST)
Message-ID: <6b23c79b.a80d427c.33aff9.0125@mx.google.com>
Date: Thu, 17 Dec 2026 03:29:31 -0800 (PST)
From: Abdifatah Suruur <suruurism@gmail.com>
To: linux-kernel@vger.kernel.org, trivial@kernel.org
Cc: stable@vger.kernel.org
Subject: [PATCH] char: uv_mmtimer: prevent read-only mmtimer mapping from
 becoming writable
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

uv_mmtimer_mmap() rejects writable mappings of the system-wide mmtimer
register page, but leaves VM_MAYWRITE set.  Userspace can map the page
read-only and then upgrade the mapping to writable with mprotect(),
after which it can write to the shared RTC registers.

Clear VM_MAYWRITE on the read-only path, as i915 does for its read-only
objects and as fixed in drm/vc4 (CVE-2026-68445) and drm/panthor
(CVE-2024-53071) and ptp: vmclock (commit
a5edadbae57e2298a56cf7a4e774a027905a331f).

Fixes: fbd8ae106850b ("char: add SGI UV mmtimer driver")
Cc: stable@vger.kernel.org
Signed-off-by: Abdifatah Suruur <suruurism@gmail.com>

---
--- a/drivers/char/uv_mmtimer.c b/drivers/char/uv_mmtimer.c
--- a/drivers/char/uv_mmtimer.c
+++ b/drivers/char/uv_mmtimer.c
@@ -154,6 +154,13 @@ static int uv_mmtimer_mmap(struct file *file, struct vm_=
area_struct *vma)
 	if (vma->vm_flags & VM_WRITE)
  		return -EPERM;
 =20
	/*
	 * The mmtimer page is a system-wide read-only register page.
	 * Prevent the mapping from being upgraded to writable with
	 * mprotect().
	 */
	vm_flags_clear(vma, VM_MAYWRITE);

	if (PAGE_SIZE > (1 << 16))
		return -ENOSYS;
