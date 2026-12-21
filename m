Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797820728;
	b=aN9Zd0NuviWVDuBs2KRsQSuqRUFD/qQeOrr96D6CjgzdJxqFWo+jWUtccd/KIfms7vxE
	 1mHn85d1ZJ9+zVxBBhYwmzGLoxzeXOVnhzuwJfOk1d6wzmIxpzjJpz29fd4j1C4tLiydt
	 Z6AGyLQg8G3qcwmVDZJZI7mTwG9rda/tKKVfNSfJDKQNwqTF2fSjzaxB5wB4bBdf1iTGA
	 Ym3j80czDqE1oQFoeY4hvSxXYTF0uCYwPgSSm4YL0jqbAaZUU4Gq2dF8gXyRkQL/nqb4d
	 Q9HF7x47HmMgF8vbxjRoRm9q/eZoLgfILB9q+gqkLbbSnLJVhQpeoq0BeNV/OzeUX9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797820728;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=eFizeZKHvjmDSJnm+SO8K4EISK5nQxN/3KAgejpZkeQ=;
	b=n2hAO8xHx9kStgSio5VyV0ir4wVk7QBgjouLUzs9dcZ0Jl3NDZdjk5d3i/Pi4Yg7FfQh
	 H6kGlmOYglQW66cZow/fZeg2g11q7lBLTfZme/EX3L/heIttIbkCWAVKStR8fZrIaUbB3
	 798knDqFBDHWlXyEFPvhkuVC2hdalrS6vQGeCRyqusS/Nsx8WiWRQAkR7xcZNDZWrkVCw
	 bX2UPTKGzqcpKe4tvYblIzMwC9pavTu/HptLAzBuCKxLEgC6E4v8yPkcXEEsPrwnLr2P+
	 fv7yAQbpAhBO35FRbtUFFgQcWuer19hZuka/nr2nGruj7W16a4UuQrylsWQV1YS623Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Uarz8GBR;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C945606A31A
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 02:38:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C945606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Uarz8GBR
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38ac0618b8fso739426eec.1
        for <stable@vger.kernel.org>; Sun, 20 Dec 2026 18:38:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797820728; x=1798425528; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eFizeZKHvjmDSJnm+SO8K4EISK5nQxN/3KAgejpZkeQ=;
        b=Uarz8GBRgLbQDJObhybk3kk3GP5U+QgZrrqLbKkglm9EhgXwUX4vQkdLFQgXcD3kSI
         vCR4k/yJ8da8zVW6nk8cG5umFcQpsNUFq2FefL0fJeDBJ2YszopsCc/UWVnOxCQnW4Xz
         vpaDeB8EY/bCKr3Wv3BWwWLKCKkzrO7RwAGfWDzZ/bDIoHaoJEttM41vaWDP42GA3EJ6
         XD7iltbqOVOlmbVLddPseyzvucesKAYqjJ/x60cKx5soAUq4nbVFWigKqzHzlzqO3Ry3
         hjFiA73tO0qp0LbamzoNCVGPOdr512NWvdXWFSaeuV6J+4pwuMIP4OLQkKxzxAh4Xfc0
         SmFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797820728; x=1798425528;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=eFizeZKHvjmDSJnm+SO8K4EISK5nQxN/3KAgejpZkeQ=;
        b=Gnw5kuSjTt7Tyv3jkLwgiItv8BJsWnB6pak8k0r4yR5OqXRgA5/m0WiYP+DYEG0TLK
         x/f4WGo4aWfcZQecGKFEZERBsde6ysYWtoMBbz2sfg21MHU3UGaK/i+D3iTPyj2t329y
         2Vd4eQyNPWnbFF3iEOE9e+cNYo7/N1topuEJ6UzT+A3FedtrDTepfauf9H9yY78h8O4e
         txuRzmjWS5wFfRsQmwhpv9JB4LUsxeHvdp8d0sZveWK4IRs6LJAIDy+ImR/IByBK2K1k
         Lj/nZlzBOdLJXxiIGlcOeE/JAQz/lOSk3unBlEt4OiDQNA5dTL9SGw4AKXQRK/XEy7iy
         YUZQ==
X-Forwarded-Encrypted: i=1; AL+hErGJBT14Te0jxx/EK5F8an6tEhPpNm2507DcJ2SMVPiUy5p8GYJ4M/Zpol/zV9JXXo/M6BKxD50=@vger.kernel.org
X-Gm-Message-State: AB4q+uHGgdkdfIYO0+GM5Ht7+sZXc+MfY6/qcNDWDhlgZvA1sC6wsY3L
	oZ6gWWAk3kaCMLv7fHbRCClv7z3X6GpuHpnz0hQjZWK1ekQOuQAp0Wyr
