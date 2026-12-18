Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797604757;
	b=bWnb9STNyhsc2dOvwYtveGIE19h6nADHKs8awFepGq7x+cK+xTvgaRDV1FKMSjJwPiZQ
	 H+Z3skiWbtczUhI/vFxXvMqfWuZfHi/7Wmq1oZNI2xq/nW0mZ/XumpkKpIGOcF/A9yay6
	 qQosovpnaIOE1JceE7c7jU/zbS0IgwhOIVMmBk5lX0OEHOJIM71sBqvwIkkVDXfvFVrYW
	 sSS9F0OapMox075WaBvdaLZ/wegnmE07qh71RePvG0OGzHG8jsqpWyO+T9zq8rZpuuPie
	 KIq9CsGU+coxQod2NLKoSXqdZNHmQ5br+pIKA4rpJA3IXqRLPh5qVQwgMPyeeP/moMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797604757;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=c7r4CP90tn0an55WsQUEyCCHSfhdJ1X4MT6brk5PWrM=;
	b=zE17StZ89rr+GaKtOMUH5GhsICXObfD9VvL5FIvqzRKnyampdH0kptQy85ez60CneOIB
	 ayfGCCIYewN/5six8/UZ+PRsMm2fGhUpgn2mtEnHlLCeIokU0xMXe24qUsPnWGTpTs3ZD
	 kGM/rRsMURPzyTJnQDs5Zy9DpkizIG12TCrixj/NwLxmbtgSGC+ghFjOnd8IKiyn03Uuw
	 wfXFLFQEsQLdTjBai4oDLVMAPDE5qS0rs8y4oN/O2neXdFcsuZynaZRxOBnl6Q9/3GFT9
	 ASl9LA3kEWp/Wq0teNngMvpN7W5ULInm/WNVlIZG9rVVbs87QPYFwc0Wr2w9cLt3zlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GGZkhbdf;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEF48606A32D
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 14:39:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AEF48606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GGZkhbdf
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bc1bb3e785so10562815e9.1
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 06:39:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797604755; x=1798209555; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=c7r4CP90tn0an55WsQUEyCCHSfhdJ1X4MT6brk5PWrM=;
        b=GGZkhbdfXsnuTNBIWDkKXY1erb+M7q6TyITWALQl+Q0pUV/vSNqCWAMb6iPkoj4Uca
         rUz5FbCQU2J1OGxOyopW1RfBdR+AxsxYqnJh9PCcm+9jNw4u9/dpAn/2EbggeQxsPu4Y
         9jnNBGAzpF3TT8kzDzYaVlVluD0+Gut3oTkDfFrgRVqzKGxMS2v5/ChCIduvoc87VIAD
         tlDTbDzXySVuFOwJZ3bg2PJX/Pho6J87DyluJzmek20n3y1lN84S8CFAT2QAWEFlmHC8
         b4zSlO6v+/QM9Y2PrRXQfl3nhXbLdym2GklYJ9xM2nsfn+Twjy9UbSYEtUbOqySu5sNd
         mKCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797604755; x=1798209555;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=c7r4CP90tn0an55WsQUEyCCHSfhdJ1X4MT6brk5PWrM=;
        b=WxxLliTKxMcWDouzmPc1C8g2iDeP3wbm/DykIiUCDA+PqJg8nNrVOZgey/rUZxzkXl
         L/0Z1VhNkC3gk7AMS09zOlH7P50e7PECkMj6+AGMDNtwupA6mNyzvpqIngGt9mvgR06q
         EdcUrXuLocwKZACQFbJjbn1e2s0zU0KeQXlXemIERfG9SxKPDdAkXs/gUyrvFAYB2dwx
         18z8F4CR9JubLUZXIOqkBTVkFkziFxD7pVwG30o9CoYn5/lWoNV75Ia+JKEUe+x8ka43
         IWI3m1wISgH3nlpimOGYkDk0zfG/qjAVh1f9de7Bfn9Klc6RunuWpFROc51odlRxSGFJ
         EixA==
