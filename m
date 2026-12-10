Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796905131;
	b=FHo3KjvZTMZQyQNos5s8TB8xa31DuXnsYCY5OqS+KfZxk6Oj4cTRd+r+eB4YGQtJNltz
	 mrHFkE7llqlidHeKVJU/74fBbZRTWSZ9PnMt5RntiYDucurODY5ebQRGxqMvBWExhda4q
	 da7LVygrG+OBYFmt7ZDNRl6G0m+JGWRzNqYuaJe3d0t6RxtPq6Xb1bJ6b/hTaV/vmgsyK
	 r8Z+VxkUMzumIjrpIwJjYT6ALXdr4FbsY3CHLVzfDbn6taRnujjyPsiHzHNb77d8Oin1Z
	 bZmOnAvRi6KfAOwla9BBahC3o8M5cUKbEF07IhzzMomD0F71jXRpG1c/VMLpSs/+jlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796905131;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BevTxsHN3qvntSLiKyQw9pVQLdK+l8AbtDarqOYixXo=;
	b=JlhsgRY38LHVRs7pjaX/nuuua4v+p+H6GFWtdN8ausdax/4hpd9jSJ5+vaF9W7vj7UJj
	 o6s3N5e1S1cTEs33ZZ8UqvdJBlJV+sdkRMefv+v9tonFFIvQPMIlgftWLNRYFyng/V/GF
	 FPu8JjXSjqApIkmXFmf8j8DSXsQfJXUfShZCUP+iFBGnY2fPQ8HSATp2uohD1VBS1fecX
	 JfcBOT+8IwFDQ0wy4SNSvSWVSGvu2FKDTsx29Y0zhQU21szryZGLLpQzXPAXYE3F2Juf/
	 kfz+w4KfLVDxKCRLxXNtZe9uDJBRQP5Q2u/CNd0L2OXUbRd1CVPLv6t9LM3jr+SbrGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="ut5A/74C";
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CEC3606A32E
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 12:18:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5CEC3606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ut5A/74C
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1b5d5f5a5adso4434909c88.1
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 04:18:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796905130; x=1797509930; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BevTxsHN3qvntSLiKyQw9pVQLdK+l8AbtDarqOYixXo=;
        b=ut5A/74Ci1PuJJ68QE1cOENaznAfgFQM12GeKu9lr6QALVxTxRQCfEoV4OYeilLQ99
         bsTVsrLbomhf0F6dXRzxk3MLiRk3BMCGBE+o+m3M9gg0ED4bOODWpHJgWdHYETcocSjB
         alLnkqHsCzY3dt2Q6t4J9zEwO/K8MLIJVnD9w50WsaYxqNdnfQXUfKLlp8/HwRgxKpW6
         QpNsBE0RxLi1nwC0C50doMWF7eG8UIWwaWx9uvL+I1dFFYxNvAvJU17/W+ST+yLJz3l0
         npLm2e+Y6UPQZBUvYFexB5ArIqmtnepMZdZ3rP/0SIV3Yocp3xRFTQddGe8g1GM/xMDv
         Xt3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796905130; x=1797509930;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BevTxsHN3qvntSLiKyQw9pVQLdK+l8AbtDarqOYixXo=;
        b=ZjbY4TyGOAOGDqBp3xsFGnWEaI6+iFO9f1/+jhnyq1YdfjCkdpxZxelg/m1SmpHhwg
         vCmkx4UGJd9VYvzHsUqAPahStXcQsJRmQdyfphsunXXnHYvgnLCv0O9aLx9xZzD+N6ae
         0DSkBOmaR88f9enNe3qnMiLJNPwAh2exsS84htCMVgwygVzc5DWj7Oq/BLjqKEnjUzrl
         zPd2qP4MQ9CEvF4nP2KHclYzSkkX1YZfIR4nPuz7ZWiHomYVkfelYzMyxMA04UHX7vAa
         7vGAbO990+CBdZV7yc4oK++oUHCf1mSi9XusnLGSNNg8hucez5zet9DvBHo9N+J2ml3F
         DzXQ==
X-Forwarded-Encrypted: i=1; AL+hErHQB/N/13PkAmauCIlQKl4aWaoGFJkzRSIspnwdrgh3AxdvkbYlL1/NqKA+fyerZeT4hDQznLs=@vger.kernel.org
X-Gm-Message-State: APuU4Z+zcmejmDcproRcN0qzN9O39FHFH8GG7a9uHWs08u0N9E7DAX/1
	/n8GQIwEKSuiE3HBDq587Q2WD1aBdCP/pUlCfnssVWFDH9foBZeLVF/k
