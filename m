Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797059186;
	b=wAn5GrT7+naH8cwKWbdrKKjQsZ8IJUwtmRN0YGBEAn11+4zeACQ7FWP8ibzzl0adZzNB
	 HVJ57kvdWtbXiViGr9AuJhEoP4dpNCOPlpKpAeXQ7+qgcAzu7AvAT4wVPLn2DOagpBbhi
	 7zwPpzpVETqL9q2VTUiOiojI6XOO0LPFhP/+4wTNr1OB7fgj9byVkSPMnhM8M2pVWHJH1
	 6frGeS57F6Hb7FV9YFFOQXcNPho/6PWaS6HooSYzusIk1oF+ebJmsJztMh3cvj9Gl3w9U
	 5vrUfl9SqZZVlB759By0peZCw78qZVEHvysbHOyk8FOWdrTfHWUSU0wIixpaCWCRXNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797059186;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=l+Ndv77ltngFx0c+vAyXMG0HHt/c6gTHAG5Ta0JIdQc=;
	b=a6DXML6HAgFmbs1OsfZn4ng00G2WEA/gN881Dd+svMRV+Bhbb/GPeJqQADZ4A55mpoOS
	 SzYb8aYBxRSzwexhqi6JmjQ2DwPrH+pgVcYLtbnD7IGqbnjl6B+RlRzyYVMnr+dyrqdVz
	 EfNr/P5f52O6XhbRbMGX5jJ3jtRcSbSqrgn4tPbIDLFHr2n/Y7us8x6kw+iU7uYWBGGK4
	 mz5do/6GkpWBL3Z9qAyUQqcpNEixH5ybZAEX++oAVBgcTE2do3/K4NcAyPu8UWaXrOpAT
	 mYPwRAb279VJw0eqJjjh3C6mNvmnd926k2A3g4GS30VFB4l7OuDzGpUriczcGgJC9aA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=efBi6CU9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FBCF606A31A;
	Sat, 12 Dec 2026 07:06:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=efBi6CU9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AF17F1F00936;
	Sat, 12 Dec 2026 07:06:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797059186;
	bh=l+Ndv77ltngFx0c+vAyXMG0HHt/c6gTHAG5Ta0JIdQc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=efBi6CU9P6Vp7uCfg9RDyAF7Qzz06B1MlXtmZk/dvW2cNcjC3WfMFnR7cd7BpXPnZ
	 DMyRmnDquG01KaeE+irXJmJ7detQ3iPqgLX9SosZH5OYdbuudIOQu0ro9OKzzV5wbS
	 +TXAryHJKB+MZ2mtY4ih1bgeQ0SZ6ssOJyt8iZhQ=
Date: Sat, 12 Dec 2026 07:55:18 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: "Usyskin, Alexander" <alexander.usyskin@intel.com>
Cc: Joe Finzel <joe@sudmix.de>, Arnd Bergmann <arnd@arndb.de>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"Adin, Menachem" <menachem.adin@intel.com>,
	"stable@vger.kernel.org" <stable@vger.kernel.org>
Subject: Re: [PATCH char-misc v2] mei: me: Revert "mei: me: add adler lake
 point LP DID"
Message-ID: <2026121207-skype-handset-64b3@gregkh>
References: <20261011-remove_adl_lp-v2-1-3da6f6f671e6@intel.com>
 <c66f4c14-ff30-418c-b8d3-537d505d9839@sudmix.de>
 <2026120502-nativity-sensation-5e41@gregkh>
 <DM3PPF2B3CC4BE4ED3841A0B1F8BC32590BED482@DM3PPF2B3CC4BE4.namprd11.prod.outlook.com>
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
In-Reply-To: <DM3PPF2B3CC4BE4ED3841A0B1F8BC32590BED482@DM3PPF2B3CC4BE4.namprd11.prod.outlook.com>

On Sun, Dec 06, 2026 at 09:40:31AM +0000, Usyskin, Alexander wrote:
> > Subject: Re: [PATCH char-misc v2] mei: me: Revert "mei: me: add adler lake
> > point LP DID"
> > 
> > On Sat, Dec 05, 2026 at 12:42:05PM +0100, Joe Finzel wrote:
> > > Hi Alexander, Greg,
> > >
> > > gentle ping: I can't find this revert in char-misc or mainline yet
> > > (checked today). Is anything still missing for it?
> > 
> > I see no context here to know what you are referring to, sorry...
> 
> There is a patch "[PATCH char-misc v2] mei: me: Revert "mei: me: add adler lake point LP DID""
> waiting for inclusion in char-misc.
> If this patch is not in your char-misc/char-misc-next queue that means that I somehow
> mismanaged my b4 setup for sending patches for upstream.
> 
> Is this patch in one of your queues or I should fix my b4 and resend?

Please resend, I don't see it anywhere, is it on lore?
