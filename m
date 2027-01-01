Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798806021;
	b=sNaP9eBZe1Jo3b68SmSB6+4CwJ8SuJQuyANk5zb3LVYcIg5p8Rur4VPPG0hVq3s8aaT8
	 7M6ZG4wgdgEiv05qU8WYTs4GYNx6E/1tlE3K1XcaNrcV9WKsHRBKk/yWzEuQ+KttrqtgB
	 DoDMD+WH+O57F3Ag/+MLFnp221pKkOu9goEf4ED+p7Cf12dj5q+TBfL+62wjrAZWJ/hjx
	 UBJUWF0Hm1kSQubWe8szxq9SqVbKHK2Z+MBGyEZT1EmTkOcAz9Y0ycEoHUcm5mKdbfd04
	 EYju94bkk7pngbTSaoID1RmKFuD7P7Zk/EhnJ4gA7nFqcBPMBlSHg6MW1wGktGq/ugQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798806021;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=vB6nedcIW7NerUL33LUJVuH8aDKqF8eENrpGnUuhtJw=;
	b=SikH/VfPTdhIw6bWx7VLhY1/vel9kBG73fXi9N6doG0iPzRzkTlHmgNVbyHM8jWQbO+x
	 v72HOPh4DEGoMRhNoQI7H0Q2zQs7XfaCeT55C8dGMK9qk2aIQSrRvsbtqQFDSsZ6Zoxs8
	 xr9RjxqWMFqJ/aax3Wv8N0oG/iHKFFIXJvD2v2Ma/KBkLPpgqLhM77r8gfbhzSUZLBGEt
	 oQhkyod3y0R2ygs6gAaigwh1fPxzNSX5ncU8DPTeTg3R0bqmhHjMy9T8PEWnzfSpxq98y
	 /Naocd793c7xBmgR3Ve+L3UFWCxXHIna85VEUvVVOQtWIWeCIzISZvkTgsFhSCOdLSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=a7snv.com;
	spf=pass smtp.mailfrom=a7snv.com;
	dkim=pass header.d=a7snv.com header.i=@a7snv.com header.a=rsa-sha256 header.s=protonmail header.b=BZZXA+vZ;
	arc=none smtp.remote-ip=79.135.106.116
