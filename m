Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797084690;
	b=ZvarrFi+QMVDR4D4ITIPrrn7szWbmtWHjO/9BQ8zcSHAwCNEB44bK1GWEC+Vlud+X66D
	 4Ydtv2mlEU4McLOKfRpEuzucbfdPHHreuDASvNaR5Aj5WDDH4h3wRLR1HIvp4WnqECNJe
	 Y3YXHtJZa0ENs6/AI7qaoCHTaUUzFG5j6kRPvO5tGG5UliI0jY4fkO92728LPuti4lEOB
	 aY2/aDRdFvIdwmyvicWTHaGALvIxLDj/1qWu9t13aHVlQZSwWGCO1SMEH+7d0GFNp5+5T
	 3ETEdN1jjJrCvAF7nc7js5N4P+uBORHAho6uX3RMIhfWEQdBn+1apVqr6A/b5mCtLWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797084690;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:Cc:References:Subject:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=HYUHDN4//akyP04ows6wa/HCWG1MfpJviQh5SRNXoYg=;
	b=oawMfc/7fZ/xBAJkF/CfQHCHDGIP67mSqn7sEdmqexCfortT1QVCwbXq5H7tegOziyI+
	 1bent9OC+/izF0t8S3QP1kehpcVQKOayv7DCulowOwVwd+Ok0Zp2Q19ml/wtL2ECplXhI
	 Jog4aV8UVv6pZbDKmuER+3x6QINMJsqXaU1NUeR3A/fKMH+BX4HalKJR0Jo6gRquZP9nh
	 aMyqe96DlqYImlCvNa8PoJUmC58MAy2jnN0ossY0OCNt4UeYeNCcX59EKDyOhQuA1PUCT
	 RTnsFItC3LhZIiYg3kksL3dJjUAOZEYl60cOh6CSNXEPvInEJJpsMh/Ku9KmREB9pUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c2jkiodd;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC52B606A31D
	for <stable@vger.kernel.org>; Sat, 12 Dec 2026 14:11:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC52B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c2jkiodd
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4a357b1c649so913573f8f.3
        for <stable@vger.kernel.org>; Sat, 12 Dec 2026 06:11:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797084688; x=1797689488; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:subject:references:cc:to:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HYUHDN4//akyP04ows6wa/HCWG1MfpJviQh5SRNXoYg=;
        b=c2jkiodd5hBvzbxhkxI13kIBqytJSSKk5ngawPV8bMnkDJFAtxZXVJDBWbk8+vtEAF
         MEi/UFTjoWIc1Niy/lJmlIGXQn/oDAzfKi2X4pwfCmC5kXRKkLzZ2ZqksQWyG7fGsVzu
         V+3h1VCN02v24l0QeBXqMvRCSGs/G2gTgYE1jTSXSpzTeSbvZfV8jk1oRMT/lpKEkjsm
         FSKn/RA/lrrDd33vIBGhTl16Fv1DAhQpRYHe/vsgQ64KkYaK6od1qkBgzvR8jBirS2ph
         euZsuwVvYSVYJzXt0LUACHruCzcfmUlomTlJOSX6I+7rSvozqZoVGRXR7h1s/ZKeXDqK
         t+yw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797084688; x=1797689488;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:subject:references:cc:to:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HYUHDN4//akyP04ows6wa/HCWG1MfpJviQh5SRNXoYg=;
        b=r4WOY+BgME2zsMygTS+Uaa6f9PNhsX9ATSkwbl0tAyl7GpGma6mTNOxCHMYuJKhabS
         gDSp1BJ1kSyKn3OE2RHbRQQG0RbGKq95xGLGHPiralcqNyOo9NaWNpqjekMfq+QvcRDD
         Z19tFnEUuA8sq8soZIiLkXUscOysEadL6k9RhRxNKBXu0SVgqiPORBVT7AJrIcB9js/S
         GsGZJa2UYVDezbC+zuqiwgpiCXLlBDzeRQKqWz9RVF2Bh9668qiYinNwtY/FfA7pHsK8
         jHSDe/lchloV/6cAFh5cmLPzwGOhMLsKDzAaDCKXNFpL3M6EnmfwBcLMZO/KpEXiSI2N
         sx7w==
X-Forwarded-Encrypted: i=1; AL+hErFbQzgIau0RBFfeW565PUvzJbBLX+Kb9x28bg28cIF9GL2Bz2qxJ3wszyfioF8nMzUUBhcbyCo=@vger.kernel.org
X-Gm-Message-State: AB4q+uH8D2ePxgv5m3lvB8GRI27FSau0dPHkaHSzHXmsYbq0naY22Yqs
	WjzT+GLLgdYB9Js4lA01Ui1XsrzHXNZPb7JbpY2ZoMXHewIjFGuZzHc7
