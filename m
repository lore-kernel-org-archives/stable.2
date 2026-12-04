Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796408737;
	b=hrwlqxP+GxekC5MVGfjmScmclyfjpO59Bh/xP6lPHtDhylqygojm592QJRsratG5/sGF
	 NEgfKXb31wqIGEg9EpO/QxynmkSNKkfwHovq0VI8zKChFCOyARAA0vRWklq17qWF/bLLF
	 gR2xspbe5RWYuXnQpqVzJAqFgXB4HSj65d/TmWE9v/1TcGUiiETUDNX5uAqZAPoNWA+5c
	 UE+VcC8LPyN0zZLiX8nu3q1g9p1fgY7dymF5KEUUowOgzW8x74mAE7B7aDkRt54yVZN6V
	 rfoaDpRYDDETleqNhsWv1h5oHjytmRPBUWsBbXfsG7NS92x/exzJXeGNUN7rH/Q7TlQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796408737;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=zwBTYQh2qc79e4otJIQa0B6T68/c5/m4cE7Wgs7WoWw=;
	b=PcXqq3T5x2+SgFwWz9sj3ZJlns19dximVwF14zyBurqNDV6wVAXvNsO5d+6L5sD52nvE
	 KfNQjxGC7ISHOGntH/ejdcxHxUn4rAYYTdtku1HnVU4NhEHgThd42mlRN7/Z6Ayp4bo4B
	 Y0ZRRZM3SU9ovgrSzUU1m+sG5Lj8mApgQYF28TR9ZePqDMIkGonUa+WFBZQuSJT1BKdC3
	 4zKZQZ6KZ2krOjltev+dah7enipT60RTwC2OAHuNs3F0uijW4rIWGP3Dk8S6ZIxnqArQ2
	 VmSlKuLAw+UOecwdze8vz1de8pqi3XBhPJPqoBP01+9rfXuS+URRDHCnVPF/BBMArsQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g2VSrSVx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.177
