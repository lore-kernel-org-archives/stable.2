Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.27.42.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798015510;
	b=dF5VuSAI9EmHfoCS1LkGHv+C9n5qEOMGD/jH8LsKwTnyI/BvylbwTI2wv5zmio5z9AZT
	 asp2sp4r7z9fI81ZUWHsUcg39WQA+8G30+PjqBdwd5uMoSz3LvxriFqX8xAj5cutyzJfk
	 0S79qYdocF5+SUt+VBAfQaT3jZHH5qwSun3BTLQny0RvRirkSQDOtKVliiMlCMfMISxf4
	 mueWJ3wS2bFsrHDgavUjeeinyhh5AuIQrQnEQ2Oi09saAnLHpF+7qxZaNvrf01lAMuqUV
	 4kg1nVz07jfmpvRnBozqK6NRIwrel8haklNfR7Q1JD3cAeBFHCLWwiDVGkLvvxUAiQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798015510;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=iKYpt76pHmnA+zWnFJddgKiE4rtHBjRlZ02fwSeNIxc=;
	b=CWGA6L+oXGbgXNGLakLRWmJ+2AyE1lrJRnC0+bsX7mRF4n3otzSKdTg4UIgsJ1kkGjRa
	 iyODoTUaxaJkvuULokpfzFc6jIoYHJwY8fKQ2AobNeGBsd3nIUGPRY2JrmHY3pbXheQ8v
	 wWODiMHEVMXvefLrhXVNhkXwBgaUFtquIlkyzZt9B92h466qbtC4sPy+huu9/jfvJIr3F
	 ihNiXJP0GLKf+aNU6TXQD8qRW+cHuHrGL9vxsunXUPX1z9KaNh11UfwJUG5G4qJLH3c3K
	 Nrj6qDq+rgpTPAp808XVlNe30PvpBc6zabht+lPfCVdoO8vdpnOjU07LfkuRaixJ3VQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=free.fr;
	spf=pass smtp.mailfrom=free.fr;
	dkim=pass header.d=free.fr header.i=@free.fr header.a=rsa-sha256 header.s=smtp-20201208 header.b="Rbw3e/qJ";
	arc=none smtp.remote-ip=212.27.42.5
Received: from smtp5-g21.free.fr (smtp5-g21.free.fr [212.27.42.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BC05606A33A;
	Wed, 23 Dec 2026 08:45:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BC05606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=free.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=free.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=free.fr header.i=@free.fr header.a=rsa-sha256 header.s=smtp-20201208 header.b=Rbw3e/qJ
Received: from stf-laptop (unknown [IPv6:2a02:8424:8fef:6e01:f043:7ab6:32e9:2cc3])
	(Authenticated sender: stephane.grosjean@free.fr)
	by smtp5-g21.free.fr (Postfix) with ESMTPSA id 2C4256012F;
	Wed, 23 Dec 2026 09:44:53 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=free.fr;
	s=smtp-20201208; t=1798015508;
	bh=jhldchNo9suEX2/TIiJwkwdmY39oGm/iBSMIKLjuVTc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=Rbw3e/qJNGQdXoaIaNQ/0T02BoEKgwx7sSJY29PAseuvthE/WrYp8mYYnJ83JyqTw
	 mp+GxU1JpBoeEHzh0WbEMxHH3MpCph1V72WePWFZhDM2aYRIv9/VMwx7PHOXQeHC6D
	 20dhSKKSduZgODSlJbVjQIF9BbDZLiHjDk41JS9PejPz0GtYd7T1urILGiSmWf0BZ/
	 d7mybQ+gTW4YssYV+OSytnl2eYpw8BHhLEpjUyjI9IB9isWJ4Ubi7qT7LV8QgYE6tj
	 P1HBagj/auJUVoOnB2KQLljUMPHbJ5cZCTGDpSzUZBOZihLlZrwURV+DSdRzKp6/jo
	 yhuR/1MhKPBzQ==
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
Subject: Re: [PATCH v12 08/15] can: peak_usb: register the netdevs only once all channels are set up
Date: Wed, 23 Dec 2026 09:44:12 +0100
Message-ID: <20261223084415.23738-3-stephane.grosjean@free.fr>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <179765423179.3144.15198294531650507897@kernel.org>
References: <20261217-canfd_check_channel_idx-v12-0-adc1da3ca7b8@peak-system.fr> <20261217-canfd_check_channel_idx-v12-8-adc1da3ca7b8@peak-system.fr> <179765423179.3144.15198294531650507897@kernel.org>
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

On 19/12/2026 05:23, netdev-bot+sashiko@kernel.org wrote:
> - [Medium] can: peak_usb: deferred STARTED bit widens RX packet loss on
>   open

This is the point already reported on v11 [1] and v12 [2], and answered
in those threads. In short: before this series, the RX URBs of a channel
being opened already dropped what they received until the end of
dev_start(), siblings' records included. The window now also covers
dev_set_bus(dev, 1), which is what keeps the records of a channel whose
open fails from ever being decoded. The cost was measured on hardware
and is given in the commit message. Submitting the RX URBs only once the
bus is on would close both windows, but it reorders peak_usb_start(), so
it is left for a separate linux-can-next patch.

> The new comment says the records received until then are dropped "as
> before the open". I don't think that holds for the siblings

The comment is about the records of the channel being opened, which were
dropped before its open too. The sibling records received on its RX URBs
in that window are lost, as described above.

> On the single-channel PCAN-USB, pcan_usb_write_mode(dev, 1) sleeps
> PCAN_USB_STARTUP_TIMEOUT (10 ms) after switching the bus on. The frames
> received on the channel's own URBs during that sleep used to be decoded
> and are now dropped as well.

Yes: on the PCAN-USB, the frames received before ndo_open() returns are
dropped. That is the same trade-off, and the same later change would
remove it. Not changed.

[1] https://lore.kernel.org/r/179748354634.3144.15482603569876903137@kernel.org
[2] https://lore.kernel.org/r/sashiko-outbox-275465@kernel.org

Thanks,
Stéphane
