Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797605071;
	b=eExz7xRyYtEYxi+kPEsVZwvRXVZykWEd2bdn0SCcradIogw+pyauBoKtj0AxJqYSME6b
	 nU8lLwQfukWA+tO9E6BWbmeC9ug8gIVCbIQqR5mK65TyuuQPXFRkUV0nWYkEPnckz++nM
	 WJjDTQyRJkyGR7+BFxuu9EPDACWOr+goLhIhdtNvXz/7U9mLYXDmvsU2Pl61LMBwQVD6N
	 X34Ic/XhgGwc+naL38YBj2ONSyTLJ9rmcPMpQLsovIpMaBT3UrB+m5yi6u52oecaJmWdS
	 A6WQ4+n+g9QWuXBTnnEP4JfanLHMIr8AyPGrtcFflPHObDhLp95GneD6LXZJ/K68GqA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797605071;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=1UtB3yjp8OYW2qtZRFokadDA1N47B3RHJBBrJYSJq24=;
	b=LEuGmlCHeh5VONjIJ0hXMxOMXqZyCgknqoyd9wCKuvCWnr5QEpgJtls1BKtwkAtdzMUZ
	 GVm4FJpEvBl/pCyKTOsE5js6iNQDl0ZOSvEN2Ddy4EFV9vJV/94v4wU4U9zIPPKlJTMAn
	 SuhwO9iYlbzcd++FH9gtgnduKysOdUSkbB07Utl9ES4FCNY4O/9pomXVUSNalTocScaRG
	 xplqHRYo+YoZShNpa8AVTacUw7lsML4xIjGeQ/VFYzEizvY7ZFFeiE6cWobiJH59fNNhD
	 O806Rn8942VrSKIr9RCAo1ojs0UiMktWqJsf69uLP6t5iwNPnsGeMtwdmWrPpQvX0Xw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b="HZ/XHyrQ";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5482E606A32D
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 14:44:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5482E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=HZ/XHyrQ
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bc36889656so13376645e9.0
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 06:44:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797605070; cv=none;
        d=google.com; s=arc-20260327;
        b=kZ4cZiVwu+asj5q0AXvPOhukU+NxytOXGM9AWsjoxDWpZFQskYtgWBtYKVcBlpBxHp
         nVfNwf9QPYKgohr6QFQAVqznh65pRs9GbqxyN6jZrL8azU9cFQRLlJCqgVlx7qD4VOOW
         uvXh8Ux5rv1AwNHD+sRIB19Y21uU1Vyk4LC1ddoQFFwteEe2SrIHJd7WPYJ2xyvoTQBV
         SvaPc4WfNtjznzF3mRWQAduZFrrn0hQkhJjkqCJbt7xfwO0QRJlVymz+O2JhOcZViW9I
         I29EahhhSplZfinZDfnUFFQvCscuUN+SXDpwfpyI1eiQn5Z/wsDn4aNBh9RqDRiEVtE1
         VknA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=1UtB3yjp8OYW2qtZRFokadDA1N47B3RHJBBrJYSJq24=;
        fh=Au60vBw7zdUVVg2B4y4lInDYWWSdqdKJ8/6HPqba2cQ=;
        b=KyXOHeTYCWUKU319rif4b5rGSNYJk5DOe6/QlDWNyYKKTGLzbgmHfKq1PpdVrL6CzU
         TyOUbPakgPRnZQnmzYVV+LUmxQqMcNP3Zl1aOysAg9BTqk5IWzD3YMbxJzeNQ1SYOhg/
         WnNqsOk0dZ/cxfiM/0X0u6aUnDMZduc9F487F65FEIR4p/tvt7zYzads/1urrjLicn4r
         QKnav6c5htFwJl2wj2Qz4XjCke8IZOz+CN193OAAe40PF+w5UZuWW3XEyFsGQFcWOVvd
         Llqbd/+qlWGFQ3pIXJfRDrUqWZBTmBY6fdzyK3X9zbdjtlxEJA/sCP2dAT2hNGm49CH1
         8TCQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797605070; x=1798209870; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1UtB3yjp8OYW2qtZRFokadDA1N47B3RHJBBrJYSJq24=;
        b=HZ/XHyrQhM9zXrjV4Pk/1QjOCKbEEXcCUghlLFvRvIO4dOAvhZL3X4AYslxjBf/+Y6
         F6LwZiIFIKgJ1O53LwZ34M2lfAe/OcHgXBf5HuYjRQXfHOo6XJcIYQyb+QH5JrTbSWw/
         EYJ8ehnmQb4EerQabvknV6JfJ9JrRe3c4NubBZkcrWE9j8J0xtESSd/b5S4HkkaPzCBa
         kHjmIuwJkztqpr1l2MjlT0kYMetKcgdlDbyZ99TQBlJGp6vZTGWpX9lBRK9hDnuCUDzl
         ZQnBsdvsJFaDXIwWnfJ6U76GQPGGH0UcSqqtVRHNxsNjUXWlL554nvP39nTi1TBMJWqN
         p8Tw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797605070; x=1798209870;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=1UtB3yjp8OYW2qtZRFokadDA1N47B3RHJBBrJYSJq24=;
        b=j+Ub7IK7svWlTo82zr47KBzdv+OYQXC+cqQuMdkSZqfhuAVyzssemf806YlVCPEgQO
         io3Omgf7RHXcYLCL6MLVD7U6PiBlccyY955vol+HKve9ZBYNNyLDGlvbBdeV+vqQ9Nl3
         er4TDRNAbC7RfHBb5zUfV3lAWA8f6LzYNbhkk+2uBBFP8nqN0V0ElACanCgb9u/5Shmd
         ScEpw5cHzyV2WToAw9lH/SZjAIQI/sImXvUbDJHyIDno/L6lphF3hSFMoez6KrSc0aMO
         H5feXVgEkHY6V8p5d5T1RCL/ovn+vuHEQnUqYmM/UVDErTA2/Hek9pV/b9nBMxvST7YP
         T85g==
