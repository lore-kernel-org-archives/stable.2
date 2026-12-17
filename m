Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797535418;
	b=vBgPAWdAjeobMsq3ihYnHRvAsoxTzui9+hzID2EGY+OGAduFv6E/eoUQeKtYzFoxUQxv
	 z5e8NugIm43l6deJezk6Yi1YW/AlZw6oi71xwRThvxb4FsR3g+Fzgo2lClynE8IUDGhu9
	 LeWc3LqYYtiJ9PTUtuLq+aFZ4gSJkF27qLx/BsGsr0Xdzg08+Ti86oqSWRd0Kl8QqYutZ
	 jWfI3up5clsY8dTT6agQsHMPzXIm70zTfTrFu7JBlCNiV6fb1CMy4SN949IqVoqEPN3jX
	 CTOaceR+KM9Cu0/4KAte40geZXQEpvqjnnawNHlDsLhHELtMZuCjrlEtJMHZMXJko8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797535418;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=BGhKy/AJ3W8FwKQMrtscgTld2r7l6aB8ivXjoERpmSs=;
	b=KX/ID4HB7jqXvQs3X7GLTELdrtIGdD1ENTE5hvNZ8rUXq/Qc9dkkUAuAVR5WvhXSxVP0
	 ArYqaKSFShBnhwWOB6BJojVmDOgheFCpU3UZweSFTtW1c1N8i5Jb25HgmZNbqnUzMpxc1
	 SGOKZ0ZRp6s+NbpMeFJqEEk+3/dhjsWITf2pZM7u9SDGsWerpgDSNa4mocBjVq+SJQtya
	 gTolbBr3FeXpnBVB5enxSoVdmLkD2h7WhLJ7qzemwOk88iTbdKHqM4dTuYKlOqcVWo21r
	 s5bsHKRBgTQ6xzaYaZrHCjkNzU4i5rON8gySjNYM8gx0l+2ZmYPgrXSBw6BLf6iQaLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=NKkEjji5;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0615606A32D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 19:23:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0615606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=NKkEjji5
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-387486ad5abso1916844eec.0
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 11:23:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797535417; x=1798140217; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BGhKy/AJ3W8FwKQMrtscgTld2r7l6aB8ivXjoERpmSs=;
        b=NKkEjji5XjWqmxjgeEHOgtUOeRVDOgdt+oRz9kX0NO65FVrIigtRbukYDvWsprM+kP
         z+n+YJpxqPFPvYUB4MuxUmtRQJZ3gzGmGoRAcmqYSMB9Hu7Mnhrn+b+9WZdMT8vrlFaM
         6MrtEHl7901ggNWTSark4XYqef2yqQVz1felE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797535417; x=1798140217;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BGhKy/AJ3W8FwKQMrtscgTld2r7l6aB8ivXjoERpmSs=;
        b=elqHTFoJn0vahlesZVh0BvxoGygJ3QahFvEBknfDy1/AkKnGmBbTwOosr7lAihidis
         qb+necjgNQ6a8j7qR6o8nyHbVSAX8163QmE+wNEqF3WRhJtBR/3A06BN0Eh2hWC/oFHH
         5RVA0I/Fve5bNOyq7NQLc/Za4FIow+jvYgdxsWzzOvbAXUZ/e8WNHFFVSQMCUyZZ2KAR
         n311scJA1BPU4fMJMWz6fsW8CT0kHs9EVvRPqnmSLUFBXLyZ4Zpy2BfDF+MGHbmWLjW2
         rdol3Dg1Nuft1Yc44V7Uem2ccRyUP5yh59DRWcXAQP1rmtXIfgqDLGwoMpkVBBdYhUQ2
         hEZA==
X-Forwarded-Encrypted: i=1; AL+hErFbQEh10rLmjz6REzMmYcovUQClndtKK/pjWo0pVDjW70OOyJDwiOF9XcX+6CiZiIr5xKpZmqw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGBXtI03ZLFc7EQ9AARNSpqCAwh3UIgdk7RnZJW3sdvco4DvEUc
	B91SchEAeCsc9yRRwUFChIq3slyeSQfama4DkBPWOIp9ydUR/Zzl2kvDrog/uatIiw==
