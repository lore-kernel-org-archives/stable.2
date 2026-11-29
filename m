Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795954929;
	b=KGNXM/xifBu8JC3ItHu/r13y84czthfuaoXPd5mJGj6U8XFssmxlgfensNxw4he3va8e
	 QC2hCo2zEXeTamFeD0UAUUjPBXxgEbMImq06wNTXZ63dbArlS8RgK6gJ9ewdYZN+jsmh6
	 KRtKb5K/dnGuHMkKulzTTZBBr45AClbGA+bUoGc7O/wGy2+B//ulZT0yl/Lihlm0COqIp
	 MMHcj9D87UEgfQ0iOufigFGCE17adlOuBDO4djOWV1QxPVl7GYWZ0w+2X7WXUSffgHJRd
	 /GvK8KFVL574jJcpYWB+E7guFulnwBdDQ+7T+Szaz2MPX9sr/Sl9trDArGOGTgqwc2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795954929;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=CyCEnAm1uh9szNfKFO4HUfAR+TMrK4V2DzZrk7nvRRg=;
	b=y65Ak2VObTj4ZdsURI3/GCo7xsfYJPta1B/vBzFVg5QY8858bWUiSLfcE9IIykwJ/xUT
	 +srL27hBe9w14QaLu+jEENBlITyKYVw+Us3i555ST/iSxNLF9bGOxLJ2sSVl4+qm+HJ/c
	 tnG+ZjMmlYK2EScQ/jinuxdbLjPeiC0VHZUnwHAw+mjG+Dg1dPOzOqcnLzZ+PZTJX7Qhi
	 acMB/BoXam/UF4Wmu+i7PSDT0tNfrKDWJhMWqdi7CQkriXlxRYCAy7zaFC85minjpEKUi
	 NguyTWhXwHcjYnSL5DdK+5WgUcBuLx4+JRMkEw0MGH/mx/a/ZSDIk2umg2XpkpYbbRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zz2+kBAv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EA20606A31C;
	Sun, 29 Nov 2026 12:22:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zz2+kBAv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 120F01F00897;
	Sun, 29 Nov 2026 12:22:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1795954928;
	bh=CyCEnAm1uh9szNfKFO4HUfAR+TMrK4V2DzZrk7nvRRg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=zz2+kBAvtge+ezSWuZbalV3ldjVylmWzzx6Ev5Q6pj6XSNt3fEHfDtYNOFqJYV5OF
	 POYeJtuPCXVAdGbakKPq02/v1+sNpm9R9+VPljF+upV6H7Duw6a0sdQtdOU+51ciB2
	 RsWR4QZiN904RUipGeJ+9aLGqeN4Ew9eBFxadE/o=
Date: Sun, 29 Nov 2026 13:22:04 +0100
From: "gregkh@linuxfoundation.org" <gregkh@linuxfoundation.org>
To: Habil Eren =?iso-8859-1?Q?T=FCrker?= <habilerenturker@hotmail.com>
Cc: "arnd@arndb.de" <arnd@arndb.de>,
	"clemens@ladisch.de" <clemens@ladisch.de>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"stable@vger.kernel.org" <stable@vger.kernel.org>,
	"syzbot+fc3a448093c17a792368@syzkaller.appspotmail.com" <syzbot+fc3a448093c17a792368@syzkaller.appspotmail.com>
Subject: Re: [PATCH v3] char/hpet: Fix missing TASK_RUNNING before put_user()
 in hpet_read()
Message-ID: <2026112926-upstream-unmixable-c0af@gregkh>
References: <20261120093145.134095-1-habilerenturker@hotmail.com>
 <20261128121257.9005-1-habilerenturker@hotmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261128121257.9005-1-habilerenturker@hotmail.com>

On Sat, Nov 28, 2026 at 12:12:58PM +0000, Habil Eren Türker wrote:
> Hi Greg,
> 
> Just a gentle ping on this v3 patch.

I have no context here, sorry.

And what is with all of these "context-less" emails these days?  did
some email client get upgraded to never quote anything at all?  Or are
people using LLMs to send emails?  What tool did you use to send this?

thanks,

greg k-h
