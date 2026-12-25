Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798231921;
	b=tXdcl/uWUVZTadmvF6EtgmG4pCQPbIr/DmzVhTJgj5EaIHK8dtJz+fgtlQuSBlwKD4XV
	 fZhW2CyPvG6TUvm10iNhW2mSjWE3cfq5l8u5sgQmlrWEelYhzXTrl1simwjMI5uBFZXKn
	 s4SmVmKF7qRd3quC8f3dWH6c5FK5iD5cpz5D9wX95OVBULTOPHPCJO1Bp3a6dvdBET92k
	 8NIGRlZZHRJQMFRjRw+GxZJ65EZXZgX0eCt47UQIFyEYJ9IryoX4oNkVS8y0hniosfzw1
	 LpqmXZG07X1g3VFdTFk5E54GVLcW+lpZJB13/AL7gwjuT9x+XhbdZ5hfp57yRne8CrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798231921;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=T2VjhNqcENMbFM122iMOviOIqEDMgE1zOU+RU2QZPcs=;
	b=yi272cVD+Ov5neYt0+uAIeC2bR7Jp8XZD60Zubk8JF3MdZ/NYmaAhs5oaydgHWqqK8eD
	 1KDfGySaqkJIc/pWFwfj2btL7/+nkbTLpobS3DFI2KH8q4992OfJrwhz+HwBYwJ0Kw5+Y
	 IUy/m8WnLrsod+s7ieAG15t51+BIn0jXz/Qgyev5hd3EHCBBOwBWc2VGkoPKOhSDVNLMu
	 a7B7K0ifIHW2XjPOc9auwoD001q24/iMnjPCAdeq8jnLdXxuBJAhfdqIuzfQF9eU2W6kD
	 zLm7Ka3rYY6saURTUGc/TdvVKL1vClneDWh8mMvT1aMS/dHBPWMIYYwlsJbbfNrAhYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tJ5qniP2;
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9250606A31A
	for <stable@vger.kernel.org>; Fri, 25 Dec 2026 20:52:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9250606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tJ5qniP2
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3bbf7ca2ef8so1074999a91.1
        for <stable@vger.kernel.org>; Fri, 25 Dec 2026 12:52:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798231920; x=1798836720; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=T2VjhNqcENMbFM122iMOviOIqEDMgE1zOU+RU2QZPcs=;
        b=tJ5qniP2jgFJ4KMZnVOL57386AD46eRHGLKbX4Dui3uYm2I2+RT+sk/4iVDdoAqAX7
         eeQQ+VWbZmUkUaGbHgS8yW4kwCOBa6DQxo28Ywh3uIYFNSR6Q7owawtx9GMmaTb+pWQ2
         NMLmgq+5l/Z0Pji6pxXBX/Zq75OgTcY3cGbb/BeJBgkQKxHo4z+nPwaKRJdD/j88U7YR
         tGXf8WYeK7BKh3bsEf2vt96M6MZf9BQhx57Kocz+JZz9nzaIeM6Ir1TmGo5juYdzi6d7
         6OI74+XapjywHxstuLJuWPiSnM//ch+lPRLLynbBKcUWM8CYOWrQumn/6DNl2d4GXKZd
         Og0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798231920; x=1798836720;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=T2VjhNqcENMbFM122iMOviOIqEDMgE1zOU+RU2QZPcs=;
        b=sL7qK73Dv22UFmEzqzlr7XFQdll7V3//w7wvVI0ZOz+ajcvujbFizbZMFhGaB/X5h0
         SPKFawIW0LZYm3MQFoP6qpwlx79VTa/n7ADyPhxqg+KN40Cf4dn5YzywGaA9v06bYajj
         FJe31LAWdjFB+iFu6NTq0NXA38gxcqZDqiy3EXrW52Jnn56e38LTTX+s+8Gbyj5AE7IX
         1yXfsWpyh+tTWIAnQ1ZgslTHci7ZWGKR3c/neiOIHAJEb6gPvb9/F4mu+ogmYMDGwELl
         PdkQSTMkgKZY89KReqOC/iaM97CJj1virWMu/XIWc1plPvXqtO/RSgwOlo3fUEKnWbdv
         Vxag==
