Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798433276;
	b=2t4Lh2lpbUyT7udP3HP67dz1xvxZDwMF0/C601ffaYXxWuolF465zWchk0LxWsWy/yDq
	 uSnGyshuaf/2qXNMMUWZg6YB5SB8z73fehnGEPgHMgPzZw+er9a5kWKyhon16JEYTNSYE
	 YH+DRGXwh6k/763BpdXXD1o948YowFuNnSWxOrmZC+QAu8EM3LPIVOJE9FWkA+XD2qr1f
	 m68ip5LtqjgMSarCaxnq40SegaDVds2CLKU0ly0VPn2bH9KQfYMtKJodAfAcwAKXTQZVM
	 84oIHmrqRWuCFwsf2LQicA91bxxXPtrHgFzLGTJ4cJdSQTJwKqEXnbLbFH2JgQmSRMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798433276;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=USflg3bbLPoy+1l3T5g/LItOgbtCGa+cuYZxYzT/z8k=;
	b=K/pflipm/0qojqUokCHqwJ1w7SkxPtcW/E4Ws+zHQyJ03xu+WMUde558LYUOtXUosgra
	 jQHolk+BHgvKdfUL9HFNpS0Meu86hZD2ANRGanpsx0PePD69h0nDqTf0IYlbT6f3C9gkM
	 hbJ7sKEp7lm2swOzZJiKXNauccfkAM84JNbPVmeroRTlyNWQltaJd+xE56ZuRpQtlppXP
	 iqpHHwSdm0TfQebq0JndLA/eT8chcS53qcac1VbXOku314jMByTn+wJVG3wBqHZvw8v8z
	 /KlkTKIpCsNksz4WEd2Bj0XXN8PO426QtI+IBf5NzvcBrUudvIn76CvGkINX85LgXSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wpv0JILj;
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 798CB606A682
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 04:47:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 798CB606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wpv0JILj
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3b413d04c93so2950875a91.1
        for <stable@vger.kernel.org>; Sun, 27 Dec 2026 20:47:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798433275; x=1799038075; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=USflg3bbLPoy+1l3T5g/LItOgbtCGa+cuYZxYzT/z8k=;
        b=wpv0JILjHyD3uFeTkiwnWqX5q4cyoMgZ3DH1Jx8ngloQk7QlDfNp2iE2CWhrHc1kZk
         Ia3JJJIl88n4J1gR1gMrWar1YqaNYfbPFy5DVFQydXNQBUtY/VHwif9RwCmilw3WBMbM
         EvjoD4V6JH2LGBzRK1RBXiQEKr6hiVmBBVoWTokSQ7hVL2hVyzQGFIjG+9Kzsw7z3kwS
         TrrLObdVJgKswehWr3UXoPIm6M7dSYPgaA0Z/z2Jtq6PItjuZOmij3z2TXeetFoaugTe
         Rbb5TuRCoUsFCKq3JZ3x3hYrTdvyRYuxuxLELH9uU94KhBGtfTkOe9/ZWAlobzQWP+cs
         ZK3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798433275; x=1799038075;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=USflg3bbLPoy+1l3T5g/LItOgbtCGa+cuYZxYzT/z8k=;
        b=LPvotDkf65spKPGHZq0poHMxYY0fNt/9bchbGinIHJkBBtdIL0NSWz9va397EN5o+c
         8ShceM+2mdB476sB/ujGDDbosuI2fj+tfsUvs8UJvvytHB6KrU38WTbXElBfnqwYzo2J
         T52QYYDQ2GCYVHsG00I48YolhgFdPdZWmd4tKPIauUqpqHvs/y6ymN3j1LZUwS5vDLf0
         xr9W7/D2TK0rSlsW+MpxHnlJXr2xBDRGmT5mLaE/OWG6uOFJ1/qReVUUjBNZik5pvoqd
         r4z9seRR1a0RLjVRQQHCt5TAro4WKCvqEoXForrzjg+S749dUoDsh4ec2RA2+vy8l2t9
         Pt5Q==
X-Forwarded-Encrypted: i=1; AL+hErFZA8V0dl5GVLF13tAUANYfaW9IvAIzQ2nlqOYrJQvDpk9N7nkMVWiF2VXOw/yuuXr0jJ/GtZg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHeXUjIz+JZgUysPIiWzdyJb54mIiPNyWH94lT7pGh6Enu+VERE
	KrB9BkQwkuhOMTshKvfQ8km2L7RQsvJNRFpJrmj4VCGNbbzIoYS2bqTP
