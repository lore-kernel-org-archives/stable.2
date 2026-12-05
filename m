Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796476155;
	b=0FVHtfWDB4vuTYml4cgVmqYnC93m8kkkJXo9BRSJiMIxC8H+LHy7j2xHNOoQXuG8uyJl
	 uVKp2m3iwL1A6YoLZpj6RJuFnEy49Gs6M/XBwh7fdexP+ADwdMxB1Qgptq2CxEgl9SIb+
	 WOsltu1DsI3EzEDOd/VevAKuZSVe4ShhqK5a5eDCXIiC8mzcDqBQutWlmYcjhhyEcm2RN
	 HqCKEirXJ7j+ifOlatNRBwCb4ZNh+kER6HN8aqsl5iaywfHzTEIfd5K+KkWZtJ1rDe0Ra
	 2oWKEPVwyV8BdJ4e5XjMTl2A6fpYyZ7zDfRzO5kFU+eyKcSe3Qw9dtXMXzIkrq6mXVw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796476155;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=3h2cQJYYkiQ5SCYNV7UEyyRyMQelkod2N7jCBJ47Fio=;
	b=D6VUDwcfQ1EqChbEg+hqTY+jOw9d7DsdQX5OWf6wrFIXdaMtc9RtnRQii8lmptCDXMNI
	 IaLTBGPp5x0hSmUUakvWJ3gwsn4EB798kiSzSra0tQnvot9qKkITrwhUG6YyLq57BDvZA
	 JJHMrV9PlBJSQyLNo1V05+z4amDn+wgGSKkiFYgINjTT04cJf0346pqaSB1u0C8seoUMN
	 FcSQ7aloci9V1FI1483rWvYKMr3O95AnCQFdObHkI/qj4YkjCELbf+XLE/ZyCddBUC/AE
	 98+mOqeGTfENIilimwHwqbaZTaYp37dFwrXrwbS/7wOD/1f6c10m2OIP7fsBnPfNffQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=Ta2nassI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39DD6606A333
	for <stable@vger.kernel.org>; Sat,  5 Dec 2026 13:09:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39DD6606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=Ta2nassI
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6b8786bb305so2257361a12.0
        for <stable@vger.kernel.org>; Sat, 05 Dec 2026 05:09:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796476152; cv=none;
        d=google.com; s=arc-20260327;
        b=DyIwcklx2681jrCBiOYcPMUD0cHOkgwCpdzVBIWPdrBJzzl4XVtk0JqEIKmC/Ly/t4
         k36iPE2xPqzpZ4AxRt413yRW88UPI4pBF4VMg4/6PVfok1BScYWsJSVcYCpvxqzapCDA
         IRFheKTtPFRgARjz3vZR+kFj2R6hiCCQgLMg0I+SpV28nnufEDTgUrs6b5ZI8Mxt484o
         1h0QohqXsRSy7XcYH3msg5o88dOEAstCARtJyPl4lRp3XUrjAHWvIBLpyjCCJaKZL85P
         pC5OjnGKsGEJmxIaDlmzftwN+e3WNcH/czLTuLu+h6mwdIV+Ijm7eRK/MaNiVYGcoy20
         AjVA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=3h2cQJYYkiQ5SCYNV7UEyyRyMQelkod2N7jCBJ47Fio=;
        fh=ngEYz9IOE5HVQEPmBAsSyOnZTvVJJmhR7bKl1xUHKcI=;
        b=OT0bOyZr3C1ZIzc6+puucVUHrNoCG8SgO+nm97ejATgRrcSF96T47DdaP7drPX4m1b
         fh9TKS1Nq8KjdedYGNuBFd5s4LjrzY4zZqraS1HiWgclviwClkrtXX1Ut1AEvyrdx10z
         PR9vO1tTJFkkmEhuMAr8Uz6AEZzy0EoHVVI2uqwcuRIagzvoKnu9STLdqvTobvLEtg2D
         7hyEBaz+63vZUjk0jdsOmkwtKs52hK4afXjdqnLz0MczqFDASOQ+AWmXcIDNo67N0ZUy
         sPwhvJaMi/lNbYpjxtgRdWtO5E+D6H4JTXVD92E3beClHV+cXNtXzUQ9S0jtA0ceasBF
         k17w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1796476152; x=1797080952; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3h2cQJYYkiQ5SCYNV7UEyyRyMQelkod2N7jCBJ47Fio=;
        b=Ta2nassIEdi7HnTaSzJTFdkais7EhO3XHBoxdKUi4EbiXEsyIDTldB2XiQZFLExMaN
         TixOsv6WtjVJ4QqrlTk8Rz16Gj10NgKnvyuY5oITnJrSCloRm/7a1taTaSH/xhc4ESfE
         2vysi9JkN9BjdF/Y8ZwC7p8BCyGXa16Y4wdoUPlTORGhsmgRaDoc5jMT6qi7zKSIuYlJ
         SIu5MsnMz0pMz+xIprjziPmLsoOHDMYrro2xdCt1fODyH6xrer2+PITkpGcHL6Y15btU
         ZYQJ3Coce74w1roObR3nBLN5jxYmdPPhY5KLYiqOLGOjOAlZFLc0ybnZoBS8AH+QLtiQ
         vHEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796476152; x=1797080952;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=3h2cQJYYkiQ5SCYNV7UEyyRyMQelkod2N7jCBJ47Fio=;
        b=l1IGg/823z5sdCvOLDxhEoVWZo5Qebnl1oqbGzBtPG3uudFtVhnorvYVPwK6+vrwLJ
         Y09D1rTX8G1JYtC10RwS5dsvfQ51G+xQ/rl2W8yJABF+SRGwPJsohOhwRdW3Jqw6Rxbi
         R5p2a0Pq75KpzUUHZLn6tPQ4DcFfdcUjVuHmxGHZgK3wI0u1Y5aZpdW0sZBLKmvfVO3h
         l51LCNzlIIrS8fpQdkYKJF2kZ0Mrf5SC6YOxeBj9yzHoH49Wio3LfPis1zuEiLknnbc+
         a/bBPZoe1bWPu1B9asjDwM2OVC3k0k5Hd/Q2uOqSA5wi9ecrSM+q7EV9gaq1moFz+awk
         dNSQ==