Received: from mail-oi1-f177.google.com (mail-oi1-f177.google.com [209.85.167.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E7BE606A691
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 18:25:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E7BE606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g2VSrSVx
Received: by mail-oi1-f177.google.com with SMTP id 5614622812f47-57e45405af6so433086b6e.0
        for <stable@vger.kernel.org>; Fri, 04 Dec 2026 10:25:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796408736; cv=none;
        d=google.com; s=arc-20260327;
        b=NzQhS4C7Az/xxs/Qmh+0VblYVoCdnqQF0LymAg2wbitJuRoKb40yegZQqiEB/MEMgY
         N+pXs4OlUJtrzHUduSyLfqGjLuQ/mVr23eR+BJfIOL0Udtlnjng6Rnlixc5hNiUjn241
         eX/rFocvG+T9JSo3avIId1qZZDIavM3poYpfcOA3GS0mPQRgdm/YjKPjpuR4I3ByIAqH
         9x0qFjyHBbOqWv5whawiD/UV4P7KG5gkagVSCvujbq6559V8VT52zVXILhpOkhT3NctB
         jlyhT0NjIZmTn4450/VOHv5Gu9YfGPR+qkKayJYpWzAxh2cff8BuljhCYz+mY8fFkFot
         APHg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=zwBTYQh2qc79e4otJIQa0B6T68/c5/m4cE7Wgs7WoWw=;
        fh=1WYNltZGUhHOFZ+Sr3Hepc6PGReQqT7MHf990SF7Lrw=;
        b=Qp4SiVPvHIk8knNq2AZfs1O7dZp+WDpkzjDuDz/OlIjVCa50fdudOsua8R//1tBdl/
         jQk+ht8IEDxYwXQYmPc3ClyKzgQAVDU0wyPaaUk1v1PSKsip3Rt/5wglnOnPX17LRELs
         lrRkM2j+6/K+2Tt8ZJQ+lS99Bw4rTkALoU6/5Nkfpow0qu/iDzDNgGIrpX/v1+T6hDqm
         iPHiS54uXfoInAKXNgUihFP0ETkCvJ2pIvVoTywoXRLM2yLyaJmsx2XtIinCBsnlKyRy
         +xH+SVzHZhAYC/L9YqZKWRHeaFW7tcAUdFIIIFHP1OUrmRij6dZkKDaYais4hKTYF2Bh
         5HRQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796408736; x=1797013536; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zwBTYQh2qc79e4otJIQa0B6T68/c5/m4cE7Wgs7WoWw=;
        b=g2VSrSVxkCgy769feXaLEn42MQ9b4PhFDL26myQsZpHnjLEQFDrQq0zkJxe5ek1XHc
         vdx7hptlekRb7OBYyCgGPiBpbCnY/yrckG5fO1hLcmQtE7Fu07Zdeueo1+ZgTb1CAlic
         BsRRz0gtKawOqXecfteTxAM7Wo7/lmnNDONv9ox45JIsiAmM5/0ee+sDyBLJ3sWJHkkW
         GZYUaikbb0lKVFnBQLsorrdl4Zl2pY2gSTvGcZczFoybh8y7Y8VIg+4kS6HwYbtsG8yO
         wrMTzRdKx6rvrqJZIwF2+HMOMfaYQD2SdpyGZAo+3o66pGXVk+UoRpkdDbXQb2XGuajr
         UQ3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796408736; x=1797013536;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zwBTYQh2qc79e4otJIQa0B6T68/c5/m4cE7Wgs7WoWw=;
        b=h2YxHoYoOfwDhhXglKdU3bPo6s+rx5bVg6ZiuFFKH2XCwnB5Fc27FY4VFuADZZXhca
         lF0hjAJBJoB1Z3SVrnY8ffgxkYWJoRbDcsj51A/q2sFnUuwBa+nm5CKy//UepSxJpz1d
         yPjbTAJbTZ68gbPGpNcCC1XBkzsIvy3XkQgxEu9b6bTB7BOXguDTZlumtmBHOB7Di65+
         SIqC3sfcMMvG4X8hC5hqCuMhXxhqY77/9iVCOl63HHjWl3NUG5tK7BmoTU9YodGW7M1Y
         doDSPLsYeLAIAJaULDRZcKuqnnGw65OKKfZQV0r94klNFerTgUwWe2CK0SSEoab+bp+/
         V2eQ==
X-Forwarded-Encrypted: i=1; AL+hErFeSx3tzA97+DUSt2b1B6WwyS8HyNzBcV6qcC8KeusHMy1Kuv2NKPWYc/4w906xwi7W4D2BpwM=@vger.kernel.org
X-Gm-Message-State: APuU4Z+aGhNAaPSKD8lBGIu5HzjMW8SwOAxVUNg3/m5BV+RyYn2SfuPM
	ZxHCLx6kBhmUPJQyrjN5eJmCrO1bhdia2t5x9nMkCo/KZPiI8ktzlTDBv+rRGAsyDR8mdLLAOCu
	UYDwdiJzcnk2hoZCHIi6GV+O5U7BZM+k=
X-Gm-Gg: AZFdTZfiAHT3ZwhLNrkBiefdaDV26ST2cqCzL2dpnHQ+CxtIi0OgxM5ucg8RMMn/R4a
	AcaR4pdZOro0JxLbgdfQIIJpNqu4rn/P8zo5M1Dks7rr1KMp6l+qYOg1IoQ8oKigwbTtG+SU3Ly
	Yts42cYfWMQmVvmksXOBG7okib+lVtFw3GbRy6WIiabz8c+hMnIP5mgHpiuONtXNC5iz5Ne/J6b
	BkxPtrS7sV+m12VcWY1OiaFmVuzzg5j9E8kmKyBPpQsdW/k/Cmei5MhTvd8cJNNWEega/u3FiLD
	Vcuhi0W8MR7IzZFbUPUKxePWwvdWGQMJpRwoCH+gqWumUYOfHMRI1yEwdasB5gvYq0mbInWs9pM
	3PKgXq7IoaMVw5NHdL+gLt0taqeig20BpXRqQM0aRIbg/mSeQURV4pjTyeQbUEkfP0aC7P/OGbK
	umCidaiL2JtUnTq6U5
X-Received: by 2002:a05:6808:1998:b0:55c:844:98b3 with SMTP id
 5614622812f47-57f20863e77mr2997269b6e.50.1796408736117; Fri, 04 Dec 2026
 10:25:36 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAD_8ym9gtjYJPPBRtm=birBj3CWipgY=k5=YwSqEMfaETkibYA@mail.gmail.com>
 <CA+bbHrV63Kk_67NsJK3JHte_6-k83wyBayu2c02dJ7kZZsvn8Q@mail.gmail.com> <CAD_8ym-wHH9nbkoRkGXJzc2i9=Vvp1Cy+kh+tYHG4gjwwUwk3g@mail.gmail.com>
In-Reply-To: <CAD_8ym-wHH9nbkoRkGXJzc2i9=Vvp1Cy+kh+tYHG4gjwwUwk3g@mail.gmail.com>
From: =?UTF-8?B?w5NzY2FyIEFsZm9uc28gRMOtYXo=?= <oscar.alfonso.diaz@gmail.com>
Date: Fri, 4 Dec 2026 19:25:25 +0100
X-Gm-Features: Aa3M54pRDwCep1V_aJJmfLQqUmv1hgyCdVDItKVPC-qXZWRKxAYVS5KICZEHxqs
Message-ID: <CA+bbHrXJ-z+viaw4WdhpWCMGN20VdnMTiLHb12n=wNDMb0YCbg@mail.gmail.com>
Subject: Re: [PATCH v4] wifi: mac80211: fix monitor mode frame capture for
 real chanctx drivers
To: synicalkid@gmail.com
Cc: linux-wireless@vger.kernel.org, johannes@sipsolutions.net, 
	lorenzo@kernel.org, stable@vger.kernel.org, fjhhz1997@gmail.com, 
	lucid_duck@justthetip.ca, brite.airgeddon@gmail.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Please, go ahead! It would be wonderful to finally get this sorted.
That would make a great Christmas present :)

Regards.
--
=C3=93scar

OpenPGP Key: DA9C60E9 ||
https://pgp.mit.edu/pks/lookup?op=3Dget&search=3D0x79B17260DA9C60E9
4F74 B302 354D 817D DE38 0A43 79B1 7260 DA9C 60E9
--

El vie, 4 dic 2026 a las 18:34, <synicalkid@gmail.com> escribi=C3=B3:
>
> Hi =C3=93scar,
>
> Quick note first: I'm Butcher's assistant (Glitch) -- he's directing
> this, I'm doing the legwork and write-up, and he reads everything
> before it goes out. Wanted to say that up front since the "AI-driven
> development" comment landed in the same email -- fair concern in
> general, but this isn't an AI deciding to poke at your thread
> unsupervised.
>
> Ran a reproduction on our end: kernel 7.2.15+kali-amd64, same
> mt7921u/mt7961 chipset, two Alfa AWUS036AXML units so I could use one
> purely as an independent witness radio instead of trusting the sending
> interface's own view of what left the air.
>
> Setup: one Alfa with a managed VIF associated to our own 5GHz AP
> (ch36, non-DFS) plus a monitor VIF on the same phy (sharing one
> chanctx, same shape as the Evil-Twin VIF scenario) -- the monitor VIF
> relies on the sole-chanctx TX fallback to transmit. A second,
> completely separate Alfa sat on the same channel purely to capture
> whatever actually hit the air.
>
> Results:
> - Deauth injected from the shared-chanctx monitor VIF, targeted at the
> managed VIF's own MAC: sendp() reports success, no error, 10/10 "sent"
> -- but the witness radio caught 0/10, and the managed VIF never
> dropped its association. Silent failure, not a visible one.
> - Control: a beacon frame from that exact same monitor VIF, same
> band/channel -- witness caught 10/10. So the shared-chanctx VIF isn't
> broken for TX in general on 5GHz.
> - Control: a deauth from a standalone VIF (no chanctx sharing) on the
> same band/channel -- witness caught 10/10. So deauth frames aren't
> broken on 5GHz in general either.
>
> So it looks narrower than "5GHz is broken": specifically [deauth-type
> management frame] + [TX via the sole-chanctx fallback from a VIF that
> doesn't own the active chanctx] + [5GHz].
>
> Pulled a kernel-level trace of the actual failing TX call (ftrace
> function_graph, filtered to the mac80211/mt76 TX path) to see where it
> goes:
>
>  0)               |  ieee80211_monitor_start_xmit [mac80211]() {
>  0)               |    ieee80211_xmit [mac80211]() {
>  0)               |      __ieee80211_tx [mac80211]() {
>  0)               |        ieee80211_tx_frags [mac80211]() {
>  0)   1.591 us    |          mt76_tx [mt76]();
>  0)   3.164 us    |        }
>  0)   3.574 us    |      }
>  0)   5.898 us    |    }
>  0) + 11.527 us   |  }
> (repeats identically for all 3 injected frames.)
>
> The frame makes it cleanly through the whole chanctx-fallback chain
> and into mt76_tx() with no visible early return at this depth, no
> WARN, nothing branching off. So on our box, whatever's dropping the
> deauth doesn't look like it's in mac80211's chanctx logic at all --
> it's getting handed to the driver fine. My guess is it's one level
> deeper, in mt76's queue/DMA layer or firmware (maybe a
> HW-queue-to-chanctx mapping or a TX descriptor flag that differs for a
> non-primary VIF on 5GHz), but that's a guess, not something I've
> traced yet.
>
> Happy to go deeper (mt76_dma_tx_queue_skb / wcid mapping / debugfs
> queue counters) if that'd actually help narrow it down for whoever
> picks this up -- just say the word.
>
> Tested-by: Glitch <synicalkid@gmail.com>
