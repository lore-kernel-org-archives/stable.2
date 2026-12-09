Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796835586;
	b=Ke6gePSGWNhAZlGXvbOPUHo+SY6tP/xmTL4Tc3eKnkwNs78E4YdMn9FOocA5a3ax4XvN
	 5VKiQtfyw+D74mafsGL5J1EgTGwXsVtqiJk1EvJfz50IVb4LmxNTMbBZITr1nNnXcWNva
	 z44yAIvPKSYaTIwztudG08SY5qfXzJhkYLCEZ3vduKZOZTujJ/sj8xTmy3MjWWXfkH/O4
	 ozbFyLSuKp7o2SHbZkrlMy9EWrXW8A7jkUeDTSViOo9Nj+GIeLQBJ9J46HoBPTx0Xrwwg
	 x02jzvZb6fKLxSI9YetAP14oYYlcXIhIeXS+Cuiloaz1lY5Qb+ErWWF7zABwzjSjFHA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796835586;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=EVsufkOOHvliabjABADCe90c8a04A9BKfgXwQw2WtUQ=;
	b=dv8VWoj1Ywij8IWZa0qVo8UAef9RcWHCt/sVQaocA0itZxYu9Bmvh/Sy4KDcGpOA2e52
	 dqKk/hh5w+xIJ+rn/1rEpqsQNFyn8xGnUYyI9RE3A1NHcPSp5ABcpYVcVNxGS18a5eaEa
	 FnajWEpxV0AcmwXv58rZdnSC9kwb4kjMN8pRG/XbsC720UIKt+sAxUS34FEa9bgho7AXz
	 eq+KbXvEHWsljZ8o5CmRLIc4uDIYpePConqNOodhUVX7ZBidTphjNXlApMSbg6Pqdx7Rr
	 C5Fqk+bO95avcEJwoRwYM520uthQNKZxlLYSFrg2OFcapx2334svNwVvqgOYa0Glx2w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="k0x6EWx/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38375606A32D
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 16:59:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38375606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=k0x6EWx/
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so1746788c88.1
        for <stable@vger.kernel.org>; Wed, 09 Dec 2026 08:59:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796835585; cv=none;
        d=google.com; s=arc-20260327;
        b=QO2cno+cedjJtPnXuDM5+gY8DLCJu2fqZKIp9IQjNCRoUg2LB54hEeDmoMmdzET2G0
         QzB+qVADRtQtmUMfZ5oJq5k14xZUEYPsxX987PcxKn0knnyOez3G5Viq/J9NUjKy+yC5
         y+s3q7ScBQvItV7GkJ0JrICsF1g10NfrpHtNiblAvzdVta2gbuQooCG/UUGcH0m33Ud+
         MeGhRHCF8XNNdZogmNMVZ1X281G1c6BfYa8zE4jLazBtxKLjLTXy9L9Va4eu6zJOzUeB
         ZV+5Qmc/Hqb7+hCCIcACamYSszjqIpsWOCVuKYycNc+/IhXvFN70ftaD9nV+2hUTU1+R
         SL/Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=EVsufkOOHvliabjABADCe90c8a04A9BKfgXwQw2WtUQ=;
        fh=18mbW06EtfJjJes6p/E9b8GHBbnbYXtETmymsUJOyKc=;
        b=C3007jENgl2KgwXQkSjhMc6hLrOuZtcA6XdcgAWntkL+ChXTE30eLPgbKXUfJsoMRm
         lOHe5He49TiyW1zWjLyP5H6KjFzf6o4IasftlRWtB/WM3BgVwkuJ11J8K1UcQZXe9nxK
         3yeECyO40Wz4gs1/4ThSPDy35fqpXse/3MeipX/bFO+30+wRI4O1QlHxY2IWXLge9QOo
         yNAvemZHVEEbJXk4342vPmgYtxkyiOcU0reyyoklaQdpz5E4QLNo0iAnxmLV9Gr4A/3Q
         58Nue7cx5SnF01YsmdN6WXejPQHHKBefW1LGkF/bWUHu6XhXQvvXnqdGUkeI0s2+lQ23
         0rJg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796835585; x=1797440385; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EVsufkOOHvliabjABADCe90c8a04A9BKfgXwQw2WtUQ=;
        b=k0x6EWx/a0v5uVdGAo3ORcR9BXIE5g92Cw4sDKFt1PNMYVCW7zaLbmivNyt99Z7ehW
         uJlq+hud5vQlW6k2jIH9FSiG7Q+hghysPhAqll9iC2gF7rsvGyZJe8W/88r3wR3vMDyO
         Y+wAuqF6rF8wjuH7Dh1HRvwoled636GGMRZWSJ2ncJTCqOGwe71tbnF6/xKAvCfB0Grh
         LrSUFUg7oSEXrXfT+AqbZXNhLn0RelMm9HNFFc9bRyeyvNiyKdcze+rVQ/PjVRDlxx6V
         uEIiu47QRec75HkAySCm9TLgrY2DuvRyEOmQUBFJNoznFQl608yO4uTv2iJgJtZIg8cb
         K7Dw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796835585; x=1797440385;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EVsufkOOHvliabjABADCe90c8a04A9BKfgXwQw2WtUQ=;
        b=FhqakS11RX9m6+DRTBM+KMjaCKNKWYnXcYG8TJusbD+pegE0Gm9qFRRai6GoMC0NhT
         1NjE4+flXCFpsCXf+qdvytr4RSoEkT3BOOI1Hd2aBn8FOE8D0t8aTYy9wgCzuNvNo2OB
         ffMN8465Np0VQaqM0dUCdfQCfyMl4zYOpxXhmWTf2vMALg4GjAyT/GLeFq3eAMPUQik2
         TbMUHnWdDQ2t9SrVLByov5nPFUCGm1FNgeIrBAeDw+IJaDzH02BERb3+uDceFXABgLCR
         5uezOq25ToAsQh5bCDCnyehSnn/kIh9j9RHYQDazopuU5jardA3YK+fGHRukccQ8NDG0
         0fmg==
