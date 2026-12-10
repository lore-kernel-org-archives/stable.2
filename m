Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796874451;
	b=GnQ4IfL9Hhyz+crFCLsexKKf9coRsnhjHDDGs5Z6UkJZ1ISm7IjZkp7TRfGwwE55WxY2
	 I8uny2QgWz2rw59HobRL+aKx+xV9cyzQGkwqRSXRGvlj3uy1GAP+HyCjwjsOKC2kwwsch
	 RXfwdJ0mks+AaMPqzblGyZ+CDbDNmWwfaFspkmMsIBH4bW9rCX6UfO6HYN3Ofop+qx0yg
	 EzNIgX6EgVvawfkMbG/58UZQveWS93lAi3z5y6d1m8CUgBO+kXIPB4IfIVf3OHCf+Ml4I
	 4aYkC0TTmbnv2QqaXQ7t2nga5JVGVyYwZHc6iII6gVQg6a80qgjJEDEhADsHd0kefFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796874451;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1mrKBW6chobj4ylduo9WumYGnAbxDAku6eZqGMVNsJc=;
	b=GKjKypVWJipzzewjCneZyo/4hUy+xvpoFDRMUvXzwDWOreZ4Vx7nnBZ1lXRfgslKoHx9
	 ujNdrDCQ28qEYOUdbX+Utv2ACIp7Bhik2ORNeXf4207h+i5luwDS9y1OUrx9tqqyBZfDQ
	 qZnLoQeCwvCDPDpIzh7fY+C6+MJWNQeVv80+SDy6O4bHddYxcHp3ZORs2QN4Uu4M9ocUf
	 eRJjKzZtkjmXAqiTfniRKVC/29rdQ4r4kZATp7PUHpYNgyrlQdZA1P2kpu1FlrqSR5Ytf
	 RYzoQ+32fYJZpYRJCbiLQAXIphwxyDhnFeR0vlyj7KcprcfIajvL8o6xiQCKQLXpfcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TdbB9Xl6;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8290606A323
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 03:47:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8290606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TdbB9Xl6
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-386bd881d39so3314345eec.1
        for <stable@vger.kernel.org>; Wed, 09 Dec 2026 19:47:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796874450; x=1797479250; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1mrKBW6chobj4ylduo9WumYGnAbxDAku6eZqGMVNsJc=;
        b=TdbB9Xl6oZsM1fj9ztD3xxJPWoXTEuTx138aT6qkxFx6sy6wyjQA83m6JD1PVCMpv6
         JUYlMxDuuFEBbMcJMB4uGrZ5jSB5dqrC5mAYI4hX+E6fNlV3HpIes0ZmltnCrb2N3BVU
         Alv45/oRf4YIZVp0Gp2a0xUmJ42B3nneIE4Tz8dxwMkvi8OkqtyfxyL4Lu428aqLen5N
         AOZni9T/CcFrWknRPsg5dYOPJbHGpeGhlaX3Umz1E79v+zPujlvon2iF6E+R1+rqoTeV
         dXiKbFYKF01KP22sUms3xDir1VRrqpgoqg3nmil9VYkzxdTQ04x5X+12UM6EpW5RBIOd
         QVxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796874450; x=1797479250;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1mrKBW6chobj4ylduo9WumYGnAbxDAku6eZqGMVNsJc=;
        b=m/aqz6MegEsLALfu37v5jLY7B+rg2rsd52psXObf+tTHg9/8gEEu1ToLpWQr4ihQFa
         jldh4r+DH9msiTQ20lDm+ZbG3cgEEAEBvhSDEdgKn/UQtISOLmPyMsKWInOrcMz0RRtv
         UnYR+Ne4DGoHqTvdUQB3nivgSuh49tuEaiPSJQdZfWFlRXJyadBI6oM8lv8gw9Jft9M8
         qGXvKtKuUvMjhJHo1nApbK/9HwY9xIay0aLup9csK0UFMpDCRUYin4Rqb90zYNohI7jM
         7raaUkpEtMYu5CDdICnWfyYZHm5zxAiBTiYDQhkfVf8bRs5dglk5RztJ61hIN+TMWPy1
         qfPQ==
