Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796659230;
	b=vRx9ngu3nE5qt/pKoDIS0uMjbDfy0UgH4oONeD7nvIk10mYw2Novi4hF7+OwThqrlMN2
	 EyZ+8SbmmJyZR03OavWPoI+wWdeS2TwsNAdh81E3jmZl7/8ndcoBwqjfcl2eHt/XsMMFp
	 38EsD1mTeaO4z57dXPtlz7hQOXD5JgkVTF9BTI/nsuy5x+AGX7TzkVq5Tko0LMFwudHCA
	 RnAgZgWRqTyGcwAulOmaHD0v+UHRw3uPtFd98rD6K55sX0TSSNqS8D5gA+61XmatZFhoy
	 quVupCxnKyK1wXJzVBz6/ydWD1KrL8POcB7PJ34SIKBaVwsOD7lEndvjKmXpygEryQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796659230;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=Zr9/fUj+S4qysDwFye9feSTrgKT0+ZmOJ14EmpGbaDs=;
	b=BjSQKXdBx44Qv1ceVK+c8zLmXk2oVQzQ75fCdYuc3bHZel3VII45TO+F/mjtvzRjH4Th
	 gUobDYaPLVDkRjXN/EBLZs7WrJFS8f93ob2pf7+dCUFjzKOlk94nvsPiPW+mE+TJlSp9i
	 fEIGzi4mR7o1ZefySh9UDJzQRqhZLdGZyfGR+cmiJS3LJTCpdUp+b8bM0VdcElwIOgXuu
	 7J+Q0c3dSdEHmOYvjuIXFsrQXk3JT5wfvNuCcnTet1EELLcgp1N0qewMQL6Ca3VYKZyz8
	 +lGUZS6Dr/ZYae2StCExHrvkaNJD87rVJf6nqwhmir3mYZYMXTwX39ayseA7G+Fl6SA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Stc4E7lk;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DD02606A324
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 16:00:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DD02606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Stc4E7lk
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4a214c5c4c0so35366025e9.3
        for <stable@vger.kernel.org>; Mon, 07 Dec 2026 08:00:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796659228; x=1797264028; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Zr9/fUj+S4qysDwFye9feSTrgKT0+ZmOJ14EmpGbaDs=;
        b=Stc4E7lkIVDMpgiU8kKZgEsjxsrwPSC18BI5YULuhYldGUvRqoCrRwxQTpZxGmlmrx
         i/3YerGezQqGSt+RqV/1YY6SI/UjRSQfDuGIMRmvpWWm2OLyAn+TnFpMi8BfxbBhRii2
         iOYVl7+73nBDmY3rQmLb0aVj6rEEsxlcxkDaFrxQXzKzGMnF8drxmyrmM/XatW54Si3H
         WtsP942zTNjcyBtcclNw16vb05Okrzsvol+KCXZRMSWBz/9AmIXSSOO8XYK7rdu8HXpK
         Il/1BLlKyximgrN0xLlKYFJPAO9uOfbuiqCy1xlt/Z9tfNzKPUWVJeWtwlD8uiD8hhpl
         x4zg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796659228; x=1797264028;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Zr9/fUj+S4qysDwFye9feSTrgKT0+ZmOJ14EmpGbaDs=;
        b=mPYBBrfz8a5G4OUfFJ1vosNCftuY8GCPRA15WOZrnoOUVo9g498K+j5PRA2r78YqYI
         1RDE+65eLW4K1EFSOCWU/0rBAqHaN16yBpdI3+XNAjIlPOUrzrcGvL6oUgYGhvubNGFb
         CuG+wv7HJdvrNrbVV9iLUkuy9fk5RcGs04PZ/Apm3X+vlnzAFRoiIsUza8J+YncZIQcR
         YHCs0jlyjp5PmucJBuIfG1Jlx7uzSAP45LI3h8bOKWneEyuwwMmZYKXVINbfWfB02Rh5
         dGhv8vXRhhOOrlVd2Udi3Ca9QSEy4R2vVxLP1DM9WgFBbF5b3gzu+xuV8i+5WJr6bvsw
         WHPA==
