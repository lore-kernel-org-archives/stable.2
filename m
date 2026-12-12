Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797118338;
	b=HnIVHkiW506tuvajFVtGvh5Wiq4i3XDYuUi3digD7hzNxNMhcPQE2++nZUZyQOmxI6J3
	 YjAMR0c9lqA6dvgIaWh+u3KixZzzSpsU47RHunUoQMdJj4DLM97QfXzVpmf6HYmAAoF4Y
	 YxyLBL0XIcQibH8J69PGxLqEQ2zro1Ryxhr9+i6CzPeFrzDCldlWZAOfzbE+3WViLtDNV
	 4g5EW1IqrJ/dsoq2eOrmO6yLduapmdbZ17IykA31N+cbNLoCSwzJoCAmS93M/m1EXL1E6
	 5GOQU2hXeCrEE2XJHrQFQT/DgqQgwq9CP0FCS/qy2R59HW80EEyL+EgzP9wj7/NeG+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797118338;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0wNaE2M5urJccNCJ6Tb6EuqrI2Q7L9QgcfE5Db07W28=;
	b=XUpuBQulXaGr9zE4Shwo2xvYk/1OMELa5BlbIOM3haxUz0MloPUKggGexJkAUNPBKMrQ
	 Mlr+H8aVrEZ25BXgtVlVrXR627mty27qhM6kQ+5UWecxL7YZPhmypJAsZwHidw/RlV+Nz
	 poDVPAyxIMrxH8jmaik2QFYCJP9Y/MnAuougdNIwXfxx3zlOLRQxQy/FJPGLwKI+deRZM
	 /mJqLeyqTopwsuMqFmiLPhFSs8Q6AKvDnldIYckHdNHaafb6MG/xaOPmk/l5TlBf/fFMe
	 YqfDCqWLuN+IBmNNTRytr/+pjJ9DhU0Kurq6RAYF81j6+YKQCPETnQm5bQHvnUAtYGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S5yPT2WC;
	arc=none smtp.remote-ip=209.85.160.172
