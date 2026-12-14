Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797225734;
	b=ZnGaVMNAlIFzYYeQC2jMnCF90lVx24iJJmOriUa6LX3zJfdldnhQkcpfQTz3gYNPlUoG
	 0JeH9V3OUuPkHhKjnPtlC94y1HXkoz1W6Lja49OVwovbdB/FP/eggqbYUK0HYRoA3u3Th
	 gtulVc6k5R6gUCJFDGXXKOsKyXnm3JqygS4L0NSkS/fFOuN4jH7LsxWgC91rFvZCPcAX9
	 w8Geqn1jnhAyRA2wzG4DIu+1/JIkm4lCTgjsHcTHxE+uunFrkGFhVkd8rOriccRVoRK9H
	 Egocfobn2Mkug3j66Nh9PvaKxSWS9n0f0XgyBV/oWBYHI5yicyixvA++p0a4/xDGL1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797225734;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=QfMDj3UYSvjOHq+I/RWm+oXsfSYwFiLAKYyqV0HyELM=;
	b=IjigVSB4cimbys1xoHqR/iXrSY4G33RVI+kNEleiAD9yqfv10qF3BF2VvzgyAgydOFhj
	 FwjJvXxsstmFsWpYwlFF408AHAqS4QLAb5fP6rR6g94nf2bhCoqaMCfvY/g6WTlFUDTkZ
	 9qWAKMoj0ICwrmauaRypxxwldbugVtmvdsc5HxZezm/CGSLGBxPOXUC6qmZJSb4h9J+lB
	 kr5C+AnFoRAMiM3cuxdObYpAUpMu7VbkDkinewm2Zk0QUWt/b+RaLRbaHyUbUv/vASUjh
	 2FwcR03ami1GPrqo1N0QZU52ZJtmaxHPVwfMGhHgflwqv7UQWVb3HkBIwG7uj56jyLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oPtEVrTg;
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A0B0606A327
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 05:22:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A0B0606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oPtEVrTg
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3b405d8f1cfso1469652a91.3
        for <stable@vger.kernel.org>; Sun, 13 Dec 2026 21:22:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797225733; x=1797830533; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QfMDj3UYSvjOHq+I/RWm+oXsfSYwFiLAKYyqV0HyELM=;
        b=oPtEVrTgoZYqTcDzY7QQaw6/n0J5wm1kqvyr9MA5w2B+2b5n2BsMeaBqm518+Vf3Xv
         U0CU6dRW9mHqNaJ8Swp/pi/OxeMSvInmYnUsm+zw+5JVEyof1CJeCP9EjtHHzXWR1YAH
         THCfDwdYZi34GlIw/3+wrrSySEvoILnVrhh3xGAceLVQi/zl7YJgIZ5H/mqrxJYcLdoP
         1ewHFkexV7vdOzqkJ3JBC3v1FeqCxPbacX4bpgBEtgtWOY2yeuj9hfTA3j9+8Z4v1ayB
         NTBsdLLi3PovkRrq1l5qZ4MPXxzQ0UuT22v/HMQJ7eX9J1wHtUqLEaudEVXGpedHrEPS
         SeSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797225733; x=1797830533;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QfMDj3UYSvjOHq+I/RWm+oXsfSYwFiLAKYyqV0HyELM=;
        b=lqcuB/02IV15yavwNoulyIvAyrRZkMq1apfjwMUi4SyABB+hvhL4engc86o9onSL32
         oAb3YUk2hS7xleNBcGqGC9Q+NyZEL+Vh9hLHHaAkVEO+6FaDCsTcmICI1/XXvW/WnL8Y
         jc6Pkw6d4DAgZ4sV5wy4Z9HRoL4tdS3C3DbWy9PHKJlvOxaum6xcrU67wqEjGwKi9IEE
         kjPtn8HkWKxKpQu7G3SbsU5nB/o9z1MntVFdAVnyqu0bDx88HRH+TsaGpdlcXMl9yY8e
         MF/N3PxvH71TCZmpArDemMH0gInwWpTiguRBSyUfJqXhTi+Nng5qqVnfkhXpK1C+quCQ
         BirA==