X-Gm-Gg: AZFdTZdzv2ejAsRFAwcYGr43uh/wqwWoiBzyMyu4e70fAfyKdb8o7WwqqCqFbSZr7pS
	qwqtNuQX5ykJrrhJIEkp5NrTLd+WMdZCvO2pxpM5UgdQVW7hZu8TqwFNIhjfSgJ8gT4Tv69wEEt
	LEZ6xETsbw6+iGNeoIxpLzIMWTUFI17c1nKEs8/B93m+z72GgLBt9YIylDEbJiAqIZuZIpVTb4g
	KF/XOkU2TSjAamliPfWyAozV6C2HM1B27Dy0TqGEpexO7Og24dQh0QchJrp3Q3x/FbVI20Wxs7/
	f6QsDULZwhgZcjNEzb126PgRrICx+ovO01I+dwaPmjb7Vna3OQWr9NZixUd+eLhP5x9FJWz5yj0
	m+vvfoN1LKmAzxe+OFiL9iUk7G/JqnWItiVJs84DuL3XQ7VGnMCTvzJ62hHT1gPiX1hqIhPiHsh
	byW0+mD3A9LXuSN60Xn6yKYYFn0iZbgak9eX81Zwg1g4C6YZuaHynL0BiL5YVmR5uC4FSD5VQIB
	iJKie1MgPjUCoYf92Ep1skvfr9Xq7xbqhbl8lDv9tFXMYrXNFoXG3heCmmr85tn5d68R2sjAsyY
	6q0y6GLrU6tSK4CQtJj+DAyeOFeTLWQc2WjdDvBsCI/TkzPNwUbXsaJw9g5k93Q=
X-Received: by 2002:a17:90b:4a46:b0:3ad:ce34:f63c with SMTP id 98e67ed59e1d1-3bbbb48d143mr15928175a91.30.1798433274509;
        Sun, 27 Dec 2026 20:47:54 -0800 (PST)
Received: from ustb520lab-MS-7E07.. ([115.25.44.221])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a6afb8aesm45672180a91.3.2026.12.27.20.47.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 20:47:54 -0800 (PST)
From: Jiaming Zhang <r772577952@gmail.com>
To: Mathias Nyman <mathias.nyman@intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-usb@vger.kernel.org
Cc: Nicolas Saenz Julienne <nsaenz@kernel.org>,
	linux-kernel@vger.kernel.org,
	Jiaming Zhang <r772577952@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] usb: xhci: zero immediate data buffer before copying payload
Date: Mon, 28 Dec 2026 12:47:47 +0800
Message-ID: <20261228044747.2494494-1-r772577952@gmail.com>
X-Mailer: git-send-email 2.43.0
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

For small OUT transfers of up to 8 bytes, the xHCI driver can place the
payload directly in the TRB's 64-bit buffer pointer field using
Immediate Data Transfer (IDT).  In xhci_queue_ctrl_tx(), a local
variable holds that 8-byte value:

	u64 addr;

	if (xhci_urb_suitable_for_idt(urb)) {
		memcpy(&addr, urb->transfer_buffer,
		       urb->transfer_buffer_length);
		le64_to_cpus(&addr);
		field |= TRB_IDT;
	}

When transfer_buffer_length is between 1 and 7 bytes, memcpy() fills
only the leading bytes of addr and leaves the remaining upper bytes
uninitialized.  Passing lower_32_bits(addr) and upper_32_bits(addr) to
queue_trb() triggers KMSAN uninit-value reports.  This also leaks up to
7 bytes of kernel stack memory into the DMA ring and TRB tracepoints.

xhci_queue_bulk_tx() has a similar issue when copying into send_addr,
which is initialized from urb->transfer_dma.  Since xhci_map_urb_for_dma()
skips DMA mapping for IDT URBs, a reused URB can carry a stale DMA
address into the unused upper bytes of send_addr and the queued TRB.

Zero addr in xhci_queue_ctrl_tx() and send_addr in xhci_queue_bulk_tx()
before copying the IDT payload so unused upper bytes are always zero.

Fixes: 13b82b746310 ("xhci: Fix immediate data transfer if buffer is already DMA mapped")
Fixes: 33e39350ebd2 ("usb: xhci: add Immediate Data Transfer support")
Cc: stable@vger.kernel.org
Signed-off-by: Jiaming Zhang <r772577952@gmail.com>
---
This patch fixes "KMSAN: uninit-value in xhci_queue_ctrl_tx", which was
found by our modified syzkaller.  The kernel config, kernel console
output, and reproducer are available on Google Drive:
https://drive.google.com/drive/folders/1MVr1AjBZA4N1jBIcqfB95YlB8UGr1NuA?usp=sharing

 drivers/usb/host/xhci-ring.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/usb/host/xhci-ring.c b/drivers/usb/host/xhci-ring.c
index 7ccd89a4b995..2b7f245e9d45 100644
--- a/drivers/usb/host/xhci-ring.c
+++ b/drivers/usb/host/xhci-ring.c
@@ -3764,6 +3764,7 @@ int xhci_queue_bulk_tx(struct xhci_hcd *xhci, gfp_t mem_flags,
 			td->end_trb = ring->enqueue;
 			td->end_seg = ring->enq_seg;
 			if (xhci_urb_suitable_for_idt(urb)) {
+				send_addr = 0;
 				memcpy(&send_addr, urb->transfer_buffer,
 				       trb_buff_len);
 				le64_to_cpus(&send_addr);
@@ -3924,6 +3925,7 @@ int xhci_queue_ctrl_tx(struct xhci_hcd *xhci, gfp_t mem_flags,
 		u64 addr;
 
 		if (xhci_urb_suitable_for_idt(urb)) {
+			addr = 0;
 			memcpy(&addr, urb->transfer_buffer,
 			       urb->transfer_buffer_length);
 			le64_to_cpus(&addr);

base-commit: 204d9a62039b78714199e4e77b03d07618af1f3e
-- 
2.43.0