X-Gm-Gg: AZFdTZccn7V+POF5KQPyZEdY0QAbXCtIr+ZJwVdzuWPkNqWwzHrmMvBdM0+tSyJMA5N
	vQFBaCCWx9acTFu+yYzreMrNphGkxMsQfLT1ubLtNPpXX90Et/8wGTL3iGmea4dICElcWwz/z5T
	cxe8ktTsrEtkWj3eMcHerwpGzzf4hZ57xIfwZdCuyKaZZrFFfk0e1XFBDb0MSZenBSRRj1PsaJZ
	Qx0tLCABvgcoBLFcX8MviYrYFpvXInM8/JiueYUF2EWgEZlnmVJtpnKvvzl7YKF0lG1ZHLv/V03
	oU9MqqRukXA3iH4pj0aV+/KIsz7gP7J5RSZSNit7VesKcd94AEb29iyhOd9a7mACfh/aUgnob1h
	L5reF6PYx2QtbffuLabKZeXmgk1DEDrQAJNuht4Lv35TvTYXK3BloMlbCA6mqpcQAG2t4VXCfdD
	JVvmKmOeJhGXltfQLPSF1+xsb2RsNTvANybVcwmf7fpl9o5PyA5yLQuXS58jSTOlGRP5GcVuhF/
	2mz4Pa7XBIEg/EyEa2qMdpvyW84t4XHCJ+fHhTlbLfBFFe/tfmwCJ37ktfs/IW7HdRzicDQqiIW
	Sr4BEa4OHklOwckNHjlrsJGTGOCDR3r0xVKKAGqkZ9P4ZJ0PIJQALHHU03abqjJ23d0J0XNtgkc
	56ceQras=
X-Received: by 2002:a5d:6f0b:0:b0:4a7:69c3:94d5 with SMTP id ffacd0b85a97d-4e4e723ddd5mr3695183f8f.28.1797084687877;
        Sat, 12 Dec 2026 06:11:27 -0800 (PST)
Received: from [192.168.1.88] ([72.255.40.119])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e43ecda340sm7224021f8f.35.2026.12.12.06.11.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 12 Dec 2026 06:11:27 -0800 (PST)
Message-ID: <394c5518-a492-4bcb-8ddd-3918505873c3@gmail.com>
Date: Sat, 12 Dec 2026 19:11:24 +0500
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
To: gregkh@linuxfoundation.org
Cc: dennis@dsine.de, mathias.nyman@linux.intel.com, patches@lists.linux.dev,
 sashal@kernel.org, stable@kernel.org, stable@vger.kernel.org,
 yiyu@yiyuzhou.io
References: <20261204100636.290515864@linuxfoundation.org>
Subject: [REGRESSION] v7.3.8: xhci: Xbox-mode switch of GameSir/Zikway, 2.4G
 dongle fails with -19, falls back to HID mode
Content-Language: en-US
From: Saad Ahmed <saadahmedcronos@gmail.com>
In-Reply-To: <20261204100636.290515864@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hi,

Since 7.3.8, a GameSir (Zikway chipset) 2.4G wireless controller
dongle no longer comes up in its XInput/Xbox 360 mode. It falls back
to its generic HID "Android" mode, so it isn't handled by xpad and has
no rumble. It works on 7.3.7.

#regzbot introduced: v7.3.7..v7.3.8

Device behaviour
----------------
The dongle picks its mode by re-enumerating:

   1. 3537:2106 "Zikway HID zk"      (probe stage)
   2. 045e:028e "XBOX 360 For Windows" (XInput mode, wanted)
   3. 3537:1041 "Zikway HID gamepad" (fallback HID mode, if step 2
                                      fails)

During step 2 the device seems to drop its link briefly, and the
initial config descriptor read fails.

On 7.3.7 that read times out after the full 5 s (-110). The core
then retries, the dongle is still in XInput mode, and xpad binds:

   usb 3-2: New USB device found, idVendor=045e, idProduct=028e, bcdDevice= 1.10
   usb 3-2: unable to read config index 0 descriptor/start: -110
   usb 3-2: can't read configurations, error -110
   usb 3-2: new full-speed USB device number 4 using xhci_hcd
   usb 3-2: New USB device found, idVendor=045e, idProduct=028e, bcdDevice= 1.10
   usb 3-2: Product: XBOX 360 For Windows
   input: Microsoft X-Box 360 pad as /devices/.../usb3/3-2/3-2:1.0/input/input31

