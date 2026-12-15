Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.117
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797335483;
	b=1AVMwKAHGgRhA8OHaXhqzVxq1IcOWyaKteq/0HWogDjJQbWcx8/R3D45PVkOhNrvApA7
	 KWdlRM2mxynkEPBKf0IvlaCPfTrcTu7dotYEYSb7oJuvHOsAYl2zQ9F35+2QPOJ0UpHCQ
	 7PlrXim6qJdl5gtQpdk07fNNs+KvLaRoKnzhBYv/y898cTmjzB4OUWuvdsdK9zyVcyKYU
	 JQjvwlxFWInEqnRlYd2gfZwhhOP/UxfarlppgHJCeuVkH4VGwjkOOhd6tDENnc4oKVOqr
	 Ks8vgTieNU18KWc1jF9NkDP/HTkaxsesicKwGEoAYcLFVjVc7w99U2DQ+PylYyIOE4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797335483;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=u4xfAtuf6Dfqp1+6PvBXM7iqmPCitjfPdRnBblPczh4=;
	b=hIB3IlPK9hPu72PPZNu0dW/v6PkqAkcpZtBK7bZKP2a1f83KkRwzgm2MkkSlNZtf0Qiw
	 HJEwlAdkdjpKJYe6QMwJQq0LdixLZKWGCjrWrVTWTLq+NDa5QYnSUoxxoV88DkQmebjJl
	 m6RGeIqas8PsIL2Gq6/gmJprfwOPzaTlgS2HAqJru3BIIy7kmNL5ymROoCRBFaPh6VsqO
	 8zMWRX4oBFrjTcHewf38Yp0fu7F3J66my0nqryqsMPQc4BPsr+JPQpSAQtXDK6dHutZBn
	 KD9uRO6tWp59EU5lEmvH2mttWeQJ5lloQptDt4JNkO4P+17u8yJBzA4wd0SpNVMjYTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=a7snv.com;
	spf=pass smtp.mailfrom=a7snv.com;
	dkim=pass header.d=a7snv.com header.i=@a7snv.com header.a=rsa-sha256 header.s=protonmail header.b=JdfGMQbz;
	arc=none smtp.remote-ip=79.135.106.117
