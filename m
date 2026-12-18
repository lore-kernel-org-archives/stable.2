Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797619172;
	b=oEGuOa2ifh5CeEUOycqBlIKEe1MMyaY8sRtug6p1YK2s3lN9rPxUBvzmnCrhZ5cESdhI
	 /iNtxbdt5OWkLVTTUR/5vVXN6xWHH/4VBByyPiWCIeW0rl1WClYk2CWekiUgrr2SqoMTn
	 elNnHOFvZ+qdBPtf6RC3N2r2IJQKE4ooIRBPHR+bvKL2+iaSeZhCE4O/AcwviLZuR4/cw
	 42JvtRgUrjHZ5EzBn49aU65k3u68D3v5hQ6HfsDvc+sHQV30XhNCpN9AAND4VmiOTKErc
	 829YTcFYApfclt+75dnlHFV2M4BgG7qxwYJ39hJXrboAFY7ipQ+5Lzz7TI+R6PYdp7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797619172;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=wbPntkzcj8i81+/WqHBix0U493Gtwe76tePIrE7rLHY=;
	b=QOtGf94gGe/qB6c8vBR87KMdUcsr1lqDZcGA79q8opp5f/iB2GWOVvlPA+8/XhnsJjoV
	 /KFJZ+r90l0WWiKlJE3UszNYYfGfuQgV3xZN2v6CBV/RORBKBFVnoAP6r0nC/zR+dZYke
	 TT43H2RoTZZUy4OvpHY1+xe7cC+RQJu2QHrsX99LZu08VLM5/ZZREjcbog2Zvs0GBrTSS
	 9jELPcgy+m79pz0KIBTmLnXOFp70hmd4gx+LT3+0yi4VVTOS3sSJHoe8afn0qUUfRqw6+
	 I9p+reigg7lVIn9+GDk6kY8sv5ZmXShDN11rE9Yl7ujiIrqpLpDKylKoUfP1JJyFCyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y4QhDNBT;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97DBA606A32D
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 18:39:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97DBA606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y4QhDNBT
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bd8154f27bso19337715e9.0
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 10:39:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797619170; x=1798223970; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wbPntkzcj8i81+/WqHBix0U493Gtwe76tePIrE7rLHY=;
        b=Y4QhDNBTCm3c/t6GTPPLiD/xi1Sk2ZsfnsQq5wj+Xk40yQ7TiFw9sd+PodWCZj2MH9
         NHCepRr3p33fv7WI2yUdUCv4C8bFF2fxG8C671/XvppBwBaun94otpCdMjujOHWGC6uX
         bE4+02UFuwRL9STZJF+uThMimeviJ929+1VSl6FYWMkiOzu2rs9baLLPB8D5p1aox50Y
         dg10N/kPBzsR3dPCOFeZzhznIGzVexueKhU6B7Ktm7XvffSu16xuFdU4iaGYVofAynwW
         6jg3pXOC+rAhqUQ/35nxEMGODbirVozuLLb2P2eI8Eeikv16KQc0VpKFWg5/qecylV+O
         oCkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797619170; x=1798223970;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wbPntkzcj8i81+/WqHBix0U493Gtwe76tePIrE7rLHY=;
        b=S7PHmhLNsoK/C1En/wc/kpRtEDgJnu+6caWdAGMnFhou+33mkxaSALij6L3rE+b5Gk
         b44sr21pfABRydKlXzeYF+s7eAGu3k9HjR9MCi6c+v5xwmzAJBCONmNQtjUBBeyYiYFp
         KKZpFc9MS+3A394JaG39SGtZ6KjTt8k+H9w9bedcjjJyKBQr5+ZBCRkOp6QGZgme1hAN
         TMvnVlHlxgM/Euxg5ic2AK5w/8VWOPPZTiM3z0CF1+o7UFeAtHbLyxGRq8xTN2kw8KCQ
         mt579Vq3MnKYUrEi1qyHgm13MxjiNrADMH98BAqv6mVSrO/vfCX+FHGdTkFdtbjAF/Y5
         nStg==
X-Forwarded-Encrypted: i=1; AL+hErGeuGJ/97hsSD0b5MfW+pxwN+F/rWec02itDi1l3nw9+DOpfi/OZkwE+7mhXYxUNl/IgLn4yP0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHr45GDorBdotOAYLmZrZ18uueDsrvIOAAD1rONz941+VIxzCRd
	v8OKS1dAeWH4qLnxryRWUSeHaK+tJ1UYCNvojc9oKZ2mJJqMXpJ8cERg
