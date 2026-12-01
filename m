Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796124043;
	b=AYp45uiRIjRsCd/IlGYOSJviPX+mkfWcmMLyGZW+COED9fNuvI/WgZgI46uGMeHqr6LH
	 pgE16oe4RHEEBG1HaVTDBPAEktZ/H4FwpjaIhJiXVxCtYYKUcPMDG/HkvB/EaMwRsQ1jJ
	 cdGcK/moISDyl2HYn1uK+6BwSF7Ugv7Zv984yW4/As+lE+jMMQdzT4qnvuJMKoT5SxSYP
	 eXFkFU2NkEK1f/9qDt2gwGo+gUguaYShgP89N1QEZlbUI04Fo6x1ovIOJ5LTN+0+CuIsD
	 TFyTB1/g8BuDhF9Zbkp4xoY8oQpGVkv9n60hY1dx2853TSSxyB72Cr7cW5Au4Pg+0sA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796124043;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=rtQ7Zc9/mcR5edawNup9hbizB1ec0rLmnXXkFWRFPag=;
	b=aCGZ7hpoK5Hamxj9y7lpUp3cwsFnSF4KEfLD7OTXHnjyFIM6/1Zq/YZUerzzHhOouqwr
	 lDTJBck9lU3KybDjOqIjKrWBJXzNvn5t5eitexyjzIfUwc9ydbA0lXhGCC4cDETB3JPUa
	 8bkW1sN3r0heRyYMRKFjUGESMbPf+WkIaik/tkuM5RXxlDsKkmXUrBCEUHduvg9C3zKzM
	 RXdG6O125vI1Alcubed2pgkKbnbdVMM1FBYO7rvJY0RAYn2+cbYWmj4I81yycp8APUklS
	 MWlJVjr9AuSQs3gi/DYk01BVRoMgOwVKLhwcmk7naVncXg5GzTrkMhzT+tb/4Ti9ThQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=Na9x9eFa;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 676A9606A31A
	for <stable@vger.kernel.org>; Tue,  1 Dec 2026 11:20:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 676A9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=Na9x9eFa
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4a9a8d6cea8so148266905e9.1
        for <stable@vger.kernel.org>; Tue, 01 Dec 2026 03:20:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796124041; x=1796728841; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rtQ7Zc9/mcR5edawNup9hbizB1ec0rLmnXXkFWRFPag=;
        b=Na9x9eFa/0RoujnN/To45kNrlZ0+21TFQTekzx+u9cYgzw9EwvcXJJntNUR7aFzFk2
         i7kgxZtd3FmJNyz2G6BYtZEU0A7gSeWu9Y2tpkZyHAbTzWFkKPgrmvfkIIV+JS7cwwmE
         +Yqct49Cndl8mtoRAueZ7DahRgjwresaDdpaH5YwAN2vtaHpSkQ8WiG6BN2TbJ6CpICe
         iTr4cLWRiw/eEvx5CEbcMUe0ieg1LNIUeybJzV0z0TPrLv+el7UvnkMMLG3NAaHah3pr
         l5CPE6llgsKJfSlFWI6PXWDxJrrcaNaLaYqgLWsdGe4PyWX1TkvbvYh8o+eLnyRne1AY
         XdDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796124041; x=1796728841;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rtQ7Zc9/mcR5edawNup9hbizB1ec0rLmnXXkFWRFPag=;
        b=NwRYGo7ZPRjfB77JDIGVSNoA6WlgjlXw8ZxPv0mlIQstUMMjmOCXYaODb+jpW+ApPW
         fhZPyGG+HIErSptMq0FyjwM1zZhKYUwIVjRGbQtgKS8sHWpaHA8hSnzMFgkLYOJcKvvf
         hELqWNehyOAsPn3P+javaBBlT4Et8+2Cw8vxogGoyF3X0cVs/yPhM+kqw1U5xvGSlp25
         DLgCbKk4UYSBMlhQXinH4mUddUVWE3caktmS2Wm01QvkU3d6WkoCkpzfLbd/AupfaTYH
         57b9csoczI0VeDlqwd1rWg7s7VVnlZbsOduFa4PO+zHQRtkd/zZWE/RJYpsyHdi9kIYK
         dNNw==
X-Forwarded-Encrypted: i=1; AL+hErEJNtm2IzDwGw0rFT9+8EPbuqZBiTTviIq9BSY6MWD8MyS3qJwXw08FK+v/6BgCYoyWEzcpCfA=@vger.kernel.org
X-Gm-Message-State: APuU4Z/JIybYo0Cee0un8efpRtYqqiWDR7vYaeLlxpPFPBFLYMc2GHfa
	Rav1HHdhNa2O47q6qi7kPQag+af0YLVseeSlzp87QNTF8SvJ6U+ryDltc63BLSiwrlU=