X-Forwarded-Encrypted: i=1; AL+hErEnKZ3H7NRHLWXHRi+fOWCa52PasjlSTNAt2vpHBfK6NIPecwKcsCwaGAaPym+YB875uOgpkT8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHRFEafHNTlFtdNdG3vSszPaoiKfjjVtdOATrETfTJpepZaeo2z
	/dpEzttOeRWxCV3sc0yLzYZw/KZCUmM3Dag3KnRPlHdJcYZyRO2pmsWs
X-Gm-Gg: AZFdTZfGS06ig2ncfwhFNLCn9fGUsvRpf9s4Rd2tEic7LR00Y19Rj0ce8CowcULLDmc
	CjaYMsLZot7L5qQS0xyf+pgmGiO4JTUWcj4J9BYxEhVr9EI1Qe2ZeL5yDMhaqQ20tmWdHajH1Uf
	kklXdJ6fuAe3SZQWw5KXghTVFEvaktTtqp1+lK5sh4o4XuQrxHXmssowIZYS4Exg4si0GjpzRd0
	Q5du1Xjpx3pPjr7bjPg0Zx80dcuhAC6BRhDDjBd3wfDF+3ZVykluijiUEvzISuImqW8/8/nGPHB
	5v7MEhO3mOPKIWn4Dabd6MxPQhDwOHmWvOYzJS1ssqmRS/BPeVUzZBvr+mMGqwMDMRK5MTz+RCN
	Y2Lcm5G6nE74JPc9xQOXoEYxMGGc6P8ebDVzHcJ+naFeTutmn7jqHJ7yr5aleOLHRepwTv4frLd
	Vt5Ld0p7IqAZW2JhB1PHeQyQf6JOKl0+N0gW1sweJug8AtejaBL+IPGtPkYGc+YK3BjZu9Z7o5i
	t7ModtMrlRQ6Edu41KITGmQO4T95q9mTpobmQ/BAl5beF7DzoNzSgFEzXS+wU5mrxcaILzqSgYC
	qnmsdnkvvWMhXg3ZgJ/QraAD6qsSTRA7CpRyRelmtspQIdyyPQlOX278+Q==
X-Received: by 2002:a05:600c:8b32:b0:4bb:6847:791f with SMTP id 5b1f17b1804b1-4bda5f440f0mr41675125e9.7.1797604754770;
        Fri, 18 Dec 2026 06:39:14 -0800 (PST)
Received: from foxbook (bff8.neoplus.adsl.tpnet.pl. [83.28.43.8])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda84c0980sm15139965e9.1.2026.12.18.06.39.13
        (version=TLS1_2 cipher=AES128-SHA bits=128/128);
        Fri, 18 Dec 2026 06:39:14 -0800 (PST)
Date: Fri, 18 Dec 2026 15:39:22 +0100
From: Michal Pecio <michal.pecio@gmail.com>
To: Colin Miller <jearil@gmail.com>
Cc: superm1@kernel.org, acaringi@redhat.com, bhelgaas@google.com,
 gregkh@linuxfoundation.org, linux-pci@vger.kernel.org,
 linux-usb@vger.kernel.org, mathias.nyman@linux.intel.com,
 niklas.neronin@linux.intel.com, philipp.plocke@delta4.net,
 rishabh.jain1198@gmail.com, regressions@lists.linux.dev,
 stable@vger.kernel.org
Subject: Re: [REGRESSION] xhci: poweroff warm-reboots on AMD B550/Cezanne
 since "usb: pci-quirks: always assert xHCI OS ownership"
Message-ID: <20261218153922.7c9ce73c.michal.pecio@gmail.com>
In-Reply-To: <20261218014519.33726-1-jearil@gmail.com>
References: <6162c0ea-22c8-423b-821a-ece4e3a1d809@kernel.org>
	<20261218014519.33726-1-jearil@gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Thu, 17 Dec 2026 17:45:19 -0800, Colin Miller wrote:
