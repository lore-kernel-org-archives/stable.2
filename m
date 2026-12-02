Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.125.188.123
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796213514;
	b=Q2l+PcsnDvbvjvuCQp415tueoeVMgCEHPvcQeS5myWWkuqdV+iQfQwHWJPOEBqM3/vVq
	 YKVzh/K8CMjJ7ofTyz00H5NwiWPo7DcyrIiFmVERwCxCn9wzX2L6Hzrh0MRxk4DqR9176
	 /vhyRJLr94vACqvOKhLvF11f9OE5/zSKVu4CrbBjVB6ZadIx3asKapPE+T7kJzOYGjq3o
	 pzEjlpfr/L4SQHXgkYv8qDXEDO28Zfa+9Hwg8bJq5Q34NrNYXKqlPLXxREs7GrQ4CNWRV
	 nzNH0tvZWpuh1DKSGdyw7c+jkBPOtM5YOAshypsFEfhTz6s1w5kDZydyl1L9m9jhPwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796213514;
	h=DMARC-Filter:Received:DKIM-Signature:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=Qjb4EHxhozDnoUXFDEVD39vAVbhVYMS3zQFbN1H8lf8=;
	b=QN/rA2LSsRwappKCgOh8xU/5jxt4Q3VYYa/0YdYOCGokfDEZlcuuoNNZF2xoQoEMxfs/
	 5flg5Q1d3UWnAQPbCfiKSKIL2HAePdK8CsJsAF/81vHL88aLZVXdDc/gAnLNKsNSzd8KC
	 9qZ9+6TyWij363VZc4ZkRu3dl3iqsN1eEOwM62gaNjIgR592yqSRQhDejMe3C1GL7lUIs
	 e43hXt5EFLXl2itvW4mhEFoTCf4HQynFhbbqd+z2CsPBVTVe5xHPrrslBnokTCoav5JVR
	 SHDLuiE4woGU1s+Q/SSKdhXE4pWhFq6+NC345g5VEsaYqyrvtN89dscMawNsZ2wMtNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=canonical.com;
	spf=pass smtp.mailfrom=canonical.com;
	dkim=pass header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=hJxqE+YE;
	arc=none smtp.remote-ip=185.125.188.123
Received: from smtp-relay-internal-1.canonical.com (smtp-relay-internal-1.canonical.com [185.125.188.123])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 823DE606A33E
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 12:11:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 823DE606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=canonical.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=canonical.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=hJxqE+YE
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-relay-internal-1.canonical.com (Postfix) with ESMTPS id A1DA83F1FA
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 12:11:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
	s=20251003; t=1796213511;
	bh=Qjb4EHxhozDnoUXFDEVD39vAVbhVYMS3zQFbN1H8lf8=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:In-Reply-To;
	b=hJxqE+YEWlAn4e/XhF5EHYqWux89Sbw2/Zoa4wwMUR4NskB4uDTMF8hX0yPZ72RZ3
	 YaXHCfxMLB64Gna8YrSKMdoF1rx1irLsh5ZbIcXgUfJBYIOKkbdRNBcca994RNWxKz
	 VUTBgYByQGDdk0lYhKYLV4NSKjlPDok3IdoBF4Mkm5TebkHJX1JHXYCMMb/haF1JcI
	 W7ivRZNnBkmsw+7QM+JTNmwlQGoxoKYgTkvqTAPwlJa6xokAQ6LhHw5qWm8RdZcyG9
	 i11mafjE92IWKakLCFxte3r/Fte8/TWVCjS1C8UcFrs2m+JvQVtAWrfCn0XEFf0IU5
	 oeTovrSBJlNzzlmXtws3ML0qegfENw+ibg9Sp15Ynq5u1zL5mx02ENeVXL1qnfcTbJ
	 d6sp9x701aGYjIYi9snhAOP8xEeeAtv3BkJ7P2sZHMxS9Yx0nmRXWaOlLeiAG1otAW
	 c463SEXe1OnFzcyRVUaPzPepYtoRyDvyr9mbp/fZFSE9/iwxsHuxLP3qqKI/n3NSPF
	 ZlGr5yaenGbDkPSYne36Up5q6vgVLoZ0MgdvInfPKlrqbzcv6bUDYGtpUlLcaIAAm3
	 6+7TL+5KMHVEqEBvnc9rXpbH4u3yLgNqkuykjZ/WzKN/akB5bRseUdeSHEmda3/tCA
	 OgCEG3nY1qrBSVJXhJklHSbc=
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-cde8c5d34a6so1323862a12.3
        for <stable@vger.kernel.org>; Wed, 02 Dec 2026 04:11:51 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796213510; x=1796818310;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Qjb4EHxhozDnoUXFDEVD39vAVbhVYMS3zQFbN1H8lf8=;
        b=U7St0lN2w301PjQTUag7BBM8SnVIwW34zIGA99Gx4q9F/eMSvYqzhBRp+dzpHX5wlT
         tuGVzSdIe6NqQrKcxqhajgeuS+xQBCU2uU25dL/tfykt1Ybo/rwVZHT9bikKDI3U2f+a
         bTzrmqLdhiIEknPkQ3ELDsiklaOl+UX5/CJew0kh7fFjUvG5oruWYMJTJzxg45ssKuxh
         Iv93sjSsbQOBW5Ta3MNKOZc9tia6P9OouSONmzuHCq+oH26mNYIsl15ts0RIo1OdPG6A
         AuSiTXKQPspt37jTXlzMepk+mWhmbq7REZtwESNjcD9CV3m9pbS5ahIhcUHTKkLb9s2z
         RIzg==
