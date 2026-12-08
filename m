Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796692961;
	b=szlu2KB0hJnodpVU5W7uSYPUguM/mqlJIiC3mLIFJ3J0mAGH5Rp4F/6LWiliAWo1PsyF
	 /VlQmIt5CHKf8lc4xfnOKv/5s+n8vG+TxcS4MAzat9K+Iak45dDAjCgqbdkSwOwljBWMi
	 HkqpkEpgeNJjSVB+t467CiblzsW1jkZLd7OpYkCUIeAifJOyknzGbnrOWPzl/ggsZFbCk
	 MY8uFNAiou+o3y7j1oRoVTOmOaYfVLes/NUkJx10lAi7EsNQsCsNtSttx8YNBlPRbZPM2
	 1HXKROl7+pFb3ZjFTQIaK2+7RiS/ea8IDVtTn/8QiDKZPLdaVBLylSC8qxeK6mpypOg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796692961;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=C80jqhv5ZU8O4+EK9nxfxNh3WuDLKaJbmJtMWkPnsGI=;
	b=pQuYvgumIaNTB7JwYj40LFxZ4NEKHB0MXNA+8w4Js/000rKjaP1uTQ3c1/r5bPmgVziT
	 tz1q+FGS1/KBgN/ZuHCYTv/lM0P72cUQcdN/lsSp1taYuVB35qFUrdxnus/fJ0oGgxnVK
	 eQI4pWKtUwKZAO8yOLK+Uym1bW4jPq2WCT6+NWhJ09NqlHYIXUIYtmTIujwhvkJBi9Q7b
	 z1uSVA2IfzsyXfcAMPak8tZX1A6YF4l7kJqWQgIrGLAUTmBTp9ALC9Hh7ARttgLI7Cdqy
	 CyCECDHSWK8oFqOsZoPFF6+KKVWlRKA9JcfYbmN10wuYyFBLgodz3crhzYoBIumu7sQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f3ZvxuRK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.179
