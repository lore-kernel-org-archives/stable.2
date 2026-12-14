Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.120.83.83
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797258784;
	b=G4nCuaLoLGWK+kwxkTXdvfOxd7BaETIAFCbm2x9AhoyZHJLe/r5KFsXlvqqAO0+FrxWb
	 gGTEVdbhkK4ByeQSIULnm9fSGkcq6KU4EhMaqUiszt6HiYttUWpzO4ECAQj1ZyR6mEagl
	 02q4lJXf0bx8Xj1yR8VlT1AV92nHRdZQZ4FlmKA2LXHY1WAk9VZxkawb9LQ4Lni5/r++r
	 +mA8pBH7CuYqf7Ojqfvs3cMopeyvQfqcmsLgtLtpc8IBo8mxeA9duZ6+ECzrKM0UNPpM9
	 UYMQLMSKcWrXiApewSHbGvclVAr35ZqFmdXR25nSReBEyE9vK8ADEZtrn1nIdz3nTCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797258784;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Report-Abuse:Feedback-ID:
	 X-smtpcorp-track;
	bh=Ggx+pDlEIzu7KeqLzFYlrkmdLPCouN89Kot34Go4tio=;
	b=Ee/UnARmcuidQtgdZWjWjDAywCVZYmavCghT1YmYommR6nIrOY4h5c8v0HrHHU+yx3FM
	 HdFDW7QKHY/o8bEl1B5U21Ve5OSGA4ipKxG3HyxfXzm9bdDJ2wslP/JVHvnAfZEJ3v30k
	 OXZll48PXOXO+/9O5zjxldP00/8LLw1XIreAg/xsDY83jyifNOdr/Z3ou07c01pIXdojg
	 xFtgMSAA5KAXO3AXdePtbxlmbcng9fTObn0bLDmy+OPsDKxG43n2HlABtL1JsiEQ2MYFv
	 mjdZ+ER3Wc5rqPA8aWeWRtvA/IwVavwNcvlwPEa5g67SN88CxS4hlIWLcVgQlOKdgCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=marulee.dev;
	spf=pass smtp.mailfrom=em1321796.marulee.dev;
	dkim=pass header.d=marulee.dev header.i=@marulee.dev header.a=rsa-sha256 header.s=s1321796 header.b=NxnHSaHD;
	arc=none smtp.remote-ip=158.120.83.83
Received: from a4i851.smtp2go.com (a4i851.smtp2go.com [158.120.83.83])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F0BB606A32C
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 14:33:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F0BB606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=marulee.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=em1321796.marulee.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=marulee.dev header.i=@marulee.dev header.a=rsa-sha256 header.s=s1321796 header.b=NxnHSaHD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=marulee.dev;
 i=@marulee.dev; q=dns/txt; s=s1321796; t=1797258783; h=from : subject
 : to : message-id : date : list-unsubscribe : list-unsubscribe-post;
 bh=Ggx+pDlEIzu7KeqLzFYlrkmdLPCouN89Kot34Go4tio=;
 b=NxnHSaHDcDDrYWXlL8+BKjk/sG7c2UStDKUoGrUJxA+ZwIc2XETrsk8c55VVOq74Vi5I4
 5XTtrLmb05KJ2raHEWfuS2yX+fOgRS9o+CO2MmNm0fz1nE8axG9VUkpRg1gY4nr+T8k6Gop
 DRNGSO5Bv+aKokXCTbB6CTPrw0ptv5X6XytLzDUSkhaMc5XfULZBptE3FYWzGI7cKhXolDa
 6MJ4xpdwbvrILpu28he6ctu3gkeyHSjROF+rvPkoCmV2EiDwjYIyih/joR923p9JQWz0/HW
 0swAEtHzKDUH6fusMICP0yusmb15n0HemMDvq3TOx8VJd33Di8pg10WL4+VQ==
Received: from [10.158.251.100] (helo=localhost.localdomain)
	by smtpcorp.com with esmtpsa (TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256:X25519)
	(Exim 4.100.3)
	(envelope-from <contact@marulee.dev>)
	id 1xd76n-AIkwcC8kKs4-TNsF;
	Mon, 14 Dec 2026 14:32:57 +0000
From: Yongjin Lee <contact@marulee.dev>
To: stable@vger.kernel.org
Cc: gregkh@linuxfoundation.org,
	addcontent08@gmail.com,
	shuah@kernel.org,
	valentina.manea.m@gmail.com,
	i@zenithal.me,
	linux-usb@vger.kernel.org
Subject: [PATCH 6.1.y 0/3] usb: usbip: ISO receive fixes
Date: Mon, 14 Dec 2026 23:32:29 +0900
Message-ID: <20261214143232.521-1-contact@marulee.dev>
X-Mailer: git-send-email 2.47.1.windows.1
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Report-Abuse: Please forward a copy of this message, including all headers, to <abuse-report@smtp2go.com>
Feedback-ID: 1321796m:1321796ahC1hyf:1321796sEogLJwevu
X-smtpcorp-track: yW69laHwJi5o.gT5jmYE9JOaV.VUuN2gnmm-4

This is the 6.1.y part of the backports Greg asked for in the thread at
https://lore.kernel.org/stable/20261214115758.1020-1-contact@marulee.dev/
It is based on v6.1.195.

  1897852293fa usb: usbip: fix integer overflow in usbip_recv_iso()
  591c1d972d8f usb: usbip: validate iso frame actual_length in usbip_recv_iso()
  74a2287209a8 usb: usbip: fix OOB read/write in usbip_pad_iso()

All three apply with git am without changes. I only added the
"commit ... upstream." line.

Build: x86_64 defconfig with usbip-core, vhci-hcd, usbip-host and
usbip-vudc as modules, gcc 13.3, W=1. There is no warning in
drivers/usb/usbip.

Run: the VHCI side in an x86_64 QEMU guest with KASAN and lockdep,
against a scripted USB/IP peer, using usbfs ISO URBs.

  v6.1.195 as released
    - six kinds of valid ISO IN and OUT replies complete
    - a reply that places the last frame 64 bytes past the 4096-byte
      buffer gives a KASAN slab-out-of-bounds write of 512 bytes in
      usbip_pad_iso()
    - a reply with two frame lengths of 0x80000000 gives a KASAN
      slab-out-of-bounds read in usbip_pad_iso() and then an oops in
      memmove()

  v6.1.195 with this series
    - the same valid replies complete, also after the malformed ones
    - the first malformed reply is refused with "pad_iso: bad dst
      off=4160 len=512 bufsz=4096"
    - the second is refused with "recv iso: frame actual_length
      2147483648 exceeds buffer 4096" and the URB completes with
      -EPROTO
    - no KASAN or lockdep report

Not tested: the stub and vudc receive paths at run time, and real ISO
devices. The size overflow fixed by the first patch was not exercised
either; the VHCI side cannot reach it in this tree because
2ab833a16a82 already bounds the packet count there.

Anthropic Claude (an AI assistant) prepared the cherry-picks and ran
the builds and the QEMU guest. The test peer and the logs are
available on request.

Kelvin Mbogo (3):
  usb: usbip: fix integer overflow in usbip_recv_iso()
  usb: usbip: validate iso frame actual_length in usbip_recv_iso()
  usb: usbip: fix OOB read/write in usbip_pad_iso()

 drivers/usb/usbip/usbip_common.c | 71 ++++++++++++++++++++++++++++----
 1 file changed, 63 insertions(+), 8 deletions(-)
