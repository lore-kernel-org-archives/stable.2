Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795982886;
	b=JU7sDhgog5i+ozcPnAYNw5PA89qL+1hL3rxDcvNR64Ysh0EjheZTLLz13CTt6M11KcWm
	 8yEqhNx5nvAiPRcm3nFhEdZPRa8ci6L1VY8DMD+jbhSJn8lFije3NECeQPx8nP63xt551
	 45rIlBry2F9JD1yN+SQFF+fsPhbbnJp1r0kGLLA80G2StvE90LnGwpjdRLdfz54XA6rle
	 oD7celvCsM/iNu8zjx/R8aA3CbTtGaTocls+aofKCiF6W4xZS+zcW+10ieqyBnUNAsev6
	 5Ulesl91yM469HGAuTfw+UMBeV3AGNtJvZuBUQhpp0Lhtsyo8uk2jHXambAHnW199fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795982886;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=pqruVXh732nc6+Xa6iytKD/9EliIfB3xmbLD+UBvbNw=;
	b=XrWNlbFQ4PfPhwzl4gptjxVtKbYHave6CMBq4hGgVcuXi7H2Mj0vTIJeLplXUPPqkqmF
	 +H0FlixMkacWTmgH2UoMjvWxhc9fhP1dyy7xb2mYTNP1KgRPLBSs0M8jyq2X+fnzxkVCM
	 38elhfKf5LzogWqsqTBTwtz5aoKDHYaGfC5gGPDJwZTwkWf7e8nM8gFyWK+Eh8yjCq1ET
	 bTjReRvyEcpKZ+KT1QVHyPoPQ4IMSuXXwxMtafKbSrjvrOKdkgNOnK0Rr9L+urHVyxRrf
	 aL98uj+ehgvoQ0jeCHKfX2I+1y6pZXMsuZ1qaerFptEHLBB1EFUrNxSQ7snMCF7Mc+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W5Au+v8z;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE915606A325
	for <stable@vger.kernel.org>; Sun, 29 Nov 2026 20:08:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE915606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W5Au+v8z
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bb85e07aadso120873275e9.1
        for <stable@vger.kernel.org>; Sun, 29 Nov 2026 12:08:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795982884; x=1796587684; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pqruVXh732nc6+Xa6iytKD/9EliIfB3xmbLD+UBvbNw=;
        b=W5Au+v8zPW+75/DdgAjqAGcGDqYnCH/h6uXI+5Rve8PlkL8pzUQH75if2c8TH9QaI1
         NYXPpdpEMkUK8+eh13NgkPzlXCjf2+nkmBHd92Iq8YGfphmYn+HrLUhFJw26NZGI1ZpW
         /OH/aPIw7mMy1SSgBAzAv167/6FDHir61QG9UY9xJENfecWjCcrVKvTvAPyDeKOc/NsN
         ZW9u6VQqwEKjUaGWAFw9aUaGYC9/C/CkGJ4ZfjUXK5OUWvuK9/lOTU1E2XGKf/k68Boc
         UW1qNkLa4rwmyDTHjJnIF8tFkXENvls6AlCPQNd5qNrfhnr7F6zU158SQaAGuHVFzYJT
         9adQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795982884; x=1796587684;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pqruVXh732nc6+Xa6iytKD/9EliIfB3xmbLD+UBvbNw=;
        b=MiCPpDZIXEk9VyaepdFBQzAmVrATrk7o0othTpFudpdAALWBCzeC6brtogZhEufxtr
         Snb7WvPfazKgg+RnZEnSvP77caWCLCq/S4bcZhuN9He4vcWsoMzsRAI4KWXnmciAMyM6
         aTXCJhy8vgpKBU6A1EFsRmo62+/cTjiPeGhHR4IXVRqKNX1IqTZIqXMBMoey8DUZH1js
         1bRroy51F6fxDRouyNkq8kmfW40AKg5G2DK4Ts6fDW4p9xj5dSSwX2k2CdL+NwEP06/d
         2e+hWWrFVNCXLMhqEEbO2xMKVf44rH5fgpE0sDymNPmCBwOSK2ymER3NqSd1WcdLvLS+
         oK2A==
