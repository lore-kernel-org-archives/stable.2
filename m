Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798462356;
	b=astsFf54YIyjgd1q5Iocd2Z2aaZojqCK4tt52kO7wuFTaCXOuE2wEMSPQb++B8RHRdES
	 r7/5Ss/G0L4GCtHA/44AHtlxzcuvlE7ngjtEzIABKDaVLc/G2HQnemxiPG1vJRKgNBvL3
	 hUH1e3aW0DJeG/9sEjeA4LiZsbaOK8TT5jbX/Zd29i+b4k/PgolVmD0hlDp6OaFSqhEt6
	 4FSfwfUO7J1fSnj9uLWcIOhtUKso0wU03ZgitSSH447uk4QxthZhDnDu0MYDQxSaDYBjS
	 6g/c5i1V9AmgeGxBXh4/64ap2xUDZpKrtEG1IjYwRreVutlpbcqy0VAlZKdlK+xW6pg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798462356;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:From:In-Reply-To:References:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=C1ACk3saCc/vXpuYnTk1+T+OOctOx2Psb/bbYR0qnmQ=;
	b=j+J0ydg8U7bMrQ1VALqyPCocxmS29T91R5z5QX7FxMbykVR1sVeyG0CxP2hAxGK7zW74
	 ZsVjj/jXkNQIc5JrYt4fo3waFKCuStMBFWfBwzFESdhgveqeg5o/kSIWBI6zMPAJrIx0h
	 mlXM7e6HENig4pySblRAALs+25tBVWtD2+p7l0H72B0OFHbBOQuwq9aFP7JiymRHTdJZU
	 IcMXJXpYFxxTalvsNta68LwdtG1Mu1xw20hxT8lChb9xI78ttMPGgx397+e6M5OlxuDR7
	 hxK+0Cignyvll0LM56AEZDHIauaO4LcGbzHbp4O36C5jtygI7a86Z4NPOIs56Z9Q1BA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vwpQh79D;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.182
