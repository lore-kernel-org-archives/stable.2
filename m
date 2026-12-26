Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798302196;
	b=ykJXM5tWF0jd97HiDwpBBRaE5oZW/srIHO2qDW9/AYJimMZGMpYwbxQjeMYyq+TdRYUG
	 92X5TMQtbaxF/xXFWXcAR8SQFQ8EUJLuZc6qts23+vCMhU27+Ntt2PdLFXjGBeN2MA0O9
	 N+YportTQ9KNJhJX5i6ZTU43fWouB1VVb1AN6MutlHGEIy72k0SnIc+qScmmGI9k7WIfW
	 Rul2jzSkO9ocSpBZktk3AIltI11tZgoWNyd39hscq0HDLxZPG41Rv6JfVNumJNMBiAqHm
	 f+Ze3eJjijQ2Mwv6POBsoqdXygTMWx0IM6si5lN9IOttz6o+Wv8+AWGvwk2BgxOvZBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798302196;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=PAL6nKYZF9EdAmvg5CO57jzMLlRLPBTD1X9rxBwfTWY=;
	b=S+ux1fYEETZinFoCINZJUWvVaqL2ru2HChgH6DW1PMlzhqbrhQ3NDprkJdlJIURI+k3H
	 4Ktb++wF06571FwlIOMyqdyszoyYGL1t67GogCCP5f4K4LnE+CBT0hMIcdpzyIp6Gl+Xs
	 YOXg2GDqBDSfw+1iWsov3GbjCY/zZ4kQTKR67EYNFMvNuiQjawAMpLQmtMRSNfmwSugJ7
	 rkREGwQ5Gbt3mVue7PZhhUVnPMOuOSvkRBxvhIN9ZShF7wqxkPCZ+kBpPf8I8ornttLzh
	 A07h+60bjlQ7fQAzu+9LZtNW+siQRgOuwaPovSmZKTKHHsQi+JJjfbPtGIjxtizeVxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QNjQMNyI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3BA2606A31A;
	Sat, 26 Dec 2026 16:23:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QNjQMNyI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E68E41F000DA;
	Sat, 26 Dec 2026 16:23:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798302196;
	bh=PAL6nKYZF9EdAmvg5CO57jzMLlRLPBTD1X9rxBwfTWY=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=QNjQMNyI0O0TixpB6Amuqs3Hw/A/iN2/z/zQJqcKBsWRr7AlWTdmC2TvGzQCmQBqU
	 K2HH/H7LEG+S5mDoiUTJ5Hgi8D0ZZFjTmmM5TgEKAc9KM1jQyuZreqxG7pZ9QLGxtr
	 0NTulUDfnQgGbmXfJxtukYHKZkz8KsBYtG2D4uyjm/dpRED6Yf/xRfTmOnNrsZNI1w
	 a2lFhCSRScldMRf6N46NDRUQ4O9IEf3dta03o3ZguJqmdha3kSqWcv9XFOW9zK9/7P
	 vYUdqAz4j0YkQMwRLH6JGSPzyFtgmrFsRi9rkuLmxjsEkcvxFNlnvCBF6pTwD11RjT
	 WsYqSKJ5OFzbw==
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfauth.phl.internal (Postfix) with ESMTP id 3D62FF40066;
	Sat, 26 Dec 2026 11:23:15 -0500 (EST)
Received: from phl-imap-15 ([10.202.2.104])
  by phl-compute-10.internal (MEProxy); Sat, 26 Dec 2026 11:23:15 -0500
X-ME-Sender: <xms:8-kva8DnMDUcyKwEmHIgFCLphSmLfnWg8z2xC2VXR6qH23X0Rg52MA>
    <xme:8-kva5UAmJYAUuXJd_X-IwSQAuAOyDwNUSwsTiQ-AXMX4L7nWhmAba92J9ajkQhKr
    g4ZInz6S9IYsafD_dSarAb-sfLh3Zg2xkmldO7E2T4Wc9ca8CHvANFi>
X-ME-Proxy-Cause: dmFkZTGL5vOiDdEkfyjsUokBL1F7b7XK2Vli95mV2LZja2+oAyscAPQWpn8mXT8BakyRHh
    HkNe6YoojbbNTWMtPPWRF58aERle04WuhbU/pcC7bOTbJlpPrfjVqqdI6s9zOLn9qg8si6
    gT40lSd080Y7lFvI8imI867ZasgrprYwhx9qvFkBpzRo99qDwwIK/vShNmdDABTRy1SkYq
    MVWjDV3FGar2R2NKeno2xAoavU/hTK9f/3NRD5dCu9f6UWC5/4x9hhzGBRAR7gam7D0SS0
    OLdAjq80+J9lUdl4K9rVlnY2BYl+NFiHA1QrT4UpWObTFHImRNBcHwcaV7QSOSjVP9dul0
    ZpiXCDtELH9ncxAylN7yIgCrq3sc3EeeaEbgF4yMeY7tHWRtJyhARuFtTYTeN0C2bYfuPM
    q9zuXFzK1yiz08x5TNQpZb6r8X2RFilnyPwwNaq16KeV+aRYwj5N+BcgZaKD9LT/4Fut/J
    2oLMuO+7gL2V0pU3+/rSnC//VDHRp6lbPQF1FiqaG9/8ZJXyB9DvPNGaJsc+H+MHA8Jxee
    ggT4Fl0kcwYJkdYs18nDembncnw8xcAW6XLp3K7N5u2ubIfIQ5e3Yt7gZWutD5CeDJa/88
    gDAabriNYLo7Lk1TYNBUVv2jT2MWBu+4uVJr8cj/2aCNcSR7uMV3Z95w6AsQ