X-Forwarded-Encrypted: i=1; AL+hErE3AoJwytHSMTlWD9NfIeH3VjzwRaGsUl8N2F+9rUPHKeH3Q1vmMVroPePQNZ0FfjxJAT/kfQg=@vger.kernel.org
X-Gm-Message-State: APuU4Z8Hvgs4zCU+XUprJCf5hOx+LO+M3RvB/nJ5Hi7fzdaWHXzRtKML
	TTMeyJxnP5kTqYSSN+9JVzKy4gpBXLtS9XDYOp+evjj7IakodP7wSUnD
X-Gm-Gg: AZFdTZfcdN+rhPV+N9VAEY9+/rqXCXL0FYvgQ89AuamZKUn/gdJ4Gb+yxIUfvVgvWu/
	JtcdRn2B39pKFdoZgMfytwDalYw0CrCxFKEQR4NzcuvP1cV/fOz/pseTOf98pf3siTFX64qqxk5
	2RNAMBd3DEoJgg8BP0QacAFz7dqluj7MYNWhZ4Pw2ORhcFLA0cyqpJmkx81G7MON6hmqqUnJWqd
	psgucJjL1eEI7erqPc1KusPXr4YPcMFIETI6yitpKZSMqbD8fZnZ2nC27qTNU9k6HljfFEHtI8o
	WG6P2L77661DwJhp3F9Fc84wLz5i1+J6veNFNhv9p8ocuUb1Nz5W1zHjrX4UeGcdUupyj1N4VGk
	aIISKCZa6JcYOTuxjKBvoz5mwNqcgpL4r/GCqj/0X1HWgbD/Wyx4gMnYuiFlslXR359AKm1IU2W
	XwbBpli0rewGaNmfN57L21TA+Oy/agfC+uYbnWn6JeSrtIBhV4hR84OZnit31U7wftzJT1Eiprz
	hBzVjhLsGmoDFIXBDGwV0zZ7znTGjdu0LaIHnU3lwJKTGFXaqaw4eep2cJciCt13ERPm/7gVELV
	F1MbSK6pIEC1im++f2Eyj/RRupU96NZ+fuRTYHs8lk2jkqGAsNknJg5/WL/kawhJ8k21YnJ7rMB
	lkzI/tMB1oQ/w72BW0grqUd0OY1IuK2irzA==
X-Received: by 2002:a05:600c:a48:b0:4a1:da58:1ee with SMTP id 5b1f17b1804b1-4bbeb8ef5ebmr238135515e9.31.1796659227019;
        Mon, 07 Dec 2026 08:00:27 -0800 (PST)
Received: from pc.tail250202.ts.net ([87.110.86.243])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00792c9sm429126225e9.3.2026.12.07.08.00.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:00:26 -0800 (PST)
Date: Mon, 7 Dec 2026 18:00:26 +0200
From: Janis Edvarts Lacis <janislacis06@gmail.com>
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, willemdebruijn.kernel@gmail.com, 
	jasowangio@gmail.com, andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org, 
	kuba@kernel.org, pabeni@redhat.com, peterpenkov96@gmail.com, maheshb@google.com, 
	stable@vger.kernel.org
Subject: Re: [PATCH net v2] tun: reject iterators that are not user backed in
 NAPI frags mode
Message-ID: <xbpww6b3teovtyuf7ehldkfs2ehzjlfyngvpdqjjzrindn7pei@cvqvqhaidwkz>
References: <20261204152303.1731917-1-janislacis06@gmail.com>
 <179648532908.3146.9858580034054402326@kernel.org>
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
In-Reply-To: <179648532908.3146.9858580034054402326@kernel.org>

