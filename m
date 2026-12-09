Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796782665;
	b=I69A18mjxuqc5a0CVDMsr5IlvX5vqdw8f0RXEqo0beTZljln/fl+jc+Amhi6cLICg812
	 Cp9+/xSIoJbHgiGmhOyG2uRbaIhG8A2QAFBp1onLMRt5QsKO6jURo/qChXehfocEcXurW
	 CG2HPkFGGTaEopY4viwm2uw6RNue+XpLZoStdifEZPCTdMfwN5K0h+QDOLsVpLcJur1nV
	 ogQAVt38JxKGDx9tShGX1PDyX7+VjkIzTnc4bYDUo/WnRWQcwiHAn/gJbCjNaS/2B+3UP
	 Tv6KjW5hYwmvwg4Q3cWTrbT6/q9WHC/jeJ7vZPQBnbMpePTec2vL+6Cn1Zgd8gUYnDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796782665;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=mZ3wNcOdbsn6sydUMIY/4ErIVFK21AMWdsf6Jsx8W4o=;
	b=jEsVgpooGczjOLrw3nmFFvx7j5IIcujnx97vJdi2CneIz9gUANzWOmdIGSYXV5H60c7w
	 pp6ft4XTCZGbdlGHu7Ff79tZooNNa9WroPXP/cpf+xjBFbN4ONIVUr1yRBDNMQHX4yjWd
	 rorvKEHeo5KHjzwk2JFXjksWFjSGhI+bkX/UuSxkQ8ojM/fhdO/VgR7cY9m0BYwSyFweT
	 qxDBlU6iBRCR+AqeAamrBaMcO/BRpa5gvHOEUujvwRSTdExBlmSY2Rc9tjGjIgeIq1fr/
	 8bcjWhJNG9U3s/a5YBagtaeMlZ6dNxzAbGdC/9OOuTixNHNYQcqFKOPea8Jpv6WVFYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=TVDCFlYW;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 037FE606A330;
	Wed,  9 Dec 2026 02:17:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 037FE606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=TVDCFlYW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=mZ
	3wNcOdbsn6sydUMIY/4ErIVFK21AMWdsf6Jsx8W4o=; b=TVDCFlYWE5cNf7ehrS
	dKq7p9DkHniAtIsUrogHHs5KwGCGbIuqEMsRH9SntPu8jAsMm1WT986gru2W4fIa
	cQ7aj2Bn6b+MJxyHWPNwTL7z65CMCGZ1Xhsjx6Hy29oZsf022IIwLcKZznUR/9r3
	iNlMSJMK1VF/loc8FHUzdglZc=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzga-smtp-mtada-g0-3 (Coremail) with SMTP id _____wD31xU2uhhryNRsNg--.52423S2;
	Wed, 09 Dec 2026 10:17:27 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: Shuah Khan <skhan@linuxfoundation.org>,
	Shuah Khan <shuah@kernel.org>,
	Valentina Manea <valentina.manea.m@gmail.com>,
	Hongren Zheng <i@zenithal.me>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] usbip: vudc: check ep0->req_queue before list_last_entry() in get_gadget_descs()
Date: Wed,  9 Dec 2026 10:17:25 +0800
Message-ID: <20261209021725.2273365-1-zihengw03@163.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <f64f4417-c930-46c0-b41b-54bd41971962@linuxfoundation.org>
References: <f64f4417-c930-46c0-b41b-54bd41971962@linuxfoundation.org>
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
X-CM-TRANSID:_____wD31xU2uhhryNRsNg--.52423S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxuF1DZF1ruFW7KFWkZw43ZFb_yoW5Ww13pr
	yvganakr4kJFZY9ryvvry7uw12vrsrCasrGr18KF47Z3W5Jw47Zr40q34FyF4IyFZ7A347
	CF4DGanayFyjvaUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jOL05UUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7hec7GsYujdyHAAA3Z

On Tue, Dec 08, 2026 at 02:03:50PM -0700, Shuah Khan wrote:
> On 12/3/26 20:14, Ziheng Wei wrote:
> > Found by LLM-assisted static analysis. Compile-tested on x86_64.
>
> What happens without this fix? How did you reproduce this? Also
> compile testing isn't testing. :(

You are right -- I should have runtime-tested this in QEMU before
sending, especially for a virtual UDC driver.  I have now reproduced it
on v7.4-rc1+ with CONFIG_USBIP_VUDC, CONFIG_USB_RAW_GADGET, KASAN,
DEBUG_LIST, and PROVE_LOCKING enabled.

Reproducer (using upstream raw-gadget + usbip-vudc):
1. Open /dev/raw-gadget, bind to driver "usbip-vudc" / device
   "usbip-vudc.0" via USB_RAW_IOCTL_INIT, and call USB_RAW_IOCTL_RUN.
2. Write "disconnect" then "connect" to
   /sys/class/udc/usbip-vudc.0/soft_connect.

Actually running this also uncovered a second crash along the same path:

1) On "disconnect": during USB_RAW_IOCTL_RUN, raw-gadget is still in
   STATE_DEV_REGISTERING so gadget_setup() returns -ENODEV.
   vgadget_pullup() logs "Unable go get desc: -19" and skips
   usbip_start_eh(&udc->ud), but leaves udc->pullup = 1.  The subsequent
   "disconnect" then calls usbip_event_add() and usbip_stop_eh(&udc->ud)
   on an uninitialized ud->eh_waitq:

     KASAN: null-ptr-deref in range [0x0000000000000000-0x0000000000000007]
     Workqueue: usbip_event event_handler
     RIP: 0010:__wake_up_common+0x9b/0x1f0
     ...
     usbip_stop_eh+0x17f/0x1e0
     vgadget_pullup+0x1d1/0x260 [usbip_vudc]

2) Once udc->pullup is reset to 0 on get_gadget_descs() failure, the
   subsequent "connect" calls get_gadget_descs() while raw-gadget is in
   STATE_DEV_RUNNING.  raw-gadget's gadget_setup() queues the control
   event to userspace and returns 0 without queueing an ep0 request.
   get_gadget_descs() then takes list_last_entry(&ep0->req_queue) on an
   empty list, calls list_del() on the list head, and invokes
   usb_gadget_giveback_request() on the bogus struct vrequest pointer,
   jumping to a garbage completion callback:

     BUG: kernel NULL pointer dereference, address: 0000000000000031
     #PF: supervisor instruction fetch in kernel mode
     RIP: 0010:0x31
     Call Trace:
      ? get_gadget_descs+0x320/0x4d0 [usbip_vudc]
      ? vgadget_pullup+0x175/0x280 [usbip_vudc]
      ? usb_gadget_connect_locked+0x141/0x370
      ? soft_connect_store+0x1bb/0x490

With both fixes applied (clearing udc->pullup on get_gadget_descs()
failure and checking list_empty(&ep0->req_queue) in get_gadget_descs()),
the same reproducer logs "Unable go get desc: -71" and exits cleanly
with no KASAN/lockdep warnings.

> Sorry - I won't take this patch.

Understood, and thank you for the feedback.  If you are open to it,
would you like me to send a runtime-tested 2-patch v2 series fixing both
issues with the reproducer details included in the commit messages?

Thanks,
Ziheng

