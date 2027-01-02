Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798887548;
	b=UxBW0z7fNYonqfU/9gPZyy0G4zClzHrkgwZVOxk0buyDNItISfoRsjU4Bvanjq8U7Pxl
	 fv1sW5XHKKVxVJZq0dQBr2Say6U0TNeqe4jvfbEkndZ0g9gTNfn8CR7bNxa4Cv1Rh2U6q
	 Z+y8e8gn7KEGM5ZA5+g6RpqPX7OTcRJsvvGGi9OqU99kHGFFw+A5MpCsossaoH4SjaInu
	 m1UdfhLxspxlcA94lgVeVzIWAIHKBpc5fpY1Mng+GVu9sJ1K4OtawxL+SllZINW0vxM8e
	 VRlLoZa5U6hOMl1dRLRVaDIi60MWRqZQaWVrQH5JcUaWFVOr6jQttOgdtGs6S8AY/Cw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798887548;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=3uoELPGlnnl/huO71GjQuYAAmvHPNwJOCXxJk3mb0A8=;
	b=3aBoQ2mozfteeWGSUyGtPMaTLkiB29V0awncPr6B7l2gDlWLWcrRGSsLNwY4pB7l6Tmo
	 Xq0Cj12h+dGmwXdAr4CbxJwaGaLz/D8ei+tEtgayVTXlCQfzB4I9B+pzTWRwS+H983fVS
	 ahu3J0SfZOXhOi4UrhuHLDGh9H0gDC8sRFVYJxH9UC/KskfvUAWHZ4F/tyvrFaRlg/B00
	 x7HASIq+CB3JcpcQChsNsDnmku0OtnkMXg+UoAF+HNvyCNl+P9bu5XotTYH0kJWSodgJJ
	 hmWkZY9kZsK5apC7Tue7fW/MdsmLt1QDu+8Mrt+QlJ+OSXwdlkapm3B/QtQ04ARjPVw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=haV41ou2;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b="PYXD/Wi7";
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A092606A31F
	for <stable@vger.kernel.org>; Sat,  2 Jan 2027 10:59:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A092606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=haV41ou2;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=PYXD/Wi7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798887547;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=3uoELPGlnnl/huO71GjQuYAAmvHPNwJOCXxJk3mb0A8=;
	b=haV41ou2nBqGensgJuHyh6NAnO12W9BhX9ANkpLt9GSwoolYAn7uddcPJBSyyIgBIo7KUY
	iYExjwfG/F78/TQsT69yjLnWMs34tbUJEWQUpHSsWv91dwPavgGvtgMJFfbRDdiRiyigZ1
	M37wKaoiqCdGRF996Tw1Gioxww2nblU=