X-Gm-Gg: AZFdTZcumkfYVA4rdvh93GG6SdcSyYSjLyzqXNzJcjgJIh50RgwUV3gjF9Wzpt8sKHm
	2whh+nhFRpJ68+vveiICIPPAXOeux5/AbcAXFBLfP/rTMMGRsEQqNjhW4/85qYh/ZSlNhEzXwJ5
	WlkUXABYHgQwckuwkR40oPqyCscXCyZ+/Hova+cg7Xh1bEFSaFM0xtFmagk+ZIZezahkfDrSy5w
	8ECTJnQ4IRjoJnuC23ghyX5bTMXrFxU7x3IpEYxUIZ2VtYaE3+4GdI8bJ4gW5jHbM6Sy8P83xd0
	8yK6QdLfKicKmPB4KjpteX46dRY668UxhxSQbEnbrhAPBKQSXfksBNeP2bCfpfJmY3L3LbZmwRi
	k9lPaSGiY723u5+nMfZu+5tuj3TJaK04NpwMlBxGrafCtmTCCEaM4pikXmieyoJHkCGnK7bMG13
	Qi8QVWQ2px8oBMhYeIOGpzuLe0cyTf5PUudgJ2UL+vdVfoLx3lUcV8E8GPFhJ+tzhpx49W9o38P
	rjRgoCSO9qVFVZsHA0glr9zAvOq7mK9zld0tEuW1l7UrgZ4l+0DA9Sbq4XCHGsKZkkylh+8b0cc
	wXvdUvLBJDy7XcUaTdnwGBMZ8ZU3OIW85kVgGoB6tYn8CkQ9o8E1iTwsmreTrTvMbKuq9FeIGNf
	haCLHBQ4/
X-Received: by 2002:a05:600c:4e90:b0:4bd:940b:dfa0 with SMTP id 5b1f17b1804b1-4bda5f671femr56014005e9.25.1797619169760;
        Fri, 18 Dec 2026 10:39:29 -0800 (PST)
Received: from foxbook (bfi219.neoplus.adsl.tpnet.pl. [83.28.46.219])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2b75d5sm11124535e9.9.2026.12.18.10.39.28
        (version=TLS1_2 cipher=AES128-SHA bits=128/128);
        Fri, 18 Dec 2026 10:39:29 -0800 (PST)
Date: Fri, 18 Dec 2026 19:39:37 +0100
From: Michal Pecio <michal.pecio@gmail.com>
To: Colin Miller <jearil@gmail.com>, superm1@kernel.org,
 philipp.plocke@delta4.net
Cc: acaringi@redhat.com, bhelgaas@google.com, gregkh@linuxfoundation.org,
 linux-pci@vger.kernel.org, linux-usb@vger.kernel.org,
 mathias.nyman@linux.intel.com, niklas.neronin@linux.intel.com,
 rishabh.jain1198@gmail.com, regressions@lists.linux.dev,
 stable@vger.kernel.org
Subject: Re: [REGRESSION] xhci: poweroff warm-reboots on AMD B550/Cezanne
 since "usb: pci-quirks: always assert xHCI OS ownership"
Message-ID: <20261218193937.0d289b7b.michal.pecio@gmail.com>
In-Reply-To: <20261218153922.7c9ce73c.michal.pecio@gmail.com>
References: <6162c0ea-22c8-423b-821a-ece4e3a1d809@kernel.org>
	<20261218014519.33726-1-jearil@gmail.com>
	<20261218153922.7c9ce73c.michal.pecio@gmail.com>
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

On Fri, 18 Dec 2026 15:39:22 +0100, Michal Pecio wrote:
> This looks like a known bug of ASMedia controllers, discussed here:
> https://lore.kernel.org/linux-usb/179751008263.7.15277554674109182992.1869300770@yasunobu.dev/T/#m46b22cd10fd593d3389cac5536aaf18e15b45a53
> 
> I'm shocked that it would have anything to do with USBLEGSUP.
> 
> A quick test shows that clearing the bit on my ASM3142 and ASM3242
> doesn't solve the problem (the bit is already set by BIOS). I will
> later retest in an old machine whose BIOS lacks xHCI support.

Done. Test patch and resulting dmesg:

diff --git a/drivers/usb/host/pci-quirks.c b/drivers/usb/host/pci-quirks.c
index 6a40d3ab43b5..23b84176c631 100644
--- a/drivers/usb/host/pci-quirks.c
+++ b/drivers/usb/host/pci-quirks.c
@@ -1194,6 +1194,11 @@ static void quirk_usb_handoff_xhci(struct pci_dev *pdev)
                goto iounmap;
        }
        val = readl(base + ext_cap_offset);
+       dev_info(&pdev->dev, "USBLEGSUP %08x\n", val);
+       val = readl(base + ext_cap_offset + XHCI_LEGACY_CONTROL_OFFSET);
+       dev_info(&pdev->dev, "USBLEGCTLSTS %08x\n", val);
+
+       goto hc_init;
 
        /* Auto handoff never worked for these devices. Force it and continue */
        if ((pdev->vendor == PCI_VENDOR_ID_TI &&

[    1.323657] pci 0000:02:00.0: USBLEGSUP 00000801
[    1.323659] pci 0000:02:00.0: USBLEGCTLSTS c0000000

Both ASM3142 and ASM3242 still fail, and obviously I couldn't test
the B350 chipset there, which also has this bug.

I have utterly no idea why 800 chipsets don't display this symptom,
until OS-owned is set and then they do.

Regards,
Michal
