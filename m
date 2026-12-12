Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797064184;
	b=uc2PoSDcjujDg1DjndaIYsuzf/msc7Hp92uO8U/M7Wi0DnFDCgO0QQHiHbnrew8j6uAT
	 koQ9qQqd3BknmV0eunoSrUZeYHE68Vmmhf1h7sVouOqOcL3GfqaFNcE8PCIyYP4TBN6Ta
	 k4DH9x2gTzbFjTiJHxoIjhO+495WF4IkbeU4knq8bNhe+fuWw/XmzYwodKSvt/oFHROAr
	 jFuVzbaLBO6ywz3ZsQ/Al6SbhcuBSgYAoz8NsrS0izVCZNLgiwyoJygdAFMYAZjKtOcaL
	 m8LtYbFzsCEhOktzWHTbRChHjh/wo2zf8VMZP4RQKv4FGzn0q07yMrjgSVt4rsuQaJA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797064184;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:MIME-Version:
	 Received:In-Reply-To:References:From:Date:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=q1/PXGs1xotorFDAG+iUOl0KiVXm5jxJTNrqiULVfIo=;
	b=LHKVKbilB7Yk440+u7nXKpAxb3TChY1bl/zwq0BUY3jMrLe2EMEjEYVwc0Bg1dx7qwc4
	 ZN8D+Ge841wRIBGuEGC+aTH3Qa89qSlgC30QD7d1yHCSGcA56e4sNT9sAWExZk6USNaLg
	 8cqplOduwYHfKo6VQdrIij+FvsUYawyHSnWqY5Su8FttpeL1eZEe8ylNqOLQ2W/XBcmMK
	 n4lTKyKUPI6+EVni38VvpYfyIoH0YK6NkY8LM9ebs+Ko+ocoNLskXLKNeC9bazSOZgDMc
	 kfrCH5vrycykRdcI49RwvXKNuLiOXNNim6Azbfr1zbL8iC64MLmzze7EQ/RMNKG39hg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=certik.com;
	spf=pass smtp.mailfrom=certik.com;
	dkim=pass header.d=certik.com header.i=@certik.com header.a=rsa-sha256 header.s=google header.b=AIwAASbL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.50