X-Forwarded-Encrypted: i=1; AL+hErHo7P6gL4hZljtXuevIxnk/YMEl5ZoQsmc2GEctNosipl4WCCVs35vOp2/jSNKVKjdTGyUUUOE=@vger.kernel.org
X-Gm-Message-State: APuU4Z8AY5cNtmnefOCuthWkEJmm7spA+ZCbLhXlTdLBgL7BQZPPkrXv
	F8q1ZkQcn+PEln+zYNfcxHLMeG425mnq8a4HxuQLC7YnD4tpP38IWq1hCGapwjmYYHDELdTi9qm
	AHaiUFddVS+IvWLYmIqI8Ol9RPcvMdR4uF5HZcBn3tPEzkrSuI9Rn3EcJuimZB64/1XRkKrePLa
	zuQwRXFg==
X-Gm-Gg: AZFdTZea0GrrvDnvpIPxEOw9TXNdghEhX1VPG8ScTXFTjpid78UZJUpLAwWMw3BqWBV
	bVa+R5r8grqQ4/CO7jo95aG1WBqkF8G6OuVtrY/GDvYMa9v8hksgDJNMu1/bDvRPszt6vRSE4gV
	eiy+d7ujD9Egv31MOOKO2i+Rp3rzFvqe8HpPLHY+1SWYOePgztNscEDNdPqeMZ8SxmWuBm67wtC
	cqQHtRsz1IdJAThHhVWOQlEU17iV3sTNub482Lgir93jLDKBCMv/hCuK30JjNJNdKtflvTqnldf
	a+Gqi9DLNx9+ljqHxbzz2cg3/sAW+yJ7nA+Ylp4dLXQ/iNi//MXnG24ZasWRD11gVzNveIjiQrj
	fRPmOFVqf5EJtWqfi7LvYaK+UHww5gJMs4qaf97U7VLRqm62e6kjme3NKbdFwmLPSLSrPqAMFtg
	6U8BEi72qQLAEdfKfNQpt7LnlGrmZmv2kK/NGpsayyAXALztXgV7M5jGMM3JrDuIooeqinFWtoU
	bbSMam0W1++6ZJZ4qGxrkmbAfAJDHZ0asUNijCTxdFdoS8m5Uycfq3DjXt3rOR4R3uzsKHwxQ==
X-Received: by 2002:aa7:8f93:0:b0:8a0:8832:7b51 with SMTP id d2e1a72fcca58-8c8766407acmr48300098b3a.0.1796213510160;
        Wed, 02 Dec 2026 04:11:50 -0800 (PST)
X-Received: by 2002:aa7:8f93:0:b0:8a0:8832:7b51 with SMTP id d2e1a72fcca58-8c8766407acmr48300076b3a.0.1796213509733;
        Wed, 02 Dec 2026 04:11:49 -0800 (PST)
