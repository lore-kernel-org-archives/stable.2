Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796862924;
	b=KudLjpBJzqFsStya8pWPLT2/4S+3kERDq+ziZovVsK9H46msjwIGbgfGR7IwHY2ACct0
	 5Lo2kyzhBVzFbSJ6uFRikKsWKcs28KBj0JxSutzFhW89o7JrKxGCsV6hwDgGMm7Vng3fH
	 AEZM9iXI++IjLHb6oYbuSAOc/v81oNL0tdY/Zo19RP8qZLXFMRIUTK0RmyhfX8cbjAl7v
	 1Rh3dfcaYOLnBP7AAVUIx84bCnMXjcK053+FuMklbPvOGk2C9X4a/9K3ZnT8tXlQ9xtlM
	 3OxLN77KOvfgSp9RORiCpGa8atk5BDXl4eyGl45J/Yq88sSFc8u3ptTBySFEWgHjiFQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796862924;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Vln8N5kjUH+m3Xmk083jaqAEkaVWRbmLn2BSulmFcOM=;
	b=0aQ1LroaTK05d6H3zN7sX31ATY49B/PkigAbI7/rvc4td5TlNrMwKkqFnBM9XQJSUGg8
	 DE6562N3C1huyd8ziWJK9lDx9caJa3BPkc0BIzcI5Z/XUnP99+anLjhW2EnUsQ9XAkUOu
	 zrgUFPthmDGj9Vlm7CFyFwxmPmldrX2zbkCzJ7f3G4W9JR/NfoqcJUR/A8FPeLUUtSBmI
	 wglT1F67O4HasneyCZEV0AXBXMCGVtVA9jTLdBTP1ko6ZpdIcFAhIUsSShRP28D+5wibL
	 FTat/9pO5EZT0UdNapqzFx66ijP9qeLyaXxAhgB4w37U3XR9YGUepBH8XhvMMyHD7Iw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fNTFKTx0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06971606A31D
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 00:35:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06971606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fNTFKTx0
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-48e3b22e971so854687f8f.0
        for <stable@vger.kernel.org>; Wed, 09 Dec 2026 16:35:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796862922; cv=none;
        d=google.com; s=arc-20260327;
        b=HnFVs/Xz6mjIJ4ZVwi6GGn/doog1UicOd1NEa6vqWU6noZgek7pC1QIQhTg/ty0ryv
         XaDDBVOJywu70SVOmmGY7aQvXZN3e1Z2OYXWDZNg3RyzojvMPwc1lgKVqLnwIePh+qb3
         9udU0e+egVajo29ryR/wTP7oR+7N5m3ynNi97exzv8WyzWfjsrMmv5o4TShHf+eTjmGe
         mQsD9rU36KFoajB8OZXEIDmNJ7W0GZpVsS1wt7vj6uTnkYj7kHQmWVVyXmXqDMLTBAVf
         jTwrL89VYfZ49hg/QHMUVFUgaSHD91yn+zPOezVKHlzAzmIa4CnJf9iUD2G2rXQHEdSM
         I+Ew==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Vln8N5kjUH+m3Xmk083jaqAEkaVWRbmLn2BSulmFcOM=;
        fh=igY8yzabFLR4leyr/aEhMo2pRfUt9SOq8ILrQjVtdaM=;
        b=P8AypUtpEmXQU1gertA/Z9YmSFv2K78Mr59XyQHEoBmbKMUW8oK5E9tv1A9bkRUDZN
         TEv8/hW72zFeGvHYRxQpZ8NYjZXzRNm2zBifR3IYLr4s1fyZeT325kEk0Xg2kPGLVhv3
         wvW9Z9w7JsGJ2iX43bLs8gN1CRmcs0d1MnORSagzecCpIwDWXlz3bfipZflOFb88BveE
         6k4HHWu4rfcVGTmwwxJZu+COFuJD/x7QblhEdDIVvX+IjEOyHJRtIJ5heLMNp6NFucAG
         4t2Z6Rx8nM5OHgHSjSa+FEiuC/8PW4INYpamzLhyZBlyGMPj3/P4nFH58yK5vwwwX3el
         5SLA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796862922; x=1797467722; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Vln8N5kjUH+m3Xmk083jaqAEkaVWRbmLn2BSulmFcOM=;
        b=fNTFKTx0mszo7xLs81ShsbJkyG5QfXqxjQf6WbicEpK7BOEm55xeReU+GI0zFq0fJE
         QC/bVaHeLR3wR4V4TZ05B28kDn9Q+4Krrqn7f5vXDbkRF1P1+9Af/FnDfjpSJLqxvl/a
         hDzI/xl7xM16J/LfqTlLOVMEaZuUmL4Ba8zPMVlQ+UWsKGmorzM7/iSDuchiotOcZaH0
         ppYO9waDEX6IfxlCQbrBJIjp8nQPvlIrA8716B6O7NosJcEhGJVcjEAbg8EMp60wTfls
         I3VDrtDs9mD2TRyI82WlIzdfk3CGSnXNZhF/xN1pl5uVYeVSPl1CTmrzm+szid5VW/EP
         6uAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796862922; x=1797467722;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Vln8N5kjUH+m3Xmk083jaqAEkaVWRbmLn2BSulmFcOM=;
        b=qBo0TX4gguyvvMPTFWqogSANQ5j0WCoiTfwhxFYWz4EfL6MSDSDaNtuMR5hU0dXYmG
         gpasJxQ21uqfJo8UfMuAUjhp6Y7dn62c8q//xTUODq8EiFEdXyik/8Dvm86rpmGtLo1Q
         QOF6CGENSIA6doH6mvuD7UwnytTkZuAsvrcBoWZRPfUh+Aj3SSaCzUuNDgBckLjd+8zS
         ZEJYOcjXxLvE4EwtXbjI6u3w6Mr5Ru9ULEnyMD/SPOSKJcIL/c0AY0fVrw6ozNx+6sR6
         44ipN51yucdFSEpEb7Y/nbEaGVwbfwoLVSl9nQci4d5HXEam0pQSowTqpmTD7hEmKBjf
         WwNA==