Received: from mail-106116.protonmail.ch (mail-106116.protonmail.ch [79.135.106.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44E0A606A31F
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 12:20:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44E0A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=a7snv.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=a7snv.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=a7snv.com header.i=@a7snv.com header.a=rsa-sha256 header.s=protonmail header.b=BZZXA+vZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=a7snv.com;
	s=protonmail; t=1798806016; x=1799065216;
	bh=vB6nedcIW7NerUL33LUJVuH8aDKqF8eENrpGnUuhtJw=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=BZZXA+vZFXZ5kiZYCZfwuhGNiptw0G9utneztWu6iUJxBcvR3H/BfD9zpzT4jtQJF
	 +27pb/q1ML81672qTMflAa48zLX73ccsms1SstPgYggQd+DxAIrPtfkro0RJfoekar
	 P4cGPOnu4kJkzPl55oQnBGO4yw4XbhlUPCusx+V+4lexpioVem94LQm4/kRom0NBw+
	 gWpCC7yeNlG2d1F/LS/o8fu9Mzairgzuo3xCBnAH8RKBgcxz7OHxBMsbGzv3o1o61v
	 uvkkjjxXw0ytFiX8QceHLsd3SPN/1i+/hnIUjq+Q8tbQWFni9RDlBvFb9jCzHx0VOu
	 z9EcNXcjCPHrw==
Date: Fri, 01 Jan 2027 12:20:09 +0000
To: Sasha Levin <sashal@kernel.org>, stable@vger.kernel.org
From: Yun Wang <arsenova@a7snv.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Luiz Augusto von Dentz <luiz.dentz@gmail.com>, Marcel Holtmann <marcel@holtmann.org>, Bartosz Golaszewski <brgl@kernel.org>, YuanZhe Liu <25031212351@stu.xidian.edu.cn>, ZhaoJinming <zhaojinming@uniontech.com>, Michael McAllister <me@michaelmcallister.org>, Ibrahim Abdelkader <iabdelka@qti.qualcomm.com>, linux-bluetooth@vger.kernel.org, linux-arm-msm@vger.kernel.org, regressions@lists.linux.dev, Zhao Li <enderaoelyther@gmail.com>, Shuai Zhang <shuai.zhang@oss.qualcomm.com>
Subject: [PATCH 6.12.y v3 0/3] Bluetooth: hci_serdev: fix hang when unbinding during setup
Message-ID: <20270101122000.3353833-1-arsenova@a7snv.com>
In-Reply-To: <2026-12-30-1-daily-reply-0001@kernel.org>
References: <mjDo960Edrk-ApEpEpPDNxU3JgaJ6m3yYhLQxHYvi-ocfRrny8YvCImbSQCMkspnAcpGh3uTe5udsN76UBmzkQ2jEtJXWkYNHwMtOOFHK70=@a7snv.com> <2026-12-30-1-daily-reply-0001@kernel.org>
Feedback-ID: 235448903:user:proton
X-Pm-Message-ID: 07f622504fcb6cd8d528ca1e13291459de60583d
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

These are the backports for 6.12.y, on top of 6.12.124. As you asked, they =
match the 6.6.y series: ee43bade37c4 ("Bluetooth:
hci_serdev: serialize flush with transmit work") and 62fd917f6d2d
("Bluetooth: hci_serdev: stop write_work before closing the port") are left=
 out, so
the two races they fix stay open for now. I sent a fix for the hang on hci_=
nokia to linux-bluetooth [1].

6.12.124 has 21139b3ac62a ("Bluetooth: hci_serdev: Fix use-after-free in
hci_uart_unregister_device()"). It fixes the oops I reported, but now unbin=
d hci_uart_qca during the controller setup can hang forever. Patch 3 fixes =
that. Patches 1 and 2 keep hci_qca from using the serial port after it is c=
losed or could not be reopened; 7.3 and 6.18 already have them.

Tested on 6.12.124 in arm64 QEMU with KASAN and lockdep and an emulated WCN=
3990. Boots that hung while unbinding during setup:

  Unbinds per boot                  6.12.124    with the series
  10, at fixed delays after bind     3 of 8       0 of 8
  14, aimed at the baudrate change   4 of 4       0 of 4

When reopening the port fails (forced with a test-only change in serdev-tty=
port), KASAN reports a UAF in all 6 boots of 6.12.124 and in none of 6 with=
 the series

The same tests pass with 54334774f6fa ("Bluetooth: hci_serdev: serialize
receive callbacks with protocol teardown") from the stable queue added.

Closing and resetting hci_nokia do not hang when the controller stops takin=
g data (tested with an emulated controller).

An older race is still there: qca_serdev_remove() powers the chip off while=
 setup may be reopening the port. Michael McAllister's pending series [2] f=
ixes it.

Changes since v2 [3]:
- Dropped ee43bade37c4 and 62fd917f6d2d (patches 3 and 4).
- Patch 3 (was 5): split __hci_uart_flush() out of hci_uart_flush(), so
  that hci_uart_close() checks HCI_UNREGISTER only once. This avoids the
  race that Sashiko found in the 6.6.y and 6.1.y series [4].
- Based on 6.12.124.

[1] https://lore.kernel.org/all/20270101110226.3329362-1-arsenova@a7snv.com=
/
[2] https://lore.kernel.org/all/179571958163.81221.3368253997777320112.wcn3=
950-poweroff-v4-0@michaelmcallister.org/
[3] https://lore.kernel.org/all/20261226112640.1319452-1-arsenova@a7snv.com=
/
[4] https://lore.kernel.org/all/sashiko-outbox-288864@kernel.org/

Ibrahim Abdelkader (1):
  Bluetooth: hci_qca: Do not write to the serial port after it is closed

Michael McAllister (1):
  Bluetooth: hci_serdev: Unregister HCI before freeing the TX buffer

Shuai Zhang (1):
  Bluetooth: hci_qca: Don't use the serdev port after a failed reopen

 drivers/bluetooth/hci_qca.c    | 47 ++++++++++++++++++++++++++--------
 drivers/bluetooth/hci_serdev.c | 33 ++++++++++++++++++------
 2 files changed, 62 insertions(+), 18 deletions(-)


base-commit: 09a2004a91529cb0d1d87b7b0b10c9c344595113
--=20
2.98.0


