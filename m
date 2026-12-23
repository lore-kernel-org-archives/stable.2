Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.27.42.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798015486;
	b=BQTW6AdBf6xu9sXCF09BuOnu1AAE3OtIFR+1fImHRLcyd2DgKmKbSeaoVRg1dKB1DS4m
	 3F1WkeN+83D0r70hM3ddBwAw3Gvs9WtBErVrjPjM+hMmQBddt+Pg7520oa7jOH+0g/xSa
	 v5MHzsWTYcvrNVnKGT3eVskkgpYkyKC2OHSouQMhe8R8pzDa2NNLlkTm1gw4u4gz0O7V9
	 iSCLQ/auw2H3oGGsVsRqcTICTzaDBo6URtVYRW70ncCBtEO49KTeVaQTLpWN16gtivDTF
	 r1vBaP5jtD1aPTf2MwA44kYgSvZdhM4bGofZufliRZhg8hz+jbu9qIX7a/eLRiJCA5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798015486;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=eGx9bflTUbnNGNqdvtjkzdR8bLbdYub6Qal9sOkqSok=;
	b=Zpjw/7rJrQJXSl6/7oXlL9Av0y99h6bBkW2AcfLq7HbPbfuKiutsUUTNsxMGgXxHyWnG
	 1ljFFWZRgYKj08bVedGDNDLI0FvUtI3UJiu2ojPcJ0lQFDek0iekFbY/VYdLqJRLg413D
	 kIpy+FZK10//hDyQYVkH0EzM0wYqlfWM9zbf3udZgzGGpQpW/RNkDP/hWrh21epHlJFYS
	 /0kAKFuMXoGt36KDXnhGEhdnCfb3jZQ5PAc0nRU94/Qbgfyx7IVBK0B+1bFHOgBdVo3BH
	 Q4HwiD8swLwrNYBQbWg2OZLB7l4Gm/SrvHFu50bjnF8Q4xptDn3jTUoGPj7uxgOsRdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=free.fr;
	spf=pass smtp.mailfrom=free.fr;
	dkim=pass header.d=free.fr header.i=@free.fr header.a=rsa-sha256 header.s=smtp-20201208 header.b=pDOXIhRq;
	arc=none smtp.remote-ip=212.27.42.5
Received: from smtp5-g21.free.fr (smtp5-g21.free.fr [212.27.42.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D15DD606A31A;
	Wed, 23 Dec 2026 08:44:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D15DD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=free.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=free.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=free.fr header.i=@free.fr header.a=rsa-sha256 header.s=smtp-20201208 header.b=pDOXIhRq
Received: from stf-laptop (unknown [IPv6:2a02:8424:8fef:6e01:f043:7ab6:32e9:2cc3])
	(Authenticated sender: stephane.grosjean@free.fr)
	by smtp5-g21.free.fr (Postfix) with ESMTPSA id 9D53360137;
	Wed, 23 Dec 2026 09:44:22 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=free.fr;
	s=smtp-20201208; t=1798015477;
	bh=wjPDcJiK1zW9ga2D7sJ/fmvSTvCIOljNUgicVrPhRqc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=pDOXIhRqHWJyaQcMwBoam95PKIJKMQ/sW4BSrqMrgntZVzsrrh6k8SKUxCgoiOI8W
	 EMXVhKtjgq6IX3tkeSzIV2cTZdvTfK/r1fzObUcSlsKzfZwVuDs8DBu7D07CG+ypeR
	 eUEE0iiJITm8DFfNLyphN2/eqEeszz+WTsMLiy+imcI5N24H++TrtCZnwQABGG8Ih2
	 7fQBKejsS6fWydbIl/kJm+Uq3YiEGrUgvLOj+Bsf3K7eRWEOP1XneNSuyQ6XxPrIC3
	 mSRklJqrnZokQxP1MDmfigm2awzj6GfV83SSbq2wBtvrhcSYgzjnXs0CCnEt+ddQez
	 hJRqyiygTLw2A==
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
Subject: Re: [PATCH v12 05/15] can: peak_usb: harden channel handling in PCAN-USB FD
Date: Wed, 23 Dec 2026 09:44:10 +0100
Message-ID: <20261223084415.23738-1-stephane.grosjean@free.fr>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <179765422900.3144.7385708276606322830@kernel.org>
References: <20261217-canfd_check_channel_idx-v12-0-adc1da3ca7b8@peak-system.fr> <20261217-canfd_check_channel_idx-v12-5-adc1da3ca7b8@peak-system.fr> <179765422900.3144.7385708276606322830@kernel.org>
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
> - [Medium] At this commit, a record for a valid channel number (<
>   ctrl_count) whose slot is still empty makes the FD decoders return…
[...]
> When the channel number is valid but its slot is still empty, this
> -EINVAL propagates out of pcan_usb_fd_decode_buf(), and the rest of the
> URB is skipped. Can that drop valid records for a running sibling channel
> that are multiplexed in the same URB?

Yes, and this is intended at this point of the series, as the commit
message says: such a record is treated like any other invalid record.
As you note, patch 8 makes an empty slot unreachable for a channel that
is set up (records of a channel that is set up but not started are
skipped, and the decoding goes on), and patch 11 leaves a single
rate-limited dump of urb->actual_length bytes. Not changed.

> - [Low] This commit carries a Fixes: tag (0a25e1f4f185, v4.0-era) and
>   will be considered for stable.
[...]
> The prerequisite has no Fixes: tag. Only its own commit message says "The
> next patch relies on this". Could this commit message mention the
> dependency too?

Right. This patch has no Cc: stable, but its Fixes: tag may still get it
picked. I added this paragraph to its commit message:

  This patch depends on the previous one, "replace open-coded bitmask
  operations with bitops", which turns the PCAN_USB_STATE_* flags into
  bit numbers for set_bit(), clear_bit() and test_bit(): a backport needs
  both patches.

I'm asking Marc in reply to the cover letter whether he wants a v13 for
it or prefers to add it when applying.

> Pre-existing issues:
> - [High] The PCAN-USB Pro decoders were not hardened like the FD ones.

Fixed by patch 7 of this series.

> - [High] Use-after-free in the probe error path of peak_usb_create_dev()
>   (pcan_usb_core.c).
> - [High] Netdev is exposed before dev_init() completes.
> - [High] At this commit, the FD decoders only reject empty slots.

All three are closed by patch 8, as you note: the netdevs are registered
only once every channel is set up, the decoders skip the channels that
are not started, and peak_usb_ndo_stop() calls synchronize_net() before
close_candev().

> - [Medium] At this commit, when dev_decode_buf() fails,
>   peak_usb_read_bulk_callback() dumps urb->transfer_buffer_length bytes.

Fixed by patch 11.

> - [Low] When probing fails after pcan_usb_fd_init() has sent
>   drv_loaded(1) and set the LEDs to PCAN_UFD_LED_DEF, the error path…

True, and not fixed by this series: the probe error path doesn't call
dev_exit(). It only leaves the device in its "driver loaded" state until
it is replugged or probed again. I'll address it with the other
pre-existing issues listed in the cover letter, in a separate patch.

Thanks,
Stéphane
