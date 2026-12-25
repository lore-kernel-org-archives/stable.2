Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798204290;
	b=Q15n5YY4zp6F864aiYBRZ2ZVQimV0R9DbHWxOJbY8ziDDzJW7Ss1bIcPfTsJ1livjUXj
	 SzHX5HeDyd4kdzV1vgi5kEqhypMvD3vWkTwFAdqw5xD1JtUbtF/knEjEYne2rGlGtcluD
	 MQSuP464ICqBcAIsac0OvFnmDj2at8g0D879yYtRFiMbGBSLcyc6r/NOJzQzegOq+3pnG
	 yLa/8EIicg4Q2qYUZGTXTZ65Ac7fH5P7ui3TzKAkh6BGD2L544p0/KYgKMYo0ZLh0OVUE
	 D3QLrKCN/r/jqhAv93BIUL9LrhLNPEVvsL0Z+poohjILJ3OQt6Za6QJxq9vu2qatZAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798204290;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=k9OpDKUBEYfLgSpq7SxaMJY2vZhhNVSRhtZQIjf71X8=;
	b=1sLTLVitw/WmsBATzhmmENY9vkmKAyGcWC+yqKcN8fayQPiku721biKSb1qAPRcxkPkx
	 bP5lAj4bBLB3F0GWEQZyCZR3qZsvAhLwQ09MMMRH1jmJbNZvurwwUYrvXpTBEspORjOVj
	 h7bwfQVwexi+A5nh466fqzmtrT8kJjiNsNseEZUQ9Vj5oTzFx4Rvm8Ymam3Zf0zmIu2WM
	 iGR5SxROce2IZoXVqE914kX20Vsa2/qeusC18IEs+cdqArqfDDXvCFk8sOKZ+bKdqbiWR
	 QV5mBBf1rkbkQHk64HBui+Lp/CUYCyeF2Cl2nYN2cT070gE4a9XIhw4u5FVKaKSlDuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zE8DPSgf;
	arc=none smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA3BD606A31A
	for <stable@vger.kernel.org>; Fri, 25 Dec 2026 13:11:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA3BD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zE8DPSgf
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1c00498b961so2077878c88.0
        for <stable@vger.kernel.org>; Fri, 25 Dec 2026 05:11:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798204289; x=1798809089; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=k9OpDKUBEYfLgSpq7SxaMJY2vZhhNVSRhtZQIjf71X8=;
        b=zE8DPSgf02AVzfTWHqLCTItxp7H1FGIYOL0lkTk1lc0VxIdcTnsIfWjSCgMCxACZ9M
         gY+/ox4DpJcZbui6L2OiNwxBkW1Z3HEa9KRYn9EMmANiwzFQZo3lhRbssQ3LGhlRi3mE
         neT/wYkaifM5UJvUiaBWd0h//cSpDKRfwRedrsP6vqvgwd/OXISpu3jVi8aEnOvF6X2u
         lRulick5umZ/rkaG4NlWgGxW1KPrlXjda+Y1MGRCmSH98L5av/9UdW6xyikIqsfgUlEn
         C1GTqDHkeaPN66xAVpEmkAXh9Gszfl2B1jipQ3bujZdp+A9Qjh9DHAPwp5Zx5PNqlRyl
         Ning==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798204289; x=1798809089;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=k9OpDKUBEYfLgSpq7SxaMJY2vZhhNVSRhtZQIjf71X8=;
        b=jdiwJoBoo6e46swZU7slYPdmeEa5dKRxxhEsJSauP8sDPdrxHCPIlncKJRAO1CGDuH
         /2cGbG0mqWR85XeDPFg3PmL+EQULwzUDuShs2JQ0wixFq4oraLBVmc7DSEX/pXZPSq8F
         4Lq6QaN8n9t8hupKfOgNh7kqHDI06SJRKKbkz7Sdl63ef5Fj6USkIez2uzYK4cBgXSKf
         eaDrImyko9gMwVOqKYCQ4x/dljYWYtL6hZwgTdnxjWpFbk14Fd3F+t4g8PODuLMDeHH6
         nukzSFvGBa9CcfkquI814vgBrPZmvmzTFaJ1umreDCVlFJOIEZU7nWysecDt/vNw9/bM
         3EkQ==