X-Forwarded-Encrypted: i=1; AL+hErEIxpAY58FZE/6Kgs9ZDkp9BKAkCEgzSsVcCgQtORpmfH+s8b4Wq+ZSqp4OlclSKxHWZ91Cc4c=@vger.kernel.org
X-Gm-Message-State: APuU4Z+ifVGLB+/ewPcD0tUxBWLnQnyGHv8K6ALUB1cFazIyTHU8efOE
	91PYZGLUl/boBnHaH3Gf3tShF5kRY6zv5z7+KifAeyBNmeOC/NOatj6MWGrXrV3gJgwRPhaOX4z
	xaMW++UQCSMKiaWaNiC6IOn1i+0gkiGTgpKUxIWDz
X-Gm-Gg: AZFdTZdMTPkBo8uoamltYpg2ggc/bhIQ42dv61PqIUlCe9GqHFebHiLmn4CPQCTn1Cf
	Aqk/PIJv5/EhH0Sey1IcJrelKwGjdzWr1tcV7JZZhPvFH4L5KK4xWFaQfSrhYQ7XH8St49OwGFL
	HjUMe19NaW3mkZnckVdJibclU+1SVDDX1dD5d+UjUAcxE1+wF5OjLhAC7Rac0k0EF1Xl5fR3SCo
	nGQg4YZlCPSp6TQposBtzknoPxTYImZfvSxvTe7Gl1UjKg6GsvdJMAZzmxyAZADtvejhINy0AyW
	gQthL8OeC8ajp2jiG09tf9oWGP6MmSh4aUZu93pQ2eUrT2u4MuIUAOrLhqz/JoTWManf8HRIGGi
	gaBf/JS9lT+TG39YvsqXNnxwBgh3rvuiiwmBPMSrPMqhzb9eZnDRNltEkZmtD1k0ikisw1UBHEp
	kOez3T3CThmFWDq0bAatqxOpG2tMQz2ZuriYLl
