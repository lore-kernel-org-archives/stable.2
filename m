Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796763609;
	b=2t/73zjEu8Zz+6/c+hKiDPBIsuff387Z3+qt4nDd4ZPWDSV0xUnOgDq0j3GIt8t6Os6d
	 zT+wn/Y/1CnB5YMb1/vi8YVDqNpRPbManiLk78rHqqIgkcLYpQa2AbkjPZfKRhRgFtQlY
	 2TWOmru+fuFNbrPRkPAGhLb1xJlWBx58lvPbBsBNI82Cxx6smvhFPhpQBIddwgs+8Wj2g
	 faLSHjPi/u9XyF4kS4/WW8YW9if+r6VDp4FX55tRvchIdkdQPWMV/5pYpNohJiPEMsZCh
	 qsFybQvgesrKFPjXWJ0WP0CTY2tD+1E1T5mAcvzDL9rD5VYYRi96tBEB9wpmFmk/l/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796763609;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=MtRn6rBj+U4+BK17BA+M6SB0v1+LiASQZUcxfwDxnF4=;
	b=fCQSrgH9ZXqQtF4ei17xgO5eZtuwfX+O1BqRfTDzQZkWa2no1SxrHZH1kNzQoB5qyYGL
	 QkKnjByYc5D32Smz/eD7Y1u/p2tn18ZYIGO7mHhlWvYIl1dip+R4DEliPfv1ymz62rMIJ
	 xndOREajE2r41EWY8Euis5NxbFSO41BTtj70optlqLjEDGNxd6CQQPjOG1K5r3P2Zcp35
	 iTP65hzcABc0bnn0dOYyzzMP+CvLSl5J/Xre7ZOoym4GNE7vraJvurDgZLX8z+CRtNW98
	 +Apo5FBCaRndbIpS+8z2bVvwy8XMYv3VrMjnMOiKKhlcpSaT4MDdhPjnQSCmhip2TUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=O8ODbTXC;
	arc=none smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6EF7606A334
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 21:00:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6EF7606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=O8ODbTXC
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c5588e01920so133382066b.0
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 13:00:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796763607; x=1797368407; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MtRn6rBj+U4+BK17BA+M6SB0v1+LiASQZUcxfwDxnF4=;
        b=O8ODbTXC0IIU8vUzDI3wTzaz8Jf/rFWYNrX1kQZwklXCLcwPpdv6pK7EZPvhWrWlbB
         rlaA59nDywMzCEBw9NwV3fUTvvtxx95qN6gYlMkPMe242lE2yra9MheaaohU7Jm0vJeC
         LxSi+EhOdke0eUywMgFf7FiI/DqXOH5dds6ss=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796763607; x=1797368407;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=MtRn6rBj+U4+BK17BA+M6SB0v1+LiASQZUcxfwDxnF4=;
        b=MEywL/yY6fAArjzSd/0NhonZw2iVobGYdyC/CKZhCm4ie9vdqmFkRJrc+6B7aiFaZ2
         WmKhoqVabpLjqoefzZMZZ2tR+8NdG1X0JPCodJFV9sj/v9+J1B8SQRjqIDsJOWgZgZ1v
         00aGenMiFhUxWtlHRHwakqnMkEgpTWnosj+/1TINv+w/z7l+5N4yCTOZNoOilgCR7lJc
         CGjLU/rz/2RFdzScsLmy36cX0DEx58fuRfhdED9993Qwpd0E8HsTI2D5PNTfyWZyJlCa
         V3h+9iU4AsCk6BARP9XpJWX4pFWRy1Siz2KvuvinAO4jZi632t5SlVmBjBuXdp3If3q7
         35xw==
X-Forwarded-Encrypted: i=1; AL+hErEmCICyCHTjqhQjIY2/e/aMQfdRLQm4TI7fMH7CWJ6rQOiqMJXZcM0i87Nf3rjjkK+B6ecgLCc=@vger.kernel.org
X-Gm-Message-State: APuU4Z+tV2rrmZW05a3yj0QVSUfOLicn2mrEhUyECPPpB3uvVGLT/+hg
	O4d1PoLXna71bv1IK9vTWJ2OKtK3lKY16Rh5ZWIOEkHkHtSJRMXiigIIn31dM05NUNtS2a1xSW+
	wni8wA3M+
X-Gm-Gg: AZFdTZcZNgDfYh5kWdDVibll21PofudwF3w8vJkK+L4jG3fNcN0oY6gQ2UGN6e2SBnX
	NC2g/5DDpEn85YJcW2DPQmWxkw60bNlAFVxYQ6paRoaBBl94TrWL1agX+0p6H848oDUkUor16T4
	trDFdRO93uSx1Hwtqb9Uwtv9RhiPDAz5KE/VLW6LU5r5dSksi8Zk1xg21PvAqy+ofwGOE1fWiUo
	5eD5WdoOb6Z/h4sZBgw20dtNA2O6/E8CzwYlCWmSFYyvhml4oTYy4mytLM3mDEUmWbJfZROr7tH
	C4rTGwHbwJxnPVQGEGpa85K+oE/t1mGe63Y+ZpDkaRKpq6GuOz/3s4RKnGF2OEgHX+HEXQ4ZQTP
	gQsZS+z73j3YcnoO99f0HBrDFE2Tw2WfbEXdETgTKjs0Av8KtW8DCX/jJ34DUWGVkNfMMTvsmZD
	w/baLt3Du8TxjPvCqjYDpUo8Ue1PVNfXmBSXBXQvHLapu0c4eZPwkJKQyWGQ0aanb6XiqfA61PD
	tlTcBaa0tgs/l+vh2lUqDOVmNf2BUOoH+KjPel201HG2GTN1XCluVzBNvMBQ+frk82A5qg3Pn/E
	8RzBgUidPOcMeMorqBw4W3+B+wpepGZPp2tV+WH3/x5awjjkI+n10DUMTUsm/uGni/+vMyqqvTF
	nIq1BTPO56C+qbA==
