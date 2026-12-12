Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797041686;
	b=sjZuI3RZ2LuQDW5/AyjY53Mk24DEjPuxN42cCfHEKxdBRMRmVG3dD764QVVVwk0xcU3u
	 8zxziH5EV//Yf20I0s9wC1bRW700g/+Tc/yd+kLTMT1I+hVBUBZu1Wcb9+GPdlcYLb64g
	 CjcrgUvSxa8G284BRaJGTskZqiNjtFmmqrFwfy47KBHAyantky2kgbwMmg77Tz61f8haH
	 tzE/3dEo/H3qLpUm5iC5i3mQ8Qhfy7RWxkw+eRqr0wC4eJ8FzfRECk1zaHuJx02wWJ1UU
	 dm/m/ejQ+/Uuub2ERXaapemifhTrQYV+ErQZJjK78FVoVQZmXp0C/qrm57L41HBcS7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797041686;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=jmW3D23dtsxo0fCT6urDIL6R3UpKTBr8Znd5oczwECE=;
	b=PArstWx8f/GEYGAtO1r2Isz2CNapf/YWcLLzcXl5RvdmKBM7nLzdmYEqiPRcBO1NVCVw
	 91QrAaNeAyupAGkiqWO0N9DSU4H1WaUhuigvHLv6JStWeBPBUKfkX5zKp9TU/fW7WCAow
	 ZJS7wVGkOfmefFunuHfj9KgTJUIJv0mK1lz8nTiTZHbzZeyhqkRbiDfz2Y+qVbipz1fCZ
	 6Gmv1ui1TG52YeSGNC+iWt5+GCX37wXwJyVk6zh15VzA8plMA/ksWLvp57RWfOsUyHfu8
	 djKzOG/vTbTZS9xuTnRXlwq0KGigqdGobAyoyv97BF2P3ZwNKs4nGVFfJcjwaYUNKuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Ejg35ZEP;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E951C606A680;
	Sat, 12 Dec 2026 02:14:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E951C606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Ejg35ZEP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=jm
	W3D23dtsxo0fCT6urDIL6R3UpKTBr8Znd5oczwECE=; b=Ejg35ZEPHnTPPfJmBb
	/FLOon6N20GgJBVA4v4PDMXS5EGMAvjALw2B7xWTXdyBTLCYHYfbVXga/JMciLXS
	FTkhM4LyKwnhVlEWgEaw31mzNgitzWG9pcvlwe+Q9ybzBM4Sd+0FlGGeBq8dxx18
	qXDuW+5+AqNO/LMDaUrkcl1/A=
Received: from WIN-TOG0NDEIICD.localdomain (unknown [])
	by gzsmtp3 (Coremail) with SMTP id PigvCgC33z79rRxr6FjULQ--.8048S2;
	Sat, 12 Dec 2026 10:14:22 +0800 (CST)
From: Shirong Zhao <shxzhaosr@163.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Shuah Khan <shuah@kernel.org>,
	Valentina Manea <valentina.manea.m@gmail.com>,
	Hongren Zheng <i@zenithal.me>
Cc: linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 0/2] usbip: vhci: fix request lifetime races
Date: Sat, 12 Dec 2026 10:14:18 +0800
Message-ID: <20261212021421.35-1-shxzhaosr@163.com>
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
X-CM-TRANSID:PigvCgC33z79rRxr6FjULQ--.8048S2
X-Coremail-Antispam: 1Uf129KBjvJXoWrur48Kw15Jr17WrW3XrWxCrg_yoW8JF4rpr
	Z5XayYvFWqyrZIgr1fXw4UJr1rAws3GryjgFn2gw15twsxXa1FyF1xtr1093y7W3s7WFy7
	tr4DAa98CF18J37anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jxOzsUUUUU=
X-CM-SenderInfo: hvk06xhdrv2qqrwthudrp/xtbC7h6Mymscrf6CMAAA3g

syzbot reported a use-after-free in vhci_tx_loop when a malicious
USB/IP peer returns a completion before the request has been sent.
The first patch fixes the submit path and makes the receive path wait
for the tx thread to finish with the request.  The second patch fixes
the analogous unlink path by copying the fields used to build the PDU
while holding priv_lock.

Testing: both variants were built and booted on x86_64 with KASAN.
A test-only 2 s delay was added to the tx path to make the race
deterministic, and a fake USB/IP server attached over a socketpair
sent a RET_SUBMIT before the first CMD_SUBMIT was transmitted.
The unpatched kernel reports a slab-use-after-free in
vhci_send_cmd_submit(); the patched kernel completes the test without
a KASAN report.  The delay is not part of these patches.  The unlink
path was compile-tested only.

Shirong Zhao (2):
  usbip: vhci: fix use-after-free on early completion
  usbip: vhci: copy unlink request fields before sending

 drivers/usb/usbip/vhci.h     |  9 +++++-
 drivers/usb/usbip/vhci_hcd.c |  5 ++-
 drivers/usb/usbip/vhci_rx.c  | 60 +++++++++++++++++++++++++++++++-----
 drivers/usb/usbip/vhci_tx.c  | 38 ++++++++++++++++++-----
 4 files changed, 95 insertions(+), 17 deletions(-)

-- 
2.53.0

