Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796753359;
	b=KSI5ofumxj2agqF81MEAaM9RphmE+H79nhTB42jdUVKcSer5BBNNYkw25nOqZLK+Yo0e
	 n7txyzl2VblD3qe0V21tKmooFRggVsGkL0mniMDn6CT16nblzItG53ghNqgkUhPGt9mdz
	 CWoMAQOLhllWci8oCpC2vkCru/enK1RBUXevgNH0rnA7i+wKbaJdK3HUcS1l4PyMjRuHb
	 TuqRNZ8aQDK76BEEScmuZkaZQAn66f6edDxtidk1R0RfpG4a6oPXXxp+7pQaDZLnzVENZ
	 CB/uoa40sEbQoumfodaEY65gyWynEosPiTvrfC3zZxBBKyPuZ96DkXSK0hB1v/pPBEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796753359;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=TLlpTvYb/nVL26dVmw3HItRA296MejoykbKB20FH36M=;
	b=zrhDmDqBbUSt3eK4GdwCx02PvNC1avH7U4EAmKAW0AlvqdK3cbj2yxjxDxM6gaNuMdxJ
	 aCQ1Jo5FivzVA2W6QES+xwCxyjucpRiE2ayIVQVecMsTfIccElX7m2GT2HQvxZJM7ylDu
	 5GHFWU25Gj5LXlc5hCFpiIbOpEK2nE9f1M9RfqwT0iWP+RTVaM/ZCJ6Eholg6hkt3vAvK
	 qetDxBpIe1YUpebKzwbg+rVnW4zDgf4BcIQE9sfLUn2SMlqikXiqeM9UlKulu2xVl6Uii
	 oUh5dC/4fdYUoB84HmJ/sNznxCdh/bi5tV5qNv4BWOsqfXkcFLpPf6VShAkn4mR3Miw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=prO6Wkha;
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4F4D606A338
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 18:09:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4F4D606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=prO6Wkha
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8c20d68c83fso674839b3a.0
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 10:09:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796753358; x=1797358158; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TLlpTvYb/nVL26dVmw3HItRA296MejoykbKB20FH36M=;
        b=prO6WkhaYhwuhxMdVsoKrFUiL+1MNcLUzfwnDfj4m65n+Y2DXC/vu32SenXDyji2kZ
         jmmh+n/z4koA0H4CdqBYd7eEFVYQfK2u50RbVAeVGFW02P5sajoOTGHb9fiMjDCtt6Jy
         WYDyBnDDmCBYL4QIK6xvW6mXeXszh06o/I1Igp3XRKq2nfRRMUULtr+6d28UBavyskvO
         HVmKa58d/zBhObjkvYaqEAR3XpybpyVN3vSpWdZV0P8b3GK0B3cO9K4ICOk9VIhDNMcp
         zRY/oXDu69n+4IhICD/Yw+71I74svLXWWCv1M0TpUInbLGKB0gm/uwQN9bSIGlt3UCK6
         VZow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796753358; x=1797358158;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TLlpTvYb/nVL26dVmw3HItRA296MejoykbKB20FH36M=;
        b=1LpcKDpjRPjC48Z4kZyTNrD5nLZh6AzhrTiJWapc/yYjDRiavQHxrSgy37xKSHH/Dz
         6Tl25hd9oPVwjFohBb3C9XG8/P1ZR5FFvQtjziWR2otYuEkXEB2i33BuBwN8c9JKgXEu
         3T0dPkVDoKR1aw3GDbhHJHDiHgMsxCji9NkaNRaOvrokYC8KXZap+823ryl9zIgXb64o
         PgGwVPrdJS+X+sgYCFjP7YH2oocYjQh61X5ixDDVnqEub51/Nv5UC+Kcz6xxSd18bEaq
         7VRNaQHIPTHZZ6ebD38VnnrlAXs9x4562ipl2ebjbOAxa2uNbb+38Ehs4S3KUV9PgI7f
         y7EA==
X-Forwarded-Encrypted: i=1; AL+hErG+9os6ac9kDHJJNYQ3wOVEiiUx6Z1yK1XWIjFdOLTvPuPyUAl0vv8jpqoNB2qiw64tXWHOo0s=@vger.kernel.org
X-Gm-Message-State: AB4q+uFCdkwKlazWxs/6gizoQGrn9DM1tlD/WFh3C4x4O3BYHnWMgbF/
	6U5H+bST0r6uM5Py7R4KWB3kRJ4Or8bHRbYwnuAdUtWnvpy9alt6joyk
X-Gm-Gg: AZFdTZemXKoK22OR3lP649a347CNUuo27EBKE4+TuviiJ9dnUVtfg9+XJbKpfhN5zHr
	xL7xdbuO0uNnoEWE9vmt791vi2pXbt0uP4CgHO+5DT8LYIWOd+4A/c27bPVy3v4nZWHUkX1Z0tB
	zuLHNoI/A1h6l7Bt5cJHf+dcAsXqPA1PsJoOWENEgNMm047rcX5SEkprdWlrlbdHbC3bQwKyouf
	m2+Ccd/afHt/Z29piOo4YPnTu+ezoeyKHy5mG/hcYko9/Ev4BOhJfhkx9z4dIbuWW+P/wJEFh8e
	w5xD73sqEp3TpI5zUoK8jsW9IlCAYC5/73FjQOgjND6kNvYr6lMXgLuA/yd9NOGJ7NtTlPApLSA
	xq6EO3gdqj1mCRe0FllRyTfUDHvx7M01NIqun7Ta3f5gdtocy4hp3JCgODdfAe8H9a47fP4GKbj
	VHoWZGkJpgxNKknZquA97XdctpE7K7S3PKhIvxZmHqhh83mDBinRPHjEkwCBcAC4ACmP+Xx+oKk
	yQ63q/LFA6DHS7zvCyhX8+r4/1uJm+29Z/6IAqUEq7w3Pws1P46Tpt+hIbmZVEP/yh3YAzzmtYH
	+LDKXH7kf6ZTvG+LrM9Htogd5x5jQms0RQNJ6TNlV4w38Q8T88OpxD/B1JU1/FNaIPty8w==
