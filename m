Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=51.159.188.251
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797197829;
	b=CJvo0ADhTGXAOf2eEUZMyMyHNUf+aMcbjF9CziPobxO4voUkYaivcSH4jDQW4z6DkWRD
	 7JIcbwcPlHUed84/gz8DxHoHmFn9wFEjiDRU+9wl2xHDZHT89qIH2lbJxwMI/73/eAtuW
	 Y30QfOg56tk6u4t3fRv2iQ/BpkGwel68JPPT5Je8BNQLnNwAXIYgEXnXO9HqwkHCerB4v
	 HK7yciJ8rU32NH9hwwCu/G5R1v9QE8H+MmTRZTlThIFTjA695e764xqsjmaSGmYt9a3kd
	 8eNK4IPBeyARSa4DglpcApkv0CiL/SHyuFVwozTE5kBogEQ0dzVFgaUJtsRF336RpHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797197829;
	h=DMARC-Filter:DKIM-Signature:Received:MIME-Version:Date:From:To:Cc:
	 Subject:In-Reply-To:References:User-Agent:Message-ID:X-Sender:
	 Content-Type:Content-Transfer-Encoding:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-Get-Message-Sender-Via:
	 X-Authenticated-Sender:X-Source:X-Source-Args:X-Source-Dir;
	bh=HT8wOTX2qOriIiMBmwtaXMRWGSEB7uJ4LeRnUJcfetA=;
	b=pshLkFncgR50VDur/koRdSTcrgyrqbqIupp85skWrD1u4EoPJTU3YCFMWueYyg7xOjJZ
	 SzK43HskHfWis5NMhJXuIjd5bNhR6hciPwRmdS7J/AyV1TLIu2JxIRXg3tHUhUAIDY4uf
	 PB3sXmGvz00gM7BwsPPKBZ7dCDCPVwOnSpehFZIu6OLxUY5e4HNUcJrW/l57mXyJa0qhN
	 H8YTG4wKa2m5eHvBSbycd+FvMWb473BxYsqUvFqJlpfaF48phPRV/qX/3CBftF8nv9ZC4
	 wl/iywzu65bhuKRDtEBhhDYtn3fDMwHn/gL9YC1F6Zrqe52wiqXJB68r64bZScrrJYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.cyber.gouv.fr;
	spf=pass smtp.mailfrom=oss.cyber.gouv.fr;
	dkim=pass header.d=oss.cyber.gouv.fr header.i=@oss.cyber.gouv.fr header.a=rsa-sha256 header.s=default header.b=J8B5hsqD;
	arc=none smtp.remote-ip=51.159.188.251
Received: from oss.cyber.gouv.fr (oss.cyber.gouv.fr [51.159.188.251])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB0CC606A31D;
	Sun, 13 Dec 2026 21:37:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB0CC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.cyber.gouv.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.cyber.gouv.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oss.cyber.gouv.fr header.i=@oss.cyber.gouv.fr header.a=rsa-sha256 header.s=default header.b=J8B5hsqD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=oss.cyber.gouv.fr; s=default; h=Content-Transfer-Encoding:Content-Type:
	Message-ID:References:In-Reply-To:Subject:Cc:To:From:Date:MIME-Version:
	Reply-To:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID;
	bh=HT8wOTX2qOriIiMBmwtaXMRWGSEB7uJ4LeRnUJcfetA=; b=J8B5hsqDh0YQMEPTkKQqh30wPa
	toimsIwydzhKv7ckz8jQZ4oOmj1YwpkrG7p2SBoFQ+bbnfTL60DnnVqR+piZYz0pMmBopcrwF4YK0
	/91uFqX9rZ5q3acgfrFBnWuwlIoUsjawq9uEWNlQi5kNdZFxUX66R+V7uY2cvvkWuSeY4dovw/lvn
	YVUSw0YsO4bGaSN9SCRyfH5faU7b+jpodLPMC5iaTHbh0e2u03Voztt0tPUVoAgSVQi9+u5utn/iA
	KgAOUCA7I6Hdr0pZ+pO9VjH7SYkAQ90epopSBsxS3G/X1Y1TPfn14+X46AqawSm/77cZqwKS+dMta
	usP0jspA==;
Received: from [::1] (port=47126 helo=pf-012.whm.fr-par.scw.cloud)
	by pf-012.whm.fr-par.scw.cloud with esmtpa (Exim 4.100.3)
	(envelope-from <jeremy.jean@oss.cyber.gouv.fr>)
	id 1xcrFi-0000000CV2h-36JC;
	Sun, 13 Dec 2026 22:37:06 +0100
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 22:37:06 +0100
From: =?UTF-8?Q?J=C3=A9r=C3=A9my_Jean?= <jeremy.jean@oss.cyber.gouv.fr>
To: netdev-bot+sinfo@kernel.org
Cc: Jon Maloy <jmaloy@redhat.com>, Tung Quang Nguyen
 <tung.quang.nguyen@est.tech>, "David S. Miller" <davem@davemloft.net>, Eric
 Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
 <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, Simon Horman
 <horms@kernel.org>, netdev@vger.kernel.org,
 tipc-discussion@lists.sourceforge.net, stable@vger.kernel.org
Subject: Re: [PATCH net] tipc: reject plaintext packets while crypto is active
In-Reply-To: <179719758543.3294.16153675523286468236@kernel.org>
References: <20261213211923.160233-2-Jeremy.Jean@oss.cyber.gouv.fr>
 <179719758543.3294.16153675523286468236@kernel.org>
User-Agent: Roundcube Webmail/1.7.7
Message-ID: <bae565470e0365e6abde72bd4481a401@oss.cyber.gouv.fr>
X-Sender: jeremy.jean@oss.cyber.gouv.fr
Content-Type: text/plain; charset=US-ASCII;
 format=flowed
Content-Transfer-Encoding: 7bit
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - pf-012.whm.fr-par.scw.cloud
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - oss.cyber.gouv.fr
X-Get-Message-Sender-Via: pf-012.whm.fr-par.scw.cloud: authenticated_id: jeremy.jean@oss.cyber.gouv.fr
X-Authenticated-Sender: pf-012.whm.fr-par.scw.cloud: jeremy.jean@oss.cyber.gouv.fr
X-Source: 
X-Source-Args: 
X-Source-Dir: 

On 2026-12-13 22:33, netdev-bot+sinfo@kernel.org wrote:
> Hi!
> 
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
> 
>  - How the issue was discovered, e.g. hit in production, hit during
>    development, syzbot report, manual code inspection, LLM or static
>    analysis tool scan.
> 
>  - Whether the issue was actually triggered, or is only theoretical
>    (e.g. found by LLM and not proven at runtime). If it was triggered
>    please include the symptoms, like the stack trace or kernel 
> messages.
> 
> Please do not repost the series just to address the above. Instead,
> reply to this email with the missing information, so that reviewers
> can take it into account.
> 
> *IMPORTANT*: If you do repost (for other reasons) - please include
> the relevant info in the cover letter or commit messages.

* Discovered using code inspection assisted by a LLM
* Triggered locally with a reproducer.
