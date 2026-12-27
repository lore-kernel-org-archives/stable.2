Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798357084;
	b=wt3gdm0ynU/8nFMFwG7y29bSWFenvdzll2Z6exF01WXcW6rqvp4F/YfwxoUCK+ChhrPp
	 Qmt/Ux+wUidUrzKbEkReesF9EVUlUrIFJ1e4Iu5mPpBmKPU0wagg/TowhZhQTNZIhttDx
	 T8rniYWYHhH+tvuFefzo+QkQ38siAbmlCBhIQ1CwGkSKxwYctKNV/6FwXuEoBXW+1StPo
	 EYtwLCWGtY3/wemxdQU41YVjDVV7w4KCyhFzjXG8AUDoEZvHL6W6dtfBlexHZPrLq10XD
	 51oHlVBK6SKOAsc4egCyUzPl1Zn7tCqssJpPedIsepB8ldmuyLC7iXIzbcwcUam4iIw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798357084;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=8HioMGyWJG/Jk94zU8yexUOZoFyqp/WIHGyU3HyNvug=;
	b=mcNWJwjHkCKNOVwdAxGocBQzL3jWDFkY/EJF0ho76jh8dxZNj/ruYDxdIX9rGd40Vf83
	 T1/s2AClywejK/NPKbz/B2wm2UkSVRASxP6Df1BoemHT8f55wSLpefDGFfjkDQPVoQIVf
	 320QXIE2pKlfSKD2y7p3kjd2v/fru3BGq7ZhP4IoG6BkEfrXdSRIPRkPe5bKR8tiwOB9C
	 ZThyUVor3tbrVMyhjBewiQDRAk7OSIVEgt+W0Zty9vwWP9nFWCkTe1icBI0cT6ktPVFs/
	 EcfdGhK7OQg/PSkrn5vKCcUxDmvLwHkQg3PSukYexNdkDcoIE4UxdJJyxU5rMbxgitA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pDg5I0DK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.45
