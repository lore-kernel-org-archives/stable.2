Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797786595;
	b=QlslSJlb0HI3mDtYxf+rmh0/IaepmPfWekvU4zI3goSg46VK9/zySNzAJI5dSvYDkBje
	 jHho0doKLJEgR//OroBhVLlBsZjF96PybwSzFc75NUexIeaJSYApkCoOeebTOwrnUNFOH
	 Q0BjHHgFRlVKuyK1i5/HWnAvU5eSHGwzZoT1HuiLW2w2RNq2vburEY0PFOLZScrAMW0Rc
	 NLaSXG3eD3VVr0PH6RSorQ3MXjLX20Nep4LYf3SgOGo6bltOvxZuv9VqRjZo7R2plsZlA
	 AB2TRhd1r9Wh0StEO7xiC1DjGO15amSnporVvGPzn3wdnHFx/dwun7Whf2jDtQoYPwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797786595;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=Sy+nqFUnuYhpxwbBjU/i5kPCmJkus4LeGeZ1kBoGkio=;
	b=0/u37tfObj4WxwvNYOLc3UC98epKUu7HzzP6HlW2/Dx58Z+Fi7ZVD2Uov1r/hqAqrWFL
	 sTBUr5xfDji8WJvw+vtgJcRaV6ByuZBhr0bW/AIXZb10yVmwbHDBZo4nBkRTWP2fPSCMH
	 ST44Rb7nJT1MCjCKQdv09M+rK1+JvYqN+pcj/bYh4z/Rx0xMoD1c1W0YtkO9rxhc5NRrU
	 7a9WaBY7JDznm/5kMYQl71UF6X0jwARn+7J4oi1DxJM7hjpiNwP9938tIPeN5tiTWxSJA
	 4T5ld0UXQEK5fK+fItjlEi4aaz2ScXTYgcVgiA3fnJ8Z6qYy5+gd030O+swpq4vsoXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=muhFrDeZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31BD2606A31A;
	Sun, 20 Dec 2026 17:09:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=muhFrDeZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3BA051F000D9;
	Sun, 20 Dec 2026 17:09:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797786594;
	bh=Sy+nqFUnuYhpxwbBjU/i5kPCmJkus4LeGeZ1kBoGkio=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=muhFrDeZabQCnEuZSjiBeYYH/hEACOtl9He4DGJvYUsKlgqp1jHn/HRnF1pI7TJx3
	 Ac7qJ9RWp/JU5/uKqhm52GNWhAOJ6A9GPNKJ+NL9ZCdVd0KKVSGSbxQZxVpgmfE7U5
	 K30Io78P9HP7axvQ3Rr4SQDT+58/gbka4VWr8gmU=
Date: Sun, 20 Dec 2026 18:02:14 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: Daniel Suchy <danny@danysek.cz>
Cc: stable@vger.kernel.org, regressions@lists.linux.dev
Subject: Re: [REGRESSION] Linux 6.18.69: ICMP/ICMPv6 RAW socket receive broken
Message-ID: <2026122046-spoof-clubbing-8cb8@gregkh>
References: <a8c58e67-97be-4a33-b145-cf3925eebe10@danysek.cz>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <a8c58e67-97be-4a33-b145-cf3925eebe10@danysek.cz>

On Sat, Dec 19, 2026 at 07:47:23PM +0100, Daniel Suchy wrote:
> Hello,
> 
> I found a regression in the Linux 6.18.69 stable update which breaks ICMP
> and ICMPv6 reception through RAW sockets.
> 
> **Affected version:**
> - Linux 6.18.69
> 
> **Last known working version:**
> - Linux 6.18.68
> 
> **Symptoms:**
> 
> ICMP and ICMPv6 packets are visible in packet captures, and the kernel ICMP
> statistics indicate that Echo Requests and Replies are processed. However,
> applications using RAW ICMP sockets do not receive the packets.
> 
> For example, `ping 127.0.0.1` fails:
> - `SOCK_DGRAM/IPPROTO_ICMP` socket creation fails with EACCES, so ping falls
> back to SOCK_RAW.
> - Sending ICMP Echo Request succeeds.
> - Receiving the Echo Reply fails with repeated EAGAIN from recvmsg().
> - The corresponding RAW socket has an empty receive queue and zero drops.
> 
> UDP traffic is unaffected.
> 
> The problem disappears when reverting to Linux 6.18.68.
> 
> **Identified cause:**
> 
> The regression is probably caused by a missing prerequisite commit in the
> stable backport sequence:
> 
> 734ea7e324ad – net: always set reason in sk_filter_trim_cap()
> 
> This commit initializes the drop reason on successful filter evaluation.
> Without it, the subsequent change which makes `sk_filter_reason()` return
> the reason by value can return an uninitialized value, causing packets to be
> incorrectly dropped.
> 
> I manually backported commit 734ea7e324ad to 6.18.69 and confirmed that this
> fixes the problem for me.
> 
> Could you please consider including the missing prerequisite commit in the
> stable series?

Ah, just found this now, I reverted those 2 patches and pushed out
6.18.70, sorry for not identifying this one as well.

greg k-h
