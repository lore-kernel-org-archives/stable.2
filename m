Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797647497;
	b=iMyirMktYnMsyfdgKyqljTVvEo1Lryzo/SnBqckJJ1uBT1SQcM9Mb4KMX6GrjoXRcu5f
	 mXqz429Nyv57eR4oJDqg2jlZ40LkJYSlr7UE1x0XFCa9SIpHaDV5Bt5FuEbF9XniuAqrV
	 gVw3Ab2SZH6hxlR2rzm6JYyQ28SNzbCPSOd9ApMP6e4JzQjqSPsMqXMxc2PMlo1T98o3L
	 SAkyB+J/Ak67q/eXYj0qRRTs7ED19Rf3gWcictxsjMOxc6qCz8zzdTEPU0P7wgB4j5ocJ
	 7a8kN7PCZixvStT/CCfE9DevdbHVwmGk+zQji91nEZoFt7TIt5bqd4+rh9XujRShysg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797647497;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=T0eBOc2VvdN1wWQjSqk3+XDitynPf4UGBAj7r7gCu/U=;
	b=uWV8NYQdwijIGv750r98xw1dU8x1uCVRS4X01UeyZM0+s4aNEwH1l3r0+VBoP/KKCKGZ
	 1djONpRRo2JfxeIqDSwkIxiX+qCzGAcJ3TiCtrC1uHLMsBW18wBffwpLD3dUBEAcJCAxu
	 LbWsdZT04kYtZxPFtNEFIZZGPAjl4oDEpIVWBO3GK3rB8BeJJyPiClpg2BjL5VHw6VftJ
	 DhhVnE91w7SLaQ0hPbJ1vDgFBhuLirNr5rPsrqBqzSUcpjtJdm6A8Q4FRHcbHnZofqpYU
	 P5lLFOhLu8Dqix2dm/GPneylhuViJmmRz5n6x9qoq0ckWf7VvOaWJnnB3RPpcu/D98w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mtUEwq9y;
	arc=none smtp.remote-ip=209.85.219.41
