Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797606229;
	b=voA0mDLKMzeiDUqq4A5VJc5x1tzH6JGKv1PnvQ4oL2V9YOBBWWfB2bGtdy8GVlU38KKO
	 yNBaVud3bzIATp3PqSRcQOslsrTqitrolK3NOVeM4vRlwLYeKt9mWNOHbz5REsopfZHaS
	 L7Qeu29xDYeMA1zujn1A7A+1pAcTpCyKbrg4R+cvjCmPXp3ewByQb+AzTj3zJr07a0PlG
	 URnrdFfMk/jZx97Hlfd3jeb2ZOudXILrJ1aOmgCHMkRpnkLIc4RhwMu8vBwqKvmouhZS5
	 fn4xIGvWxfr8ID1yoNWoHdLTjch0Vncmh3nqnhNGBIDdLAoHljTVvL0ZAldfhN/eh5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797606229;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=EwsH2Vdc4bBjpCuSgDZoSZv6WrplbYGEoq8pioHjtog=;
	b=Lk8UOHojZCdGhLkh12JMZNtMXdHC0s4fAXYNaU0DvIatWqUXgxWPTRhDcNk3OuiiB6w7
	 zJKDP5DtkYtTqG0TUfQ3jSDDQCPT0FqQCpyr5wwHl0joYtTGMpzJLNnggwsL3a32mgz6r
	 uRfkagXbhmgkXp/aNu1PBnD0DGmYOy2JreG5o9GjydNV4A7DFkRK0LVrDvXpyQqOGnBsK
	 wBaUVqywQCh3rzA7nEeFnu8gHu3+mix4PMoi4qK6CozE+hxoJ6gVS0JHhiFLIWN+e81ar
	 vKZd47kUC1rBgPriPTm8w8D67sFLiesJBj1w0N8eYU3Z6nr9RNnnIx3WMTlT0BxxYiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="AutW/Bxh";
	arc=none smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A920606A32D
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 15:03:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A920606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AutW/Bxh
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6c92a83cbb1so3055427a12.1
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 07:03:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797606227; x=1798211027; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EwsH2Vdc4bBjpCuSgDZoSZv6WrplbYGEoq8pioHjtog=;
        b=AutW/BxhSpfZv2p+BqwS93kJlP1ItalWQJ0G1AofziFJkXKHw688kMLOxY1si0dNjj
         za6h/yTL4wHG6IN0TvvgU6NtM0fPsS0rTOhXhpCAgJYqLTHGPOn4mwThZL01ojvpYE6h
         qCkFnSKdpvvW4hlbyxcg4HjVH3hRYGVALLZ4GBYIkPQsnqGFYktKuwxw1eTZBK1oa8GJ
         tHNtQ+1a2suHLx1jvnzoy+eb+gp3gGjXh5NejmQDuxKDWb0vQ0vKaDkHxcvhkWB/Ff/z
         9e/OF+r0uOYNZESbCmnLeQUNu3f9X9YafzBvNsq1jykhOa5ix24riQe+s2L0vdAoVJxZ
         KJGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797606227; x=1798211027;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EwsH2Vdc4bBjpCuSgDZoSZv6WrplbYGEoq8pioHjtog=;
        b=etab5cQuNSGmqhVDx1ZdzzBAIEkzijU9LoRzch6GMRA0KJKJHLSpDTJZnycaO7zX+/
         XjW6q1S0tgD6fkLlnw7ordhWEbLlR+UkklHBjDMRBeFJPM5+2k+Ms0+9hRUDeGP8Fl9n
         Hh8sQSh5v7hqiEPA+T476qV/IZgvzoCM3iAvxlciWAM7MnEWxoQfijzMKtDT8Qe7HLIC
         h4Yw4NiJR3W1w2reC1nR6D18D+8x3AjPJ4nOpF7vWOcX2I9BCQystlK/2+/OFixE1GOH
         3NsggVtTu6nPLVjcNi3h93xqgKQNvApPxT+J7iC0C7qsSo3LUQCnocmDoNFR6g6m/oZJ
         AsQA==
X-Forwarded-Encrypted: i=1; AL+hErFj6tnp5B78byD2OTBfP/0wcqBongTK90peRUA0wp4juJv8P7+ornOf66qJntJRBX3+zpE6LAM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEjQtF97MM43xj67jQ2D9lJLnYiJ5q3mn7Xam1sKpA5mENOvkOW
	JuTEBrYlfnNiF6sfwNScOIByWvNUzleE4g795dKhVkGvv9k5izgfVPVc80zPV6LP2dh62A==
