Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798551014;
	b=AChBxDANwDqFqeW1hf3BPD6ONH/fCMP0vSUzlATLogj0i7IgfzcvzXtnICRhFFPnlHnC
	 rz+G3+jbOUFHTIurEx3DMdsaWLvbflfL2tAqV24EkXOvwYwFitBxbvZqMR3XY4RoQ2ynb
	 SZ3BhzYekBwj75ZlVG1zYTAyLAH3S1YriS83/Z4g0o3p3fLkTg40MK76PPjmX2fKCT5FD
	 aFRVOooFztLDJsL9SBYMyRJGTUEvfekr2/To3gM3S1OWQARpqHuStoV5tLIg4kfRoOrnh
	 M93UdLSysWeB5n2gvUI3lFhjpQtiq8dXPRk9SLSVdcVLjsbLvOrCAGEk6AV/IOovKHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798551014;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To;
	bh=XIeXzOUQj7Sde+iss2FZSWnJHPcbqgYL9up5XTOI8Vc=;
	b=DG4BhQHqg+oofxuZgtwbtpVxFXFknw1XNj+ytToP9sgnRkM8NFcd8febAxnqAduZh+8X
	 +dDcX1mlxKNP4VZwT72eASsF68pl9vgsuk/l4TRJc1EeuuBmAZv+2sq+E88/x5+SmCWzP
	 K2J1dEA4ZXB6xfHQMbtcSbslOaWnhwBHUlmer1tkWwG7Psaok2KJYy87Ww3/Iq0af8Jth
	 Xt/jAGYGkD+L5BDj6FNhCCdTRvOM+Vx0qvJhLG6PIZXOLwLE3fJCIIB/qW/yMrIHReYIt
	 ZLUVuZQvTLApmgdodBMULh9x+Ro4Y6yv7lOn52kR31VD55BJ++yUdvyhgpfdstBwzlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b="q98/ah7L";
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F5C5606A685
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 13:30:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F5C5606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=q98/ah7L
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38acbc73b74so6038633eec.0
        for <stable@vger.kernel.org>; Tue, 29 Dec 2026 05:30:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798551012; x=1799155812; darn=vger.kernel.org;
        h=in-reply-to:from:content-language:references:cc:to:subject
         :user-agent:mime-version:date:message-id:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=XIeXzOUQj7Sde+iss2FZSWnJHPcbqgYL9up5XTOI8Vc=;
        b=q98/ah7LK01I+lOosbzYU2Safk04WjnQ4mb4va5YYYQXy8QPqSWh+q5BCbiICcd6Hg
         K3C7SvVotn+bcEasspdcO54WBjqdYS0cIruq5lrWeZvtdGsz+9z9hrPZtupR0slPSELY
         21effjeZpJDY/m+U/aX2EvvJVs52Xd5+c0xMIukxFF5omPsbU4p8t6AZhOspe4SPR9fO
         USnJFT+vDyDZYi4uQdOZTx46hrOViv+olbpETysIS37CBQzSdYwM7zOm1EFelzyx/u6e
         wx/w3zQQlHUNgj1RFSL4tdvaVi06xPugeYLFF8htrH236YFr+zFUdtwbcpljkBFWl5bc
         56gA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798551012; x=1799155812;
        h=in-reply-to:from:content-language:references:cc:to:subject
         :user-agent:mime-version:date:message-id:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XIeXzOUQj7Sde+iss2FZSWnJHPcbqgYL9up5XTOI8Vc=;
        b=DoHolc95t/ynIpAvtBe/1FVbkSkrGXk+BPmqn3+Bm9Nrm7TIZmlo9blck7Ic3Tv321
         V7pOaD9JYgHH+DnXJAWCkj4JJ40WHqt4LI4pBDgUDyqVOzMxehh++rSVG8W9twFzKLKh
         oQOItamfJ7NA/utSoIN1Z3RQnc0p/jxdsy7rj5KgFIgwIdPL01SrRAMyFhysAI3e+Odv
         YsTFdGKggB2oFobLeA9ryt0bpxP1u/7u3b8JvrttO6NLMmyQldtObi3XQ8T0dtdnsMcn
         Mf7dUBZebSdlp51qX0e3HJhMjJyph3+OkY5+5kc3UbUZu6Gm9+bpAnBF1hWv8S2BTqlU
         88ZQ==
X-Forwarded-Encrypted: i=1; AL+hErHBA+VToZ3HmFsPw8Rj7bB34t9ydv6WOzw9GRQ/ceTDZg4mbAGKEVzGC34KEMZsrkWDchP4NLU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGRmruZL/dQrr3dT39Phoki+iXtykiCNLvex2f8IAlFS9rIP9k4
	T0rKBzC7UMuxetparKD3OEsKH0b7mIfAJtjZ+muZljV6RhKSlsofCVdhrXqMl6v18Xc=
X-Gm-Gg: AZFdTZd5burE4NXfbJtfgvfZ2Gbe7nAnGRCgSkIlsr9sQvi8oNBW3Aqt/hfsDs0/ara
	nqgrK9DH4kIsZ6ItbSircPfui/q6dg7nJSQWnnzJKrZ/4765Ft+GJEhzRtEIXT/H1KyyJKetzbK
	cnS+IleS4erpu1AEH+DTBXPFHYxYKaU0So7oc0w+WXyK+guLVQVOMRLgmxA+tkBY7NAHFoZl0Lf
	KYaDuPZIQYhXYKnlMAer/AsIHSju2cp4oFz+EmdoI+cBp4NSm1gBYzoRqZ6SEusDpOh0KI6Qs74
	D+95uwDvuQ6K0dElt4vgkS1Q8gf0F2dBgh8XBedlYTjGQmBg/ijjfkIZ1V6xdV9VDtSzBKpCiv+
	B7nccP/zMSeYwzJSeJJ2ChDjxPmx1JfBTh2ZIPJxTaAoJfUJnqk0d9aNG+9AfXiTXl8T4fcfxVZ
	PDu9AJ4lCM2Gq8fgOxgNUkH9+lO6mzAnsU9n88SKq+JYfyaCJQ9VTCUv3J8qgDCjeL+y3z5q2wM
	HldaFfl4mry9ufSGh3Xsi1PCHSaZ231N/FqKtdZ/VEYJ9rsNNbtQ05xuLKvZ4XOU30fYJUUF+d6
	P0JN5/LKyK6GTu59FAs3jyZOaT0ZBNOvRFI6ZxHPGupFSkHB6iUY3l+QTHjKSdv0LnWq7s/R2u5
	8zOCkvXYw+Y3C0hqblGNbMoR0h0HNlgz+Ha/a/n5/l6yGgd4+ofO0nOkClXZkqIlo59eU8FD9
