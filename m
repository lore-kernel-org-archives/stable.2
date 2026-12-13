Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=51.159.188.251
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797196530;
	b=DgwLj5hJ7rpwHFo5gMzpGavp7aUXdePA9nSMVqF3IErRGdPRAlR+/E6Uf+sO2W9YZLDA
	 8ryrJyvuuUVLcObSjwDzjwyIbXQR20E5d7hag/zlvFdPZ56SsMyySSZM8KF1GdMkEIARd
	 XWqkIHVblkODTbTuMXNUILFbJqyYlhQapPF1NOvjcPlhk3Dks03xhU64q3ypG4nnU7boA
	 3F/OD2LoOTJ0fQi6ativHYpYJjXu1NQ3ZtYuHIlU3/UaxluwRZ3eXb7sBam+qIoiLkDJN
	 DQkceKRccHqChtrQrCW/LeRGnf72LgF9KBs0swPA0f92YAtvwb5NiOU9G9uERq1iLSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797196530;
	h=DMARC-Filter:DKIM-Signature:Received:MIME-Version:Date:From:To:Cc:
	 Subject:In-Reply-To:References:User-Agent:Message-ID:X-Sender:
	 Content-Type:Content-Transfer-Encoding:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-Get-Message-Sender-Via:
	 X-Authenticated-Sender:X-Source:X-Source-Args:X-Source-Dir;
	bh=uyfAf0oRwFeF21x9g/5CF3r6iV8Hr2pdNNqcJwSD2og=;
	b=CYyKB3BIYGh8ijRU/BdkrUAHQ/UraARanYz3brQ/oS35yePId/kcXv0P3T4WrqASrhIx
	 cAP78CvyUGd+mOKXfDO8f1Z1dTESUcv0jFnLGdYnMOYWA3ohpcjBZNtA4lSAM35F40QWF
	 3uD54dnI/M/YQmxiIxvGaaT1+fvwc2lWTbsDS1VjkuauKFX519pZNnjoyf0vKElXjIaxD
	 KctUvxTUDVnNlx3OKw7LHJZgMm0/+L39IWiyw9uyXeEkqiZ6cYq1KiPl3tFQPdYEl0R2Y
	 k8Xz4zsEw2IyQxKy+XsHutzbTyxhB/Jt6QceOAZFX1/GS1iCKlBm7MG3gNc2uFQ4wfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.cyber.gouv.fr;
	spf=pass smtp.mailfrom=oss.cyber.gouv.fr;
	dkim=pass header.d=oss.cyber.gouv.fr header.i=@oss.cyber.gouv.fr header.a=rsa-sha256 header.s=default header.b=r7yC0KPg;
	arc=none smtp.remote-ip=51.159.188.251
Received: from oss.cyber.gouv.fr (oss.cyber.gouv.fr [51.159.188.251])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37D87606A682;
	Sun, 13 Dec 2026 21:15:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37D87606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.cyber.gouv.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.cyber.gouv.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oss.cyber.gouv.fr header.i=@oss.cyber.gouv.fr header.a=rsa-sha256 header.s=default header.b=r7yC0KPg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=oss.cyber.gouv.fr; s=default; h=Content-Transfer-Encoding:Content-Type:
	Message-ID:References:In-Reply-To:Subject:Cc:To:From:Date:MIME-Version:
	Reply-To:Sender:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID;
	bh=uyfAf0oRwFeF21x9g/5CF3r6iV8Hr2pdNNqcJwSD2og=; b=r7yC0KPgV0rBjhdS1DK6sjgEo2
	UL/HGkuYor6kOzK8UoARSSBsqMzp6SbTMAw+AwwYRI80AMC8B+iqHIb01LenvE9WG9FQrOYRyxPmf
	J7tV7b2Lmwt5Ejn2wZqBLHq03oeTsICeEePNlEqGXjOv5O/ikvOfIt9qcNt/DL97mB64AltwC8af+
	D8OApCkoZlrJg7Uh52Mme9iGyW7GiJw2YvW++GYplDg4Ub7jHPD0Kk4RnTS+ozJfEtxeV+qax3cdx
	3X/Ounf1I5s+UV67wkAe2NkxM2QRm/JSWgv3SW8Qo82rrMrK0oM7hjkAR42XvMZRbwLUoZaaI/T7P
	cQIVyngg==;
Received: from [::1] (port=54702 helo=pf-012.whm.fr-par.scw.cloud)
	by pf-012.whm.fr-par.scw.cloud with esmtpa (Exim 4.100.3)
	(envelope-from <jeremy.jean@oss.cyber.gouv.fr>)
	id 1xcqum-0000000C0R6-2WsX;
	Sun, 13 Dec 2026 22:15:28 +0100
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 22:15:28 +0100
From: =?UTF-8?Q?J=C3=A9r=C3=A9my_Jean?= <jeremy.jean@oss.cyber.gouv.fr>
To: netdev-bot+sinfo@kernel.org
Cc: Eric Dumazet <edumazet@kernel.org>, Neal Cardwell
 <ncardwell@google.com>, Kuniyuki Iwashima <kuniyu@google.com>, "David S.
 Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
 <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, Simon Horman
 <horms@kernel.org>, netdev@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH net] tcp: fix MD5 and AO payload hashing for frag_list
 skbs
In-Reply-To: <179719638539.3294.5093089961492039034@kernel.org>
References: <20261213210632.140056-2-Jeremy.Jean@oss.cyber.gouv.fr>
 <179719638539.3294.5093089961492039034@kernel.org>
User-Agent: Roundcube Webmail/1.7.7
Message-ID: <a143ce8d3ae45b11a43d2701b145eb20@oss.cyber.gouv.fr>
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

On 2026-12-13 22:13, netdev-bot+sinfo@kernel.org wrote:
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

* discovered using code inspection assisted by a LLM
* verified with a local reproducer.
