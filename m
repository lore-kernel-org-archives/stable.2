Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.125.188.123
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798633294;
	b=S+sbwYGAMSqS4VkU9+rqIjDEXX7nxzxssnnMKYPrEVk8lLn45BlASC7UBQIic5HmwyXV
	 QJy2vm99St0I3/V6qXXTy03RI9bO+yRuQ0dG1vp/sZy1G6BRzQyZJNr5HHHR6t16krCvA
	 T3YTYqdlIY49VK3vix73lTJYEfsPl7zA1/YTelClq7iK4xlBTOnCzgHWqBS7f6eOcLHBZ
	 7JkqQm8hNzQVz0b+cQud2e8q6dqei1zGolV+6dgmiDNY0MiwCJ09AIYgtXWegws554ajS
	 u2QsD3IU8swHFouwdQCJ9H1BqNVXSf99lo0rndnqmAmsboe2oHCqQ6umQvkmXzwsq0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798633294;
	h=DMARC-Filter:Received:DKIM-Signature:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=D7Pakhz9J1kUUhw5hNZkN6uemv9owqRyf1rsGaCnQuw=;
	b=rNjTREfHxy10Ako0bDx446D2vIIexVU6AenDbHb3Y4PrhhqYehVcIZvVMIrNkETov6Ww
	 b1flIi58SEEWxW1fambHK42v3KQsVMcqC2OCfKRm/0sTgPChlg/7ElDYQ+CIFpQ1N8ihr
	 3Qy3zvZJCS996suUgIXeNonQ+pqGtTjAHKCZQ9kOmnN/Kw64WWuuJUZaLGgFvO+RsQu+D
	 JxhSzaFmJJZSEATg70kJgcKC45365gDH81/qVA79jFX6amLOrLfbsF2M5tlRO1yHDEnzH
	 tSjqfE0mcePRguYD2JxHrPqBmPVdnXMrk7H2gOLsAK/a6sMtnmhFSBykcGU+Z2zABSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=canonical.com;
	spf=pass smtp.mailfrom=canonical.com;
	dkim=pass header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=gI4zdtd3;
	arc=none smtp.remote-ip=185.125.188.123
Received: from smtp-relay-internal-1.canonical.com (smtp-relay-internal-1.canonical.com [185.125.188.123])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F5AC606A682
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 12:21:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F5AC606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=canonical.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=canonical.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=gI4zdtd3
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-relay-internal-1.canonical.com (Postfix) with ESMTPS id 6FE523FE41
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 12:21:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
	s=20251003; t=1798633291;
	bh=D7Pakhz9J1kUUhw5hNZkN6uemv9owqRyf1rsGaCnQuw=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:In-Reply-To;
	b=gI4zdtd36wN/nymvyYDBiOYnQ4xyhtBIj55lZu2Bro1k1+A7OZoTiVqWqEtxMnl1S
	 LdvYy2cZQnkWZ5pFB9G8ZLubB18xcfi0SGZYLWX1z3r/CpRM29928rtvlKbffDG6tK
	 5zO7VhU8IZT1bt+qPAMQJ2Opf1gPuP1brcaVP5C7omfllPowqrW0d8USy/xJI2czre
	 5fRSTfWpP4TKoIrF6AUIsmJkqZ2RvUTvfKBs60GfmVPFX50jU67ApC4PGxbH1WiWBv
	 ZGcVdTmT/QLnI80FFrrFPO6luIredUGlBQX3ezOKzKjUq3eKAqi5kDGO0ZHTnpukAh
	 I5OheiECOr7ISt4YDBOv/EyY3JftnIXQUn5EUvrZcHPG57jdVETwXsKKZB2WZ06sY+
	 fxYWhogzJZW/l3bfN4pS10yWujaPrXYrgTJm3g2NqnvcA8N3ulbGpiLY1EkVMfhp7Q
	 PnjSkTvX50VzafBDgN3bVJeZGJc0sU0Lzg41mAHkRq1W8Tbm1x8YlgqF7RHb7Nult5
	 S6pILrCQ89ADVw1FhLlLVCjEzq9FRgL1g5Sve886k4sKmbjwXMKKMlI1jO0XD6bkMo
	 1Pc0mNm6Lejvs/2IauJvvv4jp23V3kW5ifeol9IXsOF2foNETmLCYibvwtvj+PbJcq
	 1kfzCzkf3hvM5KqJ/C9sMOAo=
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f7276a5572so18030805ad.3
        for <stable@vger.kernel.org>; Wed, 30 Dec 2026 04:21:31 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798633289; x=1799238089;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=D7Pakhz9J1kUUhw5hNZkN6uemv9owqRyf1rsGaCnQuw=;
        b=LNpWlp5W+VAsbIthT8GX8am36Zsm8alRMKNeC0ptunGLngpI9Lx/H9ibsJ8s0/a7IS
         UcFjKm3RxJzEPeOpMBgbQuNxHU2lciWm4fB7Qsk480IguWK4qLdEvfEW35/DmuCKyzH4
         +hpMp0ZuHsm9i/Lb1BMTc1UzvnNsiqjMKUEdisdocVuQFywK+Jj5VyTBv3GbK9iO/9VG
         Afhkz+QuOdr4XbVyKfLAYMfcQZVlrviBRKwxy0Cn0oR3nB31+VCRojVSHrdeowbGfXq8
         VrIaCs/ESrcYpmht//7AjacJ49xuh/QCr/boloKUW57k/TCt6/kTtm9yVM36pqM3G/dQ
         sIIA==