X-Gm-Gg: AZFdTZfkpExVoIQ5+LRmRSTdIXjVXdmoUhZOd3F+i/QInt/sR80OIsmaKEMR+sGuwlD
	IWWVKKTdNQPn1yQTuMYDAPCzBlHBVWXfPWh1xqJGuIEa9W4LccWdDjtHiuaa4PnDmJFjkZdWPDT
	pcDBHtt/cpSQnHQkAxdsJagBBgGujtmJj54KIJ6pyTZcaD1SfxcJFdC7LvOI5RvqEUqvjmXrME+
	QoLhPaodL6JeKH4hvpnsOUR+zvM71ELwA5DACQKoPCgthOpmZXJjX+RI+XW8WCoxIyFKaAZRoCS
	1P6658dI9DF+5yhLOepaLNmUB8OybLleGprN2tzBm6prvezdc2GiZW/E/GUEiFpRsly4ayG1sgl
	xCupkkk2n0ziij6yKKk1Oj6bw0o0Nfklm5Th56FajyIDEqACOu/p79HnKOVpI7W75j2kJVM2PQ4
	vQeTy5K3p8IygV1hqD4Ga5g9BI6pqtT3T1gS4Uk4M9GJjRAjscNeNytM+nUMy6OSpJT1NmZkqWd
	Kv2VEvWI/rZgmdtu+NGi5XDXM+MtXZ3oogWgb/+F0ZXpPje0GpZlJMv5p7URsy3kb/dda0a6qq/
	cILFgpfEIoue4H/l20XU964KE6V7BV1Uo5Y1pyZVSqolpFCAGGLVGobhczTXdM2NghvYJldcyvb
	EoEBdOKNlZuqfJMw1D9wVSg==
X-Received: by 2002:a05:7023:cd9:10b0:1b5:ff03:a5d6 with SMTP id a92af1059eb24-1b609a759f4mr1711270c88.0.1796905130197;
        Thu, 10 Dec 2026 04:18:50 -0800 (PST)
Received: from pragnesh-TP14s5AMD.. ([2405:201:1007:22d6:1c55:12c1:2281:701d])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe689c7esm21998953c88.10.2026.12.10.04.18.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 04:18:49 -0800 (PST)
From: Pragnesh Radadiya <pg.radadia@gmail.com>
To: netfilter-devel@vger.kernel.org
Cc: coreteam@netfilter.org,
	pablo@netfilter.org,
	fw@strlen.de,
	phil@nwl.cc,
	stable@vger.kernel.org,
	Pragnesh Radadiya <pg.radadia@gmail.com>
Subject: [PATCH nf v2 0/1] netfilter: xt_physdev: defer br_netfilter request to nft autoload
Date: Thu, 10 Dec 2026 17:48:18 +0530
Message-ID: <20261210121819.50452-1-pg.radadia@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <axqCemVzNU6gMov2@strlen.de>
References: <axqCemVzNU6gMov2@strlen.de>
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

Hi Florian,

thanks for the hint.  v2 does what you suggested: it reuses the xt_LOG
-ENOENT + nft_request_module() pattern instead of extending
struct xt_mtchk_param.  The header change from v1 is gone.

Changes since v1:
- physdev_mt_check() returns -ENOENT for nft_compat when br_netfilter is
  a module, and marks the probe as done first so that the replay lets the
  rule through instead of aborting again.
- __nft_match_init() maps "physdev" to "br_netfilter" and calls
  nft_request_module(), like nft_target_init() does for LOG/NFLOG.
- The legacy ip_tables/ip6_tables/ebtables paths keep the synchronous
  request_module().

Re-tested on nf.git 6902a2bb7 and on mainline 07aa4b02beee4a with the
QEMU reproducer: the batch aborts, a concurrent netdevice rename takes
RTNL while modprobe runs, br_netfilter becomes live and the batch replays
and commits.  The legacy iptables path still inserts the rule on both, and
CONFIG_MODULES=n compiles.  The changelog notes the existing one-shot
probe semantics and the concurrent-batch load window.  Test details
and the AI-assistance note are in the patch.

Thanks,
Pragnesh

Pragnesh Radadiya (1):
  netfilter: xt_physdev: defer br_netfilter request to nft autoload

 net/netfilter/nft_compat.c | 18 +++++++++++++++++-
 net/netfilter/xt_physdev.c | 15 +++++++++++++++
 2 files changed, 32 insertions(+), 1 deletion(-)

