Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380681;
	b=S38HOTQqJGtAc/E8ddndHsTmeDZz0Rh8YQvzO8cnsn2XVBxbNhWHKjoTo7ptEl8+8JV+
	 j18ATZuadCd7q5EMNyVwF7Yje6TCEg6G8Y5n1BW/7cLG7/TvyjTAQrLzKrLwBzzDcjGFf
	 aLeRyXGk9TnTOL368iUgf8Yrwv+/qzB8TdCqVC/wTX45ENWOc7uvCkF/iXNLIxenLrjk8
	 UugJi4907if7tOquqgI6o1JEdQw2noDD2lnnuHPEISP57UUMB6RdrMw016AbOdeyBNPom
	 XBdb+W8Ufto2U6lt/ORVY8sA/P+MaMEzhHrYErB9k7szMankMnCM/P4voRJidqXmreA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380681;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=TYpzny5O/2Wg+6RlItAdRD4jM2Y8tH3y8Y7nT+v519Q=;
	b=SfBIn/HHOr5H6SoWXZuxwSLokf4T3Zo6GxTrT1/aerJad6QrNz92iWh/tUKhlzhr8FCm
	 S8EpSeaajn//7KnkUQFzVXZYk2rkcHw+Fr9rbET3v7Chq5y+Ln6LYUMUMMe58jCyPOLiD
	 yedbESSp2M+paRnLGmxYhhGr8B4GoeW4D3AMsrwHxSysd/f+56GtotW+ziervhgNO4Xfd
	 EPXtSQHLr/wMHxaqz1jG8WRP3djnv9i+d+Xr3NjDYozxWFcDRVhyd4/AESgeGKVA1DL+R
	 gM47Iq4+4/RFGLGTeu3XsFNiXNgVK1H8anyJqv2gRfsRkp5+yCrppkb2zj1CRvU2rJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iXBvuosI;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78219606A32C
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 10:38:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78219606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iXBvuosI
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bb666304fdso15883485e9.0
        for <stable@vger.kernel.org>; Fri, 04 Dec 2026 02:38:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796380680; x=1796985480; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TYpzny5O/2Wg+6RlItAdRD4jM2Y8tH3y8Y7nT+v519Q=;
        b=iXBvuosId6oSDwBWhrnnul58N3IFVe8RrwFE7DZHJB90jAwgJfe0WeBjLgt1vqNVWd
         vJofvJa3exxgXU8ISm1CzJuuSxhXOvVCtqpeOEYER5ak2FMAUUlJkb/IeBsU5fdtwE7y
         m97I6rtylWhfmdbK8ATj4NAW6/5CTSp1pfnwykrVBwscFekWMhQPcHtabyVQizLmQPRw
         zHMDgxMXf1GLowdUCp95oGo0TputKdFr99O7+Kz+UzjLuFnZfPYGF2tVfRyTWwFjanXt
         nH/qeqyn58fxZFFBYBt+Tn4oLkWXJtyqO7q5PpBL25DCvj6swXbZVHnNK4imS9dAuisE
         vSjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796380680; x=1796985480;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TYpzny5O/2Wg+6RlItAdRD4jM2Y8tH3y8Y7nT+v519Q=;
        b=tIw6jsn/ojKGREeO5qQn6uUAYuMFVE9LCqnXQu+OF9oVbL4HXnU3hPFjoXIstt6V2C
         6bdAptAJhhOeTE2CwcmyKeR7phW9Mg5EqVsgjVmj/4XmWa7/dqxPUWtBGLbC6SXLnkTq
         2s/TSQO5jIBMWthPR3HiEfoU26tucudU1Mmy3PJZw1DMW6r9QmxrvYSzhPGxeo1N6940
         wYIzpU6gaCRIWQ9yeHxauWvBrgLVBYVLOmhJEb23mS3q+ysSqR07We5hesKi1YM1db2G
         VBrDwRze5fQEQiNqXxhDMSSV5WeJA4UWuT0owic36lQ9oo/WCCAxCKER9BRL7J2xe2T6
         gOAA==
X-Forwarded-Encrypted: i=1; AL+hErG1s1THh6ue0DGrb/+H5WD8wut/hTF3n/P3KuW7t4kk0wB6kxwmrvOfngsVS/NB9fI9Epko2sU=@vger.kernel.org
X-Gm-Message-State: APuU4Z83acsOFAIe7/+ef94HfBfWMUz+7PzeWJCdpwqwC8w5oL2cZVbD
	bvnDrrdDpIZ9a/ofwxSBjA+DsMt1zEE7iljVDtUtIkmbX5HEZzNcOz5Q
X-Gm-Gg: AZFdTZeOi31TTakD9u1QHlB7kVXrqGl6F8hejJBEEZyJnBiQshrY75BGK1GIDZVGB21
	93PiFG5Go0H95MLRLYkD4MzFkVxJk7DgNZaHpXZqN6mqiz0jZqAkgwoBdHFK/d3aXQ5Y0t8DWyU
	GypJLGWWm+ZrMvem/olUj7kSnx73tiDQ2SbXk5NeQ11UQ4nwRm7xAVwrZgddu8XIUk4r3+q22Qi
	vFRNSOLaeHvF3fYze/yle7u6TW989NTID+7mUeWJA4Vu49Ms64ZPB4nsMccS4LiF/mVg04G1kBg
	J4dpoeHzNmTVtsz7LQIdL5c8jjMtUidsYiK4/4qZdOM868W9fRNsbmwXG9g0PDT98lCnwa1jtmF
	kxszKtdYf9/bBY2CWBWb6eozajgtpsmI0a1BMPSKCLAyc8ituiHe8lI7/2IT4cnisioCCBj/8VB
	xQiw1umrA7oEj4O1UpQio+etgqsktI+LeO6F5r9mTPgzrpOiTuYg+/rJFnS8+Gumn+xFyuqdchM
	HE4LmITJtkzde17MWiqeiw0CxCcYtbiWeInO5GlPshCh4smoIDh5QBuK+RfSGaZovsQWU6vY1iI
	CabxeKwbZnm83gTbrDrQ0mgEpNoFsTlZh8EHdh7M+U0rceUf2/LniOBIZEXdP+Su5A3ZObzmuU3
	CFQ==
