Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797661793;
	b=XwGHrk5hRElKPIkv8uQB7nwY6RSxISez96Apr5iXIwCDVExg3Ko4WFurBIOEmcirjH5/
	 wryv89dkIePvAh3bth0uzs/FR1q10u18ThHW2pPCYxBMUH2NPZsA8swiU/bPncNv9b+ZN
	 PBjkkW3QmLnH78WqBX9PYpSStz7Y01s/q0wEE0+KEsk2BeRpCggfp9bmav6WxJsVPFrPX
	 8scSCR7oTJ4ogIn4oiFAjRyRlrtv5kSKN1e6xoqDNyXtGeQGzxCIH63Wz0brVMlOATFDz
	 RkvBkPkwsLsYWhbbFHlDNV91Yd6waLughCome4XOnKqrmOvjJatduzX/0qN0y7EwwrA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797661793;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=0ZWLZ8utAR6NuWMqFz9UTiB5JGyX9SrttLn6hZwK8kY=;
	b=n/FvdagwInYm33gCyYrmfYIBL3CgPaIKNXZNTR4CLYeZvl1rdT8ww+++qnKpbHE3Td7m
	 Sbs7zugfmVQL22sQCsvvlp2M8ZbXxHTyNOauj6pV9rP0OVADD6NlP4Uxr7J1JclP3iLhW
	 T8s8rEi7RQ16n/RaGnRxuigcFXBnxGbJOo0CKJ3atEQ//+/jb3SpcGrb828R/eWI+TLEl
	 A6yEoqxHI3jE0CN+zDSwjVAY7ySg2rga+jVa+QRk1rTUm8MtqCTa/XEW8azv9TSj0EUyZ
	 q31uoBy1M2gMPusf/4rYXayXDDbllcHSzrzGWHaMS8OdFPg1Wt2ORQogU7DAKtf30EQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BZNGgyfE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.42