X-Gm-Gg: AZFdTZcCtayZjA4Xqseu4pzSeLRtw/4jbhb/XGgvgAf8tV93Nr37Z5UbIS+xofG0Rfy
	pQ5shnpvCzGCmHWicuLxNx6Mz/TSX9+ggcbZbJ5wHutxKFn6E5mOmbsZNX8t08kqbrFBhA3/mqw
	LLd/ISsUqhQKRjwkEZRicnEGle45RGCTVhK6kZbg6yJ+fkOFnCKB++iRUPeqRmacRZzf81yF0j3
	5CWmaictHNEap0lG5scBHVkHskeFxVOMw7hyxCWybRPD24AOrLTlGEMfk/vdau48M4ejSIXPgSF
	CANwArDF3k2j+iUnO13NtGhSPJgfZnGfAPekCAnZ5GbfhfD/dDvOoJKtyO+ZSGEXVZPB0BJAdky
	m4u7WQMhzY9a3jY7nrVmEtcIp6vnAauzX0jrtW+FpmWEnuqiVLWdSB8Otu1sY/5NBPmZAggg/W7
	hlFVYyLhDnzYGtv05qS+3eZ9HsWSOiFEuGcrh8ZW+Rzez1Sx4RJ3yFLfQDiKLRekbXbFVcHZcyU
	XzbSTNoVzY4c7caQDLL65gOCJrPIIyIN+RaQubna6XtAzu9Iy3p9hmZKyB9UKMgY6x6K71C+4XI
	Tgk127ULlrhZjbCTaeViuVqrX9iyOHtTwlMEo+cmNYKkTeqxmNVH3XUxz7CJBzkSWwcmrq4YK5x
	NuXy1ZNmZsEWg1+Tt
X-Received: by 2002:a05:600c:8b6b:b0:4bb:5e8c:13bc with SMTP id 5b1f17b1804b1-4bbba61a187mr227240565e9.7.1796124040889;
        Tue, 01 Dec 2026 03:20:40 -0800 (PST)
Received: from ?IPV6:2a02:3033:27e:6449:f0e2:6233:74e1:8263? ([2a02:3033:27e:6449:f0e2:6233:74e1:8263])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853ca452sm957337835e9.15.2026.12.01.03.20.40
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 03:20:40 -0800 (PST)
Message-ID: <5b1dadfb-1da7-4372-bae7-4475604ac55f@suse.com>
Date: Tue, 1 Dec 2026 12:20:39 +0100
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] USB: cdc-acm: Add MISSING_CAP_BRK quirk for the CH347F
To: Weihong Guan <weihong.guan@gmail.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org, stable@vger.kernel.org
References: <20261130044249.178335-1-weihong.guan@gmail.com>
Content-Language: en-US
From: Oliver Neukum <oneukum@suse.com>
In-Reply-To: <20261130044249.178335-1-weihong.guan@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 30.11.26 05:42, Weihong Guan wrote:
> The WCH CH347F (1a86:55de) presents its two UARTs as CDC ACM
> interfaces whose descriptors advertise only line coding
> (bmCapabilities 0x02), yet it carries out SEND_BREAK: on (0xffff)
> then off (0) drives a BREAK on the UART. Since 66aad7d8d3ec ("usb:
> cdc-acm: return correct error code on unsupported break"), cdc-acm
> refuses TIOCSBRK on such a device with -EOPNOTSUPP, so
> tcsendbreak() fails.
> 
> The CH343 had the same trouble and got MISSING_CAP_BRK in
> 14ae24cba291 ("usb: cdc-acm: Restore CAP_BRK functionnality to
> CH343"). Give the CH347F the same quirk. Match its control
> interfaces by class: its interface 4 is vendor-specific (SPI, I2C,
> JTAG), and a plain USB_DEVICE() entry has cdc-acm probe it and fail.
> 
> Tested on a CH347F EVT board, each UART wired to a CH583 whose
> serial bootloader is entered by a BREAK: without the quirk
> tcsendbreak() fails with -EOPNOTSUPP on both ttyACMs; with it the
> BREAK reaches the CH583 every time on either UART, and the
> bootloader's test suite passes on each, 61 of 61.
> 
> Fixes: 66aad7d8d3ec ("usb: cdc-acm: return correct error code on unsupported break")
> Cc: stable@vger.kernel.org
> Assisted-by: Claude:claude-opus-5.5
> Signed-off-by: Weihong Guan <weihong.guan@gmail.com>Acked-by: Oliver Neukum <oneukum@suse.com>