X-Received: by 2002:a17:907:3f28:b0:c52:7255:54b5 with SMTP id a640c23a62f3a-c5595fc0a8fmr62965066b.9.1796763607142;
        Tue, 08 Dec 2026 13:00:07 -0800 (PST)
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com. [209.85.128.49])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597bf823dsm11099866b.37.2026.12.08.13.00.05
        for <stable@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 13:00:06 -0800 (PST)
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4a9a8d6cea8so2067955e9.1
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 13:00:05 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErF6+VcAXgDVZRMxJkOjgXPENMsvYmJAkdtHyAdWrJEQiz6cVEqQo//KGGDuRjGkUKV9qTmg4Yg=@vger.kernel.org
X-Received: by 2002:a05:600c:870c:b0:4bb:6a78:7c42 with SMTP id
 5b1f17b1804b1-4bc0ecc4197mr11803655e9.1.1796763604789; Tue, 08 Dec 2026
 13:00:04 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207173304.21665-1-fangxy@xiaopeng.com>
In-Reply-To: <20261207173304.21665-1-fangxy@xiaopeng.com>
From: Doug Anderson <dianders@chromium.org>
Date: Tue, 8 Dec 2026 12:59:53 -0800
X-Gmail-Original-Message-ID: <CAD=FV=Xa1KgtocDBZ6GE7hsntZo_aKgcNvMh+5uHuhRiXiGVxw@mail.gmail.com>
X-Gm-Features: Aa3M54ovjITkowiIXxATwppQ1Yai-N7CexMnyM3DmOUXEnS9-OxzUB697RBzlns
Message-ID: <CAD=FV=Xa1KgtocDBZ6GE7hsntZo_aKgcNvMh+5uHuhRiXiGVxw@mail.gmail.com>
Subject: Re: [PATCH] kgdb: Fix rejection of zero-length 'M' and 'X' packets
To: Fang Xieyan <fangxy@xiaopeng.com>
Cc: jason.wessel@windriver.com, danielt@kernel.org, 
	kgdb-bugreport@lists.sourceforge.net, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

On Mon, Dec 7, 2026 at 9:33 AM Fang Xieyan <fangxy@xiaopeng.com> wrote:
>
> The bounds check in write_mem_msg() compares the header cursor with the
> end of the received data:
>
>         if (kgdb_hex2long(&ptr, &addr) > 0 && *(ptr++) == ',' &&
>             kgdb_hex2long(&ptr, &length) > 0 && *(ptr++) == ':') {
>                 ...
>                 if (ptr >= buf_end)
>                         return -EINVAL;
>
> The header of a zero-length packet ends at the last byte received, so for
> "X0,0:" ptr equals buf_end once the ':' is matched and the check returns
> -EINVAL before the declared length is looked at. GDB sends exactly that
> packet when check_binary_download() in gdb/remote.c probes binary
> download support.
>
> Drop the check. Both branches bound the payload against buf_end already,
> and kgdb_ebin2mem() checks every read against buf_end, so a length of
> zero passes the comparisons and leaves the decode loop reading nothing.

Saying that both branches already bound the payload against buf_end is a
bit misleading, since both branches cast (buf_end - ptr) to an unsigned
long. If ptr were ever greater than buf_end, that cast would wrap to a
huge unsigned value and defeat the bounds check.

I saw your note below the tear-off line explaining that ptr <= buf_end
currently holds because get_packet() NUL-terminates at buf_end. Even so,
wouldn't it be safer to change the check to "if (ptr > buf_end)" rather
than dropping it completely? That keeps the unsigned long cast locally
safe without relying on a non-local invariant across get_packet() and
kgdb_hex2long(), protects against future changes where remcom_in_len
could get out of sync, and avoids static analyzer complaints, all for
essentially zero cost in a debugger stub.

> ---
>
> A zero-length write still calls flush_icache_range(addr, addr), which
> predates the guard and costs at most one cache line op where the loops
> are line-rounded. Skipping it for a zero length is a separate change.

AI-generated note:

FWIW, calling flush_icache_range(addr, addr) on a zero-length write can
actually be worse than one cache line op when addr is unmapped (such as
"X0,0:"). For length > 0, copy_to_kernel_nofault() fails with -EFAULT
before flush_icache_range() is reached; for length == 0, it touches
nothing and returns 0, leaving flush_icache_range() to run on an
unvalidated address:

* On arm64, caches_clean_inval_pou(0, 0) uses do-while loops with no
  exception table fixup, so on CPUs without both ARM64_HAS_CACHE_IDC
  and ARM64_HAS_CACHE_DIC it executes dc cvau / ic ivau on VA 0 and
  takes an unhandled EL1 translation fault.
* On hexagon, spanlines(start, end - 1) underflows when start == end at
  a cache-line-aligned address (including 0) and loops over the entire
  32-bit address space.
* On arc, flush_icache_range(0, 0) hits WARN(kstart < TASK_SIZE, ...).

I agree that this predates commit 13962ef7021e ("kgdb: Fix buffer
overflow in the 'M' and 'X' packet handlers"), so fixing it in a
separate patch (e.g., guarding with "if (length && CACHE_FLUSH_IS_SAFE)"
or returning early on !length) makes sense, but it is worth fixing
rather than treating as a harmless extra cache line op.

-Doug
