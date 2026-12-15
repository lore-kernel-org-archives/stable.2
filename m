Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797296390;
	b=UZl6hc8p1j390Z6QfjVAUFTCQ/21YnBEF4IL9XVN0Uq6+82cJe5Rs5NHXM5yt3Bz3hAh
	 26ygbqaNzUEADZ52Um88eRJ9ea37ueWDjPLO+DlZgp/7o29teTQkVoPEqOTMagcXmjOoe
	 /agyn/p2CC5kwRt3bPlSANVuLQC8SRSHQQysDxKgH2meblyeqmgKo74fPzE62tDuM4L9I
	 pdf43dqhQyTWMK0BOAWJSBHIgJ80CEcvYIbORp9GPmqezTQpiYD5g6mYClwVodqxyZDtH
	 FmsZrchkIok6snWd3EOE/97lw2t1w+8xHXkb/PdptMmE786MZUDydGXg1DqA18JXWWA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797296390;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=EGxAAH7vQgoHxqr6dak8fGtGCVoA+7w5M/y4ODT4pvs=;
	b=UPpJRpmx+/RwijknyKxvzdRu+ZzO4sRaEv8eHRHsvwppYZsnR6ZP3GOD0yl8Tud8eIH/
	 UhY7LxWDFQJ9yfmi5uaI915tinpHcNH/soC0jLgY05tD2bWjGKIGKBC+iuuUvhjk3j7Sv
	 kkH142jmW0y65RfUKx8ZgBfFg3eYMLYGErKM4MjArN7c/xR7Abds4FIxd7TUZYH1TnkYb
	 2M/8Zm7f/fjqLTEtAxcMfFt0qdpzeujYEiGUj1kiXXpuUVv9946vKPZPtqI8xITS6LVK6
	 uOvur8lRg33t1mp+1YuHnA5ZlKtPqrDmo+4fiw0xaRLtyqa5E+JFFEAbdyDX7eTV1jQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="l/GSl6nV";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13545606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 00:59:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13545606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l/GSl6nV
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bc1c346855so2103135e9.1
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 16:59:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797296388; cv=none;
        d=google.com; s=arc-20260327;
        b=gUBPJEy1d4MpmgfqJHQn2xCXcAz8FoXkqRi5S+G/tgGoK20mfwcgwK9UqIaOw97BrF
         ZdPUWBb6yGWOubB4LwFRB7N5OHwwGs9KQEmPDkqGcOVuuQVoWD8QqNH5VqykJ4DIN+oX
         qHLp4VsKePfExZhGY6B6jqWdg065yIdi4Hlpqk7c48lS52aEqLqkzwwSyPh/d9kKVCOp
         PIJ4iZ/7DK+mMLDVxq7W3bTREwNATWlQkC3FxuPEPgYX6+W63fR2QBcp1np5U9stlsaU
         DqbVOONnp/aW0JGoCE8Xuvck0y6/a4vQ0AA82E8IOsmOq4WzFmeP28/dX8U4CprAagei
         iIUQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=EGxAAH7vQgoHxqr6dak8fGtGCVoA+7w5M/y4ODT4pvs=;
        fh=PoWhJ6KTIcpJMqVBtZtADGO3bl33je4ycAff25UouKE=;
        b=q2qMpeDSI+rrLJD4nza+vq4quVsJ3j1u0f3azocT34Ikl6kWoklTHsptiB27WtUiQq
         r1s819eqqtmF0tNPL+FaRDAroe4S2144mng6bhVbna0/D43jSNFhNQJfUE7UL0Dakv24
         vgO8jiHn/yI+y2RJTSqspmoP9Yx+sNCe4MZoYMu+nRK6cB6HizgfUBtzwmfGfUS45Uwg
         XZ713uVA4Ax9qlKhGR07H/HRTbnm1Cpr0oAez9AytQFenUbawt+DLEfl4FsbizIOo4PZ
         A1W+4FHekyLzq3mkTTY6aOot4Z/yRMVBtd8N9J5b5Sv3wp/k77rxtIpXZ+Q0qRatsVSf
         ishQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797296388; x=1797901188; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EGxAAH7vQgoHxqr6dak8fGtGCVoA+7w5M/y4ODT4pvs=;
        b=l/GSl6nVcfNqCK1lo0DNvAU43sas6hZbXbyCxwjFLeRPI4PHoiOJ3jMpSqBt54y9fW
         lXlvE4hM1chA01dqRhGwjCRls2TIOUwZ1YeNEDcyA3Zas8jdudy4VzZusdGmGrmmP0Zl
         8pPgJJuK0aLAfN0Y+qvGLBnSmyGckFY8Ltsom7QpwsxxPCtZsy8rUMi2GpD/A89zx0gT
         h7R1MrZXgLJbTG96HqVLU87l3w+Lp0NuLIVj0sMGKaWzNUL3NykLzKhMgGYwGbeLrk5I
         9G0IymRI5k9bdzZ8VmfBJ7pOYy4s8Lw8dKvveKH7qRt6cieL1+lQ7+OBTftfhVgWSCr8
         u3/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797296388; x=1797901188;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EGxAAH7vQgoHxqr6dak8fGtGCVoA+7w5M/y4ODT4pvs=;
        b=c+DJWI2wGQ37gz6Ot1TpSARrYs7Xoc9L07CXcM67AXZCIroEHem2hlwB3t43poTPrt
         y0dW3uc2R0we0RL7bur+afDCc7108lmV99AOQ+LNxCFijlW764uYArxCZGFVSsPuQovU
         Vdj1wUyYC0A2ue49ah0X3IubNDcOZ+jDYcOJivYlMK74nDcN1jT5Rl6Jy+IVtlCO0FJg
         Tmhucrm7GaMWu9myXB6TYI6IFwBcQp6PP2KFSseKpVRl9X7KpjoVrkt+OyCsWA1eJ7m6
         4oabJeqtRH3zLkKXVSsaqVIWz0G69QX2rP6M+7pg2fCBI2+/wrMS3OtfA9UWbYUpymQv
         AR1Q==
