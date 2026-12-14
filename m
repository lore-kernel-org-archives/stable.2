Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797264365;
	b=mXTSlsMlUzB8X+04scJTUXHDoIIy9CenfAWI3O1iirDegm16XqvYXs9BYCIK1b5S8KI1
	 VHKZ+EAGIJgHbQxEQ11/OLsdK+yyElUXEpYabKAKCrWCamfPvaw3JuyiXR3BCEnw4g31Q
	 VHpu4McJOCCt11SP2dgR6f7/FFax8jbBHlGIKPbjpW/XknY3/F80fSRT1EHYW6x1WqKyA
	 Zs89Fqrw0S+vOKDu/j2gzkqbdLD/MwIkkNpP1KzpVYeUaaV+u0xQmsSdYSSf/fdhvX3af
	 uSpyLDjCV8TdZP/J6HYcLF9CubljrBET2oKkaTXB5PMKjw5/NIsY/DQJ3iEyzkVM36A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797264365;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=x+uCB36VQfZkAN4k9139NgKeRivFqr+77+M/1XQRFjY=;
	b=OsoPjPdLjLIfk+jVV88h/qqdJ3hegfNBNGzWRKZ6L8nxQoI4Xw4nr5nG0pD7GOS55/di
	 8YLhoTDS7N+yWTC6pbpcuOvTNWYFvw4yvng9oCYhG42UMzmhkIBO9LWXQNbkIoz4wAOub
	 FzIjRzw+vFFov8R+GEYcyfXpuJzgveCvGSAV1kV8C33K4e3FXP8ywWs9iErmSTrFqG60N
	 KVGDanfzmsI/qaRMiWfGTczhds2ji6jh63kcfTQuBO5mNdSxnIc+BOY6KE200dyxI+VcP
	 W4D97wbIXuFPeJjxy/h3RApmjvXYNjJSQhtPnD+jKRa/UhCTaaJcu2Mgxhg44tu7IiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=KoI4stYg;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9C1B606A330
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 16:06:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9C1B606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=KoI4stYg
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f3f8e00920so1005495ad.1
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 08:06:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797264364; x=1797869164; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=x+uCB36VQfZkAN4k9139NgKeRivFqr+77+M/1XQRFjY=;
        b=KoI4stYgS1/qjgX56owZ5ph74tD13jjRA67MWKbNNjhzGIazqJOVm7s3fB5h3DR065
         BfPNrdAJdpD5oeGPBbX7uSIpaQKR4d68u0rSRC+6x+ScrEVarSsQcrA6TkcIpTgSL6xa
         cfDVpswjwrw+0LN8OhmOslRdE6RYOIwCiWULgJlBV99J1S8lmIHHOQNCX+auePCL2Tuv
         onTFBXOZuC3XIk7IkfuIIvcst6pf9UBQPcRxy66L0pPAp+QkH7Ti2HNhHY9EYuz4qPzE
         lvqhk27ZKCQ5yFIaVM6pYLfhBFfo8mzqOuCrLJoMplxnUcyHWGqisufaT7QXOiHJhEHZ
         VOEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797264364; x=1797869164;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x+uCB36VQfZkAN4k9139NgKeRivFqr+77+M/1XQRFjY=;
        b=IVLvsaZV82M/VBOQ/ETo9og2IlNSdjArw+6S9+eixhxwxC2heEvw01B0xLdLjf2HWF
         9CsQ6uvWFlKRvPBpNGmNcX8qUygUuYzr6UJ9iWB+lB5BP6XehW3mgkOl/zQVYINinCNT
         YrSUxtjzv3xXKuGj34p06Tw1zvHF9RKEYCqP/yl/yt9F9T54187tzdBbSm3V2floBOiM
         ZsR35cumbrdNI0PEoO1rM0YmdUBLKPDRcl/vQ3wIN9MVC1HqBqeLwpg3iCNPBWNZB7Yt
         kitrTj6RSv1EdBpbc/OGrmIxcSBWD6bFHjnSbLZB1R+BkO3mHoRTkpFBiuU0A1iD65Ri
         W7zw==
X-Forwarded-Encrypted: i=1; AL+hErGkYWlkZBMbjpo3qkKsamm3kIUJFaV0jQTAKVRct7ylrgXaGdNmljLouWuGCk6kuUtaiiOOD7Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uFJxcMJFTlsVXNJGHr2JyLHWE0hn9kJqGuHEp0TJfvU+ZIz8qM4
	rw8nW8sOmfBp1uL6DjqNKVI00nlKL5tsxoPnum9pz6UlaagWOfhzQccyW5bhhqBp5Ep9ZmOPPNZ
	RqPTL
