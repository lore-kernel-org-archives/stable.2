Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796975422;
	b=W6ViFsa7tdPGUslL8ii/OhjCWxIVbSMUZ9OPddyOkDATI/Bf3b/0lzN37/MUXOriTwKg
	 kJNlJgv3T0MxU13rLWQL+a7lPVWg6A0nTqJSbf1NflYJVm+JeHrZu/h2TiiwbU9LGiv7G
	 wCvUMEXQh+1VFYfT8LExhC1FVs7Xuewv+VKyVlWwnaI7vJaL2YTyfWLkgXaNZg+iwhIrU
	 Q6AEUcdzre33Zrl2OXqvtaR/s+izj+R3RbNXvPGO3vpWIh6UiTpuTdQDkFt0CJX/PeiEY
	 rroW5ODC7+TFehJxeuWXA+W0GQ38ZbCI9jD3zNuXi6gh4Ftz+b+86xtBSBSF0HbZ2Rw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796975422;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:MIME-Version:
	 From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=YZ+XvA3BshbVvCEr+e0ji9TRb9k0ivwr2+4bVz97hMc=;
	b=HIDKp9w6ZfA8lZiUwDwUiSs2bUre2hxzQkNPyJzO4fShu7psr0zOjQtPohHyrmif5T7w
	 qVPYeDDyX6RduNyEgupSfdQ7fETdJmJQdlMoGth6uA45R8PcB5fKnKCLOBsXC1yduT0r4
	 Df6gxeAyaRXYW56BRhtcSC5dOYFz8xeBC8IPOhwFDxG2d6M4CWv92bwJ46FuRifiUt2Ha
	 gfUstumYjwgZ2QXA57UdHrUFRud9wkXPgCD9C6mzwY3Elmrcq+SGxuJv9gVN9+aYfHSkP
	 p2e+kAP+o0HE6YopgimJnx1OG42frjMkl64oWldyaoIpy52Miz2LPrl78PBpDbe+csA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AwcGT9wg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.46
