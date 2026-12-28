Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.160.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1798455403;
	b=vXdkGG6CdVqVprBd9bTnKJ3jjJ597FTFSfs5AY4kX5dJtTvwnUNtfPtA0V7h8ZaEpLBA
	 NAn5V+C3clGkKc2CnW+hI1dpitWi0R/KgFAngbwL+19gW50icqfclwffDDLeqgmoRpiZX
	 BwiSYe6RxNFHIBtp+I6TxJ8XxlX2PWO3Ui5BKu42BMQgItYcjXH6inKNSaEmBgooHyCJi
	 DyIKMrLw+DOKo7oWrHzaEgOgWAN33XBrU1imkCv0OMjQ36SQaXtuOsPJN9fnvJ/vayonn
	 yt7dK8jNS+c5Nm+VJeVhafEoiXdPBxIZs8nAiPap6w4ix0dixl7VDgB4gO9t63d06eg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798455403;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=x21WjGoKB667O3y4eioFA+NVG88PLmjT0wfGdiowIes=;
	b=MjaPNV1j7yjHPSMF7IHctc++m+u+9nAQE0XSbR68LnNjfsVAnV9S3kYOckOAW8ujzWaj
	 UgUm/BAkCCPFN4+FcIDrcLFH/79k5sxxLJYrzbHqVcP/eS5HALgG/0mIEpYyx8N0nvWd1
	 fiX80YPn3+rCCe/x/nqCJIg8OKct4l/XDFqwWdZBF/Ilp7X6UogM+XcOpdhyD9RaJU1/3
	 e+OWjUQkxMRJuTRYsTrwRwoMe3Hoh9Gln1zBOeHJcIpONqYfMuhbuLFiz0LFOHHT9dFJB
	 Vvtj7gdt5A4fiInenNX9sHovF7gV8/8kquITbaw52+3Lnt19v6wFquvrnO+/OY0KYOw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OaP1EQjn;
	arc=fail smtp.remote-ip=209.85.160.172