Received: from mail-yx1-f45.google.com (mail-yx1-f45.google.com [74.125.224.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EF96606A31A
	for <stable@vger.kernel.org>; Sun, 27 Dec 2026 07:38:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9EF96606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pDg5I0DK
Received: by mail-yx1-f45.google.com with SMTP id 956f58d0204a3-681ed1a6cf0so3989045d50.0
        for <stable@vger.kernel.org>; Sat, 26 Dec 2026 23:38:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798357082; cv=none;
        d=google.com; s=arc-20260327;
        b=QQMNJFp3ITMbuX+7y7/8+6kZWTqlVmt4vcScy7sJf03jHR7l2j9xEUXRa4tDqt855B
         1ns8TzWq3C2TXfQHnVZOzuZoPaZroMh02ve6QWtKE2uTuzpsmtKVQI4otCgz/wDlxDca
         it96et9I2f0KJAgzQBU1VbiPOCb+FMP7xuAq919vqwbOGVIwTERKPCQq+X5ZrnD3YEuN
         +OwCKpRm2DTh+IPDqVzuu7MouI9QuMGA4Ko/6C1LBb89e5iJ4MH3RlLB1KKosBHC+FaH
         tYb5NhR/g3bSGRraNe3fV9eZUZWjm1NRJec9lgGY4lzHmEqNZflbjwrir3VsPBUPPV7B
         YdvA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=8HioMGyWJG/Jk94zU8yexUOZoFyqp/WIHGyU3HyNvug=;
        fh=GWjOcEgmF4on8U60COcdxjiIMzSZlicrvGQ9RhZ4sA8=;
        b=BXZoMTzS24FgrRtw1fOnZKaUQxipMrOX9IsGd8w+LigM9T5Z0VOjv+02wUvpkOTrxP
         5AXs9rp2cZIT24GE/LpMrBdUNLIionRJIv/xF917lODtK42Gl3unKPTmNKsJzDfMhuCN
         SJ9gfv/J/DY8wgBBFMwcQmtBbO0fDQam1wMGqH4cFCcf0rwB69oDu6cvcMwntOsMm3YL
         IEnO1Q+67jeiu0IuLjcXcf9ZqnJZRzj+xjj0Bxk4/dkC7o49UHVdTQ9z2dCq4G1NkIZP
         XusS9UKLoqLyfiOFCxmjKp8CyRhJNmLVVlHo85a3917FifgSIuXSs7gFS8Xjmf3NmRS+
         59kA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798357082; x=1798961882; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8HioMGyWJG/Jk94zU8yexUOZoFyqp/WIHGyU3HyNvug=;
        b=pDg5I0DK6jeUpVxh3KevwnR+HbdnQ6fTABGkuVa/hUAxAMh+Gspnm2H+B82CwkLdmI
         VTr6K73uKD7xRIBZZ7KbPMbrGuzkIjL/D6p4Nxf28Qg2oqnShbXK8VoaKDVxYqHu7c4i
         JpSLacG1bh6PfPbwdx3A165fFfYf4pNWRmowHpDMOoLr7fYeg3PJYLQ8bt/xYblOTcxN
         u0UI5rtz7sIBq68X9xTCYk33MSI5bt0pynn9iH9WHI57V9E2wDjh1XntJZmKnCnt9wz0
         SxoQY9SiMupDLxKY0C0EMXZQnt6BBewaLmKYu/M/anXFBaIeR5WXidaZ3Oq+CURjb49N
         BtAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798357082; x=1798961882;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8HioMGyWJG/Jk94zU8yexUOZoFyqp/WIHGyU3HyNvug=;
        b=TfUoVaYx4vrHZTOafLmhnXBov5bnE1FxJgEBkPzbvwkFQ/SCYmYVDI4E/+NTfaT/j+
         segFoTsJ6ifAU5ple4aH/Hz8Kw6HbmB5TsRrsOdFVMXxB/OxSdeYxvl5snOoxXnY0vkN
         Dljw1dbXzXnJQCk3jFVNQNsNOTU1U9vhNxJ4E9E3BD9yQtBF/2SDkTp99hb7/mjRx4oj
         WJHzfpOZHl9Pcy0QL+Hj68pjzM/wdrHU83u2pxqOnbn5Lp8WJUkwca522R1iQmXvGax2
         Zpnka13XBSVXjF7J0EMGz+nmS7DVtRzcLRNx5XXlp14fB2pyK8d0vxGhMxb5Z1hzuKlK
         lvsw==
X-Forwarded-Encrypted: i=1; AL+hErFUAzNmc0mVp95N8lm8Kw0gSs5BckA5kinjMygsc/ZfPWMSkLvj0IVjh8rNjgTNvA/abVl5+DE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEpBQGB2gRfvAYYtOEsNoQeMnxst1ZEBcEmH9htPFbABIQuL5gC
	kSPg1XiMyapYtanQIjQIKXWo7t6vkCxcx7JSnX72tZvpNurjsy99C5hZ8hj5+hoWdMSH4vQJDWl
	PQEYi/uNsBIxtR09QoM/Oj0c/5MVcifA=
X-Gm-Gg: AZFdTZcIggKdtVjMQ4ubFO0Mt4ndgxzUaYBKSqXYFfoSxL69ryzoFqxmEG/fy8xuSOn
	jgG6BbUAucskvGGUKZGZnzPOHoMp2GAD2m7sNaHthxvH6MsNwlSiIR22qOsr4DeQGSnIhnUuspe
	IbpMSIlggPWOX1zG9ctgNapGS8Nu7306Y5P520CMpS/OZPv4uFzOTAkqUy7dCviZ/RJTBlnsRiW
	P4JPF6Zr0tT3lepPHMq/UHhKIteaJguM3T7Cma3oXQoGg9msqgu00f18nTO+UlQZxwDZ0Rcn71g
	6krFoWyXLAneOVHs8eAPopq6AtMhR94RlSRn+I77Qy9RQgK3uN58dPyNjJ1kXQyWavLRi7Y7zxI
	N23J13sDqCKH2yVGPkEZ5t4PIv0pTOjgkg4bQcsK7ayFavWziGpuGJyxgGQ9kXQ==
X-Received: by 2002:a05:690e:1247:b0:682:3091:c0df with SMTP id
 956f58d0204a3-6823091c4e1mr2083516d50.161.1798357082523; Sat, 26 Dec 2026
 23:38:02 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218-rbrue-suez-pvr-pre-reset-lock-v2-0-eb74ddfaa7a7@gmail.com>
 <20261218-rbrue-suez-pvr-pre-reset-lock-v2-1-eb74ddfaa7a7@gmail.com>
In-Reply-To: <20261218-rbrue-suez-pvr-pre-reset-lock-v2-1-eb74ddfaa7a7@gmail.com>
From: Gyeyoung Baek <gye976@gmail.com>
Date: Sun, 27 Dec 2026 16:37:50 +0900
X-Gm-Features: Aa3M54pCDjqJ6hu_eoM7ZBXjXqrc76zgUOk7A679OBX6KE4Jv8Th0Ivoe1KqMFY
Message-ID: <CAKbEzntJZuQOsDM-pr-Q1z=CaD+r=mcxdCAET2gFh9Pnn0CQXA@mail.gmail.com>
Subject: Re: [PATCH v2 1/4] drm/imagination: Release jobs and free lists from
 a work item
To: Ryan Brue <ryanbrue.dev@gmail.com>
Cc: Alessio Belle <alessio.belle@imgtec.com>, 
	Luigi Santivetti <luigi.santivetti@imgtec.com>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Sarah Walker <sarah.walker@imgtec.com>, Boris Brezillon <boris.brezillon@collabora.com>, 
	Donald Robson <donald.robson@imgtec.com>, imagination@lists.freedesktop.org, 
	dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Ryan,

I have two questions about the commit message.

On Sat, Dec 19, 2026 at 2:32=E2=80=AFPM Ryan Brue <ryanbrue.dev@gmail.com> =
wrote:
>
> Releasing a job or a free list takes reset_sem and waits for a firmware
> reply. Neither works in the IRQ thread, and a job can also be released

Why don't these work in the IRQ thread? It's a threaded handler, so I
thought it would be able to sleep. Is the IRQ thread also involved in a
deadlock on reset_sem? Could you describe this in a bit more detail?

> with reset_sem held. Use a work item on sched_wq instead, and keep that
> workqueue until the DRM device is released, as jobs can live that long.

What goes wrong in that case? Is it a self-deadlock? I think it would be
nice to say that explicitly.


--=20
Thanks,
Gyeyoung
