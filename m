Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797623795;
	b=z+Rr9FS370K2qxUShHWujRO0fZjB5ko9bPES5a+UXgV6uq5hvIOXJQFskEyXtMYMpQ/w
	 TtazvY2INGcOiiHVJ3sRbDzTMQpWyuo1JyDDd4GdWtaTzCwzVlYFj/kPQAaa7QbbOlyTK
	 j0ed7NWcZ5bjywyK7xLyMgZeWWflwZ7bEcBHeBbifBYLS79BeR9IokFRblA70cvOFMTHK
	 +Weupin8pFeQ1dCj+K+E0wOOlyopwcwhyv7803cDlD1zZPuAqKNgpYrPxqR8hyBTBbMTf
	 NF+1za7ld6o4EIW4Y81mY/zVSYln4tzUfUvwibhywosKhyCEc3A/zz+iL6w4/xkoc1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797623795;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+qkMgGWdqyH8btZ1+aMp4kObpE/U/GGnvWGV3yzeZXg=;
	b=uRt04c3Z/NJjh6wN9dxqjlfLj/yr3nOTzJaTm/Sf+u/XFqiNBV2VBcEdcsh5VvlrGroO
	 nuIgCC/DkLFmfZiYqRP6BSCjRp7X96XYD/y0M0sRz925hgpNH+fzAp21XfNhemfwkvMiX
	 /b4HHygxsFOLhAqe1sax/RfCWj3V5b98plEgkqz70D8eYsVxWtLXe18eK0cccmJ5LKxQJ
	 rQSQcJhdN0+2bB6VUMBe3DPwShCkQ6vEmPTwbIyHg6i3JcPjijV8ai0UHinETg3tPoMWQ
	 0x6buyVaRP7n26fDAr13sbBa6rNdQVgU+n/j5NOB8zgMNBSAr8vzX6tjZeAzF3zUroA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h0WyLczX;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EC53606A32E
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 19:56:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4EC53606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h0WyLczX
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38a2a394335so2985440eec.1
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 11:56:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797623794; x=1798228594; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+qkMgGWdqyH8btZ1+aMp4kObpE/U/GGnvWGV3yzeZXg=;
        b=h0WyLczXtXdAMgjG/9c3rtFuPdlr1aQiOqX78olsipCmyRNLvCbiL9BLDzvcbAb1DE
         W67XrWjTtEwouJUqMue7mhOUe45da4pib+fauw9xnMazT84IITLVASu/eluoeJK0uVub
         aIZrRvtIJ+qStd5XMX3zknCZcDEhf3ZeMdQNrFJoWIxD1ZeGT2+zj1i3RNrV//xOYONA
         IMrhhswt37NC7RCGQJ6JGkbHHBmExKSfg9UMX3FeuUfrKm73bx9H0OVtwmRXHZj54f9q
         lcb6uNr03MpJe/rp5o1fbnT5S8K35qcILzGJmt3w1BtUpRAZTar+hM28uIyJrq5ubWB4
         c+wQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797623794; x=1798228594;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+qkMgGWdqyH8btZ1+aMp4kObpE/U/GGnvWGV3yzeZXg=;
        b=A2XyTRPatZa/WAtY0Zz9WXW2zM4FaGQUe8Y4U+G/mFHbBFNasSsVnaUGLnW5iOVa31
         Uu6U1m6HLtDansB2d5lpVLoCgYdbciKmoSZoc0YVWc5QrGz9kq5Pgmh0/AUF61Vxui7z
         1sqiuA1F75daZYK0+oHaN5AZADVayCJ1R3D7tRGhtM15WxPdW90mwCB4VIBZBKv5ppWv
         mNazwNpmWEZemGPKBIEPv41+CzLvImLXw183Jv9wbUxemsZxYbCKbtm38EkcxsYTXy0z
         KBZCH+QZQFfCEPI2C2NXNz3twNnp06N2bRvk8eU5ztrQnMJ9HFdTTqoBPc8OzeOvNP48
         jDYw==
X-Forwarded-Encrypted: i=1; AL+hErEItVxC/P7e3DL59DwVCzRsI2PFHr+4TJSQr8Y2fK+vErZ6zkrcLAlmYHk7E4tlCFWTX5LI5yw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGR8h7spttd2qyeuQjo5QaOvvpCjeqKaIM8RABZjQm5x+XrWIAK
	a63HJxUTEvOtuTyVx0kld+Nxb5Q0rJWgjBVlwUGk1WNEbaNXDiPxhP1H
