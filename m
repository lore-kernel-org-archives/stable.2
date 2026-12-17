Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797521360;
	b=TTIYUn3CBS5GG6M0SxBqDlkXWWoW38NRs9XxJK8C0z9mfSkgfnAtPq5IlYv3XcaAu7PT
	 vg0m/aZOWmihKNtV2AqOzV5Y4Nwqjw5EVDBN0WJ0Xowo1dHcraG8qQgFo50w2q1rOIzvh
	 QV5QbUMTK9sKuUzjkQa6oSaOOEGc+3Fu6cRcO4DcRcJljG4BGS7M9+rrrLmdpvZwbZB8c
	 UYlk8kBEUEIrYjsUQsY1wmh2767bXC4tppV6RCT24FVfSsY6l1nQvftYVQfH0TXlxOpsR
	 2B9E9a/foXnzC7PKujGZ2gwG97st6o/svCArS6dDrnug36qwVU9q+lEDo8qjwi8aePw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797521360;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Date:Message-ID:In-Reply-To:References:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=iC+8LzPMZavj1+KzyQSN1uHtVFd+PIIpaH/UesagexQ=;
	b=HhTYBJdeD/ONaPzAGNN3puVGEjdhSmApNYY1QwVg7/Yczc3jTkGo274hVJA6IARtnRYR
	 sIA8GhoY8ex44e7tgekTj2p3Od1qBn/YIwMIMuqRxYHccTLaY/+x3R83z5el9IV85Zmg+
	 KM9sDkRSzwGk9U+E8seVJxTzzMzPtSttvcoag5zPS48k971/3ByAacuolZRQwq4D2Y/FD
	 OAq1cIN05wxaLBh2TzYw8EzmoEuIn0QHBMuDWEO1OqokGU9JwMSz57glx7X9nKiSCKYnu
	 sHF9wUW3cPnkvqnHqQbXSvl9oh47jh/O8Ha9cqRtzELCreq+L0nEkFaryhmuP3RfhlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OTgt8veZ;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96189606A32C
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 15:29:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96189606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OTgt8veZ
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f05bc71e01so5236035ad.0
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 07:29:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797521359; x=1798126159; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:subject
         :references:in-reply-to:message-id:date:cc:to:from:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=iC+8LzPMZavj1+KzyQSN1uHtVFd+PIIpaH/UesagexQ=;
        b=OTgt8veZGKLk3Thw3yEEkqs7e5G5m1iTrOSkJuy+nULejbfOVcwqNHIIS6YoE71o0c
         5eGw4lg5rnd6gfTHf5cg1rUlhAch2dVH3p0cOAyOSZCJ88Q/lXN3JM6tVqAHLxf2MRUs
         MxogNYfO4i9ThFe83BYFkUJUmDvbVlLHlPZNhvwRwvhgdOPFNCQ1O6MTE76tW1a24jNn
         3TuNvASsqhr/Y/lZQkDTyBWAXuxYszjjzVM4N/lEeI3XMZQ4ATsq2V+IdqR7G68i+5QL
         o9WMVQZ6g6VrjzvFiblgSPVlpi3OB9NgcupR/TbrZTw248VIpklWlQKAG0EvZDgIOwSJ
         ++Zw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797521359; x=1798126159;
        h=content-transfer-encoding:content-type:mime-version:subject
         :references:in-reply-to:message-id:date:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iC+8LzPMZavj1+KzyQSN1uHtVFd+PIIpaH/UesagexQ=;
        b=R0rKM8/mvDQNtXVVM/ekjLL9bLX9tm2aC148obwmNG2LkYa8FsqcBq8CRSx61zGa7N
         Wfg0yojHbx92zKfWzWVkMWsIPLtBJbMkEt4KjxWggO/UdKQ+6QnXC8KqLuZ/s4/qMyuA
         HY95EBI7C+8KTuAAYK5m6+ih/xZLxAp8XOWR/oa9Ks/g5j0qfzUGUWqkoGDfG5+wIYHO
         7O4ceF1RLHgtYx08C9pw63dENEbGqy6b0498TkvOPLoaLTaI8DgG79XDpY0wpy7E9qTD
         FwlwJM3uF1OEaSbsnAwKFJrbUmftmU6F6nAPjwDHqpop/cOYo5Xx9nPkUOtLcbF8PQR2
         ZIPw==