X-Forwarded-Encrypted: i=1; AL+hErEh9sA5teiiFbl2O94LpH8q81e1eAgrMxhZxvq10PtfwwjY3GMsNitxA6iZ8eMSF8ofKI9Ulis=@vger.kernel.org
X-Gm-Message-State: APuU4Z8OcGs6hVSqO5MrCoViIKPNkA0YMyxJer6nlSoLhr/k3F9LAOqg
	gVWLPB5QZR6ZQWtAEh3GytBmzz/9I5gjwrA9raa+2joKRlzG1imps52Sn3cmWARa2elwAfQdtW4
	OeZcE5lvvLNLQcV4q8grq/O7rlChFg2s=
X-Gm-Gg: AZFdTZdiJObH+Qe5g+w+qJ9h/nIlhWti8x4LzFfMKsKuHhCGQv27x/7q7Ez0GDisRed
	yCz9gsg75h+z/MNEK0braMp8BO02/RKqllsJWfp3n5ykl+bk3gO8YW8jLBCyDNNuasatKmD21hb
	13OpE+Ei9f9yBINW30iEGqHbwIUAY9H8nGw6Ub+fk/ISJmzPOLnbjlU0dmG13d/2S9sn79cupqH
	Cbw61JzN29RKXZXtzSF6C0e+caZqVZI2MvvhglPQT9VwjOXH9yPRsiwuMGNgkMgfUhbHtKrpspU
	nDkox7LkATQzG0M12Gtmta4qd7jfIMMDNRBHIBjbIRQBpw08XIyM1z7STxsNd6qnknzIhqVLFry
	jDBGPXZxBP+uxA6N0VoiY5bnSpz58A+wfx152HsA7M5NfzCKM6bVi4J+UYCfII3V+EKvDqe6NJI
	ggw9aDVuPG0e5Z41P630U=
X-Received: by 2002:a05:600c:19c9:b0:4bb:e402:33ae with SMTP id
 5b1f17b1804b1-4bc368965fdmr151570505e9.16.1797296388322; Mon, 14 Dec 2026
 16:59:48 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208-fuse-fixes-for-7-5-v1-0-eb4f38af7c76@bsbernd.com> <20261208-fuse-fixes-for-7-5-v1-4-eb4f38af7c76@bsbernd.com>
