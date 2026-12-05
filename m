Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796442137;
	b=i3aTb8ro7LD/1rJqtc5b9w3RNEaVixKSyVTLeLN6XUY+thcBNrdQR6P8cSbBFOeI/gT/
	 Tp4L8Wy7iJ5fj3JiqrXhptAXK5e+XbD7ef28YdNXS/WpCYSvaLD4+wbG8UJxqcIjnaZG3
	 /EXHU91Z5UF5ZcL0i7VHlWoN1O+wkGbVXY6avJXXN05p8Xb+x62EsaQXmknYk4KiQP+ze
	 yrFfiTHvMI2hsVlbIg7mVhngjwr99H357zHpop5el3ZYjJQQOWwpZlz9qHyFFLXUN5vAu
	 Vpbqyu1oA06ztQMxyV8F7VtJ7hWizBPo0WFNP6UHZXrt1A3tvpwhsFRy2I82xwCo0HA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796442137;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=tVZ0Qgo0hkX+ka7h+msT9SdnF0YCZ2N6czq3Lvnylfs=;
	b=fQ1xIndosDbkgizEk/QMcTLvOWJDctsnQHtwe+Ohen0PZE/Uv7COs7cypYveCfk+lyYK
	 J5ST3pmy4YZoepgE8vPvSxSJ/TVBpN9vejUBAsD67TsWxA5ROrTiCMdFE6Qw/BhaP/Sy2
	 fERGs71UlBt1BPB18X3irLx+WkLAo9Sn7/xhGZHSx9EQYeEi3uZfw2z1WhajJj5AaOECp
	 EezkBVNklwKIRNXCsINk+tJ6rgzt+PJbjTXO11v3jNFoaw2RXLeHs63t2PhtvSHse2IzN
	 DIebVh/uJNOyyq2rCvc5N2a7/eyE5aTkCozZO6lFY0kyWayA/E9XZ4yF9WqK/+bmiwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B7pzNzmM;
	arc=none smtp.remote-ip=209.85.128.175
