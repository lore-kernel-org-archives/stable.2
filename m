Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797516290;
	b=vvWB9dr2X3mjuibB2rwXJLvR/aSpbfoGOMYV3nA1OwFwvWH+G0WKtxq24aGwlmYrrXTI
	 j67brEauaE0jNs0WmB8pMnjosnooD2RKLwRG1rWXiMpGTwGJXPJfj7ORpZyaNyVjAWKVm
	 vnK+yBCgoy0ahko8JgpuqnT8dLVWd6BAEuON/4p/Ey8n8P3hgCYNFmSfIAfnagjJPVRzL
	 1WplriVnxsWcUdlfDt5rVQHynXA6ozXs8z81aFDVHXTSn3/Bj9BYVUED63z6sI5rgCfFi
	 X6K6Kpx77dnld/4dQQUaASNmSNHoZxcIzRAJlfOATeCgzjBlm/FkkSjsxAII1lLmlxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797516290;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rJ2l5wdyRzlrAEE/nzITrbrFudq/l57/RjaJyU20llU=;
	b=wP5Wp/6Dey8Bn/gbHFmRQ7cRqQcVWzQDpcF4wQWVjUmOy+mc+WcCwWGNbSGMaT5DsM7y
	 VAvl4W012zY01V+JsvYx3KefAerFNOVTU1PlydhUkpdOrdxzewsPPqTHg4bukFE1SEZ0I
	 GWC3dcVbQtKw/uNkpRwQikAEUhxPd6naXaIwZ+AG9PdKR46NfVuPZCVW7I4Oc3xQVsU+v
	 qB9saTpmiGV/FRcB6SFpgheK7LIT6aPoZ+eK/8rPJyzV79fmFt5QM8uyfV1MK8bN8+A0s
	 AE1QS6sP7MsJJXh16NnV9K4RTFrRcXwitlMVG3kYz3au1HiLfPM9Dc1x9qeikThPYyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="hBvYE/sv";
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0318C606A32F
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 14:04:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0318C606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hBvYE/sv
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3b602512f9aso392540a91.1
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 06:04:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797516289; x=1798121089; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rJ2l5wdyRzlrAEE/nzITrbrFudq/l57/RjaJyU20llU=;
        b=hBvYE/svQQeehfn5HRI0kqoghmGY1KQACxjU+qLNpW9FwJuYbOFfKlx/x9nTeN8+js
         NqGfc+c0xL4Qiq5eszWYHz+F7MsFA5/0/2bDoC5vd8mcqgLE6NAibYkO9DYBOAsqpzJf
         F31XxKOUTI34jx7DPfQ7FJHsjI8yA3pue7pfdwyK0v3DRHHOJowcGdlHi600Y7Yj5ehk
         t9lNoTwEgHfblV18Cv9S8vIG0KVxOW4mlgXVqePEdbBp5GVOgbUgf8JhF5BeYsyXG/sv
         0Vovi9v86KGGWUnxqdVBwFswDhS7I7eTaEZ83SyQ7HEY1nDzL6UCdlrMaNEXribTbBkM
         ak4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797516289; x=1798121089;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rJ2l5wdyRzlrAEE/nzITrbrFudq/l57/RjaJyU20llU=;
        b=D1VfJU/NfawwQTG6PU8SuSTHqWciG55fniTFs/E+N7jLpNFSKPT/+MFRPIdF1XwbOL
         qe2g1P6AwRSwNEK1apzhNHNyQImNF0szI+KEF/C0OTPODKHma52mzXz2DnJvaqwb1nYl
         D24XH5n2VXSaZc8LbzQxabyeENq+xNt6wdUEpU7zSrxUgJyaXlM3eKIE/hc0Az1Bkj0w
         8pXe+MtvWpOX85LHRUXmUuB8/KDsZAC0US7oqinPGxa2MdoJ/DCgRnSFWE3Jxva+fT2p
         4KcxqvS3p2gkM4xg/SCJ1gl3SIeAXvcJRHX7gRP2ZXtWCDS1agGx2I9yLTS0jWkstRYw
         meag==