Received: from mail-qt1-f172.google.com (mail-qt1-f172.google.com [209.85.160.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CD78606A31D
	for <stable@vger.kernel.org>; Sat, 12 Dec 2026 23:32:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0CD78606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S5yPT2WC
Received: by mail-qt1-f172.google.com with SMTP id d75a77b69052e-55d6deecef6so20347171cf.2
        for <stable@vger.kernel.org>; Sat, 12 Dec 2026 15:32:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797118336; x=1797723136; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0wNaE2M5urJccNCJ6Tb6EuqrI2Q7L9QgcfE5Db07W28=;
        b=S5yPT2WCZ6jhCj1aoh93x29Cbc0XaHMz8D4jpmkK72pHk0TMAVYxS1/xZFDnjrlird
         2xuJh4oBQOUveMvX4+twlRpMIcRfat6il801tyNdo4zJZwmTSLCPDYqnjj0ChO/tQ8qj
         1DVc0FS2rFFdpFQruTOldtwaiSbyI9f59Hp3AP4j4wPu2qiJIUsswc/9lJiQI8DgLr9C
         ztBGyX4qWr8NLTi3/bYmxWvg+X3NgRVyNcJ3wKukaGypGJnUZFpAXVTziNMUrJG95jDU
         i7lidQZnHT7IFDmvj3vdS8jVLoJtNMBI0y15Hq2jI6ZF27vRg5Qqrp7zRqdCOP6SHj84
         KDHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797118336; x=1797723136;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0wNaE2M5urJccNCJ6Tb6EuqrI2Q7L9QgcfE5Db07W28=;
        b=QMqZEOLyXnIseoTXRdpYHQ/A73AkfHuNxA5luTadv+1dImxA4nR0PuX3l+p0lO2iDX
         lm3rofcugMCsng9Qg8nm91ZAjmFetW1pUJklPxKylFD5gWMpCASCwgMKEVrPhxrOK+Oy
         9cdgh8Lm8t4VjS46PbmdD9k1dzzQ3ALf6lFIDZk5b7m5qHdVYPo7DR3Sk8sWAO6BFMeY
         1RgqPUg9eNpfwfGEmVtarT21k1B5bHoCpHRQjUiIMHDbNCyTNcY7OEPnlT+wBn0gGnl5
         m4JS3MGnOSFIYxJ9IoO7PVpRPsBeRBDCz6nUYYVEaZUkrQy2PMbY8MKPSpdjt5zHDllE
         LEaA==
X-Forwarded-Encrypted: i=1; AL+hErErJOa9OMeudpin/fBPrr2mslbefHm8xyiXj2pfnaQCJFJr5gfJSP7eGshANpUnZKX/XFM1rcA=@vger.kernel.org
X-Gm-Message-State: APuU4Z/P6Qms3IEUcnnM0zK0JwHzU7WbS555Ly9Tmv6RgoP60c9ZmSa1
	T33uN8iPioQzqvDNspzV1O2fvWM6J9MWUTBSNEwVzVTUkJu6T5t/ffsK
X-Gm-Gg: AZFdTZcbFdUE0XcnARworBfYq119yqZgzPoTPXRwfoYzBeTtwMc164yydIUxwU02AAn
	PW1/OTE66RYnIs4zhF9UBhS9KoNuTKrfvByaD5xt+nur/nVSurm/ECLmLxqBKrbudT8URlEbYma
	ymkq2cTz/HYIule8QAgojbYkN9/4w2w3545mq6SBMvQ45iozA/d4NqWiTB7ihTSPJaD8DRZAbqS
	qFLpZEeR+D4i0VuRMs69mL6+DQY5PGZWPnKCtiRmCxu0x28371qUVXmpqfB/RF0MKBcfGrcUOop
	JWGoevtwd/QCS6IfOnQVfA6U9w0bRTrkiTCurM1wpIB+jAg9WNbnDtEjweL0EPebQ7+1nvY6OJR
	mjYPQLuO0z/VwnNN5Gvjrv1o+4e2AJtaFEtZcpGvahqEOGYRoCiJJr6/Q9upXCYZV4SKdk4eb87
	HCLpf1oOnJTzaEM6Zs/yrSGeld7tD/VW4aq5t+zvbPnIV59chioC692hQyGNZvnav9LiW+xg0xM
	u0lBLQEeWmcLt2dF4av5KWE7nk2QUctjaaYseM4km9HjvmZA4tqYKVcEDJvBUxizswGa5KfRzkh
	JpPs5aNjnldSRTd8tiWvHevGJmiA8Gy0MVmeM6zpbEwEpNnRWX/iN8O1CPt85ILg3rMXsHUypXk
	PgT5iyHVfcQ7XH5bnqBWxrkQwoeAankK5XCc3STETYQ==
X-Received: by 2002:a05:622a:7593:b0:55e:af3a:ff5f with SMTP id d75a77b69052e-55eaf3b033amr23689481cf.5.1797118335920;
        Sat, 12 Dec 2026 15:32:15 -0800 (PST)
Received: from p620.localdomain (modemcable175.9-80-70.mc.videotron.ca. [70.80.9.175])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9240795a514sm1458686d6.3.2026.12.12.15.32.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 15:32:15 -0800 (PST)
From: Alexis Cuglietta <alexis.cuglietta@gmail.com>
To: aiyengar1990@gmail.com
Cc: badhri@google.com,
	heikki.krogerus@linux.intel.com,
	gregkh@linuxfoundation.org,
	linux@roeck-us.net,
	heiko@sntech.de,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v3 1/2] usb: typec: tcpm: Don't cut a pending state delay short on a re-queue
Date: Sat, 12 Dec 2026 18:31:22 -0500
Message-ID: <20261212233122.2815174-1-alexis.cuglietta@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261126-tcpm-attach-reboot-v3-1-1c97dfa5024a@gmail.com>
References: <20261126-tcpm-attach-reboot-v3-1-1c97dfa5024a@gmail.com>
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

Hi Arun,

I independently reproduced the same TCPM timing issue on an
Orange Pi Zero 3W (Allwinner A733) connected to a UPERFECT
18.5-inch USB-C DisplayPort touchscreen monitor.

The display remained black after boot with the USB-C cable
connected, while unplugging and reconnecting the cable restored
normal operation.

During debugging, I observed the PORT_RESET to PORT_RESET_WAIT_OFF
transition taking only 8 us instead of the requested 100 ms.

I applied your v3 patch 1/2 without modification to the Orange Pi
vendor kernel based on Linux 6.6.98, without applying patch 2/2.

Results with patch 1/2 applied:

- 10/10 warm reboots and 5/5 cold boots with DRM connectivity
  and USB touchscreen enumeration.
- All 34 observed PORT_RESET delays respected the requested
  100 ms interval, ranging from 100.023 to 100.162 ms.
- 5/5 USB-C hotplug tests restored DP Alt Mode and HPD.

One hotplug test still resulted in a black display after two
USB-PD Hard Resets, despite subsequent recovery of PD negotiation,
DP Alt Mode and HPD. I am investigating this separately.

For completeness, the tested vendor kernel includes pre-existing
local driver and diagnostic changes, as well as Device Tree
changes including the self-powered property and a USB 2.0-only
PHY configuration. These were held constant for the before/after
comparison.

Regarding a possible stable backport, I also verified that the
patch applies cleanly to the official Linux 6.6.164 tree
(git apply --check, exit status 0).

While I have not runtime-tested the official 6.6.164 tree,
the successful tests on the 6.6.98-based vendor kernel provide
additional validation on an older kernel series and a different
SoC platform.

Tested-by: Alexis Cuglietta <alexis.cuglietta@gmail.com>

Thank you for your work on this issue.

Best regards,
Alexis
