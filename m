Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797580003;
	b=lPPzIfdHSZXwSbZTI9s2yU71HNPCfI1QGEhJbQmo5Tg4O3XJBYFg48OK4HAzF7HTRTqa
	 Zb26gjyqGYhIb5VGWdir0QmAdt9jJ4ii/hN1PfgoJ5IyQLwfsGNGOVnnqUof3br9lpSIW
	 aSwKlusEHCpbF5jlty6V9vQ0oQJyv201LjSdYUJ5MTU/XMn4h81YRi/RqtSPk7+Emmf0i
	 rXFkijTGcaZxAT8JIRO2SZGzTQtuTpF4/qzAwzmPjXB8lUPqPTu7WX4QbUXa4QHxB7VFI
	 59GOzUpNlGlU28svWi+xK99LOyKexeS7lNa/iqlXf2tnY/Ut1VAc2wfV7Mb6MFJhlhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797580003;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=c7jxIrUkBaTIucdhSDE8NIlzQEs+P2ZJPTlr5w70Mp4=;
	b=bDo2FTW68rYXx6impcu+Gq2CX/gKskhhnA9pQpl/uLCW1WHcU1AeGdb8TITBEeZeichB
	 bx5egm9vlWot8NwvlhliM2eeAGlHeb2LT4UoKqEQCCy1Inw1UvzRVsTG7tLp5Q3Q4BLSW
	 qmxYhjpKZxN6RNEVTf/aF6cVImuzS8MwQSnJ48wDamrs4gypFw0L2CKlyZVubZge4iPT3
	 oS/BiAPHafBmqdE6M7xENGiR4+3PZfPJS1382jfYOP0m5BTphrhvBqHexCyAy88Ez8zYu
	 N9Ca+SCPPWTPGwiaSy3uGsy+4xGQIaXtyVsCVxztt6rmjGk7AYx4xe2Pw5tW+jayidQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tMuYpuj7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B21C606A33E;
	Fri, 18 Dec 2026 07:46:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tMuYpuj7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8339F1F000DC;
	Fri, 18 Dec 2026 07:46:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797580003;
	bh=c7jxIrUkBaTIucdhSDE8NIlzQEs+P2ZJPTlr5w70Mp4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=tMuYpuj7w5F9tyopNeQnpw6hEVmCqR6470HFcdXoQnJW+RI2KyZBwnvslxhs11ETV
	 ZVuIVJnFtNF8GIB6Vyh36h23RpTGsNhK7zFHvkUV8TSRbtoZc1P/MtiIL7jdSP0CIE
	 H98MDEDJsBwODP9c78Rj5FXOMjgtMlZyiCzHvX9U=
Date: Fri, 18 Dec 2026 08:38:48 +0100
From: "gregkh@linuxfoundation.org" <gregkh@linuxfoundation.org>
To: Keisuke Tsukuda <tkdkei@outlook.jp>
Cc: Neill Kapron <nkapron@google.com>,
	"linux-usb@vger.kernel.org" <linux-usb@vger.kernel.org>,
	Laurent Pinchart <laurent.pinchart@ideasonboard.com>,
	Dan Scally <dan.scally@ideasonboard.com>,
	"stable@vger.kernel.org" <stable@vger.kernel.org>
Subject: Re: [PATCH] usb: gadget: uvc: handle SEND_RESPONSE from 32-bit tasks
Message-ID: <2026121845-scoured-education-da15@gregkh>
References: <20261215010028.65069-1-tkdkei@outlook.jp>
 <2026121724-brought-edginess-0104@gregkh>
 <20261218034002.33549-1-tkdkei@outlook.jp>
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
In-Reply-To: <20261218034002.33549-1-tkdkei@outlook.jp>

On Fri, Dec 18, 2026 at 03:40:05AM +0000, Keisuke Tsukuda wrote:
> On Thu, Dec 17, 2026 at 03:49:24PM +0100, Greg Kroah-Hartman wrote:
> > And as this has never worked before, why add it now?  What 32bit-only
> > userspace code needs this?
> 
> It affects any UVC gadget application built for a 32-bit userland
> running on a 64-bit kernel. 32-bit Raspberry Pi OS on BCM2711 devices,
> including the CM4, uses that combination. From kernel 6.18, Raspberry
> Pi no longer supports 32-bit kernel builds for those devices [1].
> A 2019 commit in Android's Qualcomm kernel tree describes the same
> uvc_gadget failure and fixes it in the V4L2 compat layer [2].

But that change is long gone from Android supported kernels, right?

Again, why not just use 64bit userspace on these systems, what prevents
that?

thanks,

greg k-h