X-Gm-Gg: AZFdTZeFBMg3dbTe+KAh5Z3cVYq4/96//OGMCtsBWqoiDmNkwwmzlrb245umuJ+Ze//
	LAv3XVnK3qnyz/dL4tFE88feIDZGCD0S6eLIJadUt3dBHCcidf7xHiaQ2AP6hme5AP5GWPLvWNB
	Ymismu9BGcZVk7Iv0tpKgFjoMaMAVhirFWGOygXc92IkM6GzRkI+9Qa+XA0RcnRigfo9pa74K0T
	dHsJJ4y1c0NfchvvOwUJSR+tddu1hCGvXABO6qao3918ycfglKUv6xqJ2hwsENk+2+9QcmLf5Oo
	kecsFIP3/tZWa4ysKUvlxWPnYXy3QzqL+nOdkukK278WHooIrevdExlICqvoyuWGZit92xCmanI
	dsWJqjzHcS6Rh/o/CAyJVvOboc9BrNC4YsUtvGYjGNYF25eM2xDT4UAfMPOLEGsmXHxQXYSjsEw
	wYbC8chXjO+Jj7RRZaniQDdHquvR9dQ0nZDhB3WQwoxpY7IsVO63xOgeIqTqTvSxCDxALEFpno5
	8PwaHwDz44uL2PzVl+fO0nphvaqscgldidui8Dv5GwmPNM0ABZoUvg4s9LgN7DYzKufE97xs5v6
	bgObSDtrhTMWZFGOHCayAUnj2liSnmp394CnCdTQ06BpFuIC/s6XfJ5bDws5QI3nDupmCPq7
X-Received: by 2002:a05:7300:3244:b0:38a:474c:f84c with SMTP id 5a478bee46e88-38a9d0b3032mr8083699eec.30.1797820727427;
        Sun, 20 Dec 2026 18:38:47 -0800 (PST)
Received: from LAPTOP-D7M84332.localdomain ([104.28.223.141])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99cd3e62sm19270780eec.0.2026.12.20.18.38.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 18:38:46 -0800 (PST)
From: Prapti Patra <prpatra1782@gmail.com>
To: Ziheng Wei <zihengw03@163.com>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] media: vim2m: allocate platform_device dynamically to fix module-unload panic
Date: Mon, 21 Dec 2026 02:38:39 +0000
Message-ID: <20261221023839.12403-1-prpatra1782@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261212040210.44352-1-zihengw03@163.com>
References: <20261212040210.44352-1-zihengw03@163.com>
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

On Sat, Dec 12, 2026 at 12:02:10PM +0800, Ziheng Wei wrote:
> Allocate vim2m_pdev dynamically with platform_device_register_simple() so
> the device object and its built-in platform_device_release() callback
> outlive module unload cleanly.

Hi Ziheng,

I ran into this panic in media-ci on an unrelated dvb patch of mine
(virtme64, job 119693825), so I tried your patch. It fixes the
platform_device part, but vim2m still panics for me with it applied.

Setup: v7.4 + your patch, DEBUG_KOBJECT_RELEASE=y, virtme-ng, looping
modprobe vim2m / rmmod vim2m. It died on the third round:

  kobject: 'video0' (...): kobject_release, parent 0000000000000000 (delayed 4000)
  kobject: '(null)' (...): kobject_release, parent 0000000000000000 (delayed 3000)
  Oops: int3: 0000 [#1] SMP NOPTI
  Workqueue: events kobject_delayed_cleanup
  RIP: 0010:0xffffffffc080fd21
  RBX: ff41f0398280d130 ... RDI: ff41f0398280d078
   ? device_release+0x46/0xa0
  Modules linked in: ... [last unloaded: vim2m]

This time it's the video_device. Its release is still pending when rmmod
frees the module, so v4l2_device_release() ends up calling
vim2m_device_release() in freed memory. (RBX - RDI = 0xb8, which is
where dev sits in struct video_device. The media-ci log has the same
0xb8.)

I'm not sure this can be fixed in vim2m alone, since any driver with
its release callback in the module has the same window. vicodec and
vivid might too, but I haven't checked. Is there a preferred way to
handle this?

I used an AI assistant to help track down the root cause. The repro
script and full log are there if anyone wants them.

Thanks,
Prapti
