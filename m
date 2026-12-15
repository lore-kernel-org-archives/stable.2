Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797330693;
	b=g3+Y6UyuA1A7sPAhHpp4WsxEXxs9+zt/aNqfGygf18p5PkseHqWkPClul3xn3x9GVTyl
	 7cdjN+ROOnEJqROXG31FvQhlyVNLN/jJT0foaFpgCMIRXdzvBSlzS+BUybfCLhgvU9RUf
	 hxEr1tSG/nIDsd3/oEf5xLChJygzfolY2UFhCGnS4XMAMcS4bg+038l9uCWYd4BmDLd54
	 LiNJhKJTG7o7jl4aCTq9m0jAd2zbovkG+geNGb1DXfyXt4KgTmCcAx/RzGe4qRc5DnjVI
	 87bOyyf6XRnmQdhQCTE7H+8ZfhJi2ZFnJcSqKQYEf8kfUCMJ2DJCerLU9QiR76YrrUw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797330693;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=7986YcKctuRP2tBzIGFS2NXZsq9muVWB1fulMBvTZ5U=;
	b=qtkhID12V3BXmlzT4tXWQ4N9My/11O+PGmqjmfg5uounUNombxCHPVhYnKJMbWlRsneH
	 yHA9O2JSVAs0r/CrnV0dpkUth2AFnsbL0uB1YCQ4vuiKInx/SKEDTYOpYgx6NgO+rFRvd
	 qsIEBIhuvZ0xgYvRyRBHR8NNxSSzkFFh1tzO/BkUwLO7ylgYq9DPFwsDFJMCpnQHy9e30
	 sFA3aY3PxdmwB61zoh9WdKTDPikHWt6XX6j/p4gUwLWh7u5RBtoeAKaTO5dpjTGKHN86s
	 RZoSYa/HVZ/In0hV/P9aCTRIF+LjnoEpd3nO7nPCgYkCGlj6WCHBFTkMB9T4j4meGhA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IjsAH57S;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85C48606A321
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 10:31:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85C48606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IjsAH57S
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6b8b20b2538so536010a12.3
        for <stable@vger.kernel.org>; Tue, 15 Dec 2026 02:31:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797330691; cv=none;
        d=google.com; s=arc-20260327;
        b=HiSaN9aDB764T0FCh1a5k0f5BnuVu5YNNPetR6tlFxscj72KubkwgLtWf4FwjCLb2k
         z3R8kS4Yh+2DGoBbdjDhmHCw4/Hy8sjJJ+jpxVICdQOLOb0tHltkabXlFdg/BgkmKzko
         nn7a5Q5lbRXHAZYWEO3aZWBUgfADuY6YLLp6az2FAZPJw0ipP8Sj0u4oa9wdeH8qflNl
         Ny3cSCvWVOt8AOgxEDiPnWCK3DP5ytXY9PG4g2Zs/nwqjYav4Mq11QuBuV5Mu0++QE69
         9Suv62XMTVmptEp12q5edmk4wM/EallAKaiu3n6+P6naMC4ySj29Z1tQ8htxhT/Lrcz0
         jGGg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=7986YcKctuRP2tBzIGFS2NXZsq9muVWB1fulMBvTZ5U=;
        fh=1Qj6A/536NV10gycv0qXd43v4wGfMZzvWR5vunpVf6k=;
        b=PIgnsATnRYQ62xrHaxPcUOdoKmPJYRaox7LFAe0vq1pt1PnFlNU5BbMxWPy4W3qIi5
         yxaACabzjXMFwT57+uKN9LoOY4DKpnd2nbbLzlMZfPhGYHtj6MJFO21tH7E0NXcyxoON
         IIWp31iLc1ByxdA/K8k51Kskt4IN0tYPG7ajIItGOqtgW71nk9RlIgnYmXbqnyBdHLgD
         m4l1/MWUIhpZA09iwQGR1R58mwoST6NjJoAvhYpgKxtLwltAo3fWpZsUY/FgXhy9Hya3
         t4pW5xcj+p2gdTVyObhuSP7kJpqY1gHIKpNeJC5rVYRKX2l4oF3ZmFXU991wP40b+71E
         RU4g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797330691; x=1797935491; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7986YcKctuRP2tBzIGFS2NXZsq9muVWB1fulMBvTZ5U=;
        b=IjsAH57S7h7Couy/LTuMV74gOdIuOf7c67EhakxY9E1hGJV/iXPyigdif6ZSabXYpY
         BOg1z3oNQ9hvzUnUC1yL2MalI5f1S1ztgjkYmnKg7F08TS1yW/nzljXXzN+4u69LcJqp
         MJfGZQ+vvxaQ/nYvHtVmzEggquSa+EOr2qNMfMfWmK6BHGz39H3kXqmmZQFLxpEaDVWR
         mD/a+x2JQkq1t8pmzx+Ec7mQM8hNZHWkUkC57IA6t+Z/okcOA/hU4IJQAl7KTZ5y93Zi
         jQSLvAv/o88h84aPkKPWPTl3qSrlBNX/zF2FT1+8D2v4OXNQluuZEzDhROQxS2pmPk4H
         7uvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797330691; x=1797935491;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=7986YcKctuRP2tBzIGFS2NXZsq9muVWB1fulMBvTZ5U=;
        b=l9VmjLexsSoo2j+BwU42HgjJqB+bR+0LNuulfIq375euqBtoNgZ1mS0Lr8yhQFhFNp
         /x4/IjrYLKxrhp8sUJWIQZFMKXWHwCIrYwxOzmzdFduCMR/zfy5IT/8BeIWQvM+PQMuk
         HyVGj6xbmSOOtxzEo8+5TVAT1emFTj7BLuyorK63bQeQP92mEq/j1kYm2iufZ/W6nHO9
         2Ol5h/k50VwTWsi7EjWdgNRxsvtgIoi7vzUF2wlVS+f7gS5P+n3g7E9Pfuzksr5JMxqS
         0bupZ6GYJE4SpEbLRQLCsIYL/pJPCJuO1i8k2AlYs8DBBaVTrqY5oVSyppSfTYJfxeOI
         uYSw==