Received: from mail-qt1-f172.google.com (mail-qt1-f172.google.com [209.85.160.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1D28606A69E
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 10:56:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1D28606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OaP1EQjn
Received: by mail-qt1-f172.google.com with SMTP id d75a77b69052e-56076c6532dso58219891cf.0
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 02:56:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798455402; cv=none;
        d=google.com; s=arc-20260327;
        b=Ml6IvSyEAQ6vEjudnvPZiEHmRd4kkSy/CqMZdv0KR/Ze8sIst/1F1ZnJ5p4DdJAf/G
         6xYJ0PPGwqFRfhlU6XulVSZ+3GNSmGNCEqT8v2ITHm1BAtMpU0KnhWNgR1oWz4HDch1k
         Zs5tNH78MzNrUy0vpUIgkAUSH1L658Sg014HEzNZvyeaPmwd6om8vz36YyUnSPVhT0Ek
         gNfBcmv5mhdDF3cJZTW0O2UwdJwmgYN2te087VKKRiIXTXz5SOi0bScQrVAuzeZGaH4L
         JtZKNy3RVzfJRdMdlfM/+76MtBcF4iDNM6C94vgYt/SGTBXm2DsNa7WKbZVJyMHf5cWY
         jDsw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=x21WjGoKB667O3y4eioFA+NVG88PLmjT0wfGdiowIes=;
        fh=dJQEqoJmkANeVvrKwhdqLUHzF2KyWET9Y9GZYIk05bM=;
        b=sI5m+oBIE7ZjC8m/bet5CsxWakEvUkH//QdCA8LwGQEDO3Wpp+I/BxZOtOOR24V8vI
         CuXrKZ3VqIsXcj8KLM4umiVkGXU20u5rXuTmeu/XZSNdPc8mH98ZarXkFlCMWPwJgfZV
         9RJGxmA1kpXPwKOY073bY9iGIw4IIjFRNeawNE7r3XCyKfjawfjZcAfGSrhmUVz+0L1z
         P5/Zs+kbalsaXICQckU/MSJwJUyp28Y08oT6uwNz3208scChaILyTUQkfsgy+9kyGP+S
         m61FOzJ1rAL3IDPaqHIFC2SUnRyqeHrw/1gvLIeo5Ho3rKiSios4r7XW5HkLRFWbqc/R
         lS7g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798455402; x=1799060202; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=x21WjGoKB667O3y4eioFA+NVG88PLmjT0wfGdiowIes=;
        b=OaP1EQjnqzI1uIIdGtkeJlmJ9xNigsYNZn8IEnnN1Q2i/ycWX25ge0FbG9OFHaD54C
         Ivmxw+kLv2d7JpP7Iupr/US0dMVv15oQEZJm0N+qIxwO/ev8inluHPxSTDnqg53rwjY4
         NvixsnA55gtwYGrAfb54rqde2Mo8la6OwQ6M4XjL0X40qKFkifuWi/6AU+yq0IKWhfd1
         ftOpmKzeBoX1eIjw0ReRv3gPhmeaul8F4/6WKLIQWx3WEZKYRzVhSF/xf7fUFnxltbQD
         0f6nSa6dFn24GBW9FFNBe2bx61RULLBDg9jIMPRODmWLJPIp2wgGb264HMuYsmk59vvV
         uk5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798455402; x=1799060202;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x21WjGoKB667O3y4eioFA+NVG88PLmjT0wfGdiowIes=;
        b=bFX+bRFUqwKqiCAlliQRDvBftW0yRmVoFrpk0XBYkB4auFf3/KB3LhN12SVN6HevAe
         HVaBW2jUgLBzVByLepLwnWg2lXBPnMokVUKcSHUO8g+bsYqDiXZ4q+YdfNdDWb+b41A7
         KvHcWPjM+/FdxKBZwkuFIIHSngSuTiUDqZTn69hmU1WOVajp0g5jOY1lW1/SU45ROz1U
         0hLyoE8lOz2YV1kr/U3H6lQm66YW0ZdNple5xBAqIHCNxGMF2/whw2isFfjZAkz/wpRm
         JHtkrUxJfYK3np6nKAxvOBx0un/fhgxjc7AvZRSnnWl7u6qyxXF6j4eO3xzEVUHBS4aK
         /y8Q==
X-Forwarded-Encrypted: i=1; AL+hErFC461c75HAaYMO8p4vFxL2BlV/VUdzKuypPsn4OjRZVkzi4eF89CPBursPTRlk6Ar+ls7PXFQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uELRbH2GCsoAbZzvRirUDWHagLDeZc9LQS3APGeDmVEZZ5teYte
	QSdEji0WGqJqwdscXlvuXIYYd65XRs8NudKZf5lQVjxTVOggcAFgwXFdRVzik1QLW3wDKknDdhB
	98dsRJA0EVV6ikjUmCu9k/4PX/Yscw0k=
X-Gm-Gg: AZFdTZf9r45xOW3Byz9q2mNyg71X3s696mVq2lO/0dJhE8ZQG7lohRudza9v8GxPnzm
	uwDmstOtQHFNK2jjbfVQ3bLqyt0vxr/C8nGoaqI60SoWHhTCRzRvhkyc8vc+rzWp5Cp44ZIiSAC
	DW3e2dQ6lWgtXdgatIinbu44fnzVIJaLZekYEvb7nCBghmis0aV4qwQfcu0/FWtLdzz8DIVSKOD
	WyVe6+zHz5c+oLAR2zqluqClrLr6fhytRgJPyO+bynonpJsbh+BV6F8molDv7UvgS7xyc/1iIHS
	4EMbjxNf8/oHW7LbUgMtX2DR5yKEj2g6YiJm8c4bBO/Vv/c8ij8oA+a6JmpCkk4RgGu4vtN4sRE
	DLScCPaYm5E+5CeclmTGMabL0GE4bFNQ0l4O0P632y/e1OM/mpjpbf+Ewtw==
X-Received: by 2002:ac8:5716:0:b0:560:7b86:143b with SMTP id
 d75a77b69052e-5608f50efdamr342358711cf.52.1798455401530; Mon, 28 Dec 2026
 02:56:41 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261227101045.1829312-1-r772577952@gmail.com> <de2097c7-69e7-4b65-985a-f53c3cd4b717@kernel.org>
In-Reply-To: <de2097c7-69e7-4b65-985a-f53c3cd4b717@kernel.org>
From: Jiaming Zhang <r772577952@gmail.com>
Date: Mon, 28 Dec 2026 18:56:05 +0800
X-Gm-Features: Aa3M54rskyF871Zupuyk93u7EBHCwzHTPSb7evhsJEIpdolTr6yQgoGPj2PxSEU
Message-ID: <CANypQFZ2WczGyZ8PGO468zjLqOw_wJqBm9o1GHxWkbCPs0Q3ZQ@mail.gmail.com>
Subject: Re: [PATCH] mm: annotate data race on compound_info in folio_flags helpers
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org, 
	"Matthew Wilcox (Oracle)" <willy@infradead.org>, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

David Hildenbrand (Arm) <david@kernel.org> =E4=BA=8E2026=E5=B9=B412=E6=9C=
=8828=E6=97=A5=E5=91=A8=E4=B8=80 18:42=E5=86=99=E9=81=93=EF=BC=9A
>
> On 12/27/26 11:10, Jiaming Zhang wrote:
> > When CONFIG_DEBUG_VM_PGFLAGS is enabled, const_folio_flags() and
> > folio_flags() verify that callers did not pass a tail page by reading
> > the low bit of page->compound_info:
> >
> >       VM_BUG_ON_PGFLAGS(page->compound_info & 1, page);
> >
> > In struct page, compound_info shares the same union word with
> > folio->lru.next.  Memory reclaim and LRU helpers such as
> > lru_gen_del_folio(), shrink_folio_list(), and move_folios_to_lru()
> > update folio->lru.next via list_del() and list_add().
> >
> > Other threads holding a folio reference or lock may access folio flags
> > without holding lruvec->lru_lock.  They call const_folio_flags() or
> > folio_flags() and read page->compound_info without synchronization
> > against concurrent LRU list updates.
> >
> > For every valid non-tail folio, bit 0 of that word stays clear.  This
> > race cannot trigger a false assertion or corrupt memory, but the
> > unmarked read causes many KCSAN data-race reports.
> >
> > Annotate the page->compound_info reads in const_folio_flags() and
> > folio_flags() with data_race() to silence KCSAN reports caused by
> > list_del() or list_add().
> >
> > Fixes: 4de22b2a6a74 ("mm: open-code PageTail in folio_flags() and const=
_folio_flags()")
> > Cc: stable@vger.kernel.org
>
> Stable, really? :) I don't think so.
>
> Note that we are in the holiday season, so non-urgent submissions will be=
 ignored:
>
> https://lore.kernel.org/r/78c81b25-b867-4825-babe-329090390415@kernel.org
>
> Best to follow-up after 7.5-rc1.

Sorry for the noise.  I will drop Cc stable and send v2 patch after 7.5-rc1=
.

Happy holidays! :)

Best regards,
Jiaming Zhang