Received: from mail-oi1-f182.google.com (mail-oi1-f182.google.com [209.85.167.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D7D1606A68D
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 12:52:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D7D1606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vwpQh79D
Received: by mail-oi1-f182.google.com with SMTP id 5614622812f47-58640fc199eso1978732b6e.0
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 04:52:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798462355; cv=none;
        d=google.com; s=arc-20260327;
        b=sez3fl2eJ6p3LZVECVkVxWA33+WlzV3AhyxCbaE3v3Xog8yyjEmpUpRFV5MdhVAklY
         Qx+uUFbO3T32MQWkrjWtb5uiMfN06dB5Ikaxtqc1N7QkRT9mHe9ptj3wrj5Nv1R9sJ7o
         tz93aHfyurK6Szs4uWP4usmYpIjfK7WbVADb9drKOMgOEA83BHAmPUQeC3IfcH9q/4gI
         D6ogM4knTIKoY61sfQbNU3R7V7bxl74VlZbIYksgJd+1yBSBGZeubD3wPMGMAJrpyizd
         n/kDxYFZnFht2E5NOnIKk6Qqu4X1PHfFfbbQ6fa7Gbgpl2CSmDzx9M3XGvJMCyOKVrL2
         ruXg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:references:in-reply-to:from
         :mime-version:dkim-signature;
        bh=C1ACk3saCc/vXpuYnTk1+T+OOctOx2Psb/bbYR0qnmQ=;
        fh=sP4LDYDre+OFv7wPu+H3asowjV+Czf6gdALm/5IRId0=;
        b=N5+7RzD9Z9J8npe7k3CF/VItEJoNhyoet2WGWOml7XTlzAeSz9bT1LY5oNT4Tl/C2g
         +/2tso71+fXNzbL9oUqcDSQU2F9iR3XRjpAuu9aTheU2gQr4t7eRfvyaugykUmrYO7Dx
         6L7fMiDyZnpxA585+IPsP8H+NFvpZuBMZY33Iy3j6HEbKqLy8O6x+U8C3W+svVCRSgGy
         v5N+qU0z9x5tsedZOpkAtzgzqunF4dMG+WMnZgeV+Cdd/fJq2oXZqfOoRk4t/B4N1USa
         Eq0mbMrPWxRn0A2LElTfrJrLW/1j4tuUsKLpGVuaQYE/dxAl9jTKzuckvVaLILmhy+ue
         rlBw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798462355; x=1799067155; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C1ACk3saCc/vXpuYnTk1+T+OOctOx2Psb/bbYR0qnmQ=;
        b=vwpQh79DqAHr07xbNYYObw1Tf6MJFHztAWTrBnfpQipvlRuPN5OnMq9TmzA1eZZXJq
         1Ik+g6PtAIrZvmmtazD3eRLgBthS4Q8p4nvnZTRL2Mthlt3qsxfPgFBmOxCKArkVXuVx
         teIZGKIMzZbLlJ2uc8SdG0y/YhBLfdsqVRz772ycKV8fEPoizRjpuqI9a01SMGtfqjFn
         ygZ0BTAKUE9xXajmZ+sN0QXYfzyjIkS+L4tPEAoDxJKK+ej3o/B4tOnVc9SWwuMX/e1k
         p9RZZY5oQ87A3z/cwl/uhrBbQrK7M6/tSdwUtEnpVkV+4O+ykMT/5HUFyrhGS9VOJO2Z
         9cbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798462355; x=1799067155;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=C1ACk3saCc/vXpuYnTk1+T+OOctOx2Psb/bbYR0qnmQ=;
        b=AeDzbbg/Rwl5yAQHZiw6bxfrrhIVSxuoeOsRwt9avquBgO81E6ly9ZFcEV4NqVQBBP
         ejwhk4q91eJrtY5MLw89LqNEmDjH1nvztDe1GJpms4ZNsSRU+xz3ziMUefmyiTC/WNYf
         SVstE9jkX9j/rvL46dwC7iFdCbRQL+LT1th79JQNd1yPIsk/pRXfo3FYhXiBuqEBQ3zS
         JSfZbTGNMo3oZ81V9wDN5/dAB0n1ch5mZnS8DMKzPUdDwC850yipGav35s8UuTG8H7GG
         3BiWywbBhUOC//Rzm7OK/AVoCCD6y9rt9Y7ohK3eLiX5p8v2n4DDD4qJSdPXCK9Nfrw2
         z67w==
X-Forwarded-Encrypted: i=1; AL+hErG/BnxK4Xa9ZvuOUvCJ9TvX2K+pL7H8yUUbn79ttUuUfiX1IV2qODW7qEIlmdZiLBGDrYi0zho=@vger.kernel.org
X-Gm-Message-State: AB4q+uEH7lW1WJy5m8bmleYu5nYjqyIr2XkJpuu2FCpQeUu8XIZUqoJ9
	TUKyjnXWjK95Ns6h4vORTfDTj7MBhOW+zVyxbjqCI13HteXlW9x6bJN3Sh4lDWsAVEK3AM4npH0
	7OlqGuyeR9Mb+JzQv6rcGDWS/tgYqbsr07aP7
X-Gm-Gg: AZFdTZc17FggqyvNMg44Q2XUkdWeoFUu6fdTIXm26s5Xx7wrC4NFPF9Ld3rxwlsxReA
	L84Gffop+ITHVQ5iZN3MrbhUzYuN/2A3b3LJGCxEPkj9uvzcTf5IVwC0HQ1fGOQOBv+AMC142uM
	WEySOqjaZWPXcTu51j1AKus4P3H6VQLPBR3KfqS6m5wTKNOJOlnlKUGL68qv7Gutfh44aOamfVY
	Qrix9ZwguZD2jcBQ1Ud23zVk0XlIY3Y8mvpjdaboa9FAz9llFAb3lAKsbgNxFHHQjX+DfPva542
	uQRGUWAVwGQ5+mUHtHl6nGQkl7+g6Nu+02WsrFpmVaYJmjLuJ5jD/ooaK2IoYKh1QginYm69fx1
	4qLbhDapmYR9v/QRcY2IZszIKOAaxy/TETwSh453OhHTY0k3c0oHQ/AcVGsS8OoWKPq34eRBJSR
	+fXasJ39gfZFOoLkqSbu8LzY36tVYB8PmQkIkE
X-Received: by 2002:a05:6808:2f18:b0:564:1e9c:1a64 with SMTP id
 5614622812f47-5899d4b8533mr17265769b6e.16.1798462355138; Mon, 28 Dec 2026
 04:52:35 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 28 Dec 2026 07:52:34 -0500
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 28 Dec 2026 07:33:41 -0500
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: mlatman@gmail.com
In-Reply-To: <d7343e7c-63aa-46d3-8619-e6eeace7a864@suse.com>
References: <CAM6z+4KxoDQ6Jc4SPkT6LGwanNbOgw5dRGrFGrvxbhrbh2iy7w@mail.gmail.com>
 <d7343e7c-63aa-46d3-8619-e6eeace7a864@suse.com>
Date: Mon, 28 Dec 2026 07:52:34 -0500
X-Gm-Features: Aa3M54oIAqqmnx_KPMe7cU2T4OeiK6NQ_ZCwUv8rFIvccTHFMLp3NoHCDomHC24
Message-ID: <CAM6z+4K3zVvrDhkyy5rHtS7OsUoED0sJgxGrYottdMPw+xMjtg@mail.gmail.com>
Subject: Re: [PATCH] ocfs2: skip reclaim for discontiguous suballocator groups
To: Heming Zhao <heming.zhao@suse.com>
Cc: ocfs2-devel@lists.linux.dev, Joseph Qi <joseph.qi@linux.alibaba.com>, 
	Mark Fasheh <mark@fasheh.com>, Joel Becker <jlbec@evilplan.org>, Su Yue <glass.su@suse.com>, 
	Andrew Morton <akpm@linux-foundation.org>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Heming,

> In my view, a better place to skip the reclaim job is in
> _ocfs2_free_suballoc_bits().

Thanks. I've added the check there in v2 so we don't queue work for
a discontiguous group.

I'd also keep the check in the worker.  The work item records the
allocator inode and block number.  If the same group is queued twice
and the first reclaim frees it, the block could be reused for a
discontiguous group before the second item runs.  The chain lookup
alone wouldn't distinguish the new group from the old one.

> Sashiko reported 'Failed To Apply.'

I reproduced this with Sashiko's copy of v1.  The first hunk header
was split after "struct".  Rejoining that line was enough for
git apply --check to pass.  Sorry I missed that.  I've shortened
the hunk headers and verified the v2 mail with git am.

Thanks,
Michael


On Mon, 28 Dec 2026 20:16:26 +0800, Heming Zhao <heming.zhao@suse.com> wrote:
> On 12/28/26 14:33, Michael Latman wrote:
> > _ocfs2_reclaim_suballoc_to_main() clears a single range of bits in
> > the global bitmap starting at the group descriptor.  It computes the
> > length from c_total, which counts blocks in all extents of the group.
> >
> > For a discontiguous group, this can mark clusters in use between
> > extents as free and leave clusters in later extents allocated.  If the
> > range crosses a global bitmap group boundary, the bounds check fails
> > after the group has been detached and OCFS2 can go read-only.
> >
> > Skip discontiguous groups in ocfs2_do_suballoc_reclaim() before
> > removing the group from the chain.  The suballocator can reuse the
> > free blocks in place.
> >
> > OpenAI Codex helped analyze the logs, develop and test the fix, and
> > write this changelog.
> >
> > Fixes: 4a54331616b3 ("ocfs2: give ocfs2 the ability to reclaim
> > suballocator free bg")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Michael Latman <mlatman@gmail.com>
> > ---
> > Tested in disposable VMs running Ubuntu GCP 7.0.0-1021.  fsck.ocfs2
> > reported 1024 CLUSTER_ALLOC_BIT discrepancies in each of three stock
> > runs and none in any of three patched runs.
> >
> > In a separate boundary test, the stock module reported a reclaim
> > length of 32538 against a bitmap group length of 32256.  The file
> > system went read-only and fsck.ocfs2 reported 1024 CLUSTER_ALLOC_BIT
> > discrepancies.  With the patched module, the same workload left the
> > file system writable with no discrepancies.
> >
> > Mainline was build-tested only.
> >
> >   fs/ocfs2/suballoc.c | 4 ++++
> >   1 file changed, 4 insertions(+)
> >
> > diff --git a/fs/ocfs2/suballoc.c b/fs/ocfs2/suballoc.c
> > index 8c7e7b50e..79cfa987f 100644
> > --- a/fs/ocfs2/suballoc.c
> > +++ b/fs/ocfs2/suballoc.c
> > @@ -2955,6 +2955,10 @@ static void ocfs2_do_suballoc_reclaim(struct
> > ocfs2_super *osb,
> >   	if (status < 0)
> >   		goto out_alloc_unlock;
> >
> > +	/* Reclaim frees a single physical range starting at the descriptor. */
> > +	if (ocfs2_gd_is_discontig((struct ocfs2_group_desc *)group_bh->b_data))
> > +		goto out_group;
> > +
> >   	main_bm_inode = ocfs2_get_system_file_inode(osb,
> >   						    GLOBAL_BITMAP_SYSTEM_INODE,
> >   						    OCFS2_INVALID_SLOT);
>
> Anther issue:
> Sashiko reported 'Failed To Apply.' Please check what is blocking the patching job.
> - https://sashiko.dev/#/patchset/CAM6z%2B4KxoDQ6Jc4SPkT6LGwanNbOgw5dRGrFGrvxbhrbh2iy7w%40mail.gmail.com
>
> Thanks,
> Heming
