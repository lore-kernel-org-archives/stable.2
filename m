Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798467138;
	b=nEtfGr/laRIx/L+4fE63sn2oqckJ3iJTGnM+WO7g+d84+QjroWIvPKF23e45aMB++HVg
	 hrJLmg9D0c09K602F+g6T4DhiWWqzr0qm62pJcxazM/RUil5VfjaPaTU4IkH8C8eXfGYF
	 seiSfEuRF2i3IdZtDLm3FPTTizsLLGNXfW/nG3523zBS4LevYk7X+UDh989yNr9O7a01I
	 rXVRSXE6vLvRx+mWMKghZ6Bn1nG9mWDRmY5MbpbTmq+LwWqxZEUZ5cEv9d03So0G71iqv
	 +V/bBQ0w01220d5v3PVP+pjSbAeUe+X7b/W9TfSVCKys6x3OGXEpqKRSqYl8zmSdx+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798467138;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=or/rw1Rrgs0EtlK4WCsYVPNvasz8QqBwJOd9M1c+CLQ=;
	b=SfV9PWZmoqrfndxJr9DJl4lAFNStxBxGqUjuZKXffIvTVtSr1MRlT+irKHzMy2YQgAQw
	 zxcNTgzzln99aodyDotRLeibrJGC5PM8i3cWGniFDF1frBPiVUA/rGWQatQ+gsN+fCFgY
	 yF/G0Z/0IU/pehND+uHbemVSTNGkbCt5Otfjzr51iAYBcaORw7LOfG+OuOrGRXZd2VMsr
	 g9+XJTBiaafDso4T4weAZqYqowLuoSESRK1URfxLJDWr6YcdbHo9FL0w4Ujl40XHx/1H0
	 x/EkaU/dEoilr51+N68Un0YLfiMVL0Ws8oj6mZxYLpJNW0mFiv8fMcrs1NTA0lMx/TQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=EG6OHSkt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8941606A31F;
	Mon, 28 Dec 2026 14:12:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=EG6OHSkt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A23BC1F000DA;
	Mon, 28 Dec 2026 14:12:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1798467138;
	bh=or/rw1Rrgs0EtlK4WCsYVPNvasz8QqBwJOd9M1c+CLQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=EG6OHSktWSTVeqh+4Kwh//GQnSSpoKz6Mw/KM396II/eK51dhkT1uqKLQXShFhP6V
	 4PTvTYGb3C/Rd+oG6OG/50s+3zDY0yGVjSaRgdaIBCTbiy8WjliFVNEBSlLbViyLCa
	 ldgqN4+e334m3NaU9t2saNcHSW5VrPRYOFlMMn3k=
Date: Mon, 28 Dec 2026 15:12:52 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: Thorsten Leemhuis <regressions@leemhuis.info>
Cc: Sasha Levin <sashal@kernel.org>,
	"stable@vger.kernel.org" <stable@vger.kernel.org>,
	Abhinav Kumar <abhinav.kumar@linux.dev>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	robin.clark@oss.qualcomm.com, David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Liviu Nicoara <lnicoara@thinkoid.org>,
	Yongxing Mou <yongxing.mou@oss.qualcomm.com>,
	Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
	Marijn Suijten <marijn.suijten@somainline.org>,
	Dmitry Baryshkov <lumag@kernel.org>, Xilin Wu <sophon@radxa.com>,
	Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>,
	linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
	freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
	regressions@lists.linux.dev, Burke Cates <burke.cates@gmail.com>
Subject: Re: [PATCH] drm/msm/dp: skip the link teardown after a failed enable
Message-ID: <2026122845-coconut-slip-f121@gregkh>
References: <bbf88436-5996-483c-a2fe-4a8d94a962bb@leemhuis.info>
 <20261225122724.9187-1-lnicoara@thinkoid.org>
 <f89f9ecc-bc60-4b5f-8c2e-d246bc64951b@leemhuis.info>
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
In-Reply-To: <f89f9ecc-bc60-4b5f-8c2e-d246bc64951b@leemhuis.info>

On Sun, Dec 27, 2026 at 08:14:02AM +0100, Thorsten Leemhuis wrote:
> On 25.12.26 13:27, Liviu Nicoara wrote:
> > On Fri, 25 Dec 2026, Thorsten Leemhuis wrote:
> >> Sadly this missed 7.4 final. Wondering how many people will be affected
> >> by this -- and if the answer is "likely quite a few or many" I wonder if
> >> we should we ask the stable team to pick this up rather sooner that later.
> >>
> >> Burke, Liviu, what do you think?
> > 
> > Yes, please -- it is well worth getting into 7.4.y stable sooner rather
> > than later.
> 
> Greg, Sasha, could you please pick up the following commit for 7.4.y:
> 
> 190629f1cdcd98 ("drm/msm/dp: skip the link teardown after a failed enable")
> 
> For the reasoning see the quote below or earlier messages in this thread.

Now queued up, thanks.

greg k-h