X-Forwarded-Encrypted: i=1; AL+hErHuHXlovAMZtzZTuJOYur95JR+0pL5TyMSQ6UwKZ5jUk18LaEpvywW75GbOTNBvnPm3lh/OqaE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFdsU+ns0qnrMXmB8JHSF8crQ4RnZp+HDjACzUDc561uzGUA5eO
	hjJ8kClnq6yeto/ghNbbj6eLgDvfI6B30Sk7KpphnTGF9gwdTvBRCK1F
X-Gm-Gg: AZFdTZcpvzE0YKOhXbMZ4ytNS4Oq0JCJx2Wl+/KBHKVixlxi1KeX5FHXq8bxeEOXJ/Z
	wnjTpCWRCwbi4Gt5MB8b4QgUHYCtmtfN+E0ZiBfUn3qJG4Y3OqXEWiM5FhPoMJeutrucU61nwpD
	P98KCXt2WYGL3wu6gS7zG7NjeicvtcdrlOi4eak2t/P7jBJEcQwdm2LpMh1DzCPEaUGbLaXbqIC
	yXC4c1QP8kniPeK9nG8pzqCujtek3uGhrNL2TS4SHVkBqq+RiUN4kOldT5fIPQOzRKZUeA3lBAb
	8dXz6gJFmXuqiVH7Mec+UcyJVtECENvt+9Wz0EO2CnrBbZq451A90YU6qYnfZwDOfXe/3EemiAS
	FVKJbbAoPAv8SGbi4qTWj3RSpe1luaDmI6FPlDyufoTFNexTnW6eiZNvnJk+TI01pfWo6a7AV/u
	903EO8eMVrogmO2abVRhe1DGxxKeqY1cXypFTuAOxc+z/3gjalC45BZQgJj59O205s0lLxshIc+
	+8uiN9RSDHVBbJR5Mw/iebi1Yuq/2twiObIMNDAB8TwD3sOfxifa28OvG+JHjhuPe6FDfy/HE+O
	sMhs9hOYVAhg9JvfTbP6oVQ2zjQeXfK5+dRXQDkQ/5avSlVHlzf081Af8OuPoVWpUWC1LiZgGEA
	D+pLgFVgPMRl64ZU=
X-Received: by 2002:a17:90b:2d4b:b0:3b8:d698:3d42 with SMTP id 98e67ed59e1d1-3b8e04295bcmr4275103a91.9.1797225733315;
        Sun, 13 Dec 2026 21:22:13 -0800 (PST)
Received: from WR5220G5-Peking-BMC.labs.lenovo.com ([103.244.59.5])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8d710a0f4sm11176452a91.11.2026.12.13.21.22.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 21:22:12 -0800 (PST)
From: Yuqi Xu <xuyuqiabc@gmail.com>
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org,
	sam@mendozajonas.com,
	fercerpav@gmail.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	xuyq21@lenovo.com,
	lvsr1@lenovo.com,
	stable@vger.kernel.org
Subject: Re: [PATCH net 1/1] net/ncsi: hold the command skb across the response timer
Date: Mon, 14 Dec 2026 13:21:04 +0800
Message-ID: <20261214052201.3512329-1-xuyuqiabc@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <179722352943.3136.13202794743542277558@kernel.org>
References: <20261210042756.3044177-1-xuyuqiabc@gmail.com> <20261210042803.3044594-1-xuyuqiabc@gmail.com> <179722352943.3136.13202794743542277558@kernel.org>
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
Content-Transfer-Encoding: 8bit

On Mon, Dec 14, 2026 at 04:45:29AM +0000, netdev-bot+sashiko@kernel.org wrote:
> The local skb_get() keeps the skb object alive, but it does not protect
> nr itself.

Thank you for pointing this out. You're right. I focused on keeping
the skb alive and overlooked the transmit error path. If dev_queue_xmit()
fails, ncsi_xmit_cmd() still calls ncsi_free_request(nr).

I'm sorry for the misleading statement in the commit message. I'll
rework the error path in v2 and explain who owns the request after the
timer is armed.

Thanks for the careful review,
Yuqi

pw-bot: cr