X-Gm-Gg: AZFdTZdbeZw2TPOmbMlmqCJ/Ajh2FAX+OIr0VUPFlUhe7buHbEfpRUDiJWSEKzg+rVV
	iR4pMHdnz6yibmWYVSfB21jwDNYF/RFjBGM1nvptY9D0izezBjblEzMKZKpwMtJPHXWJBF3G6Oi
	Ewr/V4vkv8K7lE/5H4v0okwyII+rU/uHxNvdpvLJQy25/NYNc2dErSzm3Uv01cemNzVPTrPlKhT
	r4UpWoYlu+23eZSaTqo89M1jEnYcK+IZr553HLnA/tIqKITsZaXUzhCCWLshwS3FczWnC8wWj5o
	X6C+H4TratioJq09/sLsP62MNez/v+cTgaF66pXu5+xK1krVGt8EJOEekGlF9vHJSihBpb07HFV
	scrfW1Mxrws96dJhmc72J6ile9C9P9EsINOpRpCfx2Cs3q2pHXqTPh4jtr6eKSWLyXZK68uOs5/
	SlJyD8UgJMrxyIPbpTRSeTXdnwCuR4Xs6hVNH/pZR3SlowJKkevxrQENpKwouHD6tVosyoHWRHP
	CS0cNNlrk2FwL2MGejW68fPNAn923j5AXL8RqeBnlGPh8w7nSkqncryyTKLbjbX3SIZvs6A8Sh3
	hEJQ3AA4iq89Qvf8L+BhGVr4OyQ8pTAxOa0u8LKMekw0nirsm7XqStlkB9CWJeMGLhauQZgcSH1
	NKq26GncyBXZwNMNC3Br2cbdoiEYCBwO/ccczWK8VwlrT7reWiBP9llC4OtiC2/kND2z5fALmfe
	fYgyA+hJGFoz8oaWs=
X-Received: by 2002:a05:6402:234b:b0:6bd:78a:2fdc with SMTP id 4fb4d7f45d1cf-6ccacbb23e0mr1693690a12.5.1797606227284;
        Fri, 18 Dec 2026 07:03:47 -0800 (PST)
Received: from fedora-laptop ([172.245.82.59])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8fa90f3d4sm3312406a12.1.2026.12.18.07.03.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 07:03:46 -0800 (PST)
Date: Fri, 18 Dec 2026 16:13:12 +0100
From: Ming Lei <tom.leiming@gmail.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: linux-block@vger.kernel.org, csander@purestorage.com, josef@bacik.io,
	shao.mingyin@zte.com.cn, stable@vger.kernel.org
Subject: Re: [PATCH 3/6] ublk: let the cancel helpers take a drained flag
Message-ID: <ayVNiKVAzpu0vqvx@fedora-laptop>
References: <cover.1797567835.git.tom.leiming@gmail.com>
 <6b5da8e27f2e737065e4ae34b73ba06fe128d0a5.1797567835.git.tom.leiming@gmail.com>
 <50b5deea-2652-47b9-b299-49d369aa8195@kernel.dk>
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
In-Reply-To: <50b5deea-2652-47b9-b299-49d369aa8195@kernel.dk>

On Fri, Dec 18, 2026 at 07:00:39AM -0700, Jens Axboe wrote:
> The flush data request which waits for its post-flush is skipped here
> for ublk_uring_cmd_cancel_fn() as well, and that caller can't pass
> 'drained'. Killing ublk server while emulated FUA writes are running
> hangs for good, with or without this series:

Confirmed, it hangs in the first round here too, and the device stays
LIVE.

> -	if (!drained && req && blk_mq_request_started(req) && req->tag == tag)
> +	if (!drained && req && blk_mq_rq_state(req) == MQ_RQ_IN_FLIGHT &&
> +	    req->tag == tag)
>  		return;

The change is right: task work is only queued for a request in flight,
and a request ended by ublk is complete after patch 2. With it the
reproducer gets to QUIESCED and is recovered in 12 of 12 rounds.

V2 will have it as a standalone patch after patch 2, with
Fixes: f40139fde527, and test_recover_06 gets a third mode which kills
the server. That mode fails without the fix.

Thanks,
Ming