Received: from mail-lj1-f198.google.com (mail-lj1-f198.google.com
 [209.85.208.198]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-657-qGqxWqtaPbS-GbRGlvEOoQ-1; Sat, 2 Jan 2027 10:59:05 +0000
X-MC-Unique: qGqxWqtaPbS-GbRGlvEOoQ-1
X-Mimecast-MFC-AGG-ID: qGqxWqtaPbS-GbRGlvEOoQ_1798887544
Received: by mail-lj1-f198.google.com with SMTP id 38308e7fff4ca-3c3173d28bfso34750831fa.0
        for <stable@vger.kernel.org>; Sat, 02 Jan 2027 02:59:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798887544; cv=none;
        d=google.com; s=arc-20260327;
        b=ZwK7JO+9vmoKb6MMt/zvop6NSjJwfbHaGlX1DF94MnDaWo9sT0DbU1TRUPvNvEZwdj
         /nlw0st2lBvbjnOFkIEQtmcyCIZINfKlHXXq6jcFa0UosYstuaZAxF3l3XJ8fLYPdUAF
         NI0eZ1vQCVKLaNhhx9l6yqwmHo+DJLPwwyWjGc34t1yJxtehKuLM9DzjNYDczfvfzIF0
         brV3TMrje1nv4gtFgam+lnLBUIw1y096ALCtn3zCU7yane/alH9KmkWTm6aK7xOt/dEG
         sr8OHnKBTKLXTKnwZA17YCjKxme/vipLw2l+mKFr/OsUep01BS009xjq0NBGdp131+dA
         ImcA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=3uoELPGlnnl/huO71GjQuYAAmvHPNwJOCXxJk3mb0A8=;
        fh=cE/yrHd30vAfFeL5yoc+WZmhc3cLCNW09cP/aV/3mpc=;
        b=kGShLonUpHLO3WaeJ9TLn76WV1E8xS8qEvyrb3Mxp6GrgNFXaDdeW67hXnC8DqHB7k
         pfH2ZkGTl+zzW6ha3UwMMOZN9emCfKnzCHbJ0zBeehVpT8+DF0OAX5BdE18m9sN+S1+S
         02sGLXZRF6IHnrJRhGxGXPOy2S7Ndzln6F27dwAX7LoRkOiR9dCTc5aYnOe7CyYg3pDe
         0fbmVR8WXTFa5jMjOamEx2GC0c3UfBvGh4oJub/jZA17p2VQlwQTD0lLVkaYfNg29JnX
         aZb76SdA+QjQ1SSKbSvNYUoUsjOJzOdAKG+w60dd9LdVloT+1e3XfWLq5M2ixiKrSYj5
         HWig==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1798887544; x=1799492344; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3uoELPGlnnl/huO71GjQuYAAmvHPNwJOCXxJk3mb0A8=;
        b=PYXD/Wi7EMalOZgNJRS/HOJ6EC+W4CYMts26LeG3riRDrOpo6g7rKrSNx/lY6FIYJS
         hQaMbB9XBgefO9BHzUA2iziWW0oMixmZyh7PuF/tC3ZWAtJvrZYVLSEGqXEHHpSgACVZ
         WpnyqxSyQ5byDZ6SRyxFmTNgYBaat/h7Hl+OX/qT14K7N0soAAEo/spi10xfcotvZORu
         nAWezbBO1eWXxLgI+pZdim6GBauQZw0k3XVkOyjHTPuqMj0nBqVMkiin/SBIoH5L9mt8
         cZyuyw3DwwfAbOeVUnt45bG5Qg/EY0EedpCR4jerN6tLxsEwQ7zHQlDHOoUVscuxgEnp
         x3hA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798887544; x=1799492344;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=3uoELPGlnnl/huO71GjQuYAAmvHPNwJOCXxJk3mb0A8=;
        b=DR6Sa9reRy4RU9kBJQJO6hoVwlBvIy0qxBKEPEB+PQiJkrugfQYx38+iQdyG+kIj2v
         FMkljXWmY6hc54dR2yBtvtrgcVt3KUEWrptyAkyQNtO+nb6GIZjqHBVgdHBdiHjiKOJW
         HQhTkvn8G8rCO9yP0K5lrvDadZ/GpanMMtpbFB37M9ggbF712ldCcpfV02S8m0Qj43th
         Ed5UbyqTU1eSxaU1Lz2XB1wfQmB5GPbrH+lcCKV+pOIp5V0S+XMv1ey8W4m1yJml1ct+
         f0RCKQR4oD4QbER8k8bY3DpR4de2jrusRVdKZ/BBigYAfTVwqmpVQvZbU/rff8bvyZSR
         89cw==
X-Forwarded-Encrypted: i=1; AL+hErHHW/mJdmuz0A7AerjlMLf2eErs/gzdRgVXjGTzVQ463cV6zkEOkNipKxVsQlT/ylNUkQhKN2w=@vger.kernel.org
X-Gm-Message-State: AB4q+uGYoHa2XjiEWzjDG51Zeh8IEKl4Yd9NdxoCYkG+TlUXr8bWF5jC
	5ZJUS8+uhg1D+TOuqHXic68nmMrLoUIJqvuVJLSl94LjT1SQFmYdlO1ZjdRSKh+CNo4OHUZLSdB
	OQCfP1ktPvOm3mHRlHY+xI9GViGLpD3Ee7UMjUn7jvkzYpNRX36nAl5FECO+MxQXpWqB9Yc1tS8
	48XijVuycbWfzXvfeB3ZzCoCOTKwXYUSmH
X-Gm-Gg: AZFdTZeTDLPogDJnyQZUjbjn/jwIRtijh2QSL86ykpXDCx/HL8vDP3qmzEbYUJqTVnG
	21pjbieftCyBm9y5qSjeyO8FcIJvNOnYSn3r4V0Y142T3oyeiZZOXI3uy+Y1Ez6Q8mZ9phtHVy6
	kHO0XHDN8A2EGk8Dq9Sx2ZWr1FajkB2hCO2xOKS3aX9fXHQLNRcdqU0PFg4XeuBp5ndNf63DQKh
	pfZS/KO+gxmIJ2NtvaE1k8rLqGXOXY05YTx4SwZZ28lN0kP3mmiT8ePmbCswhH0uo2Nw4FfxpY6
	EZkEhuVawnXoKuJA
X-Received: by 2002:a05:6512:1103:b0:5c3:ab61:26e8 with SMTP id 2adb3069b0e04-5c5a3ae5d0emr7851845e87.6.1798887544130;
        Sat, 02 Jan 2027 02:59:04 -0800 (PST)
X-Received: by 2002:a05:6512:1103:b0:5c3:ab61:26e8 with SMTP id
 2adb3069b0e04-5c5a3ae5d0emr7851843e87.6.1798887543743; Sat, 02 Jan 2027
 02:59:03 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261230075606.274038-1-xyangxi5@gmail.com>
In-Reply-To: <20261230075606.274038-1-xyangxi5@gmail.com>
From: Andreas Gruenbacher <agruenba@redhat.com>
Date: Sat, 2 Jan 2027 11:58:52 +0100
X-Gm-Features: Aa3M54ptVsS3ypZ64RlZo6bwfW-shS9VaE3UrO-dpouqCpTDV3pGH-E2x_pqhRA
Message-ID: <CAHc6FU7Cij8mbzC2aUbT7Ub9-oSXSf+sVFXL-p42JvcS8HZ-tQ@mail.gmail.com>
Subject: Re: [PATCH] gfs2: Fix double put in the glockfd iterator
To: Yangxi Xiang <xyangxi5@gmail.com>
Cc: gfs2@lists.linux.dev, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Wed, 30 Dec 2026 at 08:56, Yangxi Xiang <xyangxi5@gmail.com> wrote:
> seq_read_iter() can stop filling its buffer with the glockfd iterator
> already pointing at the next file. gfs2_glockfd_seq_stop() drops the
> file and task references but leaves both pointers in the iterator.
>
> On a subsequent read, gfs2_glockfd_seq_start() returns NULL for a
> nonzero position. seq_read_iter() still calls ->stop(), dropping
> the same references a second time. This can lead to a use-after-free.
>
> Clear i->file and i->task after dropping their references.
>
> Fixes: 4480c27ca3ea ("gfs2: Add glockfd debugfs file")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yangxi Xiang <xyangxi5@gmail.com>
> ---
>  fs/gfs2/glock.c | 8 ++++++--
>  1 file changed, 6 insertions(+), 2 deletions(-)
>
> diff --git a/fs/gfs2/glock.c b/fs/gfs2/glock.c
> index 21b71fe286b7..44bd37c5be8c 100644
> --- a/fs/gfs2/glock.c
> +++ b/fs/gfs2/glock.c
> @@ -2575,10 +2575,14 @@ static void gfs2_glockfd_seq_stop(struct seq_file *seq, void *iter_ptr)
>  {
>         struct gfs2_glockfd_iter *i = seq->private;
>
> -       if (i->file)
> +       if (i->file) {
>                 fput(i->file);
> -       if (i->task)
> +               i->file = NULL;
> +       }
> +       if (i->task) {
>                 put_task_struct(i->task);
> +               i->task = NULL;
> +       }
>  }
>
>  static void gfs2_glockfd_seq_show_flock(struct seq_file *seq,
> --
> 2.34.1
>

Applied, thanks.

Andreas
