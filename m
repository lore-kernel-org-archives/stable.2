Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796773971;
	b=lcp/wc+1N2pTqxA7VedfTSOEI5n1AuvHaB5ULuCajuF9eX7ZG4V9lNET4v80KZIaHF1L
	 b/gPLgFZyhs3w0V6cUmDPqS/MbFPm2KOfCw8upYAQEK6fT5EkG4F0OS9E/pDBhLzROyp2
	 QUBWmcEVHvRpcLecG0vwb1Y9qSFtzoK7K8CPoHIT9PO8vMtP8Si/TTKyaU1gpnUUCj6B9
	 d8K9ZQiZBYMDuQq6Xj4Hb97LoI6OooAYyuNglLRPwwMfUkhauT3YlcczQd5umU3urX4pp
	 U08Yv0vED2LIrJKCPeFIlOgNEAFFAWNMfRXDIlxMXQkiv6K0aC4OaoiD4blMKfosHSA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796773971;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=zJLWVQrYc2lCJwpPcxavr4BgypneSQBse+6mpStuh/c=;
	b=Q7jfyGQ3uinxbeQA5pkgP2NyWYs7Tk+qQaKnF7NNIHGrnvyaU0TIPZYBy6aKr/y0u26r
	 GvlF182iTsH1wKU43mUr5QxrBujn2FKom7kOi4tYTnqE+sm0cEmTbiYoUcDXDEBMMQv3s
	 qhAfO5pZKTyqEPy0b7hBHxvKvjG4rDO388mHY/1SZ2ZW3XnpiF/4r+MRaNttUGAnZnfI1
	 7QnFeADFf+UGtXZe91p3tOyE8LMNeaalLWyFNJFCTPV24cwin28iwCCRNQovXtKjlVDQG
	 L1XHZV8FPcQHv85eEfQTFQ9Ksp0eJ7M3G6xYHX10YEOglHFMX9Pgb0Cf51XF1qyQStg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=mZkuiTaT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3142606A31D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 23:52:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3142606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=mZkuiTaT
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6b7ddb99db4so469468a12.0
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 15:52:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796773969; cv=none;
        d=google.com; s=arc-20260327;
        b=pGgHMwLL3wqbiAs8v0BqUDsCVSTOj/R2OVfNtMVjBGSLdyHXsaLV/8mdr8JrIr3Irh
         W78cUs9QOlPZ55AXrkorohsRKcDDn6Okh4LordcHJ5HAnhXaieCEwoVTxtHdFt8dsSuk
         I+iqmqkpK9xyrFlo6ztetddVMlgCPXnMjBeyJme9pf+au4KteW5H+/sLdh3S2qN2ficY
         qG/0bycku+lt7hDM0suCoCLC/aWsWQQmBPBko4lS194cF4o3xGjTV1yIMLC3JInl08Zp
         PfPhvwhbcAQP/MhnN871bPHGQ3R3O+3FE0sG82dlZiz35xtv8JxAxypYUv6TXl6JYdyz
         w0BQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=zJLWVQrYc2lCJwpPcxavr4BgypneSQBse+6mpStuh/c=;
        fh=Ee1sdIQ1X7GXfX117iiG8dTYg5QVljoeEIPrnI62OBA=;
        b=oZhuRtmPiVKdmqO2n3vnnHMCCE52SDIjEEfQZ5asorx+BwHNhX+4n8Hbl+oHdqqLD8
         Cz/Pw0VblnOMKgUDyMv3iGifdUFYLy9rB2iiWtybpBW4wcumle6DYRp51tuI0eSAmbAJ
         zGuA6CnGraJ96mh9stA8+3afEgGBXiMFa8LvhVKyjGv42BX9UC2rijPrTEne99FuZVKg
         PDT2g4kJB7QvYM0+E2MqEuZCuoABy7F6Urkre243+w+YA0S8AvrIKVI3y2jOMf4gWcBV
         pavlNPNNzxyU5doqGslTb8en44QltqarPQ11t4HAyFrrXyOdNvKZzGX9oNLrTXRTT9uL
         jIuA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1796773969; x=1797378769; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zJLWVQrYc2lCJwpPcxavr4BgypneSQBse+6mpStuh/c=;
        b=mZkuiTaTG6086UU//tcGZ+32Jw8XZ+uwAAwA1nj6Dj8aeRYTLAHCzfBHLL6TY94u8E
         34dTYtK2LBLvanIlTiWO5Crz1DusSfP5M9CtGtMJAmBdgZcNyoqUEK8sGY9uUOowDHIt
         Ye2F7BpgZ5T3frCk/V3DfvKzCakbY9J2vkTzm9MjjnisjUA6SRAbmyRKBFBReiKFoU98
         ztobnIex6qyI/7NdZhuBmj1rG7gj7oFffmt8XgY/WrsKOH9cDy+bitnrnYIxhL12DpBt
         pvNdg58psZfL8ONmWV/8tTpUSoGCY2Q0rN6NH6glbA6G55I4zTRgICHYU9TswCrTzPZl
         Ex2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796773969; x=1797378769;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=zJLWVQrYc2lCJwpPcxavr4BgypneSQBse+6mpStuh/c=;
        b=STrAE/imKDbzEO6T4xj5+G4qYq1Xpge7sDpO9pYYTnfYQOjkd4C2TXF4WqsMNIgp9Q
         9bIRRuv7ssiPKkcnyGy2iezgs8/bgP8wN1rK+Dm80VDorywqcWpy7Y+7ZNunh5zYrlqD
         aN+by/hAWpO/3m2Qtz29050OKU5mWQg+Sqi34oXo6+MnE/zK1Ht5gwaoTQ8Jmnv3NP4R
         AAZPfrADmB2IFrua/Ukklk+AA/HeLLy4C+bkOCPkhU8jqDmKHjgpQZazJMobdeevDAyO
         LZke6Oyq0zWbNQCTngFSL+Ugh9wWErALjuPE+bJik3qpGjmS+zlTBOn8v4Qb8O1ilLpC
         +ruA==