X-Received: by 2002:a05:693c:8604:b0:38d:289d:b304 with SMTP id 5a478bee46e88-38d289dba0dmr18552497eec.1.1798551012356;
        Tue, 29 Dec 2026 05:30:12 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d243a58afsm53061971eec.27.2026.12.29.05.30.10
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 05:30:11 -0800 (PST)
Content-Type: multipart/mixed; boundary="------------9NBkBmJcnhVweGZZhWJWkfef"
Message-ID: <4b7a155b-99e4-453d-bea5-cb261cd54d33@kernel.dk>
Date: Tue, 29 Dec 2026 06:30:09 -0700
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] io_uring: start a linked timeout before a blocking io-wq
 attempt
To: dominik.a.frisch@icloud.com
Cc: io-uring@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
References: <20261227180629.76244-1-dominik.a.frisch@icloud.com>
Content-Language: en-US
From: Jens Axboe <axboe@kernel.dk>
In-Reply-To: <20261227180629.76244-1-dominik.a.frisch@icloud.com>

This is a multi-part message in MIME format.
--------------9NBkBmJcnhVweGZZhWJWkfef
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

What follows below is an LLM review of the patch.

Applied on axboe/for-next (571defaebb22); it also applies to
io_uring-7.5 as is. Build of io_uring/ and a full bzImage is clean, no
warnings. Verdict: has issues. The bug is real and the patch fixes what
it describes, but it misses one more io-wq first attempt broken by the
same commit, and a change in io_wq_submit_work() covers both.

[PATCH 1/1] io_uring: start a linked timeout before a blocking io-wq
attempt

Tested in vng with attach/ltimeout-iowq.c: an op plus a linked timeout
of 100 msec, and 3000 loops each with 1 nsec and 50 usec. All ops but
splice have IOSQE_ASYNC set. "hang" means no CQE within 2 seconds.
Full output is in attach/ltimeout-iowq-results.txt.

                    for-next   + patch   + alt
  splice            hang       ok        ok
  openat of a FIFO  hang       ok        ok
  multishot accept  hang       hang      ok
  accept            ok         ok        ok
  pipe read         ok         ok        ok
  poll add          ok         ok        ok
  timeout           ok         ok        ok
  futex wait        ok         ok        ok

"alt" is attach/arm-in-io_wq_submit_work.diff, see below. The liburing
suite gives the same 8 failures on all three kernels (cbpf_filter,
read-mshot-fuse, read-mshot, ringbuf-read, send-zerocopy, timestamp,
vec-regbuf, zcrx), no lockdep or other splats;
attach/liburing-suite-summary.txt.

> Queue the timeout before the call if the attempt comes from io-wq and may
> block. All other attempts keep the current order.

Confirmed for splice, and for an IOSQE_ASYNC open of a FIFO. The
Fixes: tag is right, b53e523261bf (v6.15-rc6) removed the
io_arm_ltimeout() call from io_wq_submit_work().

> +		if (link && (issue_flags & (IO_URING_F_IOWQ | IO_URING_F_NONBLOCK)) ==
> +		    IO_URING_F_IOWQ) {
> +			io_queue_linked_timeout(link);
> +			link = NULL;
> +		}