Received: from localhost (2001-b011-2008-63d2-26db-0706-262b-dd03.dynamic-ip6.hinet.net. [2001:b011:2008:63d2:26db:706:262b:dd03])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87353b333sm21615751b3a.40.2026.12.02.04.11.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 04:11:49 -0800 (PST)
Date: Wed, 2 Dec 2026 20:11:48 +0800
From: ChunAn Wu <an.wu@canonical.com>
To: Lukas Wunner <lukas@wunner.de>
Cc: bhelgaas@google.com, linux-pci@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v2] PCI/AER: Keep ANFE masked on Dell Pro Precision 9 R2
Message-ID: <axALBKdEKOPJ4NwC@an-XPS-15-9520>
References: <20261202032740.123728-1-an.wu@canonical.com>
 <aw_53Byl1bki8ekl@wunner.de>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <aw_53Byl1bki8ekl@wunner.de>

On Wed, Dec 02, 2026 at 11:58:36AM +0100, Lukas Wunner wrote:
> On Wed, Dec 02, 2026 at 11:27:40AM +0800, ChunAn Wu wrote:
> > Since commit eddba19b8b5f ("PCI/AER: Support Advisory Non-Fatal
> > Errors"), pci_aer_init() unmasks Advisory Non-Fatal Errors (ANFE) on
> > devices with native AER.
> > 
> > On the Dell Pro Precision 9 R2 PW9R2275, enumeration reads absent devices
> > behind some bridges, such as the PLDA PCIe-to-PCI bridge in front of the
> > BMC VGA device and the PCIe switch in front of an AMD GPU.  The bridge
> > returns a UR completion and, with ANFE unmasked, also signals the error
> > through Firmware First.  The firmware reports it as a fatal error even
> > though the hardware severity is non-fatal (bit 20 of the Uncorrectable
> > Error Severity register is clear).
> [...]
> > - Tested on Dell Pro Precision 9 R2 PW9R2275 (BIOS 0.0.8): no GHES
> >   fatal records, and both amdgpu and mgag200 probe.
> 
> That's a brand new machine with the latest "Granite Rapids" Xeon CPU.
> The BIOS version looks like it's still in beta.
> 
> Isn't there a newer BIOS available from Dell?  Do you have an FAE or
> other contact there whom you could ask for the BIOS to be fixed?
> 
> Usually quirks are only accepted if there's no newer, fixed BIOS available
> and the vendor is never going to provide one.

understood, We actually have a ticket to track pogress on BIOS side
But haven't heard anything for around 2 months

> 
> > +++ b/drivers/pci/quirks.c
> 
> This would better fit in arch/x86/pci/fixup.c so that's it's not compiled
> on other arches that don't need it.  Also it should be #ifdef'ed to
> CONFIG_PCIEAER.
>
Really apreciate your guidence, will update if we really need this patch.
 
> > +static void quirk_dmi_no_aer_anfe(struct pci_dev *dev)
> > +{
> > +	static int dmi_matched = -1;
> > +
> > +	if (dmi_matched < 0)
> > +		dmi_matched = dmi_check_system(no_aer_anfe_dmi_table) ? 1 : 0;
> > +
> > +	if (dmi_matched)
> > +		dev->no_aer_anfe = 1;
> > +}
> 
> Why not simply:
> 
> 	if (dmi_check_system(no_aer_anfe_dmi_table))
> 		dev->no_aer_anfe = 1;
> 
> ?

I tend to do only once dmi check. If match, apply to all. If not, skip all.
 
> 
> > +DECLARE_PCI_FIXUP_EARLY(PCI_ANY_ID, PCI_ANY_ID, quirk_dmi_no_aer_anfe);
> 
> Applying this to all devices is pretty heavy-handed:  It means a DMI check
> is performed for *every* PCI device on *every* x86 machine.  It would be
> better to constrain it to the Vendor/Device IDs that actually need it.

I was plan to constrain it to Vendor/Device. But during test, we found 
there are quite a few. 
 
> But again, if Dell can provide a fixed BIOS that would be even better.
> 

We also waiting for the update from Dell, hope can have good news soon.
Thank you so much for your patience and time on this patch. 

BR
    An