X-Gm-Gg: AZFdTZdv5lBBrcA9UP8qVPIAnXqu0q0MOHCM22+o+hzfTpodUEJw12Ybgu+g8sqEows
	lPqB3Aw5bga2TqCauS2AFzlacrP6NR+gmu8k0xUqhtlSVd9/P9Ps0SKPlqfAD3SZq6rjbYMaPLN
	baLDZw8zvG9EXFfOgF8hHhDCd/4RR9xt70hIHsQFKrfLXWgg+01Q5v6wq2U1WWDxn7q2l8m7NZb
	19z67pWlo9tsSOWyAlg28YytuMvkADQcGs1/+xUxizDhT+nkMbBBxyfuo4q6we/uU+dVjN7NinN
	onmtm2043lQl+K4JIScDssexDBISGLRgRoz7WDR8XsjAi6AuboAd/8WFTync0xhU7je7ED8Bwvl
	/QYR04lCBf/NVwiDjRglDqKHVpM0ecUPl89iZ7yifaYHZkVVXa5jiL5dnd5cu1z1BGOwZGsB3jb
	M7teAJsqifY70FqR/w5eUj5x016ZQNE5rALZRDZ7DhDu7Bo7J6uwWIi0Pm5LHIV52/3GWMBtG8G
	e7TC75isNeLESqBQwpaSyKxEyPbKp/jQ+2bMP7+aWzfQ8gP0rwfi2AcnkxXY6RBbgQPXAXYSo/3
	cM21/ygkmsxXXnjgHCubOtzfUENyrDMftSg1KzN9Wv1HntaEFmStjzz8dh7Ht41kWOm+0mtX431
	VcPNO7r+qC7ESjqwdNxM3Vw==
X-Received: by 2002:a05:7301:4181:b0:386:c6e4:5732 with SMTP id 5a478bee46e88-38a7222313amr9489118eec.3.1797623794017;
        Fri, 18 Dec 2026 11:56:34 -0800 (PST)
Received: from glass.grouse-hue.ts.net (c-24-6-210-195.hsd1.ca.comcast.net. [24.6.210.195])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841c23f6sm29655788c88.11.2026.12.18.11.56.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 11:56:33 -0800 (PST)
From: Colin Miller <jearil@gmail.com>
To: michal.pecio@gmail.com
Cc: superm1@kernel.org,
	philipp.plocke@delta4.net,
	acaringi@redhat.com,
	bhelgaas@google.com,
	gregkh@linuxfoundation.org,
	linux-pci@vger.kernel.org,
	linux-usb@vger.kernel.org,
	mathias.nyman@linux.intel.com,
	niklas.neronin@linux.intel.com,
	rishabh.jain1198@gmail.com,
	regressions@lists.linux.dev,
	stable@vger.kernel.org
Subject: Re: [REGRESSION] xhci: poweroff warm-reboots on AMD B550/Cezanne since "usb: pci-quirks: always assert xHCI OS ownership"
Date: Fri, 18 Dec 2026 11:56:29 -0800
Message-ID: <20261218195629.18104-1-jearil@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261218193937.0d289b7b.michal.pecio@gmail.com>
References: <6162c0ea-22c8-423b-821a-ece4e3a1d809@kernel.org> <20261218014519.33726-1-jearil@gmail.com> <20261218153922.7c9ce73c.michal.pecio@gmail.com> <20261218193937.0d289b7b.michal.pecio@gmail.com>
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

On Fri, 18 Dec 2026 19:39:37 +0100, Michal Pecio wrote:
> [    1.323657] pci 0000:02:00.0: USBLEGSUP 00000801
> [    1.323659] pci 0000:02:00.0: USBLEGCTLSTS c0000000
[...]
> I have utterly no idea why 800 chipsets don't display this symptom,
> until OS-owned is set and then they do.

My 800 chipset controllers read exactly the same values as your
ASMedia chips. I tested your set-on-suspend/clear-on-resume patch,
and it looks like the bit does not have to stay set. Having it set
across one S3 cycle is enough, and clearing it on resume does not
undo the damage. Details below.

Setup: 7.3.9 (Fedora config) + revert of 2d181665cb + your patch from
<20261217181101.62faeb4e.michal.pecio@gmail.com>, which applied with
small offsets. I also added two dev_info() lines in
quirk_usb_handoff_xhci(): one right after the first USBLEGSUP read,
and one after the SMI-disable write.

Handoff at boot, same on every boot:

  pci 0000:0e:00.0: dbg handoff start: USBLEGSUP 00000801 USBLEGCTLSTS c0000000
  pci 0000:0e:00.0: dbg handoff done: USBLEGSUP 00000801 USBLEGCTLSTS 00000000
  pci 0000:10:00.0: dbg handoff start: USBLEGSUP 00000801 USBLEGCTLSTS c0000000
  pci 0000:10:00.0: dbg handoff done: USBLEGSUP 00000801 USBLEGCTLSTS 00000000
  pci 0000:78:00.0: dbg handoff start: USBLEGSUP 00000801 USBLEGCTLSTS c0000000
  pci 0000:78:00.0: dbg handoff done: USBLEGSUP 00000801 USBLEGCTLSTS 00000000
  pci 0000:7a:00.3: dbg handoff start: USBLEGSUP 00000401 USBLEGCTLSTS c0000000
  pci 0000:7a:00.3: dbg handoff done: USBLEGSUP 00000401 USBLEGCTLSTS 00000000
  pci 0000:7a:00.4: dbg handoff start: USBLEGSUP 00000401 USBLEGCTLSTS c0000000
  pci 0000:7a:00.4: dbg handoff done: USBLEGSUP 00000401 USBLEGCTLSTS 00000000
  pci 0000:7b:00.0: dbg handoff start: USBLEGSUP 00000401 USBLEGCTLSTS c0000000
  pci 0000:7b:00.0: dbg handoff done: USBLEGSUP 00000401 USBLEGCTLSTS 00000000