X-Forwarded-Encrypted: i=1; AL+hErFFRnjsZ9Pzq/29+Q8ejrQFMpRosrQWtVO7L0ONtIVd/RS0444wyaJTUQiIA0XVci2Udeh8ftA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFVQd9/L+kB5ioLEyAAe/7uh0IyYsKoQdm4uZf9MFlrVskAoGZ+
	w5sKaZs15EpLY+lxjh+cJmndLj9F29ipw6Np13XpFskARmf5296KiDLEjBWHh87b4jVEbsudxpX
	N/UXgX3t9gkqavY0CKLl4fl2V6XCB2XgsbEDemBg=
X-Gm-Gg: AZFdTZeNn9w14R9/gPzJpqiCcCBz83MweqlS6Z1ds23RJ5My7fzQvqKN8e/D6BX9mK9
	5pw/O12kvtWQWL34K596senC+wWMa23zw69W6NdZo3xujg/3dILUomqyU+7e45ldKXO1JXxmXe4
	3LKWRwMfhfm1SRq6qBmn5jQgsU8NdcrR1PhwdAPK+LHfSGCUZS3FFbR4ax1SV1K4hrtcxJM2F07
	aRHJsJ7VcbehTifSRo2pAKrurjT4bt5r7nYaNJU5oXiDfWeu+AiiCC881mxROBseh0yzT+sE/z2
	fl1vfv8NsCtNjRWyxXNwag/Mw1HwXIzosMVX5Ru5S/9lbj5Z+ZVJ6fWuLFdbR6I6yP9B7W44Cji
	gX0KSuR0XnM3f1c03gAk6ZCqgeoVrRXTHBs2ILAXrTQI95IQJPsXNiRB9a0UsH0KNUl9GqDvNbe
	pg8fucLYIi7+x6AltxBDPTy9+cLg7YT2fFQTsrRa/A7y/Lzpg1/c8hDGrplsUu43xG63+ZQtpKc
	wra
