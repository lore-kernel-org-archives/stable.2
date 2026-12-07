Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796657480;
	b=Wu05kmjBi5yyLrvPA0buuw0l7aZZtQcRBtkOulB6O1NjyUk12ohUPn58t1hHgzPJfPI5
	 Fb8vFy1frWU5km2zSR/8hhdpY06tPGBRTIB3tQYN60ToYVw4BkU97UlG6l3tjwfV64MCr
	 eoDn3ORzTQtruzHACRmBHJPpkvJb31AE7Mq/R4A+DtEEzjEm+cTmGBJ9zVHyzf9n3LJeN
	 R1tueXLg+FdgNhnGQ88exiLF2FMh3cUEJlzBdP5T7yk6OpxdSbtiPZIU1DvuG9Q5HvQrn
	 tDnwPYF43pMOT2OmQIDBrPpGIy11ZFFmfJOgrx+6/PeC/yy8jW5HtLf5hhc6LArAdYg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796657480;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=utvhWFrGeLyjPiEyV3gyWGhTOY/1yTTsyb0XULDx/sY=;
	b=14fUKXDbEiz+z9Hf37pyPXhV5T4W0k3NRYhARcdVq6YrRrf2caXRw73fc8r9UG8Uawj7
	 P2l6vNzFPNHqKAs8tfzYUqm92imiak5aJVSZs0SgK+DF1xD293appWpRRzZAsvJgdcZHs
	 20V2vV8cN6wwwgKsJHTZ93v1dlGN30HLH657P0y9oQxABW7xy7/Knc9YIJz4qbj79bOng
	 eDyvj3uJh3vUEZsz40Pa1j5PrjGmdf5PcW+xL0rDaJ+JZ7qaEbLmcpJqeYB34IPvmVn0r
	 OXcl94ydrpT8iRxYnvcMVwxDQ1aoTLLZUABfxp4jjggKDTl85jhma1IJp5nYGKxpBxg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Gu3UOK0q;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A15E606A691
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 15:31:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A15E606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Gu3UOK0q
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6b894a5ce3dso4612943a12.2
        for <stable@vger.kernel.org>; Mon, 07 Dec 2026 07:31:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796657473; cv=none;
        d=google.com; s=arc-20260327;
        b=R6uJndJbEj2GflxO665UOxyxLEsM2/xlDUkI+TluKH0W7Xn4e4cPKcAxp0NDlBj3CD
         GocEdchnlQEcjcBD/pSdoI5dWeURR+JKCods0HT9MnET/5gehTWJlW4K5upiuYdfGJMh
         3MdKUHDjlnMth1objsqsyJu8AOnUhTSHiihsABxdjVrsao6bCx/QiF8utoWIVxh3qw26
         vZl3OQqrT4Cec2Y4wwOp24TMfisFvgCv97QUqH3HwSphLX12vSIIyUptc92Q0FMYNr9v
         z34UHPItGmYvNF2zHdzDrkuna3dSGRVuQ/F3zyp0vhEY+1uO+3vw2RWnXKA0qYboZOKL
         oGpA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=utvhWFrGeLyjPiEyV3gyWGhTOY/1yTTsyb0XULDx/sY=;
        fh=xitPzrlFeKaOM/gUGTuMNwNchktEFY7vPfkeSHjXH0Q=;
        b=DAxM5YDotmg4pbXSgERxXJcXVOkJkboQcObB3GWFG17/wTMwbwZPCUVzrUGP2Jfy1o
         6XLUqapBfHMWbrDNSLwgfoOf1eLcI0JHBXlRsrjoufvxS4UypFfjrhk1uvx05RFsAOJ4
         +LuL1fZx82CrPkkV0UNLBKrdt/EqUEGT/uu8muGnzab0iE0oCjtlHqL5o3003ui+pHeP
         ieD5olrqSL0Ba+H2QXX/CWNUjasFl+1zTZT7rWgy5Rj/O2eZMqI2aZZcXVXwVgZBeuSl
         WCc7qShODGAB+e+h7bifTMAWL3D+uZyDyKY46X+sIDJMe91ukoJOyvJT0fpo3TEju2PW
         2pag==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796657473; x=1797262273; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=utvhWFrGeLyjPiEyV3gyWGhTOY/1yTTsyb0XULDx/sY=;
        b=Gu3UOK0q3xookYu2uT180H8T8TnBJ6cunxOB2Yg7zPgmS1H3V4+RIk9H/oRpmKWpXt
         ox2q2hxMWrG2uHOrLNq53Mm6ouZap1JecQOH5ZVd9xkoqJcL38ybkSrhZkO1olB9+t41
         miTG6bb032EHxB8/FmF9pwi5J3k4DVlX44lwLzH1QKu67vOd68vyqbLOKmb16UROgQiZ
         xSpVpyqeZ9+bhrzkn0PD9DWTSs/bcFDVL1TPpXIoUQFqIcP9z14EeeS5VWj0DiNjVpDP
         hnNbuwf2YHGQxwO7c+Dc21VWiqerDS0qzyVQNna/ptJsyRLgsYA+rAfEa/+XtpiStr+f
         rRvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796657473; x=1797262273;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=utvhWFrGeLyjPiEyV3gyWGhTOY/1yTTsyb0XULDx/sY=;
        b=mbo294DDshRwZYnkKbgiQkBs9PcEG2gUscxNoghkxeN8MqO0xCxkhbJElzd/aLNQkv
         RRTSuaklWsXNe4cFy9I1n4VC0jzpXtFLQOFgEiIQVKWDg2qMcmrrXxeoJVmEX7sENg7O
         1hEl4Piahx8Ew5qkmFQ9YTPyigoPO3LMPnEnQ8Kwi0Q+yo4l2y4SYhyhBa6H7qPSk3Du
         xYjini+pa3gwUozL+pOCRSLUKxVvVEqXJBHm2Ijd2SNU6Z5etA7QA3TW8DIwagLMU5Xo
         xtCA0XvOshW/rCGKBa3tdjF7/oNdxQz8LiNLAZUdVaqwHwqBZIxZKwzNzczBzQEeOg1S
         N3PQ==