On 05 Dec 15:42, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue(s) to consider.
> 
> Critical: 0 · High: 0 (1) · Medium: 1 · Low: 0
> 
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
> 
> - [Medium] tun: -EOPNOTSUPP in tun_napi_alloc_frags() triggers io_uring
>   EAGAIN retry loop
> 
> Pre-existing issues:
> - [High] tun_napi_alloc_frags() can still build a malformed skb after
>   this patch.
> 
> --
> 
> tun: reject iterators that are not user backed in NAPI frags mode
> 
> This commit makes tun_napi_alloc_frags() reject iterators that are not
> user backed, returning -EOPNOTSUPP. The reason is that the fragment loop
> reads the iterator segments as struct iovec, and an io_uring fixed-buffer
> write uses ITER_BVEC. Both early error paths now go through the free
> label, so any skb cached in napi->skb is released.
> 
> Link: https://lore.kernel.org/netdev/willemdebruijn.kernel.3587ccd7685e2@gmail.com/
> 
> > diff --git a/drivers/net/tun.c b/drivers/net/tun.c
> > index ae05b1e58abaa..f0e254a194c8a 100644
> > --- a/drivers/net/tun.c
> > +++ b/drivers/net/tun.c
> > @@ -1502,9 +1502,16 @@ static struct sk_buff *tun_napi_alloc_frags(struct tun_file *tfile,
> >  	int err;
> >  	int i;
> >  
> > +	if (unlikely(!user_backed_iter(it))) {
> > +		err = -EOPNOTSUPP;
> > +		goto free;
> > +	}
> > +
> >  	if (it->nr_segs > MAX_SKB_FRAGS + 1 ||
> > -	    len > (ETH_MAX_MTU - NET_SKB_PAD - NET_IP_ALIGN))
> > -		return ERR_PTR(-EMSGSIZE);
> > +	    len > (ETH_MAX_MTU - NET_SKB_PAD - NET_IP_ALIGN)) {
> > +		err = -EMSGSIZE;
> > +		goto free;
> > +	}
> 
> [Severity: Medium]
> Can returning -EOPNOTSUPP here cause trouble for the io_uring path this
> patch is aimed at?
> 
> tun_chr_open() sets FMODE_NOWAIT, so io_write() makes the first attempt
> with IOCB_NOWAIT set. If ->write_iter() fails with -EOPNOTSUPP while
> IOCB_NOWAIT is set, io_write() turns it into -EAGAIN:
> 
> io_uring/rw.c:io_write() { ...
> 	if (ret2 == -EOPNOTSUPP && (kiocb->ki_flags & IOCB_NOWAIT))
> 		ret2 = -EAGAIN;
> 	/* no retry on NONBLOCK nor RWF_NOWAIT */
> 	if (ret2 == -EAGAIN && (req->flags & REQ_F_NOWAIT))
> 		goto done;
>     ...
> }
> 
> For an IORING_OP_WRITE_FIXED or IORING_OP_WRITEV_FIXED write to an
> IFF_NAPI_FRAGS queue, that leads to three different results.
> 
> With RWF_NOWAIT, userspace gets -EAGAIN. That looks like a temporary
> condition, but the write can never succeed.
> 
> Without RWF_NOWAIT and with the device IFF_UP, the request goes to
> io_arm_poll_handler(). tun_chr_poll() reports EPOLLOUT at once, so the
> request is requeued and fails again in the same way. This continues
> until apoll->poll.retries runs out (APOLL_MAX_RETRY is 128) and the
> request is punted to io-wq. There the last attempt runs without
> IOCB_NOWAIT and finally returns -EOPNOTSUPP. Every attempt also passes
> through the drop label in tun_get_user(), so one rejected write adds
> 129 to rx_dropped.
> 
> Without RWF_NOWAIT and with the device down, tun_napi_alloc_frags() is
> still called, since the IFF_UP check in tun_get_user() comes after skb
> allocation. The error is rewritten to -EAGAIN as before, but
> tun_sock_writeable() needs IFF_UP, so tun_chr_poll() returns 0. The
> request then waits for EPOLLOUT instead of failing, and can stay stuck
> until the interface is brought up.
> 
> The function already returns -EINVAL for a bad segment layout. Would
> -EINVAL, or some other errno that io_write() does not rewrite, be a
> better choice for this check?

