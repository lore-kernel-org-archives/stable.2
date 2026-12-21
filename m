Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797859139;
	b=H1YAdBBM9PkXXaHI7mhD5IoN8AkNSUe3490BiJfQDfffPYNi3eju2wb+dOL9GBdeRHKd
	 oJYwaoDj5xfo7+Im39wg/sIOCzY0ylC8wweBle3zkKHlEzFXcuavsHy36gOhSZK7+d2B7
	 izyaF5w298IQnH7fz1iB7e2hbSW2t85f09YA8Nui2KqtL+DoC8z8FEa2x/m3nsxrW885m
	 zZbakNcdT0YuqKm0Ltp30uSx7N1tLYgwaG+KxaK6Jn2QhYyKfZGKbjFkFQnTIBTS9So2H
	 ntzcmIrkqdwGT7NCNTJPMAPzaGkMCFW71axg0PETEIP8wAxYAIqZGlXBRSjdLjQoxmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797859139;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=9rEbw/pna+pEQT3civ44llB52/J+PcAyBGecRU9eQvM=;
	b=HmN/nfdBBF2xYfhaiYcJfjZxVmQxIJIpZYDramSgztHtq9QSjksRei4jm9oKmT6Rfxsm
	 fMMl//g191DSOi7c6TPKrZZuHSELtS2Hpe2RvBQeH8sjOvHpSCc2ZApFGhsjUAxuvI4Pi
	 JRACifkU6Gi/IUfH8QE5AEZz0nAlu9ePv1j6vzmlxbLka9WUYUcy03W3cphm2fEhJMGTD
	 7KHBXp6kJSAzAK2X0ZAEkHlH9hZ2MDYAxK48PgKyNfhp3KdFVy+TG5J+4/99M0OXe16XH
	 +h85adCDjWoyJlHypBuZkgT2hVA5Z+S1W9jcJ9hAzPuffIMEPx/wJ5wXeNG/uSmnwWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RE+Fr3uV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE67B606A31A
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 13:18:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RE+Fr3uV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0C8FA1F000D9;
	Mon, 21 Dec 2026 13:18:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797859139;
	bh=9rEbw/pna+pEQT3civ44llB52/J+PcAyBGecRU9eQvM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=RE+Fr3uVMwJ/37WSptsqAlMLRZeGch7OvO8c9rq+LVA8g2qZS75Lg8qcDhlZmacsf
	 KIZAptVSnp79fqrjKjtnKkqEAKsu/rtmgg22SycyqannB2JH+rxVuxSJSgTViE6KqE
	 VCaUDpVQDinqjG1qD84it62lLvh+n+PdMCgoh0vg=
Date: Mon, 21 Dec 2026 14:19:36 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: ma2sl@proton.me
Cc: "stable@vger.kernel.org" <stable@vger.kernel.org>
Subject: Re: Backport request for Linux 6.12.y: wifi: mt76: mt7921: add
 MBSSID support
Message-ID: <2026122114-probation-danger-ee7e@gregkh>
References: <w1RatkyjFkIv597gy0UAFJgejNCRgRu--D6HTR-S2yisdJbISKIYcBFXAvSt_Iq2b2XlPtLAXTD6AzG16f-fmfiCg_QxMPZsoMh2wNKWx5I=@proton.me>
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
In-Reply-To: <w1RatkyjFkIv597gy0UAFJgejNCRgRu--D6HTR-S2yisdJbISKIYcBFXAvSt_Iq2b2XlPtLAXTD6AzG16f-fmfiCg_QxMPZsoMh2wNKWx5I=@proton.me>

On Sun, Dec 20, 2026 at 05:06:18PM +0000, ma2sl@proton.me wrote:
> Hi,
> 
> Following a request from a Debian kernel maintainer, Salvatore Bonaccorso, I would like to request the backport of the following upstream commit to Linux 6.12.y:
> 
> 7ae99dd459ba1ea83a9b3d8de254f374182e602c
> wifi: mt76: mt7921: add MBSSID support
> 
> On my MT7922 PCIe device, connecting to a non-transmitted 6 GHz BSSID causes continuous beacon loss notifications and disconnections during scanning. Disabling MBSSID on the AP eliminates the continuous beacon loss.
> 
> I tested the attached backport on Debian Linux 6.12.122. Combined with the updated MT7922 firmware (build date 2026-12-02), no beacon loss notifications, disconnections or packet loss were observed during scanning tests.
> 
> The attached patch also applies cleanly to upstream Linux 6.12.123, without fuzz or offsets. Runtime testing was performed on Debian 6.12.122 only. MT7925 was not tested.
> 
> Could you please consider this backport for Linux 6.12.y and review the adaptation?

Please submit this in a format which we can apply it in (hint, look at
the thousands of examples on this list...)

thanks,

greg k-h
