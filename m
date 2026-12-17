Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.27.42.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797518154;
	b=2ez2L4YWX+zADJHEYJPhEEpI03f3Ha4p9l9X6Y7grnxtq3FWEmjmBFrtHrwlMKrTK39Q
	 nj95TUxeI1tUXldTn044vBI9Q9k2UVlluS965U0DayTy6aT4UrbYwyW5sOv86gBPstTLc
	 8vIaPN30b+fsClFmdwsY+gN89jtvY3SUruZc7h2teoL8spuWFr91W1JeYRBAmTj3zFCbH
	 Bq/LjDa6WlD9eEXzUmJApZxkjJxK+graUXE2cvGNzpL0y2trdi/YOaK3EHqv3rRiWUxc/
	 zWmfKPN0YbX9OBNuW4R4fIqJffIiOFUl8o0VUKP6ifEBE2ONt4RTqN/YeWVVkRxgTbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797518154;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Y8qkZcg3hqnLU3fmk9rBFmTvm6uDqw0hxoMz5Qrkbjo=;
	b=ycDwnXQYskxXvXmnAQpZbvYvX9NWYsn/Lo2Ryb4qJh5XjRPaPuDILfdYgiGhkTvlWwN3
	 ktTwBDgNz2NX4Qua9W4qXu8y+fsJ7QI8F7lvLIY9U1xOq405+Df1dsDNyVI8YgFdVQfBb
	 CrL0d5v6hBNisMkOWceNDcLdmm9X/tGSvzxPIWoiSlNGPcI9mYjg3r7P5RDdpq0ODTEcl
	 8FFpha/ezDyfbs4TDln8egjAwUQr6sgP3QArmlbcJyvFSDZDPDbzrY7sO3sLQSml9+K6F
	 QMT+HWmfMQAkNpas7zsv10frhV8Cv2L76fLRKo5lM1Jmnu6fgNUQJ5QQmJ9UoNkDxrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=free.fr;
	spf=pass smtp.mailfrom=free.fr;
	dkim=pass header.d=free.fr header.i=@free.fr header.a=rsa-sha256 header.s=smtp-20201208 header.b=CvwrXCPk;
	arc=none smtp.remote-ip=212.27.42.5
Received: from smtp5-g21.free.fr (smtp5-g21.free.fr [212.27.42.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 803FB606A31D;
	Thu, 17 Dec 2026 14:35:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 803FB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=free.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=free.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=free.fr header.i=@free.fr header.a=rsa-sha256 header.s=smtp-20201208 header.b=CvwrXCPk
Received: from stf-laptop.peak-system.com (unknown [IPv6:2a02:8424:8fef:6e01:4eab:56c7:78de:7f5e])
	(Authenticated sender: stephane.grosjean@free.fr)
	by smtp5-g21.free.fr (Postfix) with ESMTPSA id 477A760136;
	Thu, 17 Dec 2026 15:35:36 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=free.fr;
	s=smtp-20201208; t=1797518152;
	bh=aHpweJRkEI9h7Shd+GXycF6b6Qn8z6tpu7V7aS/4TP8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=CvwrXCPkTAWAM6mGf/PCDWUgRFNG9lg2XRQ+QeFHGbmmrE5Ck6XlBac5FfLNNpJUl
	 Jeeqa3/zHCnRP0xlaELH1OfeuNrMs27t2+9juVFr9YFDSKmVbMW+BE5RVpRDEV57tl
	 IH2r4wjTwYvT5xl0TbXpUH+djVX25hFrW80HCU0+GRz8DTWbb8rR3fHjiIs+2STVBU
	 WFROV+6RUqA2Yr1AC1QVw6tL7bOM741yOt+pgqxOJslyyCNNV12g15wzpOOVnq71oN
	 2bw1Xn2C/w21+UZ41rJO580TuhvQBRMMI3Gx4wIk4FTaORLXj4sAVNETdxW2676jBW
	 eB6zwSAw2Sxog==
From: =?UTF-8?q?St=C3=A9phane=20Grosjean?= <stephane.grosjean@free.fr>
To: netdev-bot+sashiko@kernel.org
Cc: s.grosjean@peak-system.fr,
	mkl@pengutronix.de,
	mailhol@kernel.org,
	wg@grandegger.com,
	error27@gmail.com,
	lukas.magel@posteo.net,
	linux-can@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	tristmd@gmail.com,
	tristan@talencesecurity.com,
	stefangun@pm.me,
	joasantonio108@gmail.com,
	stable@vger.kernel.org,
	kuba@kernel.org
Subject: Re: [PATCH v11 05/15] can: peak_usb: harden channel handling in PCAN-USB FD
Date: Thu, 17 Dec 2026 15:35:02 +0100
Message-ID: <20261217143506.80808-4-stephane.grosjean@free.fr>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <179748354374.3144.10339155198450567333@kernel.org>
References: <20261215-canfd_check_channel_idx-v11-0-f90986b7ff65@peak-system.fr> <20261215-canfd_check_channel_idx-v11-5-f90986b7ff65@peak-system.fr> <179748354374.3144.10339155198450567333@kernel.org>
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

On 17/12/2026 05:59, netdev-bot+sashiko@kernel.org wrote:
> Low priority / nit picks for your consideration:
>
> - [Low] can: peak_usb: spurious netdev_err() on -EPERM in
>   peak_usb_read_bulk_callback()

Fixed in v12: peak_usb_read_bulk_callback() no longer logs a resubmit
that fails with -EPERM, as the URB is then being poisoned or killed on
purpose.

> Pre-existing issues:
> - [High] In peak_usb_create_dev()
>   (drivers/net/can/usb/peak_usb/pcan_usb_core.c) at this commit, the…
> - [High] At this commit, if pcan_usb_fd_init() fails for channel 0 after
>   allocating usb_if (e.g. pcan_usb_fd_drv_loaded() fails), its…

Both are closed by patch 8 of this series, as you note: the netdevs are
now registered only once every channel of the interface is set up, so
no netdev can be open while dev_init() or dev_free() runs, and a
dev_init() failure no longer goes through unregister_candev().

> - [Medium] PCAN-USB Pro decoders (pcan_usb_pro_handle_canmsg(),
>   pcan_usb_pro_handle_error() in…

Fixed by patch 7 of this series.

https://lore.kernel.org/r/20261217-canfd_check_channel_idx-v12-0-adc1da3ca7b8@peak-system.fr

Thanks,
Stéphane
