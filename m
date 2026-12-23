Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798067937;
	b=Aiv7tqOJaTH3KAysgYSGoAGBBKRxyII79bFOSqllPzIyEAokm+3VYxrTZ2eqlRkS1gi3
	 7d9rL6nRO0LpHkcf08Lnz50WMmReb/0LFWDUuAqX05CdfL99f/pixsUgeKBpnZCMoPFtK
	 YQr+v608F23IlQl+VD5dlXSGbq2IT7oSn8JoCXIR3/WeM+XYUJz1NiTyA2lLh2cOOuEpd
	 zfHMJdeVwthulMz6KOsK8AjpXGeRT13zCv9tVwUq3vkuzpj/Jf8fvo0tnoh2qk+WS1p0T
	 7wNmJ+N7kSAvC6ZKHmSUixQz4XPMiEcCmyhrlL+zHO57E0syv+EqWVMXjQlNSAr47Tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798067937;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=QSjXqgHCgSJWx5H+mqTlRk9QeiN0l/XzUYjiavCnMCU=;
	b=dzLj1lpw6q8WU0FlC7tBu2Hh6JJtE6SjZiKaQDmzNYKszOiYr9xO/JJCKO82objBFkDi
	 ItjoBAnQEeLMAOHHaVQVA9x3aRZEqmq1TEChEzeYex9WTnsggWMcT64poqNjbvnOzpizG
	 YaMVy+N6RozJGcdNKR2UeX03P3CwrImbtrROq+355jYfDiJ/2VV4mdFiVLTkenny/pMS3
	 eR3+AlwNUwbgMER7PMycHEftFn9gfWtJ9OZFnpQ1krgo2qkVr8GNgUjvcTe/o5FMKpBnn
	 xvVHhgHXtlVS+VlhsQWSrU5vdq2IHYqzgUF8w8dbfBHNXTYMzAFkJWAyqNqSxPr6bnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="P/Wffayw";
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 898DA606A334
	for <stable@vger.kernel.org>; Wed, 23 Dec 2026 23:18:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 898DA606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P/Wffayw
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f717c964faso20138135ad.2
        for <stable@vger.kernel.org>; Wed, 23 Dec 2026 15:18:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798067937; x=1798672737; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QSjXqgHCgSJWx5H+mqTlRk9QeiN0l/XzUYjiavCnMCU=;
        b=P/Wffaywetn/UmKofElq51qYUoiZN0VsHn+A37j03ZO4rVUBtftaJVAUkiP8EqOs9B
         Q2M/xXjNBEX8fcCfat5dlktsELDUSn4BJlDN6G42oh+rrQ4/eH3k3FQbAk+LMYNf15UJ
         kTnSTR7ebdi6GJe9r5oaRakQOriWNkmG0axI1BQgvf3L6Qt4kAVGgJv9omLjFGcbERYR
         tzklXv6SYvrIguMVnWsOi1fFATlaLTBNS/RO1kC4Psd5jrtJ9Z2ODsedZ8bBicBMMpbw
         oYVBsJ1xmInUx436O+ux5Rp6WF/bzuZHgRMaIk7lgD5KkFtWcTSODXMmMNIKplqw7okb
         IDwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798067937; x=1798672737;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QSjXqgHCgSJWx5H+mqTlRk9QeiN0l/XzUYjiavCnMCU=;
        b=xMlYZvg/QBgdGCI/EwKn6uy/gtruM99puLJt7L/xoo8YTlABlI26LIOaobTwbLVUa8
         FowdMxqZexRgNKjWO9xO5aMKDn4yR6p0FeV0aYKrpyracCv7sW/NAcGM4tK0bQatI0tN
         XvEURauYF+W0o6+uz6TNuWdvNWzjPPplA/h4luqUMR9zeEoFZe8BH/2tneUcJkhWIeHO
         V6TZxaew3edkyJgseh2WjkiduZ2/nDpKQJ1lJkYCn/ZPrGiB9lrYxb2qQhUGzhWcCy3w
         gDPdzgoGyWfHrVB6EX6zs0jHu4aKvyYw2HnE+pPM/qZpm4Y6IUELJ9ORpoEI/Sl0pwyp
         cFrw==
