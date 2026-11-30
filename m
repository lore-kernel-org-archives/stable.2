Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796052160;
	b=O6kH8dXTY1/lu+vv1VZAKZA3j8Brdj0HEJM53G9LVOrCjHg0CMvbxquTo2nECElc69GL
	 LAV/vzT6PoJMLQzZcLmSIRC/k97YB7eVsSIAyNL02Z1p+pVlTCv1cmb5oLJCff7qThzr1
	 NTlwe40+TOz8B5TAscPhnOLL1q6AnYhfq+G+wGZghaLItbH+HGMc8kQDQwVKwmkC1JyHP
	 wIbwE1+iHKqvgdDlywixX0pqYw/OuAVoi3zAcIWpVBl2+V7K4gxbco3J9N7a/xKCz11PD
	 gKVgs7Mg6Vx3fdhMmJ2qgGKhF5VwBK5LlqbWiUrNui08n/QKAoJboEFp1yqCobb+hmw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796052160;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=DHPdzE0/dY/0wDYRmxWL0Lx6Eo7F7jVbk/NOfI4qwTc=;
	b=d1E0O2Ef5MqZDe6XvJaTOSQC/kCHAUPXAGEZd9hCa/ngxbrfIeqZeFioKvnIxICIgkGa
	 XehGaNzkYVfHJl7A/7g57bB7rspaAMTizeJVJLl53sVU8upEMb1MtgSWNoLECiQTqeMFH
	 ODOfTltOAglorQaqe6KLKRdntj47aw4qkIR/UbvpyqTdL5rO+cYizKSQesTaBVO0yhdd0
	 tMp18M28Asb7pcKMgguyjhPJ9HoN/9o8HgCiH4YVr86+hHWV8m0x7uRHlhO0vnP3A1ha0
	 SelBnB+2uoVwpJW1hRZoMHjoyvEUeMVmzR7CvRb1sg93USOxagzWZmSOlode2CsfYVA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ABBvVQP+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.52