X-Forwarded-Encrypted: i=1; AL+hErHuDhvu0II5HNxJ8yZpjPN+4oymfwpU5/pmpe5Gsx1B2frbFT7A5j/3uQLNVt4TTd/XNcZiKGE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHBT+WH2qF0YT50lsNOsy736Ej5ALm9uJX11bOc6DXImupPonXy
	1HNehQ24fJMDb+jIE8SkaesTfDVePJMQFJEl/BRCSo+pDzdiHq3+5YBjJCJkVuWH84f+k10VgEc
	s/I9UybXCPN4vREMwLeQ+ny0fose4jDUk9CQyc7IARQ==
X-Gm-Gg: AZFdTZdiDHDFj050HHdnYGdDd3hpqUIUNksIcSyjDbXQUNBvOTZXZmT++vOFxo4jwNQ
	a2g5mssh27quczTaBRW4O5RHBJ+HaklNiIibU8DVUi2fc9zQRD9txiBAW8nO1J2GZrlDnrrGPu5
	/Ul7OqkYO9BTisorcPESpNCOlf9kYJeCu9HxbXvBi9bZwpP5tTRiQetVtgRECuW9k7KH3BAO2hA
	V+aU0iDrHXmGKiBL1m1Yaa2cbKgiO4qhuB35FNls5exJHZt3aZr6ekSVhMOCSdkf6fKbMEi7Y3S
	5lBIRvMp4sQJteo+SUmRX2lRf0QhHuUYDDf9jmZbfNFSQnti7QSb5WjlGY33o6DzLkFAuHonbfr
	OJFi8kdTOgkEO1lnpTlAYFGkclQfpEWS/pQMYBiTKPmdjUxlrZVqRqliFS7zMhhEtoMKDxlt/rw
	JR+Se0JPL6ofJfE1KAagHV77H4v40=
X-Received: by 2002:a05:6402:5111:b0:6bc:4863:570f with SMTP id
 4fb4d7f45d1cf-6bcc1641c61mr3696996a12.11.1796476152513; Sat, 05 Dec 2026
 05:09:12 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204184500.1685696-1-praneethb2002@gmail.com>
In-Reply-To: <20261204184500.1685696-1-praneethb2002@gmail.com>
From: Xiubo Li <xiubo.li@clyso.com>
Date: Sat, 5 Dec 2026 14:09:00 +0100
X-Gm-Features: Aa3M54pql7fw_85xoE7PdzqwLyxtR5nmxcokJRgGAyfPFdFdbIErHWOA2LNOmlI
Message-ID: <CAOJNxR+e2NMFHTGL_WgHDqqQwddHai1=XkURtr0O5=Z0UdoSGw@mail.gmail.com>
Subject: Re: [PATCH] ceph: Hold s_mutex while waking up session caps in check_new_map()
To: Praneeth Balasubramanian <praneethb2002@gmail.com>
Cc: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
	Viacheslav Dubeyko <slava@dubeyko.com>, Max Kellermann <max.kellermann@ionos.com>, ceph-devel@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Praneeth,

Good catch.

