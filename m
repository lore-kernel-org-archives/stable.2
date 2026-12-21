Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797871319;
	b=4McL2K8od401r7Z5i2DtwcRJ/1T5aBGrncObWXF1Ft4r44YW1HUvF+CjxcWaNV2zDrJd
	 qOnbAzrC0U+aMcEkIrWdLh0YtsEL/W5n2HbUNLm2/fiFhuUfb4sXSNyBBEkb8+4RiTDcv
	 QK3Bke/ny98OSU3D/82vDi2HTY1rDMxXULgcALlTzxg/UfvMIyFjvLlVeFYlyg/GH2YcO
	 Yw7iV2HuqIjIgzuVQIE6TwinnGhIXFw6AK4ggl+RxvZzGiUkHU2Atkzoij60217DK9q7o
	 nJVcgdY5QS4ZykYlZJUXdtXztiEgxR0Ov0BVhQyFFFMPokIyetM+YSxQgubGOjEuuAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797871319;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=dtoPf/hypTRrggGz1BDTeWn7cSMomovsQ27M65XfpHk=;
	b=qq+b0XsfH/9O2/aWGoHcR03tZDTscs/027OgSfCzem/klHvZxBA/VjRr9q74HLHmwcyz
	 q6WRBoF3tJuCA1SG5/xjUJQw27SnFDrv8qYsuLE2lt8Uo14rfQSlv4gofWJASGAFB+7O0
	 Oc1s9+E0bpmDvXVvF9FXkCXEMC2BTsacjSBvM9ICgYvGefrADvAbAYess2JFIWgwgMy2W
	 Ogr5XPFVq1qmLOhj80AOrMGnZnUCU8N2xroNc3qudoMfnW5wd+WwrYfjGN20RdfSmoSLV
	 /45whn1OO7vSHmegVQkLPV/TtcbPT59wpXPQIJesZEB4nqnl+JwrDSP9bjDGjFFXC6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rowland.harvard.edu;
	spf=fail smtp.mailfrom=g.harvard.edu;
	dkim=pass header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=CbTI+y7v;
	arc=none smtp.remote-ip=209.85.160.174
