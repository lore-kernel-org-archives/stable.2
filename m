Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797331574;
	b=gErDcV1ArZGm5u8wNYTbv2kVZ5AKyUsmj+ExLwUpvZ6FfoPa5eNGebGl7FM2ZIgbK034
	 EH6rENVt58PvASOoJAoAXRAncf76MnvAe/p95H5MNoC23aaGKUtuiJE/dkcy2TALEdiZ2
	 mTci7N/JHiETcJje5ueZjkZDZwcdFIEz/s7kuiXnQP0LQ3xC0FepGIItv80EBdH49qMGM
	 HVK99bcGysP1NWP5SUGmzi7azPagmfPiUOgCfM+TFMdz4u6wW44Q4w7agEEUdVuidngSj
	 PUzPzQH4wb2nuh+JklWb/9uG+HS5bgz1GYojKdL6HSyfqnY9qFbfCg0e9vg/V2r3iqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797331574;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=cf/ARo1fpufuVmNSUlIfQaQ1DyLgDg56UaM1n8Zo8S0=;
	b=h3uEhtU9TzHoqILI8KwzO+46wesUz80NPplg0pANmACONaXBGsyaHyL8GBMrGqQ28HiJ
	 avQ43gTxvBbrwSROc4z2r4q1y7LFexbtuY8KJ0SfVivI/fNrDHBKSKviHgEXGF5bIiECp
	 /ryLjD+j64HlS2kpdY0EXW5ottK5++Av8pb+B5WRv6FpPlbMLHRXllRHB4o3lr7+SAAsP
	 11XkY2UgramHOKFqhS3epVQoB9Lvtf98tUZ0KyfvK5DiO2WvreQM0RqRK0TTE5+26mWnZ
	 LwmF9bBEO/9uRylLprby5uNdbYu6F8tsvrSGQPfw3o6fgWBZUzdq/tjk7G6B/r6yzDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hucNPD6+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F5FF606A31D;
	Tue, 15 Dec 2026 10:46:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hucNPD6+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2770A1F01564;
	Tue, 15 Dec 2026 10:46:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797331573;
	bh=cf/ARo1fpufuVmNSUlIfQaQ1DyLgDg56UaM1n8Zo8S0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=hucNPD6+V49//MwBYN+lD6dtPmnrizatTWOWRY93evDkWKdiOrfNatb9itKGGGdlN
	 l10P/aHnxdxAfYWDOk5KmiCrqmjD5dcWNEFk5ub0136uU47G91kMfso4cIE5dYDy+X
	 iJulcw2rhv+TNEXX4c2h//Uxwu0OtD1xZ2op0J5U=
Date: Tue, 15 Dec 2026 11:43:10 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Mingbing Zhai <zhaimingbing@cmss.chinamobile.com>
Cc: Neill Kapron <nkapron@google.com>, firefly0158@163.com,
	linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	syzbot+7b70c4a6021fd49c4151@syzkaller.appspotmail.com
Subject: Re: [PATCH] usb: gadget: f_hid: reject a report_length of zero
Message-ID: <2026121528-unlimited-unmoral-0292@gregkh>
References: <20261215103925.1323-1-zhaimingbing@cmss.chinamobile.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261215103925.1323-1-zhaimingbing@cmss.chinamobile.com>

On Tue, Dec 15, 2026 at 06:39:25PM +0800, Mingbing Zhai wrote:
> F_HID_OPT(report_length, 16, 65535) only range-checks the upper bound,
> so a report_length of 0 can be written through configfs.  hidg_bind()
> then programs that zero into wMaxPacketSize of every endpoint
> descriptor, and usb_ep_enable() warns about the bad maxpacket when the
> function is bound to a UDC:
> 
>   usb_ep_enable: ep1in: bad maxpacket!
> 
> Reject it at the configfs store, like the interval attribute already
> does for its own range.

This feels like a lot of extra code for something that doesn't matter
(i.e. root only can do this, and it's not a failure either.)

So why should we take this?  Have you hit this in real systems with real
userspace configurations?

thanks,

greg k-h