X-Forwarded-Encrypted: i=1; AL+hErHy6BV0dc5uJi03v70vrL7BST4moqyW3cFnPdfRqtrrmd+Rzz0M0Haby/9gg0Fyt6Bb6cWBpiw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHGWqFyWNRv7In8OcWZBWBPvw/4P/XedGMuExnbocUs1CV/n2/S
	Vp+1Vm3cvfnwe4Fc8fn8WTkvzePQh6Bs5eWqIlFZjaQdtTNLZHm3oXcBuYCBLM93lh6PQSa+9ok
	hq1af54mLuP4jMSDYdDndAFdrabunDNCXSrm2EGs/UA==
X-Gm-Gg: AZFdTZddO00v6s7e37sUc5/HhKg5AKTX1nRkCPTUP3jZsewt+rdAxmB/0yyYPrnrORw
	ft24ZBuKgy1zmyQqt/canbLTeHBGfG0r6R+Ty1Qz6PTBaSj8ZkCWSTLDLznsm9Z3Yn1DlYmh0H1
	agcrpPSQRcVa2gfZgMVR6QCj/fqLn9ZD5+SQ2VKmIH2YMxcT7BLNvZT11ben8X0vzmsAvirD5Pn
	ywonTXNwZuyPp3zAI/uy9tNh6JygQkGJixSy/4PsOXTLmpuJS7i+56YGRqOc1pu+dDtN4WQnb82
	JNgG5TmHYYhCZGR+rKcFBha0XbMndlLBFQG6irybq8J1Z1IbuGtfp1kkGEhN5pnHhtopvfkr5fH
	NjhQSQJSZSwCct3TEM8jCVX3QeXzCfcZFS7eRvA7/fVlL2/xfTfoKDu+p/vmn39zExRA4vBNSCt
	igc4vNKeAnYmTIS7GF1oaXD2ofTK4=
X-Received: by 2002:a05:6402:1e91:b0:6bc:a422:faa4 with SMTP id
 4fb4d7f45d1cf-6be65e17775mr441724a12.23.1796773969027; Tue, 08 Dec 2026
 15:52:49 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207-b4-libceph-revoke-fixes-v1-0-9afe8acaf610@uk.ibm.com> <20261207-b4-libceph-revoke-fixes-v1-2-9afe8acaf610@uk.ibm.com>
In-Reply-To: <20261207-b4-libceph-revoke-fixes-v1-2-9afe8acaf610@uk.ibm.com>
From: Xiubo Li <xiubo.li@clyso.com>
Date: Wed, 9 Dec 2026 00:52:38 +0100
X-Gm-Features: Aa3M54o1iVH8w5FIs7it80je5wOgLJzalJ96ysiEBWLruKjj6fQFhtknZ-cqGds
Message-ID: <CAOJNxRLa=DJ2NfPR4CWHx7JG8VpgOMdzvq7jqorU9vkOZtoCPQ@mail.gmail.com>
Subject: Re: [PATCH 2/8] libceph: count each piece of a sparse read extent
 once on msgr2
To: aainscow@uk.ibm.com
Cc: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
	Viacheslav Dubeyko <slava@dubeyko.com>, Jeff Layton <jlayton@kernel.org>, 
	Milind Changire <mchangir@redhat.com>, Chris J Arges <carges@cloudflare.com>, 
	Andrew DeMaria <ademaria@cloudflare.com>, ceph-devel@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On 12/7/26 23:59, Alex Ainscow wrote:
> prepare_sparse_read_cont() receives an extent into the message's data a
> piece at a time, a page at most, but takes the whole extent off
> data_len_remain when it sets up the first piece, and each later piece
> again.

I couldn't reproduce this one: base + patches 5 and 6, and base +
patches 3, 5 and 6, with slow replies on ms_mode=crc (5012 and 5329
reads) gave no WARNING in revoke_at_prepare_sparse_data().  As in your
runs my extents were all a page or smaller, so the multi-page case was
never hit.

From reading the code the change is right: the first piece now takes
off only what it sets up, like the later pieces, and the revoke then
skips exactly the rest of the extent.

Reviewed-by: Xiubo Li <xiubo.li@clyso.com>

Thanks,
- Xiubo
