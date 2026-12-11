Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797001315;
	b=PdkO+9paOyAyDCZtPMu+ZaWqXylkYePfP8xkgSDJyPg6M3kB3V4wVL1zMuv2oQih23eh
	 9QVZiKabU0yGjt6XT7VlTWxBm0I7oI0/0JgQEqZaeMaFnh5Gf1HBaftLxFz91f3Dz3dhj
	 GvC8uEd/ywWDyVccGMqkO2tHj8FJ1yF62XRtQvz9JRP2KkdlZcj61wBZesogE+L/6rACU
	 pXbGu3YAQbvMaRueqzNiJeHqgyF0oMpN5CK26MtdakRipHFDzLOCGG2eIbYUo15xHHC6J
	 fjALRVN/7Samgu0kZKffl8Ti609xml5mfrstD0bKNP95GHm+ZSI4KMDZlZ0SVQDR0Tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797001315;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=FKEwoa/XgLgvo7aJEXTJj2YSJrzDOfiEVRjX9gdruFE=;
	b=c0U3KakwAV9YOXU4y3ZHxEGEoCD3nz6Fi41aY5GpHA6DitX1dy8gQj0Gy79YhI3uNwEK
	 Hh1jfLOpi2/F5EPxb8dP1j26heifBe3/nJrJajYu1/zr6O09ONxGCnpfWZijlkl04j5xc
	 OnyclcEGIWKrGdDiSoXYmAEMMMIKaGYmnxtMAy4K48tEbRDnifKTA/1na+tsnRN9iXwR0
	 5iIjjOJRNWU36ZxoS3ZnLsWV6PJzUxBfV8b8r2hYojVCDjPrWMyJ5/hjAxuGyAKDRz5eq
	 weuhP26EP55Pu/k1qcgFgDXPUeMo+/YcXvF4wzIGfdSTqKogyM8Bo1X7KFKJa4WIrFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=X5wAapgf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB90A606A32E;
	Fri, 11 Dec 2026 15:01:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=X5wAapgf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CDD6A1F01565;
	Fri, 11 Dec 2026 15:01:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797001315;
	bh=FKEwoa/XgLgvo7aJEXTJj2YSJrzDOfiEVRjX9gdruFE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=X5wAapgft9vQuOcEJxkRgJiYmH/nCs7slpkzM8sFS5pUjTNZ97h5f+M6tKdXFiZAz
	 u4l59TEFW/gQyqvpQHQpMCXWHS/EP3YFiwr8Gf2QtFBoUpv10hRcKW71IGgyFnuYjq
	 to1lJkvFnLqoyxp1zsVVxPwLG53L1lhaVRn22YHc=
Date: Fri, 11 Dec 2026 16:01:52 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: =?iso-8859-1?Q?Iv=E1n?= Ezequiel Rodriguez <ivanrwcm25@gmail.com>
Cc: linux-usb@vger.kernel.org,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Fan Wu <fanwu01@zju.edu.cn>, Huang Wei <huangwei@kylinos.cn>,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v4 1/1] usb: typec: ucsi: acpi: fix use-after-free on
 remove
Message-ID: <2026121145-overrule-facing-526b@gregkh>
References: <20261209014542.1358377-1-ivanrwcm25@gmail.com>
 <20261209014542.1358377-2-ivanrwcm25@gmail.com>
 <20261209021812.1453332-1-ivanrwcm25@gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261209021812.1453332-1-ivanrwcm25@gmail.com>

On Tue, Dec 08, 2026 at 11:18:12PM -0300, Iván Ezequiel Rodriguez wrote:
> Fixes: should be
> 
> Fixes: 8243edf44152 ("usb: typec: ucsi: Add ACPI driver")

Please fix in a new version.

thanks,

greg k-h
