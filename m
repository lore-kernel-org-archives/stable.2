Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798714637;
	b=cnL6WLCtac7Ckb1BnJPz/lds+9FOHmoJTW7l1lovgsEtcsj1ZGSsupZTZ49S7elJ8UID
	 YWWk1lJ2eK6ARzx2QgnaeQY66JgQZ4OP6davH/QSqINhUgc9G+KFgX0BNiBe1a/YK05UK
	 W6ovFCuA1UNUFKzX220HeMoCaavNXwSb154tfIj368uG/G4TVSLdHHHfh1r6jQXlI5n4+
	 cqqG5weeEbXnfGyQK/70YdC/QPB1tJv4HJ6TXxQL19ilAxe2Kale9g/GiT/dhyKUY8nfy
	 OKuNyt89rxFd0g2/eDBo1FF5PPuYX/InEEofV/AmXnfaYYY8IEv7AEf7UO+0fvoXkIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798714637;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1uaqOHq8Ys+JEuja/lUqcSARdLi0V33mX0iu8x3qP2E=;
	b=49S9xySngLBDPo7w9fnXLvM0cG43KZ27b2TvImPM5Gocy5osTmRQ0+CSzSMXyqBlRCHE
	 ErUmUsAI0LOZYsrkZKHuT72TPGUlu1E0JKeg4lHgYz2vltwu74QzYmYQzPjkO9weE3AcS
	 mfEvAQMIFG64J8sp0A8pzxuRxYVBsM+LXJUBh9zsjq6E2tTIemUmc20eqnGngSpKdxmCZ
	 S1fCnk3UQH7nSTKqCCd/EJh2tijKgAMlRP0ska+gLJYsP9Lv74VzREG/I4aiHMOLhmhUq
	 4EuZk/XmTIWd4IYsxqGVmd2wQ3veOgqcjN9TkBX/sOTdeUAi7/yPQIKkOodvk/MNvig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Trn03l7U;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E693606A31F
	for <stable@vger.kernel.org>; Thu, 31 Dec 2026 10:57:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E693606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Trn03l7U
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38d03109f4cso212834eec.0
        for <stable@vger.kernel.org>; Thu, 31 Dec 2026 02:57:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798714636; x=1799319436; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1uaqOHq8Ys+JEuja/lUqcSARdLi0V33mX0iu8x3qP2E=;
        b=Trn03l7UhtjPQ3v2W+ifYll/tvFYzhETZpKh8qT7BLSaki9Dgr02l8jD1th9h4x6mQ
         2TqXtPunlCddVVE4xtkJzL/EAj1dUzsqBdbQIhGt88ZE5Uee0lcdGlMWwLVQjfeK5ekb
         W37j+bNuA+P5IPJFBLE5YKc1YXRdZm0A49HElj/uwRMkyXtnxQ8k42EDm+xy6Bghwzb9
         jQI5nMdw884/AurHrdowr78KJVOVsaBQwakwfzugUoKuhCcofL7gnQXMLdfuocDqLtIx
         UacnNy5B+qamtYKftYFCyTCQHCa9AZVXzxlNokWP+978/78MBMwyz/AleXRNkR9q3PFv
         LJZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798714636; x=1799319436;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1uaqOHq8Ys+JEuja/lUqcSARdLi0V33mX0iu8x3qP2E=;
        b=CFtz76EKl2dP1PByJWABtT07300ZU3n8vyHZarS/egsWLQaB6NPSDDTNAnGIcr4nTQ
         n1SalJiGdAfZ95VLgtn46VwMveD54T+1RuhtKGclfimp0eJiaLBfzbkR/+we5dnlCeiR
         pdB57/CNcMZ9GJTAr+B4KnkJA3swe9Bt0bAabmzggE6f6pdMyfVDH2js/lrl6fbXnVPF
         B9Qlpal6Imy1rOPb9NPrkKnwz6Pq0u8cBW525MAk8ERe9d9b6oyZboCtHKBMgDPWkfa1
         IELu9LUVlrSia91Wxv8dMol9Kih0ww/3bs5iAT8hOSzAPzEAr5yruvIfRONxDvaozq1i
         U1Zg==
X-Forwarded-Encrypted: i=1; AL+hErG/mkRbBbswer04th9bq7y61OM1kp0sFGNWVERgPt+d2BTY6yZ8vei/Dx8IcpnfJZGn8+BbFhQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGNg2gAe4+b9ZJWyLZM3VFedGMMDhe7KmxGZIKOw1ICDLkmvbKL
	+Wd43Se1X8B+VphviEnyM3YUrLbge1zELxbFkkm7tlGytL9470x0twyq
