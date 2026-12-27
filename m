Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798378720;
	b=049Vy1sT2hOHjgW5kzmCK2XEcUI/ARfZCJMYnW3/cwD4yqyTGlY+DtiqRy0NNiSzmUsc
	 rfoN/eXpnlEouHekwtgSXp/ws08Gn4FlHyoV7vDue/pwa4EwdyLGOtwRI3L8/7TLx01C4
	 JLc0LCgK5J5XHxBOxTniaW0122T6GdQcQmTZ/xus8lfsfjeVcTKMGM74SyNsvKLfZNBm6
	 TS3+QLitja9jmrReHSXVi0ylZSDlOQLO2QighslQv2epVdfbY3do3wGLgdfdk7KrjxXD4
	 WK5LYQlaIIMmPWqcN4U+zwE3U2zrWInsthITcj+mzaqX+6rLNZPqt39/1ymop2xSFdQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798378720;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=KGO9YXF2+jQWcw6UE22kq3NoHkDRBFNce6dIS+MTkqY=;
	b=cPLn5dl17+mJtt5acXistB3O1F3yIzO7T3ICCJ4HlBxEOUCd0JXCjBBk1heX51qbnvm9
	 NssrooPXIW7odevBjc5K4YZuygSV2zaoe2lDm+RZTsBDIAyh3RE0HWPV8HInk5pJb5SbB
	 MrZvFodlAv2eP8nEOqvJC02E9THzJB2Hok1//fNNFy3GOgonZw5snOkXi5LGpqcJ88yzw
	 e2nq09X9c2oBLk4TFa/Gsqg/gBdWoEe760h2VejrGbITSIaz55eK9Jg+UeNAA4Erl5Nio
	 kMp5wh1Y6fcCfYlLHtAFKW89D7Z+4qNYzfa1Jniy2xZv+89BQuJT2A58AzZMWYFvdnw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jatLL1O7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.172
