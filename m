Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797064281;
	b=Dm6jYrCKE/oHFUhWsYYmd7x/vkISqFtk6x/WBrbFde73WpHotBFwkXoCwTz/uPhWF2B2
	 lylZAnedbydQLHzeneViwtZWmcV5KQaBQs/H32esgjHGaTPd/5FzRC0tlBlwKgAbITSog
	 ioxFLKea4uWevDCPqAEZH9oF0nTHt8+gd/yJY/hAPkyK+KEJUg4nK5i8OfWrw3a/z9CUu
	 2J61QayANw2m2DQTNdnri5Go/HiReqq9U7efo5XdAkVk4h1ho0rewmH2fCZSgNUjvJQJK
	 GwXafRnqueGihXm30/B+O4RgOL5eTwjWOlQVOCwfsbPQN2IV5yxzp8a2+03SwtwFH7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797064281;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=V8lzMddVZrDYF1b/YSjZfQc849zj3TvN4Hi98AbCUzk=;
	b=BD9Utz5NHzgqqNFJ7a2Uhg7JwZBjPssDDVkectoAiDYZLHPFNnYOGpPlNggUBFIB0Oti
	 6bK8lZmcSbLk3LeiaexLIaT4EfkxpqmltlcpjgRQCzV+hoe6VJspjAgshteqVQlru0Rpt
	 fjBLpySTLjHKASVMC8XOmncwg4jVf8E814UZwwpr9qYLFB58WzWrcRB24IblGi5JFkFC8
	 yeGb7oLjwLQiu+8aQY9Y1ZsDLj7Ur16hph/BKVqIRCwCTU0dQUzR9UfnSfa3b2xG/ithx
	 SHP33naE/zrdyYoNfO4ODxf9hLskKhSs4d5ZlRYJg6KFFnmdPf52aX5Cob9FhaAUZ2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=CpWisr8y;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 524A9606A31D;
	Sat, 12 Dec 2026 08:31:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 524A9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=CpWisr8y
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=V8
	lzMddVZrDYF1b/YSjZfQc849zj3TvN4Hi98AbCUzk=; b=CpWisr8yHNvEgE+HlQ
	rFibiOBBdGF+ZlTJjBeagHbfrJxwhz6XMjK9E5h94YXOqV1hhBqkDVf7k0jjsLUL
	Y0N5uoYt19qPDpwBD6pCONqkzT8VG0sFyVlLAinoqLdVgHvi58uManzpOpL7vXVF
	eATiSYaYepfRe9WyYRfMcTa2E=
Received: from WIN-TOG0NDEIICD.localdomain (unknown [])
	by gzga-smtp-mtada-g0-0 (Coremail) with SMTP id _____wD3H1hBBh1rxyhvPA--.41742S2;
	Sat, 12 Dec 2026 16:30:58 +0800 (CST)
From: Shirong Zhao <shxzhaosr@163.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Shuah Khan <shuah@kernel.org>,
	Valentina Manea <valentina.manea.m@gmail.com>,
	Hongren Zheng <i@zenithal.me>
Cc: linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3 0/3] usbip: vhci: fix request lifetime races
Date: Sat, 12 Dec 2026 16:30:53 +0800
Message-ID: <20261212083057.24-1-shxzhaosr@163.com>
X-Mailer: git-send-email 2.53.0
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
X-CM-TRANSID:_____wD3H1hBBh1rxyhvPA--.41742S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxWr17Jr18tw4xXF45uF48WFg_yoW5GrW5pa
	9YqFWYyF1UtF9rtr4fJ3y8Jr15Xa1fJFy7KF9xtw13t398ArW7AFn2kr45uF9rGr97CF13
	tr4qg3s8uF1DZ3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07j39N3UUUUU=
X-CM-SenderInfo: hvk06xhdrv2qqrwthudrp/xtbC7gOz8WsdBkPUngAA3W

This is v3 of the USB/IP vhci request lifetime series.

Previous postings:
  https://lore.kernel.org/all/20261212021421.35-1-shxzhaosr@163.com/ (v1)
  https://lore.kernel.org/all/20261212062930.36-1-shxzhaosr@163.com/ (v2)

v2 review found that the middle patch published priv on priv_rx before
the rx wait existed, so a fast RET_SUBMIT could free it before
vhci_tx_done() wrote priv->state.  v3 reorders the series:

1. Copy the unlink request fields before publishing the request.
2. Add the request state and the bounded rx wait together, fixing the
   early-completion use-after-free without an intermediate window.
3. Give back unsent URBs locally in vhci_urb_dequeue() and take
   priv_lock when reading urb->hcpriv.

The final code is unchanged from v2; only the patch split/order changed.

Testing: x86_64 QEMU with KASAN, PROVE_LOCKING, DEBUG_ATOMIC_SLEEP,
DEBUG_LIST, DEBUG_KMEMLEAK and DETECT_HUNG_TASK.  Test-only module
parameters add delays after the request is queued on priv_rx and after
the unlink is queued on unlink_rx; they are not part of these patches.
A fake USB/IP peer over a socketpair was used for:

  S2  early RET_SUBMIT inside the wait window          PASS
  S3  early RET_SUBMIT after the bounded wait times out PASS
  S4  RET_SUBMIT while tx is blocked in sendmsg()       PASS
  S5a compliant CMD_UNLINK / RET_UNLINK                 PASS
  S5b detach with a pending unlink                      PASS
  S5c early RET_UNLINK while the unlink is queued       PASS
  S7a peer closes the socket during tx                  PASS

All patched runs completed with no KASAN report, lockdep complaint,
DEBUG_LIST/DEBUG_ATOMIC_SLEEP warning, hung task, or leaked vhci priv.
On the unpatched 7.4-rc4 baseline, S3 reports
slab-use-after-free in vhci_send_cmd_submit() and S5c reports
slab-use-after-free in vhci_send_cmd_unlink().  S6a (real usbip-host
loopback with dummy_hcd/g_zero/usbtest) passed 5 iterations of tests
11/12/24 with a test-only workaround for a pre-existing stub
priv->num_urbs UAF; higher iteration counts hit an independent
usbip-host/dummy_hcd UAF.  S6b/S6c were not run.

Shirong Zhao (3):
  usbip: vhci: copy unlink request fields before sending
  usbip: vhci: fix use-after-free on early completion
  usbip: vhci: give back unsent URBs locally on unlink

 drivers/usb/usbip/vhci.h     |  17 ++++++
 drivers/usb/usbip/vhci_hcd.c | 108 ++++++++++++++++++-----------------
 drivers/usb/usbip/vhci_rx.c  |  95 ++++++++++++++++++++++++++++--
 drivers/usb/usbip/vhci_tx.c  |  43 +++++++++++---
 4 files changed, 197 insertions(+), 66 deletions(-)

-- 
2.53.0