X-Forwarded-Encrypted: i=1; AL+hErF8Mq3wNik7CB7Emwc+ZkyrKaxBHR+HHS683axvTSXIbzg9i84n/m77hhnn8t1hnqoPUtTzE3c=@vger.kernel.org
X-Gm-Message-State: APuU4Z+anr4sB8Q9WsbXrW76b5WZbypH4m8mGaXOscY5ld3tFl0sP1Gh
	H44Et1+C2RjWrlHlcm1lwyXfla4/BQ/KEdj5zWaBCLieZGuBR3HuEbzo
X-Gm-Gg: AZFdTZfT/UL3fPUvcH8t9/eG+LYdEoq+kl4FwXVzCOVKuMbd5Ze9DY28G4GpBcuVU3e
	JqBimqLlwdX6xw+aRva7297RNqrAddssdkzBINuin9d9k7oRWaYbC7eHidj+nt6RwWVTOd8cIYV
	26D/qmnsrQMHDm/xly1Xrdh51oP01BOKR4uUNFqRxEl6fJNStmiZwKfqh6FdSHVEDkBGR9AOC/K
	z242uy71pGAl+7f9tQB+f6dIjQoOgVz0ZUAIjLGe6K7M230qmgn67MmGpNsBvxGIqc6hrTtzS4g
	7IRmR6iTx+VWzKKpQgeC0jrM97V936Vg6YDvw9398ZsNNBhF0ot37guTe0e1HSYoOuAsdIWNCy0
	CmZfsSKTvM+6zAKl3nDJiYW2tTpKuscIR9E/FXKeaPy+slKArMuM0t/exo/sVO4h+29biMIdtyu
	tTCKu5NiEvtg+uAXgUPsUx5ABRA5xAoguDj2rkl6s6VMrb1Piq8U8vnndO7eB9j2rQ5eCcn31sU
	vnCUnLI13/pFkwmQts7FZYUkOKLZxhW6bxJ/mVfjLE+eCqVY/HIbFyfg5fy3pgiIxLxgVZDfu6g
	BwIRFRE4e1aMysyBeQsQXKl1R60wX+t3AG/yYmbhWAt9iA==
X-Received: by 2002:a05:600c:4755:b0:4bb:7033:de79 with SMTP id 5b1f17b1804b1-4bb8881dd02mr653389555e9.35.1795982884129;
        Sun, 29 Nov 2026 12:08:04 -0800 (PST)
