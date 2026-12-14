Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797261702;
	b=zwppJxtRBKn1K9A7pkbPmdxNVzBTf8gD/0VcYNRZmOR0zPPjZj0e2ag1ypoIX1dQEHdP
	 FsqFVEBeI/eVOj+8p+Y+8pMfZX+coZfOaUaVBthASXEkerfBdLVHIjWPojI6BxjitlP2W
	 V82ugUBBi0xo7hn3prbl5x+N/GJ02nbj0sSuAtcA7UcWwm2cmtyv2DnRuQqlJ1JOqPLRb
	 tGFJwZZf7DTIZ/EOueg5vqTJ3kaz7nlVWv8y+KZtg0iIsphmm5Q4bEfdf+blub+SeCrdL
	 JPuZVRfAif2LRsFbhn6buFB9yYFYSL30dsH/XLHJ2QSoaTV5T2QbalwdcC6pkv8+CcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797261702;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=gZ8NvihOInrMoJQh9/VvMh/FPSIw5K2HO0b1tQLZtyI=;
	b=TgpAoFaneynWco9QCscEBIr/LfHMeOvMpwqVQbve7CVFPKDNYiEt60KNAZghhGcx/1WO
	 H+EuyCkmsW5ec6i3DC8rkwDrDqJsA5TZZMAg+T47x/W8t1TSDc7KmHGYXBdr2Tc+CdQpG
	 gz/DlvH0xb9Dzq/jvaQuENX6pXqBrJZFKqslZ5bxxRaicvHOb44NuIIKesAqKsHZWuaZl
	 vU6wLbX3KEPp5HLbDT/QNZgW/yVHyUjJIH4y5HyMfH1Cq8CIrQhhhsOgTNQNgPVHXT6NJ
	 XBOb71LBtPwWS1xVbG3YoH9vCFdVGgX5qtJUIWugf94acWpgNjXKZuGcmFJ3NMGWpmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ZbCz7Cwd;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Fc61H0bJ;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B4A5606A32F
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 15:21:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B4A5606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ZbCz7Cwd;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Fc61H0bJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797261701;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=gZ8NvihOInrMoJQh9/VvMh/FPSIw5K2HO0b1tQLZtyI=;
	b=ZbCz7Cwd00QS7U/Xd1jOlbW0CR3OZsdASS322uBDx2YW5Ba8fZ1jBj3FmFNuxbA5an1PKr
	xCcQX1BwHOWSyrdmUBVnEJ0WmnfQueR8FohR5jmv+WVqkvhClwaWnQMHJPNma2nKjphKy5
	WuWHFlSeYPRh+KPHhtXq5WfjUlYLZBg=
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com
 [209.85.160.199]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-60-fnLZreN4MWimHHbJemApTw-1; Mon, 14 Dec 2026 15:21:38 +0000
X-MC-Unique: fnLZreN4MWimHHbJemApTw-1
X-Mimecast-MFC-AGG-ID: fnLZreN4MWimHHbJemApTw_1797261698
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-5364f562140so2319511cf.0
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 07:21:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797261698; x=1797866498; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gZ8NvihOInrMoJQh9/VvMh/FPSIw5K2HO0b1tQLZtyI=;
        b=Fc61H0bJAxsZ/0KsF8MegAvZKp2Wfm7zTXIRgYJflxQly6TXw1s1vm6mDYE2KNX/o7
         h26kH7fjP2K081PpffHbwou6qWAzYCiCM1eRtf9fzQPapusNDXES2FeSfVY6qCnAC79r
         iEmYlHdNjlnjM3pr738PW71tBY7jIxrqYJ4uebs99TXyPCyjsiXAp1QzWIexDjVo/A1Y
         d58t7fCYiPVdYcCZpcorOOMrYYfughZUkqwX5sHG6bwEhLF4/2XETHVtAUjjz0+0kSZb
         JVVrQ1aGWhuaZolD0KPi/1Fd5HTiO1qCON0ftNNUcn/a33jTF5BlR6pjVT88ae0nQMEA
         K1QQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797261698; x=1797866498;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gZ8NvihOInrMoJQh9/VvMh/FPSIw5K2HO0b1tQLZtyI=;
        b=b9a2HvBktkX3/VaxO5jEWZ3kXdQ3jWuhlBi5wcpUTKjh6e5epdPZpdB4AOX9pWt34j
         x9JkL+i9ZHaOktKPqpSP0NjtRsoIzVaFRN2JdNe79Y3W7xlkW/BF5qB1wMLh09Tip07d
         6Rp9ZMpTHxL3GhXhDxQ4OqEUseQtCB4u1/W8L4z+ELrcQLkcYX7U9LyhsLeksK9KQrQN
         3pkYXL9iJnO6P7H4zTPsUfuXeRWovce3qNLEIeDgXUSaS+zgGymK/okRWuKaKv/fF1p1
         /jq2JaIdtG2EdGljsNISgX7e/ptkcv3qqKz+zjjZttDP87mdiP39tB6w3FKplPNYintd
         JVfg==