X-ME-Proxy: <xmx:8-kva_kjTvv_XUCPEnFoBjQ0IGO2j146-O8jrSfKBqlXYyudctxRjQ>
    <xmx:8-kva7AXlQ6ftCiu87pMJUwb4vL5sBPYt3aF3DtJrMlPeomWZD9NiA>
    <xmx:8-kvaxP4fShg0qQvrVeES-b6XFAahhEQ0ala6CwrEv0NnyjP3AF0rA>
    <xmx:8-kvayM4gPjLhNcn_EizEnljIulJdG4lFJ6SbM1oQLS6I1XCD1rjrg>
    <xmx:8-kva5mcmRKzlVSOgU908kYe4m3qaqqkp8saKP4wNyH9WxbhPsORMioD>
Feedback-ID: ifa6e4810:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id 1767A78102A; Sat, 26 Dec 2026 11:23:15 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: Ayh-ZYVvGgxw
Date: Sat, 26 Dec 2026 11:22:54 -0500
From: "Chuck Lever" <cel@kernel.org>
To: OpenSec <security@opensec.in>, netdev@vger.kernel.org
Cc: kernel-tls-handshake@lists.linux.dev, davem@davemloft.net,
 "Eric Dumazet" <edumazet@kernel.org>, "Jakub Kicinski" <kuba@kernel.org>,
 "Paolo Abeni" <pabeni@redhat.com>, "Willem de Bruijn" <willemb@google.com>,
 "Simon Horman" <horms@kernel.org>, stable@vger.kernel.org
Message-Id: <b202ed29-4507-4a20-aec6-13415c189be9@app.fastmail.com>
In-Reply-To: <20261224182148.3562938-2-security@opensec.in>
References: <20261224182148.3562938-2-security@opensec.in>
Subject: Re: [PATCH net] net/handshake: keep a copy of the peer name in the request
Content-Type: text/plain
Content-Transfer-Encoding: 7bit



On Thu, Dec 24, 2026, at 1:21 PM, Kushal Khemka (OpenSec) wrote:
> A handshake request stores only a pointer to the peer name of its
> caller. For an NFS mount with xprtsec=tls, SUNRPC owns that name and
> frees it when the handshake times out after 10 seconds.
>
> If the agent sends ACCEPT right at the timeout, tls_handshake_accept()
> can still be building its reply and read the name after it was freed.
>
> Keep a copy of the name in the request, and free it in a new hp_destroy
> callback. handshake_req_submit() has early error paths that free the
> request directly, so call hp_destroy there as well.
>
> Reproducing this required a modified kernel. With a 2 second msleep()
> before the name is copied into the reply, and an agent that waits 9.3
> seconds before it sends ACCEPT, KASAN reports:
>
>   BUG: KASAN: slab-use-after-free in strlen+0x85/0xa0
>   Read of size 1
>    strlen
>    tls_handshake_accept
>    handshake_nl_accept_doit
>
> It was not triggered on an unmodified kernel.
>
> With this patch and the same delay, KASAN reports nothing and the agent
> gets the correct name. The handshake KUnit tests pass, and a normal
> mount with xprtsec=tls and tlshd works.
>
> Fixes: 26fb5480a27d ("net/handshake: Enable the SNI extension to work properly")
> Cc: stable@vger.kernel.org
> Signed-off-by: Kushal Khemka (OpenSec) <security@opensec.in>
> ---
>  net/handshake/request.c | 18 +++++++++++-------
>  net/handshake/tlshd.c   | 42 +++++++++++++++++++++++++++++++++--------
>  2 files changed, 45 insertions(+), 15 deletions(-)
>
> diff --git a/net/handshake/request.c b/net/handshake/request.c
> index ff739ee81cb8..ce487fde9c4d 100644
> --- a/net/handshake/request.c
> +++ b/net/handshake/request.c
> @@ -255,16 +255,14 @@ int handshake_req_submit(struct socket *sock, 
> struct handshake_req *req,
>  	struct net *net;
>  	int ret;
> 
> -	if (!sock || !req || !sock->file) {
> -		kfree(req);
> +	if (!req)
>  		return -EINVAL;
> -	}
> +	if (!sock || !sock->file)
> +		goto out_free;
> 
>  	req->hr_sk = sock->sk;
> -	if (!req->hr_sk) {
> -		kfree(req);
> -		return -EINVAL;
> -	}
> +	if (!req->hr_sk)
> +		goto out_free;
> 
>  	/*
>  	 * Pin sock->file for the lifetime of the request so the
> @@ -318,6 +316,12 @@ int handshake_req_submit(struct socket *sock, 
> struct handshake_req *req,
>  		handshake_req_destroy(req);
>  	}
>  	return ret;
> +
> +out_free:
> +	if (req->hr_proto->hp_destroy)
> +		req->hr_proto->hp_destroy(req);
> +	kfree(req);
> +	return -EINVAL;
>  }
>  EXPORT_SYMBOL(handshake_req_submit);
> 

This new out_free block appears to open-code
handshake_req_destroy(). The existing out_err path already
calls that helper on unhashed requests, so out_free could call
it too, perhaps?

Documentation/networking/tls-handshake.rst does not mention who
owns ta_peername. This patch should add a sentence that states
the API copies the string.

Reviewed-by: Chuck Lever <cel@kernel.org>


-- 
Chuck Lever