X-Forwarded-Encrypted: i=1; AL+hErEM3p00aF0eVPAG0+EEItQRCtvexM0g/d4+Vb23uxfpn35zLx/z5yOJMjY25TF65bDsdZa/lBA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHW07MwZhE/cV2bF7C6i8HnXfqQXNLISrZBG7Zr12v9YH0spx+5
	SHn6EQBNsAHu51cmwot8LT9URzB04WTPX/7s2YrDr7X/d0myrJuMyI0j9+0HVBaQ
X-Gm-Gg: AZFdTZcz1QASHMtwSEa8NyoynpGddy2H6T8ShjgBDj0YRSpnPPrhQ1hFRyAO1zDc5nM
	3y6onh+ko86MqV4dD27ow00cbzpiyKLPsqtNPRUjeB5G+nwUhcECAjsog2+WfA1kDoJJ8jFy4Mr
	b23Y6DGIkAG3063Tyk3pm3DbdKxHuieRp8RO+R+NwakGhVjln0Dui6EnTcjL5xXh8el2VJDdyug
	h5PhizlfpLg+qTLnuFxPxOQ6XnA4XrSz5GeDn0ZKpIyPLaJxiQvcFSJhNy7zUPpoEiOygTbVp1q
	8GtSh3aMdGzPR3CXWANdi/EYfmPqH1+Yth8KTdzw7nLv95WeKVVuEZXd1Nl5DwHBiE8GRXmdviW
	8G4SwAY/cwhJ98giEtClFdnfn+mNQafXbc+mDRL54mVGOIBiA04rnHIGU21/N+VoK00ksKSQICj
	4N0zdYQ2Tuzl4/MVVhVUyZ6ziOO/HZ2xrfV2K35lfO0ZLEGqNitRtojsITYsX8s6x40cXygHcxL
	jMPi785JChqFN4L88BG5pbFIPl1fop2ShSZBfbda2ISL43UsK/qzBh+S1jSx1Fo1/ame+llU7e9
	rCJNtdVxb13XnvtIiMWXDRhOKP3bWpq7SEGWxqgKUw6/TsrHgLKAtXaTvi5G59OjTY93CwDhACl
	8
X-Received: by 2002:a05:7301:705:b0:387:533f:71d7 with SMTP id 5a478bee46e88-389bc5b83d5mr4761947eec.29.1796874449948;
        Wed, 09 Dec 2026 19:47:29 -0800 (PST)
Received: from pragnesh-TP14s5AMD.. ([2405:201:1007:22d6:cfac:8aa8:fc79:91a3])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389becad15fsm14587748eec.2.2026.12.09.19.47.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 19:47:29 -0800 (PST)
From: pg.radadia@gmail.com
To: pablo@netfilter.org
Cc: netfilter-devel@vger.kernel.org,
	coreteam@netfilter.org,
	fw@strlen.de,
	phil@nwl.cc,
	stable@vger.kernel.org
Subject: Re: [PATCH nf] netfilter: xt_physdev: avoid module load deadlock under nft_compat
Date: Thu, 10 Dec 2026 09:17:16 +0530
Message-ID: <20261210034716.19919-1-pg.radadia@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <axmkwtYAsBVIdS5k@chamomile>
References: <20261209164303.36486-1-pg.radadia@gmail.com> <axmkwtYAsBVIdS5k@chamomile>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Pablo,

> Maybe move this to physdev_mt_init?

physdev_mt_init() is the module_init (it only calls
xt_register_matches()); struct xt_match has no per-match ->init callback.

Putting the request there means "load br_netfilter whenever xt_physdev is
loaded".  That is the coupling 8e2f311a6849 removed: xt_physdev gets
loaded just to resolve the match as well (e.g. the stray "iptables -D
FORWARD -m physdev"), and loading it would enable the call-iptables hooks
again, which can drop bridged traffic.

It also still deadlocks when the match is loaded from inside a batch:
nft_match_select_ops() -> xt_request_find_match() calls
request_module("ipt_physdev") from nf_tables_newrule() with commit_mutex
held, so physdev_mt_init() would wait for br_netfilter_init() ->
rtnl_lock() while the transaction still holds commit_mutex.  And
module_init() has no way to return the -EAGAIN that makes nfnetlink drop
commit_mutex and replay the batch.

->checkentry() is the only hook that runs both for an actual rule
insertion and inside the transaction that can be aborted and replayed,
so the request has to stay there.

Thanks,
Pragnesh
