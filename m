Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796125665;
	b=HrhjG9+vLVUzar4UTfxx03Hw6RF8Sz8rMwFB3AS3lu/uXQsu4MrAWjw/hTHgOJIf4lEd
	 beHHRI3kIndDfz9HhEUyJk4oe74JhldZk0Hf62enh9zdTZjhZsIcK0WhxApeIX4m1fEL1
	 9TGCp/o/TMJTznQg4cjeMhKUIRxS6MJcxeGywY8HCmm9UsFRdPfoo59yOqx+qyoxaSH0A
	 tBDpt7Q/5oel9N8mkDbi72Vh4nql3SgsMdB8tFpez8jb4y+/t26B/QuoCWe8UlSXDGvZH
	 bmclbo9cj1khp4RzSnbP3URTqKaVJs2/HHZTPiSAkQHFydSw9kTS4AGuQFVwMmX1b8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796125665;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=6Z6a9UjWqfUGYuWSu05fr4OR8+atuwEoubRdptWQtKI=;
	b=KjexPFCCNNtgIfrwz0lFeE8e8Ra54CzQ/hP4UyC+L8lnd7Wx/ikF7IC0LA5syS7FSlPp
	 bPi/NlmWPnlDPnv/9Ux0UnhAUtSad/Frf6h1r2UhVjum+dOvyJWJ6xYdYZ3kPKrxB8Yh5
	 bjlJZCeASBPM3+Cf0aMVlgt9xX5YBHclGgEzHx5JpEm3CthfKNv2x6vQdk+8MEc088ihP
	 3hRAUgXXnV0hYpv1sajY/GqwQf1RrTTrlvjuYuPE1XZ9KPjx13IudOB+VVMPc8diqO7OW
	 MWz2NFsRPPHj9D49c8dzftbbu9/dDQEgooSYwAEyLR4lPjZD97QaBN/wXGQsJA9qtuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SRRvvVzb;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38A19606A31A
	for <stable@vger.kernel.org>; Tue,  1 Dec 2026 11:47:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38A19606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SRRvvVzb
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f04f61282dso55164335ad.1
        for <stable@vger.kernel.org>; Tue, 01 Dec 2026 03:47:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796125664; x=1796730464; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6Z6a9UjWqfUGYuWSu05fr4OR8+atuwEoubRdptWQtKI=;
        b=SRRvvVzbMTTQMgiEYKpul8pV4WBAnm2WgTISo9SDbQ3N51IRacH3dvHmq8atMpXpha
         F6UdppYESCJpOKVvR+HjbiwuwIGciDL+O0Ew2rb7ZeOPqkM4xpDzyPoTozhiERsaEQFq
         HrShbU3VrZ0NSQvZVxU/pL26TD/3IA9oM0zeG1FQPAeAKbVnaFx4w3S4w4IQ1volnihv
         Cvh1NMMTn4IwM0099aPuesc1TUKcBOO2AsrZ+ce+H1bda1tlY6jhqrXHcjVwlkGPsEU9
         1sAm/wdeZ276niULKlpvNsG8HNce4FN/uWodYnalZx8SiIlS6+EsQ7iqyRzpG4P51VTh
         PA7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796125664; x=1796730464;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6Z6a9UjWqfUGYuWSu05fr4OR8+atuwEoubRdptWQtKI=;
        b=o++DA1i3H8PpRTN+zeThkzYYop+H1kfs5OLZAA/ihiNN6Ui1HRhrKTvKyn8j/iJcYy
         XhQrb8UXfDqVa7ehNGtKevt1QY6+IkG7hadi2B3qGUSqJzJ95fw3XsqHzfohv1TrFn4d
         OZFuPW2B08HBP6uwycmj+k30qvo1MiyrrjHrVwktwvjCn8WLBK84lObwlBFjmd6AtdB+
         oJHK9tkrzbymceZ5DF0wQjS6qp3Oob+YLYBaExkecRwAU69A4Hl8zSlW+j0TBVTSHR8/
         TlYXEqD0kfzpmqa4QntvCS8QJphASlrdUvKbQGc7G3mNELEEF3bdVUqfwOM54GALtHyA
         C+nQ==
