Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797593554;
	b=fNuDqqrkJ9Fob1AehcRMq773gV+OxeBOofQLV1vWtRUsJNuyjJ8VWMwLoI+ou46bM+TP
	 UtPoesPO1t31P9y8wJrIC6La62MgHsgwkayYtXYikAAG3J8yOcTGPTZSoGPP7WJQdLcB0
	 uT9BT0exxztRsHq93Turpv8NeR1Q1N8NuyDAY5cizfih2ScYEQpGVZlgfmIiIHExdZFWv
	 4+Q2iJxYGZL12Lk/Nku3XXXwVc8OEGsrAAm6Sq3zcIUD9M2VebsvkcW/xucZ7XbnLK2JJ
	 89rYMRdPJZDJzM3I49BhuJs2Kqzv5aPhWZQQLAO4f0lJA2Wspzn3HcOuN9AHRaMr0yQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797593554;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=JB3MRGN8Hq/1CZzCfJzXj0EVk58nE6yp7lkm5LWxZWU=;
	b=RNecBRA+H59fxqLJoZ1vKUl/R+9hwTHYkqJ2Ubx5r48c6bITyaYkCadOHKktw6WrEIzZ
	 oRFS2ni6k/S1evic31atm9UrUzJpzjiybypDt8KNqm/kU2pzW+RCwt76H/h3vPM1YMLNb
	 6OqqHwoZaSZagOXf9fREUlzBC5b8V4ITOJL07I5GZfH3WsUMuSaCRG9dzYRFPIbu6vAti
	 j3QP2Fvnib3Tzgv8EXqQJfAOt8k6jUoiMWbTEQjx5a6Vy2M3l+TFTRK+foB6EmqiF/vVn
	 bO4mziEb1yvuidTAfc8pgXunPCfzP6J4SX2b0rY8JKv27aZzag9y+9UgjYG8uK5N9lQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=K7JsOi1h;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DBDB606A337;
	Fri, 18 Dec 2026 11:32:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=K7JsOi1h
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C85991F00AC4;
	Fri, 18 Dec 2026 11:32:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797593553;
	bh=JB3MRGN8Hq/1CZzCfJzXj0EVk58nE6yp7lkm5LWxZWU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=K7JsOi1h9+5kMDBRdRC29FAClZ+nlOb8CmjIL77hwYxW/gOgNGXv60VvZDA6KHup9
	 ge3Wvts6GgBpbfpxJBog4WiR9t9ikBnYONAtfz47sa6FKey5tUHXxoINY3GBVIi9ar
	 yp4kQibxGMquOwjazOeruTZpNVHBRoe8uXGF/7LE=
Date: Fri, 18 Dec 2026 12:29:53 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Shiva kumar Martalu Gachanti <shivakumarmar@chromium.org>
Cc: Alan Stern <stern@rowland.harvard.edu>,
	Griffin Kroah-Hartman <griffin@kroah.com>,
	linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org,
	shivakumarmar@google.com, stable@vger.kernel.org
Subject: Re: [PATCH v1 1/1] usb: core: sysfs: reject root hub removal before
 unconfiguring
Message-ID: <2026121854-always-rut-0f2b@gregkh>
References: <20261218101641.3284611-1-shivakumarmar@chromium.org>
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
In-Reply-To: <20261218101641.3284611-1-shivakumarmar@chromium.org>

On Fri, Dec 18, 2026 at 10:16:41AM +0000, Shiva kumar Martalu Gachanti wrote:
> Writing to the "remove" sysfs attribute on a root hub is supposed to be
> rejected by usb_remove_device() with -EINVAL because root hubs cannot be
> removed. However, remove_store() calls usb_set_configuration(udev, -1)
> before calling usb_remove_device(udev).
> 
> As a result, writing to a root hub's "remove" attribute (for example,
> when userspace such as usbguard rejects a root hub after an -EINTR read
> error during suspend/resume) unconfigures the root hub, unbinds the hub
> driver, sets maxchild to 0, and disconnects all downstream devices on
> that bus before usb_remove_device() finally returns -EINVAL. Because the
> root hub remains authorized, subsequent re-authorization attempts are
> no-ops and the bus stays unusable until reboot.

Then don't do that :)

> Check is_root_hub(udev) before calling usb_set_configuration(udev, -1)
> so root-hub removal fails immediately with -EINVAL without altering its
> configuration.
> 
> Fixes: 253e05724f92 ("USB: add a "remove hardware" sysfs attribute")
> Cc: stable@vger.kernel.org
> 
> Signed-off-by: Shiva kumar Martalu Gachanti <shivakumarmar@chromium.org>

No blank line here please, didn't checkpatch warn about this?

thanks,

greg k-h
