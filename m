Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797525477;
	b=alw9PJVHWlggYsNZXOCEqkxfXAkrZcPNX+OxuYnpVeaQxEWoLY7fQSi6B7oyMZeBIXKZ
	 f8Gks3QAvJEa+jNcMeKh8F3kHmUuU+QGtdmgvCS0kD0WgIH7RDR8FFnln1rAnB/fzx8fD
	 p7njLpgFvIBIuVK5C6VI8tsKpN9EmUV0OLsFHIF8yiF/SYFQHqkdKaqL3gWAsO3RBhKqM
	 hFairWUffK+H8DYdaH8+C3BbKycQ9fF9XoibythIXvksYaUM5n3d918BEctcve2WPuncW
	 XhAMVEIttUeTTD+YG1vEoHaMbOegRvs+jdCQazGFfYvwtPMLMY1aV3rXurcZEgOFOsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797525477;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3HlkMBhhHLuWj+/8C3ZHrDotFku+72Vxef5WXHJ/XQM=;
	b=dSoX7VQKByDdWzJ5WkUMTvlCpftyiO3oNXEj/1QFxb0MT4dA4vfOSaW6YYSzOiIZdgsd
	 ysYel35I0qkabVIOk/MxGo5QVSSPFLyrJEV37myT+S5/aRkaoxsgMwjFE4ctXWQUYS+6R
	 w9kN5oQ8kPOjwL/HzzvO26U3nu4eBBlwQ77OeMxLdoTieAgwLZ1QPVxRZTZ8lE1cUeV/g
	 pV5sJqFNrjroZvtG7xJfS0cnfGEVG6Lyv/9sKI2HMHZsvwsHAi2KOyPRjkN8vrnuC7TDY
	 ykX20vBe8vTp2Q61KiScLraw+WOixb6BeqQU7HSMbcNtgoUkQxo/s9+LlyIYbFy4u0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k7AcnYyf;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B33D7606A329
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 16:37:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B33D7606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k7AcnYyf
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1b5ffcf1681so1223226c88.1
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 08:37:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797525476; x=1798130276; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3HlkMBhhHLuWj+/8C3ZHrDotFku+72Vxef5WXHJ/XQM=;
        b=k7AcnYyfRtR7ZZzYxEeD6CpPACTGuRnXCeFDGkz4Nyj18beveBZN+ItByzfZg4PwXA
         Y2VEUYhC2yxvVzd6/FmVTv8ORxCoSDZ6TgAwpumrdXa+sOL0GASdFHr+ZVF6HGra03x5
         zAWamqGnNl/Tp/HNMDFAsT4FYeYkVuINcGTXe1ClMf4Xt6lEiVBqq5GmVkLPse3DrtAI
         3CFZv2LwpPSblYn5IEuF5AkH0lCWnpXisQFagD7mJemr3HwvLXw15t1v7i29ejfn5AhA
         28hkIrriF7sjsf+0e6KpBw/D/+L/l3h+IRBIyevjoRhq7BQ3YHc/hPnO4VNRWcn6iMxR
         mCKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797525476; x=1798130276;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3HlkMBhhHLuWj+/8C3ZHrDotFku+72Vxef5WXHJ/XQM=;
        b=XgXwP9sssepibXhx08HAt4mxSSkO0FRfVSRp1OuqwDY9y0r3+Oz5U5bhIiWcOlLOSH
         sOIj9xPks0mEUf9CkzOebRKsR13VUTP2J7eNNbPCOlwLou17ogHUWI++vkAUQ1w4NrJG
         vBqit9W4CsIOAwAP0FfHr0FT9KeHZx5OJtiq7np47Onc60rqEcNrSVWpYfTCfVIGDm1r
         cG5QzEwaFNEIFuBC/hsYGqM381wD1Aj12Nq6DFqnMNRqleP3XAvsfLAJ8U6mMKHqQyQa
         UdyFmwBD9Nbw91jZQdt9TSZCZKOZ59Bl9jY8oH3terxRgU0UIOnIw/oWFkzDHALZBz1g
         LEGg==
X-Forwarded-Encrypted: i=1; AL+hErEhO0NSuzscIPFrSYlN2MOdcCcxf3FcOzNzgZKj/7eeaxRePWPTBEHsauleYOfkitZ/e5TI/Vo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFNBtCjC+h05/8wzwu3RJWy2v14xvIJrOTMSry9lry6/p0PYGfl
	Vg3zu7bVkM4dbB4qFzPAwa4xR0xqzj7LnY1D3N5GfLeyMvurkvs4EUZ5