Received: from mail-yx1-f50.google.com (mail-yx1-f50.google.com [74.125.224.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A83EA606A327
	for <stable@vger.kernel.org>; Sat, 12 Dec 2026 08:29:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A83EA606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=certik.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=certik.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=certik.com header.i=@certik.com header.a=rsa-sha256 header.s=google header.b=AIwAASbL
Received: by mail-yx1-f50.google.com with SMTP id 956f58d0204a3-67c6a0abc2eso1884218d50.0
        for <stable@vger.kernel.org>; Sat, 12 Dec 2026 00:29:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797064183; cv=none;
        d=google.com; s=arc-20260327;
        b=ohPWQSmbgVB2YFO+ExZ1zuuxs2tQ/mxOIVwBID5rOFYlEbxh4yPJnn3BLs+LBRR3Pb
         9S0WZfT3CfmOoaNWmSj//QnwZXxOyPEHXrCB/wADNTkXPDRe+4NHj0k1zFDwDl0ncZ33
         E3yL+PdVZ3TLnrvFdEgC367sttFamBccYSvtzuMD1BSQM45+Qc/90IS+b6QS1oX472ZE
         nQlzyJCAxFpWgATBXZyX/i83t7mttjZRt52zoklC3G8nTzSVKfxblazMdBCsnmGwTTpI
         eHSChrWzdtR9rTp0L8P6WK8zaNGfbnIvWa04pfATBLKoQy3cSw0rYXTW3SwsmwE50UGD
         Ngiw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=q1/PXGs1xotorFDAG+iUOl0KiVXm5jxJTNrqiULVfIo=;
        fh=xEX8R7qNX2pXkDkKL2lKDIgOVIh6dQc1JcrsEzQ3Hp0=;
        b=i3xQ8eHSX38m0XW7mInBhAH4dIm2CBOP9OGVwROlknE60FRvorukcqq8KtRp++MAX7
         uoKVUEWOBgx0C54+qVrTi9zW6XTXVIERYe1uDT+FbN+6nIeQfSlPILQyCvKUursBqfoq
         RL+vsYtYphWR/Cl/Zbq3ACMoF/T8Zdo7RND50hUqoh6BlbVmhFbg+HgAQ9mT+VIPh4dq
         k8TlDezOFrNqMTryuazmYHAckhDAeBeW0rjt3RDTJEnUV+btZgMJw83bKxrftJZFKnBn
         oD+3OQbhj/emmjLpEyVKvJtJQBTodHWtBdguw4lRmHoT5eh/LsYKkctwRDw7Mc2BA7iz
         lPMA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=certik.com; s=google; t=1797064183; x=1797668983; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=q1/PXGs1xotorFDAG+iUOl0KiVXm5jxJTNrqiULVfIo=;
        b=AIwAASbLfUYKzGdZACunTxF+t3O8jXTHp/buSdXV2B2QYNiglUC7NL1/b+ibv9v4tW
         1l687VZsP3jchzn3cGLLgXLybqTiL4AzJHOMVx107CZUWflgdH69XG+wsIaIdA3PLLsK
         aOawf99OT4mIJy2dKbhiZyfmqVRjVu4i4AiiE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797064183; x=1797668983;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=q1/PXGs1xotorFDAG+iUOl0KiVXm5jxJTNrqiULVfIo=;
        b=dW+0W7ujCwASb4Sa+RE1rILXyM8Giqowq4kIqnY1wKpluHMLfvkXr3ih3bLFK5Zw7o
         CV1p5XFb+/dg+jGuq0jg4n94KppWdTQalrRHp31h/rMbTgRc6+9+NPTGOWJ6d5pv6qgM
         FOh6LkkE3ShW/54Uk3jbBcpUiAeShVCIj64JoHxobfai6yi9h7j4oRNioGSThEpF2qIu
         OTT919/D/gWQFCEYQ+R5aAuhE75IvAqO/A0rwyAHv4bhE2mTh670mYe5bPlvm+VdbwIP
         JvM3hWzepz9f8o/y+FrSZtOuGWYYxUdNPcWVHw4RHfggP81r3kk1lLrx/IV/uwP+4IN4
         /xGQ==
X-Gm-Message-State: AB4q+uHMXVWRcy87zkoDKxcOZUmox2zzk5Q7dM5N9oy5Oa/PaTp/numa
	amPC0ukcuQBFOc1dkUhoMdo48lQVDVaMzAKiiKXsGJr7VN0H55uKjSh+J8pN7PDAD59CZTtOnIF
	8Y+KFsaQStN0pxWoRPcO70q15dalMwXen+5IAsX720A==
X-Gm-Gg: AZFdTZc+ihUYZwzeCZGW+K12nU8FY5nRE27fMTm1V2TxYu5VG4z5s7R/fNSNCAGwNBz
	GLwPoQ9QCw5TSb3ZwbZu96f7yHSkScLX9//fEdAVSIQTDfpnVA5WMTbPM9pfchyjhMLwBP3AROT
	xn6RuqNvQlwYwm0HQDlEtRu18TBNqfXnA2CHaekV29usCaw4sO+4m3VuYp+z4Af3XQzfVq4TFoC
	EgYYIOw8DNMiuCSXmRFzcgR3+NM8npvqmWdtX0RSjsc3KV0ajTejv9SNae0EGbB1m/qol0Qtr5T
	4IQXpOKjBQMA8HIBYH3FYfx2V6Z/TEtiu9DH5FpZnsFuX1sX7rceBflT1xhFInVEttvK8pdSqw9
	Hhag+vPYa6JP5jw+PB1zDQGMssxDCR22Or+2N4OvIHbMV//WfVJurdtVPGgTlmGj0YPOrgiXEJt
	ZgXdzlMtYB8nNurbJqyyYgT1GUMrkGA7wiQx66HQQGIeNN1GQd1CE+GEsoSioF/6EAlDMzMemqr
	+lp7PW0OUQHkaNryGBMt/siu2hq53rz85Su
X-Received: by 2002:a05:690e:d03:b0:679:2a90:d3ad with SMTP id
 956f58d0204a3-68067e9e612mr42279d50.102.1797064182705; Sat, 12 Dec 2026
 00:29:42 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Sat, 12 Dec 2026 02:29:41 -0600
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Sat, 12 Dec 2026 02:29:36 -0600
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Sat, 12 Dec 2026 00:29:13 -0800
In-Reply-To: <2026-12-11-1-daily-reply-0021@kernel.org>
References: <20261211-rdma-bond-61-v1-0-8ef750bfa8b9@certik.com> <2026-12-11-1-daily-reply-0021@kernel.org>
From: Dickson Wu <dickson.wu@certik.com>
Date: Sat, 12 Dec 2026 02:29:41 -0600
X-Gm-Features: Aa3M54pChsYX7V4WsAh7A8B6eUAFCfX9dGHRQ0QN9i4-M5G86oGC-X-tkNcIWWM
Message-ID: <CAFaZ9eq-tVac1AxPRr22gb=xJP3NzWVUDtizgNigMKws1Hh9pw@mail.gmail.com>
Subject: Re: [PATCH 6.1.y 0/2] Two security fixes for 6.1.y
To: sashal@kernel.org
Cc: stable@vger.kernel.org, clm@meta.com, chuck.lever@oracle.com, 
	anna.schumaker@hammerspace.com, linux-nfs@vger.kernel.org, 
	linux-rdma@vger.kernel.org, edumazet@google.com, kuba@kernel.org, 
	jv@jvosburgh.net, andrew+netdev@lunn.ch, netdev@vger.kernel.org, 
	linux-wireless@vger.kernel.org, linux1394-devel@lists.sourceforge.net, 
	linux-wpan@vger.kernel.org, devnull+dickson.wu.certik.com@kernel.org
Content-Type: text/plain; charset="UTF-8"

On Fri, Dec 11, 2026 at 06:56:35PM +0000, Sasha Levin wrote:
>> 1. xprtrdma: Fix ep kref imbalance on ADDR_CHANGE (CVE-2026-72469)
>> 2. bonding: prevent potential infinite loop in bond_header_parse()
>> (CVE-2026-23451).
>
> Queued the series for 6.1, thanks.

Could you drop patch 1 (xprtrdma) from 6.1, please? The bonding
patch is fine.

Sashiko flagged it and I've confirmed it in the 6.1.y code. 6.1.y
still handles RDMA_CM_EVENT_DEVICE_REMOVAL in
rpcrdma_cm_event_handler(); mainline moved that out with 3f4eb9ff9234
("xprtrdma: Handle device removal outside of the CM event handler").
With the backport, ADDR_CHANGE after ESTABLISHED sets
re_connect_status to -ENODEV and leaves the put to DISCONNECTED. If
DEVICE_REMOVAL comes first it skips the put, and cma_ib_handler()
drops the later DISCONNECTED once the id is in RDMA_CM_DEVICE_REMOVAL,
so the ep leaks and device removal waits forever.

6.6.y has had the same combination since 6.6.160.

Sorry for the extra work.

Thanks,
Dickson
