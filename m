Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796053340;
	b=ISVCeFNsonNbE/+MWuMejnZg4hbF08LUYiRsW0N2+UAeqrs5ey2+kiTvZ9xqXHN/btee
	 MBL3aWb+8Ahchn6E9lWq8H9LorbNuUxdlc6IsNOrYkFh7jxFZ+n83JNfOMD9BfC8y4nLj
	 2OZWqHtujIQlcmoo4Q6uekpO4rw+IBLBrtpikIOTzVEumgNRhRYc/bxOG8+lduIHYy3sW
	 EJ//auIOQ8F7EmvsQV/4Yq/WDkqmKXCh++MCrZeivGD3E0AAEel6LpJ3UkGbU4hWrGb83
	 +sXwd/5egTWoU+uC6QzWxOD2OhH8i3EJXPDSeTNqUnhAdhgJDlc98bz5bcglByb1ZTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796053340;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=JrLpo6ArINCrAX9wDL4Qki+xNHDiJQdHd/IEMab7ucg=;
	b=uu60wnmHQB1MSIK7oN0dOKWzVRrtzMPOtdtuibQHiX7tb0TX4gJ0soihnZxjhvatp1FK
	 O07aEdi1BJXIPPaiF8hHNKOjVt9SjBCv5cjnEGQ9imev88+uomVhuB+AM49RCGBhEO8zr
	 LAHFpGWO4o0KrHNJ4luOfcisZbbd76nciYZzm8mQAmIYm8QDEniE6GfsL9lBoGCsFsUSd
	 7xaSNjPMM1aJxNryDwJyCDd0DJp9zqicn46gwjqnp2cuJwpYAAsIMcVd4PfLPAtKdy/re
	 WnkZcETt6cWlgdBcOACK0lT31C1VVUBP59VwIPzo9KVVV6/X/G4P8CKggsP2e8Qf/qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vifz4jtG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D338C606A31C
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 15:42:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vifz4jtG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D0EB91F00898;
	Mon, 30 Nov 2026 15:42:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796053340;
	bh=JrLpo6ArINCrAX9wDL4Qki+xNHDiJQdHd/IEMab7ucg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=vifz4jtGUXUiYlRzMHjlGf3uWgUPzP4pClNSR3Eg1kDECeVQ99jrNPQXt4TazDNfE
	 mtRJrf4miaHlTxGJsnxwSxiTMWLeANMmKJShg6sLr5gkOLHGmtYrHITa5W57EAFinR
	 5tG9Hlcjge+n7w2AfrYAhkFuUmPpx7/GIdMORFSU=
Date: Mon, 30 Nov 2026 16:42:17 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: Tanuj Sharma <ertanuj96@gmail.com>
Cc: stable@vger.kernel.org, pkshih@realtek.com, phhuang@realtek.com,
	kvalo@kernel.org
Subject: Re: [PATCH] wifi: rtw89: modify active scan rule for 6GHz band
Message-ID: <2026113058-confusing-such-9c8a@gregkh>
References: <2026112429-chimp-relax-ebfa@gregkh>
 <20261130133920.36336-1-ertanuj96@gmail.com>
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
In-Reply-To: <20261130133920.36336-1-ertanuj96@gmail.com>

On Mon, Nov 30, 2026 at 07:09:20PM +0530, Tanuj Sharma wrote:
> From: Po-Hao Huang <phhuang@realtek.com>
> 
> [ Upstream commit 0788bad5d012b164e5eabf5da206dea4fa67db1c ]
> 
> Remove the cancellation of active scan with specific SSID when receiving
> beacons/probe responses of that SSID. Per IEEE Std 802.11ax 26.17.2.3.3,
> only active scan of direct BSSID should be cancelled. Previously the
> cancellation causes hidden AP under same ESS couldn't be found.

What stable tree(s) is this backport for?

thanks,

greg k-h