Received: from mail-oi1-f179.google.com (mail-oi1-f179.google.com [209.85.167.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2F1A606A32D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 01:22:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2F1A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f3ZvxuRK
Received: by mail-oi1-f179.google.com with SMTP id 5614622812f47-4af81963f35so2643638b6e.0
        for <stable@vger.kernel.org>; Mon, 07 Dec 2026 17:22:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796692960; cv=none;
        d=google.com; s=arc-20260327;
        b=YRQPiQDssSUksCD8hfD5Oh/RXywl+nKdZ6JHpupFVywmxC2LnueRk8oZ8DrdO0t/iP
         /IV5sbkj0Du4nFBC+PeaQL33hqHVLoMuHUtvcng9hX5+4xiyBAxZwhyd4TdBQZF5T1dh
         ahRXsmpjPJDUGd0o7fx3QgvJaOoytBgK9t1QEQYcGImBd3x81sZtsbpIG49HTjx9B+33
         nJHvFzPhsAvfODFYtr6JKOZsSgMzyabvVB/01fQb1f0JjFl0cA5LdxVAJEmSuPaFD77A
         QQnQVogRMUWvp/t/5a474ODQISrsmtuNHUKsnKyJn/xi/wilB/G95QmW8cgO2ukroGbL
         jcYw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=C80jqhv5ZU8O4+EK9nxfxNh3WuDLKaJbmJtMWkPnsGI=;
        fh=8eIfq46Xdq8gEdJ79z0oWePmY4Zaq/itfKQ+u077sLk=;
        b=NQc0wKxBRmWW3Jb637N5YTEiKNs+ADFr/Sv9ZvhCBmV4xpc0GuYVQp687ke07c5pA3
         MAPzgiovle4gJjntlh4qzpwuxTrGgJOWqn3LHaDfXwSkU+2CW92zXz4KwM34Riyqhy8K
         FuvMcs0a/f6dBVZvj6oJZmKt5i2sAXdk87c9Nz8xvUKXuWv0A0WSoccVlCqmoPo319rj
         6u4xG8xCwktu2V2q48dLaQhkCCzGtuPPNVn0PfSikBYNQ8fEQvygmeG3/YFg9vNvbo3E
         7g/C4YeA4OWkT+ETDK61ydTzai/M6kKZBY+EBFOzOpmx+LMMEz5F1Gx4z1tv9Ph53stQ
         iEJg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796692960; x=1797297760; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=C80jqhv5ZU8O4+EK9nxfxNh3WuDLKaJbmJtMWkPnsGI=;
        b=f3ZvxuRK4xtfTOolcYLFSMkhA7rYIxychODzgqQyA7jUWaD13R9Heu2feXMsN2a+Q0
         NpS4H+nt0YBT5Vix7KHY1nLB/HNrXOzVYe/Hza1Ylm7Em5iexUUBSxLrdv4T+wNcOKCp
         jwtO/WbjPySZqJAt8u1mmow49SFAavTNbz6d7/M7hdF5xN2fTd+Wqy2CE4TIpYJccsJC
         bUtRIP1KcP5P2Dhma+CV7ansV5etGsPYODcVFsp6fGDa0wyzZ+LmSZyfECDGSPoQSKGI
         wP+XEBtECM7mTT6WuoCeS1RMDLUpvRbdSQhlL8ywpehqceB1jUX0azS5lvDKwKMmlhLE
         Gn/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796692960; x=1797297760;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C80jqhv5ZU8O4+EK9nxfxNh3WuDLKaJbmJtMWkPnsGI=;
        b=ZTSq2SP58/d2S/sFSGBd9tGr39xsq6Rboonv32o9ZW6XERtMdps9/wjCwyF0XOAA54
         +fUz1OBX6yaSlqg1r0BQVt2bhfVucPeRmqV+pwEr9AAixIaPhPrkv9OLDwVn/Qizhmzf
         9wS80qqNX5b/DGiJzcrq556jLhLFsHJWAJpKhocGMdLvU+oph45uCfgsUnqKYa2wJziM
         jDURSlNpQo3+Jikjl4IWVEXMg74LjkAxpa5QLXInx1C5LqKx0sC/obO0y7WmPzhwMuC7
         FMsIonHwwV9UzK8zm6Tw+/4q632jWWRteMkpBMcyVI3ILopcAS89iS/3U88fqp4F+uPh
         wHUA==
X-Forwarded-Encrypted: i=1; AL+hErGwu1/eUMkx0ckqQS5frA+vxc6v5jKTd5JTC3euRMgEBNP8bvbUwjJwj/o3KIFUvwroadBytzw=@vger.kernel.org
X-Gm-Message-State: APuU4Z/I08x68maZAmBEREdZSKQFVztOYAn66OAd3BrpVaZoFGAI3wEf
	Fl/B5ONmvuk3mLhDpPpPqjqKZOeZeJELIi1JJCOBBpV1WCguZnGNOY4gVWmjelbUKF5Zb8F1ctr
	QFMLgMXT95L719EN203g16uEl5BJxvGY=
X-Gm-Gg: AZFdTZdPbG5lvzdO3OJAoBtLJc2hi3iuQjftVybegLQskIPklQjzfnQDWAMW3wyr5Gn
	ZqNDbRH4qFrDcD0jm8R4ODUujjRdCRK1Xd485sNrB8qhSJClmrZxP5PSKGHkj7C+3u1WUi1uBN5
	G6Q+xgYLiEVDxOCCYvn0iYNeAgFEcXGzTcniahbsDPsrsTkRc+RgHp+4eRO/zzPZhAN9AApttgx
	i7L8UaovY7/E4n7WfvbgYDKyZ8vhSq7RCJgFECUQK4S3/v6hVguiYLmJm37v8PQFcImpDka5dHx
	YtekConWb2412O4gwIZuMzMzTx2Xa2ZTpKJdE+uFWvzOWdakKrnmwAo3mjIroOtPEgUI/DWxWOz
	cDFCErV7fHUT8mUw6pJBiKX9UZPAwmpGrSWnC69cSfCsn0VCCsy7AGjxrYW27Qc92riKJXutEU2
	bBlDezL3J6mvNmU6gFaHzgyg+8Jlv09YTJziNgwnXQwrpScZhy9az+TLBJDafi
X-Received: by 2002:a05:6808:13c9:b0:55c:127b:b769 with SMTP id
 5614622812f47-57f20716336mr12231301b6e.32.1796692959657; Mon, 07 Dec 2026
 17:22:39 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207223647.472703-1-dhavale@google.com>
In-Reply-To: <20261207223647.472703-1-dhavale@google.com>
From: Ming Lei <tom.leiming@gmail.com>
Date: Tue, 8 Dec 2026 02:22:27 +0100
X-Gm-Features: Aa3M54pZ-le9qWGqO81_Sqc35afF23QWjUF-9TgZhlV5_UZb1MMFTJ-WN-Cxe28
Message-ID: <CACVXFVPv0+=zJHc5dMiJB6keBErfa2uuafAKPt80Jz1V7-yTBw@mail.gmail.com>
Subject: Re: [PATCH] ublk: set BLK_MQ_F_STACKING on tag_set
To: Sandeep Dhavale <dhavale@google.com>
Cc: Jens Axboe <axboe@kernel.dk>, kernel-team@android.com, stable@vger.kernel.org, 
	Ming Lei <ming.lei@redhat.com>, linux-block@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 11:36=E2=80=AFPM Sandeep Dhavale <dhavale@google.com=
> wrote:
>
> ublk_add_tag_set() currently omits BLK_MQ_F_STACKING from tag_set.flags,
> so blk-mq registers every ublk hardware queue on CPUHP_AP_BLK_MQ_ONLINE.
> When the last online CPU mapped to a hctx goes offline while requests
> are still in flight on that hctx, blk-mq waits for all in-flight
> requests to complete before allowing the CPU to go offline.
>
> Because ublk requests are completed by a userspace daemon rather than
> hardware interrupts, the daemon may be unable to make progress while a
> CPU is being taken offline. For example, on Android systems where
> snapuserd uses multi-queue ublk to serve virtual A/B OTA snapshots,
> system suspend freezes userspace (including snapuserd) before
> freeze_secondary_cpus() takes non-boot CPUs offline. If an asynchronous
> read (such as readahead) remains in flight on a non-boot hctx when
> userspace is frozen, taking the last CPU of that hctx offline stalls
> waiting for the frozen daemon to complete the request until a wakeup
> event occurs or a hardware watchdog resets the device.
>
> Like loop and dm-rq, ublk is a virtual driver whose userspace server
> commonly stacks I/O on top of underlying blk-mq storage devices, has no
> managed IRQs or per-CPU hardware resources that must be quiesced before
> CPU hotplug, and can complete in-flight I/O from any online CPU once
> thawed or rescheduled. Set BLK_MQ_F_STACKING on ub->tag_set.flags so
> blk-mq skips the CPUHP_AP_BLK_MQ_ONLINE drain callback and lets CPU
> offline proceed without deadlocking.

Good catch, and ublk is similar with dm-rq & loop wrt. BLK_MQ_F_STACKING.

Reviewed-by: Ming Lei <tom.leiming@gmail.com>

Thanks,
