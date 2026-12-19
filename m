Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797667103;
	b=AE6m3buyUABml95OM//CvVOKNynaSJk2xgy7srrljBdkk4xjnAG0uQDcJGXoFmr+do3m
	 1Ehh7++wG/N9V+UrO9K0fXZxSctHWaJrICQmVRwom3eAql0M2VO4cMIcKLvPvUT+C/LAH
	 OjIWLqqLO5SbRpsRTcAwpuZ39+B6TWwYQJ5FCyKfB/6Si/r97MDNodefqW54TawtrHUqU
	 GofAXuJReeYwwclW5SZe7aeTvpviXbFGqeSh4+AE74G6DKrSYrMcNYA0IK9J/SpjEFODy
	 jPWvA+jxsRof6HChw+AmSDiQ/bQbH05+nDqRCuccfj43GdeBCqRFwDQkKU8EkfArtjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797667103;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Pg6ANjegTbo4IjujZq03yyqArw13pDkp/qtb/aDZLGU=;
	b=zQvuCQXX4dLGz6PtbH4KGFNqh+FJpnd2s3J+6sMhITrd498NzSQMdfvqO2z3ZevOcalX
	 UEo61ThKlafYuXUqc5ohTetapk5Ng8tETu8dAlLwcQsiTMEfLNLGH5O+Hq+dZ/JzE6Ymi
	 jTDZE+YFdxZWUZDnwOdh/wpis5RlcH90nXTt5RwNfyg1BP80zwH+yJhUHyK9ebFBFp4ds
	 8WGAV+1q9A7HfFLOmfwkymiO5IexygB6zaRufuP1SdGX2dvW7WA1kijHu7Cy4Q4iaVh9M
	 CSxXQKmUmzR5D44AvNW2Fk5Y4XvkLtRVYe4yA4OeDNR2GnwR2OfgBmDeU5BWt2oe50A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZRQzWJCw;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CF85606A332
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 07:58:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CF85606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZRQzWJCw
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4ee39ea767aso676748f8f.1
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 23:58:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797667102; x=1798271902; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Pg6ANjegTbo4IjujZq03yyqArw13pDkp/qtb/aDZLGU=;
        b=ZRQzWJCwcRa5Bj0wjIL0FrZAFNmJQU8PJOqv8UE4iawEu8IIY5hzD2V/3pmxapnsg2
         wl87TLDvR6oWg6uWQl6zq2+DsRuBihEsG3N1H5FuY2N9xHg1fFnZrmgI5dn1MRPyTOkp
         J7kJ86ujfAmz4ru6T/d6V7TZxYE7sfSrPe5ERn0AJRcw/6s4D65sAHmAkCZXdvMVJfQQ
         eBCFEKSWRrOaWkGwrvrVa/ZRFGhOy/SOD8hgsYTacZAiFJQZiwDyr7oZjhEOQkZmuOZW
         TL9rDdZFJ5FStfyYa2vNhJm8R6S3WfvWQTZ36Bfk1Kvifdy2vhVfc3uYHEDmhCN6z+z5
         bL3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797667102; x=1798271902;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Pg6ANjegTbo4IjujZq03yyqArw13pDkp/qtb/aDZLGU=;
        b=1hL0EcSMCkf+qrhDA7E6dg/IZcnDT8YWyuaDhvyjw5UmSizdSw/YNZj8UV6Zq9Swn5
         EnndY7YOL86d6yGdRdeUzCFNjr+j0zQHaRSH6uA+jFRlTa/AD5e7SH9H5m9AimM0yn+Y
         b+yg+kKZUpLPEsI2QcVQDCm+BK3kmq/oPgDQUgfLrxWoGIW7aTlrwFETPb421jk/ryQ0
         Q/pfsJyp7ZfYlfkab4Iqpka0twEy5X3pCRDP08sG/a1dhCA3vhOXQRsTORxcNC1KBxyT
         igPwJQIGb9tBrvprqDjuqLRGY7RAkG6FH35dJkS6fksFDuYXKXpAVdsr7NsmlRol7g/C
         RiKA==
X-Forwarded-Encrypted: i=1; AL+hErGXTZVm1ddp/A5mtUbnOTJu5IOX/jROUrs4/3qiP1YuGOuwhxypvWRQp2FvuFZ3saYnVHHJj/I=@vger.kernel.org
X-Gm-Message-State: AB4q+uGW4NYPyMm6VYfhwrtzRUO6bhHEi7DmIGCst3F+90ZNj15+7JTN
	BB3s28KJcquve7Q+YtScwLdicOjv0i6cIaiXoOJoHNmD6YNJpim8ARZT