X-Received: by 2002:a17:90b:58c8:b0:3b7:e55b:c580 with SMTP id 98e67ed59e1d1-3b86f39c556mr248561a91.34.1796753358175;
        Tue, 08 Dec 2026 10:09:18 -0800 (PST)
Received: from KASONG-MC4 ([101.32.222.185])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b871789f04sm38786a91.3.2026.12.08.10.09.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 10:09:17 -0800 (PST)
Date: Wed, 9 Dec 2026 02:09:08 +0800
From: Kairui Song <ryncsn@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Barry Song <baohua@kernel.org>, "Harry Yoo (Meta)" <harry@kernel.org>, 
	Kairui Song <kasong@tencent.com>, Qi Zheng <qi.zheng@linux.dev>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, Baoquan He <baoquan.he@linux.dev>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, David Hildenbrand <david@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
	Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Muchun Song <muchun.song@linux.dev>, Meta kernel team <kernel-team@meta.com>, 
	Linux-MM <linux-mm@kvack.org>, 
	"open list:CONTROL GROUP - MEMORY RESOURCE CONTROLLER (MEMCG)" <cgroups@vger.kernel.org>, stable@vger.kernel.org, Chris Down <chris@chrisdown.name>
Subject: Re: [PATCH mm-hotfixes v2] mm: memcg: always move nr_pages on
 reparenting for all zones
Message-ID: <axezbfycwzxsFa87@KASONG-MC4>
References: <20261207-mglru-reparent-fix-v2-1-a8bf706f8b62@kernel.org>
 <CAGsJ_4yLKOUsYWuDekqLVFcw9_W3BRqYYaXrwdvXM9UoABHi0g@mail.gmail.com>
 <20261207220721.d233851aaa3539032ef61eff@linux-foundation.org>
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
In-Reply-To: <20261207220721.d233851aaa3539032ef61eff@linux-foundation.org>

On Mon, Dec 07, 2026 at 10:07:21PM +0800, Andrew Morton wrote:
> On Tue, 8 Dec 2026 16:22:28 +1300 Barry Song <baohua@kernel.org> wrote:
> 
> > > ---
> > >
> > >
> > 
> > Hi Harry,
> > Out of curiosity, in what scenarios do we actually need to switch between
> > MGLRU and CLRU dynamically at runtime?
> > This has turned into quite a monster, with tons of corner cases.
> 
> Very good question.  Claude:
> 
> : You asked this in March [1] and so did Michal [2], in the thread for
> : a6a8c087dce0 ("mm/mglru: fix cgroup OOM during MGLRU state switching").
> : What I can find:
> : 
> : - Server fleets which can't reboot to change it.  Yafang said they are
> :   enabling MGLRU on Kubernetes production servers that way, and want to
> :   turn it off again where a workload gets worse [3][4].  Kairui said
> :   they keep a fix for the switch downstream, as a fallback in case
> :   MGLRU doesn't work well.

Honest, at least for Kubernetes, using MGLRU is just a terrible idea
until the FG series lands. We have disabled all MGLRU deployment for
public k8s services last year due to the workingset issue:

See some report from other third parts:
https://github.com/GoogleCloudPlatform/cluster-toolkit/pull/4255
https://github.com/kubernetes/kubernetes/issues/127844

Which I also described how FG fixes these issue in the cover letter.

Switching the LRU at runtime is usually a even worse idea... Basically
it shuffles the metrics and leave almost *every* folio and shadow in
a wrong hotness status or with malformed info.

So I hope we can patch it to a actually usable status and make it
usable by default before others :/

> : 
> : - Android.  init.rc writes /sys/kernel/mm/lru_gen/enabled whenever the
> :   persist.device_config.mglru_native.lru_gen_config property changes
> :   [5].  That is an experiment flag, so it happens on a running device.

And android don't switch it at runtime, right? I think Barry know more
about this.

> : - Distros which build MGLRU but leave it off.  openSUSE has
> :   CONFIG_LRU_GEN=y and CONFIG_LRU_GEN_ENABLED unset, so its users opt
> :   in through sysfs.  There is no boot parameter, so even "turn it on at
> :   boot" is a write to that file after the LRUs have pages on them.

Distros may tolerate it a bit more for desktop, but AFAIK users either
have it on or off, on boot.

> But this patch isn't only about the switch - it's also about a zone
> losing all its memory before the child is reparented.
> 
> That being said, the patch is quite a pain for my merging and
> scheduling plans and it seems to be churning around a bit so I'd like
> to pull it out of 7.4-rcX hotfixes and into the upcoming 7.5-rc1 merge
> window.

I'll send a FG v9 very shortly, based on Harry's v3 I think, (I've just
done the re-testing after rebase to v2 and just saw v3..). The
conflict is purely because of code shuffle. So Harry's fix comes
first I think? The conflict is still trivial.