X-Forwarded-Encrypted: i=1; AL+hErGq+9TBGhBLD46KsTOovuTkMfClhCo4b3O1TZCXg6UXY4UHYtTqJIrf5q48HsDwuvSc0qwO62g=@vger.kernel.org
X-Gm-Message-State: AB4q+uGv1t8qw2cr+vaohGnVFldkS9s0cWe+eHZ6GI/UW+W/SnqUVRsb
	+ou9ssTUD7WTOOHkcl8pYScoKpxIMLxlVTajRaYVle+IjUf/sNMfz+KT
X-Gm-Gg: AZFdTZesoPx4UjxOLBrbQdV+/ljFK2rRdgFUsEb1uyLE8fomWU+kPqLhoAAi/6HWU7i
	gERqGx888yvKXQqjHyZUydhpM9yZ5J6AMbu5NHYG/k5ifhwzpAHAiiKRIwddu+dGJcamKsKSDXl
	p0wv1csdR7ejAeRCyBBnemqDIf2tFICIkdEBqSQYgeaXThbjKjR4pQSp1/tIdhDI6Yp72OobLxP
	yVphOXivCCu9jcqP8023CTmA0OM6hYzhsnbhIapoBDPRERE9QMU9q1Cj/CKED5Y9S2G2/dcrTuf
	TRcfw6+xR5Iz6dJpwOKLlGxG0Gz2j3RVdeZh+J02cfKMePnNmfR2+RxatgVwNI1kCfPTT1ZlqaR
	I7ukMX+t/sYzG3M0qQzZd5B/nafMe61nniR61BmPqRgBZ8qeUlaNqbkjbwOBXpuewnq1ffP0ee8
	Arz3tDRB5vlcGZNhCTuMfdf5jJ7sxCwOISwpjxI/KwcDR/uNI82n80D1iIld18HbGGn8bfNM8A3
	Bld0XbL11PUzoMt6b3ANGvYotX571hTWkFMDR/kc2m1IVwbZB3DG8lXjuLwcQf+puWePhxPiwVX
	SfhgtnOambGLwQqNYAwLnTxcMJ8oH7et7vGcDBFQ51zr8SIEPRHJCHbkuGJnfA==
X-Received: by 2002:a17:90b:4ac2:b0:3b0:91ce:672e with SMTP id 98e67ed59e1d1-3b97012f2dfmr1722338a91.17.1797516289248;
        Thu, 17 Dec 2026 06:04:49 -0800 (PST)
Received: from vineet-kernel.. ([106.51.245.14])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef72f71456sm8435291b3a.0.2026.12.17.06.04.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 06:04:48 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: Greg KH <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org,
	stable@vger.kernel.org,
	Vineet Thakran <vineet789thakran@gmail.com>
Subject: Re: [PATCH] usb: misc: cytherm: check the length of replies before using them
Date: Thu, 17 Dec 2026 14:04:23 +0000
Message-ID: <20261217140423.171408-1-vineet789thakran@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <2026121437-giddy-blinked-79c9@gregkh>
References: <20261213105451.241517-1-vineet789thakran@gmail.com> <2026121437-giddy-blinked-79c9@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Mon, Dec 14, 2026 at 03:08:39PM +0100, Greg KH wrote:
> This can be made a lot simpler if you let vendor_comand() call
> usb_control_msg_recv(), right?

It would be simpler, but I'm worried that it could break real devices.
usb_control_msg_recv() fails unless all 8 bytes arrive, while the driver
only uses the second one. I don't have the hardware, so I don't know how
many bytes it really sends.

This patch accepts any reply that contains the byte the driver uses.
cypress_cy7c63 does the same check.

I tested both in QEMU with an emulated device, reading temp, button,
port0 and port1:

  reply     unpatched      this patch    usb_control_msg_recv()
  0 bytes   heap garbage   -EIO          -EREMOTEIO
  2 bytes   works          works         -EREMOTEIO
  8 bytes   works          works         works

Is it OK to keep the patch as it is, or do you still prefer
usb_control_msg_recv()?

Thanks,
Vineet
