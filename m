Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797593973;
	b=UmRnB5GV1p+vQT+pt9Da4AyTLuusvGJ/tL4H6GNQGBnBGGYEyzuEDvV9eL8EdaPW3XDL
	 wkFnaG6l3ZBGQlh4qYpkFIUiXbE1Rib9hB/tnkGvon/HAXXmylIIWAnO+odffuKcqQp8s
	 n5C8uVku9sSQa1fhzMsruTKPQnOeGVRusTlw1/rHbEToPFjcIHk2SAEu7cS6BXj8T2co0
	 ZhNoglTnCr6kG1bnx+4JmG5odrn9guW+DG05pCdZIVZx2cv07VbcXHqedoEgGZwKqvW3h
	 yOCS8PGLLTqx7fKwi7/cvzJE5RIFmNvMC4/x2s08Qkv1yGTMtdzlCmEB5zQ+4Ww0Amw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797593973;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=rSeZ68WizmzsVV9wh1MCwS99DzYMDhRym+wDowuEk2s=;
	b=pnijh9GUIFiNgtwJpWBYVyZpetkrN0nVyjsvN19vuj8MiMUnHe9Q8ybc3+N/UmaNSc3L
	 Sw2NLKUlyseRRHNj5MHatdWJR/aAWl4x3+Wdlj4YGw1ufMyBwa2yfRTlHIV6xQTesCpUD
	 OBonWFZ+S/6oSbB5cZLKwP+UZC4t+asj1c5+GdmWhI7jMo4Fmo+cTniEds0l/lyoy1H9C
	 qylOeHafE1OUO5c+g7sB7ji7/TduaCmJs869Xg2IIueYwPdLvKpnBaBzH5qSqTW69QFyW
	 BihTQYXE1UzNLjTjQeLUOR6M7Vy1Xig7heBeD9YVeDUrmJVRnl6S5bStqZYQHksh4sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UXw89VO9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F20E606A334;
	Fri, 18 Dec 2026 11:39:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UXw89VO9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D4D041F000D9;
	Fri, 18 Dec 2026 11:39:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797593973;
	bh=rSeZ68WizmzsVV9wh1MCwS99DzYMDhRym+wDowuEk2s=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=UXw89VO9sAJZEWHPxY3QT71DzNIfPsHIbF6mi4oPy9QPx8RKayO2MCOyw5P5VMY7D
	 slGWYHR392RnBSMGkPqtdLREMta3YMranPpRf1VP/x38CFu6x7VatZR6VF+IqqFrtQ
	 e/lsihIix6i/nckJQ3xkEqnLpRxj9IO+0QAnkvGE=
Date: Fri, 18 Dec 2026 12:37:52 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Shiva kumar Martalu Gachanti <shivakumarmar@chromium.org>
Cc: Alan Stern <stern@rowland.harvard.edu>,
	Griffin Kroah-Hartman <griffin@kroah.com>,
	Oliver Neukum <oneukum@suse.com>, linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org, shivakumarmar@google.com,
	stable@vger.kernel.org
Subject: Re: [PATCH v2 1/1] usb: core: sysfs: return -ERESTARTSYS when device
 lock is interrupted
Message-ID: <2026121834-dinghy-rentable-c0b4@gregkh>
References: <20261218112838.3341286-1-shivakumarmar@chromium.org>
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
In-Reply-To: <20261218112838.3341286-1-shivakumarmar@chromium.org>

On Fri, Dec 18, 2026 at 11:28:38AM +0000, Shiva kumar Martalu Gachanti wrote:
> USB sysfs attribute callbacks that acquire the device lock via
> usb_lock_device_interruptible() or device_lock_interruptible()
> currently return -EINTR when interrupted.
> 
> When a userspace process (such as usbguard-daemon) is blocked waiting
> for the device lock while another thread (such as hub_event()) holds
> it, entering suspend freezes userspace and interrupts
> mutex_lock_interruptible(). Returning -EINTR prevents the kernel from
> restarting the syscall after resume, causing userspace to fail with
> EINTR instead of transparently retrying on thaw.
> 
> Return -ERESTARTSYS so interrupted sysfs reads and writes can be
> restarted automatically on resume (or converted to -EINTR on syscall
> exit if an un-restarted user signal is pending).
> 
> Fixes: 7dd9cba5bb90 ("usb: sysfs: make locking interruptible")
> Fixes: 4e0197fbb0ee ("usb: core: sysfs: add lock to bos_descriptors_read()")
> Cc: stable@vger.kernel.org
> Signed-off-by: Shiva kumar Martalu Gachanti <shivakumarmar@chromium.org>
> ---
> v1 -> v2:
> - Include all 13 -EINTR -> -ERESTARTSYS changes (v1 accidentally only
>   exported the follow-up macro backslash alignment commit).

Please slow down, at most do a new patch every other day or so.

greg k-h
