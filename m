Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795894837;
	b=qLvj5C1RO1VqgKlMh/3dL9CW5OM9CqP9GA+fLp6a0D0Jb6F6aTUPKtuh1ZUK+r9OQa6K
	 0icvx4ScI0xiCwp5qKrBHrxGoBWZ3UaF5z4tOxyL0qCaoJDCxh6RAeG2PI10m48GJv8Z8
	 khyFHTIjVSZMwPqKtUpxYZYo6adDZjUePXtIpi5Tbpwb8wvBtBGm/fedBdIvajA/DNVRU
	 60k7krvZNh9LpqyfCNAVzQhEYZCZT0i3ZIPAi4Kb/gY594A4e4ltXLCmbV1gVzhCYzWin
	 VHHLhQf109V4sE3EFlsucxFHGaQRnvMU/+/KBe5he9i8+yHa0XW3wwvdetsGYNZ0izw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795894837;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:Mail-Followup-To:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=AHnTPMtbz+vHuSoHDyt2UgwGrX8MeB4+2PRxiDzGstE=;
	b=DGr599aTAcUEhfRI81/1Mml1FFHpCWoHyaV5GyPva4hjloguqZP+ZrfYJoBWblJQHpn3
	 V9gtTVV+1iheXksPOsQ259ntjA4koh/5Z28B0Ve8a4Yww6VdqFB1nnp+K1tWpVnsDgUxR
	 t19sO/Y6qKqUFRcvcaaGhX7G8V5wpRNTYZUOOsGOQ3pKEvGGmwOJl7o1b/Hgf0uMoeINf
	 6swtihQgBjTXxSHeYVbBW16RjeDeLOAZ/6tGjckbRh6HpulhtAGPedr/BAzcNBhTzMkDh
	 favMyhdC5uepHcHMgaxuE13Rq48giIUuPI44Lb71ZuaH3JtGC70ugWfxQXt5HodE0Aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cs.cmu.edu;
	spf=pass smtp.mailfrom=andrew.cmu.edu;
	dkim=pass header.d=cs.cmu.edu header.i=@cs.cmu.edu header.a=rsa-sha256 header.s=google-2021 header.b=KlZJx0UR;
	arc=none smtp.remote-ip=209.85.160.174
