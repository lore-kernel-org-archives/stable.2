Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797376243;
	b=xHHtcgyeA6AUftR7FxNDfY/O4WOWW5Kr2nSQxFvAohSW57TKSURIuCzbxRGMOq+1gWiS
	 x/bw5+00pES74jIxjw0Vw58CF3nBUY+eU9m19WDbrlLn6ccUQfKXYVBnEcti/7jmEuTht
	 ZkREu6UiLtl31xT2F+GyuwdKD/mxc32Z4dT3GfsmPzD2uee+DgLvbANfcQtFtZelATyts
	 FM5cx6i/1ZlkgEOmQgGLka/TjLFQsIkl7EnG42o3mpahqNEm8+CEPy0HiP6CY2bGYRRM2
	 S4qWHzna53wZbvzFDsZAed7Yd9sPkfJ3LnMIyTmIiUCptwnwujSkJ19aTI4PY7lowgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797376243;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=YuOoJ3jrhHVtnrivqhB5SpM0iVg7bCpDR6z2mGuVI24=;
	b=iNAqyevB/Zbor+jpfiq/yF4jg1S0YPc6FE5Tah8T+gG3SXVOZSDuNHMViK4GwcIZGyyY
	 FjDWfN2Otc3q0iofDkj6jsMaRtH4vI0pEK5/6AHorxslPiYRYAZQnfYyK5zHSvs1/KeMX
	 DKgM4IwC+z42wvx3migPpjuz1ESrkiYiteyoHInu1Jm7KgAaY8hjsRYxAoMRhXfMdS+Yi
	 JO3ckTqd655zSEglS7Ir8ynITHnCDZp8XbxPoI13xdnwZQtmdLBrVKiZvgQftrwFtgWRZ
	 Lu9zdNdLOb7xQHvmUPzYvxJ5Fs/k2nHURQQsOxiwiwSbW1oaQLIG2WKiR6PynWa9wfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=b4+ndRH0;
	arc=none smtp.remote-ip=209.85.219.49