The fix looks right, and I could reproduce the problem.  The changelog
could say how the race happens, though, since check_new_map() holds
mdsc->mutex across wake_up_session_caps() and handle_session() takes
mdsc->mutex before s_mutex.  The window is the unlock/relock above it:
a session message for the same MDS passes its mdsc->mutex section while
check_new_map() has dropped mdsc->mutex, waits for s_mutex, and gets it
when check_new_map() releases s_mutex right before the wakeup.  Only
ceph_trim_caps() (RECALL_STATE), RENEWCAPS/FORCE_RO wakeups and debugfs
can race this way; CLOSE, forced umount and send_mds_reconnect() take
mdsc->mutex again before iterating.

Tested on testing (3f90412e989c), KASAN + lockdep, vstart, with msleep()
injection to open the window:

- one active MDS, failover + "cache drop": base leaves s_cap_iterator
  NULL after the trim runs inside the wakeup; patched serializes them.
- two active ranks, a dir with caps from both: base hits
  "kernel BUG at mds_client.c:2011!" (BUG_ON(cap->session != session))
  in wake_up_session_caps() <- check_new_map(), after trim_caps_cb()
  removed the cap the wakeup was on; patched is clean.  A single MDS
  cannot crash this way: trim only removes a cap directly when another
  MDS also issued caps on the inode.
- patched, no injection: fsstress + 10 failovers with cache drops, no
  lockdep/KASAN/hung-task reports.

Nit: "ceph: hold s_mutex ..." (lowercase).

Reviewed-by: Xiubo Li <xiubo.li@clyso.com>
Tested-by: Xiubo Li <xiubo.li@clyso.com>

Thanks
Xiubo

On Fri, 4 Dec 2026 at 19:45, Praneeth Balasubramanian
<praneethb2002@gmail.com> wrote:
>
> ceph_iterate_session_caps() says that the caller must hold the session
> s_mutex. The iterator drops s_cap_lock around each callback and records
> the current cap in session->s_cap_iterator, a single slot.
> __ceph_remove_cap() leaves that cap on the list so that the iterator
> can finish removing it. This only works if one iteration runs at a
> time. Every other caller holds s_mutex: remove_session_caps(),
> ceph_trim_caps(), send_mds_reconnect(), handle_session() for
> RENEWCAPS and FORCE_RO, and the debugfs caps file.
>
> check_new_map() drops s_mutex right after ceph_kick_flushing_caps() and
> then calls wake_up_session_caps(s, RECONNECT). Session messages for the
> same MDS are handled on its connection under s_mutex and can run at the
> same time, for example CEPH_SESSION_RECALL_STATE, which trims caps with
> ceph_trim_caps(). The second iteration overwrites s_cap_iterator and
> clears it when it ends, so the cap that the first iteration is working
> on loses its protection. If that cap is removed and put in the meantime,
> the first iteration then follows the list pointers of a cap that was
> already put.
>
> Move the mutex_unlock() below wake_up_session_caps(). The session is
> locked before mdsc->mutex here, which is the usual order, and
> wake_up_session_cb() takes neither lock.
>
> The missing lock was found by a static check that turns the locking rule
> in a function's comment into a Clang context-analysis requirement on its
> callers.
>
> Fixes: 0dc2570fab22 ("ceph: reset requested max_size after mds reconnect")
> Cc: stable@vger.kernel.org
> Signed-off-by: Praneeth Balasubramanian <praneethb2002@gmail.com>
> ---
>
> Notes:
>     This was found by a compiler-based check, part of research at UCSB SecLab.
>     The locking rule stated in the kernel-doc comment of the called function
>     was turned into a Clang context-analysis requirement (__must_hold) on that
>     function, and Clang 23 with CONFIG_WARN_CONTEXT_ANALYSIS then checked every
>     caller. An LLM was used only to turn the comment into a machine-readable
>     rule; the report itself comes from the compiler. The patch and changelog
>     were drafted with Claude Opus 5.5. I reviewed the patch and take
>     responsibility for it.
>
>     Testing: builds without new warnings with W=1 (x86_64, clang 23,
>     allmodconfig). Not runtime-tested, and I have not observed the race
>     myself.
>
>  fs/ceph/mds_client.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
> index 3791fc627714..61fc8bb826df 100644
> --- a/fs/ceph/mds_client.c
> +++ b/fs/ceph/mds_client.c
> @@ -6005,8 +6005,8 @@ static void check_new_map(struct ceph_mds_client *mdsc,
>                         mutex_lock(&mdsc->mutex);
>                         ceph_put_mds_session(s);
>                         ceph_kick_flushing_caps(mdsc, s);
> -                       mutex_unlock(&s->s_mutex);
>                         wake_up_session_caps(s, RECONNECT);
> +                       mutex_unlock(&s->s_mutex);
>                 }
>         }
>
> --
> 2.25.1
>
