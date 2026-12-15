Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797297850;
	b=VB13QD798Ypc3BlvoyhtMyDjK78mXnnSemERERiCweduGg61MsXlB26/7H0jSGiAhvbg
	 K8sjG2sEKB1BFZpfITifPOXXR6VhEL7hEZJDkG4CYywmeLe8I6NHEAJYkCj890MXdk68I
	 P/33dOIPuylknHP1p1TeNCmkCQPpXZ3xM4jCPYCiS96LGNlGrpepsqZNDmAMhQHzHQvKx
	 EnsHkmkIYlKx8uMmCn3NAhdw8W9BXzsZNkRgCyJphaJxIdmczLvcJwiSOGiHQNn0dOtRL
	 uV4XIKIqV3yPYVdH0ok4e1sML6KHv7GoZuYJz26weZLELPP9RhOKcI4hfykThepqGVA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797297850;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=Aq678EfGLle3byVzYrOpwS/T6mSqCRO8Po5emQxOKks=;
	b=EbeHdpRdShR/bgQn0ySCdMYA33vkzDwgPjjXiELXygRvrMoWYnds/U3O5vOrP0mclNGT
	 tttPSN1AxIZxZcGFFNm3br7EqSrDIU70eYoN1BEMc0n2C7UkLXcMFiXq0ypVQKLUsNYQf
	 a1AN9owQsfwY6OO6ve8qfZOoMDzzwkwU/ArAv32+/2mQKvGFfBiIQ8wfSqhUJrlgzug22
	 r8IyArjEIhXnJnRZkhJmJkK+UJL8BSvBrUiEMpes2iYYOzrC67kA62BFVaaLtwHupQ0YU
	 33k4IPuJt11zYWPqtSq3bah1niT8WZzIMOX+k5hrU7f8IFbKCpGFAy4kEvU4Js2AKrw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=WsbgkkVv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1642F606A31F
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 01:24:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1642F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=WsbgkkVv
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c55435ba668so47329966b.0
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 17:24:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797297848; cv=none;
        d=google.com; s=arc-20260327;
        b=oqJu6bj76ReYzj/55LVdUwxItBLhSYXueqsUN6hHhhyc8Dp9fq6qJo4xKshnsYizlD
         ESWyPtce+Bdf/j/0kOaZ6B4lYZ/XRrAGfwL6vKIDvvDdQ9zPI6wxVAg5fzemAszLbQ26
         dkjIYH+pAUC8i+y0esH9xCckCqHI9++MUgzhU2uiwGrfRfJkJkRZSpAyVqB+dFufzdZH
         VRM45NWhsggxDnIyvRX/d7g1kksLt8qEeuuXzL1aEEp7pd604righQe/lEYAi6aM/fm7
         0Ly/XgJ8fkDBgf8bj3Ub+Cu6zRxSO7OLgwr4N/cOSWUfZmB3yoYjjVU8BhwY2UenHwp9
         0gcQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Aq678EfGLle3byVzYrOpwS/T6mSqCRO8Po5emQxOKks=;
        fh=bYhfC1IYJyfeBblGZZw8XB51B1bicYgQlVtVCI6pQgA=;
        b=m/2y15uTNUAOXVy7ooUTNl+qqu6ftiGpd+dFc/qSbmxJwRlCxPT3RlvlgTgmJcn/nw
         ULwxnJRLOHKvcrJgn74MhE81OakBCPCd63Y0r8yoF/kIn07Z/659VRsebgq7vOrXYxAo
         OxQN4PFiAJJF7o4q2b5dRRKLB8j/qM/fFnl+koieIXRQQqQc19nb+lrlC1rRIMt5a453
         FM2Sz5PLkuieAZyIXpTqE8mWjMir/dWU6K77p9A5U1ljPEPws9lu/L0Ay71Frs1TInew
         5MeZyx4x+CnMupdmKbKIAnBbWBxKfjLUxp/9xr7cd5s74JlQSvvb7QgYtPJGEFxnXq01
         bvaw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1797297848; x=1797902648; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Aq678EfGLle3byVzYrOpwS/T6mSqCRO8Po5emQxOKks=;
        b=WsbgkkVvUAZb68p96J08SM+5CqIHQbfBSGmdLDEXdi1q1bhjByW9OYPJGo6R2ZMR3O
         pUOQ5WydtjDrS62Bf2ODEX5Mobjy5vD/S0NhELqhUyN5W/LdzQI3kAvbHWgk9dbjtABE
         6sSuRF6/6AQrcYI9Ehr0vJf602srt2WOWeHfO7Njt5PAgXQIy4ioAzsVkBVfMrw3JwXZ
         yc/mzZJA3tv48+aeeIPUeaL2euAaFl+RLxtREjO7Yxn2HhcM6CaIQBYBa5d/C8eYGYRN
         SwH4jqWGS7z8SFLjg6VIJ4FXV0GptgT2UYv+BrIdPPy3U7F9ysCuheiZAuFjkBIMYdwo
         0xMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797297848; x=1797902648;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Aq678EfGLle3byVzYrOpwS/T6mSqCRO8Po5emQxOKks=;
        b=1kMHFrHRgFvdSXABJKD0op7RIZcQ+5Z/93yVTlmtjmNHqAbgJIv6Ba2IXmhfB1CpYe
         RaDixfYJblWOS9w47P9Ek7VpEVM040JamTh1rltNs9zI8KjvsmF0j/cxqACMyu2A2ZEk
         DQeke78q06MO/Y+rCVb15vs5o8huKAOPVIpv76/loFLHyIXYKAnYNhZIp8RKeqdGXcqG
         SYmGojPTJpYQ4kx+9Ksro5zRFr9Sp20g3qjpntrqdYw2TG7iOLHtT1zvhrRY/7gnB6Jp
         cygA5DMM0MNqXDgNKUegLA5JxrbKY0MbyxwSQGEwwZpaY2R0H9QbOSkOxVRY6+OIcBmJ
         +9OQ==