X-Forwarded-Encrypted: i=1; AL+hErFbJ4lkmJ+1WXv4XddYHPeyifYZIETk1gtsjp3rtwOj8OBflMUOE6FTBqeQxIJhn30VTVE8VOA=@vger.kernel.org
X-Gm-Message-State: APuU4Z/a5gLYdnZogcvp6Z8bGJ9t2cLW8pbSGDZ+LGECqfCYHHwPbf26
	NWoV9GxrI80uXDXnaiyewZm2ztHSZlTWtxoeKQPCEnPXEZaIud/TOid8gZL9kx4ZuTFxJieyrcn
	t5OWOuo1FrVuWLP+cKocWgOkRc2CROB1I0vNEf3u3cjXdJxXeeXB1uOHyBA==
X-Gm-Gg: AZFdTZcIYLkGKOZsXmsnQcN1m8cRo3NdBJRLV/B0TJICjDf54fbhBDQBoZHZbR9Dsi6
	jZoCQDSx9EfeKuSd9CJt2vloRqdyFmeZ3WHOfVjXTq/ydKQV77NziTqqTdk35TcOb3iIoacp+28
	MrPS4fRNyiInHLNCCovha/gE2uLNkeXr1KXKJsp1Y4Ir1o6EN/1qkbSZHgQowsy982bB/16aQOg
	4aK0OqW+E3zJRNIZQvV5LufmWs+NsUJJdOi5ujVO+FYSKltxv601WBkL8DqTJuxiaB/8D+n5f9h
	ZcoCPiDswvlB1EJh6aUalHIr6307fUbvPHng6z6+TCVDEh+DJ2VhKapoewEnt+QdsY7Wwpq7B1L
	88eH15YSZP287O3aZRex/RqIgHMqILzlhlFbODChvpooRvClbfq3zaHYWBbzi+Rmx9kjLWoSqod
	CI5EXfkF7k4YXF0YhQTkjlafsDju4Slwdh0tAd00yrlrIEPElJNqnSf9Fwamzp84n2Pnh4T5O5U
	pTrt2YoN8TwEfPVepLnvsAHt5UXYFGMhMcGc1P2po0o/sPxYoNG
X-Received: by 2002:a05:622a:e351:10b0:560:2027:3b11 with SMTP id d75a77b69052e-5602c13e1f2mr4425871cf.37.1797261697689;
        Mon, 14 Dec 2026 07:21:37 -0800 (PST)
X-Received: by 2002:a05:622a:e351:10b0:560:2027:3b11 with SMTP id d75a77b69052e-5602c13e1f2mr4425511cf.37.1797261697122;
        Mon, 14 Dec 2026 07:21:37 -0800 (PST)
Received: from cluster.. (4f.55.790d.ip4.static.sl-reverse.com. [13.121.85.79])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55f2fd73afesm42862151cf.22.2026.12.14.07.21.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:21:36 -0800 (PST)
From: Alex Markuze <amarkuze@redhat.com>
To: Shirong Zhao <shxzhaosr@163.com>
Cc: Ilya Dryomov <idryomov@gmail.com>,
	Xiubo Li <xiubo.li@clyso.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] ceph: validate split array counts in snap messages
Date: Mon, 14 Dec 2026 15:21:34 +0000
Message-Id: <20261214152134.3513049-1-amarkuze@redhat.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261210040643.20-1-shxzhaosr@163.com>
References: <20261210040643.20-1-shxzhaosr@163.com>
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

Hi Shirong,

For non-SPLIT messages, if skipping the arrays takes p past the end of
the message, ceph_update_snap_trace() currently fences I/O and tries to
blocklist the client. The new check jumps straight to ceph_handle_snap()'s
bad label with close_sessions still false. That drops the notification
but lets writes continue with a potentially stale snapshot context.

Please keep the bounds check before advancing p, but share the trace
error handling with the non-SPLIT array failure path. Fence I/O, try to
blocklist the client and set close_sessions so the existing cleanup
closes the sessions after dropping the stopping blocker.

Thanks,
Alex