1) This doesn't cover a multishot request that starts in io-wq. Those
never get to __io_issue_sqe() from io_wq_submit_work():

	if (req->flags & multishot_flags) {
		...
		if (req->file->f_flags & O_NONBLOCK ||
		    req->file->f_mode & FMODE_NOWAIT) {
			err = -ECANCELED;
			if (io_arm_poll_handler(req, issue_flags) != IO_APOLL_OK)
				goto fail;
			return;
		}

Poll is armed with REQ_F_ARM_LTIMEOUT still set, and the timeout only
starts when poll triggers and the request is issued from task_work.
Reproduced: IOSQE_ASYNC multishot accept with a linked timeout hangs
on for-next and with the patch. That it worked before b53e523261bf is
from reading the old code (io_arm_ltimeout() sat ahead of that
branch), I didn't build a v6.14 kernel for it.

The simpler fix is to put the arming back into io_wq_submit_work(),
after the IO_WQ_WORK_CANCEL and io_assign_file() checks and before the
multishot branch. That is attach/arm-in-io_wq_submit_work.diff (12
lines, no sign-off, applies to for-next and io_uring-7.5). It leaves
__io_issue_sqe() alone, which then sees REQ_F_ARM_LTIMEOUT cleared.
It does mean the timer runs before the handler for every io-wq first
attempt, as it did before v6.15. A timeout that fires before the
request is parked isn't lost, since poll, futex, waitid and timeout
check IO_WQ_WORK_CANCEL when they park a request from io-wq; the 1
nsec loops above exercise that and pass.

The posted condition is fine for what it does: it is inside the
unlikely REQ_ISSUE_SLOW_FLAGS block, so no cost for requests without
a linked timeout or creds.

Do you want the io-wq arming back in io_wq_submit_work(), or should
all of it stay in __io_issue_sqe() with a separate fix for the
multishot leg?

> As before that commit, the timeout itself completes with -ENOENT.

Matches what I see (splice -EINTR, timeout -ENOENT). The posted test
program's header comment says it expects -ETIME for the timeout, a
small mismatch in the test only.

Placement: I'd keep it on io_uring-7.5. It's a regression since v6.15
where a linked timeout silently never fires, and the merge window is
the earliest point in the cycle.

-- 
Jens Axboe

--------------9NBkBmJcnhVweGZZhWJWkfef
Content-Type: text/x-patch; charset=UTF-8;
 name="arm-in-io_wq_submit_work.diff"
Content-Disposition: attachment; filename="arm-in-io_wq_submit_work.diff"
Content-Transfer-Encoding: base64

ZGlmZiAtLWdpdCBhL2lvX3VyaW5nL2lvX3VyaW5nLmMgYi9pb191cmluZy9pb191cmluZy5j
CmluZGV4IGQ3MTBjMjIzMmYyYy4uOTYzMDg5ZjFiNDk3IDEwMDY0NAotLS0gYS9pb191cmlu
Zy9pb191cmluZy5jCisrKyBiL2lvX3VyaW5nL2lvX3VyaW5nLmMKQEAgLTE2OTgsNiArMTY5
OCwxOCBAQCB2b2lkIGlvX3dxX3N1Ym1pdF93b3JrKHN0cnVjdCBpb193cV93b3JrICp3b3Jr
KQogCQlnb3RvIGZhaWw7CiAJfQogCisJLyoKKwkgKiBUaGUgZmlyc3QgaXNzdWUgYXR0ZW1w
dCBtYXkgYmxvY2ssIG9yIG1heSBvbmx5IGFybSBwb2xsIGZvciBhCisJICogbXVsdGlzaG90
IHJlcXVlc3QgYW5kIG5ldmVyIGdldCB0byBfX2lvX2lzc3VlX3NxZSgpLiBTdGFydCBhCisJ
ICogbGlua2VkIHRpbWVvdXQgYmVmb3JlIGVpdGhlci4KKwkgKi8KKwlpZiAocmVxLT5mbGFn
cyAmIFJFUV9GX0FSTV9MVElNRU9VVCkgeworCQlzdHJ1Y3QgaW9fa2lvY2IgKmxpbmsgPSBf
X2lvX3ByZXBfbGlua2VkX3RpbWVvdXQocmVxKTsKKworCQlpZiAobGluaykKKwkJCWlvX3F1
ZXVlX2xpbmtlZF90aW1lb3V0KGxpbmspOworCX0KKwogCS8qCiAJICogSWYgREVGRVJfVEFT
S1JVTiBpcyBzZXQsIGl0J3Mgb25seSBhbGxvd2VkIHRvIHBvc3QgQ1FFcyBmcm9tIHRoZQog
CSAqIHN1Ym1pdHRlciB0YXNrIGNvbnRleHQuIEZpbmFsIHJlcXVlc3QgY29tcGxldGlvbnMg
YXJlIGhhbmRlZCB0byB0aGUKCg==
--------------9NBkBmJcnhVweGZZhWJWkfef
Content-Type: text/x-csrc; charset=UTF-8; name="ltimeout-iowq.c"
Content-Disposition: attachment; filename="ltimeout-iowq.c"
Content-Transfer-Encoding: base64

Ly8gTGlua2VkIHRpbWVvdXRzIG9uIHJlcXVlc3RzIHdob3NlIGZpcnN0IGlzc3VlIGF0dGVt
cHQgaXMgaW4gaW8td3EuCi8vIEJ1aWxkOiBnY2MgLU8yIC1XYWxsIGx0aW1lb3V0LWlvd3Eu
YyAtbyBsdGltZW91dC1pb3dxIC1sdXJpbmcKLy8gVXNhZ2U6IGx0aW1lb3V0LWlvd3EgPG1v
ZGU+IFt0aW1lb3V0X25zXSBbbG9vcHNdCi8vICAgbW9kZXM6IHNwbGljZSBmaWZvIGFjY2Vw
dCBtc2FjY2VwdCByZWFkIHBvbGwgdGltZW91dCBmdXRleAovLyBFYWNoIGxvb3Agc3VibWl0
cyA8b3A+ICsgSU9SSU5HX09QX0xJTktfVElNRU9VVCBhbmQgd2FpdHMgdXAgdG8gMnMgZm9y
Ci8vIGJvdGggQ1FFcy4gQWxsIG9wcyBidXQgc3BsaWNlIGNhcnJ5IElPU1FFX0FTWU5DIChz
cGxpY2UgaXMgYWx3YXlzCi8vIHB1bnRlZCkuIEV4aXQgMSBpZiBhIGxvb3AgZGlkbid0IGdl
dCBib3RoIENRRXMuCiNkZWZpbmUgX0dOVV9TT1VSQ0UKI2luY2x1ZGUgPGVycm5vLmg+CiNp
bmNsdWRlIDxmY250bC5oPgojaW5jbHVkZSA8bGlidXJpbmcuaD4KI2luY2x1ZGUgPGxpbnV4
L2Z1dGV4Lmg+CiNpbmNsdWRlIDxuZXRpbmV0L2luLmg+CiNpbmNsdWRlIDxwb2xsLmg+CiNp
bmNsdWRlIDxzdGRpby5oPgojaW5jbHVkZSA8c3RkbGliLmg+CiNpbmNsdWRlIDxzdHJpbmcu
aD4KI2luY2x1ZGUgPHN5cy9zb2NrZXQuaD4KI2luY2x1ZGUgPHN5cy9zdGF0Lmg+CiNpbmNs
dWRlIDx0aW1lLmg+CiNpbmNsdWRlIDx1bmlzdGQuaD4KCnN0YXRpYyBsb25nIG5vd19tcyh2
b2lkKQp7CglzdHJ1Y3QgdGltZXNwZWMgdDsKCgljbG9ja19nZXR0aW1lKENMT0NLX01PTk9U
T05JQywgJnQpOwoJcmV0dXJuIHQudHZfc2VjICogMTAwMCArIHQudHZfbnNlYyAvIDEwMDAw
MDA7Cn0KCmludCBtYWluKGludCBhcmdjLCBjaGFyICoqYXJndikKewoJY29uc3QgY2hhciAq
bW9kZSA9IGFyZ2MgPiAxID8gYXJndlsxXSA6ICJzcGxpY2UiOwoJbG9uZyBucyA9IGFyZ2Mg
PiAyID8gYXRvbChhcmd2WzJdKSA6IDEwMCAqIDEwMDAgKiAxMDAwOwoJaW50IGxvb3BzID0g
YXJnYyA+IDMgPyBhdG9pKGFyZ3ZbM10pIDogMTsKCXN0cnVjdCBfX2tlcm5lbF90aW1lc3Bl
YyB0cyA9IHsgLnR2X3NlYyA9IG5zIC8gMTAwMDAwMDAwMCwgLnR2X25zZWMgPSBucyAlIDEw
MDAwMDAwMDAgfTsKCXN0cnVjdCBfX2tlcm5lbF90aW1lc3BlYyB0c19sb25nID0geyAudHZf
c2VjID0gMzYwMCB9OwoJc3RydWN0IGlvX3VyaW5nIHJpbmc7CglpbnQgYVsyXSwgYlsyXSwg
bGZkLCBpLCBiYWQgPSAwOwoJdWludDMyX3QgZnV0ZXggPSAwOwoJY2hhciBidWZbOF0sIGZp
Zm9bNjRdOwoJbG9uZyBtYXhtcyA9IDA7CgoJc2V0dmJ1ZihzdGRvdXQsIE5VTEwsIF9JT05C
RiwgMCk7CglpZiAoaW9fdXJpbmdfcXVldWVfaW5pdCg4LCAmcmluZywgMCkgfHwgcGlwZShh
KSB8fCBwaXBlKGIpKQoJCXJldHVybiAyOwoJbGZkID0gc29ja2V0KEFGX0lORVQsIFNPQ0tf
U1RSRUFNLCAwKTsKCXN0cnVjdCBzb2NrYWRkcl9pbiBzaW4gPSB7IC5zaW5fZmFtaWx5ID0g
QUZfSU5FVCB9OwoJaWYgKGJpbmQobGZkLCAodm9pZCAqKSZzaW4sIHNpemVvZihzaW4pKSB8
fCBsaXN0ZW4obGZkLCA0KSkKCQlyZXR1cm4gMjsKCXNucHJpbnRmKGZpZm8sIHNpemVvZihm
aWZvKSwgIi90bXAvbHQtZmlmby0lZCIsIGdldHBpZCgpKTsKCW1rZmlmbyhmaWZvLCAwNjAw
KTsKCglmb3IgKGkgPSAwOyBpIDwgbG9vcHM7IGkrKykgewoJCXN0cnVjdCBpb191cmluZ19z
cWUgKnNxZSA9IGlvX3VyaW5nX2dldF9zcWUoJnJpbmcpOwoJCXN0cnVjdCBpb191cmluZ19j
cWUgKmNxZTsKCQlpbnQgc2VlbiA9IDAsIHJlc1syXSA9IHsgMSwgMSB9OwoJCWxvbmcgc3Rh
cnQsIHRvb2sgPSAwOwoKCQlpZiAoIXN0cmNtcChtb2RlLCAic3BsaWNlIikpIHsKCQkJaW9f
dXJpbmdfcHJlcF9zcGxpY2Uoc3FlLCBhWzBdLCAtMSwgYlsxXSwgLTEsIDEsIDApOwoJCX0g
ZWxzZSBpZiAoIXN0cmNtcChtb2RlLCAiZmlmbyIpKSB7CgkJCWlvX3VyaW5nX3ByZXBfb3Bl
bmF0KHNxZSwgQVRfRkRDV0QsIGZpZm8sIE9fUkRPTkxZLCAwKTsKCQkJc3FlLT5mbGFncyB8
PSBJT1NRRV9BU1lOQzsKCQl9IGVsc2UgaWYgKCFzdHJjbXAobW9kZSwgImFjY2VwdCIpKSB7
CgkJCWlvX3VyaW5nX3ByZXBfYWNjZXB0KHNxZSwgbGZkLCBOVUxMLCBOVUxMLCAwKTsKCQkJ
c3FlLT5mbGFncyB8PSBJT1NRRV9BU1lOQzsKCQl9IGVsc2UgaWYgKCFzdHJjbXAobW9kZSwg
Im1zYWNjZXB0IikpIHsKCQkJaW9fdXJpbmdfcHJlcF9tdWx0aXNob3RfYWNjZXB0KHNxZSwg
bGZkLCBOVUxMLCBOVUxMLCAwKTsKCQkJc3FlLT5mbGFncyB8PSBJT1NRRV9BU1lOQzsKCQl9
IGVsc2UgaWYgKCFzdHJjbXAobW9kZSwgInJlYWQiKSkgewoJCQlpb191cmluZ19wcmVwX3Jl
YWQoc3FlLCBhWzBdLCBidWYsIHNpemVvZihidWYpLCAwKTsKCQkJc3FlLT5mbGFncyB8PSBJ
T1NRRV9BU1lOQzsKCQl9IGVsc2UgaWYgKCFzdHJjbXAobW9kZSwgInBvbGwiKSkgewoJCQlp
b191cmluZ19wcmVwX3BvbGxfYWRkKHNxZSwgYVswXSwgUE9MTElOKTsKCQkJc3FlLT5mbGFn
cyB8PSBJT1NRRV9BU1lOQzsKCQl9IGVsc2UgaWYgKCFzdHJjbXAobW9kZSwgInRpbWVvdXQi
KSkgewoJCQlpb191cmluZ19wcmVwX3RpbWVvdXQoc3FlLCAmdHNfbG9uZywgMCwgMCk7CgkJ
CXNxZS0+ZmxhZ3MgfD0gSU9TUUVfQVNZTkM7CgkJfSBlbHNlIGlmICghc3RyY21wKG1vZGUs
ICJmdXRleCIpKSB7CgkJCWlvX3VyaW5nX3ByZXBfZnV0ZXhfd2FpdChzcWUsICZmdXRleCwg
MCwgRlVURVhfQklUU0VUX01BVENIX0FOWSwKCQkJCQkJIEZVVEVYMl9TSVpFX1UzMiwgMCk7
CgkJCXNxZS0+ZmxhZ3MgfD0gSU9TUUVfQVNZTkM7CgkJfSBlbHNlIHsKCQkJcmV0dXJuIDI7
CgkJfQoJCXNxZS0+ZmxhZ3MgfD0gSU9TUUVfSU9fTElOSzsKCQlzcWUtPnVzZXJfZGF0YSA9
IDE7CgkJc3FlID0gaW9fdXJpbmdfZ2V0X3NxZSgmcmluZyk7CgkJaW9fdXJpbmdfcHJlcF9s
aW5rX3RpbWVvdXQoc3FlLCAmdHMsIDApOwoJCXNxZS0+dXNlcl9kYXRhID0gMjsKCgkJc3Rh
cnQgPSBub3dfbXMoKTsKCQlpZiAoaW9fdXJpbmdfc3VibWl0KCZyaW5nKSAhPSAyKQoJCQly
ZXR1cm4gMjsKCQl3aGlsZSAoc2VlbiA8IDIpIHsKCQkJc3RydWN0IF9fa2VybmVsX3RpbWVz
cGVjIHcgPSB7IC50dl9uc2VjID0gNTAgKiAxMDAwICogMTAwMCB9OwoKCQkJdG9vayA9IG5v
d19tcygpIC0gc3RhcnQ7CgkJCWlmICh0b29rID49IDIwMDApCgkJCQlicmVhazsKCQkJaWYg
KGlvX3VyaW5nX3dhaXRfY3FlX3RpbWVvdXQoJnJpbmcsICZjcWUsICZ3KSkKCQkJCWNvbnRp
bnVlOwoJCQlyZXNbY3FlLT51c2VyX2RhdGEgLSAxXSA9IGNxZS0+cmVzOwoJCQlpZiAoY3Fl
LT51c2VyX2RhdGEgPT0gMSAmJiBjcWUtPnJlcyA+PSAwICYmICFzdHJjbXAobW9kZSwgImZp
Zm8iKSkKCQkJCWNsb3NlKGNxZS0+cmVzKTsKCQkJaW9fdXJpbmdfY3FlX3NlZW4oJnJpbmcs
IGNxZSk7CgkJCXNlZW4rKzsKCQkJdG9vayA9IG5vd19tcygpIC0gc3RhcnQ7CgkJfQoJCWlm
ICh0b29rID4gbWF4bXMpCgkJCW1heG1zID0gdG9vazsKCQlpZiAoc2VlbiAhPSAyIHx8IGxv
b3BzID09IDEpCgkJCXByaW50ZigiJXM6IGxvb3AgJWQ6ICVkIENRRXMgYWZ0ZXIgJWxkIG1z
LCBvcCByZXMgJWQsIHRpbWVvdXQgcmVzICVkXG4iLAoJCQkgICAgICAgbW9kZSwgaSwgc2Vl
biwgdG9vaywgcmVzWzBdLCByZXNbMV0pOwoJCWlmIChzZWVuICE9IDIpIHsKCQkJYmFkID0g
MTsKCQkJYnJlYWs7CgkJfQoJfQoJdW5saW5rKGZpZm8pOwoJcHJpbnRmKCIlcyB0bW89JWxk
bnM6ICVzICglZCBsb29wcywgc2xvd2VzdCAlbGQgbXMpXG4iLCBtb2RlLCBucywKCSAgICAg
ICBiYWQgPyAiRkFJTCwgbm8gY29tcGxldGlvbiIgOiAib2siLCBpLCBtYXhtcyk7CglfZXhp
dChiYWQpOwp9Cgo=
--------------9NBkBmJcnhVweGZZhWJWkfef
Content-Type: text/plain; charset=UTF-8; name="ltimeout-iowq-results.txt"
Content-Disposition: attachment; filename="ltimeout-iowq-results.txt"
Content-Transfer-Encoding: base64

TGlua2VkIHRpbWVvdXQgdGVzdHMsIGF0dGFjaC9sdGltZW91dC1pb3dxLmMsIHZuZyBndWVz
dCwgOCB2Q1BVcy4KS2VybmVsczogYmFzZSA9IGF4Ym9lL2Zvci1uZXh0IDU3MWRlZmFlYmIy
MiwgcGF0Y2hlZCA9IGJhc2UgKyB0aGUgcG9zdGVkCnBhdGNoLCBhbHQgPSBiYXNlICsgYXR0
YWNoL2FybS1pbi1pb193cV9zdWJtaXRfd29yay5kaWZmLgoKPT09PT0gYmFzZQo3LjQuMCsK
PT0gMTAwIG1zIGxpbmtlZCB0aW1lb3V0LCBvbmUgbG9vcApzcGxpY2U6IGxvb3AgMDogMCBD
UUVzIGFmdGVyIDIwMDQgbXMsIG9wIHJlcyAxLCB0aW1lb3V0IHJlcyAxCnNwbGljZSB0bW89
MTAwMDAwMDAwbnM6IEZBSUwsIG5vIGNvbXBsZXRpb24gKDAgbG9vcHMsIHNsb3dlc3QgMjAw
NCBtcykKZmlmbzogbG9vcCAwOiAwIENRRXMgYWZ0ZXIgMjAwNCBtcywgb3AgcmVzIDEsIHRp
bWVvdXQgcmVzIDEKZmlmbyB0bW89MTAwMDAwMDAwbnM6IEZBSUwsIG5vIGNvbXBsZXRpb24g
KDAgbG9vcHMsIHNsb3dlc3QgMjAwNCBtcykKYWNjZXB0OiBsb29wIDA6IDIgQ1FFcyBhZnRl
ciAxMDAgbXMsIG9wIHJlcyAtMTI1LCB0aW1lb3V0IHJlcyAtNjIKYWNjZXB0IHRtbz0xMDAw
MDAwMDBuczogb2sgKDEgbG9vcHMsIHNsb3dlc3QgMTAwIG1zKQptc2FjY2VwdDogbG9vcCAw
OiAwIENRRXMgYWZ0ZXIgMjAwNCBtcywgb3AgcmVzIDEsIHRpbWVvdXQgcmVzIDEKbXNhY2Nl
cHQgdG1vPTEwMDAwMDAwMG5zOiBGQUlMLCBubyBjb21wbGV0aW9uICgwIGxvb3BzLCBzbG93
ZXN0IDIwMDQgbXMpCnJlYWQ6IGxvb3AgMDogMiBDUUVzIGFmdGVyIDEwMCBtcywgb3AgcmVz
IC0xMjUsIHRpbWVvdXQgcmVzIC02MgpyZWFkIHRtbz0xMDAwMDAwMDBuczogb2sgKDEgbG9v
cHMsIHNsb3dlc3QgMTAwIG1zKQpwb2xsOiBsb29wIDA6IDIgQ1FFcyBhZnRlciAxMDAgbXMs
IG9wIHJlcyAtMTI1LCB0aW1lb3V0IHJlcyAtNjIKcG9sbCB0bW89MTAwMDAwMDAwbnM6IG9r
ICgxIGxvb3BzLCBzbG93ZXN0IDEwMCBtcykKdGltZW91dDogbG9vcCAwOiAyIENRRXMgYWZ0
ZXIgMTAwIG1zLCBvcCByZXMgLTEyNSwgdGltZW91dCByZXMgLTYyCnRpbWVvdXQgdG1vPTEw
MDAwMDAwMG5zOiBvayAoMSBsb29wcywgc2xvd2VzdCAxMDAgbXMpCmZ1dGV4OiBsb29wIDA6
IDIgQ1FFcyBhZnRlciAxMDEgbXMsIG9wIHJlcyAtMTI1LCB0aW1lb3V0IHJlcyAtNjIKZnV0
ZXggdG1vPTEwMDAwMDAwMG5zOiBvayAoMSBsb29wcywgc2xvd2VzdCAxMDEgbXMpCj09IDEg
bnMgbGlua2VkIHRpbWVvdXQsIDMwMDAgbG9vcHMKc3BsaWNlOiBsb29wIDA6IDAgQ1FFcyBh
ZnRlciAyMDA0IG1zLCBvcCByZXMgMSwgdGltZW91dCByZXMgMQpzcGxpY2UgdG1vPTFuczog
RkFJTCwgbm8gY29tcGxldGlvbiAoMCBsb29wcywgc2xvd2VzdCAyMDA0IG1zKQpmaWZvOiBs
b29wIDA6IDAgQ1FFcyBhZnRlciAyMDA0IG1zLCBvcCByZXMgMSwgdGltZW91dCByZXMgMQpm
aWZvIHRtbz0xbnM6IEZBSUwsIG5vIGNvbXBsZXRpb24gKDAgbG9vcHMsIHNsb3dlc3QgMjAw
NCBtcykKYWNjZXB0IHRtbz0xbnM6IG9rICgzMDAwIGxvb3BzLCBzbG93ZXN0IDEgbXMpCm1z
YWNjZXB0OiBsb29wIDA6IDAgQ1FFcyBhZnRlciAyMDA1IG1zLCBvcCByZXMgMSwgdGltZW91
dCByZXMgMQptc2FjY2VwdCB0bW89MW5zOiBGQUlMLCBubyBjb21wbGV0aW9uICgwIGxvb3Bz
LCBzbG93ZXN0IDIwMDUgbXMpCnJlYWQgdG1vPTFuczogb2sgKDMwMDAgbG9vcHMsIHNsb3dl
c3QgMSBtcykKcG9sbCB0bW89MW5zOiBvayAoMzAwMCBsb29wcywgc2xvd2VzdCAxIG1zKQp0
aW1lb3V0IHRtbz0xbnM6IG9rICgzMDAwIGxvb3BzLCBzbG93ZXN0IDEgbXMpCmZ1dGV4IHRt
bz0xbnM6IG9rICgzMDAwIGxvb3BzLCBzbG93ZXN0IDEgbXMpCj09IDUwIHVzIGxpbmtlZCB0
aW1lb3V0LCAzMDAwIGxvb3BzCnNwbGljZTogbG9vcCAwOiAwIENRRXMgYWZ0ZXIgMjAwNCBt
cywgb3AgcmVzIDEsIHRpbWVvdXQgcmVzIDEKc3BsaWNlIHRtbz01MDAwMG5zOiBGQUlMLCBu
byBjb21wbGV0aW9uICgwIGxvb3BzLCBzbG93ZXN0IDIwMDQgbXMpCmZpZm86IGxvb3AgMDog
MCBDUUVzIGFmdGVyIDIwMDQgbXMsIG9wIHJlcyAxLCB0aW1lb3V0IHJlcyAxCmZpZm8gdG1v
PTUwMDAwbnM6IEZBSUwsIG5vIGNvbXBsZXRpb24gKDAgbG9vcHMsIHNsb3dlc3QgMjAwNCBt
cykKYWNjZXB0IHRtbz01MDAwMG5zOiBvayAoMzAwMCBsb29wcywgc2xvd2VzdCAyIG1zKQpt
c2FjY2VwdDogbG9vcCAwOiAwIENRRXMgYWZ0ZXIgMjAwNCBtcywgb3AgcmVzIDEsIHRpbWVv
dXQgcmVzIDEKbXNhY2NlcHQgdG1vPTUwMDAwbnM6IEZBSUwsIG5vIGNvbXBsZXRpb24gKDAg
bG9vcHMsIHNsb3dlc3QgMjAwNCBtcykKcmVhZCB0bW89NTAwMDBuczogb2sgKDMwMDAgbG9v
cHMsIHNsb3dlc3QgMSBtcykKcG9sbCB0bW89NTAwMDBuczogb2sgKDMwMDAgbG9vcHMsIHNs
b3dlc3QgMSBtcykKdGltZW91dCB0bW89NTAwMDBuczogb2sgKDMwMDAgbG9vcHMsIHNsb3dl
c3QgMSBtcykKZnV0ZXggdG1vPTUwMDAwbnM6IG9rICgzMDAwIGxvb3BzLCBzbG93ZXN0IDEg
bXMpCj09IGRvbmUKCj09PT09IHBhdGNoZWQKNy40LjArCj09IDEwMCBtcyBsaW5rZWQgdGlt
ZW91dCwgb25lIGxvb3AKc3BsaWNlOiBsb29wIDA6IDIgQ1FFcyBhZnRlciAxMDEgbXMsIG9w
IHJlcyAtNCwgdGltZW91dCByZXMgLTIKc3BsaWNlIHRtbz0xMDAwMDAwMDBuczogb2sgKDEg
bG9vcHMsIHNsb3dlc3QgMTAxIG1zKQpmaWZvOiBsb29wIDA6IDIgQ1FFcyBhZnRlciAxMDAg
bXMsIG9wIHJlcyAtNCwgdGltZW91dCByZXMgLTIKZmlmbyB0bW89MTAwMDAwMDAwbnM6IG9r
ICgxIGxvb3BzLCBzbG93ZXN0IDEwMCBtcykKYWNjZXB0OiBsb29wIDA6IDIgQ1FFcyBhZnRl
ciAxMDEgbXMsIG9wIHJlcyAtMTI1LCB0aW1lb3V0IHJlcyAtNjIKYWNjZXB0IHRtbz0xMDAw
MDAwMDBuczogb2sgKDEgbG9vcHMsIHNsb3dlc3QgMTAxIG1zKQptc2FjY2VwdDogbG9vcCAw
OiAwIENRRXMgYWZ0ZXIgMjAwNCBtcywgb3AgcmVzIDEsIHRpbWVvdXQgcmVzIDEKbXNhY2Nl
cHQgdG1vPTEwMDAwMDAwMG5zOiBGQUlMLCBubyBjb21wbGV0aW9uICgwIGxvb3BzLCBzbG93
ZXN0IDIwMDQgbXMpCnJlYWQ6IGxvb3AgMDogMiBDUUVzIGFmdGVyIDEwMCBtcywgb3AgcmVz
IC0xMjUsIHRpbWVvdXQgcmVzIC02MgpyZWFkIHRtbz0xMDAwMDAwMDBuczogb2sgKDEgbG9v
cHMsIHNsb3dlc3QgMTAwIG1zKQpwb2xsOiBsb29wIDA6IDIgQ1FFcyBhZnRlciAxMDAgbXMs
IG9wIHJlcyAtMTI1LCB0aW1lb3V0IHJlcyAtNjIKcG9sbCB0bW89MTAwMDAwMDAwbnM6IG9r
ICgxIGxvb3BzLCBzbG93ZXN0IDEwMCBtcykKdGltZW91dDogbG9vcCAwOiAyIENRRXMgYWZ0
ZXIgMTAwIG1zLCBvcCByZXMgLTEyNSwgdGltZW91dCByZXMgLTYyCnRpbWVvdXQgdG1vPTEw
MDAwMDAwMG5zOiBvayAoMSBsb29wcywgc2xvd2VzdCAxMDAgbXMpCmZ1dGV4OiBsb29wIDA6
IDIgQ1FFcyBhZnRlciAxMDAgbXMsIG9wIHJlcyAtMTI1LCB0aW1lb3V0IHJlcyAtNjIKZnV0
ZXggdG1vPTEwMDAwMDAwMG5zOiBvayAoMSBsb29wcywgc2xvd2VzdCAxMDAgbXMpCj09IDEg
bnMgbGlua2VkIHRpbWVvdXQsIDMwMDAgbG9vcHMKc3BsaWNlIHRtbz0xbnM6IG9rICgzMDAw
IGxvb3BzLCBzbG93ZXN0IDEgbXMpCmZpZm8gdG1vPTFuczogb2sgKDMwMDAgbG9vcHMsIHNs
b3dlc3QgMSBtcykKYWNjZXB0IHRtbz0xbnM6IG9rICgzMDAwIGxvb3BzLCBzbG93ZXN0IDEg
bXMpCm1zYWNjZXB0OiBsb29wIDA6IDAgQ1FFcyBhZnRlciAyMDAzIG1zLCBvcCByZXMgMSwg
dGltZW91dCByZXMgMQptc2FjY2VwdCB0bW89MW5zOiBGQUlMLCBubyBjb21wbGV0aW9uICgw
IGxvb3BzLCBzbG93ZXN0IDIwMDMgbXMpCnJlYWQgdG1vPTFuczogb2sgKDMwMDAgbG9vcHMs
IHNsb3dlc3QgMSBtcykKcG9sbCB0bW89MW5zOiBvayAoMzAwMCBsb29wcywgc2xvd2VzdCAx
IG1zKQp0aW1lb3V0IHRtbz0xbnM6IG9rICgzMDAwIGxvb3BzLCBzbG93ZXN0IDEgbXMpCmZ1
dGV4IHRtbz0xbnM6IG9rICgzMDAwIGxvb3BzLCBzbG93ZXN0IDEgbXMpCj09IDUwIHVzIGxp
bmtlZCB0aW1lb3V0LCAzMDAwIGxvb3BzCnNwbGljZSB0bW89NTAwMDBuczogb2sgKDMwMDAg
bG9vcHMsIHNsb3dlc3QgMSBtcykKZmlmbyB0bW89NTAwMDBuczogb2sgKDMwMDAgbG9vcHMs
IHNsb3dlc3QgMSBtcykKYWNjZXB0IHRtbz01MDAwMG5zOiBvayAoMzAwMCBsb29wcywgc2xv
d2VzdCAxIG1zKQptc2FjY2VwdDogbG9vcCAwOiAwIENRRXMgYWZ0ZXIgMjAwNCBtcywgb3Ag
cmVzIDEsIHRpbWVvdXQgcmVzIDEKbXNhY2NlcHQgdG1vPTUwMDAwbnM6IEZBSUwsIG5vIGNv
bXBsZXRpb24gKDAgbG9vcHMsIHNsb3dlc3QgMjAwNCBtcykKcmVhZCB0bW89NTAwMDBuczog
b2sgKDMwMDAgbG9vcHMsIHNsb3dlc3QgMSBtcykKcG9sbCB0bW89NTAwMDBuczogb2sgKDMw
MDAgbG9vcHMsIHNsb3dlc3QgMiBtcykKdGltZW91dCB0bW89NTAwMDBuczogb2sgKDMwMDAg
bG9vcHMsIHNsb3dlc3QgMSBtcykKZnV0ZXggdG1vPTUwMDAwbnM6IG9rICgzMDAwIGxvb3Bz
LCBzbG93ZXN0IDEgbXMpCj09IGRvbmUKCj09PT09IGFsdAo3LjQuMCsKPT0gMTAwIG1zIGxp
bmtlZCB0aW1lb3V0LCBvbmUgbG9vcApzcGxpY2U6IGxvb3AgMDogMiBDUUVzIGFmdGVyIDEw
MSBtcywgb3AgcmVzIC00LCB0aW1lb3V0IHJlcyAtMgpzcGxpY2UgdG1vPTEwMDAwMDAwMG5z
OiBvayAoMSBsb29wcywgc2xvd2VzdCAxMDEgbXMpCmZpZm86IGxvb3AgMDogMiBDUUVzIGFm
dGVyIDEwMSBtcywgb3AgcmVzIC00LCB0aW1lb3V0IHJlcyAtMgpmaWZvIHRtbz0xMDAwMDAw
MDBuczogb2sgKDEgbG9vcHMsIHNsb3dlc3QgMTAxIG1zKQphY2NlcHQ6IGxvb3AgMDogMiBD
UUVzIGFmdGVyIDEwMCBtcywgb3AgcmVzIC0xMjUsIHRpbWVvdXQgcmVzIC02MgphY2NlcHQg
dG1vPTEwMDAwMDAwMG5zOiBvayAoMSBsb29wcywgc2xvd2VzdCAxMDAgbXMpCm1zYWNjZXB0
OiBsb29wIDA6IDIgQ1FFcyBhZnRlciAxMDAgbXMsIG9wIHJlcyAtMTI1LCB0aW1lb3V0IHJl
cyAtNjIKbXNhY2NlcHQgdG1vPTEwMDAwMDAwMG5zOiBvayAoMSBsb29wcywgc2xvd2VzdCAx
MDAgbXMpCnJlYWQ6IGxvb3AgMDogMiBDUUVzIGFmdGVyIDEwMCBtcywgb3AgcmVzIC0xMjUs
IHRpbWVvdXQgcmVzIC02MgpyZWFkIHRtbz0xMDAwMDAwMDBuczogb2sgKDEgbG9vcHMsIHNs
b3dlc3QgMTAwIG1zKQpwb2xsOiBsb29wIDA6IDIgQ1FFcyBhZnRlciAxMDEgbXMsIG9wIHJl
cyAtMTI1LCB0aW1lb3V0IHJlcyAtNjIKcG9sbCB0bW89MTAwMDAwMDAwbnM6IG9rICgxIGxv
b3BzLCBzbG93ZXN0IDEwMSBtcykKdGltZW91dDogbG9vcCAwOiAyIENRRXMgYWZ0ZXIgMTAx
IG1zLCBvcCByZXMgLTEyNSwgdGltZW91dCByZXMgLTYyCnRpbWVvdXQgdG1vPTEwMDAwMDAw
MG5zOiBvayAoMSBsb29wcywgc2xvd2VzdCAxMDEgbXMpCmZ1dGV4OiBsb29wIDA6IDIgQ1FF
cyBhZnRlciAxMDEgbXMsIG9wIHJlcyAtMTI1LCB0aW1lb3V0IHJlcyAtNjIKZnV0ZXggdG1v
PTEwMDAwMDAwMG5zOiBvayAoMSBsb29wcywgc2xvd2VzdCAxMDEgbXMpCj09IDEgbnMgbGlu
a2VkIHRpbWVvdXQsIDMwMDAgbG9vcHMKc3BsaWNlIHRtbz0xbnM6IG9rICgzMDAwIGxvb3Bz
LCBzbG93ZXN0IDEgbXMpCmZpZm8gdG1vPTFuczogb2sgKDMwMDAgbG9vcHMsIHNsb3dlc3Qg
MSBtcykKYWNjZXB0IHRtbz0xbnM6IG9rICgzMDAwIGxvb3BzLCBzbG93ZXN0IDEgbXMpCm1z
YWNjZXB0IHRtbz0xbnM6IG9rICgzMDAwIGxvb3BzLCBzbG93ZXN0IDEgbXMpCnJlYWQgdG1v
PTFuczogb2sgKDMwMDAgbG9vcHMsIHNsb3dlc3QgMSBtcykKcG9sbCB0bW89MW5zOiBvayAo
MzAwMCBsb29wcywgc2xvd2VzdCAxIG1zKQp0aW1lb3V0IHRtbz0xbnM6IG9rICgzMDAwIGxv
b3BzLCBzbG93ZXN0IDEgbXMpCmZ1dGV4IHRtbz0xbnM6IG9rICgzMDAwIGxvb3BzLCBzbG93
ZXN0IDEgbXMpCj09IDUwIHVzIGxpbmtlZCB0aW1lb3V0LCAzMDAwIGxvb3BzCnNwbGljZSB0
bW89NTAwMDBuczogb2sgKDMwMDAgbG9vcHMsIHNsb3dlc3QgMSBtcykKZmlmbyB0bW89NTAw
MDBuczogb2sgKDMwMDAgbG9vcHMsIHNsb3dlc3QgMSBtcykKYWNjZXB0IHRtbz01MDAwMG5z
OiBvayAoMzAwMCBsb29wcywgc2xvd2VzdCAxIG1zKQptc2FjY2VwdCB0bW89NTAwMDBuczog
b2sgKDMwMDAgbG9vcHMsIHNsb3dlc3QgMSBtcykKcmVhZCB0bW89NTAwMDBuczogb2sgKDMw
MDAgbG9vcHMsIHNsb3dlc3QgMSBtcykKcG9sbCB0bW89NTAwMDBuczogb2sgKDMwMDAgbG9v
cHMsIHNsb3dlc3QgMyBtcykKdGltZW91dCB0bW89NTAwMDBuczogb2sgKDMwMDAgbG9vcHMs
IHNsb3dlc3QgMSBtcykKZnV0ZXggdG1vPTUwMDAwbnM6IG9rICgzMDAwIGxvb3BzLCBzbG93
ZXN0IDIgbXMpCj09IGRvbmUKCg==
--------------9NBkBmJcnhVweGZZhWJWkfef
Content-Type: text/plain; charset=UTF-8; name="liburing-suite-summary.txt"
Content-Disposition: attachment; filename="liburing-suite-summary.txt"
Content-Transfer-Encoding: base64

bGlidXJpbmcgNzAyODlkOTEgdGVzdCBzdWl0ZSwgMjc0IHRlc3RzLCB2bmcgZ3Vlc3QsIDgg
dkNQVXMsIGxvY2tkZXAgb24uCgo9PSBiYXNlClRlc3QgcnVuIGNvbXBsZXRlLCBrZXJuZWw6
IDcuNC4wKyAjMSBTTVAgUFJFRU1QVF9EWU5BTUlDIFN1biBEZWMgMjcgMTg6MTk6NDQgVVRD
IDIwMjYKVGVzdHMgZmFpbGVkICg4KTogPGNicGZfZmlsdGVyLnQ+IDxyZWFkLW1zaG90LWZ1
c2UudD4gPHJlYWQtbXNob3QudD4gPHJpbmdidWYtcmVhZC50PiA8c2VuZC16ZXJvY29weS50
PiA8dGltZXN0YW1wLnQ+IDx2ZWMtcmVnYnVmLnQ+IDx6Y3J4LnQ+Cgo9PSBwYXRjaGVkClRl
c3QgcnVuIGNvbXBsZXRlLCBrZXJuZWw6IDcuNC4wKyAjMSBTTVAgUFJFRU1QVF9EWU5BTUlD
IFN1biBEZWMgMjcgMTg6MTk6MDAgVVRDIDIwMjYKVGVzdHMgZmFpbGVkICg4KTogPGNicGZf
ZmlsdGVyLnQ+IDxyZWFkLW1zaG90LWZ1c2UudD4gPHJlYWQtbXNob3QudD4gPHJpbmdidWYt
cmVhZC50PiA8c2VuZC16ZXJvY29weS50PiA8dGltZXN0YW1wLnQ+IDx2ZWMtcmVnYnVmLnQ+
IDx6Y3J4LnQ+Cgo9PSBhbHQKVGVzdCBydW4gY29tcGxldGUsIGtlcm5lbDogNy40LjArICMx
IFNNUCBQUkVFTVBUX0RZTkFNSUMgU3VuIERlYyAyNyAxODoyMTozNSBVVEMgMjAyNgpUZXN0
cyBmYWlsZWQgKDgpOiA8Y2JwZl9maWx0ZXIudD4gPHJlYWQtbXNob3QtZnVzZS50PiA8cmVh
ZC1tc2hvdC50PiA8cmluZ2J1Zi1yZWFkLnQ+IDxzZW5kLXplcm9jb3B5LnQ+IDx0aW1lc3Rh
bXAudD4gPHZlYy1yZWdidWYudD4gPHpjcngudD4KCg==

--------------9NBkBmJcnhVweGZZhWJWkfef--