Received: from mail-yw1-f172.google.com (mail-yw1-f172.google.com [209.85.128.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6473B606A321
	for <stable@vger.kernel.org>; Sun, 27 Dec 2026 13:38:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6473B606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jatLL1O7
Received: by mail-yw1-f172.google.com with SMTP id 00721157ae682-8b4f4095a7aso37375857b3.0
        for <stable@vger.kernel.org>; Sun, 27 Dec 2026 05:38:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798378719; cv=none;
        d=google.com; s=arc-20260327;
        b=n578W5TrBA2qwGxGC2pJZ8wE9DQL+nVlzVTMbQpc4XQTRIx+7DolrR3wrEVXei7zJN
         +SdTlo7LYZYp0VgenlsBGg0FH3EofLKE2Ma1ZSkb3JPddnPuwuRL0b+2GJMgu5RmtFfK
         tvOAQrd2oC/E6De73kcPnu1lP0ee9k/VOiqpkYqw03KQvVv5sReGQkCGoYa95KabrJv1
         lf+Km2JrLwSrtLwoU1MAB+sqFsLdZ+FD3/y//ADhk3tp6jW6rHnAzcwp3n13PtpyEcgd
         cHNQU89ncytpJ0vsBihsv7VIDOyofbz0HUk72lw2SAC9p1VvA9rZFFyAMki7x8Ddy1zB
         9gSQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=KGO9YXF2+jQWcw6UE22kq3NoHkDRBFNce6dIS+MTkqY=;
        fh=2IShxz2QxZcGJL7GOfjx+rNlEq7XjXFdDcDbLHvT+qA=;
        b=gqSSSihuqfaFVKUTZv7uAw4H0CCcjZlB+x/3bnPurrgemNBAlT5YlLLZbAQ1j9MOka
         Z1cDR1Oe6LM8wI0a1nIVMkDhb86sdd2GtXOI4UM0EprekmdT0TOHTIeZm6vzLUOD6sUG
         QPegInoH99RHEtCzJVVt+aJv2kwfdaZT1tny5gvJD1QyzV0GLOB8vMPEsTm30dSUWC4h
         Bma2BucKAetvPfGe1ukL50qkEys514pehzO6lUSapRAvkUF/pxM/JICoxh1pPI49UY3s
         ejCYszPeU84MjQcXkdVieFih6eyRJjRalRZjDS9RFN9cV+4wsFPfah8rklfkWy2t/DRo
         4Z+w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798378719; x=1798983519; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KGO9YXF2+jQWcw6UE22kq3NoHkDRBFNce6dIS+MTkqY=;
        b=jatLL1O7F3xXkiCNGgZwHT6J2C3yPpZfbWQjVRb/m6RlIjcggKP/Ar8MfY8xmrl9T7
         zswq/AsUgU143/SQIogFjR1jLeVytY/Q1Y5/IqmlRRsEroq7e4ENZlIYIjMj7gOQ9C9b
         qDC6qoPmETzo6i93GtzlzDRMMFBu8uoTugYktEm0RfkZfvUsF1IU0hSzWAx4a5OTJOgn
         g2KbwYuBolUYPQAHbNfclHCYAbgGr84ZSZJIDGHxdFXNq1R2DjsI/8SsHPADjPAtnUd8
         IFaUkwH97kE7w3kQhTQ6nYqgTsVDUc2zoZYIZcj0eFMfCbiyB+6J6xDnI+d3b4EO7q8w
         zq6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798378719; x=1798983519;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=KGO9YXF2+jQWcw6UE22kq3NoHkDRBFNce6dIS+MTkqY=;
        b=SkmOBG3bGV2IvWe9GSJcDW9AJE9qcslfhyKAXKlDC77EHpgIegoB60pdveiE5Oqrn9
         npGFxlx1fvJ3oCbPrDgqstv8Fj+Tp3HmCU+8IuTKt+mDxlf2hZPbxGLIzGDFI6lZYkV8
         PDhMWd7QXzaoMmipttt9Wo35HHJUatLwxO938iGsO6VQ6Dw9MN9TxMzfDqCurVy3s39O
         jMmLOV+xIyOuqNZeeJ+BJEz7baOP5sdr5wFNNPeXQp80H92yr3G1f15x57JOgTFURELf
         eJMbzkbOm/b1K3sO0EY1CpGJmuXa+O2lNJjPzbUoaHF20DzKAAEYTOWvpe/CM4XW+7AR
         nECA==
X-Gm-Message-State: AB4q+uEDZeqoD86IlDXpYq+tQsmY9vn2XLV8ysLCAnpD7JL2QgNklDlI
	52iDrJAbhDJqjPMvbSlt2eZutoc+ZyASw/Ur2lSNeKKiKsrywlF8vzYLunuaOdiHQdV3HOCbFUy
	yZKQIpwZ+azqEGaXNCoN3X1akuFoFayo=
X-Gm-Gg: AZFdTZfD8u+v3BijUZHzbZHsJ05rUg7u7j3uOKJDWhmlYz62gJhz/JQ9J4+KGz7EOa6
	UPcSd6CrPUSZiExbd9AuoFGmpXGWem82nhFTeBMjJO1B7aWxK8Q3kzmDF+qn4rxlXtHBDNdVG7q
	ChycALAcz+1nS6M/Fxj3c7+5hMqiQkMevfwH4O8Vecaxtg/xT4gaJiOhx2PXfcFjoh9WayveVC0
	7B4uF7cR+D9wvmwwTgabYCakt1YXIG8zrDwW86LkfY7aMPZTRyYOh4d1UfxySA97P0JY2rq4cgr
	NwSGv3KFoT1liLbSyMKm2YbbPijIHkLpYwtWrv/zxlkDQbi9UrHKBo9fFa1oz4LzgeHfFEwHpqT
	3lrKZT7xuDlqE7B4KwlTh59gfdZ/oZ73nb8U4j6+lNo04h+0wacygRgqVsEs0mr9mYbit28CCdH
	/lMKdD1sCWvXV+T/Es+duJ59h1Oo1DWXcqtz9CtLgtEF8V2Q1uC69krupBaFqw8NClxW5ktqwNF
	4zIUweeOibwjynvmDoCDqnKiUQYwrNCPKA=
X-Received: by 2002:a05:690e:130e:b0:682:9b3:e741 with SMTP id
 956f58d0204a3-6820eb724cemr6275003d50.64.1798378719395; Sun, 27 Dec 2026
 05:38:39 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Valerio Ruggeri <valerio.ruggeri@gmail.com>
Date: Sun, 27 Dec 2026 14:38:03 +0100
X-Gm-Features: Aa3M54pPaUqreDeCqiWu6IqDsVHSp8Sthe4EsLnPcDNj6AIihOoQWzmfjH8zcz8
Message-ID: <CAEhxtxZRke8OZdQg6_6arv+qPaMTWXFiPmJkRPTUJ+MLbXMuTw@mail.gmail.com>
Subject: [6.1.y, 6.6.y regression] xfs: file system shutdown in
 xfs_iomap_write_direct, please backport 21255afdd729
To: leah.rumancik@gmail.com, djwong@kernel.org, chandanbabu@kernel.org
Cc: stable@vger.kernel.org, linux-xfs@vger.kernel.org, hch@lst.de, 
	cem@kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

(I am sending this again as plain text. The lists refused my first copy
because it had an HTML part. Nothing else changed.)

6.1.y since 6.1.138 and 6.6.y since 6.6.58 have a regression: a direct
write can shut down an XFS file system that is healthy. What was not
synced is lost. xfs_repair finds nothing wrong afterwards.

  XFS (vda): Internal error xfs_trans_cancel at line 1096 of file
    fs/xfs/xfs_trans.c.  Caller xfs_iomap_write_direct+0xe1/0x1b0
  XFS (vda): Corruption of in-memory data (0x8) detected at
    xfs_trans_cancel+0xde/0xf0 (fs/xfs/xfs_trans.c:1097).  Shutting
    down filesystem.

It came with the backport of 6773da870ab8 ("xfs: fix error returns from
xfs_bmapi_write"): ddbfb6adb059 in 6.1.y, f43bd357fde0 in 6.6.y. Since
then xfs_bmapi_write() can return -ENOSR, xfs_iomap_write_direct() does
not expect it, and cancels a dirty transaction.

Mainline is safe because of 21255afdd729, which is in neither branch.
These three commits, in this order, apply to both:

  9d06960341ec ("xfs: don't open code XFS_FILBLKS_MIN in xfs_bmapi_write")
  2a9b99d45be0 ("xfs: pass the actual offset and len to allocate to
                 xfs_bmapi_allocate")
  21255afdd729 ("xfs: do not allocate the entire delalloc extent in
                 xfs_bmapi_write")

What I ran, on vanilla kernels in a VM:

  6.1.137                              ENOSPC, the file system stays up
  6.1.137 + ddbfb6adb059               shutdown
  6.1.196                              shutdown
  6.1.196 + the three commits          ok
  6.6.166                              shutdown
  6.6.166 + the three commits          ok
  6.12.123                             ok
  6.12.123 with 21255afdd729 reverted  shutdown

6.1.196 with the three commits, 7e51399bf330, XFS_DEBUG and
XFS_ASSERT_FATAL ran 500 random programs with no assertion.

d69bee6a35d3 ("xfs: fix xfs_bmap_add_extent_delay_real for partial
conversions"), of the same series, is already in both branches.

Please take 7e51399bf330 ("iomap: cap DIO reads at the last block of the
file") together with the three. Without it, they make a false -EIO of
direct reads easier to hit. I asked stable@ for it in a separate message.

I send the reproducer to the maintainers only.

This was found and tested with the help of an AI assistant (Claude Code).

Thanks,
Valerio Ruggeri
