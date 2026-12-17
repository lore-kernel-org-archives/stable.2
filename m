Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.27.42.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797518282;
	b=HYv2yOS/RiS2NQPxp4EWjH2WqPei+ljNJ//2r5y/gEx6A2QDTwRYZbYD5jlIl+Bj9i2m
	 c34e4j7adVD6N5jemI4PIjz+kcSFvMKHYjDRAQbPoiKKjegXXubr4hOHbuvvWjGtjKgOY
	 FO1GscRPxCuOZd7p/9Ou5Yfe4OHsr0mMxT3jOapXkYqWxvFzI0zUxLxOxNy/Vv7nJ14zV
	 ywxd7kxYnapriqjEpGhYiP5B7NMVJnwzI4FUbV9GzcB1K5FF0nk7DHBbV7oakBVgyu9GJ
	 UpoDbFQfaO7PELnb2QnmU5hxJcE4mKeVVbyU45Qxdew3VAiEBpQsopFxJd+yQmqmckA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797518282;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=0VehJ3rq9IghRq1A1mpRBcEKf8SVP93aWjb0vILUqBE=;
	b=OHhwj9fZFQ80tXumvE5Jcmn99LiAE1aeYEIvGDITceQEWPm1jobXf6Lw4IeX1vNLUw0O
	 y/B5zDl3CgNN2L7N1D+vvpQZeZXDF3WAkJzht2l6jtv/s3Wkz5otrnkUSJ5lDE1Wdchnv
	 ekb4NOmpE2zKb0XAegdlM6Cb29+P4ESGLIvcWKRyBgTvvfuMzRWWCwNFj8FSZn+gDcoS+
	 BXYbrLMFMJAXssGw/D8l7Hm0SgttiocOSRmzQW6kUd/ez+QKy+/N0fWubL7pQJTUFLeQB
	 KmTtQopHrUVvxmxVXvwJQqagDA8VHm2ywkjgD5EiPsqHEfViqjec8Uav3Tnllp5Hn3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=free.fr;
	spf=pass smtp.mailfrom=free.fr;
	dkim=pass header.d=free.fr header.i=@free.fr header.a=rsa-sha256 header.s=smtp-20201208 header.b=hGhTb0dw;
	arc=none smtp.remote-ip=212.27.42.5
Received: from smtp5-g21.free.fr (smtp5-g21.free.fr [212.27.42.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6085606A31D;
	Thu, 17 Dec 2026 14:38:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6085606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=free.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=free.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=free.fr header.i=@free.fr header.a=rsa-sha256 header.s=smtp-20201208 header.b=hGhTb0dw
Received: from stf-laptop.peak-system.com (unknown [IPv6:2a02:8424:8fef:6e01:4eab:56c7:78de:7f5e])
	(Authenticated sender: stephane.grosjean@free.fr)
	by smtp5-g21.free.fr (Postfix) with ESMTPSA id B29A55FFB1;
	Thu, 17 Dec 2026 15:37:44 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=free.fr;
	s=smtp-20201208; t=1797518280;
	bh=JJpdNGrD8dIUPlEIxJHltIySC8PEHowmwqebkYNoG44=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=hGhTb0dwEGKZkDAulmuvykOX79TptW8RsQ1JXuTZKjjEcZKL+gAoRTUL0bsHNRL02
	 H0OkL2UpNxGu5Dv0+M89gRAKd1WfidNpHHQISQkEtLCF7ZBPhx6W7nFj8Mw3BRA06/
	 kb6rm4tyJ6lHxkAj7W+v5BRqvcnilTSRQmRUEGZvw8fHFBlGbF7+PfLuiNN45x5i6c
	 XT/4qgELhyxEe7rSHCSNt6UhUbXbdAGOvKXWV6j6HbPfJgndTer/UpJaLgY/zi+elb
	 IwTZkZCwhaqqYTEAg4RHymdTJfzMduAuviiP03THFeAGk6Cr0xxurKBbRy285r2Uqi
	 p+rU9bwDV3/fA==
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
Subject: Re: [PATCH v11 12/15] can: peak_usb: don't return an uninitialized PCAN-USB CAN channel ID
Date: Thu, 17 Dec 2026 15:35:05 +0100
Message-ID: <20261217143506.80808-7-stephane.grosjean@free.fr>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <179748354760.3144.406026677583472250@kernel.org>
References: <20261215-canfd_check_channel_idx-v11-0-f90986b7ff65@peak-system.fr> <20261215-canfd_check_channel_idx-v11-12-f90986b7ff65@peak-system.fr> <179748354760.3144.406026677583472250@kernel.org>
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
> Does the PCAN-USB Pro variant have the same disconnect window leak, but
> with 4 bytes instead of one?
[...]
> The later patch in this series, "can: peak_usb: pass the dev_num argument
> of PCAN-USB Pro GETDEVID", fixes this by changing the call to:
>
> 	pcan_msg_add_rec(&um, PCAN_USBPRO_GETDEVID, dev->ctrl_idx, 0);

Yes, and that is why it is fixed by patch 13 of this series, kept
separate because the missing argument also sends undefined bytes to the
device while it is connected.

> [Severity: Low]
> This isn't a bug introduced by this patch, but should
> pcan_usb_get_can_channel_id() fail for a disconnected device instead of
> reporting success with an ID of 0?

Same point as the Sashiko report on this patch, answered in its thread:
the command helpers returning 0 once the device is disconnected predates
this series, and making the ethtool EEPROM operations return -ENODEV
then changes their behaviour, so it is left for a separate
linux-can-next patch. Not changed in v12:

https://lore.kernel.org/r/20261217-canfd_check_channel_idx-v12-0-adc1da3ca7b8@peak-system.fr

Thanks,
Stéphane
