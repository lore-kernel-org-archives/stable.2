Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380817;
	b=wcwwbgCnk8l/EeiBCHnpkWobcQ960/q1HZs0m8UyoLH55tr61GsKnStULdiC8y04b8sv
	 uouRwpaFK6i8RLMriwLNausrGG9jdEydaVAvWA86+56uLfNg/sfONA/Wg0Rg8o3krtsTk
	 4bySYQHUAszCOWnhx7RRq5m1NZn3Y0HSuMx+Qk7PQ+kHdbAc2dihnk9+4zIMPiiLdJuiP
	 sy3D99XFBxDu9RWLz+6pKfPGVg8K6KrmTmrQkBq1WZNZHphoujfUhKqQDr2JbTPLPq5kn
	 VEvPKYUNy+ZdHBSoQqnaFu6FxRT+ysPM6qaFPj6kDYK1sFC8RzodA7CVZVyyzLLe43g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380817;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=LBTPCWY94ekKojys6CuwHtyq1KmsWynkLjZMa8Jy1dw=;
	b=h73YwpnnfqGSoGCixrSACJqx4JmSdC4JRXNBNzHmqpc9tYl3PEt1OKVirySjkHq3FnT6
	 yrvKNBzbhsvS5K8MuBfwSMmoymQP3uHN3LxMZzQScSAXmtlsysf9b66/jW80MHn5wGgZ5
	 m/jNbTBrptK5ShMVDM5+bdCen4EaaKkfoDBuDdtzguK2cIONop1tcJitzx0WFP32vCbEV
	 nYnkeohMoMu+QDZVFdZ1CrL/vmkG0Th+pZUM/0qFFMh9HLMdBEdLjme+/z0Ox8qMIiK/y
	 65RcBy1gZkkh16uK50GP+eQ/g1zrH+Xa3PFmosXZ258v3e+9ELlKFMmdrCarVmgsPhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RYjwjuk5;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9535F606A333
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 10:40:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9535F606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RYjwjuk5
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4c4b8e58cfeso625039f8f.3
        for <stable@vger.kernel.org>; Fri, 04 Dec 2026 02:40:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796380815; x=1796985615; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LBTPCWY94ekKojys6CuwHtyq1KmsWynkLjZMa8Jy1dw=;
        b=RYjwjuk5H+wEqhweZ+dALeJNuDuW9NNRUINH4g1+eg6u6PJFhi3TojW4rBJx3eupmg
         NAPpVBCXaoBw8CnJkG8tZbC+d7WtdQyOLdnLuLoF+7FEZdsrfzEh67XBPj/sBOZw+1ty
         vjIS5XnL+wWJ1RtHfy64SBR1xtY+iqKwGg51QyrzAFTI5cvaR+zRqFrQEDvQyjNm/7QH
         0H/m2eSbeQY8gSpj3kWK1KNJz5JmA6XR9KswciGxtdcvDPcxMsFbhXB4zf8XJsh6yglG
         fIGYQf+lh464Ax+GQE3nIg6g7AS5AoehcHeoQQMt2qCVd2bhA2u2ehlioTe6sWSVAJWa
         VEqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796380815; x=1796985615;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LBTPCWY94ekKojys6CuwHtyq1KmsWynkLjZMa8Jy1dw=;
        b=TLxJo8AakcdmJx1Fu4kG4hs0tz2g6Cj2Zbb0eZ11wqTNpzEjYKdpDnXX3op7YQX+BF
         CvwIpGVCCSCPDmr6Ah2uX1nYMMOpa4pYX585wt8UvnCu+qe0CXwlAuhmdk18B7PC3J5+
         otfDJ1wD3nM3iZApq+6OS5SH2qve6krGJr9J+DjBFHmbVLrbVmn9yACtD0QjixRVa/lS
         JkuF6Tig6bX9DehLVCbva+kMVgGd8w41UavTewhR/ZXnaChgj1ji4jNBgQ7ylA5aIyPA
         pI5bWzSFRNXRJoS/bqCS5tm9HcaZUkC/VWv40fZVaGzBK9G3Mxswwq3dISVOArS25ppC
         bSJA==