X-Forwarded-Encrypted: i=1; AL+hErHc8ZdBpSvmBxwIpDq1B0PWwPWJ1eRfTSPSqZBWzOBenaO9c7M1trJB+4SsLyd7gT2dqeAko5c=@vger.kernel.org
X-Gm-Message-State: AB4q+uEgNxncO/iLeRhZVe38843VewDVKdXGJd0EG/agoqvTznLagdpp
	mY8BQfpZgPr5/f6sZ4WtJsBAIZBwod0d3r8+0LK/qmtRZAAcBqq57U7U
X-Gm-Gg: AZFdTZf+53FW0Ct7FLDMPV2pKIXRqDfNtpkwteugcra/nVsgW0XwRmb6TyWVilXYNM2
	BGJPbUfQ/X0KfW7L2S6EDZumJRY7fxSTaaQ63ZlzmPW9lIeTQKJiCkyu6f6kCfWI1sf/gRjibYF
	YFSoIA6KR8rJmzHiGNzZlPVVWfEqEQTPCXIv1kPRZ/HZtXgyHGGmAfv3nVvwKnMsuf4i/8PiCaZ
	Xqbm6nhJjgEVDR6byV7L/GTGb8Y4tllEza+kMn1wIkOIf5/41kT5lPpY/KIZrHA/ltBXFnLzcdU
	mdY3o4Cdut6wLadlH9NKdTRQ4CJHugeMPvvCl6BggiWn4UmZcGA/p9PgOa9tDaV2sjFWDrpwH9g
	2ko7MoZ3Ir3EGHr9yilFxj8VGphWi4+pZnVh4xR6IjML5sNdVKDj/Ly0/123ojzXv9HCuZTPBOP
	Vhv79X0k5u+lF6MXw4Ld1fMwrIeEKeDTl6EV+wyBLMS/Scmd/Bxh1p4yjRnTUYEWgcETvs/Lrja
	g5DHvFU/n+bafXmeO8/iKsZvneglDuI2qJ4b7zy/PVgMOGTjh1jkYjNygt/loHNmeeO/bzogpPg
	8L1mMVGwmmo4nr+jAV9KN9SfhM0tXbK0SxlFD+FHf1Xo5vCCRWIkw+mvsEek5F6hIE1lVHTPvzW
	ZcqkVfPlNpIG+OWMl
X-Received: by 2002:a17:902:d2c5:b0:2f7:41c2:9dda with SMTP id d9443c01a7336-2f77238215emr65742605ad.49.1798067936710;
        Wed, 23 Dec 2026 15:18:56 -0800 (PST)
Received: from localhost ([2401:4900:1c2b:c31e:bd72:69c5:c218:6f41])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a51bf4dsm103349445ad.66.2026.12.23.15.18.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 15:18:56 -0800 (PST)
From: Punnay Sharma <punnaysharma805@gmail.com>
To: Rong Zhang <i@rong.moe>
Cc: Mark Pearson <mpearson-lenovo@squebb.ca>,
	"Derek J. Clark" <derekjohn.clark@gmail.com>,
	Vladyslav Karpenko <karpenkovladyslav227@gmail.com>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	platform-driver-x86@vger.kernel.org,
	Armin Wolf <W_Armin@gmx.de>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Gabriele <rocchiagabriele@proton.me>,
	linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v2 0/6] platform/x86: lenovo-wmi-other: Improve fan reporting and add simulated PWM control
Date: Thu, 24 Dec 2026 04:48:24 +0530
Message-ID: <20261223231824.15580-1-punnaysharma805@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261218-lwmi-fan-pwm-v2-0-f2546bdfa010@rong.moe>
References: <20261218-lwmi-fan-pwm-v2-0-f2546bdfa010@rong.moe>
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

Hi Rong,

On Fri, 2026-12-18 at 03:11 +0800, Rong Zhang wrote:
> This series fixes these problems and adds simulated pwmX/pwmX_enable
> channels, so that standard userspace fan control tools can drive the
> fans. pwmX is linearly mapped onto the fan's RPM range, and pwmX_enable
> provides the usual full-speed/manual/auto modes.

I tested v2 on my Lenovo LOQ 15IRX10 (83JE, BIOS R3CN44WW), and it
works:

Tested-by: Punnay Sharma <punnaysharma805@gmail.com> # Lenovo LOQ 15IRX10