Received: from mail-qv1-f41.google.com (mail-qv1-f41.google.com [209.85.219.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 465D6606A32F
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 02:31:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 465D6606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mtUEwq9y
Received: by mail-qv1-f41.google.com with SMTP id 6a1803df08f44-921d253bb28so23264116d6.1
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 18:31:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797647496; x=1798252296; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=T0eBOc2VvdN1wWQjSqk3+XDitynPf4UGBAj7r7gCu/U=;
        b=mtUEwq9y0IfSCrGwTCGe7cIPVr4tedz+N6F2dALvPNy7he6cCb6OqZdSQMC4ekQeSX
         MU2SgT892O7weQCsNgWkDlQjoRwryBStUrDrFU0fwUxWk10JImKn8kUOintA5woYpigW
         ebb16Ixyr6lg0i4b1QXkS80WQm1VieXzLSmodoxybnzv2ucPLm3BdbcUj6FjzHBMqugY
         c85xPZprhoVmh0XViXLtUuS/CnVgvR5sxF8jYZfm3+GnY1i0HEUCqXQjch9p/hBsEOrl
         pWAmXj28orp4o096NGGH6Du09SebAM2nQQGa8zFjD+0j20wU760jHMnEk8FTbGSzxwrc
         wnTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797647496; x=1798252296;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=T0eBOc2VvdN1wWQjSqk3+XDitynPf4UGBAj7r7gCu/U=;
        b=wEpSmUBa0UFmxpXvSbVjneJ/DiLPWBzFo0wpN75tpmnmiibRITn734HSocFQDJ+sfX
         LI8VVokuNweiUq0f2Y9VjiCLX2Nbtd8B8+DOGXAnaz0/vdH4PxWKo8HEs3+VuglgcRvb
         LUCegqWPT81YPXGEK/lF81hlebzJnjCLKvbDhd26+mXBKfaf5GdBb8XlXwC0cwTYaBIM
         fzbHqFicMVBrU0scdr+5+f9m4o0GHvHVaelyLwoNwrU4pMO4VKjlvDkcaBpXpz419me3
         uqnx44oZ8Fhor/uyF4gnaXL23SzYO/LPcm0mQp7IKM6XpYsG802pThn+tbZ3yxzpbqd7
         UDJg==
X-Forwarded-Encrypted: i=1; AL+hErE8HOmSS6nfqwIfazf/NrBBFGl2Ykn8bDY04ZXz6RXb7xSAg3zfPqT+loALPjWajCj06QsCbpo=@vger.kernel.org
X-Gm-Message-State: AB4q+uEu8dghEMbXLyWs/FjdRaYZ+jwsaS7XU6BoTIu+ecTp/kzEjaUa
	9OPLlfO5PZrl6fMd4dJ+m9hv3Ca3J8yz/vJgE0tZ8aB6lLE3q4bFHEwR
X-Gm-Gg: AZFdTZf3jFUrnHO3Yd15N4bMxURLxOzUkelDeetK98IcKOYHraZlmAH5IFLhi2tsHnM
	Y2kK1o7AzeAQ0dLaDaJT+E60ooUF78w6+GLm7Llh4OgJUeyQ/FX7Cs5X6Ev9Wqjpt5fLPMRYOh7
	MAQvbK3/ygNmALwvVNp3sT4N0SLrYhGrgLQqeQ7WVJ3EZQF6YK+GhZY+Lv+d5FFQZYBaADdyy7M
	yik3KvazzqLiat3n1R8rMKcF1C+18bsz2uNFbSLveuO52T+ArO9UVPJ5V6+HSSGtVU9NiIdu6W+
	TZ1LhNgEh/ZSWwUV+Bso5wozt2U42oxV+mwFcBGOtreYWt0u2AYya0tppecDZxzQQXgnuLM85ZK
	Gngy2Dq+Q650Thw9+Rjr7OicCN8ZneQVlMTsHegNRDqasCW3XFEshU62CvVS1uLiOAPnAgVBoKO
	RgKWmYLaa/5JPTbkMB3Bk72mrb4kXfHhk1zdkeuUugtbc2RrBydrdKUF34vF+K1jnOr6SkIfsrs
	IZKZas9+DLQiJp7mOiP1CJcPzfITd+Y3vyLnaR21q17KAOwopFJJY9DGIXCIHqOt6tr2F1BNP9Y
	YnWOfzUoJ42Ut3fyyLkaQR/CHDfs86DYWqsqIZ7spFmD7DbVj5pQ795WkkizgK/s90hMnqyi+71
	Svjm5b18r/ysObEqpMj+0ns1cQQ==
X-Received: by 2002:a05:6214:e8d:b0:924:4116:8098 with SMTP id 6a1803df08f44-9246ed9d01fmr8955666d6.37.1797647496260;
        Fri, 18 Dec 2026 18:31:36 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246ef227cdsm2829876d6.16.2026.12.18.18.31.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 18:31:35 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: David Howells <dhowells@redhat.com>,
	Paulo Alcantara <pc@manguebit.org>
Cc: Roman Rus <rus.roman@gmail.com>,
	netfs@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	linux-cifs@vger.kernel.org,
	regressions@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] netfs: Retry atomic copy after source pages are reclaimed
Date: Sat, 19 Dec 2026 05:31:33 +0300
Message-ID: <20261219023133.45-1-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

netfs_perform_write() faults in the source iov before grabbing the
destination folio, then copies with copy_folio_from_iter_atomic().  The
faulted-in pages are not pinned and can be reclaimed again between the
fault-in and the atomic copy, for example while waiting for the folio or
under memory pressure.  If that happens, the atomic copy can return zero
and netfs_perform_write() returns -EFAULT when no bytes were written in
the syscall, even though the source buffer is valid; retrying the write
with the same buffer succeeds.

This was reported for CIFS buffered writes under memory-cgroup pressure,
where the write fails with -EFAULT after several GiB while the mapped
source buffer remains readable afterwards.  The bug was introduced when
netfs_perform_write() was added in v6.8 (c38f4e96e605); 9p has used this
path since then, while CIFS only began routing buffered writes through it
in v6.10 (3ee1a1fc3981, "cifs: Cut over to using netfslib"), which is when
the regression appeared.  On the unpatched kernel the same race can also
end the syscall as a short write.  The failure is reproducible on 9p with
concurrent reclaim of the source pages: write() returns -EFAULT and a
retry of the same buffer succeeds, so the same mechanism can explain the
reported CIFS regression.

Mirror generic_perform_write(): on a zero-byte atomic copy, unlock and
drop the folio, reduce the chunk size if allowed, fault the source pages
back in on the next iteration and retry the loop.  Only return -EFAULT
if the source pages cannot be faulted in.

At the minimum chunk size, retries continue until the source pages stay
resident or the task is interrupted.  Each retry passes through
balance_dirty_pages_ratelimited_flags(); when that does not return an
error, cond_resched() allows the task to reschedule.  Signals are checked
after acquiring the folio.  A genuinely unreadable source still returns
-EFAULT at the loop-top prefault when no bytes were written, and partial
progress is returned as a short write.  On the same base kernel with this
patch applied, the 9p reproducer completes 2048 MiB without -EFAULT, with
the invalid-buffer, resident-buffer, fsync and readback controls passing.

Reported-by: Roman Rus <rus.roman@gmail.com>
Closes: https://lore.kernel.org/regressions/CABJonzZYerAPD02qvdDUh+RJBYeL7ps9M6p+cBRcC_F671auYw@mail.gmail.com/
Fixes: c38f4e96e605 ("netfs: Provide func to copy data to pagecache for buffered write")
Cc: stable@vger.kernel.org
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---

Roman, could you please test this patch against your original CIFS
reproducer? I reproduced the same failure mode on 9p, but have not yet
confirmed the fix with your CIFS workload.

 fs/netfs/buffered_write.c | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/fs/netfs/buffered_write.c b/fs/netfs/buffered_write.c
index 42ca521fcad3..cab03444b9d5 100644
--- a/fs/netfs/buffered_write.c
+++ b/fs/netfs/buffered_write.c
@@ -368,6 +368,20 @@ ssize_t netfs_perform_write(struct kiocb *iocb, struct iov_iter *iter,
 			break;
 
 		cond_resched();
+		continue;
+
+copy_failed:
+		/*
+		 * The source pages can be reclaimed after the fault-in above,
+		 * e.g. under memory pressure, in which case the atomic copy
+		 * above can return zero.  Drop the folio, fault the source back
+		 * in on the next iteration and retry instead of returning
+		 * -EFAULT.
+		 */
+		folio_unlock(folio);
+		if (max_chunk > PAGE_SIZE)
+			max_chunk /= 2;
+		goto retry;
 	} while (iov_iter_count(iter));
 
 out:
@@ -384,8 +398,6 @@ ssize_t netfs_perform_write(struct kiocb *iocb, struct iov_iter *iter,
 	_leave(" = %zd [%zd]", written, ret);
 	return written ? written : ret;
 
-copy_failed:
-	ret = -EFAULT;
 error_folio_unlock:
 	folio_unlock(folio);
 	folio_put(folio);
-- 
2.43.0