X-Gm-Gg: AZFdTZfjShoS198EjxJHi6bDFknhbxwEXSjKD0z5MwdJtR7I35LmEReUzB7U7BsqmT2
	CJaqhnmrPBKDWwQ9AidQ0jjvJ2LNPcyR+kZ8ZhlCX1onYA/zEUFY1C+B2lxjzIgBqRfBhAaoU4l
	K0JG91FWsKoteUxIOXm3doq8xK7NyZ4XHwcOA7cQykHIKxl+/fsnbMZv/NwcJcZq+C6QiultJHx
	+0lvjU4u7VXEBAROaijTj+4fW3c+XDkyoR6KApQwLkkleXROdXEp3MTHN/1BRsnoNmeqtcmHc/d
	/IuSjbjfxiObGrNjO2C3qPnGCljEnMTMr1VesZumCVAI7VTCkmk6N/kmii+LTS4qV057JLTQkw/
	kulA1wzeXhg+c2kXCp4186EWZRtEmHxTN42EmqNoHic2uKP4DOx/WZP7U08EBNQxjvagPr5kGnQ
	1iaFg0GyFwF/lA6KB/aIwutWsVrpEG18AgdCzNQgwXje/q7H6UF1zMi+cTFw8afms7vpRTq18pY
	znry9feVKYj8fsUlIGVpKj3zREYPH5kDtXJRp32BcHSQbvVtk8MxxFRjfYD0AL+Zya/TsA6sXWG
	0nDwTdWdw6r9xfSWlDpQV+ESL305f4R/l2OjKIiQJm30cjAccIboyR3EYb2FDlPMwcPRBgft2Bc
	5Vx+lD2xent38QA==
X-Received: by 2002:a05:7300:a194:b0:386:b7d0:adb3 with SMTP id 5a478bee46e88-38a72668911mr3190995eec.30.1797535416767;
        Thu, 17 Dec 2026 11:23:36 -0800 (PST)
Received: from localhost ([2a00:79e0:2e7c:8:7cf1:48c7:e438:8765])
        by smtp.gmail.com with UTF8SMTPSA id 5a478bee46e88-38a419c9fa2sm24222410eec.9.2026.12.17.11.23.35
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 11:23:36 -0800 (PST)
Date: Thu, 17 Dec 2026 11:23:34 -0800
From: Brian Norris <briannorris@chromium.org>
To: Heikki Krogerus <heikki.krogerus@linux.intel.com>
Cc: "Rafael J. Wysocki (Intel)" <rafael@kernel.org>,
	Augusto Caringi <acaringi@redhat.com>, linux-acpi@vger.kernel.org,
	christian.poetzsch@kernkonzept.com, mika.westerberg@linux.intel.com,
	sashal@kernel.org, linux-pm@vger.kernel.org,
	linux-i2c@vger.kernel.org, stable@vger.kernel.org,
	regressions@lists.linux.dev,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Andi Shyti <andi.shyti@kernel.org>
Subject: Re: [REGRESSION] 6.12.119+: USB-A ports on ThinkPad T480 lose power,
 EC.PUBS power resource left off
Message-ID: <ayQ2tl7VYXNDyyKu@google.com>
References: <CAJZ5v0htQdbmWBXgVsNeH3urtDsirtYVXxcn8CWxysz_0B+96Q@mail.gmail.com>
 <20261214035628.2306816-1-acaringi@redhat.com>
 <CAJZ5v0g5sZ9kL=k-QU2rJw6o=QM_WXE82mkopN=A0dYmOc88Gg@mail.gmail.com>
 <CAJZ5v0iTve0_1H4geQ=OkYdqKrAHX2Z1pDmYq-Rk0e79B9mf7Q@mail.gmail.com>
 <CAJZ5v0iF6e+3--mLy7xhfYQW0280cr+G-1EVB3BHYBBdMQeUwg@mail.gmail.com>
 <CAJZ5v0iHf2dpEuqLMVehiXv2p6woZJ3bLsztX8RxpyZjZrL6Tg@mail.gmail.com>
 <ayQyh-CFDAVJEjTz@black.igk.intel.com>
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
In-Reply-To: <ayQyh-CFDAVJEjTz@black.igk.intel.com>

On Thu, Dec 17, 2026 at 08:05:43PM +0100, Heikki Krogerus wrote:
> On Thu, Dec 17, 2026 at 04:21:55PM +0100, Rafael J. Wysocki (Intel) wrote:
> > I think that i2c_dw_probe() should just leave the device's runtime PM
> > counter at 1 until the above is addressed properly.
> 
> I only started looking at this issue, so no answers yet, but git-blame
> gives me a problematic commit beec6b0a30da ("i2c: designware: Use
> PM_RUNTIME_ACQUIRE()/PM_RUNTIME_ACQUIRE_ERR()").
> 
> I don't yet know if it has any effect to this issue, maybe not, but it
> changes the behaviour, and IMO should be just reverted.

Oh, definitely. It has no justification other than "straightfoward", and
it's obviously wrong about "no functional impact". It's also likely to
induce the very things Rafael is trying to reason about.

OTOH, Rafael also has a point, that it looks like this driver really
does not want to suspend here -- so it should hold a persistent (not
temporary / probe()-scoped) reference. Its state both pre-beec6b0a30da
and post-beec6b0a30da look very fragile.

Brian