Received: from mail-yw1-f175.google.com (mail-yw1-f175.google.com [209.85.128.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C79D3606A32F
	for <stable@vger.kernel.org>; Sat,  5 Dec 2026 03:42:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C79D3606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B7pzNzmM
Received: by mail-yw1-f175.google.com with SMTP id 00721157ae682-8b4fb5d96b3so23991817b3.1
        for <stable@vger.kernel.org>; Fri, 04 Dec 2026 19:42:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796442136; x=1797046936; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=tVZ0Qgo0hkX+ka7h+msT9SdnF0YCZ2N6czq3Lvnylfs=;
        b=B7pzNzmMUmhB7MhBQeMA+8H5v/NWFYcW1m3Qn8mDie1mswtIQt3noynUmYODrEZNDK
         O2WvhkuEgNCEuwo/hwSTZ0NDIimEuRb+ZO88WCcJ6NxykraSEFPbaJ7qjgkzh4/6UTOw
         r5oVRn/b+qvvexIMat3+oqlQAu9bw+ye6W7BdpEjy+/StsqQWUwe82MyFi5N5OQDZp1d
         VFZmp+bH39iV+KlOhyRqyCw0Se6OSkd/MJZGYusE3eIx8Sg0oM9MWJCAT279L2mgnYsY
         ojUPc0IPCtaZGLrM0Ii8H9FnrpiOG/7fwZjbpA4Uqws6lLLk2cmX1mbIKEwFcYA6USWj
         elJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796442136; x=1797046936;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=tVZ0Qgo0hkX+ka7h+msT9SdnF0YCZ2N6czq3Lvnylfs=;
        b=REmEgJ1ORCFgEUoEqKle3b1jC2JepdeKGSh+vWW+tYO0po2rbMm0bAGLcndMR5bcW9
         W8C+N3+GtJn0DrNzG01Gke2PcbFAfIjjn+rzU8aSVEbm/RIheGQ59M0IZOcM93KsbR2Y
         ttOm2Aj/b38qVyqICt6BHcBC8G+ofEyq9ITgzcbTVfyX34QDOEM0+i15iZcbWdCXume7
         mT/HkX+OE1uzDPDseTSw8ESE8okM7F1QFkfPILTg8pjFf539BMw+PG1KPPxA1HOmwria
         04b6PNmbtadliuoNfBpm07Gt8DKGMZs65dROq5MiOv+qXuRKsmReJUFvJs4A8KreU1rq
         5KlA==
X-Forwarded-Encrypted: i=1; AL+hErFoUtC7kx32LegLcuMiCiz8JRxsSJMC/dHCS3U1uMS+EInZboL4aRu2Ou925Qz3ehsHlWpqREM=@vger.kernel.org
X-Gm-Message-State: AB4q+uECiXtQ0YaRXZRLyvWwRGmkm9CRoyQpBMD9AqGj07ZHJ6HiNEGx
	kzuRDoUyf/abZWXN6a91lOCblf6BSXoP94haZqjiLZfV7tEeQ9BAcSG0
X-Gm-Gg: AZFdTZdRhV3gTj7Ja45QNVLrcdCUhT6YOGG7GqEn0HdlC/ePP2ubEpvUOT7sTIhE0H/
	H5kc5vvrDotSNhPBrmL0PX2e8OEhDSxqeEDODQz6ghf8i4TQqwRdyd6u2Te5g8cJNUFEY3MVUYo
	ccD2q73QgHhBXZHFRakYsYTaZ/lMNDgreKrJy62ikDy5luPMn0Zdb82C829RK4DLj+v/nzKMWdW
	VzXdwXw3oi2OhnkdRhfSVakug9LgMMKfK5X7vKLFwAjzjDIvQC1NPoKHp1WhEZ9JIJLmftZ2Fi5
	+Ehz5FwvMPBQj/233SNjBpM957pgzVltPZfjXyyASUuqK1PEDXGp191oFNhzqGHq83KZsAKPjEm
	R7R4tia3WBlbN9sq880jJeX2HEPkXlOum+2nTDvkldVczTh9zyTGw6Mb7zSFuT98fE0DQ9zgbpn
	72jXpNEvKICHIC072dz++ls4NEj8/PvPRYca/z9dwmJEWMHsCNPi7+VIcsaQ71iwYUY3/pABoFv
	8/XVjAOKLSYnRSwARcZtJVOVDNVYR2tTy+Vk4KGi7fN3qDB0fMaZIJvC8gIode0ouBsQrWpxKaM
	3wa3U1hw6l6Khyio5MTuE80v9nqk+11Nd37vwaVIpu3HY/Z+SNsnLmC2aE4e+T0mx22l0UvCIWU
	4sP5kAKtwJQqJvSrqnLWYQ53OG9UF81qWeQRZRZ48jKtjR9jmSmifterxUjlMCY1QKO4cV4q3Y6
	B6jvVwH3M3InU8saQ4rPnMg7DEeo6jeRM4c4dreuY=
X-Received: by 2002:a05:690c:6d01:b0:8b5:6339:20ce with SMTP id 00721157ae682-8b6606610ffmr19720607b3.12.1796442135661;
        Fri, 04 Dec 2026 19:42:15 -0800 (PST)
Received: from localhost (107-220-129-194.lightspeed.chrlnc.sbcglobal.net. [107.220.129.194])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b660d5c3desm18250597b3.23.2026.12.04.19.42.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 19:42:14 -0800 (PST)
From: Matt Turner <mattst88@gmail.com>
Subject: [PATCH 0/5] parisc: Fix lockdep warnings and hangs under
 CONFIG_PROVE_LOCKING
Date: Fri, 04 Dec 2026 22:42:11 -0500
Message-Id: <20261204-parisc-lockdep-fixes-v1-0-6b0cdd3ead82@gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMSw6CQBCE4auQXtPJMPEBXoWwmEeprQYm02BMC
 Hd30OWXyl8rKbJA6VKtlPEWlWksaOqKwt2NN7DEYrLGnhprDpxcFg38msIzIvFVPlBuo7E4O9M
 efUclTRm/oZT98Lcu/oEw71+0bV8AVOdleAAAAA==
X-Change-ID: 20261204-parisc-lockdep-fixes-8d02e7a085b9
To: "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 Helge Deller <deller@gmx.de>
Cc: linux-parisc@vger.kernel.org, John David Anglin <dave.anglin@bell.net>, 
 stable@vger.kernel.org, Matt Turner <mattst88@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1551; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=3TB+Xh2dW7Ajryy5iTiJ8OZan0AU/RE6Q5JUhF3loAQ=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLKFO4QndQiWJ+9d/5t/a9ldo/eXt0meTA7llBDrVPx0c
 e1V3eigjo8sDGJcDDPFFFni1iuyzGrbsdTntPQvmDmsTCBDpEUaGICAhYEvNzGv1EjHSM9U21DP
 EMjQMYqHyOkxaGQWF5emFummFRQ55OWXJJZk5ucV6+UXpOYVpBfopWWmlWRk5BcVpwKN0MtLLTF
 1dXQzMjQwsXS0MHOycDQ1cXZ2MnRyc3R0dnUysjQ3MXC2dDRxtTRn4OIUgLnGz5/hn3aA3fV9W3
 uubb0zVZlVKOrxvW+zdNJOqO37/q2IT+E/RyDD/0Dmrle689ex8usbRl348WDhu3c9jKVfc25ov
 dNdusOenRUA
X-Developer-Key: i=mattst88@gmail.com; a=openpgp;
 fpr=3BB639E56F861FA2E86505690FDD682D974CA72A

Running a lockdep kernel (PROVE_LOCKING, DEBUG_PREEMPT) on a C8000
turned up five bugs. The unwinder one hung the machine: a trace that
started from an interruption from user space looped forever. The
machine also hung after CPU hotplug, which sleeps with pdc_lock held,
turned lockdep off.

Tested with lockdep on a C8000 (2x PA-8900), on top of my cr16 and
HPMC series: boot, and 27 CPU offline/online cycles over 5 minutes with
no lockdep or preemption warnings. Build-tested on 32-bit.

Patch 1 needs a739c9192173 ("parisc: irq: Trace hardirq state in
do_cpu_irq_mask()"), which is in v7.4-rc4.

The 8 second mdelay() in patch 5 is not pretty. It keeps the existing
rule that no PDC call may run while a CPU goes into rendezvous.

---
Matt Turner (5):
      parisc: Let RCU watch interrupts taken from idle
      parisc: unwind: Stop at interruptions from user space
      parisc: Use inc_irq_stat() for the FP assist and unaligned counters
      parisc: Don't enable interrupts in ipi_interrupt()
      parisc: Don't sleep with pdc_lock held when taking down a CPU

 arch/parisc/kernel/irq.c       |  4 ++--
 arch/parisc/kernel/smp.c       | 11 ++---------
 arch/parisc/kernel/traps.c     |  2 +-
 arch/parisc/kernel/unaligned.c |  2 +-
 arch/parisc/kernel/unwind.c    | 17 +++++++++++++++++
 5 files changed, 23 insertions(+), 13 deletions(-)
---
base-commit: 9437ee8b6cf607e883b36e44bd755968daaebd48
change-id: 20261204-parisc-lockdep-fixes-8d02e7a085b9

Best regards,
--  
Matt Turner <mattst88@gmail.com>