Received: from [192.168.1.22] ([83.231.69.9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853ca452sm835478825e9.15.2026.11.29.12.07.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 12:08:02 -0800 (PST)
Message-ID: <a68e5d5a-fd96-458b-8d0e-97380dce0f46@gmail.com>
Date: Sun, 29 Nov 2026 21:07:58 +0100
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
Subject: Re: [PATCH 09/32] mm/khugepaged: check for uffd outside the i_pages
 lock
To: "David Hildenbrand (Arm)" <david@kernel.org>,
 Hugh Dickins <hughd@google.com>, Baolin Wang
 <baolin.wang@linux.alibaba.com>, Andrew Morton <akpm@linux-foundation.org>,
 Mike Rapoport <rppt@kernel.org>, Peter Xu <peterx@redhat.com>,
 Michal Hocko <mhocko@suse.com>, Kiryl Shutsemau <kas@kernel.org>,
 Manfred Spraul <manfred@colorfullife.com>,
 Davidlohr Bueso <dave@stgolabs.net>, Cyrill Gorcunov <gorcunov@gmail.com>,
 Zi Yan <ziy@nvidia.com>, "Liam R. Howlett" <liam@infradead.org>,
 Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>,
 Dev Jain <dev.jain@arm.com>, Barry Song <baohua@kernel.org>,
 Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>,
 Lorenzo Stoakes <ljs@kernel.org>, Rik van Riel <riel@surriel.com>,
 Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>,
 Jann Horn <jannh@google.com>, Yang Shi <shy828301@gmail.com>,
 Zach O'Keefe <zokeefe@google.com>, Song Liu <song@kernel.org>,
 David Stevens <stevensd@chromium.org>,
 Kefeng Wang <wangkefeng.wang@huawei.com>, Alex Williamson
 <alex@shazbot.org>, Suren Baghdasaryan <surenb@google.com>,
 Dave Jiang <dave.jiang@intel.com>, Matthew Wilcox <willy@infradead.org>,
 Miaohe Lin <linmiaohe@huawei.com>, David Rientjes <rientjes@google.com>,
 Shakeel Butt <shakeel.butt@linux.dev>, Jan Kara <jack@suse.cz>,
 Mel Gorman <mgorman@suse.de>, Jason Gunthorpe <jgg@ziepe.ca>,
 John Hubbard <jhubbard@nvidia.com>, Gerd Hoffmann <kraxel@redhat.com>,
 Vivek Kasireddy <vivek.kasireddy@intel.com>, Dave Airlie
 <airlied@redhat.com>, Matthew Brost <matthew.brost@intel.com>,
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>,
 Gregory Price <gourry@gourry.net>, Ying Huang
 <ying.huang@linux.alibaba.com>, Alistair Popple <apopple@nvidia.com>,
 Hagen Paul Pfeifer <hagen@jauu.net>,
 James Bottomley <James.Bottomley@HansenPartnership.com>,
 Felix Kuehling <Felix.Kuehling@amd.com>, Alex Sierra <alex.sierra@amd.com>,
 Balbir Singh <balbirs@nvidia.com>, Kairui Song <kasong@tencent.com>,
 Qi Zheng <qi.zheng@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>,
 Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>,
 Baoquan He <baoquan.he@linux.dev>, Oscar Salvador <osalvador@suse.de>,
 Muchun Song <muchun.song@linux.dev>, Dan Williams <djbw@kernel.org>,
 Rakie Kim <rakie.kim@sk.com>, Hao Li <hao.li@linux.dev>,
 Christoph Lameter <cl@gentwo.org>, Roman Gushchin
 <roman.gushchin@linux.dev>, Sebastian Andrzej Siewior
 <bigeasy@linutronix.de>, Clark Williams <clrkwllms@kernel.org>,
 Steven Rostedt <rostedt@goodmis.org>, Alexei Starovoitov <ast@kernel.org>,
 Xu Xin <xu.xin@linux.dev>, Chengming Zhou <chengming.zhou@linux.dev>,
 Shivank Garg <shivankg@amd.com>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org,
 linux-fsdevel@vger.kernel.org, linux-cxl@vger.kernel.org,
 linux-rt-devel@lists.linux.dev, SJ Park <sj@kernel.org>,
 stable@vger.kernel.org, Chris Mason <mason@kernel.org>
References: <20261129-fixes_core_3-v1-0-f66094116801@kernel.org>
 <20261129-fixes_core_3-v1-9-f66094116801@kernel.org>
Content-Language: en-US
From: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
In-Reply-To: <20261129-fixes_core_3-v1-9-f66094116801@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 11/29/26 11:06 AM, David Hildenbrand (Arm) wrote:
> collapse_file() walks the VMAs mapping a shmem range to check for UFFD
> missing registrations before filling holes. It does this with the
> i_pages lock held and interrupts disabled.
> 
> Consequently, a large number of mappings can cause excessive interrupt
> latency.
> 
> Let's fix it by moving the walk before taking the i_pages lock. Hold
> i_mmap_rwsem for read until the retry entries are stored, and take it for
> write when registering UFFD missing mode on a file-backed VMA. This
> prevents new missing-mode registrations between checking the VMAs and
> installing the retry entries.
> 
> Move hole counting and retry-entry insertion into
> collapse_file_mark_holes().
> 
> Also pass end - 1 to mapping_rmap_tree_foreach(), which takes an
> inclusive last index. Otherwise, a UFFD missing-mode registration
> immediately beyond the collapse range can incorrectly prevent collapse.
> 
> This has medium urgency, as unprivileged users can trigger it.
> 
> Fixes: ac492b9c70ca ("mm/khugepaged: skip shmem with userfaultfd")
> Cc: stable@vger.kernel.org
> Reported-by: Chris Mason <mason@kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

LGTM:

Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>

-- 
cheers,
jose a. p-a