X-Forwarded-Encrypted: i=1; AL+hErFMAeD+76gDmRXB7HZI2kJ3XL85jNycvwequXjTLEhIMadaTmEoJ8aKM16U9setKZVAhC6w+dk=@vger.kernel.org
X-Gm-Message-State: AB4q+uELIiFX5cAODhlmyzT/tgFqB7xxBf8/ZfcTac+eacqu7dXlXjr8
	SqEV1wkVzbTSX/2YImNZ9/hiI6dxz0Q27mrCDYrXzzL6C5XB2vTXOeYHf5LITtyjtUsEhuzEbkU
	f/aKAllP4QIICvziN78ZfdEFNr8Uc8dXg+U9Z03qDfXecLZlvTgxaG7jqLGFT
X-Gm-Gg: AZFdTZefGgIX970U6ujh2j4huzqDbtKlFm3TBZ2qTEx6GkK4yd0xRZ6qBBRfDJLZqR0
	F/jnvrBe7EqUFlYvnifnz/gJJnbDF7Ccx2PdhBkNi3fAokKl3KvQJ9aJlW+xNRUoNiRk5mDwcBN
	X00NzEfqM2zLVgxJMLqZhH9HrfovN7uZjoWeHbRsY0Xl7QmmyqmTEoiXDrEJtVbeJxtSzex9arU
	Utby0CIg7/8WJAV7kwCKj3JGiJwTtt7LcElC1CrrueYcJ5lOImu4lGmVDgTYO5+VfqmtaM6afwl
	e8m9sa2Ko/EqUQmhgmkfc1O8Vg3AXxVWfxr6C9rwlUlWIUnGA192DTlpagjAFEzI/ns2AwNrZ2L
	Du3Vfqvbe/I3WYfsxumqURuU5HOPop83SQHypRbpvTyfe8qEFY2LmwcMCGWEbqAtkiLiyxP4qCG
	/zjNROD4CYJ6njAGsfJxi098l0M6Q=
X-Received: by 2002:a17:907:3da2:b0:c55:45b4:e7b4 with SMTP id
 a640c23a62f3a-c564b35bcacmr54198166b.48.1797297848538; Mon, 14 Dec 2026
 17:24:08 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210-b4-ceph-capfix-session-close-v1-1-d7b52853cf3e@clyso.com>
 <20261210192834.3124437-1-amarkuze@redhat.com>
In-Reply-To: <20261210192834.3124437-1-amarkuze@redhat.com>
From: Xiubo Li <xiubo.li@clyso.com>
Date: Tue, 15 Dec 2026 02:23:57 +0100
X-Gm-Features: Aa3M54phWEl-4Xmmeo1i0BeJUyZvc4YCCayn2SHx8dVUdLIQn4aWT08z8EjJPRY
Message-ID: <CAOJNxRJL3aqBRyjMcqQa=43=P2D5Fkn7RjhQ+sBX4pb=UHj7XQ@mail.gmail.com>
Subject: Re: [PATCH] ceph: remove a closed session's caps before unregistering it
To: Alex Markuze <amarkuze@redhat.com>
Cc: Ilya Dryomov <idryomov@gmail.com>, Viacheslav Dubeyko <slava@dubeyko.com>, ceph-devel@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Alex,

Thanks for the review.  All three points reproduced here (KASAN
kernel, two active MDSs, a delay injected into the handler); v2
fixes them.

> The new CLOSED fallback in handle_cap_export() drops the source cap as
> if the export had no peer. If that's the auth cap, the inode can
> still have dirty metadata but no cap to flush it. fsync() can then
> return success without flushing those changes. Please preserve dirty
> and flushing metadata across the handoff, or report a writeback error
> if any of it must be discarded.

Right: with a dirty chmod and the target session evicted, v1 lost the
chmod, fsync() returned 0 and the umount spun forever.  Retrying with
a new session doesn't work (the MDS-side cap went away with the old
session; fsync() hung), so v2 purges the cap like remove_session_caps()
does: the dirty state is dropped with a writeback error, fdatasync()
returns -EIO and cap flush waiters are woken.

fsync() still returned 0 there, because ceph_fsync() overwrites the
already consumed wb_err result with ceph_wait_on_async_create()'s.
That is an existing bug, independent of this series.

> Closing the connection doesn't drain an import already in progress.
> Please prevent it from attaching a cap after the final removal pass.

Right, an IMPORT or a LOOKUP reply waiting for s_mutex attached a cap
to the dead session in v1 (KASAN use-after-free).  v2 marks the
session CLOSED before the removal pass, and ceph_handle_caps(),
handle_reply(), handle_session() and handle_cap_export() check for it
once they hold s_mutex.  The same tests are clean now.

> The map handler also needs to hold its session reference through its
> last use and recheck that the session is still registered and not
> CLOSED before moving it to RESTARTING.

Right, a reset in that window got a closed, unregistered session moved
to RESTARTING.  Fixed in a separate patch, since the early put predates
the reset code.  I couldn't make the use-after-free itself show.

The original stress test (15 minutes of resets, failovers and fsstress)
is clean as well.

Thanks,
Xiubo
