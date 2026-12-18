Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797558366;
	b=y5aSPzjWO7yBCqdtM/1cNz1+StAEfHKRNxGnvmW8zMtH3BsDUKEEryQ04kD5IX5i9cBi
	 mR5n6BzuZgeNEpKTkYKD2r6sr9+Z2MGjyUaQ3Ly1oMveBTuwstsyAOLZyRmy05hOpxbTI
	 L1FrWFiRVYrgt9WoHbX2FXAm0fBpoS9W+XIYT2fSu8RpEVmAxCDaS18h1nz6d9IknDfCz
	 RiiiD6JVonVRBMBYjn/j3n9R+m92NEBN5DSmwXUZiBx6vfB7JbxhsroMd951TwPPOe4M0
	 Vnja2N74gZzWwFmJRU7Ay1EZNwlYsu2MX5faYz5rt69TaDK1A/PRMSKx8ks2TkwWtKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797558366;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bYpDtlgGMI+JZY6qkt5/flC6viJbLNXtXjWs0OLS7sg=;
	b=q8rX62WSFfuL3WC0LeWT7XLZKs/QFiQCA9UfrKAiy9FvbSUk56GG7JHg5G35eXh4OT66
	 OfmnfoIzYZTlr5vkLeuRDX8yY+nqlaDqBzH7o780uS1Q44UXVRTtK+INTQ4idQrtUzeFf
	 JaU+JlbrHyUc8C2b/pmkR/S1iScO+s4iCXdImXHgKfgYizJYdNgUSoAVs58O2W3wZbbZq
	 jRHFxM6QyCvL8xqTZzrZA2oWc5O13QDLwFmpGOWVx6V5tftGwGlVlcEtClt5ow8fB6Qo7
	 qjioY0ZEKumqyTeIhMhoOZYxSDHZqw8nBNe257lGHcTvZpWfSzHlgKaneq80AQOKSTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IwN9ZqXW;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE7E0606A31D
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 01:46:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE7E0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IwN9ZqXW
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38a456f1491so3953380eec.1
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 17:46:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797558365; x=1798163165; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bYpDtlgGMI+JZY6qkt5/flC6viJbLNXtXjWs0OLS7sg=;
        b=IwN9ZqXWbN/FacXBbwdOsdeJBiloJIJN1qDlkfw+Lk/Gz1oUa6Qhe0PDDYdWo69QTc
         dg1oAxaDX2KsPU1t4TLOsJ/N/+Abhi5aj9WhflhZw+I0LGec8HAKLNhMDsQunhwy2P0g
         wfQACZfBoGZ9umzABf1vVen8JA3dLvZFhxZ2UyHyrGNPJq4xRUywBrauXPTeOhPavXCg
         smao5pfIjzLcyeQpAsgUj9SWgkOlu+flpLURUJ6rUH7WgAjLY7MGcLRmYds5DbtHYK8R
         ij+haZgxLzRrxZWxKlwJrJsvCnxRI2p8EslG7eyxfovB+/IsR01/VeGdOqw/dwbOg3Vi
         gYFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797558365; x=1798163165;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bYpDtlgGMI+JZY6qkt5/flC6viJbLNXtXjWs0OLS7sg=;
        b=Nne4TeL64EokgJ54iMUFKMo+jeu1IbzF6BeW58m8tU9L8svMtB57Hm3TamE338ChDu
         HluQbSo2lGTvyQJz5NJ3K/8KFZV/unyPEQ0lLjdv9baDyaFavlqystxhy/fVPKsIRPFe
         lZj6gVfwryapJM3pFi964PKZOwe5Es1ll8FkXASa4JURoPsdmVYu9t+evrDiXcG6ju/9
         msifSJdGH8ybl0/C7SVkNEQjYOU5OoIKBBcmQWPtcuiXN2/takWVQNuM6fSgIJKD8th0
         oG3X0yls5pVj4BGeW/1siG1X3lp8raoQYXGZ/e+wf1L6ZO2V30KQm8xCbuCB0g2s2lEk
         emDg==
