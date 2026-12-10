Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.125.188.122
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796884066;
	b=BEN2yAP/yRSJY2fA132xeI+CSCSExVyRbJoNWDEyMhIzwk+zOR01y+1ctXOx76R3ZBj1
	 soMAe6zLbiWzUBx7Nwxjpw//G3d33bQJzqvHxb3xEfYk8liIt1eiRXWAlkOjFTw4iRD1d
	 mogkYbIwWP3yyUw45Yq7O+H5VAYza7M7S4yPcrFwoGcYh9Gv3guBQ+zXeZqvlaSbYnC0B
	 /tnNA+Cj2luM/1tR8BDXozv6DM1wa5RwhKYvuyEaXGIES7nLaaP64D+vVzY54TSUJdw6/
	 M2q6MrXMK1ek3BWKQ0T81braUmQNmThq9cC4cC0iUbw0ME7PDa7FsF+a0cXvDDtbFmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796884066;
	h=DMARC-Filter:Received:DKIM-Signature:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=cBEUXV1a1ZbGti3nGGD9cZFsPetA9ljXxUmd29/XlmI=;
	b=0z6iSPY+QuhNBmeKVY2Q1Q2EfSCcw2hXon2NAy3mKBRzXxBCHp/5kD0JZqukD2DSfbsv
	 +1xq0M3Mv5vqjtsppAu7dcy5q6V5Q/VR28V+oKvpXZhocOC+dGd9YgSvr9MTbZvFjQMzC
	 wl0wOlF+OOxido+ORqYprYOuJB/BPOhW75ZPXyOOit7X55qYE2+SyXAKW9RIY8GknI4RS
	 XsHmMdvdC/uXu9FpM93eyz7LXouUVfGg8gKTgc4ODiFz8ESzKn2f2FXyeTkLiSc8mHa8U
	 A3be8NWJwfdGpyUCJ5kfLLjf2xLPjHDm3mNR/NaXiQWJTaXKGTBnAIBEAhjj32Z7OWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=canonical.com;
	spf=pass smtp.mailfrom=canonical.com;
	dkim=pass header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=WYBrzQ7A;
	arc=none smtp.remote-ip=185.125.188.122
Received: from smtp-relay-internal-0.canonical.com (smtp-relay-internal-0.canonical.com [185.125.188.122])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FC25606A31D
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 06:27:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FC25606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=canonical.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=canonical.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=WYBrzQ7A
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-relay-internal-0.canonical.com (Postfix) with ESMTPS id 5D9BD3FE3E
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 06:27:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
	s=20251003; t=1796884058;
	bh=cBEUXV1a1ZbGti3nGGD9cZFsPetA9ljXxUmd29/XlmI=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:In-Reply-To;
	b=WYBrzQ7A5gTCcvxZR5QehWJEY0soLkWmCSax6ys+bc86i7ZKP3YqS2CPHn/uEkehL
	 PjBnh+mrgeS6Y8tgfARF6pW9HNY83aXxmK/mAj3Tdg84kvZ4GZo35jWJWPV/1LOnkI
	 XYGj/WGeoKm+vZChW46VgODagQEfIMxI/Tl3B2LU75Ur9woJm1pwugMfZqvlqbaQyd
	 3V+FyO3H5lm+qqlmy9ywZL1kWInS0qp1DJ2yvUEsRn353ycYPR03Kbn7/jaJnEIHTe
	 8pbDE7ZSO2STLtqIm1TvDuXi4oQzQN7ecVQKEwsfwPqkLAtsdLPE0RoLDrkZaMSHuj
	 wDy7DVtWb4ZB2BxRbw4mng1GAeYQFx2Tgqm3yb8kwEVkewv47nkikH8v1MAQ/KpE1L
	 2E3I54MP8+4juJ0g6lHGOJ/zvBlUDvvgvVobqXpsxPfMkAgvb5N3T7JKC4R8bwgvBA
	 oft7HFI+Bh4RtozOHUtTJ7ULeOWpNTL1GF7E5lE9aIfBUfBZJmeafUoPe9KCmbGr0h
	 vBc8JefNVf+pAcUmOk82kPkRMbgAA/yeFUP0HC0zSBZWzldcfSxiIXJftKtopVlJFB
	 MyqxEqpCdwciQWVjqCw/773Gz66ivD+4uYzYNUcDfZh7m8E+D17kakBkpjqRzQgvR/
	 zsrXRZc4GXOVxWgOzCyLIQaE=
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b4748e93b0so315053a91.3
        for <stable@vger.kernel.org>; Wed, 09 Dec 2026 22:27:38 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796884056; x=1797488856;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cBEUXV1a1ZbGti3nGGD9cZFsPetA9ljXxUmd29/XlmI=;
        b=pnO6UY1z4f/ia08sc4nFiewj00zcIEuYaQ/AlMkbn7FxR3GmGuXnaznDiteq3HNIcI
         Ds1bxGg1mrvwxcHdZJXKkpqY+kMM8yJZx1SOjub1UbXo1s1JhGHSlnEWsIYoLcoaIbqc
         jhwfJcTif6KTGyVxx3oCLU0VG0yQ53RSzSvsN4WAOXvxxUy+GEwwE44tPycK7uYSaGza
         kdL6cOQfd9/6dXvHZY1E1rOWUd1ZNR+q+kzw+lriqS9Cn9MPMXCk7kIwDtFk5rdtVYks
         dTt0Si8lLAVzBY/HibIP568RJ1x+oLzL3b16eE8NakkaUKEBMElQTqz+D+Zpp8ChedvA
         Yx6Q==