Received: from mail-oa1-f46.google.com (mail-oa1-f46.google.com [209.85.160.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7090E606A31A
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 07:50:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7090E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AwcGT9wg
Received: by mail-oa1-f46.google.com with SMTP id 586e51a60fabf-4adf4431ca0so107703fac.2
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 23:50:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796975421; cv=none;
        d=google.com; s=arc-20260327;
        b=S6EjEj6C6C2njXF4uDy5zCFc9LVN2HCsXKDaKkYo7tFlvGRgwDfHbkneoxXdnZNEV1
         XmF8ozhhpPVIRoSvUfWLq96aszRlbGUEMR+pGaOenhowPEBOKqMwbYjVf/2TGXg0zEzi
         r1epnoQfSeZGH1bm8hY2UFy0nBm+X8k6Y4lFYsOWXf+e5avsgK7kUFAEE6RyD8sd4UMX
         lXSUxPp+fZKbI2SOqSIb8fEFembuQ9eOEzhun6uYzbgkaq8kE69gCrR0YklUqLdsCybi
         CPRy8Te5x1Dv3eaQASChNSEa5FB9Y1A68tJRipsUwYy5nqX/ZP6dZgLxJIy8QNSmvm40
         0CzQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=YZ+XvA3BshbVvCEr+e0ji9TRb9k0ivwr2+4bVz97hMc=;
        fh=AN/RcE9kkJoWxPmJjBTPEXqrBnYpjKrM8RdBlbHxg4s=;
        b=q8Gz+1LoyZtLTlQrZSH/cqjQMsTPBTdSA8CJXI2aUMOQ7l96o+HiHVAdTxD0Xloffv
         KhnZREbgwl+Rs79QbHvCfcfe8D/GKUCB06EJDdIGcBidKFYNlsQDgO3nXy+6onHdFJae
         ExKqEmAFq1Feyb7QQ5dI5H7iaIAvSu+/c2ZDE0xxKWRS2WPLVfIf2tdl6t01h1+c/K4s
         3PFJLBsEZrW0n4jcT/dWujElvZorNlB+DUhoJTNvO9CXEKW3ueuCMxSwkh2JcHBx1guu
         JJYq6y2PVZ/QQV1LqFphY//raly3dDdpFvLD11UT608PDVX2LpZceU0eADFs9lsepfAU
         v+Ag==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796975421; x=1797580221; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YZ+XvA3BshbVvCEr+e0ji9TRb9k0ivwr2+4bVz97hMc=;
        b=AwcGT9wgfyTvjaieZbjruA5r2qDNLhRB8DLDseNkFIABKlZ1F1iMmOmWf/VfVifMTm
         UXRC4aNS30K4klD67qnoZYR6xca6qI2rl8SukiNTSEOSj6SduS9ZmXRZJPTY/B4d7W7e
         4bR3ySY2ButnA4UYDrEOoHn7H1o2tS7SUxAOrIPlvohaVBJAxjkj4vnB0YFZ22q4QuBL
         hVPWpv5F2LYas5yHftVNlQ8QuF+fu2PyiIJ5wO6PuWf8HQ6mjhndRuxq2zQeHFioAvSn
         29p9oJ7GC5eGUC1x1mdwU6nKXG27+rb7iRl4KthKd5c9yq5n+p95/x4EU4Sbjv/s0Co6
         y0cA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796975421; x=1797580221;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=YZ+XvA3BshbVvCEr+e0ji9TRb9k0ivwr2+4bVz97hMc=;
        b=tSCgu2FJPMNvZfpbnUuoGIBpiTciCpphaH65HRZwTLuFf/c/R7ZL5+hugldvYyJkeg
         Jdq88O1/3CFRtQrJebRWs3GCZBzQ9Dj5+J17qbqA5iuQnoT1Oei4tn9jydDsRlRdiQls
         S6l0xzGhd3eBozUuO/1dokzLLki7IYD/Ff4KPulAOjkaC589pxdiuGiYRnXSuqr+I+rY
         IvwUZUDIindy+J4FXsi5NCCYjWrgT84Sa34BpluPp9R14iG4TpcrJc1FbeCFoaWu32TI
         q61RDvGP7TUK0vrhMmH7UUKX777YqcB/bVPyLQcaoJF2mn+H2u4TAcTnSmYSP9xwa2FJ
         BlmA==
X-Gm-Message-State: APuU4Z/UMG1RNbHfp/nrYJZ6p33h9g1YdH5FLLwaYCihEDxuF9OoV/Ya
	lY5etMzs0wmPA2763jFQsm1kGkRsJCJf9K4MmcVXzwDVwq8jFQrl6vUag14ldIVbBQLL5PHAe9t
	6Kd1J2vUg+mmjg5HDCxD/ShjUj8BgQIQ=
X-Gm-Gg: AZFdTZd/OyE+p15Tyt5/0yLi6aykXKxm70U6kqiFuz1Uo+bUBHwidDZ1nCrGR+J51Ej
	iqH/DRTFekQZfAt21LRFM6R9D7oOXe6z3nnNCbmuKvTCrJwXSM+XbVrSO2+MB2sDg622S4pF7ji
	EiSQTGptW+GvLn57boMJTAHJthFMUXh3oad9a1+fIiNHM1PMDWCz+NcZfHPzF446oKd1TdbRNo9
	VMLRGW4P6wJzFGEw/e+eqsRKl2N+3e+Npu24JwtlMNwMLRGfLwyiI/ZOh4Jp/koOUfx0BEj9DC5
	wZCa2qVJpzq9qxOX1IhHl1pnzFkrNkTS9fWx3EnvtwvuCoqyIpYsCppfuKM3XpnX26Ft4AUNnsX
	qtas2G8XhI763MOlujRN4ahxEFd1KVjeyjDvx81tv01Rsv9QRlJKjVhDG
X-Received: by 2002:a05:6871:54b:b0:4fa:7a88:27b2 with SMTP id
 586e51a60fabf-4fac61055d0mr1596544fac.60.1796975421412; Thu, 10 Dec 2026
 23:50:21 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Fri, 11 Dec 2026 02:50:19 -0500
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Fri, 11 Dec 2026 01:49:38 -0600
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Antoine Leung <leungantoine@gmail.com>
Date: Fri, 11 Dec 2026 02:50:19 -0500
X-Gm-Features: Aa3M54r6bGqjFcBebniNUfRFxi-gfXWAPktXa3Ao6osLA0Yom8P8ebB_6-Bdssg
Message-ID: <CALwWL8V4ttU5127i8RnjnFcP9dAgSCFrEL1462pHq_P4nf8TRw@mail.gmail.com>
Subject: [REGRESSION] Sony VAIO SVP13215PXB hangs at xHCI handoff on 6.18.67
To: Mathias Nyman <mathias.nyman@intel.com>, linux-usb@vger.kernel.org
Cc: stable@vger.kernel.org, regressions@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

Hi,

A Sony VAIO Pro 13 (SVP13215PXB) hangs during a cold boot from its
internal SSD with Arch 6.18.67-1-lts. Arch 6.18.65-1-lts cold-boots
on the same machine.

  BIOS          AMI R1021V7 (2013-08-08), x86-64 UEFI
  USB           0000:00:14.0 Intel 8 Series xHCI [8086:9c31] rev 04
  Subsystem     Sony [104d:90b6]

Both LTS boot entries used systemd-boot, separate kernel and initramfs
images, and the same kernel arguments. Both initramfs images were built
without the mkinitcpio kms hook. The trace arguments were

  ignore_loglevel efi=debug earlycon=efifb initcall_debug keep_bootcon

On 6.18.67 the screen stopped at these lines, before mounting root.

  [23.147164] calling  pci_apply_final_quirks+0x0/0x140 @ 1
  [23.167759] pci 0000:00:14.0: calling  quirk_usb_early_handoff+0x0/0x7a0 @ 1

On 6.18.65 the saved kernel log shows the same PCI fixup returning and
xHCI registering its buses. The machine then reaches login.

  [53.059351] pci 0000:00:14.0: calling  quirk_usb_early_handoff+0x0/0x7f0 @ 1
  [53.060053] initcall pci_apply_final_quirks+0x0/0x140 returned 0
after 103361 usecs
  [53.072092] xhci_hcd 0000:00:14.0: new USB bus registered, assigned
bus number 2

Arch 7.3.8-arch1-1 also hangs with separate kernel and initramfs files.
Arch 7.3.6-arch1-2 boots the same SSD. The trace above is from LTS.

The suspect is upstream commit 555040535119 ("usb: pci-quirks: always
assert xHCI OS ownership"), backported to 6.18.66 as fc92d5c22a91 and
7.3.7 as 2d181665cbb9. The evidence so far is from the released Arch
kernels. A single-commit revert would help confirm the cause.

#regzbot introduced: v6.18.65..v6.18.67

Thanks,
Antoine
