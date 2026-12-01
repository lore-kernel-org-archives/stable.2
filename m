Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796104327;
	b=a1vml1ZJEwd0sx+cn9U2MXWYpSDVYAQkewNz3O/VYVQIWhaLi9HcA2GUY5B3oDrDvIyE
	 qkcq1884YaTC813GgaVSI/zXGicKYFv/9yivyM9h6+hHrNkVBF/vquDPzyRC5kF1yI3O9
	 zva9Q4ZDRvGrMF7q/85BlFD7sSGP9Zl/GoG63/jj8EBaKSoN7+ct26LZ2+LKx7rv77xEC
	 SrUHzZO0VaATFJ0qj+1ZAOFwPIOjkTeJeg48swNWaKK2w3yiwPC7VxfG38cHhxz+SAQN+
	 U5OCK9q/PP2+iXSTPaA35gjdBaCntJD5zSt1fuOq3Gq5eSuS5GaeeHy10u2vMYShrQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796104327;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=qrGDp6QmZBg+gWzAXWw0nUi1r9tbZkSkxx29/vYChxw=;
	b=0aUqtM6DB1MrFlRqSbbuGD7kAYUwspOA3QUMWS2lZ4n2Xw6r3d/8QhD/vECU6RVwNSaH
	 GqGbTmJngyXT3JbQL1sFOIkNwx3k3JHmgiRiQHJxV9VtIu/6sixPCO6c5Db+/EZ6N3la4
	 5XdYY1EzWmITvYqzGxx/Ww2+3QcwbMXkCXbZQ3goi2qNOJhwyyT+cPbbrCZq4ZyvUqyO3
	 a+N5fRbecQHpPTMnIYUfhv/juiEo0MC+h+ss/imsX4e7ON7Gi2cS8nN9tjk5+qYJpmPlA
	 s47Q20BPy4tyrhDBrkBgwoMfOI8Y/oyYzXS9YBPHBpJwDWvUYYYDgY6U0fvxVA7ZHOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ov9DQzzK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E93B606A31A
	for <stable@vger.kernel.org>; Tue,  1 Dec 2026 05:52:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ov9DQzzK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D12101F00893;
	Tue,  1 Dec 2026 05:52:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796104326;
	bh=qrGDp6QmZBg+gWzAXWw0nUi1r9tbZkSkxx29/vYChxw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ov9DQzzK5LGkLMAU732sgDBZq5352FZgnmFsQCM8wl3OFJmNS3SYMRyT3r7RSOMSy
	 nEOGVg6z59W1Z3seRQTI2ZoERHMSo8UZu9ksIE5M6jrl5XlJgEmCdmM40s7uhRLs3W
	 Jedjw6s2Uv1o/TEIHnZnbavEMSDaG0+qw8SLMBUI=
Date: Tue, 1 Dec 2026 06:52:01 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: Tanuj Sharma <ertanuj96@gmail.com>
Cc: stable@vger.kernel.org, pkshih@realtek.com, phhuang@realtek.com,
	kvalo@kernel.org
Subject: Re: [PATCH] wifi: rtw89: modify active scan rule for 6GHz band
Message-ID: <2026120121-debrief-grant-677b@gregkh>
References: <2026113058-confusing-such-9c8a@gregkh>
 <20261130195026.48539-1-ertanuj96@gmail.com>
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
In-Reply-To: <20261130195026.48539-1-ertanuj96@gmail.com>

On Tue, Dec 01, 2026 at 01:20:26AM +0530, Tanuj Sharma wrote:
> Hi Greg,
> 
> This backport is for linux-7.3.y and linux-6.12.y. Both still have the
> vulnerable cfg80211_find_ie() call in rtw89_core_cancel_6ghz_probe_tx()
> that the upstream commit removes.

I have no context here at all, how are you responding to an email
without any quoting at all?  What just changed in email clients to do
this so badly?

remember, some of us get 1000+ emails a day...

greg k-h