X-Received: by 2002:a05:600c:3f10:b0:4a2:526b:d40f with SMTP id 5b1f17b1804b1-4bbeb60246fmr32423415e9.0.1796380679893;
        Fri, 04 Dec 2026 02:37:59 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17435d9e6sm4267071f8f.48.2026.12.04.02.37.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 02:37:59 -0800 (PST)
Message-ID: <18d128f6-de1a-49da-8545-f8c8ee6d5818@gmail.com>
Date: Fri, 4 Dec 2026 11:37:56 +0100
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
Subject: Re: [PATCH v2 07/35] mm/hugetlb: always mark new page cache folios
 migratable
To: "David Hildenbrand (Arm)" <david@kernel.org>,
 Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>, Hongfu Li <lihongfu@kylinos.cn>,
 Jinmeng Zhou <jinmengzhou22@gmail.com>, Mina Almasry
 <almasrymina@google.com>, Davidlohr Bueso <dave@stgolabs.net>,
 Naoya Horiguchi <nao.horiguchi@gmail.com>,
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>,
 Vivek Kasireddy <vivek.kasireddy@intel.com>, Mel Gorman <mgorman@suse.de>,
 Hugh Dickins <hughd@google.com>, Baolin Wang
 <baolin.wang@linux.alibaba.com>, Dave Airlie <airlied@redhat.com>,
 Jason Gunthorpe <jgg@ziepe.ca>, Andy Whitcroft <apw@canonical.com>,
 Roman Gushchin <roman.gushchin@linux.dev>, Barry Song <baohua@kernel.org>,
 Andrea Arcangeli <aarcange@redhat.com>, Lorenzo Stoakes <ljs@kernel.org>,
 Suren Baghdasaryan <surenb@google.com>, Shakeel Butt
 <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>,
 Jann Horn <jannh@google.com>, Guillaume Morin <guillaume@morinfr.org>,
 Yang Shi <shy828301@gmail.com>, James Houghton <jthoughton@google.com>,
 Rik van Riel <riel@surriel.com>, Harry Yoo <harry@kernel.org>,
 Lance Yang <lance.yang@linux.dev>, Axel Rasmussen
 <axelrasmussen@google.com>, Peter Xu <peterx@redhat.com>,
 Sasha Levin <sashal@kernel.org>, Kiryl Shutsemau <kas@kernel.org>,
 Christian Brauner <brauner@kernel.org>,
 "Steven Rostedt (Google)" <rostedt@goodmis.org>,
 Hongbo Li <lihongbo22@huawei.com>, Gregory Price <gourry@gourry.net>,
 Zi Yan <ziy@nvidia.com>, Joshua Hahn <joshua.hahnjy@gmail.com>,
 Rakie Kim <rakie.kim@sk.com>, Ying Huang <ying.huang@linux.alibaba.com>,
 Matthew Brost <matthew.brost@intel.com>, Byungchul Park <byungchul@sk.com>,
 Alistair Popple <apopple@nvidia.com>, Andi Kleen <ak@linux.intel.com>,
 David Rientjes <rientjes@google.com>, Joern Engel <joern@lazybastard.org>,
 "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>
Cc: linux-mm@kvack.org, linux-doc@vger.kernel.org,
 Gerd Hoffmann <kraxel@redhat.com>, linux-kernel@vger.kernel.org,
 linux-fsdevel@vger.kernel.org, Johannes Weiner <hannes@cmpxchg.org>,
 Chris Mason <mason@kernel.org>, Jiaqi Yan <jiaqiyan@google.com>,
 stable@vger.kernel.org
References: <20261203-hugetlb_fixes_2-v2-0-9bbeabb555d2@kernel.org>
 <20261203-hugetlb_fixes_2-v2-7-9bbeabb555d2@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261203-hugetlb_fixes_2-v2-7-9bbeabb555d2@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/3/26 12:37 PM, David Hildenbrand (Arm) wrote:
> hugetlb_no_page() and hugetlb_mfill_atomic_pte() only set
> hugetlb_migratable for a new folio once they installed the PTE.
> 
> If they back out after adding the new folio to the page cache, for
> example because the PTE changed or is no longer empty, the folio will
> stay in the page cache without the migratable flag set.
> 
> Later faults will find it as an existing folio and never reset the flag.
> Such a folio can never be isolated for migration, which breaks memory
> offlining, alloc_contig_range(), longterm pinning and memory failure
> handling.
> 
> Worse, if the folio is not longterm pinnable, because it resides in
> ZONE_MOVABLE or CMA, memfd_pin_folios() and the longterm GUP path retry
> forever on -EAGAIN. memfd_pin_folios() cannot even be killed, which will
> be fixed independently.
> 
> Let's fix it by setting hugetlb folios migratable whenever (1) a new
> anon folio gets mapped; or (2) a new folio was added to the page cache,
> like hugetlbfs_fallocate() already does.
> 
> This has low urgency.
> 
> Fixes: cb6acd01e2e4 ("hugetlbfs: fix races and page leaks during migration")
> Cc: stable@vger.kernel.org
> Reviewed-by: Muchun Song (ByteDance) <muchun.song@linux.dev>
> Acked-by: Oscar Salvador (SUSE) <osalvador@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a
