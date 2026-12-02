Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796199375;
	b=5VrtN6+JClAmg6A4IutegUNi86A9RRYcAFwhmw1kUtJZ9BeiEX/YMlDZR0/jjA8zhP6I
	 g3wRDryuqTl+J8aOYh0iTRdEKWffNC2rz6gxhz4ltkdKMGMmKGP0jUvaOdMaZuLY4s0zB
	 q0L2lNr2Zfnb5Y21qn4qUOfuXMloOcuhWnRhIRdwo68AM5kJbzllngoCpibEFpJoGg1dm
	 Y/wydlPjLazyGijvjAJ06wWTd1cZDeEcYDO8oSwwVq0HxfW+ze/mpkn6Voc1H56k+kzlq
	 6dKBF4s2z3h7QDSiyX6UAQjyVcjQWAPqq+24WmC0qqZdWbqigO/UqvJSFwOyVsovfCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796199375;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:Content-Language:To:
	 Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=WY/O87aAFSrXpbQ2LyM+6aa74Jo2I2am2S/QVhdPNe8=;
	b=01Op3dh6c14+dE2Ik764noOTwux+VtE1+w/dgnOoIh47jkmm14i3mQ4Ih1zpuYhq65uX
	 O2aG9upCvhiexjc7y6bBOUnbZ28KdbjAPiEqHUBhkvPH88++/dv3nIQ5iJxyqh7e/oCuz
	 +n/B3uVn5j5LyIOv+koi9sSkHVMsDWLC4eDKQWer04Res4pJkklbqVT/HqmmyZz2sez2L
	 oMWeqVXfZvNrbiVLMk6PPuK5v4Z+1bTO5nIhoik9JOZ7yDXnp2HP0HGdFiMx8SF5SROoe
	 msxjgBGHi+Cf9nG1PVA4zAJgg5+moDqGt8HIWPFEJxCMjJkcpfKmAbE11FByO8fZ0gQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=otgv2kta;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7A3E606A32C
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 08:16:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7A3E606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=otgv2kta
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1b59dfe466bso6194592c88.1
        for <stable@vger.kernel.org>; Wed, 02 Dec 2026 00:16:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796199374; x=1796804174; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=WY/O87aAFSrXpbQ2LyM+6aa74Jo2I2am2S/QVhdPNe8=;
        b=otgv2ktabUWR/xnF5U6vJjDK/OkCNEwzWTXh0x4g9wcG2wgms+fRk0hMaMBzezP6Uk
         F4w+t0xqWohVonhKjJzXLCt3GKD7Ws75yKfxAVAwYou6BWus3dSiXtRwj+BN6SnEQ6wt
         jkD9sYn9HdHIBoEBvl/fgvyEiGbW4nhpeLjKuevzck9ZmsAHMHPkMZIuNIp0P99bIfjn
         Ws3ePgW0JuVoCMxIghlqoiITz6ny+ow+TyvAlPVHRuLH0356J23FdFtYrYdp9odDKSL8
         b//TwPtJaDS95TNM5fNp1iuEZ/KtxY573/sVw6h/NwOyO6khzFr3uHhbPtUU2QspGfVe
         SV8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796199374; x=1796804174;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WY/O87aAFSrXpbQ2LyM+6aa74Jo2I2am2S/QVhdPNe8=;
        b=I3tkr+w/jgz65sMBvx+JDyveN3Y6zC7qanzHEi0EQaFkFw51D6HSKxZU0v9m/bWvT3
         jPS8+BcICXkii8lCId57L39MefLnEUBbS/CSeQTUrm2DKkUGhYjgQx410FvJDPh4k0F1
         wXr7PMzC9WoPZ63oDMFyo0HWSoHq5PoR255X3q4n+JmmAubp/xSMZFJlaamCX5Kap84/
         +sMvptOwBdS4jwcte4B/CwiP7ymrSVkIMw3VvMYUyKxpISg9i39wQh9pRopfbJr5hoWt
         B/XRgTsNvDxOpq1dLYVT/CUo09kfB0MJ5HuOj0qUL/a7iRpUg67X+6HVO2p0N0kIZvks
         Kp1w==
X-Forwarded-Encrypted: i=1; AL+hErEN+10l5knf96WIbcLAGvs+hf812fzoklKeqlFXF3OU+Jg6GKgREzQa+gZdalxB069C0JPRqbU=@vger.kernel.org
X-Gm-Message-State: APuU4Z/TSoO6VFXyjhogZ13vTXbu3/WTPdvJxRAyaY9Ek42mvh9QTuVe
	J/hIuCXBXuXCQZXiNqSvns8nXITZZs5oM192aR1fFCgTroShX8KQNP6e