X-Gm-Gg: AZFdTZc+4Q8kcln5xaskdfsXvyXvl3fl4o09IoTajh3kV7OgdN1W3mDB6f5p8ZoqSYZ
	ExWtaUOJGbNXfOLDa0yp2D0zIqUL3J4qtePCILX9T6tcjPIx4TrP92blEr2/2K8dIf1M0/MOkyX
	jW6BMYneVyjFa+y7AF9y8DPnMEDq8TpP9DOjzzDD12ksdAnovEFOq1bA5ozW+SCoNMJXrPeuUDQ
	7n+TBj9ifc5SlZBo6j5GpbQVxaedsGn7ZL1Az44LJKmd1McxN5LnQCwLEDYUCG+BiSDGmiqbyyI
	kx1GKbnJBj/9WSt7JRQPKSxGxq9peOECu5pNFtt1XoVvStgE+TMy9Y6GEwm2SLoQIZOzFMnxQLK
	FiUyteZ/f3NffZjC7bPTAtBXJauanEt+Dng+iRB14nYA7BCbi8LfbHjU2f6j7dxAohJtTluSMhy
	4ZYre9Q5hf72bacaaNcN4BJ483nbZ2Yz25vJOBZkVrr2nbMl1b6LJq4NplrRJq8Ba/Saj9hTQ3w
	3b88y2KHWYGj/Ci02poTUEBJErFdiBHOfCbikgxSUJET7ubomsGw8t8VwWw8t86ScHIeUfVmBEF
	2HxEBHPtLfavEwfLbppr2UP4hVCLP4U3L7KnT3ZVDHBn9r46MsX/LYSw8cC0Ww==
X-Received: by 2002:a05:6000:26c1:b0:4ed:3542:562c with SMTP id ffacd0b85a97d-4eef34a0905mr1191112f8f.3.1797667101512;
        Fri, 18 Dec 2026 23:58:21 -0800 (PST)
Received: from foxbook (bez169.neoplus.adsl.tpnet.pl. [83.28.37.169])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef44748f1dsm212258f8f.21.2026.12.18.23.58.19
        (version=TLS1_2 cipher=AES128-SHA bits=128/128);
        Fri, 18 Dec 2026 23:58:21 -0800 (PST)
Date: Sat, 19 Dec 2026 08:58:27 +0100
From: Michal Pecio <michal.pecio@gmail.com>
To: Colin Miller <jearil@gmail.com>
Cc: superm1@kernel.org, philipp.plocke@delta4.net, acaringi@redhat.com,
 bhelgaas@google.com, gregkh@linuxfoundation.org, linux-pci@vger.kernel.org,
 linux-usb@vger.kernel.org, mathias.nyman@linux.intel.com,
 niklas.neronin@linux.intel.com, rishabh.jain1198@gmail.com,
 regressions@lists.linux.dev, stable@vger.kernel.org
Subject: Re: [REGRESSION] xhci: poweroff warm-reboots on AMD B550/Cezanne
 since "usb: pci-quirks: always assert xHCI OS ownership"
Message-ID: <20261219085827.17a9423f.michal.pecio@gmail.com>
In-Reply-To: <20261218195629.18104-1-jearil@gmail.com>
References: <6162c0ea-22c8-423b-821a-ece4e3a1d809@kernel.org>
	<20261218014519.33726-1-jearil@gmail.com>
	<20261218153922.7c9ce73c.michal.pecio@gmail.com>
	<20261218193937.0d289b7b.michal.pecio@gmail.com>
	<20261218195629.18104-1-jearil@gmail.com>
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

On Fri, 18 Dec 2026 11:56:29 -0800, Colin Miller wrote:
> On Fri, 18 Dec 2026 19:39:37 +0100, Michal Pecio wrote:
> > [    1.323657] pci 0000:02:00.0: USBLEGSUP 00000801
> > [    1.323659] pci 0000:02:00.0: USBLEGCTLSTS c0000000  
> [...]
> > I have utterly no idea why 800 chipsets don't display this symptom,
> > until OS-owned is set and then they do.  
> 
> My 800 chipset controllers read exactly the same values as your
> ASMedia chips. I tested your set-on-suspend/clear-on-resume patch,
> and it looks like the bit does not have to stay set. Having it set
> across one S3 cycle is enough, and clearing it on resume does not
> undo the damage. Details below.

Hmm, OK, thanks for all the testing.

And by the way, are your webcams usable on ASM4242, does ASM4242
break if OS-owned is set?

And do you have the original problem which caused "always assert
xHCI OS ownership" to be written, namely failure to resume cleanly
and "xHC error in resume, USBSTS 0x411, Reinit" message when this
commit is reverted (or on old kernels that didn't have it)?

It would be genuinely unhappy if there are motherboards where no
OS-owned breaks resume and OS-owned breaks UVC. If it's the same UVC
bug that affects older ASMedia and Promontory chips, we could work
around it with something like:

https://lore.kernel.org/linux-usb/179750761244.7.16958346693573846025.1869202912@yasunobu.dev/

But I don't feel good about it, because OS-owned clearly has a side
effect of "breaking", "downgrading" or "reconfiguring" those chipsets
in some manner and full extent of damage isn't known.


Mario, any chance somebody at AMD could look what's going on here?

And if there is any simple tweak we could apply to older Promontory
chips like B350 (which has always had similar UVC symptoms unless
patched as above) that would be nice too.

Regards,
Michal
