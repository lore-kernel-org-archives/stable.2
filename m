Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.27.42.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797518266;
	b=ErpBgMb7MoOWsA7L3j62l1FPMCcO/GWrKH1i1/eHkWHtJH5v7pgKJxGp6kinnzF0tEa/
	 eiQTJ8AXX3Elbot2Q+UoEDnj+XP6qfmpWcXWtzrHYqSEZeeHM/S7mmUKCwfc8t6ry28L9
	 Z2zpT+Q0SDAQxQZociHTcsfhEn2Hj33OetV4chzofHkwcEDM3d74EQejGlETRUuDuaIu/
	 jcZ8LRQXYDNKk2hu2LihD0D0GLX+P7BwlxjDspp/JYT3iyHlDWcGA9w+rxqGp3aCTC3nd
	 2yFIbHMQFViZX+gvEkO9FbVcx5QueKDGgGFuSOTUBedEnnyFttDhHjXK5hZV7aPNvrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797518266;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=G8OMHWHN80Z5jboLgkydqgkViJvlBSdDOKiIgsYmMfk=;
	b=Ai6Ny8QxkOPgHf9rgcKrwgCH3HQnpVcov5EJfTLnY57dAtGeT2jzZryXg6dzWKIMppzC
	 /yww8tsR+ZeivK+EwPfhpS2UJgOSkN6vVMcXnHUQ/D39YLWvuG20M3BIsPDHlhUgqAI71
	 QgAesB91lwJ4/0dmIa72QiQ+xGBPkY5Xm2+e2ik1TTAoGXt3fN6zFeox3rDdx0ZGoo35j
	 vL5E04eImBxBQvykMkNskPvB8HvsTYL1kgobBRqwbUARWY1AWkbGEFHLgOuG2aZTLAERq
	 1/OxOV99wA2i+cwykc6RDkqy/hiOrNBlUP1ImXwnrwJFtp8z5zeNPmhozYN/G9pr5DQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=free.fr;
	spf=pass smtp.mailfrom=free.fr;
	dkim=pass header.d=free.fr header.i=@free.fr header.a=rsa-sha256 header.s=smtp-20201208 header.b=te1vn7al;
	arc=none smtp.remote-ip=212.27.42.5
Received: from smtp5-g21.free.fr (smtp5-g21.free.fr [212.27.42.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28E9E606A31D;
	Thu, 17 Dec 2026 14:37:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28E9E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=free.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=free.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=free.fr header.i=@free.fr header.a=rsa-sha256 header.s=smtp-20201208 header.b=te1vn7al
Received: from stf-laptop.peak-system.com (unknown [IPv6:2a02:8424:8fef:6e01:4eab:56c7:78de:7f5e])
	(Authenticated sender: stephane.grosjean@free.fr)
	by smtp5-g21.free.fr (Postfix) with ESMTPSA id 933555FFA3;
	Thu, 17 Dec 2026 15:37:28 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=free.fr;
	s=smtp-20201208; t=1797518264;
	bh=G8OMHWHN80Z5jboLgkydqgkViJvlBSdDOKiIgsYmMfk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=te1vn7alzoz4dAUwJ0D95pAQbvXlxs3BS/XXFJFKPW8K4AKzg8en1TgzabaTZu0gk
	 y2unD/ZISp/M+PHU1hZlwAYIWYfJGvjqQhIIm9pc/LJh8oqWkXtLA6iLZp0YLkgv8S
	 7nVI5jgM6sBxU9FbfSYkkIi7Jylx/mDPqywttUVDLHSAcsfYmRbn+/LbBeQajEvIdS
	 PL312ujoV0ggTb9laJXAqgAeohw968u6C8+WW7jgNZzNcYGZ8LJlH7gJTxLT7z1F7P
	 pFazJ5ymzwbHQeUrlMUSuU24pAKThdYqJnSzutK3mxLoKZnRfdGXMVkX9RnpUWxNZo
	 A8nbwNsllFa7w==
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
Subject: Re: [PATCH v11 08/15] can: peak_usb: register the netdevs only once all channels are set up
Date: Thu, 17 Dec 2026 15:35:04 +0100
Message-ID: <20261217143506.80808-6-stephane.grosjean@free.fr>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <179748354634.3144.15482603569876903137@kernel.org>
References: <20261215-canfd_check_channel_idx-v11-0-f90986b7ff65@peak-system.fr> <20261215-canfd_check_channel_idx-v11-8-f90986b7ff65@peak-system.fr> <179748354634.3144.15482603569876903137@kernel.org>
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
> [Severity: Medium]
> Will this make an open of one channel drop frames on its siblings that are
> already running, for longer than before?
[...]
> So the drop window now also covers one USB command round-trip on the FD
> adapters and two on Pro. The CAN frames and status records lost in that
> window are not counted in rx_dropped.

Yes, this is the issue Sashiko reported on the same patch, answered in
its thread: the window is not new (the RX URBs of a channel being
opened already dropped what they received until the end of
dev_start()), and it now also covers dev_set_bus(dev, 1), i.e. one
command on the FD adapters and two on the PCAN-USB Pro. That is the
price of never decoding the records of a channel whose open fails,
which was the issue reported on v10. The records dropped in that window
were never counted in rx_dropped, before this series either.

> The close side was shortened on purpose with usb_kill_anchored_urbs()
> right after clear_bit(). Could the per-URB check be relaxed on the
> multi-channel adapters, so that the open side does not get longer?

The first version of this fix did that, and Sashiko found that the
timestamp records, which are not per channel, were then decoded before
peak_usb_init_time_ref() on the first open of an adapter:

https://lore.kernel.org/r/sashiko-outbox-254537@kernel.org

so it was dropped. A narrower relaxation, or submitting the RX URBs
only once the bus is on, would shorten the open side, but both rework
peak_usb_start() and the RX path, so I'd rather do that in a separate
linux-can-next patch than in this series of fixes. Not changed in v12:

https://lore.kernel.org/r/20261217-canfd_check_channel_idx-v12-0-adc1da3ca7b8@peak-system.fr

Thanks,
Stéphane