In-Reply-To: <20261208-fuse-fixes-for-7-5-v1-4-eb4f38af7c76@bsbernd.com>
From: Joanne Koong <joannelkoong@gmail.com>
Date: Mon, 14 Dec 2026 16:59:36 -0800
X-Gm-Features: Aa3M54oV1nma8eoiOxk7oWRFOJRvAmFc3IBoSuj6bF0y7XWZ2_o_puOu8Pzeswc
Message-ID: <CAJnrk1YiZLuofnD9Q_iRbir=Q-f3rajiV6Z52GdNNbGN2Kx7BQ@mail.gmail.com>
Subject: Re: [PATCH 4/9] fuse: io-uring: end the request of a pending send on abort
To: bernd@bsbernd.com
Cc: fuse-devel@lists.linux.dev, Miklos Szeredi <miklos@szeredi.hu>, 
	Bernd Schubert <bschubert@ddn.com>, Luis Henriques <luis@igalia.com>, Shuah Khan <shuah@kernel.org>, 
	Christian Brauner <brauner@kernel.org>, Miklos Szeredi <mszeredi@redhat.com>, 
	Pavel Begunkov <asml.silence@gmail.com>, linux-kselftest@vger.kernel.org, 
	Justin Oberdorf <joberdorf@ddn.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 4:26=E2=80=AFPM Bernd Schubert via B4 Relay
<devnull+bernd.bsbernd.com@kernel.org> wrote:
>
> From: Justin Oberdorf <joberdorf@ddn.com>
>
> fuse_uring_queue_fuse_req() and fuse_uring_queue_bq_req() assigned a
> request to a ring entry and dispatched the send as task work in the
> server's task. Until that task work ran, the request was on no list.
>
> A stopped server (SIGSTOP, a frozen cgroup) never ran that task work.
> The request timeout aborted the connection, but the abort did not end
> the request. The caller stayed in request_wait_answer() until the
> server was continued or killed. With FUSE_HAS_SYNCFS the caller is
> sync(2), so one stopped server blocked every sync on the host.
>
> Reproducer, with libfuse 3.18's example/passthrough_ll:
>
>   echo 10 > /proc/sys/fs/fuse/default_request_timeout
>   passthrough_ll -f -o io_uring -o source=3D/some/dir /mnt/x &
>   cat /mnt/x/file          # the ring serves
>   kill -STOP $!
>   stat /mnt/x/file         # from another shell
>
> With this patch the stat returns ECONNABORTED after the timeout, while
> the server is still stopped.
>
> Entries whose send waits in task work get the state
> FRRS_FUSE_REQ_PENDING_SEND. The abort ends their requests and marks
> the entries FRRS_TEARDOWN. fuse_uring_send_in_task() then releases
> the entry without ending the request a second time.
>
> [Bernd:
>  - put FRRS_FUSE_REQ_PENDING_SEND entries on their own list,
>    ent_pending_send, instead of ent_w_req_queue
>  - end their requests in fuse_uring_abort_end_queue_requests() and
>    mark the entries FRRS_TEARDOWN, instead of a separate function
>    that only cleared the request of the entry
>  - fuse_uring_send_in_task() keeps its if/else and decides from the
>    entry state, not from the stopped queue; the cmd of an aborted
>    entry completes with -ECANCELED
> ]
>
> Fixes: c2c9af9a0b13 ("fuse: Allow to queue fg requests through io-uring")
> Cc: stable@vger.kernel.org
> Signed-off-by: Justin Oberdorf <joberdorf@ddn.com>
> ---
>  fs/fuse/dev_uring.c   | 50 +++++++++++++++++++++++++++++++++++++++++++++=
+++--
>  fs/fuse/dev_uring_i.h |  9 +++++++++
>  2 files changed, 57 insertions(+), 2 deletions(-)

As I understand it, the problem is this flow:
* the request gets assigned an entry at queueing time
(fuse_uring_queue_fuse_req() / fuse_uring_queue_bq_req())
* assigning the request takes it off fuse_req_queue and clears FR_PENDING
* if the server is stopped and its task work never runs, the request
is on no request list, so abort doesn't end it and a caller that gets
SIGKILL keeps waiting uninterruptibly

Would it be a simpler solution to assign the request to the entry when
the task work runs in the server's task instead? That would mirror how
/dev/fuse requests stay pending until the server reads them. A request
waiting on a stopped server would then just be an ordinary queued
request, which means the abort, timeout check, and
fuse_uring_remove_pending_req() can all handle it without changes and
we don't need the new list or the abort/task-work handoff. It also has
the added benefit of keeping the caller killable when no request
timeout is set.

WDYT?

Thanks,
Joanne