X-Gm-Gg: AZFdTZfNVBK3Qc833QqoAabTlmTXjXu9t+aZ6rX/qTm/Jh3dwCUpMPwfJgvVT8bXtMa
	V3OUO00HbviK6DK4tWqH0jhGiMz+2JUGDw3GAmS+u/jPabuKg8DFAlBdHvLnqCKw9Im4CWkQrRk
	dnhHdgNEPM0tRIa4cvm17cLk7hLXDsupnYOSM4eUP7e9OARPUVrVXYdsJ326xHl4kc6KdPUGdif
	j+mVrljGMq9DUm+WVV1ZZurV92yO17eRlFGJGXFuOS6gmjytvQyozGUATeLfuaiB1nuMYrtJ/zI
	G3BC1uYQIHFkXJLHNweQR9MBfEHUDjSJVy/0L/Wc77maCLO5b561RWdkmwoITbeaNsvaKocE4iZ
	piIl/WhZn4LtCElu12ChmsBijT2BEXdICuYZ9xXQDWJatBIy/4gIIhmdBLrKNeUUQ4LAHa3vWxy
	STcx99ZlTpVUKa62D1eS2eKVaw/1Q+As73OW1WYJFtA7+s74BKoHq5GUUtX8t2aJy2c5OUgZZho
	TT+gUsGySapD0RUCleGYlOakdBJ7xRoyDZqk+7SyvK2p6WAwLTAJVnlMVHgc/u4VnYDryHX9LXL
	OU+g/wueCZCGBi0496fN4cKY48QDhlFA8VauzBLOOh2DEn/J8myqpHJs5Us=
X-Received: by 2002:a05:7300:7247:b0:389:ad60:9c8e with SMTP id 5a478bee46e88-38a725b2caamr3096092eec.9.1797525475248;
        Thu, 17 Dec 2026 08:37:55 -0800 (PST)
Received: from [127.0.1.1] ([216.195.223.48])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b78409a9f3sm18799135c88.2.2026.12.17.08.37.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 08:37:54 -0800 (PST)
From: Yangxi Xiang <xyangxi5@gmail.com>
To: Laurent Pinchart <laurent.pinchart@ideasonboard.com>
Cc: Hans de Goede <hansg@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Ricardo Ribalda <ribalda@chromium.org>,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Yangxi Xiang <xyangxi5@gmail.com>
Subject: Re: [PATCH] media: uvcvideo: Fix lock order inversion in uvc_ctrl_add_event()
Date: Fri, 18 Dec 2026 00:37:48 +0800
Message-Id: <20261217163748.3968953-1-xyangxi5@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261217162948.GD3225@killaraus.ideasonboard.com>
References: <20261217153434.3949054-1-xyangxi5@gmail.com> <20261217162948.GD3225@killaraus.ideasonboard.com>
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

On Thu, Dec 17, 2026 at 04:29:48PM +0000, Laurent Pinchart wrote:
> How have you tested this (on real hardware) ?

Dear Laurent,

I have not tested this on physical UVC hardware. I tested it on mainline
7.4.0-rc7 (with CONFIG_PROVE_LOCKING=y) in QEMU/KVM using the in-tree
dummy_hcd and raw_gadget drivers to emulate a UVC 1.10 device exposing a
Processing Unit Brightness control and a status interrupt IN endpoint.

On the host side, one thread loops VIDIOC_SUBSCRIBE_EVENT (with
V4L2_EVENT_SUB_FL_SEND_INITIAL), VIDIOC_DQEVENT, and
VIDIOC_UNSUBSCRIBE_EVENT on V4L2_CID_BRIGHTNESS, while a second thread
loops VIDIOC_G_EXT_CTRLS and the emulated device streams valid control
status change interrupt packets (with a 30 ms delay on GET_CUR).

Before the patch, this triggers the lockdep circular locking warning and
deadlocks after 5 status events (0 subscribe iterations completed). With
the patch applied, the same test completes 476 subscribe/unsubscribe
iterations across 796+ status events in 25 seconds with no lockdep
warnings and no hang.

Best regards,
Yangxi

