Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797564816;
	b=vhwWIWvKzUL8iwXjhE9XV6ThtO8VeKFAZ9m1HEhEoJ8HmvFVrDCWY7I/o2m9Kn53kdr3
	 hIoCY62n0jXGV4vnTZOWjWJSOscBkMkc+KZNfVirzmhNUIZNIUrMwisedcwmwiRz7t1F4
	 Nx2u+ydX0/qrLPgz5mrW2yDaaPkJrSMeFQaf6EHBGLtD+ie6kvkF3j2uAWGvLTq0LQYXU
	 WBEERZgzdBvpZKMf9t7gnqAAjtg14WKuT81gCswmCC8tB4fmKwth33F9/w1VTbvohZNf/
	 KzH7k9LpAwSa1a2PJvMUJdaDX8IQVfEYTZerXftZY3TMnOCx30E1KyuHC53jHWruELg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797564816;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Date:Message-ID:In-Reply-To:References:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=lRJMxrw7Z26xOF3o5+01n6jLm2UV2VI+GQaY7H8/Hvk=;
	b=Nahtv5L1CRWQAUQLPVunQifL3Syu+zFcVgUTMp/KEnKxBC13RUmmMYZDxW3rUXUuKqUl
	 wyIr99eufMjMEFec/uWGswnYoJERtGWp08wylJGVgoPD6PURSPSO7rsaS9GiydPGAwaOj
	 hZvsYuj+kBgD2XIWLtg2nsfSXmSFbENq0Kvt2qqQtTO0KtSALy+9vOMbJ9Rr3sErjEMzA
	 /6BbBzdK46f8trzTjF0TjfFa51nBVAmILNjPAF82bFxmKhFLePAByIp1a4ZXhxgKX5MpX
	 sMnF/lg/bA7znOxWSmFRYtZOBaoMGSIpErSIAcehCKLOKfnsPpOYx3s/9HsOFZpEyTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M7Z2J0mj;
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80A36606A32C
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 03:33:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80A36606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M7Z2J0mj
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b59eb092f9so136115a91.1
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 19:33:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797564816; x=1798169616; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:subject
         :references:in-reply-to:message-id:date:cc:to:from:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=lRJMxrw7Z26xOF3o5+01n6jLm2UV2VI+GQaY7H8/Hvk=;
        b=M7Z2J0mjO/iYYYklj3AnI7gu7m8K9KH8IgUESKXAdIQ7cDosCk/jSEMu89ih2kjj2z
         pHCXlkqdQQExpZHoxCjtOGIpbM9ky34fXQXwuz09DaS9cQFeaE+S1i0EAnaRnFI9YWMK
         dU/wS8PWSpc8+rMCdGYZUFJcVtYyEvCaja0sd3VWNuukHz4jzQX2YYQdrChlbif35fEI
         qQoQDc7LKtN9AduYYvRMZq3JYzbqUUgM+RbH621YPxxUd0P/Vq0fNr4GlrNrbRnbyVhb
         lTYAk4eplDRR50X/m0PGspL9nkuQl7sKdKl2n0bsPiBBSg3eqGMQeCvES3MPlHjXAifd
         hnyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797564816; x=1798169616;
        h=content-transfer-encoding:content-type:mime-version:subject
         :references:in-reply-to:message-id:date:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lRJMxrw7Z26xOF3o5+01n6jLm2UV2VI+GQaY7H8/Hvk=;
        b=HIZWQJoME1NajLdn4d0nyhE/NBeO0Fm10NYY5rqEDLlENEmZPSPXxPV4pT9zJCPAQf
         5HWTvZqN+GcbbKRsKkpWyWaGGei3rrD0AZdskGt3tSG8SOTii1Z93BaYSmNMEmXud/WZ
         sFewa9RpHqHB8b34464o8iF8M9gmbLyIzp+vgqVoKzz6lVViaOVSsv1K70mWg6MCQGPq
         HGvwf+TRlhRFIzkO1/vjjp5X/+vwX+3R8HAmZkTgFG8LVBxKm0w9T8ErP+in8N6th35w
         RhWTsGX+zltgLDo+Vziubh2KiM+KEBKAkY9YloMlbSkKfN8TQA7MYD2z0U3p2pvIx66H
         l2tg==
X-Forwarded-Encrypted: i=1; AL+hErGwpe2S7s0AecHBZEqH0ATo+b29Qm/bW+uc5Fs08foPkNBg/qEyhEC5E1wHK7TKE6HSMQmdGwY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFXY9UE2q/mU5tBkWHFGQCQyUbX1gIXKaFPAIWkJn53P6S0EwA7
	e3hkzFbQkoU/2sEpj9tTVOakQTQSmMm7Pa7y0MyAsPqVmSOefjy/kmkS