0e/10 are the 800 chipset [1022:43fd], 78 is an ASM4242, and
7a.3/7a.4/7b are the CPU's xHCIs. HC BIOS Owned and HC OS Owned are
both clear, and none of the SMI enable bits are set, so the BIOS has
not enabled any SMIs here either.

With your patch, both cameras stream normally after a fresh boot,
with no "not part of TD" errors.

S3 cycles, each from a cold power-off, with the same ffmpeg command
as before (5 s of 1080p30 MJPEG, two captures per camera after
resume). "OK" means both captures delivered frames for the full 5 s
with no xHCI errors.

                              Kiyo Pro (0e)       BRIO (10)
  your patch, run 1           OK                  0 frames, flood
  your patch, run 2           0 frames, flood     0 frames, flood
  revert only, no bit writes  OK                  OK

Before run 2 and the revert-only run, both cameras streamed normally
on the same boot. Before run 1 I didn't capture on that boot, only on
the previous boot of the same kernel. In the revert-only run, 0e:00.0
had died once (see below) and been PCI removed/rescanned, and the Kiyo
Pro replugged, before the pre-suspend captures.

"Flood" means the original symptom: "Event dma ... for ep 2 status
13 not part of TD" (299 lines on 10:00.0 in run 1; 434 on 0e:00.0 and
306 on 10:00.0 in run 2), and ffmpeg blocked until it was killed.

Your patch's prints show the bit set during suspend and clear again
after resume, so the bit was clear while the cameras were failing
(run 2):

  xhci_hcd 0000:0e:00.0: suspend USBLEGSUP 00000801
  xhci_hcd 0000:0e:00.0: suspend USBLEGSUP 01000801
  xhci_hcd 0000:10:00.0: suspend USBLEGSUP 00000801
  xhci_hcd 0000:10:00.0: suspend USBLEGSUP 01000801
  ACPI: PM: Preparing to enter system sleep state S3
  ACPI: PM: Waking up from system sleep state S3
  xhci_hcd 0000:10:00.0: resume USBLEGSUP 01000801
  xhci_hcd 0000:10:00.0: resume USBLEGSUP 00000801
  xhci_hcd 0000:0e:00.0: resume USBLEGSUP 01000801
  xhci_hcd 0000:0e:00.0: resume USBLEGSUP 00000801

So on these controllers, setting OS Owned seems to latch something
that clearing the bit does not undo. I haven't tested whether a PCI
remove/rescan of the controller clears it again. I can try that if it
would help.

A side note on the patch: xhci_suspend() also runs for runtime
suspend. The CPU xHCIs here have power/control=auto, so they set and
clear the bit every time they idle, including during boot. The
chipset controllers have power/control=on, so only system suspend
reaches them.

Your other questions:

> Are these controllers functioning normally except for USB 3.0
> cameras?

Yes. Keyboards, hubs, USB audio, storage, Bluetooth and a printer on
both controllers show no xHCI errors on the bad kernels. The flood is
only ever on the cameras' isochronous endpoint (ep 2).

> Did you see logs about quirk_usb_early_handoff taking long time?

No, not on any boot.

> ASMedia controllers are flakey like that, probably unrelated. But if
> you still have a log of that glitch, please post it.

It happened again today, on the revert-only kernel after a cold
power-off. It was the first Kiyo Pro capture after boot again, and
again about 55 s between the probe timeout and the controller dying:

  [  155.254023] uvcvideo 2-5:1.1: Failed to set UVC probe control : -110 (exp. 26).
  [  209.880709] xhci_hcd 0000:0e:00.0: Abort failed to stop command ring: -110
  [  209.881277] xhci_hcd 0000:0e:00.0: xHCI host controller not responding, assume dead
  [  209.881581] xhci_hcd 0000:0e:00.0: HC died; cleaning up
  [  209.881745] xhci_hcd 0000:0e:00.0: Timeout while waiting for setup device command

The first time (yesterday) it was 167.5 s -> 199.7 s, with the same
messages. Both times the controller came back after a PCI
remove/rescan, but the Kiyo Pro had to be replugged. It has happened
twice in two cold boots on the revert-only kernel. It did not happen
in two cold boots with your patch, where the first Kiyo capture was
either slow (9 frames in 14 s) or fine. That may just be chance. I
have full logs of both if you want them.

I used an AI assistant (Claude) to help analyse the logs and draft
this mail. I ran every test above on my own machine, and the numbers
and log lines come from those runs.

Thanks,
~Colin