X-Forwarded-Encrypted: i=1; AL+hErGlw4C8VEZBD29R9zEjfAI8XPv0U2qTrbOLXJSslB2h48uBGLTDiiMdC5Hvd3ceqfhojkOz00s=@vger.kernel.org
X-Gm-Message-State: APuU4Z/b1XBGV9V8m+EH+FrkUkQdBx4QZkrr4KHYHqpl066PmCMin4HI
	5/EgdYvfNFekDS6TRzt8oaqiibeoCenvY59N4e5Ht19hhw+5s53a7eXu
X-Gm-Gg: AZFdTZeW+KGoDM2hkhObUUBcbt5xhgOejc7wmeBPFdLJ3FZM5NaO3x0srEhqnEHokzD
	YJ3ZMg7hcEEKtxpCvE76TnyBkUq6tWDEbLteI5i+7W/6AULbSNhwo6/9XRFxlICqkkhjZ7xOV5e
	oomN4EqYD01s6bJjYE2vucNIPYW8zgSvDoTAk4x5GKixay1B2paknLsCfSfhzi4uxRqnFpcJC5g
	falzn1/EOlEy1yL/sfOHkDJzbuwKPMFN5+XWX10660XHJg7bTTcbp20VxAUYtjlZ/6TZYpUN9zM
	AypYs+75nufyn/IDDTaof/kTgdUnlIr/L7nslbH3Dga59/Gb/3Q3O5IfQjmAiBQvYoqjL/v+FGX
	qRJ3+EEuBefZ3cmyNGeKaRrmGJnFpRNDfIGOTkzi76kD2FdIkdOd5GNqztQclRbpuLKMpXOx80R
	jVCDxaVJwRMZulCMt8CykbJbIdRiZw8uRniAUH38/Z4p6HWZomdYUauLnpjB9TKmLvmoVEF2zhO
	RKejmKUP7bfB7B95DKWZPyuQ+TRJPbc+CjW/uTtyy6Jk2EXVEYDyhm4zJWZVVJfr4Hr2LYPisXN
	RlznDtX8qSI5FDSA6IHwuc9yyfgOzU/X4VFoJW95jt77Zr2RpMP8q4g=
X-Received: by 2002:a05:6000:61e:b0:493:8847:841b with SMTP id ffacd0b85a97d-4d1e8db7bafmr2818374f8f.19.1796380814929;
        Fri, 04 Dec 2026 02:40:14 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d2f5494205sm1058068f8f.6.2026.12.04.02.40.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 02:40:14 -0800 (PST)
Message-ID: <b51445b1-c983-4de1-9c84-e97b8bcc913a@gmail.com>
Date: Fri, 4 Dec 2026 11:40:10 +0100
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
Subject: Re: [PATCH v2 08/35] mm/memfd: mark new hugetlb folios migratable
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
 <20261203-hugetlb_fixes_2-v2-8-9bbeabb555d2@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261203-hugetlb_fixes_2-v2-8-9bbeabb555d2@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/3/26 12:37 PM, David Hildenbrand (Arm) wrote:
> memfd_alloc_folio() adds a new hugetlb folio to the page cache, but
> never sets it migratable, unlike hugetlb_no_page() and
> hugetlbfs_fallocate().
> 
> Later faults will find it as an existing folio and never set the
> migratable flag.
> 
> Such a folio can never be isolated for migration, even once it is no
> longer pinned, which breaks memory offlining, alloc_contig_range() and
> memory failure handling.
> 
> Let's fix it by setting the new folio migratable after adding it to the
> page cache, like hugetlbfs_fallocate() already does.
> 
> This has low urgency.
> 
> Fixes: 89c1905d9c14 ("mm/gup: introduce memfd_pin_folios() for pinning memfd folios")
> Cc: stable@vger.kernel.org
> Reviewed-by: Muchun Song (ByteDance) <muchun.song@linux.dev>
> Reviewed-by: Oscar Salvador (SUSE) <osalvador@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a