X-Forwarded-Encrypted: i=1; AL+hErFPbysd5rBBd60C9Ft03agPLtELHd48Rm/Dk1/+/s/djFpNFXFG/7do4MBqjd0hhtyGo/JJc9I=@vger.kernel.org
X-Gm-Message-State: AB4q+uGpI+qCB+1wskq49tIL1ajKUSjkkyA3Syrh1zDVgWM60coWYTpu
	5O/Hcr0F0NMTuwooUF916WJY6W1IOdWJBxuWGY5qf3tDG1Uas6ZfWUQ1wQ+4EZsGdz08GCvLFb6
	I4+fLLFvF3zruIpvcw0YQwtJKCWV+pjeGLxwWJmZKGcirLB8fGDj19u7H83j8yYVs9cQcA8bLSA
	==
X-Gm-Gg: AZFdTZekNzoVXpggHQOssS30jz2fzuhtujRoXZirF92xnDQhChL+N3UxdOb/0//1ejy
	pdPj68bHx0fCm9t6eXh/MWvU9Aquj+gsK5ROaww4Y6BpdzKH6bQ4AhEJ4qLFKEqQvW7yOHA8/Yu
	Vu5EtJCrQ/e8IdiGBYq4eEOyUbsKEK226pvaEi4KL52cecy6Ee4rBQKo55k47IApywmIwgtE5Sa
	7pLlSCo0E/pNxQTDulYpT/Jvtlj4F35BLp4TfvzcRQwgFdVDlhA/BAr7QqWkvWwfVmZydQDEag2
	idtjftUeij93AKVkko8yMMWk5Q5WgnK9JRhMfd2rtLRJ0DDY6IFc0abgr8Z/bQV5OxZGKmtozfx
	djzfkQ4JgPliCzR4eUN1C6H5296cEA5pp6UbfW5iuLRfAzPR/4li0d1A4IJDw+DlR5VGR6bdM16
	E7tSt+edQUqdmLY7jbxxcwZRO5syYVxoki2CVkzqbURzNVupyeEFI6FqtMUX08eDNqdNpFCp8nM
	ALRKTH4yaUYXus+EvA30hUGAImbfwensXSOkCb9GxITdKX6JnLRlDxqZ89ffg+PQdHg798O2PLa
	PDCqtL/RYA==
X-Received: by 2002:a17:90b:2807:b0:3b9:8f5a:9b2a with SMTP id 98e67ed59e1d1-3bbbaf8b614mr35092410a91.1.1798633289536;
        Wed, 30 Dec 2026 04:21:29 -0800 (PST)
X-Received: by 2002:a17:90b:2807:b0:3b9:8f5a:9b2a with SMTP id 98e67ed59e1d1-3bbbaf8b614mr35092369a91.1.1798633289093;
        Wed, 30 Dec 2026 04:21:29 -0800 (PST)
Received: from localhost (2001-b011-2008-0239-9eea-6db7-f2f0-74b1.dynamic-ip6.hinet.net. [2001:b011:2008:239:9eea:6db7:f2f0:74b1])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc919094a3sm16973701a91.2.2026.12.30.04.21.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 04:21:28 -0800 (PST)
Date: Wed, 30 Dec 2026 20:21:27 +0800
From: ChunAn Wu <an.wu@canonical.com>
To: "Ruinskiy, Dima" <dima.ruinskiy@intel.com>
Cc: Tony Nguyen <anthony.l.nguyen@intel.com>,
	Przemek Kitszel <przemyslaw.kitszel@intel.com>,
	intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org,
	Chia-Lin Kao <acelan.kao@canonical.com>,
	Jacob Keller <jacob.e.keller@intel.com>,
	Alexander Lobakin <aleksander.lobakin@intel.com>,
	Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH iwl-net v2] e1000e: add more Dell Pro systems to disable
 K1 list
Message-ID: <azT3R2ds2TnprzOR@an-XPS-15-9520>
References: <20261230083323.2324323-1-an.wu@canonical.com>
 <87c3be0c-ef2a-4b0e-a7a1-b14fdae4a5f2@intel.com>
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
In-Reply-To: <87c3be0c-ef2a-4b0e-a7a1-b14fdae4a5f2@intel.com>

Hi Dima
    Thank you for your information. I will give it a try and 
get back to you ASAP.

BR
    An