X-Forwarded-Encrypted: i=1; AL+hErHKxeBhuCfEqmn5hitS5/lShdwzozkzROqx5HgoaOioKfrgHEU4fKBeGAmKf1yNSvRUy0VlbAw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHCYJsikoHrxeZMu9gbcpRXgdBZVmjpaKNgrhdKnDNYznYydQDA
	0qE7vJq7CirKSl98g2hCk2PzHE1pK1Xx3GWfU10XCMi5nQTHUonDykO4
X-Gm-Gg: AZFdTZecH7/gqsfl5KuStcSZp2QUnMzl1L1nYpW5lOpzYtq+NzNoA53/fd7LGmxcByq
	RV+H+/OYR/5an/ZI0ECVVazmFGVhtKxtT3sCT6WTJCzuT18mJqQ7P09R1hk9QVYHXUg12jjk+7R
	DbeYjchZtJ1n1FSHLIVEvOrcnDMHxt4Bptcqgc5WZ+XxKGW127FjSynW3DDTmva3CGlgQ+fyaqR
	bvxZQKQcxwpT59G8rhb2trWQMCNc0qw/VHpHd4kMGLtVty+jhZNM//pdYRDvHZaO4Qsoj+O3mOE
	30dud6cjlz7GH/bQxM6NPyTZQzcBw9CsfB3X1ZRxfer7WlolFVEjamQA5Jx0hPHM835LmNwH7rz
	6yzRvqEqX9tnpiCWtf6bP8CGTPOSV5rVYYlv9OFntcblz7eO6eo3+Dg/8QVZd0qmA7efloUKAZD
	Sn0AKFcbfY3fUt4xLxhwpVA72mOlCKm0cQVqKWY0sFGh+W/EMYOGvdlQDUA2sXqPnwnbn3+YEeV
	AlP+ILxiLoJAAQZZNqX3rWxNIwPIAekvnX9o8Ip3UbSZSUvJvKhgdTmSQIuM1m0VHMtKRRgRkKt
	YdWsAudjNtwdGLrGxbEwsr8mbg/H8ljGtBXvWtIk7r8XYJAiR4t/KdnjKlXEXBSbNOrOATdg22e
	pIbNImOt+FseYiFK5D2N7iW5uvWxY68iNmppdUB1nKBE=
X-Received: by 2002:a05:7301:5f05:b0:387:6345:48b0 with SMTP id 5a478bee46e88-38a72669091mr5235559eec.31.1797558364751;
        Thu, 17 Dec 2026 17:46:04 -0800 (PST)
Received: from glass.grouse-hue.ts.net (c-24-6-210-195.hsd1.ca.comcast.net. [24.6.210.195])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a6622fc84sm11986322eec.23.2026.12.17.17.46.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 17:46:04 -0800 (PST)
From: Colin Miller <jearil@gmail.com>
To: superm1@kernel.org
Cc: acaringi@redhat.com,
	bhelgaas@google.com,
	gregkh@linuxfoundation.org,
	linux-pci@vger.kernel.org,
	linux-usb@vger.kernel.org,
	mathias.nyman@linux.intel.com,
	michal.pecio@gmail.com,
	niklas.neronin@linux.intel.com,
	philipp.plocke@delta4.net,
	rishabh.jain1198@gmail.com,
	regressions@lists.linux.dev,
	stable@vger.kernel.org
Subject: Re: [REGRESSION] xhci: poweroff warm-reboots on AMD B550/Cezanne since "usb: pci-quirks: always assert xHCI OS ownership"
Date: Thu, 17 Dec 2026 17:45:19 -0800
Message-ID: <20261218014519.33726-1-jearil@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <6162c0ea-22c8-423b-821a-ece4e3a1d809@kernel.org>
References: <6162c0ea-22c8-423b-821a-ece4e3a1d809@kernel.org>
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

On 12/17/26 16:38, Mario Limonciello wrote:
> OK so we still have a refcounting problem then.  But this is basically
> the direction I think we need to be looking to take this patch back in.
>
> We need devices in D3 at shutdown *somehow*.

Before this comes back, here is a problem with it that isn't about
shutdown: on AMD 800 Series chipset xHCI [1022:43fd], UVC webcams
stop receiving any frames while the system is running. Reverting
5550405351199 on top of 7.3.9 fixes it, so a fix that only changes
the shutdown path would leave this broken.