Received: from mail-qv1-f49.google.com (mail-qv1-f49.google.com [209.85.219.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 649B9606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 23:10:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 649B9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=b4+ndRH0
Received: by mail-qv1-f49.google.com with SMTP id 6a1803df08f44-9215934a14cso11859046d6.0
        for <stable@vger.kernel.org>; Tue, 15 Dec 2026 15:10:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797376242; x=1797981042; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=YuOoJ3jrhHVtnrivqhB5SpM0iVg7bCpDR6z2mGuVI24=;
        b=b4+ndRH0qAgEuKFFVOyKFNuiFu7Pypw9ooesLPVsx9Owfoy0Bwfoah8z4TMEUZXhWr
         AH2sAANrD2oOVpj/ZWdnLLbyHYn+kw8FRf/cKsZXeesvOA0w23bLPekJ8fuLcJnVpAGB
         HqUNM9WKf5zkLVANXF+0vSA3miYPVbdzghVsSxHBWRryBzpLEnEKZNXjxZb0QseBPM1J
         uONaIinY4voF7a7LuiMwcZ5NYRDLwdzizt6m8lZeSUMVV6j71h4UGg6+CKPmtpEZwTw2
         fgsWWH9IUF4aV8xtk7+moY3xSh9ecq3sl+Vhh0LtC3UWgfpKufvdST1CEYT6Xk2i1LgM
         EIVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797376242; x=1797981042;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YuOoJ3jrhHVtnrivqhB5SpM0iVg7bCpDR6z2mGuVI24=;
        b=Mi4GNohWWd5FA98SS/5/1Ntit0VINnNWuenBxTm1RvyEThfsInlo12DjoyHagYc25S
         tSKH9Plte7+37R8ZPoDLJqbZWRqlFnMsr8haD/tHTfI+WHfFyYbd9EdeSgnLn4Dn6mc3
         4y4/zQgqC8TxQtWivupvo+si34ReMJ10DUE2jp+5WPFPRCIPVZ3XZdVppXlk+pkiaOsd
         l+r6R1c/ocraouMco1YkZnSvqvkKADUYptsWIoVDMxfaNA66uVAucp2PnITP1vDUwZfa
         blk/6TU74aRtIr5mj91lEHbjx4zRFVFIiyuk8bntBK2v73L5JsV5RU0+s1lka44V4bGa
         vzcQ==
X-Forwarded-Encrypted: i=1; AL+hErHYTNXoURokFUh1CPv0s7+FUIzpDHPweIkaWvF6woPW4cbliLdu6jNVtT6BTjjj94eIGoW4sB8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHqS2YIIJJ4JaTmxmObj6Wz9lFsWyHhIqmnXivKCh7hEZM67Wmk
	EXIDLcnQJVipppR4hu7aTUtrW+jv0AxRG5ghgAWTtgmXxf2yjHgMmKz2pKw8dq5JsK8=
X-Gm-Gg: AZFdTZeJ80rJqnP3yTgA22gWS6OXDQv5w8J8JzkwUqmYSJLy+HPm9F1p7Tj9GWqaVhP
	6A56/uscuHiRrnUwol0eNZ23ENwXL5IRzU/bhRUmtl9GKraxNQrpxFS9M/smuDsVrfZ234VYFUN
	sKJVY8H58N/JF5VidPAnPtImy6J9yk8JTK3p2CPnDTl6HU7DZrkL2Mlz+6zP4cd1SOSQ26NY7Fm
	xa0RXly+9PcpCZfag6K4Gr+MOKoaCTmZbl4w2nihNfz1kSaXlfYpMjC7ZuWGUFWPs0ipu4WKEkX
	mmxiP/eLkmKG7KLfQCPfvBybHAzsVQCWL/eTSLft1ILvzVMPaHVdaWVKRDcHPExQn9trBFqdbJD
	DMCdIcC2igi3MWOCfbx1AFaKuVwrUeFjphVrR0QkpcX6M0sVLeVYaG0/EGtG3DZ41sHf43FPdvL
	jgaiIChXZPubvR7cY76cGDdH4wnrSWdD9Gc7lr0yTVwtVHIApQyPy1BJpJzniXjds4kMfbhcMLy
	kcZ3j2Jm96QXQEgRCPEqJjRkwWAWXpyYE6y6NDsawy4u5ecr7STo6lYYGjIYcRJTFPZqOqVwHjC
	9QxvZgNjOsvds2NbmsaqVmYqwI+LvCsXK8Nmgcdoh33cLsiFCm678Qw5Gx9wg304hY31k/1F3yk
	Jpb3/CQ==
X-Received: by 2002:a05:6214:46a0:b0:921:5577:a429 with SMTP id 6a1803df08f44-924364b1a28mr11177726d6.6.1797376242190;
        Tue, 15 Dec 2026 15:10:42 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924355be14csm5650586d6.3.2026.12.15.15.10.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:10:41 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 1/4] mm: support PFN remap mmap actions on nommu
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: David Hildenbrand <david@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Andrew Morton <akpm@linux-foundation.org>, Jason Gunthorpe <jgg@ziepe.ca>, 
 Suren Baghdasaryan <surenb@google.com>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>, 
 Jann Horn <jannh@google.com>, James Houghton <jthoughton@google.com>, 
 Peter Xu <peterx@redhat.com>, 
 =?utf-8?q?Micha=C5=82_Miros=C5=82aw?= <mirq-linux@rere.qmqm.pl>, 
 Muhammad Usama Anjum <usama.anjum@arm.com>, Arnd Bergmann <arnd@arndb.de>, 
 Andrei Vagin <avagin@gmail.com>, Stephen Rothwell <sfr@canb.auug.org.au>, 
 Kiryl Shutsemau <kas@kernel.org>, Zi Yan <ziy@nvidia.com>, 
 Ying Huang <huang.ying.caritas@gmail.com>, linux-mm@kvack.org, 
 linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
 Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org
In-Reply-To: <20261215-sashiko-bug-fixups-v1-1-8973fe8293d6@kernel.org>
References: <20261215-sashiko-bug-fixups-v1-0-8973fe8293d6@kernel.org>
 <20261215-sashiko-bug-fixups-v1-1-8973fe8293d6@kernel.org>
Date: Tue, 15 Dec 2026 18:10:41 -0500
Message-Id: <179737624109.1830275.8748936692473404601.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-15 14:22 +0000, Lorenzo Stoakes (ARM) wrote:
> Commit ab04945f91bc ("mm: update mem char driver to use mmap_prepare")
> converted /dev/mem to specify a PFN remap mmap action rather than invoking
> remap_pfn_range() directly.
> 
> However, on nommu, mmap_action_prepare() and mmap_action_complete() treat
> PFN remap actions as unsupported, issuing a warning and failing the mapping
> with -EINVAL.
> 
> This is despite nommu providing remap_pfn_range(), which simply checks that
> the address matches the PFN and sets the appropriate VMA flags.
> 
> As a result, mmap() of /dev/mem on nommu, which previously worked, now
> fails.
> 
> Fix this by having the nommu mmap action handlers invoke remap_pfn_range()
> and io_remap_pfn_range() for these actions.
> 
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Fixes: ab04945f91bc ("mm: update mem char driver to use mmap_prepare")
> Cc: stable@vger.kernel.org
> Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>

Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>

-- 
Gregory Price (Meta) <gourry@gourry.net>