On 7.3.8 (7.3.8-arch1-1) the same read fails immediately with -19,
about 0.1 ms after the device is announced. The dongle then gives up
and comes back in HID mode:

   18:31:02.248922 usb 6-4: New USB device found, idVendor=045e, idProduct=028e, bcdDevice= 1.10
   18:31:02.249062 usb 6-4: unable to read config index 0 descriptor/start: -19
   18:31:02.834134 usb 6-4: new full-speed USB device number 7 using xhci-pci-prom21
   18:31:03.159883 usb 6-4: New USB device found, idVendor=3537, idProduct=1041, bcdDevice= 1.00
   18:31:03.239417 input: Zikway HID gamepad as /devices/.../6-4:1.0/0003:3537:1041.000D/input/input31

Over several days of logs: 17/17 XInput attempts on 7.3.7 hit -110
and then succeeded on retry. 6/6 attempts on 7.3.8 hit -19 and fell
back to HID mode. It happens the same way on both host controllers
listed below.

If the dongle is already in XInput mode when 7.3.8 boots (warm reboot
from 7.3.7), it enumerates directly as 045e:028e and xpad works fine.
Only the mode-switch path is broken.

Suspected commit
----------------
I haven't bisected. The suspect is this commit, backported in 7.3.8:

   6895dbdc19d9 ("xhci: give back TDs and clean up ep0 after disconnect")

Its changelog says "a subset of USB HID devices briefly disconnect
during enumeration" and "Also prevent new URBs until device is
reset". That matches the change from a 5 s -110 timeout to an
immediate -19 on the first GET_DESCRIPTOR(CONFIGURATION) after the
dongle's brief disconnect. With the old behaviour the dongle had time
to settle and the retry succeeded. Now the core moves on immediately
and the dongle falls back.

With dynamic debug enabled for drivers/usb/host/xhci.c, the new check
in xhci_urb_enqueue() fires on the 045e:028e device immediately before
the -19 (7.3.8, AMD 600 series chipset controller):

   18:38:39.513957 xhci-pci-prom21 0000:0e:00.0: Resetting device with slot ID 6
   18:38:39.514226 xhci-pci-prom21 0000:0e:00.0: Can't reset device (slot ID 6) in default state
   18:38:39.514328 xhci-pci-prom21 0000:0e:00.0: Not freeing device rings.
   18:38:39.610742 xhci-pci-prom21 0000:0e:00.0: Can't queue urb, port disconnect or link inactive
   18:38:39.611045 usb 6-4: New USB device found, idVendor=045e, idProduct=028e, bcdDevice= 1.10
   18:38:39.611089 xhci-pci-prom21 0000:0e:00.0: Can't queue urb, port disconnect or link inactive
   18:38:39.611204 xhci-pci-prom21 0000:0e:00.0: Can't queue urb, port disconnect or link inactive
   18:38:39.611311 xhci-pci-prom21 0000:0e:00.0: Can't queue urb, port disconnect or link inactive
   18:38:39.611415 usb 6-4: unable to read config index 0 descriptor/start: -19

The "link_inactive" part of that check already existed in 7.3.7, so
my guess is that the new EP_DROP_PENDING condition is the one
rejecting ep0 here. I haven't instrumented which of the two triggers.

I'm happy to test a revert of 6895dbdc19d9 (and its follow-up
66d22556db97, "xhci: keep port link_inactive and connected flags in
sync when polled"), or any patch.

Things tried on 7.3.8 that did not help
---------------------------------------
- usbcore.quirks=045e:028e:g (USB_QUIRK_DELAY_INIT): the dongle stays
   in XInput mode but loops forever, hitting -19 on every attempt about
   every 3 s, and never binds.
- A downstream 255-byte initial config read quirk: no change. That's
   expected, since the request fails before any data transfer.

Environment
-----------
- Broken: 7.3.8-arch1-1 (Arch, close to vanilla), 7.3.8-1-cachyos,
   7.3.8-1-cachyos-bore
- Working: 7.3.7-arch1-1 and 7.3.7-2-cachyos
- Host controllers (both affected):
     AMD Raphael/Granite Ridge USB 3.1 xHCI [1022:15b7], xhci_hcd
     AMD 600 Series Chipset USB 3.2 [1022:43f7], xhci-pci-prom21
- Device: GameSir controller with its 2.4G dongle, USB IDs as above.
   Full-speed device.

Full dmesg from both kernels is available on request.

Thanks,
Saad Ahmed

