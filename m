Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797367279;
	b=1dbdbDIE2Qe6hov97VP8Zs8q8JIYqX89gku2EOqwUdRg51gXi4QJXZjxTE0ralFDGak+
	 22J98ib5QaAza44aIpI7gS5wnnkZAxMmhpKaAJkFFGahA155VJKsehsiofhPrOUZcVFj2
	 fCYRvjY+8K1zkemlJLVulj2UyXapxXP9wtLAaPEpvB8f8JLzzkDkVQmvxk/ZbdShFsTmi
	 pV6rgDQI9G0+PIC62aJ1tJczr5Kx6CABuDIYP5lv6ZT9h0MaI6DAcnirUHIsWMk3ji1E9
	 D1oaaLkf9zFdZDiQH8pLPcg7OELmAHRn+Z4B9mEtJc/2w+JqZ0cDcW0oimeI8zwyjpQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797367279;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=kdi/+6hpjPfQYWbOoRUJM539H+MRLRIc0bZiLPaEXgw=;
	b=5LHEvR1SXs1wICuyqtbkrIyLa1X7B/IMCPsCofrsKRyCYc4QyF8UnAABLwuSYgnoIb6j
	 Xo8Cx8EySCYJfjAMate3Hwv4+JwuCFBWosWsMCbNHYuuodKiWbGESKJCTiiOLOLYQw9nW
	 mtOtXmt23QeoUz2uEODA43gxiSIp/2q9Ce0YtvjC4CWyXQ0i637Jc2b4EdUvOMgbvwMpv
	 JBs/B/Sn7NKDV0pjcg53VzkHCI49IQANKs5lr2so7vn9Pt3+ObtgUWmU9Mb80iaO2KWTC
	 G0oLNlkUIhPaZtFduWdhQjBl+r7U5vnRY/lmeVjkarS2f5yGMYK3mKNHHYOvEWfHKwA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TNPzethr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C80B606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 20:41:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C80B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TNPzethr
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-48dee593f18so953503f8f.3
        for <stable@vger.kernel.org>; Tue, 15 Dec 2026 12:41:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797367277; cv=none;
        d=google.com; s=arc-20260327;
        b=TYNUK38evlfMHnT3HtzxOcqmd5DGuPKFvfhwSnAheD6Lf4zkBy8VBWkQuIk5Cfbz1P
         r7AtiAbGOU7fXJKnRcuyEz6JAOu2ljKBsrsIka6zDWQyMR5YMcVjtoDV7dAW2e9Bq2aj
         gMGLDmHOXPe4BxaSqKBj2O22CkmolWBC2spoT47Pd7lsnapa1G1F6f6+r2K2dqTIU9BK
         bnFEoDJ0jBTgdcHr4UuUXAhnHyrHl4WRQFYrAcVre803MqL9OH3kCjmCcKqhvcOj6irJ
         pos3aBcyrogxgMImnPVAMTyZDEDeMmJmyvADWq0PWK3BgzQG/jrL7m5m+5QSi9awwO5g
         T0jA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=kdi/+6hpjPfQYWbOoRUJM539H+MRLRIc0bZiLPaEXgw=;
        fh=5HYP8w4hCbFEXO1I2JBsx+pR0YUy4XqD49/3a5VLkPs=;
        b=f/pzsRgvTnwgKpdgOtZfCXNjX5EjoKqonVo8ajXtjgOaLhKFrn/QIXwTu2dNV6B+s0
         hqnTBXbJ/daQkaO+tj1w+La/JAl02po76gvtd7cXyfEo/Qsc5DUulhjGUh1zbJuO2fmq
         REPdtxvNDboCrhJoMDql5rawcg7znoFot5V+vQYyFx0PKfxnBuxn2j5oAwfKIGxpU4B3
         29XJfHTDZHVjTdVlT3TaOa0PRJn9L+5/HXXEUWWqiOndd2qykUVhROXErcFhdtnHuz8P
         WxaSTcnzrq3GMqJRyaxzVcCo/4n+CFgWhoKXf/MFkA2CY+xU851cCTAlGbgx+Yn4cLx2
         kH4Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797367277; x=1797972077; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kdi/+6hpjPfQYWbOoRUJM539H+MRLRIc0bZiLPaEXgw=;
        b=TNPzethrhMY9JY+IA7wD6HayM45gp7Y6c56cJlDWWqxg9Ww6zmDsyf+mCmzetvBpKo
         rMOai/+ti3i+Jf5Olz2u+ybYAt8Lf++xSt/UmHpe3v1H+OtQ8ro7jUVnCy7+ZW7jvVIM
         dvZ1bW5cjm1KbgdxNJGqkL3HkbhdeydhvAYPkKygFj+5mr7VpH+jB1IKsNic5U0mApeC
         AxSAFZ3GV7TsAgKjzpvk5kegmvUwlwCNSIB4rja97xW1IigNVUu/0/UXtvUApTFuBBmf
         uGdXDX7w7EA+2mjvFKmb6BZUqrUqIXT77gmkyXcTthmLhIXP6wD6V/FmsbsMMnf7MALd
         00+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797367277; x=1797972077;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kdi/+6hpjPfQYWbOoRUJM539H+MRLRIc0bZiLPaEXgw=;
        b=pnol+paTuySxrac1qYq8aafXhHYGBnLf2j/Ezt95zvnPt5px1BWARFDDNHGFazfVJc
         /d1mH/d418Odq+9d9lBrhtm8ydwIgm4OKV3TuW8Zd13DA19mp2YR58pfWyZKojjV/NPV
         E+aycqURT3fuZJBYEaRvM0u5Kf72QqXhqjuYmTc7pVz98PizAMJ4PcZkRW3N3Jert8Ri
         ghtQ1LPdmM60PJW0gUG4xZ9pSWFoIZoCZ2bxmtB5o4PBrqagD75xReOrTrOAxuUlYAsG
         IxSoXmhdzP4oInSgnIypNyGkpTWMwWlnuz8NRwTu9xsWRpHOT6oCl59/QZjFrJ7JoiIW
         HrUg==
