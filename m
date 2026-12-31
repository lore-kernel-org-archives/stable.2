Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798706191;
	b=K6kHevfAJ1nEQXya4a8e3+QWP7StDPuBTEEXiyJRH8juIA18+KAt1Kw69lJyoRNpxUTK
	 Vk7OAxtP5A3FZU2BQX0wLdKMRuOewczXTqT2f2q82XbVaXapgiDfy2iHrCdzWmFwd4WTq
	 sT8T7p3W5ZTqCZrMco1PBWQrLcGWyGD/6aMXINVaXdupU+f2giCHlXVKenq+fzeP7nlGN
	 5mcBx+jQfljaEakD6+Yx7FTE2CNoQ1KIu4T+sUdZhc2I+8X8HeY8UIRm1ghP/4Ss3TxOC
	 neDI5ynhgsKvgyDfw81SBKnaZ7X6FRg9zy7JQ7lOcdKV+Lb+Bkc+chAXTnCWbBUnTgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798706191;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=O85inqVJLJR/z8ffmnK8hLh7ca+SXs6iqtpVLCrzf5o=;
	b=NmF4fqr13A/cX8GW+HDEiPWMxyFPH5fE4P3c5pZRyMGCWMrTDckOu6hhIBCPY4H2cNbD
	 sAV9aPfaNvgxORoU5ooQ2lLPjV1wFA1sw6G7iU4TOMdGzxbP26cVTGXAULg0yep4mI0tt
	 TIJzsrhAs9ABopdtrswmeTGLLG50yIL1c7jNba2fJKv2BdVgWp3mV0h6wdwzuxz+zy2Q9
	 sqeNKGQaPkTg+Xqy5voMbo+bcf9syApy2M9jZMzpN0oNFAcD24I9/7AkW/nIvbHevWzKR
	 ePFUPQk6AvHIrNGLC02wiH2D8nUku/fd4qUa7+0utEQLhDxRssZ1L9U4VB23Oylg54A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=A7gHzE+a;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=HHAow2r5;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBB42606A31F
	for <stable@vger.kernel.org>; Thu, 31 Dec 2026 08:36:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBB42606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=A7gHzE+a;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=HHAow2r5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798706189;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=O85inqVJLJR/z8ffmnK8hLh7ca+SXs6iqtpVLCrzf5o=;
	b=A7gHzE+aohE9F4A0UiC8lEzUEzpcZc01aWhzono27WV3YKp50NLRpkx9agWLCABTQq5Jq4
	CUTxnMv97suuLq6QNS+2HMnnL52y2xdDi0hs7Q8WlIhMQhwwqZYsvzsjoWBKz3Nzve1Dtp
	DvHJYrDGnSj+tQiARbgXhfwZ8OWJnBQ=
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-622-oE2ATCwBNSKj6B3fUT1zBg-1; Thu, 31 Dec 2026 08:36:27 +0000
X-MC-Unique: oE2ATCwBNSKj6B3fUT1zBg-1
X-Mimecast-MFC-AGG-ID: oE2ATCwBNSKj6B3fUT1zBg_1798706186
Received: by mail-wr1-f72.google.com with SMTP id ffacd0b85a97d-4f16e8e4441so1976985f8f.0
        for <stable@vger.kernel.org>; Thu, 31 Dec 2026 00:36:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1798706186; x=1799310986; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=O85inqVJLJR/z8ffmnK8hLh7ca+SXs6iqtpVLCrzf5o=;
        b=HHAow2r5VtfhIHtvQ+LX5RQbfEKLr2JgSXz/rsEGDngAitlU+NVhg6DUNUKmi1pxyx
         tI0gMdbdVcCTtnbTch0gGjRYRJ0TDQRvzduI0P5DShyoMGF8MlplGijJE17qG2xqT5py
         5oq9YjvQvVWBrKogAmnvEqpOjWAyXgyKn2bwaHyNKzGW38U6H+9BvME+NlmsrISaOAjk
         g+VwJtjarFW/w8nLpZ/aKd3UN0hMd/sjBm6YX/iIBhQnpIV6OSEwrNZWG3ueI+wEystn
         +sQUfNRGzllTmJk1Xcq8sPTGemRagE+2o7K1/0arOy/wxPOWEVAjDcQHbZfj3oI7sgIA
         bVhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798706186; x=1799310986;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=O85inqVJLJR/z8ffmnK8hLh7ca+SXs6iqtpVLCrzf5o=;
        b=JB2Iale+ai6CNR+EM4Gifq7l8F9zWhSYJd4A8qqtht9+rT4RSiBV6iKWDtGniMYhQs
         lgxgCAfG6ylbBIAipb2oFm55wtJHIS7Rs6c1U14Oe3aozJnJtcTBa9f3J3KlZFCLJg0K
         56FtLO3t06JpgQHGQnTIhqXtBk7UnJyT8hsTLR2WYhXZ8dXDPsh8stZPxv9Y5ioroYZy
         uqF7MUhkFexWZdUa1ubRMGA74HBSi6NlsY31QoUOhfuhUlSIk1/ARYND/QTDeXpt/RF0
         HHD5XsdML3mS/8RpqNh29gRonrnP5nF3Q30/Qots/9Gy6sKbkQ2j68cy+C+GOI+AspUv
         DCFQ==
