Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.120.83.83
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797257594;
	b=FF+P0+XvAQxFaMSTZxCz7mFApPLZRcRSu7PeUrFRWZcO1eENToOJi5EacLC52hs6BGyP
	 qwtMTWRKuh+z0vUbrHGdlmG/b3SY5PA7RKChq/k8m+C/ic0VSay8PQCezxfTkvbqOD+4v
	 ataMvz+NmmxBUyRej2aJJ6vC7/R3eQcONM9puxPj3Bly1d/V7J2lAKKzK2b3LwGcZYQmG
	 i/CXgzuuzZ0XT8b50i0gb1Wya+m9B3BbAjo99vuSJE4dHHG5Gi8kIlNlLQMNDlUUPesZg
	 gLE4ReKgmxpOT50eVFDp5jqqr/lXTxG9V2B23VWeKWUL5TMLjJumV/HGdsEuFfSt45A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797257594;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Report-Abuse:Feedback-ID:
	 X-smtpcorp-track;
	bh=lxcDgRRbSUqdCgZpaVUIszaorgVuVVt3pJowh7K/Z8E=;
	b=rD2dEfPXqdtUQHUHO+ZGZiq8EIsqnY1Fcc7dj/aayWrh69HCTxokQMzFR9gu53F3JX8/
	 qN7sQhxNcHPxEP5Dx79u6RDn/ekWeUBPCGj4khOEzsMgU2NAEWxnBZA182esrRarJJpnu
	 0TQN1t0ByVJhiTbfoEllRkyz7q507upq+WA7ym5wINfVs6XuV2qH6pD7NhkcULRjaTogB
	 sCk6MZrioy/BJOXDA9K4EMbZa4zMcYlI429O68YqYbTDmXgyFda5NfY9HtHIlclWtEMfH
	 kRq5Sm5rysWbQUkPIxTXw01v6ZDV1xSDJCnRJFRrwbgz7QjS59Yha3udTnExRMJe1FA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=marulee.dev;
	spf=pass smtp.mailfrom=em1321796.marulee.dev;
	dkim=pass header.d=marulee.dev header.i=@marulee.dev header.a=rsa-sha256 header.s=s1321796 header.b=nqkAD9hy;
	arc=none smtp.remote-ip=158.120.83.83
Received: from a4i851.smtp2go.com (a4i851.smtp2go.com [158.120.83.83])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E955B606A31D
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 14:13:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E955B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=marulee.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=em1321796.marulee.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=marulee.dev header.i=@marulee.dev header.a=rsa-sha256 header.s=s1321796 header.b=nqkAD9hy
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=marulee.dev;
 i=@marulee.dev; q=dns/txt; s=s1321796; t=1797257593; h=from : subject
 : to : message-id : date : list-unsubscribe : list-unsubscribe-post;
 bh=lxcDgRRbSUqdCgZpaVUIszaorgVuVVt3pJowh7K/Z8E=;
 b=nqkAD9hyTRdfNudjMVBTomKy+uQ6gxl4ephts/zFsyEgroptWBGkgcOQ1spiCtiyWIY+U
 mgR9K4d8psa5ExMtYcL8Fo3FRpoCpyeZyj66PS6sFSR2VVG5mwiOwR2Sj+qwOV671vkXjck
 IALUPi0pkv/ILhw00LEnhR0GK0aHXU9OukTfBRlkcFBgz1DadH8utkiYmN5GoVD/sK9TcVo
 vTLW0HvjbZ27WjX0vINV4Gf+se4V6BPPj+R/2PTWTSHGyYEMoKLQkHmoGJTQhpPz0+R4eRX
 VcogKvc3L568c46E0S7zyNZFDCdr6R9gh7tQx+Ukyv6axA/cJEW6MW1uUxhA==
Received: from [10.158.251.100] (helo=localhost.localdomain)
	by smtpcorp.com with esmtpsa (TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256:X25519)
	(Exim 4.100.3)
	(envelope-from <contact@marulee.dev>)
	id 1xd6nZ-FnQW0hPwwWN-bbdf;
	Mon, 14 Dec 2026 14:13:06 +0000
From: Yongjin Lee <contact@marulee.dev>
To: stable@vger.kernel.org
Cc: gregkh@linuxfoundation.org,
	addcontent08@gmail.com,
	shuah@kernel.org,
	valentina.manea.m@gmail.com,
	i@zenithal.me,
	linux-usb@vger.kernel.org
Subject: [PATCH 6.12.y 0/3] usb: usbip: ISO receive fixes
Date: Mon, 14 Dec 2026 23:12:09 +0900
Message-ID: <20261214141212.1233-1-contact@marulee.dev>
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
Feedback-ID: 1321796m:1321796ahC1hyf:1321796skpzXCqGZm
X-smtpcorp-track: LF4dy4ElealA.mjZ5KiRhXgav.ItascAsndXE

This is the 6.12.y part of the backports Greg asked for in the thread at
https://lore.kernel.org/stable/20261214115758.1020-1-contact@marulee.dev/
It is based on v6.12.122.

  1897852293fa usb: usbip: fix integer overflow in usbip_recv_iso()
  591c1d972d8f usb: usbip: validate iso frame actual_length in usbip_recv_iso()
  74a2287209a8 usb: usbip: fix OOB read/write in usbip_pad_iso()

All three apply with git am without changes. I only added the
"commit ... upstream." line.

Build: x86_64 defconfig with usbip-core, vhci-hcd, usbip-host and
usbip-vudc as modules, gcc 13.3, W=1. The only warning in
drivers/usb/usbip is the format-truncation one in vhci_sysfs.c, which
the series does not touch.

Run: the VHCI side in an x86_64 QEMU guest with KASAN and lockdep,
against a scripted USB/IP peer, using usbfs ISO URBs.

  v6.12.122 as released
    - six kinds of valid ISO IN and OUT replies complete
    - a reply that places the last frame 64 bytes past the 4096-byte
      buffer gives a KASAN slab-out-of-bounds write of 512 bytes in
      usbip_pad_iso()
    - a reply with two frame lengths of 0x80000000 gives a KASAN
      slab-out-of-bounds read in usbip_pad_iso() and then an oops in
      memmove()

  v6.12.122 with this series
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