X-Forwarded-Encrypted: i=1; AL+hErHjsYjj4hIzKfdoL76FDVEGO8iklU60FOIxCeNZcz6Z+TGteHXitgQHBXKtpw6BRtf8p/m3Krg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHop970m6wxTY0kTnCiBNrmI8jf4uEI4l2LL3ps1wckcQ/OBDye
	wBgolEoJ04+9AW/UxQodaPuf3h+3R5Gajhlc47TzlSfRDQmN7yRXLxMV5x+G2bQId0OxHtP0h1V
	uHnrIcwNiaEh0eQ8VYqs82iAqmj3B3qv/zFxmqH4x6z+5YvVfSH7zRVR7gdvkIDdo02bDB9UI4w
	==
X-Gm-Gg: AZFdTZePoVIdKeu69LydFsulFSg9KvdfGfwLKQWvZQVo7tZV0r1Mwl94fhgmN88Fow2
	ZL/Z+MbNJN3mjR0dMUcKmHTNNR3r51g+liFN0r4ZVMdRRpRRZxgARAM8jGlOJdk7uswV9+P1TbN
	iJlqV1gE6oQgSgWJNRhIL/AqPfxq7P58CjmX6JZ0mlPBODnUQEWIPQkbt9+9MmPpijR8xqiy5ug
	t7wFCLr74VNS4SEmz4Qb1fyMcEI8OQlfXIXH4fXgz7wH4LwHHV+u8VAhiGgqa0fRZufFuXKxIv+
	9YZ5JVBDvQOVYrTOgNMNNoL3NvXt3BwGYexC2EwHlISWBq+U/DCHVfsGN1nZpk5skshxj/pLNbK
	0KT6MLuiQyZ7S9qth3/StP6GwYoCRBFYJuwvDPsqbRqC4UaeoqKSJvl+QRHJWCCMoOUyJpv+9es
	9WVp+HT/ZZhldrDKLe+m0W1mP2/mPVUjOgQ1nouTOFbocaGpuwPX5gejAsFCpFbLqKfgQA5C7BP
	Odi6YS4Tw2gVVYoYG7AJR7lhB1vDk1CtwTBKaCoNado3EOJ3aK/4Wkzp6U/GeAJrsTI0ks/b6Y8
X-Received: by 2002:a17:90b:2d50:b0:3ab:a188:b898 with SMTP id 98e67ed59e1d1-3b8703c8749mr8104211a91.2.1796884056514;
        Wed, 09 Dec 2026 22:27:36 -0800 (PST)
X-Received: by 2002:a17:90b:2d50:b0:3ab:a188:b898 with SMTP id 98e67ed59e1d1-3b8703c8749mr8104174a91.2.1796884056074;
        Wed, 09 Dec 2026 22:27:36 -0800 (PST)
Received: from localhost (2001-b011-2008-63d2-e2ad-839c-8d60-1b1f.dynamic-ip6.hinet.net. [2001:b011:2008:63d2:e2ad:839c:8d60:1b1f])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89d35858asm2385368a91.4.2026.12.09.22.27.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 22:27:35 -0800 (PST)
Date: Thu, 10 Dec 2026 14:27:34 +0800
From: ChunAn Wu <an.wu@canonical.com>
To: "Ruinskiy, Dima" <dima.ruinskiy@intel.com>, pmenzel@molgen.mpg.de
Cc: anthony.l.nguyen@intel.com, przemyslaw.kitszel@intel.com,
	andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
	kuba@kernel.org, pabeni@redhat.com,
	intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH iwl-net v2] e1000e: add Dell Pro 14 systems to disable K1
 list
Message-ID: <axpGVq35DvkwNkBw@an-XPS-15-9520>
References: <20261209011831.445883-1-an.wu@canonical.com>
 <772a18fb-ba5f-4929-bf30-29f1d15218bb@intel.com>
 <axkOu5fb0pSnve7K@an-XPS-15-9520>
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
In-Reply-To: <axkOu5fb0pSnve7K@an-XPS-15-9520>

Hi Dima, Paul
With the patches you provided, I got postive results from all affected platforms.
I think we can drop this patch.
Thank you for your patience and review.

BR
  An