X-Forwarded-Encrypted: i=1; AL+hErEGx+RT7xDGaaaZ1Gv+BBX39W4eMsCyeBqf4KGzLAFEA3avuOcLjoRQ2SJzCgboUCDyViCfyOs=@vger.kernel.org
X-Gm-Message-State: AB4q+uFOw2XvRq+H+fFO6O9zZS8EJDhVV1h79EhyWD9ipV0LJ5OI4h5O
	LRFmyy/6zNGcWzhc7dvRKT06iIJLn1tjKWmTmlMOvzp9ghTUObiRTznd+dTPYciK+RPm
X-Gm-Gg: AZFdTZdh6V2pufbdiuzES/tqOH9Nw/zMNj2EpegujUXSZYhfoOVuvjA/vfuWs3Az4tI
	mdojZeSOCOEpffT/1OhXMW5EDqYPG4i9wLElXQdH4W/2Svuf/CTJVpv5uYBt9JUfQeEoLmNF/Qn
	sEJIbmmW7SAH0JrnvxYrsVheojXKRdwt1P1xPmPsOGTdj0+8Se52ossRCmgkhuirn7Lk7bglmpK
	ZmxTuRHd+nIZMY/sb+ga6MvbNSmcqvv66/V7uvufJzqcJXU/Zfa+rmGXpXo9EtS5oRcJEuQUgaf
	uRm2uTXkfatlVOgjT9dh2iSSzxKQyNU/rSfKAKaXGK5XlkzF/dg9vaUgZMZ3NEE5Er5fxuQOC1e
	CXRrhl8gSqbV3hvKX55T11xDN4x8LtRaPiU/nOqc5S3JMz7vOupdSxgbuBYRkpOfD1Ca9WBYdyF
	HzafiMyQMMuyV/MDs8nbHY/GqJ77Nz6j/FWnAAxaOT+8WR3a/ehqg7odnHLAvrS2wxX/98KxtIk
	fi3uM8HsmEH1Qv4384GKcCjMhb+iTKrTL0eNSzwi7JMOyiBfUU9f9q/0b4RHAwauJuTxLj3Ipwj
	t66OfOu0LiuFjuyrRsPOY3mjhGXJxRJIGN/4S61eV9GFYCqiF3+6ZnTP4+ijdS46hD/B
X-Received: by 2002:a17:90b:3811:b0:3b3:fe22:273d with SMTP id 98e67ed59e1d1-3bbbb7d25aemr10952010a91.41.1798231919936;
        Fri, 25 Dec 2026 12:51:59 -0800 (PST)
Received: from [127.0.0.1] ([64.70.115.175])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc453f585dsm2908001a91.7.2026.12.25.12.51.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 12:51:59 -0800 (PST)
From: Ibrahim Zein <zeroxjacks@gmail.com>
To: gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v3] usb: gadget: f_tcm: detach the tpg before freeing it on rmdir
Date: Fri, 25 Dec 2026 22:51:59 +0200
Message-ID: <1798231919.8118-1-zeroxjacks@gmail.com>
In-Reply-To: <sashiko-outbox-288440@kernel.org>
References: <1798221552.1609-1-zeroxjacks@gmail.com> <1798223150.9685-1-zeroxjacks@gmail.com> <1798228673.3800-2-zeroxjacks@gmail.com> <sashiko-outbox-288440@kernel.org>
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

You are right, and my previous reply only covered the configfs instance.

The legacy g_target module installs its own callbacks (tcm_usb_gadget.c:150-151),
so on that path usbg_detach() is usb_composite_unregister() and reaches
usb_gadget_unregister_driver() -> driver_unregister(), which has no
"already unbound" test.  unregister_gadget() returns -ENODEV once udc_name
is clear (configfs.c:256); driver_unregister() only rejects a driver that
never registered, by testing drv->p (drivers/base/driver.c:197), and drv->p
still points at the freed driver_private after the first unregister
(bus_remove_driver(), drivers/base/bus.c:889, driver_release() at :134).
So enable, then disable, then rmdir on that path would unregister the
composite driver twice and walk the freed structure.

v4 detaches only when the tpg is still connected, with READ_ONCE() on the
flag.  The commit message says why the read is safe: configfs_rmdir() holds
frag->frag_sem for write while the enable store takes it for read, so no
store is in flight when the drop runs, and the flag is otherwise written
only in usbg_enable_tpg().

The configfs instance is unchanged in behaviour: there the callback is
f_tcm's own and unregister_gadget() already makes the second call a no-op,
so the flag check only skips a call that would have returned -ENODEV.

