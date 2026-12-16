Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437827;
	b=jvHWoo4EmATpippyHGrKjhyFLQOLmdXh01fmydyk9ua0fIlc/7bxgwpw7RQJmcOK2PIM
	 lB3OUndOAwShBeib7OrR4PWMFkk/AIlI3RuDMqupUc69ApGK7usdSFj/TPOdAdldMMl6W
	 5ujbLrFh7/wb416+JvjimrSBefOcpldCjevgjbSMBmdJzkhK03Okg2/3pH39EzOaOEQQf
	 PI3UCNe/s2gjtEVcLh/u0UaziL5NX43WC8Ns9aI8h4hB5uPf2bowaTxydS4O6j4dhBwG8
	 Gsex8Qvs7amM6B4czb5EasUDVkuJfb27cJQiLSteKQ/IG/SySkAEtfsHhR4gMb8uLNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437827;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=6x4ikwCllDNyldxvQkIgTGirNgCcvrUHfRqTV73w7uI=;
	b=W5J3jf4/TL2QZoAZ7SQcy/vjR7lG5KjXyNTXewb0tJGLGkdGrQP//fylYlJatxH2DDdp
	 ph8lEAB/l8RJxGtnKfvu07B4xs0vH0elm80kXGIArH7qcIFkxi104xckRBIFsXSwTbCgO
	 1bbwJzcWhl3haFbQywAkDLKO1BRZa8WAx6anph4OilnAiktN7UnxehVOb2ArVxoX9y1SM
	 nY+1kK5MtqRXgPDJn+Ntdi3yDYqhEUjQNjlsicEBjT0at6nP91BHpELHDzZLLG/DcF0P7
	 ZOrruFCKoQTmaAOFR0AenG5pp6fFQVEveIcxduv17AC/05UifsLQqDvPwBo6yGGwT7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="F8/5ocpN";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A614606A31D;
	Wed, 16 Dec 2026 16:17:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=F8/5ocpN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B3BCF1F01562;
	Wed, 16 Dec 2026 16:17:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797437827;
	bh=6x4ikwCllDNyldxvQkIgTGirNgCcvrUHfRqTV73w7uI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=F8/5ocpNVoflZB0RMs5Gf+56stkd+otCBQbLdQhEPPoiPkmdeN6VNqiLq/HbkPVBo
	 s7AZKeC47/EkCfAIlXAj8SZMC4s+HNippC6SqQ6zDETATNh6/0hkzvyqbrJ97RFc8x
	 e6qYRB9Oy594+sFcm7vpueFyF3CsbP683f7xjXj8=
Date: Wed, 16 Dec 2026 17:13:27 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: DRIF ABDELMALEK MOHAMED SAID <drifabdelmalekmohamedsaid@gmail.com>
Cc: linux-media@vger.kernel.org, stable@vger.kernel.org,
	syzbot@syzkaller.appspotmail.com, linuxtv-commits@linuxtv.org
Subject: Re: [media.git/next] media: em28xx: fix v4l2 use-after-free after
 failed init
Message-ID: <2026121619-stick-shortcut-ebdc@gregkh>
References: <E1xSLiR-0003Hc-1M@linuxtv.org>
 <CA+xk8n-vdF6c7ozP=oXsJaMjvN4L45gtkW=vvuVrcYw1WSbMow@mail.gmail.com>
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
In-Reply-To: <CA+xk8n-vdF6c7ozP=oXsJaMjvN4L45gtkW=vvuVrcYw1WSbMow@mail.gmail.com>

On Wed, Dec 16, 2026 at 05:04:27PM +0100, DRIF ABDELMALEK MOHAMED SAID wrote:
> cc: stable@vger.kernel.org
> 

<formletter>

This is not the correct way to submit patches for inclusion in the
stable kernel tree.  Please read:
    https://www.kernel.org/doc/html/latest/process/stable-kernel-rules.html
for how to do this properly.

</formletter>