X-Gm-Gg: AZFdTZdjWZkz1D8vx1j89QT2SIGE+VXuW/LSdsiYDBEiL32qkx3O6j2L4W7R8AeLVcS
	uIMZh1G6sEH0RA21KFtCDunEXMwfqhJpQP0y3ntQMLpW5emKYt66BQCgEEZP5RNiFsG2fvBv61e
	5Y1yJlnIUnB8tD7zZpr9qCfkDv+2plb4rps55eTkLL6rOwBCS5zemXID1jz+3ov20d5R8iCu9y0
	NTscT9Qt5Xqqf+iQlxRu6xyV9AdrZ2iGyeW1tp056tYnqdnb3qGtJqrNVyD7sPnmCFBzWi4Als4
	0DTNF1y2GyPkcLVkphwUofT7utOIcmBlxYCec9r6g30NlHBVYD60QyjTe0OXkcDPK6bzQY0vx7P
	OzQ2eK0UlrE39A3lfSTM3wpbL78cKTNJPvh/mPJQDvPWCHM/cGwGUvakL0cmY01hPOaXQxCAxYt
	FyYTY3Zkq6rYZu9x+LRtLto5JYRjS8XGJzJ8QRgPavhWUjz6h4SW1/7ZskBTX2zD1N5ZwqcTmub
	8QbpGh8kWgSRSHmEZ2glvXF/cVdgWoy8JaJmoKXmXMf0JLoyYAn0yPceq9kHj0IIub8jBHOjswi
	qpBFmQkmuoev7EE1oAbmI/9TLAVNc1xCzZX67SUmVf0zmXgN54d4lLE6EgDbqSkUDQha6tmJSPR
	vEUJODwXUmbMGgS4af4kCK0bF
X-Received: by 2002:a17:90b:3b49:b0:3a8:337d:228a with SMTP id 98e67ed59e1d1-3b96fac3cd3mr2218621a91.6.1797564815798;
        Thu, 17 Dec 2026 19:33:35 -0800 (PST)
Received: from reply.eml ([139.226.0.251])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934dbba1asm19589732a91.15.2026.12.17.19.33.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 19:33:35 -0800 (PST)
From: Yuqi Xu <xuyuqiabc@gmail.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>,
    netdev@vger.kernel.org
Cc: linux-bluetooth@vger.kernel.org,
    linux-wpan@vger.kernel.org,
    Alexander Aring <alex.aring@gmail.com>,
    "David S. Miller" <davem@davemloft.net>,
    Eric Dumazet <edumazet@kernel.org>,
    Jakub Kicinski <kuba@kernel.org>,
    Paolo Abeni <pabeni@redhat.com>,
    Willem de Bruijn <willemb@google.com>,
    Simon Horman <horms@kernel.org>,
    Marcel Holtmann <marcel@holtmann.org>,
    Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
    stable@vger.kernel.org,
    Vega <vega@nebusec.ai>,
    Ren Wei <weir@nebusec.ai>,
    xuyq21@lenovo.com
Date: Fri, 18 Dec 2026 11:33:13 +0800
Message-ID: <20261218113313.266992-rreply-miquel-xuyuqiabc@gmail.com>
In-Reply-To: <87h5gbdg78.fsf@bootlin.com>
References: <cover.1797519720.git.xuyuqiabc@gmail.com> <702a3867a84661386b85220a24eb45a0f0290076.1797519720.git.xuyuqiabc@gmail.com> <87sdzvdi3t.fsf@bootlin.com> <87h5gbdg78.fsf@bootlin.com>
Subject: Re: [PATCH net 1/1] 6lowpan: validate the headers used by IPHC
 compression
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Miquel,

Thanks for the review.

> That is too long. Write it yourself.

You're right, it is too long.  I will rewrite it concisely for v2.

> That cannot be a real list. Trim it down please.

You're right.  I will keep only the two commits that introduced the
unchecked accesses:

Fixes: 44331fe2aa0d ("IEEE802.15.4: 6LoWPAN basic support")
Fixes: 3bd5b958c2a2 ("6LoWPAN: UDP header compression")

I will also drop the Bluetooth IPv6 header validation hunk, because
bluetooth-next already has c779b53b14e4c ("Bluetooth: 6lowpan: Validate
IPv6 header length in setup_header()") with the same check.  v2 will keep
only the lowpan_header_compress() error propagation there.

> We need individuals identities because there are rights attached to the
> contributions.

The report came from an AI-assisted static analysis at Nebusec, not from
an individual, so I will drop Reported-by: Vega in v2 rather than put a
non-existent person there.  Nebusec is at https://nebusec.ai/ and the
finding is tracked at https://bugtracker.nebusec.ai/f/10805.  The AI
assistance is recorded by the Assisted-by tag, and my Signed-off-by
covers my contribution after verifying and testing the patch.

> This cannot happen, can it? ...

You're right, the negative case cannot occur on these TX paths.  v2 will
drop those negative checks.

> How has this worked since the beginning? ...

On the regular IPv6 TX path the offset is always 0, so the accounting
change is a no-op there.  It only differs for AF_PACKET SOCK_RAW:
packet_snd() resets the network header, then moves data back by
hard_header_len (40 bytes for a lowpan device) with skb_reserve();
because the frame is at least hard_header_len + sizeof(struct ipv6hdr),
the network header is not reset again.  Thus lowpan_xmit() reaches
lowpan_header_compress() with data 40 bytes before the network header.
The QEMU test as root (CAP_NET_ADMIN/CAP_NET_RAW) logs:

  DBGENTRY len=80 data_len=0 headlen=80 th=136 nh=96
  UDP header: can't compress
  header len 41 skb 73

So it is not reachable through the regular IPv6 TX path, but it is
reachable through AF_PACKET SOCK_RAW.

Thanks,
Yuqi
