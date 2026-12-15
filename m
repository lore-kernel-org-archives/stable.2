Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=78.133.224.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797337149;
	b=bF/pXcNQ77JCFeuw9jcKSMRMslYI4gVgxEwZZuqBwC3LCIp3IFzO1cj2dNM+SACEWoWa
	 Wigbbd7XP7SNOWNAi6wPdgpDL0YgvVHABAq1KaZi6Y/uAFP1vsErrDtBxj/wBa/nw4XBh
	 dXl1x++ysFyHYJNiFODMr2a2Cbssrx3HYXKsXmK7r+Shw+lQqbCCP+bEQYStoI8YggHzQ
	 KudwRyrAV+oa2VzvbiqOQF7grVaRcLurG/9Hl4Ecd6xwV8+EI95cJJw8+FCP5ZeVUcmQu
	 SB6uYSnQBsGKIWbMikdGd1P0XJc9+OZQ6jlk5RQ6mf937MXSlNTP7escf0O4/R5+p8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797337149;
	h=DMARC-Filter:Received:Received:Date:From:To:cc:Subject:In-Reply-To:
	 Message-ID:References:User-Agent:MIME-Version:Content-Type;
	bh=UrjZgu8IR1o+gaCmhJN5NylYiyWbyBSkKe1jdMESgrc=;
	b=LwEHTUBFXkSsMZrA6qa6tuOyC9n6d72qs3HuUggKewjoL+RYoLDeq7V8fLwT0vJ/O2Y+
	 aX80NoRuDxnFZeCE7Hbq700Q75CAc8pGc9HIBkpC3jbSUEQEWPbvxVDrRD6S0ZTVq/LR1
	 F1cxn1Hih1jVEAj5Eo/0s7oLCXvreDlIwPs7PoigOv5aejmGZ6qKo4J5K/+FWv0cwWfsq
	 1V6riP0Z96sCXvEaxHep1oMhqPkwXMqY1ZJScQ4/dPInDMzlXi271v5lve6jIcLsXw4Cu
	 8VpfqCZZc9w5tUEj+SUauPaYV0vEgKfI0waGwN9xoyw/SZN4AwFc42H/ulWUgzcRFNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=orcam.me.uk;
	spf=none smtp.mailfrom=orcam.me.uk;
	arc=none smtp.remote-ip=78.133.224.34
Received: from angie.orcam.me.uk (angie.orcam.me.uk [78.133.224.34])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 12000606A31D;
	Tue, 15 Dec 2026 12:19:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12000606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=orcam.me.uk
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=orcam.me.uk
Received: by angie.orcam.me.uk (Postfix, from userid 500)
	id CD46792009C; Tue, 15 Dec 2026 13:18:59 +0100 (CET)
Received: from localhost (localhost [127.0.0.1])
	by angie.orcam.me.uk (Postfix) with ESMTP id C9A5E92009B;
	Tue, 15 Dec 2026 12:18:59 +0000 (GMT)
Date: Tue, 15 Dec 2026 12:18:59 +0000 (GMT)
From: "Maciej W. Rozycki" <macro@orcam.me.uk>
To: Andrew Lunn <andrew@lunn.ch>
cc: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>, Andrew Lunn <andrew+netdev@lunn.ch>, 
    "David S . Miller" <davem@davemloft.net>, 
    Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, 
    Paolo Abeni <pabeni@redhat.com>, netdev@vger.kernel.org, 
    stable@vger.kernel.org
Subject: Re: [PATCH net] FDDI: defza: Initialise ring_rmc_tx_size before
 requesting the IRQ
In-Reply-To: <70bfa920-c0b3-4524-97ef-93ddbc01dc51@lunn.ch>
Message-ID: <alpine.DEB.2.21.2612151156140.3365@angie.orcam.me.uk>
References: <20261212044326.2938711-1-yuanfuxie@stu.pku.edu.cn> <7a8377d9-41c3-427b-8020-d0c9bce2b334@lunn.ch> <alpine.DEB.2.21.2612142241410.3365@angie.orcam.me.uk> <70bfa920-c0b3-4524-97ef-93ddbc01dc51@lunn.ch>
User-Agent: Alpine 2.21 (DEB 202 2017-01-01)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII

On Tue, 15 Dec 2026, Andrew Lunn wrote:

> >  (Of course the submitter may have had no clue in this case, but please 
> > consider this my maintainer's stance on future FDDI driver submissions.)
> 
> O.K, does it bother you? Have you seen this issue? If you would like
> it in stable, please add an Reviewed-by, an Acked-by, or better still,
> a Tested-by.

 This has been meant as my general statement on the FDDI bits.  I've NAK'd 
the patch itself already.

> I will say you are a bit of an exception. 99% of these LLM drive by
> patches nobody cares about. It is great somebody does actually care
> about one.

 I'd be happy about it if it was correct.

  Maciej
