Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797057016;
	b=KRt7W6+5QxQM5xGchhx6elTsOLYit07aGsY7rpKzIm3cixwwl+bgCPa0xOXkzaqEq5pH
	 xt22iC1+snmaaqlTwHcKWcpP7AbO5/2vzIfi6WVMyShaCW+e4+1Ek3lA8wa6iwIOz9nZc
	 Xe++wxNAHdg6Tc6+4R1woNsWWQgcNVwbtFySWJuuQRQb9JBjSZ/aD02PRXQEaFJjOprMR
	 FQeC+/CmFIDmSMrMZEe2jX4qh1XWdFfiWgPx3IoB6jZnEF5MQ3mALPGAjIYoZHIdqiKSf
	 xysAF4MpqIZRa5U6YeMB2ZXEgIYoCZMpRoKbCGqcZK12/P0tiQl0VHh7eHrzX36XNNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797057016;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=YL1X79h8FgAq/9TY2foB5/uv8fB00sAiYwmR8BSOZWI=;
	b=brvNzfEA3ePRw+jkajunTKyONkdBxc6d02lJm5GVLmSmz6+NlkEln4mJyqJcIpJ1pw5M
	 /eFWl+V70CgRLvFTAmahW7WvpkYT2T6tWUO49RJJHYOPH6/DOLlmcsZjO3aEHcg14VmBs
	 E7u3PXQNsQ8quslSZBEA2UMANSHyVeCKgfvkpdjk4pzVAP3DKdRWygX85o88x6Egoa1gE
	 uBku2YMcviEXU4k+jH2Nhh82W1QNFoJ/JVZjHc9crvpYydLm6ndhXYJZxd0Zu9q8N+48v
	 tzeRlKAWPFkJOW3/F5cti/ezeKxashmGtx4u3NdQ0Xd8AgXvVBPW21b95Id5BMbh0zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=L30rYbqa;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0F5D606A327;
	Sat, 12 Dec 2026 06:30:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0F5D606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=L30rYbqa
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=YL
	1X79h8FgAq/9TY2foB5/uv8fB00sAiYwmR8BSOZWI=; b=L30rYbqaPce2U/QbAX
	aoR6wPUsLxWfDvFJxsgCEimRQ/xdWsGhyR7Uao6V4r7qZ3zrAAMumf5gCk+Qx1gC
	t55wbmhVsg4E5wCL4L0Pll9Q1tChdSuuHbsfo7kwLrDyAMzZLVVMEg8eW1qqTYBM
	HFM435sWeD8wbuRw1REU79moU=
Received: from WIN-TOG0NDEIICD.localdomain (unknown [])
	by gzga-smtp-mtada-g1-1 (Coremail) with SMTP id _____wDHr7_K6Rxr4X+YNg--.9968S2;
	Sat, 12 Dec 2026 14:29:32 +0800 (CST)
From: Shirong Zhao <shxzhaosr@163.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Shuah Khan <shuah@kernel.org>,
	Valentina Manea <valentina.manea.m@gmail.com>,
	Hongren Zheng <i@zenithal.me>
Cc: linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 0/3] usbip: vhci: fix request lifetime races
Date: Sat, 12 Dec 2026 14:29:27 +0800
Message-ID: <20261212062930.36-1-shxzhaosr@163.com>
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
X-CM-TRANSID:_____wDHr7_K6Rxr4X+YNg--.9968S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxWr17uF1DXFy3Aw1kGFy5XFb_yoW5Gw13pa
	95XFWayF4UtFZrKr4fAay8tF15Xw4fJFWUKF9xtw15t390yFW7JF17Kr15ZrZrGr97Za43
	Jr1qv398uF1kZw7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07j3UUUUUUUU=
X-CM-SenderInfo: hvk06xhdrv2qqrwthudrp/xtbC7g6PzWsc6c7H7gAA3b

This is v2 of the USB/IP vhci request lifetime series.  v1 was a
two-patch series; v2 is a three-patch series:

v1: https://lore.kernel.org/all/20261212021421.35-1-shxzhaosr@163.com/

1. Copy the unlink request fields before publishing the request to the
   receive path.  This patch is independent.
2. Track whether a CMD_SUBMIT is queued, being sent, sent, or failed.
   If an unlink targets a request that was never sent, give the URB back
   locally instead of sending a CMD_UNLINK that would reach the peer
   before the CMD_SUBMIT it refers to.  Read urb->hcpriv under
   vdev->priv_lock to close the existing hcpriv race.
3. Fix the early-completion use-after-free: wait for a CMD_SUBMIT that
   is still being sent, and treat a completion for an unsent target as a
   protocol violation.  RET_UNLINK no longer waits; a target that was
   not sent keeps its unlink entry for shutdown cleanup.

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
  usbip: vhci: give back unsent URBs locally on unlink
  usbip: vhci: fix use-after-free on early completion

 drivers/usb/usbip/vhci.h     |  17 ++++++
 drivers/usb/usbip/vhci_hcd.c | 108 ++++++++++++++++++-----------------
 drivers/usb/usbip/vhci_rx.c  |  95 ++++++++++++++++++++++++++++--
 drivers/usb/usbip/vhci_tx.c  |  43 +++++++++++---
 4 files changed, 197 insertions(+), 66 deletions(-)

-- 
2.53.0

