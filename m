Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796476007;
	b=iPvnT3X0IhWYPeTNqwq32xWa+CJX/iMH3RvZM9NxcaBb/g6R7uJho1FC2ceHjkZ83OMq
	 VVXkvq9jf7FIa09ljnBnz2cbFcP71W9OqrQEiwWcDC1xwzaVlZ2UFF+93tfbzVzIOtVks
	 WTnUsR5Gaz8EYzfcGESptNtDJ6GvfAEhe8H5sh1wSGjPLdtBCm4xUhDEX89NhIS8i5I82
	 m0CgljhRyK3e/JKMoyginTi0IURazhpWcko1mqZIGVH5mjAANtKUhHRck1Sw9v2dDecEA
	 2wpG4QHHI7dHZskJrCaarAMwdbAO5Xzw2ksj/ulBfEyPJOMhYimBdVEK9bkbQTInVKg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796476007;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=wlG4cCyt7CMeGEwMtTZvk+8mjeewglO460tUU6yds90=;
	b=diCAnJjs5NYbqIzz/PzLrZK3JT5AFXvcdehbPGic6834rcJVoTZqKPNGCstpFXiAJL3k
	 GlLDkSX1JjP2optgbrDfL5apzAxO8LCD164Gz61Pasgar5jHr13SQrwavTbWLz9D8Kilm
	 7nCzc1Gelke8hZAbfxUrQJub3oKbcwy8nttaYwCIeHpEudb8T6vtRgv7kyMLiR/bqjG78
	 BMpac7hL46kFXG/CmGC3FkXp4jVLr9CdFzQUuYsWm3+sLEUiewdDM9mV2DgOF79VHfaww
	 3JLfLkMoLPUDRiDF1FOMyZYPVvwUOQYLGYa1VwlDvCSk3XCl1cUDh9pPv58sFx6xB7g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="UP92YnL/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.51