X-Forwarded-Encrypted: i=1; AL+hErGtKXN9hr/5JorIt5wsJdxDV5avgbA/qKZfTAb6uvA4u3K3GEJcOMVqLW5vlT6oGbl+UZ6S/30=@vger.kernel.org
X-Gm-Message-State: AB4q+uHisSrY25/2Usk4uqCK88HYrUKV5uqDh1VTkFrR0A9RLJsNUcnq
	xpfT48ez2NeA3HBPN8en5nVlkwM10+BL9D6n24d4xiNcrgUENisiLf1FXN39gQ==
X-Gm-Gg: AZFdTZew11rv98SFVttD/orUeI0Gk1fQXxw7uXq22cYSIx14D0XyZSgCd14MTjSWK00
	LXC/HwSmBJ+6GbNBvVrSgYPnAc0V2hmB4iHP5BorjkHWGMcbiE0MDPQGZ+CKaNMPjUWIVL2pgTB
	qWJ7JQ9mNMcqOciAODLwuYN8gHIhoXajvH0Iq/2ZglddKvpAtk5FR1gtvsUx2vbGQRXKO6DzQ57
	T4mc2p67BTaJXSCAlqgVmQfmuNoy28qL6fIEOkkCve2CxayhA2FsMnW3XWxp99Qub3RowqjHlEx
	yWRI5uJkYbGcpM39RMh9l3130DMgQZLUPAoUKFimvQDmz+04zF9m7j355RLqGsSZI9aAVi8QMDm
	7vAECEL484qz5kya2WIAryzeAkw+UNQilWYRxdFk4FkRFtzuYv9jVFnB1xAaBYlOAzF50jnAYkO
	6UwCaUKKSaLxDqb76e5QFbfiU9lUsYSVJRU4ICq67UlxXefvrRjI2lFq3VVr5F1P3QNQppP1SJ1
	HntbH5oUYpb3J6Dw+Sz6xpgYnzecEFRbUOkMxqnydbV4t77pN9E5Eux/sE9n2QlcF99syZR5G8s
	DXa5g97AcXFukPs2FfI7ecPnEnCymFDDR++RVxcil+90vW+n
X-Received: by 2002:a05:7301:1695:b0:36c:a321:9fbc with SMTP id 5a478bee46e88-38b181e7623mr18209182eec.1.1798204288933;
        Fri, 25 Dec 2026 05:11:28 -0800 (PST)
Received: from localhost ([154.21.93.22])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a394451sm63460056eec.26.2026.12.25.05.11.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 05:11:28 -0800 (PST)
Date: Fri, 25 Dec 2026 21:11:25 +0800
From: Yao Yuan <yaoyuan0329os@gmail.com>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: me@maltehorst.com, Malte Horst <maltehorst@gmail.com>, 
	yaoyuan@linux.alibaba.com, Vishnu Sankar <vishnuocv@gmail.com>, 
	Vishnu Sankar <vsankar@lenovo.com>, linux-input@vger.kernel.org, regressions@lists.linux.dev, 
	stable@vger.kernel.org
Subject: Re: [REGRESSION] 7.3.8: JYT_NDT TrackPoint fails after s2idle resume
 on ThinkPad T14 Gen 5 AMD
Message-ID: <ay5qSc_ue4fGx0rF@sapienza>
References: <c5c356b9-456b-40cb-8103-33cef0b31d31@gmail.com>
 <324b70e749adbbe5ef17c000013d4c89@gmail.com>
 <ayvCnJqhvauuU9Jm@sapienza>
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
In-Reply-To: <ayvCnJqhvauuU9Jm@sapienza>