X-Received: by 2002:a05:6402:c46:b0:6ba:583e:8ca6 with SMTP id
 4fb4d7f45d1cf-6c3c5ed522dmr4531540a12.30.1797330690662; Tue, 15 Dec 2026
 02:31:30 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAMsnJWwwAyF-tprKnnwY8sCVVSBvSQEs=3JKevstZXCWAvRhiA@mail.gmail.com>
 <62A62817-85AF-4A7D-ADC2-7908628EF3E6@linux.dev>
In-Reply-To: <62A62817-85AF-4A7D-ADC2-7908628EF3E6@linux.dev>
From: Wes <w.pannebakker@gmail.com>
Date: Tue, 15 Dec 2026 10:31:19 +0000
X-Gm-Features: Aa3M54ru76p_5XHr6vIbHAaKglWzUxk8cQZsXVIDDZUyYSuyIsE12HBFNYxaSTw
Message-ID: <CAMsnJWwE9ThX=9YW6ZOQ1xrnnFD86qq-z61DuKgLtg85D8hdRg@mail.gmail.com>
Subject: [PATCH] seccomp: do not roll back a replied notification on RECV fault
To: Kees Cook <kees@kernel.org>
Cc: Bradley Morgan <bradley.morgan@linux.dev>, Andy Lutomirski <luto@amacapital.net>, 
	Will Drewry <wad@chromium.org>, Andrea Parri <parri.andrea@gmail.com>, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

If SECCOMP_IOCTL_NOTIF_RECV faults while copying the notification to
userspace, it resets the notification to SECCOMP_NOTIFY_INIT, even if
another thread has already replied to it in the meantime. That
thread's SECCOMP_IOCTL_NOTIF_SEND returned 0, so userspace already
thinks the reply was delivered, yet the same id is then handed out
again by the next RECV and answered a second time.

Only roll back a notification that is still in the SENT state.

Fixes: 6a21cc50f0c7 ("seccomp: add a return code to trap to userspace")
Cc: stable@vger.kernel.org
Signed-off-by: Wessel Pannebakker <w.pannebakker@gmail.com>
---
Tested on 741be8d29b7e (v7.4-rc7+), x86_64 defconfig + kvm_guest.config,
QEMU/KVM with -smp 8, using the reproducer from the original report
(run as an unprivileged user):

  unpatched: ./r faulting 2000 -> 3 re-deliveries after a successful
             SEND in the first 3 tries; the target's getppid() returned
             the second reply (2222) instead of the first (1111)
  patched:   ./r faulting 2000 -> 0 re-deliveries in 2000 tries; a
             counting variant shows RECV returned -EFAULT in all 2000,
             SEND returned 0 in all 2000, and the target got 1111 in
             all 2000
  both:      ./r control 6 (writable RECV buffer) -> 6/6 clean

tools/testing/selftests/seccomp/seccomp_bpf gives the same result before
and after: 139 pass, 0 fail, 3 skip (no CONFIG_CHECKPOINT_RESTORE).

Applies cleanly to v7.3.9, v6.18.68, v6.12.122, v6.6.165 and v6.1.195.

Original report:
https://lore.kernel.org/all/CAMsnJWwwAyF-tprKnnwY8sCVVSBvSQEs=3JKevstZXCWAvRhiA@mail.gmail.com/

 kernel/seccomp.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/kernel/seccomp.c b/kernel/seccomp.c
index 3eecba5ccdef..e89796d13f26 100644

--- a/kernel/seccomp.c
+++ b/kernel/seccomp.c
@@ -1614,7 +1614,7 @@ static long seccomp_notify_recv(struct
seccomp_filter *filter,
                 */
                mutex_lock(&filter->notify_lock);
                knotif = find_notification(filter, unotif.id);
-               if (knotif) {
+               if (knotif && knotif->state == SECCOMP_NOTIFY_SENT) {
                        /* Reset the process to make sure it's not stuck */
                        if (should_sleep_killable(filter, knotif))
                                complete(&knotif->ready);
--
2.47.3
