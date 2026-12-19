Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797719292;
	b=i390zneahFcmiSyFn27nvYwW575XGhfMRatO+4hnI1dnLhf0HY5qbQ9EtKPj5X6YbyAg
	 IqvzMe9NaCYbjbBLGDR3XDm/mpZQ1y5E0QCi9H8upfHvKTb9Jv12qO06iDXxlx7ns03tm
	 y08lIajY2i+ohBgSf6RLuUQ0ZJur4WkT+cehKY9maGo+J9bbrlHVPTeD45BtcnFg3XqhG
	 BQs8HB5c9Qi4BE+W1Hit+4iXgaZDXvsQ45NZ1oAHUC7qKYxmUQrygzRyWO3Jav/7X6Sv8
	 buN9ZiUI9PZByJfSt7+Okv2gt9TULm7rYNhP/i5n9xtg+pHpcgLZaGQCz5Odgj+RoMA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797719292;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=Pr1Om7KuOWzn3Ob6fzZiz/orH1FMfVtxxpjs3y1Vi88=;
	b=SlCrw+6GULZOPD+oHLwZIvta4EMU3yW1C2xJQdL+Ee35kvATXFtlSic5azFOY9Uj7LAy
	 RynNsJUPpgeKZvdx3g0mDIvkgwGHLnf/NKtmpTOnTOR7ZcS4WQW9LLFxN/lduPiaCP0lA
	 Eevzx+ZZkM57RD3FGX7IXxoehaATsH2Ct3IH3rQ79n/TD7aNny7EwoHgweKRiHa9iLnaI
	 p3hZl4xc12/lVd5xgyzIcf3kq7BShcO7kXwPeum+0NVOxW4XyvMfnypEqcGrISjw1c283
	 z9FI+QAFoYSBaAYBBLXrfGK43u/4DWRSiexfZs0HHe9Gux0aUtZLR2wMT23ggysM6dw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Gxkt6qM5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.178