X-Forwarded-Encrypted: i=1; AL+hErF9Hl5761PimppkiwNuRQaYwPVTQIz/Qd6oJ64+YCtTUAoOI9YiIy9HSKb8Qy5C5Ah9N0g73Ng=@vger.kernel.org
X-Gm-Message-State: AB4q+uF/ZlT97/96QExH11gSLbVSriUjLm3cWF3RhpwCefRRsHxWf6I6
	exnSc7Iplanmn4XolHDDo5+KQLNjHSo967q14zMhSHCX8+wq9YtEdAJSnFxaxEfDJi9FPFedGzl
	lVp7OhmxaeybMlbhdrI3Xk5pyKofI3zI=
X-Gm-Gg: AZFdTZeVfP4ZARRZPZPVEhwCl7r47hzJ5GNS3C231dmVzdX93OZJT26nMyRQ6swcEEg
	kbHNRUh84vPdWnzf5k9xArAyBnoa+g+fTGZdDxU418moh3KFwUp2dV7dYsYkih6a0UlQF+seKHG
	zlcgYcZB1a/lHHv8FUsmiJQMYarPFeTnC3aMv4tOSck9jPDbUBulLBj/aXBHSlMPf/uPi4gCRrz
	rvDgbhYAneJ2UgXpSGa36onFxnaXevs1vdSMwM4mm/h3h5HTzO+RI4tflD+ALzc5TZCqtFOMung
	ZlzPUfWXWdRergZTZ7CFUANc+o9jEN4vH/iieTXS49vRjLpdJ8gPLHPyiiXO/SYvXrt+oH7Z0c1
	LGJIWHlEdudHy0q6KFFOl2cmeiooBzyaApnAM2NtWKjNN1HQCsokgX9So7W9SvIbjJs1mw/dSe+
	WavOk+ZMjKOKJZoJUFpy3NrSZBiV9H4yqofkSVOBLiJE2RB6SRpg==
X-Received: by 2002:a05:6402:2713:b0:6b8:7e86:3e90 with SMTP id
 4fb4d7f45d1cf-6bcc2254933mr6524952a12.38.1796657472425; Mon, 07 Dec 2026
 07:31:12 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207-work-landlock-tsync-v2-0-c81abb696388@kernel.org>
In-Reply-To: <20261207-work-landlock-tsync-v2-0-c81abb696388@kernel.org>
From: =?UTF-8?B?7J207ISx7ZiE?= <ihopenre@gmail.com>
Date: Mon, 7 Dec 2026 22:31:00 +0700
X-Gm-Features: Aa3M54rZe2OWJsGpute8yxiYytYpZgr6cnnAbDg1OEfj-8PjPZFHYP1VSFUuFAA
Message-ID: <CANTrAmxg9CGpJMB3pmEPvYvtUSF6kqkSQGdFxbzsLbhTGFSU9A@mail.gmail.com>
Subject: Re: [PATCH v2 0/4] landlock: serialize TSYNC without exec_update_lock
To: brauner@kernel.org
Cc: linux-security-module@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	torvalds@linux-foundation.org, stable@vger.kernel.org, mic@digikod.net, 
	gnoack@google.com, oleg@redhat.com, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Christian,

I applied v2 on top of mainline 20eef29b7c84 (tsync.c and tsync_test.c
are identical to your base there) and ran my original reproducer again
(x86_64, KASAN, 2 CPUs under QEMU/KVM). A uid 1000 process calls
landlock_restrict_self(TSYNC) while a sibling sits on the parent side of
vfork(), and root reads its /proc files during the wait.

Unpatched, /proc/<pid>/stat, io and syscall block in
down_read_killable() until the vfork child exits. With v2 they return
right away while TSYNC is still waiting, landlock_restrict_self()
returns 0 once the vfork child exits, and there are no KASAN or WARN
splats:

[poc] while TSYNC waits:
[poc] read /proc/143/stat: returned (exit 0)
[poc] read /proc/143/io: returned (exit 0)
[poc] read /proc/143/syscall: returned (exit 0)
[poc] read /proc/143/status: returned (exit 0)
[poc] read /proc/143/cmdline: returned (exit 0)
[poc] landlock_restrict_self returned 0 (ok)

tsync_test passes 13/13 including the new sibling_in_vfork, and the
Landlock KUnit suites pass as well.

Tested-by: Lee Seong Hyeon <ihopenre@gmail.com>

Thanks,
Lee Seong Hyeon