X-Gm-Message-State: AB4q+uHcRIbK9l5eBMhG7fozhCkWNdBr4JE/V6eHuc9JQTxdNdzOVT90
	mrjhz8QG6PAVoMDDAfdMqrI+2ocQUI67XeV4hzNUA/QtZz0J/4zaQsGlBIS1FopbJqBB6aeIVG7
	DeJizlaqsoAXnU30btnzOJKFKA3F2p/s+YJjs/lSKeQ==
X-Gm-Gg: AZFdTZcRdq6J4rE6iNl/hrNjTuOCKpNR9bUdDhl+WHTkm3ukN9NGMPsf3PYbatZ4XqE
	d/x3nBY6dfk+fX5GnVleJGKtZ5jSLvo7G6USZ/JD0DH91Ow3s+jp2Kd60K6ex+5DHlb1IgDMGgl
	FuoMwRvERbStE7zDbPREXVeDobnG46lNUXSNjvuzqMUTj5ZZbcSqe9h/AUz8H0FeIKorWdeb983
	H1ZSYf9CifRvPnxcpdhd/zqZZzPcl1YMZPKkiO2JYsNaz0RHQ3QZ+pXZDoqCRZzKSPjMj10w2X1
	r07IRW2pZMLln70Fy6pomGKNROYorQ6tyPi0G/IDLttDBjGycRIXiSVFGcIMxGBMfOUbxiP6r3n
	TOHR3WR4TA9TDV0V0S5KiVAHfdInivZZbWylcMqyV20yIrFmqQ37QhyT5REqLWum7w5uAZ/gC1y
	kitFnf4AeQhcBrPgtTrPo1u8E7tjQxydW+jQykk4BsFumfFM6hOfiBoEw=
X-Received: by 2002:a05:600c:a117:b0:4bd:a28c:1fa5 with SMTP id
 5b1f17b1804b1-4bda28c1ff1mr61921905e9.30.1797605069776; Fri, 18 Dec 2026
 06:44:29 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215161302.1310053-1-neelx@suse.com> <2026-12-17-1-daily-reply-0004@kernel.org>
In-Reply-To: <2026-12-17-1-daily-reply-0004@kernel.org>
From: Daniel Vacek <neelx@suse.com>
Date: Fri, 18 Dec 2026 15:44:18 +0100
X-Gm-Features: Aa3M54qRRaul43flYpfT5Hk9joMySnU6Bq7htXBfZyx2nNqIo-n74xVE6ZczTM0
Message-ID: <CAPjX3FfYGgEPUq_JKJ0HT1eP-=FWZZo3Ao3QzCb+JyQ4vtEGKA@mail.gmail.com>
Subject: Re: [PATCH 6.12.y] btrfs: fix a livelock in wait_for_commit() on PREEMPT_RT
To: Sasha Levin <sashal@kernel.org>
Cc: stable@vger.kernel.org, "Naulls, Peter" <PeterNaulls@eaton.com>, Qu Wenruo <wqu@suse.com>, 
	David Sterba <dsterba@suse.com>
Content-Type: text/plain; charset="UTF-8"

On Fri, 18 Dec 2026 at 13:53, Sasha Levin <sashal@kernel.org> wrote:
> > [PATCH 6.12.y] btrfs: fix a livelock in wait_for_commit() on PREEMPT_RT
>
> Queued for 6.12, thanks. I added the upstream commit line; the mails only
> carry the cherry-pick line.
>
> The 6.6 and 6.1 versions aren't right: both delete the
> spin_lock()/list_del_init(&cur_trans->list)/spin_unlock() block that
> follows the TRANS_STATE_COMPLETED transition in
> btrfs_commit_transaction(), but don't add it before
> "cur_trans->state = TRANS_STATE_COMPLETED" as upstream and the 6.12
> backport do. Committed transactions then never leave the list, and
> btrfs_put_transaction() hits BUG_ON(!list_empty(&transaction->list)).

Did I really do such a thing? I was resolving the merge conflict
manually; clearly, I wasn't thinking when I did so. Let me check...

> Could you send a v2 for 6.6 and 6.1, with a "commit <sha> upstream." line?

Sure. And sorry about that mess.

--nX

> --
> Thanks,
> Sasha