The camera enumerates and VIDIOC_STREAMON succeeds, but VIDIOC_DQBUF
keeps returning EAGAIN and no frame ever completes. With uvcvideo
trace=0xc98, the driver selects alt setting 8, allocates 5 URBs of
32x9216 bytes, and then logs nothing else. dmesg fills with about
1000 lines per attempt (stock 7.3.9, Razer Kiyo Pro on 0e:00.0):

  xhci_hcd 0000:0e:00.0: Event dma 0x00000000fe068670 for ep 2 status 13 not part of TD at 00000000fe068660 - 00000000fe068660
  xhci_hcd 0000:0e:00.0: Event dma 0x00000000fe068680 for ep 2 status 13 not part of TD at 00000000fe068660 - 00000000fe068660
  xhci_hcd 0000:0e:00.0: Event dma 0x00000000fe0686a0 for ep 2 status 13 not part of TD at 00000000fe068660 - 00000000fe068660

The same happens with a Logitech BRIO on the second chipset
controller, 10:00.0. Kiyo Pro: directly on a root port, 5000M.
BRIO: behind two hubs, 5000M.

Reproducer:

  ffmpeg -f v4l2 -input_format mjpeg -video_size 1920x1080 \
         -framerate 30 -i /dev/videoN -t 5 -f null -

Fedora 45 kernels, both cameras:

  7.3.6-300.fc45                        good: 140/144 frames, no errors
  7.3.8-300.fc45                        bad:  0 frames, error flood
  7.3.9-300.fc45                        bad:  0 frames, error flood
  7.3.9-300.fc45 + revert of 2d181665cb good: 140/144 frames, no errors
    (2d181665cb is the 7.3.7 backport of 5550405351199; my revert
    makes the same change as Mario's revert patch)

Fedora went from 7.3.6 straight to 7.3.8, and the backport is in
7.3.7. The revert kernel is Fedora's 7.3.9 source package rebuilt with
only that revert added, using the same config. On the revert kernel I
also ran 3 captures and 30 seconds of 1080p30 with no errors.

No boot logged "xHCI BIOS handoff failed", so HC BIOS Owned is
presumably already clear at handoff here, as on Philipp's machine. I
can't read USBLEGSUP/USBLEGCTLSTS from user space (lockdown under
Secure Boot), but I can run a debug patch that prints them.

I haven't tested whether it's the bit staying set, or the write at
handoff, that breaks streaming. Michal's set-then-restore variant, or
setting it only across suspend, would tell those apart. I'm happy to
test either for streaming.

One more observation, which I can't attribute: on the revert kernel,
the first Kiyo Pro capture after boot timed out on SET_CUR probe
control (-110). About 30 seconds later 0e:00.0 died ("xHCI host
controller not responding, assume dead"). After a PCI remove/rescan
and re-plugging the camera, it worked as above and hasn't happened
again. This camera is known for firmware hangs, so it may be
unrelated.

During all of these runs the kernel was
tainted (P, O) by the NVIDIA 620.85.02 module. I can retest untainted,
or with a vanilla or mainline build, if that would help.

Hardware: ASUS ROG STRIX X870E-E GAMING WIFI, BIOS 2004 (01/28/2026),
Ryzen 9 7950X.

  0e:00.0 USB controller [0c03]: AMD 800 Series Chipset USB 3.x XHCI Controller [1022:43fd] (rev 01)
  10:00.0 USB controller [0c03]: AMD 800 Series Chipset USB 3.x XHCI Controller [1022:43fd] (rev 01)

  $ cat /proc/version
  Linux version 7.3.9-300.camrevert.fc45.x86_64 (gcc (GCC) 16.2.1 20261029 (Red Hat 16.2.1-3), GNU ld version 2.47.20260726) #1 SMP PREEMPT_DYNAMIC Thu Dec 17 16:58:35 PST 2026
  $ hostnamectl | grep "Operating System"
  Operating System: Fedora Linux 45 (KDE Plasma Desktop Edition)
  $ uname -mi
  x86_64 unknown

I used an AI assistant (Claude) to help analyse the logs and draft
this mail. I ran every test above on my own machine, and the numbers
and log lines come from those runs.

Thanks,
~Colin