X-Received: by 2002:a05:701a:ccd8:20b0:144:fa57:c617 with SMTP id
 a92af1059eb24-1b5fe888bc2mr2621244c88.34.1796835584307; Wed, 09 Dec 2026
 08:59:44 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203092728.157806-1-hao.ge@linux.dev> <20261203092728.157806-3-hao.ge@linux.dev>
In-Reply-To: <20261203092728.157806-3-hao.ge@linux.dev>
From: Alexander Potapenko <glider@google.com>
Date: Wed, 9 Dec 2026 17:59:07 +0100
X-Gm-Features: Aa3M54rLiUkN3zoX596FJKm4Fq0ErjgtMKEP60HnUg8Fk5OCFHP_zCxq1VNK51g
Message-ID: <CAG_fn=Xde25JscXTXTMjMAOKJySOtUFGYxeYJdhEtngq_Tax5g@mail.gmail.com>
Subject: Re: [PATCH v6 02/10] mm/kmsan: undo the shadow mapping when the
 origin mapping fails
To: Hao Ge <hao.ge@linux.dev>
Cc: Suren Baghdasaryan <surenb@google.com>, Uladzislau Rezki <urezki@gmail.com>, Dev Jain <dev.jain@arm.com>, 
	Andrew Morton <akpm@linux-foundation.org>, "David Hildenbrand (Arm)" <david@kernel.org>, 
	Madhavan Srinivasan <maddy@linux.ibm.com>, Michael Ellerman <mpe@ellerman.id.au>, 
	Nicholas Piggin <npiggin@gmail.com>, "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, 
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, Shrikanth Hegde <sshegde@linux.ibm.com>, 
	Marco Elver <elver@google.com>, Dmitry Vyukov <dvyukov@google.com>, Dennis Zhou <dennis@kernel.org>, 
	Tejun Heo <tj@kernel.org>, Christoph Lameter <cl@gentwo.org>, linuxppc-dev@lists.ozlabs.org, 
	kasan-dev@googlegroups.com, linux-mm@kvack.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 10:27=E2=80=AFAM Hao Ge <hao.ge@linux.dev> wrote:

Hi Hao,

To confirm Suren's reply on the v5 thread, skipping the metadata TLB
flush in kmsan_vunmap_range_noflush() on the lazy-purge path is
intentional. Vmalloc shadow/origin pages are permanent per-page
metadata (we do carve them out), and kmsan_vmap_pages_range_noflush()
flushes both metadata ranges at map time.
(FWIW, kmsan_ioremap_page_range() is missing a matching post-map TLB
flush when ioremap reuses a lazily freed vmalloc VA after a small
INVLPG purge; feel free to send a separate follow-up patch for that if
you'd like, no need to add it to this series.)

> kmsan_vmap_pages_range_noflush() first maps the shadow pages and then
> the origin pages. If the second mapping fails, the first one is left
> mapped, and the callers do not roll it back. The next vmap of the
> same metadata range hits the stale PTEs again and fails with a
> WARN_ON() and -EBUSY in vmap_pages_pte_range().
>
> Undo the shadow mapping on that error path and flush the cache and the
> TLB for the shadow range.  The mapping may still be cached even though
> nothing accessed it, and Documentation/core-api/cachetlb.rst requires
> the cache flush to happen before the page table change and the TLB
> flush after it.
>
> Fixes: 47ebd0310e89 ("mm: kmsan: handle alloc failures in kmsan_vmap_page=
s_range_noflush()")
> Cc: stable@vger.kernel.org

We need to consistently CC stable on all the dependencies.
I think it actually makes little sense for these patches, as KMSAN is
a debugging tool, but feel free to keep the CC.

> Suggested-by: Suren Baghdasaryan <surenb@google.com>
> Signed-off-by: Hao Ge <hao.ge@linux.dev>
With the stable tag sorted out:

Acked-by: Alexander Potapenko <glider@google.com>
