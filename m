Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797843287;
	b=Uf9AxQ6duKw0w2deS0qIVUUaJJBrsV+aVOAZb3/lvz6f2KNlJT3QaCLUakbyR5ZqGeu5
	 SdRxtqiEIseZCGdma3n5FxQfnbY2dTdFWkKAwaELJPIyXr8Xc9TQJzT0LNWSvJuy+NmUp
	 lgUGqfXFvpv6HmxLuPgB1xgDB6MTZRdUKqG0B2nNn/q8WEK61+9zoLuFM+yU2Z3OtIYAW
	 gwTOdcn7OL3KPGKKDlyupbuQ1UsoeUGf0feLuhNucvpXg1nGvVqKB6MLmOP1BDtDHMFjg
	 lTaV2K27YxpmMza4rqOumnuzNq5kglw/AaXbUjLDW/XIju5/TIC1ie3hOkGLgjczcOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797843287;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:From:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=VyjaEIysypQcp/2q/o6gmw0t2amCBOpjV7xEnbCozsg=;
	b=JZTjNPNefbBm7KM8oDYGzQxFIOtUzc+yfSH5B8S5Z1f1NkvnLl1ByFH41xUrfk3m+weN
	 S9nX1vNQFhrEww+o4w+MGb1lNUxSX3ODWDsrcJxsoQXQSrYMTQfIP9qo8veYAxPx+g7EY
	 Go03m5P6QNArgtqkloNpHqdXAo2urkG1jhv5Gmx9CMPYnpEKzD6rNOCGvi4D9bVNSSkyw
	 kfCb+7wCozDDyfLxvJj3OwxK7598ZxefhaRZpTKcwN0fq3H6zkiiW8d8dqT7/ner+NTUE
	 ppbFQy2nPsZLHfuqNWCJZEOwufwkJ91UyK8pid/afFsp0x41cFv0Y2OeX5bmyzn2PTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="C/ftWEFy";
	arc=none smtp.remote-ip=209.85.215.174