Received: from mail-yx1-f51.google.com (mail-yx1-f51.google.com [74.125.224.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B93D8606A322
	for <stable@vger.kernel.org>; Sat,  5 Dec 2026 13:06:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B93D8606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UP92YnL/
Received: by mail-yx1-f51.google.com with SMTP id 956f58d0204a3-67da564d9f2so2085569d50.1
        for <stable@vger.kernel.org>; Sat, 05 Dec 2026 05:06:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796476006; cv=none;
        d=google.com; s=arc-20260327;
        b=DV/lNQCMNapVOsr/fJzd2NxPzCE/683m5NJ8EpMj3WMd9ZL7DGL4mrzT+GUxaVnMGq
         OZDJRt/Ck3eF/BgDlgFhVyoPCH9cfzJhWs/jWtJh4hMZ/pCsAbI1W+2YEMoYNzJOuRGP
         F8ODHdbGSRc6JPOIZg10Ju7ImOyEEZ3jVbHXOMWgzYKMxyA3PsTR/xw/cFERnQUz5uNN
         93Yj2JFUKsyQGgtzIfIlIfCB4a8KTNP0FEaGp6ag+EkP2rtNhsbTgD0zF/b8xZLN+NdT
         z0NOb+/4NEaJpA7FtDtamw+3iOFMybK3llNitlCXUfq0EnfS5sbgGVTPuJHd85WIGz4F
         MIrA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=wlG4cCyt7CMeGEwMtTZvk+8mjeewglO460tUU6yds90=;
        fh=9u4xj1heRogH64Mwz6dZ3cDd7HGOUReKmhNNaeaI4ic=;
        b=AczahyUE0g+I9r7J5SJxo6k94AtCO5LLdhzbutTxqPwOHguXrH5KfTErXiqh+dyPfn
         I8tHvbDzniaVlNlVuWElK0loScd+jL2B4mvD7F23Nb721PSKrbvIBV/71KZxMThFbQs4
         dBhEioXdyf13lMXuGMHWe0WayBEjTscvqolOU0J7/k5Fikj6lJj2qujJ6YjmgB3FwO6E
         yHiVOipIWYWlk1YlUJL0WdhRtiHfduvNTP33uqrTaWk/MvqOc+1cOmnAb9WGvgRvxMwz
         ZquU+IC6ux78C1g81CkDln1obNcVXXdj69KJNyfA2hpoZUNOalFEwouH1tKFXNIXon0D
         +B3w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796476006; x=1797080806; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wlG4cCyt7CMeGEwMtTZvk+8mjeewglO460tUU6yds90=;
        b=UP92YnL/SkxC5Qr6RyZmFIcY+Bug2g1DrqFebyGm2DMXlafIYVdEJC8xWEhGJKGmsd
         tj1K/RTXBbqXI9RcX3GDIs6gfgGf9x7Xf6d3kXMzD+C4vWQByHWbzrVu1cIk0l3693OD
         u95UJl+BH548XSFRE7QCptpyrgmjfGxrH09ts/6MeIML3TbkzyvW4i/ZojH+r0hmRRfm
         wSRa/fp7wj7ZKe+sSZFY5Du3yrjFA2R1GqYsmGUXmiibdERdp/Vad+HcbfXVNxt+/xU/
         uD2NBwfVna8vwCyyShs5FcIKPR1KvFneiAyhmK07xpmAq0UzurfabwtaiyaSbCIur3eP
         r05g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796476006; x=1797080806;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wlG4cCyt7CMeGEwMtTZvk+8mjeewglO460tUU6yds90=;
        b=kVLI1A/pheDaEM1oB6r+KXkmy3L07+NeD8B+cD5b1hLxXOEqI11Kkh38OxXJXVyPaD
         Bp2cqjT7p1YutxYIyf0kWBx8k7X0mVTx0j+Na8eiIhNoY5+2X/bFjDMcKg7EDYdf0A9b
         LteXwCh7Az76ly0eNSbR1EtRwZTcoQhS1taQB3AAh9BkF7fWp0R5sI0JeXvCVhIZerH3
         Z1IgUzi6MdDk+IFFeoQ5lyyOKpDgWCryYu4/9HVLEowQnvTvqAH3UN+0wBx45sNLDAbg
         rxiCUQl+ixSnO3SKP9aN5yz8UQI7dvxxDYNXbmY8NJfJPSuVdYa7zpgbvE+1uoXhpIwg
         +0Gg==
X-Forwarded-Encrypted: i=1; AL+hErHK5AiUXVEWhHoStCYCCpRVaJDap141jvm/UskIiUesPn8wp/pMsbITdQlgF22r0x1GTKYygLM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHjNqsFbFfbwscOxQHqQRybsYw3Wiz9c8uFAUCMurwISsHU6rro
	gV9HHao69zQtCve9Xls/QtVW2KfZMf+EHSipny9sFmLgcr5Ccv2nfZY+tK51YIuq0MfMO1YpQ+x
	2F5xBIEpvBIRJYs2/aYIntoOOEULpOzzNTFm2
X-Gm-Gg: AZFdTZeDak/TRXPgT5aheEnckFSPRGKnAfPNLVufC3zwVvVVMd6hL+r+0phHjMcAyVr
	UTR9ntyxp7RrH5dCngc88oZtoOvM6ln/b5wCZUXwDIpO5Je8uDIkav5byR01zBV50tIMLbLFWMO
	lD19eANzT+4bfhefvPYi/nfMFuBzwjT7eEGlo5BXSUeVe3cZWYAfx8PpoF3YBge80c+Fta8mWG+
	zfLi1kc+nix3otdFBnLIsg+XwngMbepjuI0jWMfeK/n25hUCcEh0sdE/aIw9bBV+8pMkxksnYoE
	29ouvgWR3iWOT5ifDY9AkMc5RlQzlmC4ku0qwbsjAGSELQvJAAd5vwuG1sFpMWPWsAcg7hrsgox
	9owSUNgj8QWqrDd1i1acnUg2TVLUhvga5bm3FNA6U0GJCCafz9iOxJB/5J0emUJLxLQ==
X-Received: by 2002:a05:690e:4399:b0:679:93e2:2002 with SMTP id
 956f58d0204a3-67f724505f3mr1565257d50.80.1796476005850; Sat, 05 Dec 2026
 05:06:45 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAJJ9bXzUcYt5hT8ejxbFW0QwwHdQS=N_RmG8ZnU07=E2_L_P1g@mail.gmail.com>
 <179633199559.40644.16064698474384532671@jamessawyer.co.uk>
In-Reply-To: <179633199559.40644.16064698474384532671@jamessawyer.co.uk>
From: Michael Bommarito <michael.bommarito@gmail.com>
Date: Sat, 5 Dec 2026 08:06:34 -0500
X-Gm-Features: Aa3M54qNP4jRlqqZUH4t-e9-GMdycOpLi__wLSYEF_tpbVDZSq290KY7GJrbdyg
Message-ID: <CAJJ9bXzpEFk5X9=tT0rZYoSrPwgz4S1rPqGNMzf+aEtfsCVP8Q@mail.gmail.com>
Subject: Re: [PATCH] ceph: bound num_split_inos and num_split_realms in ceph_handle_snap()
To: James Sawyer <jamessawyer@outlook.com>
Cc: Viacheslav Dubeyko <Slava.Dubeyko@ibm.com>, "slava@dubeyko.com" <slava@dubeyko.com>, 
	Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
	"ceph-devel@vger.kernel.org" <ceph-devel@vger.kernel.org>, 
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, 
	"stable@vger.kernel.org" <stable@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 4:06=E2=80=AFPM James Sawyer <jamessawyer@outlook.co=
m> wrote:
>
> Hi Michael,
>
> Is a v2 of this still planned? I couldn't find one, and the bug is still =
in
> mainline (checked 2026-12-01).

IIRC, the question is mostly about what Slava wants to do.  You're
welcome to submit and take the bug, I submitted enough already this
year :)

Thanks,
Mike
