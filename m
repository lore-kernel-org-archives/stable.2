Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798030597;
	b=c4Ry8xvSB85OXrEGGeyol730D0DVFmIhHrCq/g8DBkV5K32AIzxQcMBNbYy8E9Xl7Jhn
	 t5BX5TSgcUS9gjI6o4/kDEDnoZMDv3mpxkuKbwupS5GpjNf525Y/sf5PKmSVjZFkCPORP
	 PU3KXysYOv+fgU8sJmybVgy5gZE5RPkhpnzRzSDRbje08smYCtcslWTPl/zm6Vb3bTfVt
	 NuxRhZ3rW1u71Epjp8iwqp6KsvThEr0cYesDRJI+nYaIFTlSG+ZBaFM5GDK/mf0MGMz2/
	 yv7tMkLae+JVPXWA2DxJeSOwM1C+WEKvc48BXUsE/HeLnjdhoDUCOkAWRtoHJXmAcxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798030597;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=xzUgEdxsORM+o8o2Ggn/+RaCy7yUox146TRa0KVShR8=;
	b=TTAsKnCRPigUehGw2NXB2GYcV/kztNFgZxVxJ6KvxilFZyUsjcs/3rcVYRTD0+MqO6kQ
	 I01uCp60n+BWnGZIObxrFC/UYL9jQOWITnvGCFPAD37WQzt1fzVmwcfyoQdQRTXQBfuAq
	 4peuoJOHlx8N2wN+M6tEFe4dxrdyxh9tb6fHYsk76dUurEWsYUJ2MdWIxSYEE5MHreMfL
	 FI4aUBFZqBmr9iZAxZ9Wr+r7y9NB8+sQrw6wxZv/FnMjVr+aJHKdypW9ZvReq+VBhVoo6
	 VgHmjy86GjQ245Hm/vRXhAEGl8JRKDRxmJTMZ39IqCys9hXD9/F/9QAYqS4PFDhwz5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B8lE0rUP;
	arc=none smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F306606A31A
	for <stable@vger.kernel.org>; Wed, 23 Dec 2026 12:56:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F306606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B8lE0rUP
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1b546061d58so3941816c88.1
        for <stable@vger.kernel.org>; Wed, 23 Dec 2026 04:56:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798030596; x=1798635396; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xzUgEdxsORM+o8o2Ggn/+RaCy7yUox146TRa0KVShR8=;
        b=B8lE0rUPTXPYODv2Ob2oTk5Un/9ATfc0hbQYlMXTKb50/eMJZce7ITpy3dI+2GydOZ
         9Ya4vnXxuR7GkDaKYMVKANQOxAXPBm2rBP1C4YqgX6DJ7mY5nN9kTSf3h5EU/vEITT5S
         5jEW5YCfdGRPcEzz29nUEt7jZliSjmWEwZ8B1q6poW+eeUSKmQ/wV9UgTZ+7Qg4eqZkL
         x28PElUQ9FhKx4LC8IsyplzRI1SOc5Lx0CsauZFny/aLZmG966Nq6CM5Qgcn7gyX7GgP
         hR/c6xoAydKoriCrEJ+Om1p62ygP+IB3y8Ko7SftLJcFWB2xeMKljR8CmYwnluyEwLYB
         RQ2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798030596; x=1798635396;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xzUgEdxsORM+o8o2Ggn/+RaCy7yUox146TRa0KVShR8=;
        b=Zgev5Ez5X6+quepxX7N3hhodx4Z/jPMTPu2PmuPVgUE+wo3NAQbuykR8t30BNLi2/G
         PFYf+3Fileex3I0aHR54dAJKJg6SRQf6/78vLKRd/ROaLpe+awwkujC2TeCgck3ddMMB
         UV2lq1F4ggotmLftojZqPY2XSlw2m4Wf1MRqJ1uRrdk1z8DfGROKPysoMDarb9mknDvY
         8WVFYCct2zn/MC/yyDacP1EYondey8f/m/MIv9cff8PiI46xzmPba7j/Qzgp/CBdb4jp
         ASdEMoPuImUM0l9fnEArMXVV46OzLd0GiGd2/VQR+ApZaf6em1qHAuCV0nuMvpDgkQZo
         voSg==
X-Forwarded-Encrypted: i=1; AL+hErHuW0sm0LmGHl9E3lgwb4D0p/K66jd0cOSpfuHMn8gCQkgmIW88LRLf+Cy8GDxM5kAGs3irHes=@vger.kernel.org
X-Gm-Message-State: AB4q+uEx2iWGLWtIdeIprI0e9rmEtyeUYj78PXSLrgCfCztIh9ly+DU5
	JfiBdUdnKClNmEfBRfw1OEAbmDysFLb6i/QoTYRJA+DgOlgUkOYdrtHL
X-Gm-Gg: AZFdTZf+fT6czXljVVk/WxZbfgSY4T3BvhF/ds08jPUDc9yGTbu45Y3DuMRIzG5aRmH
	3eMNb1pF4Dp3ARTRBmUrS02Mj0XP6s3bvnLOd5d/hjxg4HbbHesZdBQ8ySERQifjfPWO+6iWc6j
	NyHXuv/eZFMmebT+HxL4WqACLy02J5WtUCxaXVD5oeaCfAOZphpDK8nl9hJCtGquAotAyai7Igq
	EabbNygxkzwQDujRhOh1opy4VmXvs/Eho/XUqZOtEM4XYSVPMYUax60Lhamxre8YNBgNi84dLpF
	jV573mFTYY0jCjmIJNGmSvFkYM6Ay20cjhsvlmu4G32udxZmASPX6s9qEs3JNBR0/bkuDQoAwR9
	Jb4ZQnm1FCV+2aX9LSq8VD+adQPpPVwpUOBV5g5SCMwURGx5SBmqnkAWdyQHFIU9jujH8vf1ffn
	fTt85vepP/aIm4U4vvYVSlY5XspcnLLxJaR3tawxcMjR/tnGIe0zia5VZ9f/I9KQsxCGs9a4qvm
	00NH8fU4a4zrL/8LTIFTsMUOcErvlnW6/TmJBvCiibho6ye/PqV0Ttz6DSXAOA/AJjrr8nGKgc2
	laOn+3GKI/l2z+VyZ/nfO3PzHV4nPkpjy2S72MNMxexYv0aSjBvGIEq2zpwAdrFPLNprfg==