Received: from mail-pg1-f174.google.com (mail-pg1-f174.google.com [209.85.215.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E9C6606A31A
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 08:54:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E9C6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C/ftWEFy
Received: by mail-pg1-f174.google.com with SMTP id 41be03b00d2f7-ce14d974ca7so1062946a12.0
        for <stable@vger.kernel.org>; Mon, 21 Dec 2026 00:54:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797843286; x=1798448086; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VyjaEIysypQcp/2q/o6gmw0t2amCBOpjV7xEnbCozsg=;
        b=C/ftWEFynJquIkThuZNJIPawTEigCEOhzw2gsIUXgSw7CPoYMRBkdllTrcf5aI+lld
         fY0i3vjV+RJUFZ4Rtefl79dc7zGepTGBGFcoZ6nZ+Vdsiyj9+YerJ7qdBZ6xK0P0FiCc
         13vKfAOWKyrCk58s6o7cK8USSFhhR5LE4ocdvu3nW33vp5gMmlBgSd+g5wdvHGtDHdm3
         uKcBrx6DTddi1aVRP5dO1gw/PsNVQl57S+IDMurT5wPXgjSmfK3o62zJSWqVwOK+S4SM
         Io2916ASPU0S+DiAPqJAV9A6c2bYZ9M94W2ciq5ElVxK1c79ZGhBahfAS6p7DuNsuD1F
         PpGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797843286; x=1798448086;
        h=content-transfer-encoding:content-type:cc:to:subject:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=VyjaEIysypQcp/2q/o6gmw0t2amCBOpjV7xEnbCozsg=;
        b=IRaD6jxXyKCB/UW8KAThmr6B4xjwiTN7ybKkzuemS1EQgDDNdcXP5TdaNLcqq03WqV
         1Wih17ohbXgrwjTl9Ywa+BGEYm3o8pcO4NZfSyclVsMjKNpNhZMO4ybsHVb4r58fISok
         vszGGWPaYWuMvKjbgOupL0OIpL6c7d6beDlW7IK5w81+4siaLQ38tvxn1/q6Dftk2W8b
         +3j9b24ibjU4m0UZMOdmGGHRjSPZFfS2bMUz1AnUvlJqm9upmSoxp4vGxY789/Xq8qT+
         BAPPHBoqBRFObCZSs6L7ZMaRRuqsW3oD227Yb9ywf3ttOxk5NqD1XJ8GrHqIYf3noinj
         lTug==
X-Forwarded-Encrypted: i=1; AL+hErGf2LoJvXMUvaDvAFyz1xLxuBm9flFFlI/5krGKChnKICjHq3YfqycQl+Xvkgz8KUXBGZj/sUQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGUkjQ1z0g2CEdYN5+RogH3yyhL+MVXPUV3zT/K0JoHPqgh5wLG
	EInyV17qSnn0g7OZYqx8XoL+Xssezdhr/ic6t4TvVCCExcg/KD66Kg4h
X-Gm-Gg: AZFdTZf/ATcmxPHYyYeZBWaVn+mHkSrRhxe2+8iqk4CEZ9PCafIApbdgTRQmcTT9Y+o
	Xus3AanPBF+QqCaNSFA4jxpY7Q6CnjNmPECu4l+/dOqdTxPzA9S9REUEsieiD12o0sB01/vn8wA
	/huspMr51Z0wiRbJpYbkpMnjz1bw0YthQgzc2CK2UXOQy0K+1GyEUODYhMV5bD4m4owVWY2Smno
	qpDcdVEx7VQc4UWhZvhryy/Aqs8vGiwKmob47CN3+d8ju4DzX5qrrYlgxtpy/xxpeIC5s9lSLW2
	VD/Gt9yd9NNqbL0ieJv0CJN41bnpGCcdknCiMYjV2SDXsTeaRakNb6iuzHozdDEhNSjdiMCXvKO
	I+s3FNwC3kinMqfRKR9nUiz6N5qjfLUU4AaPtJmV40q7GgFwEMKR0ub0bZzQ+z9rTpNniwMggHD
	Zp+hxA/6hZUr4lxyIwWSctzPHEssePKVpQl5D6NpXMQ9aud6Xr9Cd/aPJqoc/qoHT/TuGVTViAr
	0LBg5/Sw95fAiGYu9Wjot7UCO00oF4l5ltYcfW6etMrImoYSoF4eFCkEDfB+ZDrBa3UEGT7KQpS
	4d39l/lf+kRaZpDB6kSRXatuelbMqfJox5QhCJ3CkycHdeUDyg==
X-Received: by 2002:a17:90b:1d4e:b0:3b9:730d:678c with SMTP id 98e67ed59e1d1-3b9b3a8baa8mr4159448a91.20.1797843285584;
        Mon, 21 Dec 2026 00:54:45 -0800 (PST)
Received: from [198.18.0.1] ([2407:cdc0:8001:0:185:220:239:110])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7a433861sm5396446a91.17.2026.12.21.00.54.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 00:54:45 -0800 (PST)
Message-ID: <7818c9ae-07d8-4156-b2d1-98e220c3b11c@gmail.com>
Date: Mon, 21 Dec 2026 17:54:33 +0900
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Wentao Luo <luowentao077@gmail.com>
Subject: [PATCH net v3 0/4] vxlan: fix NULL socket deref and IPv6 multicast
 group handling
To: netdev@vger.kernel.org, Jiri Benc <jbenc@redhat.com>,
 Fernando Fernandez Mancera <fmancera@suse.de>
Cc: Wen Gu <guwen@linux.alibaba.com>, Dust Li <dust.li@linux.alibaba.com>,
 Hangbin Liu <hangbin.liu@linux.dev>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Willem de Bruijn <willemb@google.com>, Kuniyuki Iwashima
 <kuniyu@google.com>, Ido Schimmel <idosch@nvidia.com>,
 Nikolay Aleksandrov <razor@blackwall.org>, Roopa Prabhu <roopa@nvidia.com>,
 Andy Roulin <aroulin@nvidia.com>, Petr Machata <petrm@nvidia.com>,
 Antonio Quartulli <antonio@openvpn.net>, Edward Cree
 <ecree.xilinx@gmail.com>, stable@vger.kernel.org,
 linux-kernel@vger.kernel.org
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Under ipv6.disable=1, vxlan_sock_add() ignores -EAFNOSUPPORT on the IPv6
socket for collect-metadata devices, leaving vn6_sock NULL. Joining an
IPv6 multicast group on such a device dereferences vn6_sock in
vxlan_igmp_join().

Failing those joins only inside vxlan_igmp_join() also exposes rollback
bugs in vxlan_multicast_join_vnigrp() and leaves partially committed
state when configuring unsupported IPv6 multicast groups.

This series fixes multicast rollback and group-used checks, prevents
NULL socket dereferences, and validates IPv6 groups upfront.

Patch 1 fixes vxlan_group_used() and multicast join rollback.

Patch 2 guards NULL sockets in vxlan_igmp_{join,leave}() and rejects
unsupported IPv6 multicast groups in vxlan_config_validate().

Patch 3 zero-initializes group and rejects VXLAN_VNIFILTER_ENTRY_GROUP6
when CONFIG_IPV6 is disabled.

Patch 4 rejects unsupported IPv6 multicast groups upfront on
RTM_NEWTUNNEL in vxlan_process_vni_filter().
---
Changes:
v3:
  Patch 1 (new):
  - Fix vxlan_group_used() family/NULL-socket checks and guard multicast
    join rollback with vgood, vxlan_group_used(), and default-group
    cleanup. (Sashiko.)

  Patch 2:
  - Reject IPv6 multicast groups upfront in vxlan_config_validate() when
    IPv6 is disabled or an up device has no vn6_sock. (Sashiko.)
  - Drop the vgood-is-NULL rollback justification from the commit message
    and do not carry forward v2 review/ack tags due to the code change.

  Patch 3 (new):
  - Zero-initialize group and reject VXLAN_VNIFILTER_ENTRY_GROUP6 when
    CONFIG_IPV6 is disabled.

  Patch 4 (new):
  - Reject IPv6 multicast groups upfront on RTM_NEWTUNNEL in
    vxlan_process_vni_filter() when IPv6 is disabled or an up device has
    no vn6_sock. (Sashiko.)

v2: https://lore.kernel.org/all/57fbe990-2291-4680-8434-0aa6900062da@gmail.com/
  - Return 0 instead of -EAFNOSUPPORT from vxlan_igmp_leave() when the
    socket is missing so callers do not abort when there is no membership
    to drop.
  - Document the rollback and failed-update paths that reach
    vxlan_igmp_leave() with vn6_sock NULL. (Fernando Fernandez Mancera.)
  - Rewrite the commit message around the vxlan_open() bring-up path to
    clarify why d074bf960044 is the introducing commit. (Jiri Benc.)

v1: https://lore.kernel.org/all/b397156b-c184-4061-a9d5-52cce5c4f07e@gmail.com/

Wentao Luo (4):
  vxlan: fix multicast join rollback and group-used checks
  vxlan: fix NULL deref when joining a group without a socket
  vxlan: vnifilter: reject IPv6 group when CONFIG_IPV6 is disabled
  vxlan: vnifilter: reject IPv6 multicast groups without IPv6 support

 drivers/net/vxlan/vxlan_core.c      | 11 ++++++
 drivers/net/vxlan/vxlan_multicast.c | 58 ++++++++++++++++++++---------
 drivers/net/vxlan/vxlan_vnifilter.c | 32 ++++++++++++----
 3 files changed, 77 insertions(+), 24 deletions(-)