X-Forwarded-Encrypted: i=1; AL+hErEhG1S4Wu3H9ctvp1gCJhqKBHoNJYYySYnD1fwYqGXh8QnnT687FYVq66+HdkzqMXv9Nyc/c0w=@vger.kernel.org
X-Gm-Message-State: APuU4Z9neSR57dzLloLl9pDrQCUKJM5xvV7ftWbbr4SD1Q0KUYhxUzq2
	oXqcTuQ256Tm5ePmxm392SVFwfqoNbGy1wz4q1W9GRok1Pr0RiC0CzTXBbjsjQ==
X-Gm-Gg: AZFdTZcAoynSffUriZS+a+WxnMwurY9nKYFOX+yEaimN39bRFhmpDUUQQldNWpr13RJ
	aVJuNlOemC/LzqQxAq6cT3t0UNDMwtXRgb7ks88ZopUddbFMSidzRXTyBNjzqPYUktA87wcM7iO
	4cvolJkmCzj7HMcRRrOykYQQ9RvfBUqbBh+nTWRJsEw4q5Mv9jMpBxBITSs5pEcFeMJueipSoAG
	3s1shl5105d2sNq1iL8f+rwFvoEUOTL4ur+eIO/ihNIY0/vU30iXhX2UvgiVm8hRBYfgU37KinA
	PUdm8Aq+WfDL9y5FQxsqbRPMOM1Dqptk9K3xcyImWBJrtIO/K2eLObnZzYVe8Qb6BnjjNt5fWbe
	aihoYALYMJHbg8QuntO49+BOUf1SSlHrs0FnUV5TMPtm7D5ZRfLBWGF1QO1QQBCmjqD7XTSF9Bp
	zj6ib0p0+cADkPl3dRthu6S0vzIdFgS9gUlbEFTnaIKvpQw2Ns87Q5RQke6PHso8bOC2dE2RHyJ
	8BXJtwfPdFrR51DbQAyBCBHhbeDPd6ahlnDucgRXTZzVEgcTApvHD4wWr1qYjph6h1wLddrZizv
	Lj8DuXienwTGNOnTKm1M6bZmYRau93t2c9WtFy84ZHkNdxI=
X-Received: by 2002:a17:903:607:b0:2f0:2c63:69b2 with SMTP id d9443c01a7336-2f03f17d1femr244634545ad.16.1796125664274;
        Tue, 01 Dec 2026 03:47:44 -0800 (PST)
Received: from [169.254.42.106] ([113.200.174.74])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f120282sm179690105ad.59.2026.12.01.03.47.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 03:47:43 -0800 (PST)
From: Zheng Shuhao <viennaoffh@gmail.com>
To: hch@infradead.org
Cc: linux-xfs@vger.kernel.org, linux-kernel@vger.kernel.org, cem@kernel.org,
 djwong@kernel.org, kees@kernel.org,
 syzbot+e7f24354da9f7915bc54@syzkaller.appspotmail.com, stable@vger.kernel.org
Subject: Re: [PATCH v2] xfs: fix slab-use-after-free in xrep_newbt_free()
Date: Tue, 01 Dec 2026 19:47:39 +0800
Message-ID: <179612565993.8180.4618957562824780414@gmail.com>
In-Reply-To: <aw6MR-oAfzOE5HTg@infradead.org>
References: <179594961807.35052.14164978078383342786@gmail.com>
 <aw6MR-oAfzOE5HTg@infradead.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

> So the condition here is not "is the file system shut down" but:
> did a defer_finish fail for this chain, and the logic needs to represent th=
at.

I see... Would `if (!list_empty(&sc->tp->t_dfops))` be the right check
here? Or should I add an explicit flag? That would make the change more
involved. I'll take another look.

Thanks,
Zheng