X-Gm-Gg: AZFdTZf9YDjkwcNi0C1wlMIRqdq/wlBHU2K//Ynuq1fV5/BUQIxjpiznpvUR7a6j1A7
	6ZIODoXWhusSSAJmUjcB9XwksgwV4OgiuZ+J+JoXTu1mAvdrgsGrdBMVEM9Pqy5KpGu6Kq4xYtz
	JuVzyaVsFAsdAHjLCr0Q/TnrveuUXUPCtLqOntMJWo3U5il4zZqxfyPhnwEK7QcoQfcQbBurtPT
	rNCJcYTZ4bBGwdcholmu1zIx8BXzu+X2hlM6BC9jtP198P8CUnMNqVxbw+6PNcIn2QoYV/VWDEi
	7/b1Wa0jypPKaKn8DkNd4SeNSOX4h79euHDUKwl9mo3RjZOTmGeVZTHD1b13e1IiPzdh+PmZKrw
	8yQnNgynlG492gN/dbvEvmGuOpWj0QfO6lW6FcbOXnGZ98m8KDtAPMSIPgdNm3nRe76LkFsxqv2
	AjLMLnfiEo+1DLkNQwRZ9f/sXH7CrALg8QLcLfC68b1sftE0UCNE/JiztVPyEQfjVb84TmEeAHm
	7/gfE53rBce63V2Dhg4sCjRFYh/gp91e2Ea9DqLDYq+LTO1kE0UaWAKnIpFxrcSemL0BQ43veW4
	qjfuR4xYJjjPiNLVNJw3sP92TGxRYJnt
X-Received: by 2002:a17:903:3b8b:b0:2f3:fcc0:24e2 with SMTP id d9443c01a7336-2f4faf02ae7mr4433725ad.9.1797264364062;
        Mon, 14 Dec 2026 08:06:04 -0800 (PST)
Received: from p14s ([2604:3d09:148c:c800:6523:4b9e:279c:9993])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b30b2e7asm49295575ad.28.2026.12.14.08.06.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 08:06:03 -0800 (PST)
Date: Mon, 14 Dec 2026 10:06:01 -0600
From: Mathieu Poirier <mathieu.poirier@linaro.org>
To: Richard Leitner <richard.leitner@linux.dev>
Cc: Peng Fan <peng.fan@oss.nxp.com>, Bjorn Andersson <andersson@kernel.org>,
	Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>, Peng Fan <peng.fan@nxp.com>,
	linux-remoteproc@vger.kernel.org, Lee Jones <lee@kernel.org>,
	imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org, weinshec@holodeck2.de,
	stable@vger.kernel.org
Subject: Re: [PATCH] remoteproc: imx_rproc: revert channel freeing order in
 imx_rproc_free_mbox
Message-ID: <ayAT6R38EzWzJ0kk@p14s>
References: <20261110-imx-rproc-free-mbox-v1-1-3e33ff98570d@linux.dev>
 <avMgJNyGez2Eyr3a@nxa18884-linux-1.ap.freescale.net>
 <awPmc_4VFkcpW0C_@bombadil>
 <CANLsYkx=M_TXN10qAcQC0be065TYnzfOae6E8ss-9DTj9MzogA@mail.gmail.com>
 <awaAMLAk8HJz9T7W@bombadil>
 <ax-xZk8uih_LITbm@bombadil>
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
In-Reply-To: <ax-xZk8uih_LITbm@bombadil>

On Mon, Dec 14, 2026 at 10:07:56AM +0100, Richard Leitner wrote:
> Hi
> 
> Just a friendly reminder for this fix. Maybe we could still fit it in the 7.4
> release?
> 
> Or is there something still blocking this to get merged?

I missed your reply from November 25th and was still waiting on a V2.

I have applied your patch.

Thanks,
Mathieu