X-Forwarded-Encrypted: i=1; AL+hErHJhZwsbz89JNSjV9kQjibJRUy8RzVYqzLjsogLmQSWshZKGAt6Gm8eWlj2be5YrOksluV9fpQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHkFHBBRUkuPk2eyyRr6uVpuS0j9GVa6kOp1cj3CYezDrF/wYET
	8c1PzFgIk7HcMKIPCfXFZl8JLo+RkI9hR8dsQwzkfcV9qBwCj786D9qwRIVD7ki56NEiFkiV1ii
	gCb+lGzgDkpqF2ZBt1QQ2xM9dv7OCrmewiSmL6r3dnq9f5WpdqzJiRl4s0Q==
X-Gm-Gg: AZFdTZfRfTKLrDW0dyWnTRVR4vfMabEvGCvD7txvmlS7Zi/Ssh1vhsNSIbhsdjbUjWz
	A8mrzR1O2FjkgsQGhr1YwbL9DQ/S+nWI7ljgIwDabC4DPypjvs0q1tQjG2I1u2RhxfcEAuFq2hF
	D/9kbmXvJowHsuMcIWjELPwLDWxJRVgACeRFqHTt18L+0AYWA93rQcBQZEuSmyzEt7UJ/66mWjH
	usvw4Pleaw4LrSUmn+LY8j4XwIAiVjexZpwMHbfOwTCoJXhMSout8yAa1QfLZkxKXi9cLa1FyrJ
	kSTLf9c5KgT/hP3L7dT4cHK1/LSviwpkCJqEWpbLNGUmFZY1WMxKangrHzHZcrBLX/Gw7PHAOF2
	k525k++LeaDsi0+LboiEp/HsAkssfCGkSxPYCHIs+eUkKOCeKW4t+
X-Received: by 2002:a05:6000:2210:b0:4e2:b959:d45 with SMTP id ffacd0b85a97d-4effe7bd249mr44139174f8f.29.1798706186290;
        Thu, 31 Dec 2026 00:36:26 -0800 (PST)
X-Received: by 2002:a05:6000:2210:b0:4e2:b959:d45 with SMTP id ffacd0b85a97d-4effe7bd249mr44139131f8f.29.1798706185736;
        Thu, 31 Dec 2026 00:36:25 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:1401:eb00:f6ac:f9d1:6f57:bfe])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efa439c8b8sm76173802f8f.19.2026.12.31.00.36.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 00:36:25 -0800 (PST)
Date: Thu, 31 Dec 2026 03:36:22 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Sasha Levin <sashal@kernel.org>
Cc: Ahmed Abdelfattah <me@ahmedabdelfattah.dev>, stable@vger.kernel.org,
	jasowangio@gmail.com, eperezma@redhat.com, jon@nutanix.com
Subject: Re: Please apply 3b34d6324d1f to 6.18.y, 6.12.y, 6.6.y and 6.1.y
Message-ID: <20261231033451-mutt-send-email-mst@kernel.org>
References: <010001a2b177b6a2-491c2f7f-e70a-478b-816b-891c826702ec-000000@email.amazonses.com>
 <2026-12-26-1-daily-reply-0006@kernel.org>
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
In-Reply-To: <2026-12-26-1-daily-reply-0006@kernel.org>

On Sat, Dec 26, 2026 at 07:48:31PM -0500, Sasha Levin wrote:
> On Sat, Dec 26, 2026 at 08:29:02AM +0000, Ahmed Abdelfattah wrote:
> > please apply this mainline commit to 6.18.y, 6.12.y, 6.6.y and 6.1.y:
> >
> >   3b34d6324d1f ("vhost: use "checked" versions of get_user() and
> >   put_user()")
> >
> > It was sent as a speed-up, but it also adds a missing range check. The
> > tag would have been:
> >
> >   Fixes: 030881372460 ("vhost_net: basic polling support")
> 
> Upstream the commit is described as a speed-up and has no Fixes: or Cc:
> stable tag, so I'd like a vhost maintainer to confirm it before it goes
> to stable.
> 
> The reason given here is the range check that has been missing since
> 030881372460 ("vhost_net: basic polling support"):
> vhost_vring_set_addr() verifies the ring addresses only when the queue
> has a backend, and vhost_net_busy_poll() uses the paired queue's
> used->flags and avail->idx without checking that it has one.
> 
> Michael, Jason, Eugenio: do you want it in 6.18.y, 6.12.y, 6.6.y and
> 6.1.y for that reason?

Yes makes sense.

Acked-by: Michael S. Tsirkin <mst@redhat.com>

> -- 
> Thanks,
> Sasha