X-Forwarded-Encrypted: i=1; AL+hErH+07a/FZPZ2ta3MAhcS+G5WrSjZQbtDglKAflu0tAbhI4n9fH8sWsvJlm5Qj8p25fGq4tQdWU=@vger.kernel.org
X-Gm-Message-State: AB4q+uELfWAIZJpDrsA7sTKUEAccymy5PX1TnOPjN7S9kxw/5Io16CIh
	7XYTKPmqE4Gn+48M97h/rLxmzxN1lQc9SC3XXD/7i/vROfssbJYJSnKd
X-Gm-Gg: AZFdTZcB0GQiaiTKnCYvvm6a3O/1/Qkm/tBGhGrJGkOGdSWche80r64itq/WuJkpYl5
	SzM+ibUv7wERbzCg2l2xbBC/AI7zhZTSphJw4/NxHQ9HJXlrxEiWE6CNqoCrPzKRykdoEjH+N/A
	m14tD5K83Bxsx5XAZzHAoFmiUBnRkyAkYcupjGU7NGTWNlzJVtxJY61cgKsw5MCxuIJvcoydIHG
	YOpySHXYALAIXdL3Mo9Tw08C3XSYUQCuMk0vLp1kVDY8jg8qwqORaURHwGdgJ7xu7TPs+Tz1DWX
	qdG2KU9fIL32DZYMd5LN1x6Q2lRjEkcIfmAwUHIRhwpAq0HOHPvlHfD6M3vuhJcK/+C/JdO0iMG
	dF/nyM5ilD2fpU3pl3/9MpO+MiadjK2HxBnsRWblB4RKfdUADxJ13Kf46Ghb/NJtRJo3fqH0pNp
	xlFTeYIfqTA4hzMg1h3oAnJ/4FiKeBSlxTWmO93cqjkOEGFDstG7xKP8ByTzCin9Qw5HELfdpjN
	CYaZJOywtc6ksutU6W2AoQvZZhNjVsfX54WyTJUqTigO7kX4Q9gxGOEGzIdE+Ywaes2CwCWxFy0
	R0dxGCVTK2kjpqfHLyiekx0+qEZkz8du/YL8Ejx2N3UBifT/7fke+9qR0om26u+yAPDD+Y+JgQp
	wh0gp9SyGCQETUQ7GD5g2N0TtAdviDVg=
X-Received: by 2002:a17:903:1b30:b0:2f5:1af0:36f5 with SMTP id d9443c01a7336-2f548b6c364mr22726315ad.15.1797521358785;
        Thu, 17 Dec 2026 07:29:18 -0800 (PST)
Received: from reply.eml (n058152022226.netvigator.com. [58.152.22.226])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a6e197sm76126875ad.37.2026.12.17.07.29.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 07:29:18 -0800 (PST)
From: Yuqi Xu <xuyuqiabc@gmail.com>
To: netdev-bot+sinfo@kernel.org,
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
    Miquel Raynal <miquel.raynal@bootlin.com>,
    stable@vger.kernel.org,
    Vega <vega@nebusec.ai>,
    Ren Wei <weir@nebusec.ai>,
    xuyq21@lenovo.com
Date: Thu, 17 Dec 2026 23:29:08 +0800
Message-ID: <20261217232908.90905-rreply-sinfo-xuyuqiabc@gmail.com>
In-Reply-To: <179752080260.3303.17436201498636568042@kernel.org>
References: <cover.1797519720.git.xuyuqiabc@gmail.com> <179752080260.3303.17436201498636568042@kernel.org>
Subject: Re: [PATCH net 0/1] 6lowpan: validate the headers used by IPHC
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

Hi,

The issue was found during LLM-assisted static analysis of the 6LoWPAN
IPHC/NHC compression paths (no production crash or syzbot report).  It
was then checked with manual code inspection and confirmed with the
40-byte IPv6/UDP and 80-byte SOCK_RAW frames in the x86 QEMU
mac802154_hwsim setup described in the cover letter.  A Sashiko review
of a related 6lowpan patch also flagged the same unchecked header paths
as a pre-existing issue.

No repost is needed.

Thanks,
Yuqi Xu