I reproduced the retry behaviour using the original reproducer, observing
129 calls to tun_get_user() for a single write. I will change the error
from -EOPNOTSUPP to -EINVAL.

I'm not sure if I'm missing the meaning of -EOPNOTSUPP, but this
io_uring error handling seems questionable to me.

> [Severity: High]
> This isn't a bug introduced by this patch, but can the same "sum of the
> fragment sizes does not match skb->data_len" symptom still happen with an
> ITER_IOVEC iterator that passes the new check?
> 
> Nothing here checks that len matches iov_iter_count(it). In tun_get_user(),
> when msg_control is set (vhost-net zerocopy TX, TUN_MSG_UBUF), copylen is
> cut short and zerocopy is set before the frags branch:
> 
> drivers/net/tun.c:tun_get_user() {
>     ...
> 	if (msg_control) {
> 		...
> 		copylen = min(hdr_len ? hdr_len : GOODCOPY_LEN, good_linear);
> 		linear = copylen;
> 		iov_iter_advance(&i, copylen);
> 		if (iov_iter_npages(&i, INT_MAX) <= MAX_SKB_FRAGS)
> 			zerocopy = true;
> 	}
>     ...
> 		if (!zerocopy) {
> 			copylen = len;
> 			linear = min(hdr_len, good_linear);
> 		}
> 
> 		if (frags) {
> 			mutex_lock(&tfile->napi_mutex);
> 			skb = tun_napi_alloc_frags(tfile, copylen, from);
> 			...
> 			zerocopy = false;
>     ...
> }
> 
> zerocopy is only cleared after the call, so the copylen = len reset is
> skipped. tun_napi_alloc_frags() then gets copylen (128, or a hdr_len the
> guest picks) while the iterator still covers the whole frame.
> 
> Inside tun_napi_alloc_frags(), linear is the length of the first
> descriptor:
> 
> 	linear = iov_iter_single_seg_count(it);
> 	err = __skb_grow(skb, linear);
> 	...
> 	skb->len = len;
> 	skb->data_len = len - linear;
> 
> With a single 1500 byte descriptor, skb->len becomes 128 and
> skb->data_len wraps to about 0xFFFFFAA4. skb_headlen() wraps back to 1500,
> so the head copy and pskb_may_pull() both succeed. For a TAP device the
> next step is:
> 
> tun_get_user()
>   eth_type_trans()
>     eth_skb_pull_mac()
>       skb_pull_inline()
>         __skb_pull()
> 
> That pull leaves skb->len below skb->data_len, and __skb_pull() calls
> BUG().
> 
> Could a guest crash the host this way, just by sending a frame of 256
> bytes or more in one descriptor with a zeroed vnet header?
> 
> A second case: the first descriptor is shorter than copylen and more
> descriptors follow. Then data_len = copylen - linear, but frags[] gets the
> full lengths of the later descriptors. That is the mismatch the commit
> message describes, and the iterator is a valid ITER_IOVEC.
> 
> Reaching this needs vhost_net loaded with experimental_zcopytx=1, plus a
> TAP queue created with IFF_NAPI_FRAGS (CAP_NET_ADMIN). vhost can still
> attach to such a queue through tun_get_socket().
> 
> Would it make sense for frags mode to use copylen = len (or never set
> zerocopy) in tun_get_user()? Another option is for tun_napi_alloc_frags()
> to reject len != iov_iter_count(it).
> 

I will try to reproduce the issue. If I'm successful, I'll send a second
patch.

pw-bot: cr
