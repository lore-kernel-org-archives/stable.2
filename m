Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=78.133.224.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797289127;
	b=oOKBKmcymbdBFCxyYt2odK3uPolvI7X/q2fypiRb5gjlxoK0SBAHRAuxmOILPxAY2C7U
	 OTT9fSPUuwtbCPILjP/ChCTEgK0CFAsl7jyuPdFxuMadricjFrSxfk8br3bvpvOwTTlFC
	 lGDDAaB2VvVpPHvWw1OORphSp5IhvJrf4rzPFcMHApNden33ot5Cr8qw9zlop2wTr+oYs
	 qI2gsZ/IW/+Tbrcm1oWahZDxQcpWf+K9f2PMYla4Ql6zKrmbW7ffwdzeJvNcf4TWRpQmc
	 KJayzsxKbfCNsdWZHu0/VDKJGIjo7QQw3Kz52j+6jvmKy2CXxg5myx5zU+57Cnvglkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797289127;
	h=DMARC-Filter:Received:Received:Date:From:To:cc:Subject:In-Reply-To:
	 Message-ID:References:User-Agent:MIME-Version:Content-Type;
	bh=0+u0J0e9WD6XOPD254Lepc5iJSgIk4kMdyApmyQuqAQ=;
	b=KE5WuNDrNauCL8I9eHNSkv346YyTbMvXGvWdIKKRVP4eDQdzfNjeiwRspV9zvMTeYX36
	 cfqdNASuErjRkUF8u7+HYnGlsyObudRIbiz8DZoKfiKjZ7ogJBbg9mry/lmV5XSQBCnDA
	 ocuEfrwyFNn3Cm3u9pfSzA5M6EobW1lTlyePVV67+u3NMJuJCdt6jN9fXsQ32SGBeJVzh
	 UQ60PrbW9e/nE4vHlZy4+1bkM7iGGZFUOgmH27Kj8esiy1aLalLp/B9+hjSOZbTh7XO6q
	 a9Anr8v7AX0ZuAVzZw8Kki2EKo9gWi9HGvYC2wEkg89DCUu3fOoa+vyPJ8+PhPQvbhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=orcam.me.uk;
	spf=none smtp.mailfrom=orcam.me.uk;
	arc=none smtp.remote-ip=78.133.224.34
Received: from angie.orcam.me.uk (angie.orcam.me.uk [78.133.224.34])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4B6B4606A31D;
	Mon, 14 Dec 2026 22:58:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B6B4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=orcam.me.uk
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=orcam.me.uk
Received: by angie.orcam.me.uk (Postfix, from userid 500)
	id 4BB1892009C; Mon, 14 Dec 2026 23:58:44 +0100 (CET)
Received: from localhost (localhost [127.0.0.1])
	by angie.orcam.me.uk (Postfix) with ESMTP id 4468792009B;
	Mon, 14 Dec 2026 22:58:44 +0000 (GMT)
Date: Mon, 14 Dec 2026 22:58:44 +0000 (GMT)
From: "Maciej W. Rozycki" <macro@orcam.me.uk>
To: Andrew Lunn <andrew@lunn.ch>
cc: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>, Andrew Lunn <andrew+netdev@lunn.ch>, 
    "David S . Miller" <davem@davemloft.net>, 
    Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, 
    Paolo Abeni <pabeni@redhat.com>, netdev@vger.kernel.org, 
    stable@vger.kernel.org
Subject: Re: [PATCH net] FDDI: defza: Initialise ring_rmc_tx_size before
 requesting the IRQ
In-Reply-To: <7a8377d9-41c3-427b-8020-d0c9bce2b334@lunn.ch>
Message-ID: <alpine.DEB.2.21.2612142241410.3365@angie.orcam.me.uk>
References: <20261212044326.2938711-1-yuanfuxie@stu.pku.edu.cn> <7a8377d9-41c3-427b-8020-d0c9bce2b334@lunn.ch>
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

On Mon, 14 Dec 2026, Andrew Lunn wrote:

> > Fixes: 61414f5ec983 ("FDDI: defza: Add support for DEC FDDIcontroller 700 TURBOchannel adapter")
> > Cc: stable@vger.kernel.org
> 
> When did you last see an FDDI controller? Was it in a museum?

 I'm fairly sure it's still in use in military and scientific deployments, 
I had reports from users over the years switching to Linux from whatever 
legacy control systems they used to use for their dedicated equipment 
wired over FDDI.  I have my intranet LAN all on FDDI, rock-solid, except 
for power supplies for some networking equipment that I had to rework due 
to ageing parts (but that's the case with any SMPS gear there's no drop-in 
modern replacement for).

> Please do not submit any patches for -net, and stable in general,
> unless you have a bug report from somebody who has reported it. And
> consider if it is worth wasting Maintainer time for museum hardware.

 FAOD I'm fine handling this stuff as long as it addresses a real issue.

 (Of course the submitter may have had no clue in this case, but please 
consider this my maintainer's stance on future FDDI driver submissions.)

  Maciej