The test kernel was your v2 on its base commit, merged with v7.4, including
my fan curve patches, Vladyslav's Fan Full Speed patch and a few local
test changes on top. KASAN was enabled and reported nothing. The laptop
has two fans and Fan Test Data, and it was on AC power.

- Patch 1: gpu_nv_cpu_boost shows up now, with a current_value of 0. It
  is hidden on my Fedora 7.3.8 kernel.
- Patch 2: the firmware reports a valid range, 1900-5400 RPM for both
  fans, so the new checks didn't trigger. Writing 1800 or 5500 to
  fanX_target returns -EINVAL.
- Patch 3: I couldn't trigger the new check, as the firmware never
  returned an invalid RPM.
- Patch 4: with a local test option that ignores Fan Test Data, only
  fanX_input and fanX_div were left for both fans + pwm1_enable from
  Vladyslav's patch.
- Patches 5 and 6: fanX_target = 3000 gives 3000 RPM, pwmX = 0 gives
  1900 and pwmX = 128 gives 3600. pwmX_enable accepts 0, 1 and 2 and
  works as documented.

I noticed 2 things in the behavior of the EC:

- pwmX_enable = 0 sets fanX_target to 5400, but both fans settled at
  4600 RPM. I only tried this in balanced mode.
- When the EC has to slow the fans down, for example after writing 2 to
  pwmX_enable, both fans can read 0 RPM for 5 to 24 s before they reach
  the new speed.

One more thing, about suspend. In lwmi_om_fan_info_init() you wrote this
comment:

  Note that S0ix (s2idle) preserves the RPM target, so we don't need
  suspend/resume callbacks. This behavior has not been tested on S3-
  capable devices, but I doubt if such devices even have this interface.

My laptop is one of these devices. It has this interface, and it uses S3
for suspend by default (/sys/power/mem_sleep reads "s2idle [deep]").

So if the EC forgets the RPM target during S3, fanX_target and
pwmX_enable would still show the old values after resume. I can't test
this myself: on my Fedora 44, the screen stays black after a suspend
until I force a reboot. I suspect the NVIDIA driver, but I prefer not to
mess with my sleep settings. Maybe someone else with S3 can try it.

I also checked the fan speed setter in the 47 ACPI dumps I collected
[1], and some firmware does things that lenovo-wmi-other doesn't expect.
I tested the 2nd point and the R3CN44WW part of the 4th point on my
laptop, the rest is from the ACPI tables. The first 3 points are about
code that is already in mainline, but pwmX and pwmX_enable use it as
well.

1. On T2CN33WW (it has Fan Test Data), SetFeatureValue() for both fans
   sends the command to the EC and then returns the speed field of
   fan 1, not 0 or 1:

       ^^PCI0.LPC0.EC0.ERCD (Local0)
       Return (^^PCI0.LPC0.EC0.FA1S)

   So while fan 1 is turning, lwmi_om_fan_get_set() returns -EIO
   although the command was sent, and last_target keeps its old value.
   No other dump with Fan Test Data returns anything but 0 or 1.

2. On R3CN44WW and R8CN25WW, writing 0 (auto) to fanX_target sends the
   same command for fan 1 and fan 2, without a fan number. On my laptop
   this releases both fans: with both at 3000 RPM, I wrote 0 to one of
   them, and both went back to auto. fanX_target of the other fan still
   read 3000, and its pwmX_enable 1.

3. Only with expose_all_fans=1 and relax_fan_constraint=1: some
   firmware without Fan Test Data doesn't divide the RPM by 100 and
   keeps only the low byte. 1100 arrives as 76, and 2560 as 0. I found
   this on NSCN37WW, NMCN28WW, NMCN29WW, NZCN28WW, NRCN25WW, NXCN19WW
   and the Legion Go S (QCCN16WW, QCCN17WW). The comment about fanY_div
   in lwmi_om_hwmon_read() says that the WMI method divides the value.

4. Patch 2 says that writing 1 to 99 to fanX_target stops the fan, while
   0 means auto. On 14 of the 16 dumps with Fan Test Data, the firmware
   sends the same bytes to the EC for 1 as for 0. Only R3CN44WW and
   R8CN25WW have a separate command for auto. Today this only matters
   with relax_fan_constraint=1, as no minimum in these dumps is below
   1500 RPM.

I don't think any of these has to block your series.

[1] https://punnay299.github.io/lenovo-fans/

Thanks,
Punnay
