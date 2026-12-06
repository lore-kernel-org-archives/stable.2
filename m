Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.193
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796595759;
	b=4fBq5W1gjiTbPxlOsbD16NHGRcLyEFyJvQal+gPgO5SHyxsoB8+98GJaKaoF2irsaaSM
	 6fuRStBM0zhg0obOOB4+CrxdiYlEPfxAcB28+24VcxQPtThytcPwcA3V0My6mMjAg4dXH
	 AGtbpnJQliFnvotanVSP01eQCdjpXs1B738fHMm7/gZVolOf+cqHiaeMijd5WiQj6+d9M
	 Fypbq5WUSmBiiwK4gkLWkWPeyrb2NkkBodcmm57kKfzZmKtWAoOaQ16OyH1cciuuYV9LZ
	 7+qV4H8fmgWsMyLQkDM5h+BL/qLFXdNErxpMU25Yuvgr6VWMfhao02XdQXK85nmIcqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796595759;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=kr4Iaj6fhf8v/iTqZEf5zgy0YauKHYdlHuBnJ8+s4X4=;
	b=j3KzxPP4nyFFgdSfe1SP5Cb6tuR/xVrP0ooX3YXrPYULaVqnj64UDCK25yAda2Vaz+jd
	 Njjo4D6o+dAxivVyO45d+HEHbIYdQ+LFHcCBJjpOapRYoxj8NMkR2elWg10DluHfCZDO2
	 N9l2SJbLFIHvXwPZ6YxxMz59luVTgef+quZyHZhAePJ80GHa6fMmRZTBu4n4ufyVfPRqs
	 36bz/0sq8m1cYesoqf5ctd80pxVzJyWzrCLTxChYvhSUmEq5JckCXNPhaFWD7DcnVWSHJ
	 qRLTf8lAILKb0/QpdmsXeJo+Meulyd5G0pVJKybmDU7bTiWB/XPW7cQL/SnE2snsDNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=I7zz0K93;
	arc=none smtp.remote-ip=91.218.175.193
Received: from mta0.migadu.com (out-193.mta0.migadu.com [91.218.175.193])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C38D8606A321
	for <stable@vger.kernel.org>; Sun,  6 Dec 2026 22:22:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C38D8606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=I7zz0K93
X-Envelope-To: stable@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=1oqy1rBQ0CP3/Emq3ODMjon0Tz+IzbKcNmGBEeJq3vM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796595756; v=1; x=1797200556;
 b=I7zz0K93RZEzMMsoDNWZhNIext574sLN9E3+5pTRzaZHWH2WK3PqwViucWZYG8AZ3J2w5iqZ
 gcohkH8si01xnCVPv6kZ+c07IGQO63aIqHKssHf69j7b7OJYiRGkkHcR4aluWFbrAa538q4Vy9X
 tAkSZ+Dn6NfufjU56V2HxuBk=
X-Envelope-To: stable@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id e0a9cfb183a1331d;
	Sun, 06 Dec 2026 22:22:36 +0000
X-Mizu-Trace-ID: e0a9cfb183a1331d
X-Migadu-Flow: FLOW_OUT
Date: Sun, 6 Dec 2026 14:22:35 -0800
From: Shakeel Butt <shakeel.butt@linux.dev>
To: Tejun Heo <tj@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal Koutny <mkoutny@suse.com>, 
	Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Christian Brauner <brauner@kernel.org>, Oleg Nesterov <oleg@redhat.com>, 
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>, Suren Baghdasaryan <surenb@google.com>, 
	"T . J . Mercier" <tjmercier@google.com>, Usama Arif <usama.arif@linux.dev>, 
	Meta kernel team <kernel-team@meta.com>, cgroups@vger.kernel.org, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v3 02/12] cgroup: kill a child forked while cgroup.kill
 runs
Message-ID: <axXfOVnjZMvCOqEH@linux.dev>
References: <20261204184041.1489976-1-shakeel.butt@linux.dev>
 <20261204184041.1489976-3-shakeel.butt@linux.dev>
 <1ad048b68bbbc3d89b6cc388190e2ed3@kernel.org>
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
In-Reply-To: <1ad048b68bbbc3d89b6cc388190e2ed3@kernel.org>

On Sun, Dec 06, 2026 at 04:44:21AM -1000, Tejun Heo wrote:
> Hello,
> 
> On Fri, Dec 04, 2026 at 10:40:31AM -0800, Shakeel Butt wrote:
> ...
> > @@ -7208,7 +7220,8 @@ void cgroup_post_fork(struct task_struct *child,
> >  		 * child down right after we finished preparing it for
> >  		 * userspace.
> >  		 */
> > -		kill = kargs->kill_seq != cgrp_kill_seq;
> > +		kill = kargs->kill_seq != cgrp_kill_seq ||
> > +		       (kargs->kill_seq & 1);
> 
> Odd while the walk is in progress and a reader that fails if it was odd
> or changed is a seqcount. Can this use one instead of open coding it?
> Something like:
> 
> 	/* __cgroup_kill() */
> 	raw_write_seqcount_begin(&cgrp->kill_seq);
> 	/* walk the tasks */
> 	raw_write_seqcount_end(&cgrp->kill_seq);
> 
> 	/* cgroup_css_set_fork() */
> 	kargs->kill_seq = raw_seqcount_begin(&dst_cgrp->kill_seq);
> 
> 	/* cgroup_post_fork() */
> 	kill = read_seqcount_retry(&cgrp->kill_seq, kargs->kill_seq);
> 

Thanks for taking a look. Will switch to seqcount in next version. I will wait
for your take on remaining fixes before sending out the next version.

Shakeel