Received: from mail-qt1-f174.google.com (mail-qt1-f174.google.com [209.85.160.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07131606A330
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 16:41:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07131606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rowland.harvard.edu
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=g.harvard.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=CbTI+y7v
Received: by mail-qt1-f174.google.com with SMTP id d75a77b69052e-56077e73778so13604671cf.2
        for <stable@vger.kernel.org>; Mon, 21 Dec 2026 08:41:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rowland.harvard.edu; s=google; t=1797871318; x=1798476118; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dtoPf/hypTRrggGz1BDTeWn7cSMomovsQ27M65XfpHk=;
        b=CbTI+y7vgZCNkbM2asaD0vBt5hqR6e5K9tb1uoi47il3w+FMpf1PlMchbH/tPxKAmG
         oEIWztrzi+UDn1182zsgvZ/X+RpD/SO2K0QltP0GxDhs9jtft1CaqeNERFfU9QtVcUuD
         Z+qaAYvBD76rMeiWonSDC/zjswNW4bl1Ly6gd6sRUH+PgcrYd1CHnawt1LYYXqCYExB4
         EkaT4YJ0sAIt9EHx/RDjfU/AY3RmgURsk2H7+HZq79YzhYj2bZrc+HvJAuqkwgyPW8ta
         Szw3LX1xb+66wCreFK1iihp8VFb8nqpWiX2zgSdeg2CQ2SwJW4SloVEfC1iL7emIU1jE
         VMNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797871318; x=1798476118;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dtoPf/hypTRrggGz1BDTeWn7cSMomovsQ27M65XfpHk=;
        b=vGteozbBMhWrqfppcYXlh61Y2DPfC5/OFWU+kuEj/wnEuoDJcyLCqE7FCO7ILuZktk
         NmtAA9EZy0ylk7IoiUgO/lEhLlozcsGVXnlQh6WKpMa/z8EPdujyWChplHiB5URFT1Bw
         qSXUEmYaa1gDsyZm+43jQ+bEqOdFA+Pwf6/hbwkiuA0ZnSp4IQiSh5lTc6Ed+b4Sq/X9
         homLefdaxxk4I4ue1A+vTjpjm1NU058+xSeFJvL54uM76yvxssPE8LtLESRSMtF92XI+
         j8ajtfA4sYYO3Virg1XUGTttPeiWk4Ku4ncRC/9m2548tB/gpp1LV6taEwfvTDRJglLr
         ty6Q==
X-Forwarded-Encrypted: i=1; AL+hErEH5FgVBeBdP1KGX/+XPN59bGHFFx/MyOF+XNOQzUvF6UASSAmHYql3xt6WxM6GFGK4NJlEYD0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGjmrFHQOCQalWHu23Y3+/x35JMSQdHlhBaWOsTDxCVAeYAIoXD
	d+LECuidzbYfCWroyS7TJUzqqnz0hcHWBHlXfKI67s3WpVkt1y+byGizeUyuESdD0w92ENZ+cF6
	oFUSPhg==
X-Gm-Gg: AZFdTZcv8zGYfKL4iTcc/g2mdWT2VlIyhtc9FIq3+arNyngZmYTvbvPaTmHnt4kvwmZ
	blfnKAjADqUoDF6FDhUS9va143KzEUvvJ4wMSP02a261AxL0vcX8WyfrtnZW82xxluBeGe7cZAQ
	8T9KGoPpE42BhGWA8IkbA5fwFyMX2RwKDZlFFcar7Gt20IjZ3NXvWBUBnry7vnY9iXWuPle+fmN
	GcDIAYRUvvMmRVIdCEuOTQzaDO8MYXFJAHi5qfWxeXys1qjrbi02ypdFgobXibflZ5i+7YUUCAo
	JH47ky6RaYfHbF7lu8uZnOa2cxZvEqgTKMl8zZjkwuNfxy1M7D+hGun/bg9FC6EYgKoFcpq4kY2
	VYDAemX8Q7/TADZnmpCkZCi7nq2o18wbffLVv07gIs69UJg7bBMXJrfA/wZTNX8HCAQGxNfHcdC
	Ol3dfNrQQEWuioPfZAen+cnJ1/pIQD/xzuqs/umF5R8u3lqD+eexaL36S3bDZbP8oc0azmuyLU6
	+KLgIg/EIjR73dAO6V4b7Mq9+O5zN4gJC7b43rqb5vcwD2BI6/Fl05GvwgEtUEU+TpGas4neH0T
	2lwMhWJXN/Hy/9GMz24XBP/zwV1TKUKLlixHFgAhiQgoxNcdrG5NHWqz+twuy9fwmMbW0xGxO5P
	9Xj0802Mgv19ysbx3Tw==
X-Received: by 2002:ac8:5ccf:0:b0:560:8c73:a767 with SMTP id d75a77b69052e-5608c73aafemr10933791cf.40.1797871317574;
        Mon, 21 Dec 2026 08:41:57 -0800 (PST)
Received: from rowland.harvard.edu ([2607:fb60:1011:2006:2008:aeb7:73d7:d8ff])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606a63cc22sm66945441cf.9.2026.12.21.08.41.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 08:41:57 -0800 (PST)
Date: Mon, 21 Dec 2026 11:41:54 -0500
From: Alan Stern <stern@rowland.harvard.edu>
To: Hafidh Musyafa <j5musyaf@gmail.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-usb@vger.kernel.org, usb-storage@lists.one-eyed-alien.net,
	stable@vger.kernel.org
Subject: Re: [usb-storage] [PATCH v2] usb: storage: Ignore UAS for Initio
 INIC-3639 (13fd:3961)
Message-ID: <e542c5bb-e5fb-4246-9075-62b26cfc15d5@rowland.harvard.edu>
References: <20261221104316.7654-1-j5musyaf@gmail.com>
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
In-Reply-To: <20261221104316.7654-1-j5musyaf@gmail.com>

On Mon, Dec 21, 2026 at 05:43:16PM +0700, Hafidh Musyafa wrote:
> The Initio INIC-3639 USB 3.0 to SATA bridge (13fd:3961, bcdDevice 2.00)
> does not work reliably with the uas driver when used with an ADATA
> SU900 SSD (SM2258 controller). Plain READ(10) commands time out and the
> host is reset; during early boot the partitions cannot be read and the
> root filesystem is not found:
> 
>   sd 0:0:0:0: [sda] tag#13 uas_eh_abort_handler 0 uas-tag 1 inflight: CMD IN
>   sd 0:0:0:0: [sda] tag#13 CDB: Read(10) 28 00 00 00 00 00 00 00 01 00
>   scsi host0: uas_eh_host_reset_handler start
>   usb 2-1: reset SuperSpeed USB device number 2 using xhci_hcd
>   scsi host0: uas_eh_host_reset_handler success
>   sd 0:0:0:0: [sda] tag#5 uas_eh_abort_handler 0 uas-tag 1 inflight: CMD IN
>   sd 0:0:0:0: [sda] tag#5 CDB: Read(10) 28 00 00 00 00 01 00 00 07 00
> 
> Booting with usb-storage.quirks=13fd:3961:t (US_FL_NO_ATA_1X) alone is
> not enough, the same aborts and resets still occur. Since even a single
> sector READ(10) of LBA 0 times out, the UAS quirks that only filter
> specific commands do not help here. With usb-storage.quirks=13fd:3961:u
> the device binds to usb-storage and works without errors. A different
> SSD (PNY) worked in the same enclosure, so the failure may depend on the
> attached drive.
> 
> Add an unusual_uas entry with US_FL_IGNORE_UAS, limited to the tested
> bcdDevice 2.00.

It's not clear why this should be solved with an unususal_devs entry, 
given that the USB-SATA bridge works with some drives and not with 
others.  Adding the quirk entry would prevent people from using UAS with 
drives where there aren't any problems, forcing them to do a manual 
override to get improved performance (instead of you doing the 
override).

Limiting the bcdDevice value doesn't change this, it merely restricts 
the quirk to the particular type of bridge you've got.

Alan Stern

> Cc: stable@vger.kernel.org
> Signed-off-by: Hafidh Musyafa <j5musyaf@gmail.com>
> ---
> v2:
> - Limit the entry to bcdDevice 0x0200, the only revision tested
> - Add the timed out READ(10) CDBs and explain why no narrower quirk helps
> ---
>  drivers/usb/storage/unusual_uas.h | 7 +++++++
>  1 file changed, 7 insertions(+)
> 
> diff --git a/drivers/usb/storage/unusual_uas.h b/drivers/usb/storage/unusual_uas.h
> index d6f86d5db..b0cfc5ae7 100644
> --- a/drivers/usb/storage/unusual_uas.h
> +++ b/drivers/usb/storage/unusual_uas.h
> @@ -104,6 +104,13 @@ UNUSUAL_DEV(0x13fd, 0x3940, 0x0000, 0x0309,
>  		USB_SC_DEVICE, USB_PR_DEVICE, NULL,
>  		US_FL_NO_ATA_1X | US_FL_IGNORE_RESIDUE),
>  
> +/* Reported-by: Hafidh Musyafa <j5musyaf@gmail.com> */
> +UNUSUAL_DEV(0x13fd, 0x3961, 0x0200, 0x0200,
> +		"Initio Corporation",
> +		"INIC-3639",
> +		USB_SC_DEVICE, USB_PR_DEVICE, NULL,
> +		US_FL_IGNORE_UAS),
> +
>  /* Reported-by: Tom Arild Naess <tanaess@gmail.com> */
>  UNUSUAL_DEV(0x152d, 0x0539, 0x0000, 0x9999,
>  		"JMicron",
> -- 
> 2.56.1
> 
> -- 
> You received this message because you are subscribed to the Google Groups "USB Mass Storage on Linux" group.
> To unsubscribe from this group and stop receiving emails from it, send an email to usb-storage+unsubscribe@lists.one-eyed-alien.net.
> To view this discussion visit https://groups.google.com/a/lists.one-eyed-alien.net/d/msgid/usb-storage/20261221104316.7654-1-j5musyaf%40gmail.com.