Received: from mail-qt1-f174.google.com (mail-qt1-f174.google.com [209.85.160.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83042606A323
	for <stable@vger.kernel.org>; Sat, 28 Nov 2026 19:40:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83042606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cs.cmu.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=andrew.cmu.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cs.cmu.edu header.i=@cs.cmu.edu header.a=rsa-sha256 header.s=google-2021 header.b=KlZJx0UR
Received: by mail-qt1-f174.google.com with SMTP id d75a77b69052e-55d2f5f1e26so99530531cf.3
        for <stable@vger.kernel.org>; Sat, 28 Nov 2026 11:40:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cs.cmu.edu; s=google-2021; t=1795894834; x=1796499634; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AHnTPMtbz+vHuSoHDyt2UgwGrX8MeB4+2PRxiDzGstE=;
        b=KlZJx0UR7UGzsSH/+ATOcP/6I5FS+rIrMLoDva3ynKfPnJUvEOJFyJ1/UdISA12tTu
         8dVNpprMqPoGRT39tjfsgzQ7yWL6swgQ4NsF6YRNEi/lSo6coPxetRZhysasbZFFeu+V
         UntrAr7rG4hB+amvLjV987Ek3RveDGQTW5ZC0WQNL5tsm4VYQ4ZKInqJijyXDD4ml7Z/
         kDnBGsB6lHV0ijt7uXOBuMVJSX+bqAXa11tGGQdXjzDTr09nfZ5URPwSWez4rYgxtA02
         Clh1eLIAYIaAzujwbL+gj9oIcEbRDPrTtEnzb88cVbmL4erbM+wOafmxdtmBY4n4BSRK
         gMsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795894834; x=1796499634;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=AHnTPMtbz+vHuSoHDyt2UgwGrX8MeB4+2PRxiDzGstE=;
        b=z3mnjmc3dFbm0hY+m15ysfSRo4/WkhLmbN1Ai60tmv37g8qGFyf0YBSX+gqCdjLJbz
         WwqR5+5hKfmwVUxyeRaTptwzQ+FKQ4dMLoUX0EUyILaYZ1t9OMJsXc1vxuw9l0FmjQJY
         f+vQEHnPlYpridBLGOPNf+sj7ItlOaxI65zite0wLG7IzP66SshEriA4gD1TpzVwezn0
         HXiwzA9jo3nIN5NnnipZHXl4R4saqnFnIYMhUyJ4eRX/3yLdP1kPWNPhtHa42qFeDsbM
         /FFd6IvTk3TulY7GNqV5nYyR31t+xvgfAa4yddm7ySirGIiVsEWHym97axZS5s6i2ged
         bDig==
X-Forwarded-Encrypted: i=1; AL+hErEBofrp3rQavfyTjpdyxlJzvJhgk2uJCWXt2lMOtx0Rm1P2pkbx7fYDIFFCjPd/Zx7tWEAEnk0=@vger.kernel.org
X-Gm-Message-State: APuU4Z/1K7OJxdIMR4S0AxvZf4bSjXcteFS9rn6zwejDiz7t3A7GV0A7
	IbRnnCU4i6iHtUhdCKVmWaGs0uXbUSSUq/Jqjlb4MYIYFLSZ+Z1rJURNSdRz5wCrLg==
X-Gm-Gg: AZFdTZfopdd2j2oIGtZy25Uu59T9+tIYo8JE9D+z3uJgbDOi2cRW5NQLSQ7KVb1pRNT
	cnc1XTJHAGig6wr1F6wOvL6BVmJjbJAiB3RTo27nLV3KIKFXtEAqG3Qs9iIeu60eAh2RHcJVrn0
	3B+fc4CYwn/A/Zj+qmznjkusiIo3S0RRcguTnLf8ZLfEe5GwAqEQ88Z75VfySEc7Mn9F0XZfbN1
	xcD8dWyZKHmJFy6K5auMJ32rBR6c2dFYKE+TbW7AAvcSsUPKCmbX2AWDIXeeqiGuIa47Lb407eY
	1wvwVBe0x3qlL+CBGUe1bek/5jG+QlgfjylaWFhNjuGmV/ac68iNeuJlhVPfYejbtE5T7A9Nmfv
	6QgpeLzHfevUcBgUKb0la/ZLb4x8wErxgjWVII+URWeCLWCwToQH0y+Bva2QKAVgmOqhm9V0KwL
	3NsqxJ4Z2XlbM5Pe1zQSbJaTJKA8Np+LgRSb6fkn272TG/poQbOKh7Hlb1mLP/NJ1yJeUa8vj+9
	qrP0Yrv5j9SmZ6FazmnS/Z43Ktn464PJR7NTVoCW8FI8mzt05iGBsBQ8EkgH+WIOpkS7BGvsC4v
	r23LTb9TOeCCvQ+V9wOFOXY+Vt821eI7f5nvl+sPFOG+jDhoefhvjCdFtvEuDDMgkPEOb+k=
X-Received: by 2002:a05:622a:1b94:b0:55c:4382:7c4e with SMTP id d75a77b69052e-55d76a2685emr533288931cf.16.1795894834381;
        Sat, 28 Nov 2026 11:40:34 -0800 (PST)
Received: from cs.cmu.edu (tempest.elijah.cs.cmu.edu. [128.2.210.10])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55d7889ea4csm239456721cf.26.2026.11.28.11.40.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 11:40:33 -0800 (PST)
Date: Sat, 28 Nov 2026 14:40:20 -0500
From: Jan Harkes <jaharkes@cs.cmu.edu>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
	David Rheinsberg <david@readahead.eu>,
	Hugh Dickins <hughd@google.com>,
	Vlastimil Babka <vbabka@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	David Hildenbrand <david@kernel.org>, Jann Horn <jannh@google.com>,
	Alex Shi <alexs@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>,
	Pedro Falcato <pfalcato@suse.de>,
	David Rientjes <rientjes@google.com>,
	Rik van Riel <riel@redhat.com>, Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>, Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	=?utf-8?B?TWljaGHFgiBNaXJvc8WCYXc=?= <mirq-linux@rere.qmqm.pl>,
	Arnd Bergmann <arnd@arndb.de>,
	Stephen Rothwell <sfr@canb.auug.org.au>,
	Muhammad Usama Anjum <usama.anjum@arm.com>, linux-mm@kvack.org,
	Andrei Vagin <avagin@gmail.com>, linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org,
	Chris Mason <mason@kernel.org>, stable@vger.kernel.org
Subject: Re: [PATCH 1/4] coda: never point a file's f_mapping at a
 container's mapping
Message-ID: <20261128194020.lc5sblsbe6pvv5mm@cs.cmu.edu>
Mail-Followup-To: Andrew Morton <akpm@linux-foundation.org>,
	"Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
	David Rheinsberg <david@readahead.eu>,
	Hugh Dickins <hughd@google.com>,
	Vlastimil Babka <vbabka@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	David Hildenbrand <david@kernel.org>, Jann Horn <jannh@google.com>,
	Alex Shi <alexs@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>,
	Pedro Falcato <pfalcato@suse.de>,
	David Rientjes <rientjes@google.com>,
	Rik van Riel <riel@redhat.com>, Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>, Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	=?utf-8?B?TWljaGHFgiBNaXJvc8WCYXc=?= <mirq-linux@rere.qmqm.pl>,
	Arnd Bergmann <arnd@arndb.de>,
	Stephen Rothwell <sfr@canb.auug.org.au>,
	Muhammad Usama Anjum <usama.anjum@arm.com>, linux-mm@kvack.org,
	Andrei Vagin <avagin@gmail.com>, linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org,
	Chris Mason <mason@kernel.org>, stable@vger.kernel.org
References: <20261127-mlock-madvise-mprotect-ai-fixes-v1-0-e46b2b1eb435@kernel.org>
 <20261127-mlock-madvise-mprotect-ai-fixes-v1-1-e46b2b1eb435@kernel.org>
 <20261127124428.f1f66c6244d3e5c2811f56de@linux-foundation.org>
 <20261128010821.irhzl7qcqahz6onx@cs.cmu.edu>
 <20261127222308.a372076fef9e470ea264cbb5@linux-foundation.org>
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
In-Reply-To: <20261127222308.a372076fef9e470ea264cbb5@linux-foundation.org>

On Fri, Nov 27, 2026 at 10:23:08PM -0800, Andrew Morton wrote:
> On Fri, 27 Nov 2026 20:10:13 -0500 Jan Harkes <jaharkes@cs.cmu.edu> wrote:
> > > Yeah, I hit this while getting
> > > tools/testing/selftests/mm/memory-failure.c to work on all Linux
> > > filesystems.
> > 
> > Did you test this without the actual Coda userspace? What was the
> > cache consistency model your userspace was using?
> 
> Couldn't figure out how to get Venus working (I wouldn't know what a
> coda is if it bit me on the foot!) so a mockup thing over tmpfs was
> used in place.
> 
> <tries harder>
> 
> OK, reran with real Venus and a writable file on the server.  The below
> repro makes a writable shared mapping, then opens and maps it again
> while the first mapping is live.  All 300 first mappings succeeded and
> 299 of the 300 second mappings failed with EPERM.  This uses one Coda
> file and doesn't depend on Venus changing containers between opens.
> 
> That one-line-removal fixes this up.

Thank you so much for running that test. Rereading what I wrote, I'm
sorry for my tone and truly appreciate the effort you put in reproducing
the bug.

Now I am really confused as to what the use of file->f_mapping actually
is. I thought I understood how this mmap stuff worked, but clearly I do not.

> I also hit a lockdep splat along the way.  That's also appended along
> with a slop-coded "fix" which I haven't even looked at, sorry.  But it
> did make the splat go away.

Sweet, it may be slop coded but it looks good. It fixes both the lockdep
my moving the upcall copy_to_user outside of the locked region, but it
also corrects an obvious bug in the error handling when copy_to_user fails.

Thank you,

Jan