Received: from mail-yx1-f52.google.com (mail-yx1-f52.google.com [74.125.224.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 110F2606A31C
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 15:22:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 110F2606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ABBvVQP+
Received: by mail-yx1-f52.google.com with SMTP id 956f58d0204a3-67db6d4054eso11668298d50.1
        for <stable@vger.kernel.org>; Mon, 30 Nov 2026 07:22:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796052159; cv=none;
        d=google.com; s=arc-20260327;
        b=TqkB0/x3KH1JNX0jfOtIMWdgjZjbP1h9h8Igzl0o2wRcZsu+Un2rj/UEvvkbjlLVco
         BUY/4mcemdT0MeGfuDe6pXIbOIidYIG/CVZmkRuj0afziOH41ApXckLA9crxAsE8+c85
         1QGZXXUwnj1qlAeMoeeVuLVy1NfGRTm4pHXFGWt9gYw9fshENdD8X72k/ELR0q5x1gUc
         sNmG1jaeDZ4BNsbny2SMRIHpnMyvbYEVZErPwOU0Z16b6/3p65fLLcTTMxaZIKGoXILp
         iVEJDo6aLPbjZO/0o7iqmfFvCYNfnbQ/464p8SfJ48sP7gi1Yd5EqkUBSSwdYjjs+g7W
         Ni1g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=DHPdzE0/dY/0wDYRmxWL0Lx6Eo7F7jVbk/NOfI4qwTc=;
        fh=wpe590n5res8zaaZViigbkxX4lbaIajwnouiaIRGqIo=;
        b=Rtf8QEiHkVvbkjFUdOc2KgjaPrJNW7rpTzi+W+Vx7vaJGgwHYUx8dWg/g51QqVU75B
         tAEv2+EGVUtAlLVnGAmd3kHf/AF/PRytXvqbI98NgC1owSYSg825b6M6LL2X2O/WD2FR
         DFAw1fgy2duSixPDlYvOhMgqwOX365daBg2A1x8twdcdmOa6cyb8UV/K3XUWxoDL2FPz
         48hz+aU7ySOBvMB/fJRzS4wLbacOdhB46YA3tpk6AbnWzllO+lCl3keG91IPi/KrOQEp
         AKq2EiiS1yR6j9UfXRUwvKkQFUtv2vTyLyj9kVZ9UXPGViu2LOxS8yNLxG4Hbt+kI8C1
         Afhg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796052159; x=1796656959; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DHPdzE0/dY/0wDYRmxWL0Lx6Eo7F7jVbk/NOfI4qwTc=;
        b=ABBvVQP+sAHY6QLuRMmUbA9e4TD1HfkpmfrsKKQ4Buod4V/12WL6+h8BRJCGZbxCUO
         +pBn6kVRSCnb4fcQ9iU0obarJuEHVIqINaBZqRDvZqTVwIQIq2w4GclD5H8EFfNqzYOk
         QigBmofDTeY5LtimmyUP5D5Ml4USulzdRE194dXPKJdjUcGBnzDZDe56wzHCvxcQAhja
         7dfHkC1wCHXpv28Ngjtn3d5IXb5RPusmlwgTCa0Vfu1e88dmXwgEYLnSZ1U3WcUqtuOT
         QCNSSVMiQOQmPoGbO7yWtsd49QDn75NY7Jz36X16+9EkEXTmN6a7jjShFkKLFBuER4l7
         nhMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796052159; x=1796656959;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=DHPdzE0/dY/0wDYRmxWL0Lx6Eo7F7jVbk/NOfI4qwTc=;
        b=uRepQ6c+b3p1TBdJkUfyPkiaXAQcCeF/y/e+Hi3QPJ79moABF9gQ/hRPp7Trto0nbU
         NPH/uix/s8Kj43IUPrVy8cZJaXdu2m/0IMwrWYFO0uF+fdET0EW5yMyeDOYUhKxJm9aM
         nyeNTaPzHUqZSHb7apWBG4U+NMHYAuFdnB1KpyFmpCvPH5CiOICdbdsKrJx1TB0dbMro
         YIsLok3Oysb5YBZFAMTlH1Z+QtFomceyP2mvttk618izwELKGfOqg+VFO+max7msphQx
         b7Pc7t+1QHyJ5m2rFT15fcWcvC5qsdW9QMYTZYRwlcWJ8hmZqZAHfLKbNSRvjAZ78EO3
         jNFA==
X-Forwarded-Encrypted: i=1; AL+hErFPmkbXOSYq9o2xGicylYRnLDpR1vzALMigk988x+6KdPlqkBbeuHitZJn5Tp9+LekaECq8uqo=@vger.kernel.org
X-Gm-Message-State: APuU4Z+grj5C7UYv2hFOssmWtA49vcWfBXr0h5B57IGLb79Stj2ip/vE
	mWetpsMUMt0zzqbVCertu1KJmjZ/OyqINvJkKBOTwMjcWaLDFq5sLoptoW51nlqXWLbiudWaWj2
	LxJ/TG+2IL2Ce1SBwURsSM6DcuNkAYfgqjw==
X-Gm-Gg: AZFdTZfHH6M5ar40t3a4lAyz74Qkpfxh5B7p4pPOMVGuxz29YLj/FjW+gH45ph5lpfH
	xnjeXJF29OVvY+1v/nXn4FFh2Ob8WfOT6UmDoHBXqoGG01KG9OyRBp9DTvMLqZLebjmFoUtoHOU
	4v/mHz/UojTl+9p+mJqWTAj9scV2V9D1vZ0Zt38eLcVniGys0MhBkbwMgjxIaUqHkZz6AiIltny
	17dbO+Sq+Uq0GISaJFYLrtgMyMn3fSzws05aiA5mN6NCnLUTeFvF0u6Yrx8Po0rlIekUadi+F2B
	vWk0X9KDX03lxjkf+4MFn1G3XMWm3u8ztshxCtluTduvpQYyYBe6MMousTxWu2T0LO41A9AM8hw
	43Xwkp7uHXHWQPQbXi6ZLrpLX5G7XwFKNdXNNRhhuZUY4qdYxmcBIRZ/XSExmmfI0M506
X-Received: by 2002:a05:690e:4148:b0:67d:b472:88a8 with SMTP id
 956f58d0204a3-67df4451913mr15364748d50.82.1796052159115; Mon, 30 Nov 2026
 07:22:39 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261123183818.24508-1-ertanuj96@gmail.com> <2026112418-freebee-tasting-68ba@gregkh>
 <20261125104157.265662-1-bernard.f6bvp@gmail.com> <CAAnb6FSz3mbTOPmXg3AAq3qJ4NaDxEeG65Jt5K7-aVMiq2_70g@mail.gmail.com>
In-Reply-To: <CAAnb6FSz3mbTOPmXg3AAq3qJ4NaDxEeG65Jt5K7-aVMiq2_70g@mail.gmail.com>
From: Bernard Pidoux <bernard.f6bvp@gmail.com>
Date: Mon, 30 Nov 2026 16:22:28 +0100
X-Gm-Features: Aa3M54qvhwu3mUcujMSuCDan3f0W0VXRivB-U3CpIK73Dd7Y-VM3OdBJwWc_4L8
Message-ID: <CAFAa3YAEhKBBzQxnUOhEgoWPuM1V55Y=4bXfZ2i62ApXmu=tBA@mail.gmail.com>
Subject: Re: [PATCH] net: rose: fix OOB read in CCITT facility parsing
To: netdev@vger.kernel.org
Cc: linux-hams@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Tanuj,

Thank you for the answer.

One thing to know before you open the pull request: the mod-orphan
main branch has moved since your patch.
While reviewing your fix, I found two smaller bounds problems in the
same facility parsing code.
They are independent of yours, and they were merged today as pull request #96:

04f81e5 rose: test the length before the next byte in the facility loops
b4451d3 rose: count the length byte when checking the facilities length

The first one changes the loop condition in rose_parse_national() and
rose_parse_ccitt() to "len > 0 && *p != 0x00", so the byte after the
field is no longer read when nothing is left.
The second one makes rose_parse_facilities() reject facilities_len ==
packet_len, which was accepted with one byte missing.

They complement your fix and do not replace it.
The 0xC0 case of rose_parse_ccitt() still has no "len < 2 + l" check
on the current main, and your two lines still apply cleanly on top.
Please base your branch on the current main.

Once your pull request is merged, I will send it to the stable
maintainers for 6.12.y and 6.18.y together with these two commits.

73 de Bernard, F6BVP