X-Gm-Gg: AZFdTZf79mBTqUxngVwu5LeS0Ew6tKn3bwMdMlGuA+vJ4ADl5po8CaS0C9SZGQbd2ZF
	Ehulg+cmTIljAh1tbtV9jobAN+TmNor8FDsHZIS9XIC0vIO/YYvpA86jf4xJ1nOQiz+t7xPD2xi
	oxK3gvLV9fjOA4yWUU/T0sTHJ7hB7Q9Pd/gB+7WxEOCZ7x93P2U8t6T2T6loY1O15hjKZvuI/NL
	ExzWIpn92RoJX4CGVtz5zxWzremZREGjrZ86dE+gkylgOadOPGVQc4OPKTFg/r6g5Ky39WfvNme
	Toi7rbXiTbs7SgqoRvoTaBFIr7OMe/0EoqgBjFgE2c0sbLOjo/PBnhjbm8AtXtrQEHvjVhMZs9Z
	yz83ONZSf8HZadZxpMo74csOhOehwHGKfjN/EEv9oQ1SLwC340Uc071HgmO7BgvpPOmIMGffH4W
	KsYx2M5mEh4cziY+vBA8awr0utDKI2CbegaG+gElTHENVAUQMgI/BrTyhZ+/S+DuxasVHyb7Dub
	kw5LSriWbzxZrW9XqHb8vTa8HNlhVqj6iDhBZdlHzovNodOB+QPUtwgKPKCsDagEAlmYDNqlLIk
	BzsLrSguT0/Te99V/tk7L2QTmX5rDs8MTnn37Ydy772YZdayj28HdU7VL9hzQBVB
X-Received: by 2002:a05:7300:e686:b0:382:61d0:f375 with SMTP id 5a478bee46e88-38b18205cbfmr46812916eec.7.1798714636306;
        Thu, 31 Dec 2026 02:57:16 -0800 (PST)
Received: from vineet-kernel.. ([115.242.144.166])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d032063cdsm77259929eec.29.2026.12.31.02.57.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 02:57:15 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: Ido Schimmel <idosch@nvidia.com>
Cc: netdev@vger.kernel.org,
	davem@davemloft.net,
	kuba@kernel.org,
	pabeni@redhat.com,
	edumazet@kernel.org,
	willemb@google.com,
	razor@blackwall.org,
	horms@kernel.org,
	jiri@resnulli.us,
	bridge@lists.linux.dev,
	karol@lacina.io,
	stable@vger.kernel.org,
	Vineet Thakran <vineet789thakran@gmail.com>
Subject: Re: [PATCH net] bridge: Pass STP and LLDP frames through the LOCAL_IN hook
Date: Thu, 31 Dec 2026 10:47:21 +0000
Message-ID: <20261231104721.337016-1-vineet789thakran@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261229112549.769437-1-idosch@nvidia.com>
References: <20261229112549.769437-1-idosch@nvidia.com>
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

On Tue, Dec 29, 2026 at 01:25:49PM +0200, Ido Schimmel wrote:
> Frames sent to the LLDP address or to the Bridge Group Address (when STP
> is enabled) are passed up the stack on the bridge port without
> traversing the bridge's LOCAL_IN netfilter hook. Only the destination
> MAC address is checked, so any frame (e.g., IPv4, ARP) can bypass the
> rules configured in the input chain by using one of these addresses.

Reproduced and fixed. Tested on arm64 QEMU with KASAN, on net at
32e1a4804, before and after this patch, with a veth bridge port and an
nft bridge input chain.

UDP to the port's address, sent to each MAC, with a rule dropping that
MAC:

                              before                after
  stp off, 01:80:c2:00:00:0e  delivered, 0 hits     dropped, 1 hit
  stp on,  01:80:c2:00:00:00  delivered, 0 hits     dropped, 1 hit
  stp on,  01:80:c2:00:00:0e  delivered, 0 hits     dropped, 1 hit
  01:80:c2:00:00:03 (control) dropped, 1 hit        dropped, 1 hit

A packet socket bound to ETH_P_LLDP on the port, 20 frames sent:

                              before                after
  accept rule                 20 received, 0 hits   20 received, 20 hits
  drop rule                   20 received, 0 hits    0 received, 20 hits
  queue rule, NF_ACCEPT       20 received, 0 queued  0 received, 20 queued

The last row is the case Sashiko raised. It behaves as you described:
an LLDP ethertype sent to 01:80:c2:00:00:03 already gave the same "20
queued and accepted, 0 received" result before the patch.

I also looped two STP bridges with two veth pairs. With an accept policy
one port stays blocking, before and after. With a rule dropping BPDUs on
one bridge's ports, before the patch nothing changes (the rule is
bypassed); after it, that bridge elects itself root, both of its ports
go forwarding and the loop opens. That follows from the note in the
commit message, but it may be worth knowing how it looks for someone
whose input chain drops by default.

With group_fwd_mask set for LLDP, the input counter and the port socket
gave the same results before and after. No KASAN reports or warnings.

Not covered: VLAN filtering, userspace STP, ebtables, br_netfilter, a
real lldpad, and a leak scan on the queued frames.

Reviewed-by: Vineet Thakran <vineet789thakran@gmail.com>
Tested-by: Vineet Thakran <vineet789thakran@gmail.com>

Thanks,
Vineet