> 
> Thanks & regards;rl
> 
> On Wed, Nov 25, 2026 at 07:32:58AM +0100, Richard Leitner wrote:
> > On Mon, Nov 23, 2026 at 08:11:04AM -0600, Mathieu Poirier wrote:
> > > On Mon, 23 Nov 2026 at 01:09, Richard Leitner <richard.leitner@linux.dev> wrote:
> > > >
> > > > On Tue, Nov 10, 2026 at 09:46:12PM +0800, Peng Fan wrote:
> > > > > On Tue, Nov 10, 2026 at 01:29:08PM +0100, Richard Leitner wrote:
> > > > > >The imx_rproc driver is affected by a race condition in the shutdown
> > > > > >ordering in imx_rproc_free_mbox(). A received message might cause a
> > > > > >virtqueue_kick resulting in tx_ch access. When imx_rproc_free_mbox() is
> > > > > >triggered between the if (!priv->tx_ch) check and the mbox_send_message()
> > > > > >call in the imx_rproc_kick() function the mbox_send_message() then tries
> > > > > >to dereference a NULL pointer on the tx_ch (as seen in the call trace
> > > > > >below).
> > > > > >
> > > > > >Therefore fix this behaviour by first freeing the rx channel, so no new
> > > > > >messages are received and therefore no kicking on tx_ch can happen.
> > > > > >Afterwards release the tx channel.
> > > > > >
> > > > > >This problem was encountered on a fleet of i.MX8MP devices on about 1 in
> > > > > >500 system shutdowns, resulting in Oops below. This Oops was recorded
> > > > > >from a v7.3.0 kernel before the work-queue removal.
> > > > > >
> > > > > >    remoteproc remoteproc0: stopped remote processor imx8mp-cm7
> > > > > >    Unable to handle kernel NULL pointer dereference at virtual address 0000000000000008
> > > > > >    Internal error: Oops: 0000000096000004 [#1]  SMP
> > > > > >    CPU: 0 UID: 0 PID: 32710 Comm: kworker/0:1 Not tainted 7.3.0-XXX #1 PREEMPT
> > > > > >    Hardware name: XXX (DT)
> > > > > >    Workqueue: imx8mp-cm7 imx_rproc_vq_work [imx_rproc]
> > > > > >    pstate: 40000005 (nZcv daif -PAN -UAO -TCO -DIT -SSBS BTYPE=--)
> > > > > >    pc : mbox_send_message+0x8c/0x178
> > > > > >    lr : mbox_send_message+0x88/0x178
> > > > > >    sp : ffff8000897f3b70
> > > > > >    x29: ffff8000897f3b70 x28: ffff80007a07b248 x27: ffff0000d90e1a20
> > > > > >    x26: ffff80007a07b328 x25: ffff0000c1d31300 x24: ffff0000d90e1a40
> > > > > >    x23: 0000000000000001 x22: 0000000000000005 x21: ffff8000897f3ba4
> > > > > >    x20: 000000000000000b x19: ffff0000c1b24240 x18: 0000000000000000
> > > > > >    x17: ffff80006a453000 x16: ffff800081ac8000 x15: 0000000000000000
> > > > > >    x14: 0000000000000040 x13: 0000000000000228 x12: ffff0000c115a3e8
> > > > > >    x11: 0000000000000000 x10: 0000000000000001 x9 : ffff800080cd6570
> > > > > >    x8 : ffff8000897f3ba0 x7 : 0000000000000002 x6 : 0000000000000000
> > > > > >    x5 : 000000000000000c x4 : 0000000004400000 x3 : 0000000000000000
> > > > > >    x2 : 0000000000000000 x1 : ffff0000cb268000 x0 : 0000000000000000
> > > > > >    Call trace:
> > > > > >     mbox_send_message+0x8c/0x178 (P)
> > > > > >     imx_rproc_kick+0x50/0xc0 [imx_rproc]
> > > > > >     rproc_virtio_notify+0x3c/0xa0
> > > > > >     virtqueue_kick+0x4c/0x68
> > > > > >     rpmsg_recv_done+0x224/0x658 [virtio_rpmsg_bus]
> > > > > >     vring_interrupt+0xbc/0x158
> > > > > >     rproc_vq_interrupt+0x40/0xb0
> > > > > >     imx_rproc_notified_idr_cb+0x20/0x40 [imx_rproc]
> > > > > >     idr_for_each+0x74/0x100
> > > > > >     imx_rproc_vq_work+0x2c/0x40 [imx_rproc]
> > > > > >     process_one_work+0x194/0x520
> > > > > >     worker_thread+0x19c/0x320
> > > > > >     kthread+0x134/0x148
> > > > > >     ret_from_fork+0x10/0x20
> > > > > >    Code: 37f80574 aa1303e0 97ffff39 f9400a60 (39402001)
> > > > > >
> > > > > >Fixes: 99b142cf7191 ("remoteproc: imx_rproc: Request mbox channel later")
> > > > > >Cc: stable@vger.kernel.org
> > > > > >Signed-off-by: Richard Leitner <richard.leitner@linux.dev>
> > > > >
> > > > > LGTM:
> > > > >
> > > > > Reviewed-by: Peng Fan <peng.fan@nxp.com>
> > > > >
> > > > > BTW: would you plan to fix the other issue that sashiko reported
> > > > > regarding imx_rproc_xtr_mbox_init()?
> > > >
> > > > Thanks for the review and sorry for the late reply.
> > > >
> > > > Sure. Should this be a separate patch or added to a v2 of this series?
> > > >
> > > 
> > > Please send another revision with the fix.
> > 
> > As Peng pointed out, the sashiko finding is handled by a series from Lee.
> > 
> > See: https://lore.kernel.org/lkml/20261123172140.3547896-6-lee@kernel.org/
> > 
> > Therefore I will not send a v2 of this one. Please pick this patch (v1),
> > ideally as a fix for the next 7.4-rc. Thanks! :-)
> > 
> > regards;rl
> > 
> > > 
> > > > regards;rl
> > > >
> > > > >
> > > > > Regards
> > > > > Peng