X-Received: by 2002:a05:7022:b197:20b0:1c4:c660:e07a with SMTP id a92af1059eb24-1c9b7413ecamr5214840c88.10.1798030596413;
        Wed, 23 Dec 2026 04:56:36 -0800 (PST)
Received: from localhost ([154.21.93.22])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb451f9sm41666818c88.7.2026.12.23.04.54.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:56:35 -0800 (PST)
Date: Wed, 23 Dec 2026 20:54:52 +0800
From: Yao Yuan <yaoyuan0329os@gmail.com>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: me@maltehorst.com, Malte Horst <maltehorst@gmail.com>, 
	yaoyuan@linux.alibaba.com, Vishnu Sankar <vishnuocv@gmail.com>, 
	Vishnu Sankar <vsankar@lenovo.com>, linux-input@vger.kernel.org, regressions@lists.linux.dev, 
	stable@vger.kernel.org
Subject: Re: [REGRESSION] 7.3.8: JYT_NDT TrackPoint fails after s2idle resume
 on ThinkPad T14 Gen 5 AMD
Message-ID: <ayvCnJqhvauuU9Jm@sapienza>
References: <c5c356b9-456b-40cb-8103-33cef0b31d31@gmail.com>
 <324b70e749adbbe5ef17c000013d4c89@gmail.com>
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
In-Reply-To: <324b70e749adbbe5ef17c000013d4c89@gmail.com>

On Sun, Dec 20, 2026 at 10:05:11PM -0800, Dmitry Torokhov wrote:
> Hi Malte,
>
> On Sat, Dec 19, 2026 at 03:23:34PM +0100, Malte Horst wrote:
> > On 7.3.7:
> >
> >      psmouse serio1: logips2pp: Detected unknown Logitech mouse model 4
> >      input: PS/2 Logitech Mouse
> >
> > On 7.3.8:
> >
> >      psmouse serio1: trackpoint: JYT_NDT TrackPoint firmware: 0xa1,
> > buttons: 3/3
> >      input: TPPS/2 JYT_NDT TrackPoint
> >
> > After an affected resume, the kernel repeatedly reports:
> >
> >      psmouse serio1: TrackPoint at isa0060/serio1/input0 lost
> > synchronization, throwing 2 bytes away.
> >      psmouse serio1: resync failed, issuing reconnect request
> >
> > Unbinding and rebinding the device restores full functionality:
> >
> >      echo serio1 > /sys/bus/serio/drivers/psmouse/unbind
> >      sleep 1
> >      echo serio1 > /sys/bus/serio/drivers/psmouse/bind
> ...
> > I'm happy to provide additional logs or perform targeted tests.
>
> On 7.3.7 the TrackPoint fell back to a bare PS/2 mouse without a custom
> reconnect handler, so every resume went through psmouse_reset() and
> psmouse_probe(). With ce8010f11f3e it now uses trackpoint_reconnect(),
> which does not reset or disable the device before issuing TrackPoint
> commands (and skips trackpoint_power_on_reset() on non-IBM variants).
> That would also explain why resync-triggered reconnects stay stuck while
> unbinding and rebinding recovers it.
>
> Could you please capture a dmesg log with i8042.debug=1 across a failing
> s2idle resume on 7.3.8 so we can see the PS/2 traffic on the wire? You
> can also toggle it at runtime via /sys/module/i8042/parameters/debug.
>
> If you can build a test kernel, could you also give the patch below a
> spin and let us know if resetting the device in trackpoint_reconnect()
> fixes it?

Sorry for late reply.

In my side (Thinkpad X14 Gen1) the trackpoint works well after s2idle, but after dmesg
I can find below log


[12271.402262] [     C15] psmouse serio1: TrackPoint at isa0060/serio1/input0 lost synchronization, throwing 1 bytes away.
[117354.368243] [     C15] psmouse serio1: TrackPoint at isa0060/serio1/input0 lost synchronization, throwing 1 bytes away.
[291689.035698] [     C15] psmouse serio1: TrackPoint at isa0060/serio1/input0 lost synchronization, throwing 1 bytes away.

in total 220 s2idle:

dmesg | grep -i s2idle | wc
    220    1542   11854

about ~1% rate in total 220 s2idle.

Let me also apply your below patch to have a try, but due to the low rate I need
more time to stabilize the result.

>
> Thanks.
>
> diff --git a/drivers/input/mouse/trackpoint.c b/drivers/input/mouse/trackpoint.c
> --- a/drivers/input/mouse/trackpoint.c
> +++ b/drivers/input/mouse/trackpoint.c
> @@ -383,6 +383,8 @@ static int trackpoint_reconnect(struct psmouse *psmouse)
>  	int error;
>  	bool was_reset;
>
> +	psmouse_reset(psmouse);
> +
>  	error = trackpoint_start_protocol(psmouse, NULL, NULL);
>  	if (error)
>  		return error;
>
> --
> Dmitry