X-Forwarded-Encrypted: i=1; AL+hErGxvEJFhEamnQZKCt/BcPE6MJ6JpGgao/E53rWbyk5ErbbGQxxRKVdDfGEr7c3wo7v+s0obcXM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGITXvHXCX9s5PHAR7OMt1u/s9J+NpDRGrxyDSvDYfvuVEsb65B
	yi7i+fQGg3HqXDDXNcLOh8EkOVsDxsoUq0/NqguVp4Zds04Dcxn3EKWAEdA4xTjSwDNT93xA7OQ
	OmHL+uUYI8wqpgbslrkGukQbH06CNa1k=
X-Gm-Gg: AZFdTZd30ftKnZddx0fBriGmTgx9jPN3Ifj7XjLdoKc23KSTSk9mRLTtJJeQXVirsKX
	MnHXtDGxsY4gsBVtpT9DrwyH4uEePDt7zDcUy++4/R+UnNAKKF8FyDxMbAnKKiJjlbzGByq57aM
	UmGOjVRBwfPaJSVOGVVuYpZdhjmhCkxoRwlkV+931ZPQLb3foMBCS7b/ZyGgpLPVfLzGJITklV7
	gJhFK8+kOV7ibgLGJu+QTgtLF0XdjFAXktmw4IK9ltS6VhDPjroPepbO7lGrg1UE6UKW6HQA2EK
	QzOdvUEbTAXr/D3meQlzInurW39ovm/TDBuzH8/HW2mgv7zS6zFFTshLcOyFsHwVRkKt9h327J/
	CAN+3yV9u06dbOXKPxN/rSmfg/wA8bbr4HxWW3eqPmmLdpeDJ6/q9XzWZplfWitz5/v+zdohu+W
	k+cm6hZP+BAFwp8XM+739onwks8Uxk0ftoE2ZYpWSl
X-Received: by 2002:a05:6000:3111:b0:4e5:d5a4:a85c with SMTP id
 ffacd0b85a97d-4ea7f388d8bmr66168f8f.43.1797367277491; Tue, 15 Dec 2026
 12:41:17 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208-fuse-fixes-for-7-5-v1-0-eb4f38af7c76@bsbernd.com> <20261208-fuse-fixes-for-7-5-v1-2-eb4f38af7c76@bsbernd.com>