Received: from mail-106117.protonmail.ch (mail-106117.protonmail.ch [79.135.106.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D59D2606A324;
	Tue, 15 Dec 2026 11:51:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D59D2606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=a7snv.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=a7snv.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=a7snv.com header.i=@a7snv.com header.a=rsa-sha256 header.s=protonmail header.b=JdfGMQbz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=a7snv.com;
	s=protonmail; t=1797335480; x=1797594680;
	bh=u4xfAtuf6Dfqp1+6PvBXM7iqmPCitjfPdRnBblPczh4=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=JdfGMQbzGrMx+zKcJZqRwsSkQMNl+bouH8Ls8lkCmmDjxDxArakjGqK4jTjd6vdFi
	 53dlIGwnSUzTZ6OIijW3Rtwj0TDC3I4o4h2Q/IwtB0WXF9jq0eZQ9ms0M0ndr1ep/l
	 zrXsJjLuGe9/3V6F9ZpL4ZfkLlXA/DsDHdBB8Lb0V3S1SF0LSe/O40ESBEbI16OUgM
	 lbyIL8f7ginMk3QHdyZ891UDnVdG1rjwHxqPbDYS1B04bJpoi9zBlGGybMM4/yO/6W
	 w5IfzMhIkpEwY4G9PAkC8xuNwZlsfunkmdb+lRkJArzciOl65+wTEkzaDlwIfKMm5m
	 sjU5fwdWSZXsw==
Date: Tue, 15 Dec 2026 11:51:14 +0000
To: Sasha Levin <sashal@kernel.org>
From: Yun Wang <arsenova@a7snv.com>
Cc: stable@vger.kernel.org, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Luiz Augusto von Dentz <luiz.dentz@gmail.com>, Marcel Holtmann <marcel@holtmann.org>, Bartosz Golaszewski <brgl@kernel.org>, YuanZhe Liu <25031212351@stu.xidian.edu.cn>, ZhaoJinming <zhaojinming@uniontech.com>, Michael McAllister <me@michaelmcallister.org>, linux-bluetooth@vger.kernel.org, linux-arm-msm@vger.kernel.org, regressions@lists.linux.dev
Subject: Re: [REGRESSION] stable 5.10+: hci_qca oops in qca_close() on unbind; please backport 21139b3ac62a
Message-ID: <20261215115054.4052254-1-arsenova@a7snv.com>
In-Reply-To: <2026-12-13-1-daily-reply-0001@kernel.org>
References: <G3Xw3NyPAgmXZsDjQH4tU2uS8QdQspfzFZ7_gCKdCbvxt2UOiN87itpBBIrEBVvbcCqNSAy5pguTtfkeVdjuQUXKO8t46Xq3bloTNrM2fqI=@a7snv.com> <2026-12-13-1-daily-reply-0001@kernel.org>
Feedback-ID: 235448903:user:proton
X-Pm-Message-ID: b5d9a99bbb5653a56a84bd4aba653de6f516cb67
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

On Sun, Dec 13, 2026 at 12:25:43PM -0500, Sasha Levin wrote:
> Queued for 7.3, 6.18, 6.12, 6.6 and 6.1, thanks.
[...]
> Please do, a test on 7.3.y would still be welcome.

Tested. 21139b3ac62a ("Bluetooth: hci_serdev: Fix use-after-free in
hci_uart_unregister_device()") fixes the oops I reported, but it also
adds a hang in a narrower case, so it needs a follow-up fix.

What it fixes: without it, the first unbind after setup has completed
oopses in qca_close(). With it, unbind works with the adapter up, down,
and with an HCI socket and the "ibs" debugfs file held open, and so do
10 bind/unbind cycles. Tested on a OnePlus 6 (7.3.7-based kernel) and in
arm64 QEMU with an emulated WCN3990 (7.3.8, 6.18.67, 6.12.121, 6.6.164
and 6.1.194).

What it breaks: unbinding while the controller setup is still running can
hang forever. The patch clears HCI_UART_PROTO_READY before
hci_unregister_dev() waits for setup. From then on nothing is sent, and
setup never leaves this loop in qca_set_baudrate():

=09while (!skb_queue_empty(&qca->txq))
=09=09usleep_range(100, 200);

Boots that hung in QEMU, with up to 10 unbinds during setup per boot. The
first two columns have the debugfs_remove_recursive() call in qca_close()
removed, so that the original oops does not get in the way. The last one
is 21139b3ac62a plus the backports described below:

              with 21139b3ac62a   without   with backports
  v7.4-rc3         2 of 8          0 of 8         -
  7.3.8            2 of 8          0 of 8       0 of 8
  6.18.67          1 of 8          0 of 8       0 of 8
  6.12.121         2 of 8          0 of 8       0 of 8
  6.6.164          1 of 8          0 of 8       0 of 8
  6.1.194          5 of 8          0 of 8       0 of 8

The follow-up is 0b70f26a31f3 ("Bluetooth: hci_serdev: Unregister HCI
before freeing the TX buffer"), tagged Fixes: 21139b3ac62a and
Cc: stable. It is in the bluetooth pull request of December 7, but I do
not see it in Linus's tree yet. It does not apply to the stable trees as
is. The backports I tested are:

- 7.3, 6.18, 6.12: these three, in this order:
    ee43bade37c4 ("Bluetooth: hci_serdev: serialize flush with transmit
    work")
    62fd917f6d2d ("Bluetooth: hci_serdev: stop write_work before closing
    the port")
    0b70f26a31f3 (the follow-up)
- 6.6, 6.1: only 0b70f26a31f3, adapted. The other two need
  disable_work(), which these trees do not have.
- 6.12, 6.6, 6.1: also 4e93c65f8782 ("Bluetooth: hci_qca: Do not write to
  the serial port after it is closed"), which 7.3 and 6.18 already have.

They also pass the normal unbind cases above on all five trees.

They do not fix everything. qca_serdev_remove() still powers the chip off
while setup may be reopening the port, and KASAN reported a
use-after-free there in 5 of the 40 boots with the backports. This is an
older bug: I also see it without 21139b3ac62a, in 3 of 40 boots on the
same five trees.

I would keep 21139b3ac62a queued, since the oops it fixes is much easier
to hit, and send the backports once 0b70f26a31f3 is in mainline. If you
would rather hold 21139b3ac62a until they can go in together, that is
fine with me too.

--=20
Thanks,
Yun Wang