X-Forwarded-Encrypted: i=1; AL+hErEAHAU+v7+yTtAR0uvimPLUvXzQ0ktJG/X6tPER8MmttBVprzJrepeVaJKpAcaDzgHcsvwB4fQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uE0IV+l5q8JlZLhXg9v05Z3VDaI3/y/e+iybElWPBHBf72SYy9W
	d3tZdKd/KQhFofnwfPHfpP2BqIpR79TsfZesdcTKiSxVKl1JN78Jt2yhIaVVNsRQVrJlbpwvBPq
	meFP6aZNQo/7cdDaPAq51h93mjGogIsE=
X-Gm-Gg: AZFdTZcvJnkGo+z0VTk34Ay/Gg8vNN1VDeW6nBfomPEJqszf+hLFzEwwaIx6jlv0bp+
	dfU0eSEM9l+H06rGhF4IsNveKYb7r7gEhQPaiCH9in5wFGj97M01Ng0oLsXQWMO03gZVEXi5Z+K
	f+koOpH1/eDwYodOjLxZJ+xJ4ktaU2+J8c9N5jLmycUsUsrJhNXoVUaOvzPF4uu5quWFAMJqOXC
	5CPtdoV3G7YSbhVIHi43meN/gl75+zd9i/BYzVZIrIN+oO7PWQ0RllFaeHF0+xFLH5RS2gQpgCk
	0gNQpP4myAsM/MeaJlCckDpwzLZyIzId7oCw9GLoSq6SxQbBFkaDX4i8NeSg7XS/8FsHu9T9Wa0
	iEbZvMK2hO28WGYr9vViAEY8BlnWSf0RBS3sD9cDCWZatecQHONjX415m8nZHwbNfn7qssxSDd1
	USCAw6qPZyUaIH4bt5086LpVh/Xsj10SzrQmKPIObBGXrXT5JZRVlV
X-Received: by 2002:a05:6000:238a:b0:4ba:e268:831a with SMTP id
 ffacd0b85a97d-4e040bf7578mr8100648f8f.6.1796862922323; Wed, 09 Dec 2026
 16:35:22 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209194716.661271-1-yosry@kernel.org> <CAKEwX=PTbwv=FKpK9PtWvez+YVnyeMN+xKyL9dxse4dQUx-ohA@mail.gmail.com>
 <CAO9r8zNU4MUPqzn4nGMmFaTTR=DuX01_yQwQX2q=-5SAf3L2pg@mail.gmail.com>
In-Reply-To: <CAO9r8zNU4MUPqzn4nGMmFaTTR=DuX01_yQwQX2q=-5SAf3L2pg@mail.gmail.com>
From: Nhat Pham <nphamcs@gmail.com>
Date: Thu, 10 Dec 2026 07:35:10 +0700
X-Gm-Features: Aa3M54pzTvDZJPxXreY3L3wZdIjWPx2t1S5ckn1y_Kjq95B_ELUZ-oX2zJ1pvCk
Message-ID: <CAKEwX=PujKxAp82gAzpus5hPiuk9oDB74PMCRVHPNgmsjiN3AQ@mail.gmail.com>
Subject: Re: [PATCH] mm: zswap: avoid OOM kills during zswap writeback
To: Yosry Ahmed <yosry@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	David Hildenbrand <david@kernel.org>, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org, Chris Mason <mason@kernel.org>, Alexandre Ghiti <alex@ghiti.fr>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 7:24=E2=80=AFAM Yosry Ahmed <yosry@kernel.org> wrot=
e:
>
> On Wed, Dec 9, 2026 at 4:06=E2=80=AFPM Nhat Pham <nphamcs@gmail.com> wrot=
e:
>
> I don't think it matters much. For memcg charging, PF_MEMALLOC is
> checked before __GFP_NORETRY anyway.
>
> In the page allocator, the only difference I can spot is this:
>
>           /* Caller is not willing to reclaim, we can't balance anything =
*/
>           if (!can_direct_reclaim) {
>                   /*
>                    * Reclaim/compaction cannot run, so defrag_mode's stra=
tegy
>                    * of enforcing ALLOC_NOFRAGMENT cannot be fulfilled. A=
llow
>                    * fallbacks rather than failing the allocation outrigh=
t.
>                    * Not for __GFP_NORETRY: those have a cheap lower orde=
r
>                    * fallback, so failing beats fragmenting.
>                    */
>                   if (defrag_mode && (alloc_flags & ALLOC_NOFRAGMENT) &&
>                       !(gfp_mask & __GFP_NORETRY) &&
>                       (gfp_mask & __GFP_KSWAPD_RECLAIM)) {
>                           alloc_flags &=3D ~ALLOC_NOFRAGMENT;
>                           goto retry;
>                   }
>                   goto nopage;
>           }
>
> Here, the difference would be that writeback allocations will no
> longer clear ALLOC_NOFRAGMENT in some cases and won't allow fallbacks.
> So if the memory is fragmented we'll prefer failing the zswap shrinker
> than fragmenting memory further (e.g. by falling back to a movable
> block). Practically, since the allocation has access to reserves, I
> don't think a fallback would actually be needed.

Neato - thanks for digging into memcg and page allocator code to double che=
ck :)

Acked-by: Nhat Pham <nphamcs@gmail.com>