In-Reply-To: <20261208-fuse-fixes-for-7-5-v1-2-eb4f38af7c76@bsbernd.com>
From: Joanne Koong <joannelkoong@gmail.com>
Date: Tue, 15 Dec 2026 12:41:05 -0800
X-Gm-Features: Aa3M54qjmam_Gk5s77lcHU4SQy8FkQp0AEBwi9LcYatECtDPm9Q3owhGYh5iEGg
Message-ID: <CAJnrk1Yb4=b30D-EyE4YxqZ4SCTvTCzgXrskEB8haza=94GsAA@mail.gmail.com>
Subject: Re: [PATCH 2/9] fuse-uring: run commands issued without uring_lock
 from task work
To: bernd@bsbernd.com
Cc: fuse-devel@lists.linux.dev, Miklos Szeredi <miklos@szeredi.hu>, 
	Bernd Schubert <bschubert@ddn.com>, Luis Henriques <luis@igalia.com>, Shuah Khan <shuah@kernel.org>, 
	Christian Brauner <brauner@kernel.org>, Miklos Szeredi <mszeredi@redhat.com>, 
	Pavel Begunkov <asml.silence@gmail.com>, linux-kselftest@vger.kernel.org, 
	stable@vger.kernel.org, Lee Seong Hyeon <ihopenre@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 4:26=E2=80=AFPM Bernd Schubert via B4 Relay
<devnull+bernd.bsbernd.com@kernel.org> wrote:
>
> From: Bernd Schubert <bernd@bsbernd.com>
>
> A FUSE server that set IOSQE_ASYNC on a COMMIT_AND_FETCH SQE had the
> commit issued from an io-wq worker, without uring_lock.
> fuse_uring_send() completed cmd A after dropping queue->lock, while A
> was still on the io-uring cancelable list.
>
> The server could commit the next request on the same entry with cmd B
> before A completed. fuse_uring_cancel() runs under uring_lock, which
> did not keep it away from the io-wq worker:
>
>   CPU0 (io-wq, IOSQE_ASYNC, cmd A)      CPU1 (server)
>
>   fuse_uring_commit_fetch(A)
>     fuse_uring_send(ent, A)
>       spin_lock(&queue->lock)
>       ent->state =3D FRRS_USERSPACE
>       ent->cmd =3D NULL
>       fuse_uring_add_to_pq(ent)
>       spin_unlock(&queue->lock)
>                                         fuse_uring_commit_fetch(B)
>                                           ent->cmd =3D B
>                                           fuse_uring_ent_avail(ent)
>                                             ent->state =3D FRRS_AVAILABLE
>                                         io_uring_release()
>                                           fuse_uring_cancel(A)
>                                             ent->state =3D=3D FRRS_AVAILA=
BLE
>                                             io_uring_cmd_done(A, -ENOTCON=
N)
>                                             kfree(ent)
>       io_uring_cmd_done(A, 0)
>         // A completed twice
>                                           fuse_uring_cancel(B)
>                                             uring_cmd_to_ring_ent(B)
>                                             // use-after-free of ent
>
> Solution is to re-enqueue requests to task work, similar to how
> ublk_drv handles it.
> Generic recommendation is that IOSQE_ASYNC should not be used for FUSE
> SQEs, there is no gain: the queues are per core, and an io-wq worker adds
> a thread switch per command.
>
> Fixes: b6236c8407cb ("fuse: {io-uring} Prevent mount point hang on fuse-s=
erver termination")
> Fixes: 198f45eeb9f7 ("fuse-uring: fix moving cancelled entry to ent_in_us=
erspace list")
> Cc: stable@vger.kernel.org
> Reported-by: Lee Seong Hyeon <ihopenre@gmail.com>
> Signed-off-by: Bernd Schubert <bernd@bsbernd.com>
> ---
>  fs/fuse/dev_uring.c | 24 ++++++++++++++++++++++++
>  1 file changed, 24 insertions(+)

Reviewed-by: Joanne Koong <joannelkoong@gmail.com>

imo longer term, I think the more robust solution would be to
completely unlink the cmd and the entry under queue->lock when the
request is handed to the server (eg clearing the pdu's ent pointer
together when we clear ent->cmd) and having cancel only act on an
entry its cmd still owns.

Thanks,
Joanne