On Wed, Dec 23, 2026 at 08:54:52PM +0800, Yao Yuan wrote:
> On Sun, Dec 20, 2026 at 10:05:11PM -0800, Dmitry Torokhov wrote:
> > Hi Malte,
> >
> > On Sat, Dec 19, 2026 at 03:23:34PM +0100, Malte Horst wrote:
> > > On 7.3.7:
> > >
> > >      psmouse serio1: logips2pp: Detected unknown Logitech mouse model 4
> > >      input: PS/2 Logitech Mouse
> > >
> > > On 7.3.8:
> > >
> > >      psmouse serio1: trackpoint: JYT_NDT TrackPoint firmware: 0xa1,
> > > buttons: 3/3
> > >      input: TPPS/2 JYT_NDT TrackPoint
> > >
> > > After an affected resume, the kernel repeatedly reports:
> > >
> > >      psmouse serio1: TrackPoint at isa0060/serio1/input0 lost
> > > synchronization, throwing 2 bytes away.
> > >      psmouse serio1: resync failed, issuing reconnect request
> > >
> > > Unbinding and rebinding the device restores full functionality:
> > >
> > >      echo serio1 > /sys/bus/serio/drivers/psmouse/unbind
> > >      sleep 1
> > >      echo serio1 > /sys/bus/serio/drivers/psmouse/bind
> > ...
> > > I'm happy to provide additional logs or perform targeted tests.
> >
> > On 7.3.7 the TrackPoint fell back to a bare PS/2 mouse without a custom
> > reconnect handler, so every resume went through psmouse_reset() and
> > psmouse_probe(). With ce8010f11f3e it now uses trackpoint_reconnect(),
> > which does not reset or disable the device before issuing TrackPoint
> > commands (and skips trackpoint_power_on_reset() on non-IBM variants).
> > That would also explain why resync-triggered reconnects stay stuck while
> > unbinding and rebinding recovers it.
> >
> > Could you please capture a dmesg log with i8042.debug=1 across a failing
> > s2idle resume on 7.3.8 so we can see the PS/2 traffic on the wire? You
> > can also toggle it at runtime via /sys/module/i8042/parameters/debug.
> >
> > If you can build a test kernel, could you also give the patch below a
> > spin and let us know if resetting the device in trackpoint_reconnect()
> > fixes it?
>
> Sorry for late reply.
>
> In my side (Thinkpad X14 Gen1) the trackpoint works well after s2idle, but after dmesg
> I can find below log
>
>
> [12271.402262] [     C15] psmouse serio1: TrackPoint at isa0060/serio1/input0 lost synchronization, throwing 1 bytes away.
> [117354.368243] [     C15] psmouse serio1: TrackPoint at isa0060/serio1/input0 lost synchronization, throwing 1 bytes away.
> [291689.035698] [     C15] psmouse serio1: TrackPoint at isa0060/serio1/input0 lost synchronization, throwing 1 bytes away.
>
> in total 220 s2idle:
>
> dmesg | grep -i s2idle | wc
>     220    1542   11854
>
> about ~1% rate in total 220 s2idle.
>
> Let me also apply your below patch to have a try, but due to the low rate I need
> more time to stabilize the result.

After 5000 s2idle testing:
idle 5 seconds -> s2idle -> wakeup after 10 seconds -> goto idle 5 seconds

I got one time

psmouse serio1: TrackPoint at isa0060/serio1/input0 lost synchronization, throwing 1 bytes away.

w/ below psmouse_reset(psmouse) patch applied

>
> >
> > Thanks.
> >
> > diff --git a/drivers/input/mouse/trackpoint.c b/drivers/input/mouse/trackpoint.c
> > --- a/drivers/input/mouse/trackpoint.c
> > +++ b/drivers/input/mouse/trackpoint.c
> > @@ -383,6 +383,8 @@ static int trackpoint_reconnect(struct psmouse *psmouse)
> >  	int error;
> >  	bool was_reset;
> >
> > +	psmouse_reset(psmouse);
> > +
> >  	error = trackpoint_start_protocol(psmouse, NULL, NULL);
> >  	if (error)
> >  		return error;
> >
> > --
> > Dmitry