X-Gm-Gg: AZFdTZeHCN7mJa4eUl1FRfjsErxEikat7y5F2GPcC7G7FX6MrGskDovfbkXQ4MPo+Sa
	/7vCV5d07r3VDKeYsiJKFUcZ1aj0vH7w3m4NfOl3cX+Rbv1asESJZiJ+rmLGP7T3rbXyN179bPe
	B2EUUVUajjRctITlqoY4HCT4464dKnbf3wHStQwBifdDS9rkTr6bCWlujN2TT8aiNF9F0iNPZhr
	QuFGB5cPYItVo1io+or32cE/Gb3fF3RPeH944ebkso+wgufoaJ3PTx7AhL1WDpmnmvgUaAZCg2l
	eRIlVg2HKMJlAaenLrhONy0GHMe27k55OubO1Vy6UP0h7mqNEN8ovhwjnaYxmLTt//sr+TMK2i7
	rAWWjVSl3f499bbRfv9DQeiE8erWv94+FZyxSf+ocJjpoNVXJyOBOw0Bxb//7lsZ9YYsoeoA9xp
	KSl2jHa5v7pwNMN0mZdAxXpTJ93CXVhH+eZw8cJuTx7wBQza7gtRwQxZBg/jD1lgx3DRiOJwZb8
	vPA4idTuLQ8ET10YkFJj6wDWvZToi/L20gonV6YozV4WYmR54+ZEWIDTIOQM44qzp2QfACJQpNb
	ajdTH/bVlL6wN5ud7gwgIiKkio1RC897UMLQHMWv5pChku/j9zKDHE8dAms62odvMygoMUm1jp8
	rtziry2uQjLdeaQgaIxVdc4HeVq+hiaSaCSCcAUPiceFzVJURsw==
X-Received: by 2002:a05:7022:299:20b0:1b5:7c7b:c1f3 with SMTP id a92af1059eb24-1b57c7bc2a9mr27367729c88.15.1796199373515;
        Wed, 02 Dec 2026 00:16:13 -0800 (PST)
Received: from ?IPV6:2600:1702:7bd1:29f:8000::1? ([2600:1702:7bd1:29f:8000::1])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566fdce48sm123760430eec.14.2026.12.02.00.16.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 00:16:13 -0800 (PST)
Message-ID: <f491838c-f364-41a3-b886-ec75d281bf03@gmail.com>
Date: Wed, 2 Dec 2026 00:16:11 -0800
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
Subject: Re: [PATCH v3 3/3] xprtrdma: Wake connect worker on device removal
Content-Language: en-US
To: Chuck Lever <cel@kernel.org>, lixiasong1@huawei.com
Cc: trondmy@gmail.com, jlayton@kernel.org, neil@brown.name,
 okorniev@redhat.com, Dai.Ngo@oracle.com, tom@talpey.com, trondmy@kernel.org,
 anna@kernel.org, linux-nfs@vger.kernel.org, linux-rdma@vger.kernel.org,
 stable@vger.kernel.org, yuehaibing@huawei.com, zhangchangzhong@huawei.com,
 weiyongjun1@huawei.com, tmenninger@everpuredata.com, leon@kernel.org,
 metze@samba.org, linux-cifs@vger.kernel.org, samba-technical@lists.samba.org
References: <20261124021842.130141-4-lixiasong1@huawei.com>
 <308f5aff56453bbaaff95d79a1cd78e45f0dc93b.camel@gmail.com>
 <f516ede9-fd80-4c02-b4e3-1d2944d0cbd6@slotpi15m67>
From: Ammar Ratnani <ammrat13@gmail.com>
In-Reply-To: <f516ede9-fd80-4c02-b4e3-1d2944d0cbd6@slotpi15m67>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

> Ammar, Leon: is DISCONNECTED meant to reach an ID that never reported
> ESTABLISHED? The description of ba88a28b47a7 covers only the
> connected case.

I can say what was going through my head when I wrote the code in Commit
ba88a28b47a7 ("RDMA/core: Force disconnect if DREP and DREQ fail"). I
assumed that anyone calling rdma_disconnect() on a connected RDMA ID
would be prepared for the disconnect to actually happen, and thus would
be prepared to handle an RDMA_CM_EVENT_DISCONNECTED. I thought that
checking that the current state is RDMA_CM_CONNECT would be a sufficient
guard. I did not consider IDs that never reported ESTABLISHED, to answer
your question, Chuck.

I'd also like to point out that the reason ba88a28b47a7 exists is
because smbdirect_socket_destroy_sync() waited for the event, and would
hang if it never came. I see that the wait was removed in Commit
4ca76b89917a ("smb: smbdirect: don't wait for RDMA_CM_EVENT_DISCONNECTED
in smbdirect_socket_destroy_sync()"). Perhaps it would be safe to revert
ba88a28b47a7 altogether? Perhaps that wouldn't be correct though, since
then the event could get dropped?

--
Thank you,
- Ammar Ratnani