> Before this comes back, here is a problem with it that isn't about
> shutdown: on AMD 800 Series chipset xHCI [1022:43fd], UVC webcams
> stop receiving any frames while the system is running. Reverting
> 5550405351199 on top of 7.3.9 fixes it, so a fix that only changes
> the shutdown path would leave this broken.

Hi,

This is absolutely bizarre, OS-owned bit was never supposed to have
any effect on transfers. Are these controllers functioning normally
except for USB 3.0 cameras?

If 5550405351199 has any effect on your system, it means that the bit
is initially clear and we set it. Could you check what happens if the
bit is cleared again after setting it during suspend? We want this bit
to be set *at least* during suspend on some AMD systems.

If possible, please try this alternative patch on top of the revert:
https://lore.kernel.org/linux-usb/20261217181101.62faeb4e.michal.pecio@gmail.com/

Will the cemare still work after a suspend cycle?

> The camera enumerates and VIDIOC_STREAMON succeeds, but VIDIOC_DQBUF
> keeps returning EAGAIN and no frame ever completes. With uvcvideo
> trace=0xc98, the driver selects alt setting 8, allocates 5 URBs of
> 32x9216 bytes, and then logs nothing else. dmesg fills with about
> 1000 lines per attempt (stock 7.3.9, Razer Kiyo Pro on 0e:00.0):
> 
>   xhci_hcd 0000:0e:00.0: Event dma 0x00000000fe068670 for ep 2 status 13 not part of TD at 00000000fe068660 - 00000000fe068660
>   xhci_hcd 0000:0e:00.0: Event dma 0x00000000fe068680 for ep 2 status 13 not part of TD at 00000000fe068660 - 00000000fe068660
>   xhci_hcd 0000:0e:00.0: Event dma 0x00000000fe0686a0 for ep 2 status 13 not part of TD at 00000000fe068660 - 00000000fe068660
> 
> The same happens with a Logitech BRIO on the second chipset
> controller, 10:00.0. Kiyo Pro: directly on a root port, 5000M.
> BRIO: behind two hubs, 5000M.

This looks like a known bug of ASMedia controllers, discussed here:
https://lore.kernel.org/linux-usb/179751008263.7.15277554674109182992.1869300770@yasunobu.dev/T/#m46b22cd10fd593d3389cac5536aaf18e15b45a53

I'm shocked that it would have anything to do with USBLEGSUP.

A quick test shows that clearing the bit on my ASM3142 and ASM3242
doesn't solve the problem (the bit is already set by BIOS). I will
later retest in an old machine whose BIOS lacks xHCI support.

> No boot logged "xHCI BIOS handoff failed", so HC BIOS Owned is
> presumably already clear at handoff here, as on Philipp's machine.
> I can't read USBLEGSUP/USBLEGCTLSTS from user space (lockdown under
> Secure Boot), but I can run a debug patch that prints them.

That could potentially be useful to know.

Has the BIOS enabled SMI on ownership request, or is it purely xHCI
chip firmware madness?

Did you see logs about quirk_usb_early_handoff taking long time?

> One more observation, which I can't attribute: on the revert kernel,
> the first Kiyo Pro capture after boot timed out on SET_CUR probe
> control (-110). About 30 seconds later 0e:00.0 died ("xHCI host
> controller not responding, assume dead"). After a PCI remove/rescan
> and re-plugging the camera, it worked as above and hasn't happened
> again. This camera is known for firmware hangs, so it may be
> unrelated.

ASMedia controllers are flakey like that, probably unrelated. But if
you still have a log of that glitch, please post it.

> During all of these runs the kernel was
> tainted (P, O) by the NVIDIA 620.85.02 module. I can retest untainted,
> or with a vanilla or mainline build, if that would help.

I sincerely *hope* that NVIDIA drivers would have no effect...

Regards,
Michal
