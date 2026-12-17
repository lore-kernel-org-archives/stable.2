Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.167.242.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526116;
	b=XEW8u39HwRK7taxlXxd1gcg3wlB8+rZaaqfjzdqJ8KkMvEXpQI3Lg8wJqvIy84JgUwpk
	 zTJ47SPt9ysPaUl3zb8cydK3doqoBHnH3jbIxRDzcyfscDmav6wLSE6bbiOpScCx73So4
	 aKfqlWTvNzEXkcdzwRLsoinOMV74o94IcDmTTJ7RY3F4AaJQ9CdUByXWm8Fyq3X8qD5GX
	 Y/woSYByzevhfC3mkxF3fc1zQJ9kizxhd7CCfAAIV9hjYk2cNtVjdmp6b/CcIoBSaSQUI
	 QeTqhLfjfQodLLCK//xzz0FtvhjRm2xSsnOFA4r6cRQIXCmEXtVsQfvXitKpdEQZuiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526116;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=ZJnlecY8pZVZOy6c596i7reymMyWWOaWDFVVwqLwE/8=;
	b=xFer4e02WqjYumf1TtKxTreSwIYAR6ammXgeS2n8INBAh/zzBfwKJQho59AbVbWF1Pgc
	 xY7JvbAJnuuxvcYpUGbQFuC3xnJ90xNI2DYabW9dmPVVRl/gzD9DMPMLkjWGu6pnyM4V5
	 5TWvuqYEf6cH7hIK5sNv/ZpVVf1Wk7CuEsQYaLW+N6+2SaHNoj7uVQmJt/IsfvC/y7lKs
	 k6BJHoj/hTRLa/8elWayZJpjZTX3GfQ17O6EPuNaMkJiLwVmRTllCkUTER1CV1Agq0cta
	 CQqtG1CV9iJmfpVL5HxeayG4ujLY4OFPZh+g7VJl7lQ3fZvWhz6rM9UNkMaAT+MSGJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ideasonboard.com;
	spf=pass smtp.mailfrom=ideasonboard.com;
	dkim=pass header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=O+Wp6RqF;
	arc=none smtp.remote-ip=213.167.242.64
Received: from perceval.ideasonboard.com (perceval.ideasonboard.com [213.167.242.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A81B606A31D;
	Thu, 17 Dec 2026 16:48:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A81B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=O+Wp6RqF
Received: from killaraus.ideasonboard.com (2001-14ba-7086-3000--a06.rev.dnainternet.fi [IPv6:2001:14ba:7086:3000::a06])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id 11414269;
	Thu, 17 Dec 2026 17:45:43 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1797525943;
	bh=FD8vcci0aGnhIAYz3XPkTMUhwB8xO8qYs1ExQinEjrg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=O+Wp6RqFaMgTuL4M8eT4euN/NNykef6Eo9w2ev6VHifWpOCmfBX+OkzjOkhf+8eYs
	 XPbJUPmRm9LQZt3bMZonLCNYBQ1y0OLJ6Tpy/mvq89D3hILiaoK4uBOlzkL/2KgJoq
	 FdKg3Jfj6VTjhI6LM3CHDpADcK6ASCezKaXgW/JU=
Date: Thu, 17 Dec 2026 18:48:31 +0200
From: Laurent Pinchart <laurent.pinchart@ideasonboard.com>
To: Yangxi Xiang <xyangxi5@gmail.com>
Cc: Hans de Goede <hansg@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Ricardo Ribalda <ribalda@chromium.org>, linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] media: uvcvideo: Fix lock order inversion in
 uvc_ctrl_add_event()
Message-ID: <20261217164831.GF3225@killaraus.ideasonboard.com>
References: <20261217153434.3949054-1-xyangxi5@gmail.com>
 <20261217162948.GD3225@killaraus.ideasonboard.com>
 <20261217163748.3968953-1-xyangxi5@gmail.com>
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
In-Reply-To: <20261217163748.3968953-1-xyangxi5@gmail.com>

On Fri, Dec 18, 2026 at 12:37:48AM +0800, Yangxi Xiang wrote:
> On Thu, Dec 17, 2026 at 04:29:48PM +0000, Laurent Pinchart wrote:
> > How have you tested this (on real hardware) ?
> 
> Dear Laurent,
> 
> I have not tested this on physical UVC hardware. I tested it on mainline
> 7.4.0-rc7 (with CONFIG_PROVE_LOCKING=y) in QEMU/KVM using the in-tree
> dummy_hcd and raw_gadget drivers to emulate a UVC 1.10 device exposing a
> Processing Unit Brightness control and a status interrupt IN endpoint.
> 
> On the host side, one thread loops VIDIOC_SUBSCRIBE_EVENT (with
> V4L2_EVENT_SUB_FL_SEND_INITIAL), VIDIOC_DQEVENT, and
> VIDIOC_UNSUBSCRIBE_EVENT on V4L2_CID_BRIGHTNESS, while a second thread
> loops VIDIOC_G_EXT_CTRLS and the emulated device streams valid control
> status change interrupt packets (with a 30 ms delay on GET_CUR).
> 
> Before the patch, this triggers the lockdep circular locking warning and
> deadlocks after 5 status events (0 subscribe iterations completed). With
> the patch applied, the same test completes 476 subscribe/unsubscribe
> iterations across 796+ status events in 25 seconds with no lockdep
> warnings and no hang.

I don't take LLM-generated patches that have been tested in QEMU only.
If I decide that this problem needs fixing, I may submit a patch (that
may or may not be similar or identical to yours) without crediting you.

-- 
Regards,

Laurent Pinchart