Received: from mail-yx1-f42.google.com (mail-yx1-f42.google.com [74.125.224.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B16ED606A33C
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 06:29:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B16ED606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BZNGgyfE
Received: by mail-yx1-f42.google.com with SMTP id 956f58d0204a3-680c5f45206so1831094d50.1
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 22:29:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797661792; cv=none;
        d=google.com; s=arc-20260327;
        b=Wf8AUbAuYnDGuW0/648hK+Vt5UDbdV/dGp41c75/qiicCFNVhy2ukjGnu+nk6dm2Jc
         16NOON9F4Z9Nfn6lPgNCzcOse3hCXTLsNOqHYurjbqixhl44v6C4I1Y1JP0Y0mWMTKaw
         tz2WPk6Y9qkAeZZK6kMuu0shUru89fELG0s+4qrMdgqdxYRnoeQaL6iXst7IYuyvfbvP
         7/83WNq+Y15G/s9XD9b+sKOFkWsHiq1lCyKPRjt+klLOBAaBCDaUQNcB2958+7ayk84T
         tLhLO4ipX/eg7R/wf3CHmyXcq0fUqK0OLrkhF2l6KMjw/3QRxYm2Rj8kx3x5NZwhcVoV
         bqbQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=0ZWLZ8utAR6NuWMqFz9UTiB5JGyX9SrttLn6hZwK8kY=;
        fh=5T/rN+pVTQ8Zc3ITnAoHrmOS57jVTcOnRzH1fZjKpzo=;
        b=bapXnpLu34plHWb8n1eQf48EaiV5OAgovDtiMNOAGUpvnelCFw5CLrUtCvV96h5OCx
         uXX2V/eDrgj2+HCdSE7c/aWYDKSCFBPQIRnT8xvd/2AHYmk3G42pq0m7wWXCTrdRXHdM
         jXHY7QqkEVhzLNtqJuxXLixmdh4gh2nMINqjy2nvb3I6ValVA/H0cJ+SZ07nAx38bSx/
         GZS3gpwbujOk7SQEOJ6IKPZGiHYB5eL1OaTAuim+L1jtL00CXdBRexyBuobiFKAhbtCZ
         +ASAb643Ye/C4LWYB9qnxqlHKLMHOgKHOd4Wd4krH830SPsW7eNH3uewHA29h6vZyury
         QKzA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797661792; x=1798266592; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0ZWLZ8utAR6NuWMqFz9UTiB5JGyX9SrttLn6hZwK8kY=;
        b=BZNGgyfEjOwEEIuudbDPPOOyJECpe0cpSbEEZYE/t2d7Y369DeME1PUFHAbFIFVdzd
         usm/m4bffSBEa0qHivoGwVP4ZQKMHk9Ab4xIl6qpa4qyI0vhs7PJvpexYc9NlO6/3Dro
         EuO2uYRRVOzbCIO+AJtaGMBywXZ/ZiKlpSYOMzP4BoNwQcKuPFxc8l2U2ncHnrC/Uj75
         IYIgOFYUuRDmby9sr+D34LACxwFdTrSez6iE5mjDd6z7BDlghs5xD6cm01H/hhpK0KeX
         p67F+txYS1q4sTYOzpekhCse9CiY+GqqtH4rH48i2+1RjTHpPbE+5atWGHv3NhYASI04
         vyjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797661792; x=1798266592;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=0ZWLZ8utAR6NuWMqFz9UTiB5JGyX9SrttLn6hZwK8kY=;
        b=YDzVzbgNelQAzubH0IxwSiCeubQdeGShO1slbe9SZk3Nso2NE13U9OhPKvv6NWRV+j
         nWoad1A0tj2mUyQjBwIjyq1v6jTQPBK89uwWOaJ50vAg7DXT++Xy6ETsSrJnHm0fbUdk
         kUWABSZysqwKoFtw8ffNRgjG13waQOfQz7Etg/q0MZ8xmo9i+YJMR+ddloaF0hUXhmdt
         iYz3mFpvQdpNyuPtE7FkiDCI2SSHwfxk2GlzT5XAuidTvUeuRrHnON5iY4xU0ZdgNp8z
         saOCwbHF09hOFCl1xoyu6glAS0Rn78YbrdSNAXJYOMRiQQZ1PMXkdRxn0OATBssPn94x
         9Imw==
X-Forwarded-Encrypted: i=1; AL+hErHhI8YZZimWuk3NqPT0F2hQkZQcz23l9ekMEqf+SN4UddRos4awb4IEQPXGw+qp5PX4cx8xMgw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGOCtRoyUuJsHpgqHjyo4EEICbjwnkxdJG6uQyW3Pyi4hjGHqEZ
	CWpK78jGGkBcFxAbpbZGBRFXVceHG34lMSfhf+b5Yw7yfnTOfIZSIjxHKIi5Y4tSBEYFVHRgFFp
	0AVF6LgJlHt2UAZVtp4aQpmy4PEgFZNE=
X-Gm-Gg: AZFdTZcYYdaDiCyDegkKJpwXXE/5CCR1Ka/+9olymQLTToEg6pa2ojIiVbqFN2AFjmM
	XWL8/snnrgKZG7AoQZFfLZo3+OdZGaZhYXltXkTF4YIS2Jc0fIDZsIJjGPHx0jBX6fUYaBnulxV
	d/NItvGRAcn2fTQcN5u1z6dR6VW/t1bFu74ng06DGsV6O5BIMI63U+EkJVkiS3iB7NGQwG1Ryvy
	dx/hVsbG8cNZ47Nzwv/Q3YXIeLiWlbSe/Ysx47kbhxXE2h5bbQgdmVv/mzNMKYndfZEgufUs1RH
	6xckv/DPTqudeo1yVTJhxoXdwKt9jVmTYi2E7YhzK0HsTsaK5nrHQfzcjaJ6/gRZ9jgcNnxygJw
	YYIfHAGAjEHhwxHEhh5bYZRnTzfh37rDXZs/IUrGD12LVDO5eVq4gty1s
X-Received: by 2002:a05:690e:13cd:b0:67d:d80e:bd7 with SMTP id
 956f58d0204a3-681d9f96e41mr203461d50.95.1797661791798; Fri, 18 Dec 2026
 22:29:51 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261219023133.45-1-ndokutovich@gmail.com>
In-Reply-To: <20261219023133.45-1-ndokutovich@gmail.com>
From: Roman Rus <rus.roman@gmail.com>
Date: Sat, 19 Dec 2026 01:29:40 -0500
X-Gm-Features: Aa3M54rvEw5o0ujrnw5sbuxMguRBgsbGzFBAZkGuhATPBqNCRW5eB2WLCXrIRfg
Message-ID: <CABJonzb9P2sQ9gOPLV-A=bonpd2D+d1kRqNyh_9uR1J647DH1Q@mail.gmail.com>
Subject: Re: [PATCH] netfs: Retry atomic copy after source pages are reclaimed
To: Nikolai Dokutovich <ndokutovich@gmail.com>
Cc: David Howells <dhowells@redhat.com>, Paulo Alcantara <pc@manguebit.org>, netfs@lists.linux.dev, 
	linux-fsdevel@vger.kernel.org, linux-cifs@vger.kernel.org, 
	regressions@lists.linux.dev, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Nikolai,

Sorry, not a kernel dev here :)
Tried to run some repeat tests on my proxmox using the same
`7.4.0-rc5-cifslab` kernel, with and without your patch:

| Result | Unpatched | Patched |
| --- | --- | --- |
| Data written | 4.28 GiB | 4.30 GiB |
| `EFAULT` | Yes | **No** |
| Retry branch triggered | N/A | **36 times** |
| OOM killed | No | Yes |
| Full 10 GiB copy | Failed | Incomplete |

Will try to get more details, but Codex is refusing to do anything,
considers it cyberthreat

On Fri, 18 Dec 2026 at 21:31, Nikolai Dokutovich <ndokutovich@gmail.com> wrote:
>
> netfs_perform_write() faults in the source iov before grabbing the
> destination folio, then copies with copy_folio_from_iter_atomic().  The
> faulted-in pages are not pinned and can be reclaimed again between the
> fault-in and the atomic copy, for example while waiting for the folio or
> under memory pressure.  If that happens, the atomic copy can return zero
> and netfs_perform_write() returns -EFAULT when no bytes were written in
> the syscall, even though the source buffer is valid; retrying the write
> with the same buffer succeeds.
>
> This was reported for CIFS buffered writes under memory-cgroup pressure,
> where the write fails with -EFAULT after several GiB while the mapped
> source buffer remains readable afterwards.  The bug was introduced when
> netfs_perform_write() was added in v6.8 (c38f4e96e605); 9p has used this
> path since then, while CIFS only began routing buffered writes through it
> in v6.10 (3ee1a1fc3981, "cifs: Cut over to using netfslib"), which is when
> the regression appeared.  On the unpatched kernel the same race can also
> end the syscall as a short write.  The failure is reproducible on 9p with
> concurrent reclaim of the source pages: write() returns -EFAULT and a
> retry of the same buffer succeeds, so the same mechanism can explain the
> reported CIFS regression.
>
> Mirror generic_perform_write(): on a zero-byte atomic copy, unlock and
> drop the folio, reduce the chunk size if allowed, fault the source pages
> back in on the next iteration and retry the loop.  Only return -EFAULT
> if the source pages cannot be faulted in.
>
> At the minimum chunk size, retries continue until the source pages stay
> resident or the task is interrupted.  Each retry passes through
> balance_dirty_pages_ratelimited_flags(); when that does not return an
> error, cond_resched() allows the task to reschedule.  Signals are checked
> after acquiring the folio.  A genuinely unreadable source still returns
> -EFAULT at the loop-top prefault when no bytes were written, and partial
> progress is returned as a short write.  On the same base kernel with this
> patch applied, the 9p reproducer completes 2048 MiB without -EFAULT, with
> the invalid-buffer, resident-buffer, fsync and readback controls passing.
>
> Reported-by: Roman Rus <rus.roman@gmail.com>
> Closes: https://lore.kernel.org/regressions/CABJonzZYerAPD02qvdDUh+RJBYeL7ps9M6p+cBRcC_F671auYw@mail.gmail.com/
> Fixes: c38f4e96e605 ("netfs: Provide func to copy data to pagecache for buffered write")
> Cc: stable@vger.kernel.org
> Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
> ---
>
> Roman, could you please test this patch against your original CIFS
> reproducer? I reproduced the same failure mode on 9p, but have not yet
> confirmed the fix with your CIFS workload.
>
>  fs/netfs/buffered_write.c | 16 ++++++++++++++--
>  1 file changed, 14 insertions(+), 2 deletions(-)
>
> diff --git a/fs/netfs/buffered_write.c b/fs/netfs/buffered_write.c
> index 42ca521fcad3..cab03444b9d5 100644
> --- a/fs/netfs/buffered_write.c
> +++ b/fs/netfs/buffered_write.c
> @@ -368,6 +368,20 @@ ssize_t netfs_perform_write(struct kiocb *iocb, struct iov_iter *iter,
>                         break;
>
>                 cond_resched();
> +               continue;
> +
> +copy_failed:
> +               /*
> +                * The source pages can be reclaimed after the fault-in above,
> +                * e.g. under memory pressure, in which case the atomic copy
> +                * above can return zero.  Drop the folio, fault the source back
> +                * in on the next iteration and retry instead of returning
> +                * -EFAULT.
> +                */
> +               folio_unlock(folio);
> +               if (max_chunk > PAGE_SIZE)
> +                       max_chunk /= 2;
> +               goto retry;
>         } while (iov_iter_count(iter));
>
>  out:
> @@ -384,8 +398,6 @@ ssize_t netfs_perform_write(struct kiocb *iocb, struct iov_iter *iter,
>         _leave(" = %zd [%zd]", written, ret);
>         return written ? written : ret;
>
> -copy_failed:
> -       ret = -EFAULT;
>  error_folio_unlock:
>         folio_unlock(folio);
>         folio_put(folio);
> --
> 2.43.0
>
