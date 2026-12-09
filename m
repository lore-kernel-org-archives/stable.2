Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.70.190.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796838261;
	b=CDyaqpRK/sNG6KfoHrKlnWXDcRRoaAhux4f7QaAPnddOfeFkZ70lnWgtDv2ZxGLGSr8N
	 wlJGaCzHUtarrzvjrX8RNqdp2oCV7PdWH/n3zqSSBLIcMq1SRYLbEF2jmDvw0ThoWbRSL
	 DY5CMkGWuc3Bcfio7hiAt6MEtEdCKMb6QdkUD81VskjsuYzeoDYxOTTZdY742pdoyPMA5
	 8Bz1W5g6BcAhF5t1srJ1YD2k+kA5Q7S24TTabUhuIH1O+red6mdSYRbIP5jJlJKykmnr8
	 sSvVVj3OjSaSLohXu6XkCGlPsnUcEGAzl5TXz+3DfPJEB/GJHm2EESgXwzHvVApZMbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796838261;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:X-Spam-Status:
	 X-Spam-Checker-Version;
	bh=G4GugiL7OkNkoKPguURBbeoKzwCkj+K6yGqUiNXvUwQ=;
	b=rvqq5kkyGcDWAVgwEDnHJnXkC22pNMfMATHgHUOMIwrxLR7N/0zSVysY64RbQrfBxDxM
	 nr9ugenfxFml/ibZGBY1d+qZo7wy/ypRMJXoNk36hJk0WooN3PqXCprCbtUgHL6HBg9bK
	 rre6UJu8s0Ac2QutViCIuoCOdnlSgqXiymmblOKL4XXsuq6yga0m+TtmGBZw+IBPmVKRW
	 SqhX+2dPBQRSi0BL0DKP+12cksVcB5w85hhxCCr1i6aiiTwZD+UtUoVEqve80Sn88mRe7
	 wndYryaaUkWm+41Pa3bSW6zmnEJ+OBMNRL04aOQ31qzfLKiG78Ysy6G3u0k1AsMvWRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=netfilter.org;
	spf=pass smtp.mailfrom=netfilter.org;
	dkim=pass header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=b6xvbJLl;
	arc=none smtp.remote-ip=217.70.190.124
Received: from mail.netfilter.org (mail.netfilter.org [217.70.190.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 1B1C6606A31D;
	Wed,  9 Dec 2026 17:44:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B1C6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=netfilter.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=netfilter.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=netfilter.org header.i=@netfilter.org header.a=rsa-sha256 header.s=2025 header.b=b6xvbJLl
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=netfilter.org;
	s=2025; t=1796838257;
	bh=G4GugiL7OkNkoKPguURBbeoKzwCkj+K6yGqUiNXvUwQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=b6xvbJLluhi+WRVx3Gs+GYHfgXWhrbQdcrHFYO9u4+NulzbGa7bw3oXqa+yxE/SFU
	 EIVSjL+3gG5hJ1SIaETdFtiGnpQ+/8/9yObIxORPhxUKDWVkyJIieaChC3yZ+F+gt7
	 CLtgJi7FLkIYJ7/qS/OHculThWOaJoCD9y+Rv78x+UqRt1wcmfBsCuV7Oi3wWpcHeu
	 g49yf4Y4pgf9QMBhA4IjemKoJg/2xUZmR784frrxjUTb88akd2kKWEnkNMZhnhfOwE
	 hFdDGYO4Wb4brnOI4EfSGNFu7p11Nyn3TDrUanOjCmxRqGSJ7Prcd2d9d5QaOh7fSZ
	 vPgULljaUrvvA==
Received: from netfilter.org (mail-agni [217.70.190.124])
	by mail.netfilter.org (Postfix) with UTF8SMTPSA id 6927C6005A;
	Wed,  9 Dec 2026 18:44:17 +0100 (CET)
Date: Wed, 9 Dec 2026 18:44:15 +0100
From: Pablo Neira Ayuso <pablo@netfilter.org>
To: Jamal Hadi Salim <jhs@mojatatu.com>
Cc: netdev@vger.kernel.org, "David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>, Eli Cohen <elic@nvidia.com>,
	Jiri Pirko <jiri@resnulli.us>,
	Victor Nogueira <victor@mojatatu.com>,
	Qihang <q.h.hack.winter@gmail.com>, sashiko-bot@kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH net] net/sched: cls_api: unwind a failed indirect bind
Message-ID: <axmTb_-0LB2rWk7M@chamomile>
References: <CORE-YCVG.v3.r0.20261207115554-1@mojatatu.com>
 <axlJ8smRlaihn7Wt@chamomile>
 <CAM0EoMnWynN8pjgOnmOrhJ--D=KepfwcEWT0ct2ZQ=2Tiby-NA@mail.gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAM0EoMnWynN8pjgOnmOrhJ--D=KepfwcEWT0ct2ZQ=2Tiby-NA@mail.gmail.com>

Hi Jamal,

On Wed, Dec 09, 2026 at 09:33:45AM -0500, Jamal Hadi Salim wrote:
> Hi Pablo,
> 
> On Wed, Dec 9, 2026 at 7:30 AM Pablo Neira Ayuso <pablo@netfilter.org> wrote:
> >
> > Hi Jamal,
> >
> > On Wed, Dec 09, 2026 at 02:33:36AM -0500, Jamal Hadi Salim wrote:
> > > This is a followup of commit 1fac52da5942c ("net: flow_offload:
> > > consolidate indirect flow_block infrastructure") as reported by Sashiko.
> > >
> > > The issue:
> > > When an indirect bind fails, tcf_block_bind()'s err_unroll frees the
> > > callbacks that the indirect provider created. flow_indr_block_cb_alloc()
> > > had linked each callback on flow_block_indr_list, but err_unroll leaves
> > > that link in place, so the next flow_indr_dev_unregister() walks the list
> > > and reads freed memory; the cleanup it then runs touches the same freed
> > > node.
> >
> > It looks like a notifier to drivers is missing, so they can clean up
> > what they have internally allocated and registered on this error path.
> >
> > Would it be possible to follow that path instead?
> >
> 
> The driver is already asked to clean up on that path: the failed bind
> frees each callback, dropping its per-bind state. The only thing left
> over is the core's own entry on the indirect list i.e following the
> unbind notifier wouldn't reach those callbacks. On a failed bind they
> never made it into the block's callback list, so the providers would
> just report they can't find them, and the unbind would then ask for
> filters that were never added. That's why I kept the unlink in the
> core for this fix. I can implement the provider-notified side as a
> separate net-next cleanup.

Please, let me take a look and see if I can provide anything else,
give me a few days, otherwise we can proceed with your patch.

Thanks jamal