Received: from mail-yw1-f178.google.com (mail-yw1-f178.google.com [209.85.128.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DB1F606A334
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 22:28:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7DB1F606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Gxkt6qM5
Received: by mail-yw1-f178.google.com with SMTP id 00721157ae682-8b7d0db49c8so28791327b3.0
        for <stable@vger.kernel.org>; Sat, 19 Dec 2026 14:28:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797719290; cv=none;
        d=google.com; s=arc-20260327;
        b=BHLOywdeG0jpoiY+nDkH6sfiHHd6tnUe9WMC6vlWyB7SxCGv+Zu+o4ywCX47z+j9z2
         jq0ZLmEJNNqMQhX1ly6T32pYHppKe9jDjm8FZqDEmYqKHYAePSCTro4xEo3aatX2uXta
         aHPYM3aPjQNLRfXqmJC84ZrZ0qJfipMbPywuljAAFmFj/LdSnYY6fhzptsBuydqKwI1g
         seuuRZQDpuY/lqLHAN4852OIsb3iEZ/u1GsrgYJqy5GtSG/Gs8zbcE9qj4hyYwyb2ya6
         FEfeYjDv35pZW1yV8kJy616gLPAid7XughQpjqE2kCBz2P6fMgC1DzaATz6ugqGQOK2/
         /m+w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Pr1Om7KuOWzn3Ob6fzZiz/orH1FMfVtxxpjs3y1Vi88=;
        fh=pMJ4fMaGXof0ISa2BG8ROOueyfKb6l2zdVDcbjiCDBM=;
        b=kgIZeubYFKKiiXfkkel+E0sTewfRmjYkyOEcMOGbaR9C8QZ6P6CFr9x3emcUSdtqJ6
         /wHHcfpo/CBMHu4acyrUBaf1HXFiMFgBnB4JA6nmqkSsM87HNhrFysivdWwwbk+Yq6V/
         kcevKGtpcYZjeCCufAVRdGdYy8FbWcFB4yPxczPdNDvxhb8lzrAeEeSKbbzuZxUg9pMt
         DMJdEqZjhrTvrQJX6BKiGeRCRBJ0npo1fgdxugqedTmqvKLwaxmPKFTbPMjAjMNmsNAW
         RS/R4KUyRfkxvjmFEm6b8c5RpRKA04TBNSDx7DF6juXgoMXYr466+dTFPOgMxnQIxzav
         cMbA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797719290; x=1798324090; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Pr1Om7KuOWzn3Ob6fzZiz/orH1FMfVtxxpjs3y1Vi88=;
        b=Gxkt6qM5ZkEDC4zT0NPNbVsL7W41+yzzf9WTAPYEd8QpMFhNH1Njh933+zp8oh2Hbz
         3wRBPO6oD+vBOxsNplVtM9YU0FYE758bsut44uHFz5xa72mOjLoaxSUVpbM+Qw+/QHcR
         IXwxx652nEyjedM2Cs/B41VYMat8VVkHyiX0dE+I4Rw3TEfC15MNoWDxjlXgOkI0E2TN
         Hzb2xI2R0qMSJ6kmzZhMLhxoKjCeKBHc15c85dwj18Rhxpgy67akNUy0L1KGMXcf7/Kc
         i8FYnCXLP6hkIO1MNfDmZtINIoQQx4ZnPzeCSxOuexEtPoC0xgc+4XDXWv6it031vPCC
         ixPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797719290; x=1798324090;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Pr1Om7KuOWzn3Ob6fzZiz/orH1FMfVtxxpjs3y1Vi88=;
        b=mPIcYRMYlZyAs+d4UFDKorC7k/0n9pCy0TA/11zNT24wzIGqO+kD8qVChF7guxi3zd
         IHothgmy9ZszFjisC7+IZnzQe2qkSHTVmhz7wz8liEEMYEhQTMQ++aLi7KwOJFA2t1Pu
         KxxZRoSpWnyZE22ikqMmvPy49J/PiPmmdKEUn7IncpAtthZvdt0UthDOQOMGsxUcAYzE
         LutiKvjVY++OAFE7wNvkKWsnOXxiwgs+nhMmPzfyBdahIiwqcYUIlm5qLixlhC7Aal6T
         OLRD0Ozfx7JC7yfqtdWBmHASz9YOX0HbN8iq6Em17sB0NC4gx36+toof34yIvj0W0bFI
         sGfQ==
X-Forwarded-Encrypted: i=1; AL+hErHbq5Vh0JXS15xBSARgyzUKfwMKOlCvaQnzHU0MqkEKpvyP04+BNvj70vvPBf8sNV8EbcQ6Y10=@vger.kernel.org
X-Gm-Message-State: AB4q+uHfQuG/ZCDi82l6hI10LQAcd8hxW8T2HeV3zC+7Ubzkse/+UscZ
	swGl+PWFVanmgiJXeSlDpqOUleq5Eti+HvTL/tPtK2yKwTWnxKdx21uriYJEIeqpAYJsmrUiUDl
	eiLvzgFa7dqfvdfY497Qykt6qTw4jhy41bDUAW8I=
X-Gm-Gg: AZFdTZdWrWrNzR2q2p6FoMj6DeyOnFcCiBifuAC9cssO4og26dU0WkcyIqD9fWpEgsy
	dYacQVybXhveVo7TpJklZT35ULWJFM+7OlrrvnMKjHPgPiRDK50zJXg47yZYAx7kBGcaMFf1F1+
	QlrZJ3BOTybNPBJGhyL3CXJ7LIWFnNSZzzQVaiY6g09q80N/c9Rqi0lCxPYezKvwBTpAVgRxvD5
	RNQgTnRQcYAB/UjZUc1Ltfefs4C/zk9jWBlPdEKdLKDzS618MKplSV2AvdwJB/jIg5kUHy0zuuL
	htfWa0RaNBUY8PqejFkInJUkdrF/C8kesF742rhcdV4g59nT0gelfJpfNyyeF9px6KGO4jefEnb
	dQw51VZSQ/57Kwj8FEzn4Ln0/ogQpFeurMfybso+O/gdZrFaFXUe4BYfI
X-Received: by 2002:a05:690e:1385:b0:67d:a511:5e71 with SMTP id
 956f58d0204a3-681d9f7e39dmr701031d50.150.1797719290336; Sat, 19 Dec 2026
 14:28:10 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261219023133.45-1-ndokutovich@gmail.com> <CABJonzb9P2sQ9gOPLV-A=bonpd2D+d1kRqNyh_9uR1J647DH1Q@mail.gmail.com>
In-Reply-To: <CABJonzb9P2sQ9gOPLV-A=bonpd2D+d1kRqNyh_9uR1J647DH1Q@mail.gmail.com>
From: Roman Rus <rus.roman@gmail.com>
Date: Sat, 19 Dec 2026 17:27:59 -0500
X-Gm-Features: Aa3M54qhptAZ5WZlCgkLfcOPSfobMYso63eDaVSPfdtEcikc7BjHO7p0ad8Oa0M
Message-ID: <CABJonzaHQSWPR1fs6Hqi=UgLunxuSds8iJ+LWsmUC3wxMDZTEw@mail.gmail.com>
Subject: Re: [PATCH] netfs: Retry atomic copy after source pages are reclaimed
To: Nikolai Dokutovich <ndokutovich@gmail.com>
Cc: David Howells <dhowells@redhat.com>, Paulo Alcantara <pc@manguebit.org>, netfs@lists.linux.dev, 
	linux-fsdevel@vger.kernel.org, linux-cifs@vger.kernel.org, 
	regressions@lists.linux.dev, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Nikolai,

I tested your patch against my isolated two-VM CIFS reproducer using
identical v7.4-rc5 builds (kernel 7.4.0-rc5-cifslab, same .config,
taint=0, separate fixed-kernel Samba 4.17.12 server VM on 6.1.0-54)
swapping only the signed netfs.ko module (pre-patch blob 42ca521fcad3,
patched blob cab03444b9d5).

1. With controlled memcg reclaim pressure and default dirty ratios
   (MemoryHigh=2500M, MemoryMax=4G, MemorySwapMax=4G,
    vm.dirty_ratio=20, vm.dirty_background_ratio=10):
   - Unpatched: FAIL, write() returned -EFAULT at 2,782,920,704 bytes
     (netfs_perform_write returned -14; source buffer readable and
     matched; ~4.6 MiB swap; high 166, max 0, oom 0).
   - Patched: PASS, full 10 GiB (10,737,418,240 bytes) copied, fsync
     and SHA-256 verified in 292.3s (~4.6 MiB swap; high 31009, max 0,
     oom 0). A kprobe on the new copy_failed branch recorded 2,432
     retries (2,445 in kprobe_profile) with zero negative returns from
     netfs_perform_write across 24,883 calls.

2. With my original lab settings (MemoryMax=4G, MemorySwapMax=4G,
   vm.dirty_ratio=80, vm.dirty_background_ratio=10):
   - Unpatched: FAIL with -EFAULT at 4,598,005,760 bytes (no OOM).
   - Patched (2/2 runs): hit copy_failed 36 and 13 times with zero
     negative returns from netfs_perform_write across 4,403 calls, but
     then hit a memcg OOM kill at 4,616,880,128 bytes with
     file_dirty=4,261,412,864 and file_writeback=12,582,912.
   - Note: this same memcg OOM also occurred earlier on unpatched 6.10
     when avoiding -EFAULT via mlock (file_dirty=4,276,813,824), so it
     appears unrelated to your retry patch (just dirty cache exhausting
     the 4 GiB cgroup once -EFAULT no longer aborts the write early).

With the caveat about the separate dirty_ratio=80 + MemoryMax=4G OOM
above, your patch fixes the CIFS -EFAULT regression in my tests.

Tested-by: Roman Rus <rus.roman@gmail.com>

On Sat, 19 Dec 2026 at 01:29, Roman Rus <rus.roman@gmail.com> wrote:
>
> Hi Nikolai,
>
> Sorry, not a kernel dev here :)
> Tried to run some repeat tests on my proxmox using the same
> `7.4.0-rc5-cifslab` kernel, with and without your patch:
>
> | Result | Unpatched | Patched |
> | --- | --- | --- |
> | Data written | 4.28 GiB | 4.30 GiB |
> | `EFAULT` | Yes | **No** |
> | Retry branch triggered | N/A | **36 times** |
> | OOM killed | No | Yes |
> | Full 10 GiB copy | Failed | Incomplete |
>
> Will try to get more details, but Codex is refusing to do anything,
> considers it cyberthreat
>
> On Fri, 18 Dec 2026 at 21:31, Nikolai Dokutovich <ndokutovich@gmail.com> wrote:
> >
> > netfs_perform_write() faults in the source iov before grabbing the
> > destination folio, then copies with copy_folio_from_iter_atomic().  The
> > faulted-in pages are not pinned and can be reclaimed again between the
> > fault-in and the atomic copy, for example while waiting for the folio or
> > under memory pressure.  If that happens, the atomic copy can return zero
> > and netfs_perform_write() returns -EFAULT when no bytes were written in
> > the syscall, even though the source buffer is valid; retrying the write
> > with the same buffer succeeds.
> >
> > This was reported for CIFS buffered writes under memory-cgroup pressure,
> > where the write fails with -EFAULT after several GiB while the mapped
> > source buffer remains readable afterwards.  The bug was introduced when
> > netfs_perform_write() was added in v6.8 (c38f4e96e605); 9p has used this
> > path since then, while CIFS only began routing buffered writes through it
> > in v6.10 (3ee1a1fc3981, "cifs: Cut over to using netfslib"), which is when
> > the regression appeared.  On the unpatched kernel the same race can also
> > end the syscall as a short write.  The failure is reproducible on 9p with
> > concurrent reclaim of the source pages: write() returns -EFAULT and a
> > retry of the same buffer succeeds, so the same mechanism can explain the
> > reported CIFS regression.
> >
> > Mirror generic_perform_write(): on a zero-byte atomic copy, unlock and
> > drop the folio, reduce the chunk size if allowed, fault the source pages
> > back in on the next iteration and retry the loop.  Only return -EFAULT
> > if the source pages cannot be faulted in.
> >
> > At the minimum chunk size, retries continue until the source pages stay
> > resident or the task is interrupted.  Each retry passes through
> > balance_dirty_pages_ratelimited_flags(); when that does not return an
> > error, cond_resched() allows the task to reschedule.  Signals are checked
> > after acquiring the folio.  A genuinely unreadable source still returns
> > -EFAULT at the loop-top prefault when no bytes were written, and partial
> > progress is returned as a short write.  On the same base kernel with this
> > patch applied, the 9p reproducer completes 2048 MiB without -EFAULT, with
> > the invalid-buffer, resident-buffer, fsync and readback controls passing.
> >
> > Reported-by: Roman Rus <rus.roman@gmail.com>
> > Closes: https://lore.kernel.org/regressions/CABJonzZYerAPD02qvdDUh+RJBYeL7ps9M6p+cBRcC_F671auYw@mail.gmail.com/
> > Fixes: c38f4e96e605 ("netfs: Provide func to copy data to pagecache for buffered write")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
> > ---
> >
> > Roman, could you please test this patch against your original CIFS
> > reproducer? I reproduced the same failure mode on 9p, but have not yet
> > confirmed the fix with your CIFS workload.
> >
> >  fs/netfs/buffered_write.c | 16 ++++++++++++++--
> >  1 file changed, 14 insertions(+), 2 deletions(-)
> >
> > diff --git a/fs/netfs/buffered_write.c b/fs/netfs/buffered_write.c
> > index 42ca521fcad3..cab03444b9d5 100644
> > --- a/fs/netfs/buffered_write.c
> > +++ b/fs/netfs/buffered_write.c
> > @@ -368,6 +368,20 @@ ssize_t netfs_perform_write(struct kiocb *iocb, struct iov_iter *iter,
> >                         break;
> >
> >                 cond_resched();
> > +               continue;
> > +
> > +copy_failed:
> > +               /*
> > +                * The source pages can be reclaimed after the fault-in above,
> > +                * e.g. under memory pressure, in which case the atomic copy
> > +                * above can return zero.  Drop the folio, fault the source back
> > +                * in on the next iteration and retry instead of returning
> > +                * -EFAULT.
> > +                */
> > +               folio_unlock(folio);
> > +               if (max_chunk > PAGE_SIZE)
> > +                       max_chunk /= 2;
> > +               goto retry;
> >         } while (iov_iter_count(iter));
> >
> >  out:
> > @@ -384,8 +398,6 @@ ssize_t netfs_perform_write(struct kiocb *iocb, struct iov_iter *iter,
> >         _leave(" = %zd [%zd]", written, ret);
> >         return written ? written : ret;
> >
> > -copy_failed:
> > -       ret = -EFAULT;
> >  error_folio_unlock:
> >         folio_unlock(folio);
> >         folio_put(folio);
> > --
> > 2.43.0
> >
