Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796046149;
	b=h0zvRQ+Zo3QIiJ0pBZwYGeAsICSyKaPSo/iZx6ssy/ssdc/OBiVVVu//5R/NK85DIfSi
	 wFP7g10+aMMQxUGlQnSqYt8bZXWX6XsYsT93aMh6ID+4WWZNtCRrCu+dINjT8Tsho5Hsg
	 aFv6Gqvsxwrk5gIqEeByBK3UVYtjtaXXSEp+uOr6scHhp8izZb9yEiANcbi+pi72Etm+B
	 eYjJ0HQ9x7ObobJbHCNoFr6H25YxBuSX/ZMRTT/QvJ9VKkewaooeLpZBU4QL9jJDLm2CV
	 e0NepwE6RYAa7nh2QZOkWERfVIidETXVve8FZyCNC4kUcwHW6EtDVCs/0DWcBBxSFmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796046149;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=MHw7c54sszLc1R3lDG8SmTTglN0u/kFczukdxcpIxqA=;
	b=DNm9Jpgb1RLewFNpW184KZ6KlGung87O2X+gqsP/Djue7cgTxXJndZSLp+xqVTIjLUns
	 4gLisP19HBzCSmK8etXeDPe9UeuWnNxMZGEs8kMwV/g9w9hhDHQgW8x6Y7GEcngS4HHXz
	 pykQY4Cxb9FUjsshU6xA84ElM5vPyUTA0UBes8PwAR/PjCq28Zste4R7fE9g4k2v2Ur2S
	 iO8C827UN1FBKqUdhnYgeqtKJc+2iQGjjetPypvEofTB3pPlcEkM9RHkDoD++9l2O+MSA
	 lW/T9jpvYEJH+5dmT5fJNso/dnkXBiofF66zdBYLcYSrmD6AiwoXzcpPSVvIZ16ZWPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=ne4Kjkm1;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6915606A33E;
	Mon, 30 Nov 2026 13:42:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6915606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=ne4Kjkm1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=MH
	w7c54sszLc1R3lDG8SmTTglN0u/kFczukdxcpIxqA=; b=ne4Kjkm12QchKkQ7h4
	4lG7pKHn+OnXI/PEYPk8qt1QhV/gUff3LIBMrf/EmRIiGTOrkdF03jUPTwk7z3VU
	GgDQlu9FFvY/LGFo4o0V9AOreov3kumHlTB2kJOhEItCIFD4J9Hi34P83Eu1pKnn
	8kkZoRFVTU3KvGl2lz9wjP6oE=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzga-smtp-mtada-g0-1 (Coremail) with SMTP id _____wD3lyYzfQ1r3LFuLQ--.56981S2;
	Mon, 30 Nov 2026 21:42:12 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: Mathias Nyman <mathias.nyman@intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2] usb: xhci: drop xhci->lock around pm_runtime calls in test mode
Date: Mon, 30 Nov 2026 21:42:11 +0800
Message-ID: <20261130134211.1412065-1-zihengw03@163.com>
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
X-CM-TRANSID:_____wD3lyYzfQ1r3LFuLQ--.56981S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7tFW8KF1kKF1rCr4DCF4rZrb_yoW8Kw43pF
	17uasxKFnrJFyrXF4DKFZ8Zw4Yywn8J34DGFy7JayUA3yUKw1jgr1j9FW29Fy7XFWkZr15
	tF1rXFZxAan8J3JanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jAuciUUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7RSK2msNfTT2XgAA3u

xhci_enter_test_mode() calls pm_runtime_forbid() and xhci_exit_test_mode()
calls pm_runtime_allow() while holding the IRQ-safe spinlock xhci->lock.
Both runtime PM helpers take dev->power.lock with spin_lock_irq() and
unconditionally re-enable hard IRQs (and pm_runtime_forbid() may also
sleep via rpm_resume() if the controller is not irq-safe), triggering
lockdep HARDIRQ-ON-W warnings and potential deadlock.

Drop and reacquire xhci->lock around pm_runtime_forbid() and
pm_runtime_allow(), matching the existing lock-drop pattern in
xhci_enter_test_mode().

Found by LLM-assisted static analysis; the xhci_enter_test_mode()
HARDIRQ-ON-W lockdep warning was reproduced in QEMU with PROVE_LOCKING
and the fix was compile-tested on x86_64.

Fixes: 0f1d832ed1fb ("usb: xhci: Add port test modes support for usb2.")
Cc: stable@vger.kernel.org
Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
v1 -> v2: add Cc: stable@vger.kernel.org alongside the Fixes tag.

diff --git a/drivers/usb/host/xhci-hub.c b/drivers/usb/host/xhci-hub.c
--- a/drivers/usb/host/xhci-hub.c
+++ b/drivers/usb/host/xhci-hub.c
@@ -722,14 +722,17 @@
 	if (retval)
 		return retval;
 	/* Disable runtime PM for test mode */
+	spin_unlock_irqrestore(&xhci->lock, *flags);
 	pm_runtime_forbid(xhci_to_hcd(xhci)->self.controller);
+	spin_lock_irqsave(&xhci->lock, *flags);
 	/* Set PORTPMSC.PTC field to enter selected test mode */
 	xhci_dbg(xhci, "Enter Test Mode: %u, Port_id=%d\n", test_mode, portnum + 1);
 	xhci_port_set_test_mode(xhci, test_mode, portnum);
 	return retval;
 }
 
-static int xhci_exit_test_mode(struct xhci_hcd *xhci)
+static int xhci_exit_test_mode(struct xhci_hcd *xhci, unsigned long *flags)
+	__must_hold(&xhci->lock)
 {
 	int retval;
 
@@ -743,7 +746,9 @@
 		if (retval)
 			return retval;
 	}
+	spin_unlock_irqrestore(&xhci->lock, *flags);
 	pm_runtime_allow(xhci_to_hcd(xhci)->self.controller);
+	spin_lock_irqsave(&xhci->lock, *flags);
 	xhci->test_mode = 0;
 	return xhci_reset(xhci, XHCI_RESET_SHORT_USEC);
 }
@@ -1584,7 +1589,7 @@
 			xhci_set_port_power(xhci, port, false, &flags);
 			break;
 		case USB_PORT_FEAT_TEST:
-			retval = xhci_exit_test_mode(xhci);
+			retval = xhci_exit_test_mode(xhci, &flags);
 			break;
 		default:
 			goto error;

base-commit: 97d73c8251226cf27cc6656b4c542869bb8c69fa

