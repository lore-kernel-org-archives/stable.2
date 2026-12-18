Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.167.242.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797578607;
	b=QzxnwhE/aUdgzjvQM4xUCxGRiOdMtAQvUe+4DUR2JCSqoY483/qM9Swmd9QxyURYhmQL
	 C4w+DifDm1MCTw73bhFKwac0dXG5fYVsab0d4vtzz1tYOPoZhaEBvbLzHSe7jw3Nfa1VA
	 z8SwRLudKB5zKOm8I++7ZwTc9ImWJLhwGwFXhTKXxUB+4lD0p2oyJ2nfb9HUVGSFaN2k5
	 IJxFx8CbfiUSRzs39f5YHRNhszBKmJdqwTTdn+BuojBU7K+/1qXKI4SNxKo7JlHgnFOM6
	 CP0Dx2WYshjuPT5LP/Y5l7yyIcTgZhzk9oX/tcVLRBjK0qbOff70zuT5ebGgMm6WUiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797578607;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=jY4CACr/DWqxOiqy9MWd7znKrSrPHiH/Ewpu78sw0vw=;
	b=NK8scfcnwFJaCV7SzlWxxt78bSfXpMBKELWW0Gxq8vXW8evXcRaJ8Sb8hZtQVQ/fao8a
	 7gVs0k3rPPfmTvZ/e1UnYux7FL1HQLAfb9+jgJHEFgxduDncqT2voAhVsCI/2kvGITU3+
	 DGh1dHrGFoLHtfWFGPYDfuCLVMPPSgyePCS+wwEVXnpR9T2z2+Pu+fPjcqlcVQJrHOKkB
	 oIHnOyiIDlSlHZ/yZX3yRG9iHDXpOPUk4Pb5iiXMSfqSHBROFQvqaW3UHJekAjQtn+lZn
	 14DeTIxxhaKQhvtbjxzD/HeyjxtoPAyOVDQxX3zktS/iXBTEpQSbdqORFjkIqKkFtHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ideasonboard.com;
	spf=pass smtp.mailfrom=ideasonboard.com;
	dkim=pass header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=ulaPRrWO;
	arc=none smtp.remote-ip=213.167.242.64
Received: from perceval.ideasonboard.com (perceval.ideasonboard.com [213.167.242.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6AED606A685;
	Fri, 18 Dec 2026 07:23:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6AED606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=ulaPRrWO
Received: from killaraus.ideasonboard.com (2001-14ba-7086-3000--a06.rev.dnainternet.fi [IPv6:2001:14ba:7086:3000::a06])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id 16B9A73E;
	Fri, 18 Dec 2026 08:20:34 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1797578434;
	bh=ptUFvXZt+TNsSwVkvdgzLAHKMYgpYzl5lEGi/enyS64=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=ulaPRrWOdCeLKu3qiiwSxBHWTO2028fPu2w3rrvmyiD6XjZS79wtvl3V2tjy0bC/z
	 LaHfAOUPkxierP8I/Z1EuGQ8hwxklyrk+aziQPQnoSk72dvA/ApLNvaNZpcFGItQLk
	 c1hQgQZFE9KhxsdLgBeUHAELxZrppyJ1iDungJ9w=
Date: Fri, 18 Dec 2026 09:23:24 +0200
From: Laurent Pinchart <laurent.pinchart@ideasonboard.com>
To: Keisuke Tsukuda <tkdkei@outlook.jp>
Cc: "gregkh@linuxfoundation.org" <gregkh@linuxfoundation.org>,
	Neill Kapron <nkapron@google.com>,
	"linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>,
	Dan Scally <dan.scally@ideasonboard.com>,
	"stable@vger.kernel.org" <stable@vger.kernel.org>
Subject: Re: [PATCH] usb: gadget: uvc: handle SEND_RESPONSE from 32-bit tasks
Message-ID: <20261218072324.GA1065684@killaraus.ideasonboard.com>
References: <20261215010028.65069-1-tkdkei@outlook.jp>
 <2026121724-brought-edginess-0104@gregkh>
 <20261218034002.33549-1-tkdkei@outlook.jp>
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
Content-Disposition: inline
In-Reply-To: <20261218034002.33549-1-tkdkei@outlook.jp>

On Fri, Dec 18, 2026 at 03:40:05AM +0000, Keisuke Tsukuda wrote:
> On Thu, Dec 17, 2026 at 03:49:24PM +0100, Greg Kroah-Hartman wrote:
> > > +	if (cmd != UVCIOC_SEND_RESPONSE)
> > > +		return -ENOIOCTLCMD;
> >
> > I don't understand why you are only handling one of the cmd options
> > here.  Either handle them all or none please, don't let userspace be
> > confused as to what is happening.
> 
> UVCIOC_SEND_RESPONSE is currently the driver's only private ioctl.
> The V4L2 compat layer handles standard VIDIOC_* commands before calling
> this callback. The check does not serve a purpose today, so I'll drop
> it in v2 and pass commands reaching the callback to video_ioctl2().
> 
> > And as this has never worked before, why add it now?  What 32bit-only
> > userspace code needs this?
> 
> It affects any UVC gadget application built for a 32-bit userland
> running on a 64-bit kernel. 32-bit Raspberry Pi OS on BCM2711 devices,
> including the CM4, uses that combination. From kernel 6.18, Raspberry
> Pi no longer supports 32-bit kernel builds for those devices [1].

Why don't you run a 64-bit userspace ?

> A 2019 commit in Android's Qualcomm kernel tree describes the same
> uvc_gadget failure and fixes it in the V4L2 compat layer [2].
> 
> The gadget passes UVC class requests, including streaming probe and
> commit, to userspace. I tested this on a CM4 with an Ubuntu arm64 kernel
> and a static 32-bit ARM gadget application. With the unmodified UVC
> gadget module, SEND_RESPONSE returned ENOTTY. The Linux host then timed
> out on GET_CUR(PROBE), failed to initialize uvcvideo, and created no
> video node.
> 
> With the compat patch and the same application, the host registered a
> video node, read Brightness via GET_CUR, and dequeued 12 YUYV buffers
> at 640x360 and 15 fps.
> 
> [1] https://www.raspberrypi.com/documentation/computers/linux_kernel.html
> [2] https://android.googlesource.com/kernel/msm/+/7c768b0821f0a1f057adb69b6dc97de3914ecf12

-- 
Regards,

Laurent Pinchart
