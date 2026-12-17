Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533952;
	b=vuJmP+Y2ie3mMoWbKGnFK0XwnGbK6wbF7ESXN7NEuZ6pGuk1f0st2CFQiwY3M/O9Z6a7
	 frjgMgZ57yBWZgyt8DrIPjIwV3vRYxCIHcaHi+vgZRScCyrI7uXYaWRyrfY+cNu4vZJMp
	 T/Wlr3s2qT8smxG0ty82CyBVzc6uu5nA4XLPE8Rz3BuElO9D/JY7c31CC0VYYmghRMXzQ
	 avzavpKv4sXFxtT3dhTiG3WrcIQvVPiWjQm0OoyTBd8mEh3t3lKXpAQvuLUWGYkZHFVLQ
	 qnHfGXIdqwl+hw9i4YIkOLScMRQuTJlb/GXX7WOacdon7LHjVDCGffXASss01ozCUxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533952;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=YsTheFGcVML+iOD7tfoaQB4z08926GZaLRFvbq/po48=;
	b=1zff2mqosvvtc5t21x2H8CwktYM7pgudUyKlSiITej3KZJz2KhmJnF5YC1ssezYkgHzN
	 +fY5NwyC4FroNww4Gx6raFRNM9xgKQTdXqX0U2CYX1ZPsQWQeMpqPp26zNjO/+0D3Idpx
	 Pkzac6O/4jUFLNEBZ84BVlRBqxOxwGbZX1kV9g/XVsiLSYhQo1DvuXb6vl7E0LaaDPUOz
	 gfu8zI8b8G6yOW0Liq0aZgWC40k6bJH+6h6ZYtutf2NuV82JE9XWaXEfgJbI24bwjpFbI
	 ex1N618god42ZQ8jtGYS71iEPwfJieR3HR0Nmtdb7D2Y7KuVSeTrXgQSXLROD1S8Ztw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=SqlJ14db;
	arc=none smtp.remote-ip=209.85.219.46
Received: from mail-qv1-f46.google.com (mail-qv1-f46.google.com [209.85.219.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62CB3606A32E
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 18:59:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62CB3606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=SqlJ14db
Received: by mail-qv1-f46.google.com with SMTP id 6a1803df08f44-923e8083cc7so8376136d6.0
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 10:59:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797533951; x=1798138751; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=YsTheFGcVML+iOD7tfoaQB4z08926GZaLRFvbq/po48=;
        b=SqlJ14dbhZ/z+Bxhp6l7khC5mB854o8ey3LOmU4kU3PgnpdZ6bkqus+P91RhdTfYD+
         p5A5h4jQhhn1qe/gBgPfTgx6YPUiXaHEz9xFB6kSUX81sRZM+BeRerv9iLBimV+YtwJC
         5HxAn3R0Jb5vPwcdH3sP3lAkCPIit4IFjQlhjpauKOzTuw5md6958XbvmoM+vuVewnBI
         fwwBVd7cBDXM480Ekq82fEl0KospwSqevjeXONOzdfrc0BSO/FWed+0A1wMEX3aTpSwa
         MYImtDeZ7I7Rhrm3X+vRemdJGk59ZAY1WnCy2oTaWd4GszCW2pbz+XsO9IYTKLY7ElUQ
         +ASA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533951; x=1798138751;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YsTheFGcVML+iOD7tfoaQB4z08926GZaLRFvbq/po48=;
        b=2BBqyQMGEiobGpBaLvhdGJAb0er3wVMgKrQU0KP9EuEWAwG30EPArn2v8DKZZeIdSL
         aw2gQg0kZg9xUqSTRH001DFjXBWRtZL0EmlMPqLvKM5IuQ19Wzy3MO4nE0DUHf9VVAJv
         decJIW6wtWuOwLf9o1S0gaPBb2bIFMZLkJU3ejbaUrbs7nSidX2++Pci1qcwYp5rkalN
         j9KdnGHJdij1Y+UKfw+pURazlCUR9URyEJklIXhvvEAJ45FoZr/ShCwtxcj4+FESJ/Bw
         h1zXxxxSoPDYCOOa7OLI96f7p5f/61Kc6rWMUc/A+RJC2O5mhWNoTahSNknXQ8upJ3Li
         CQTQ==
X-Forwarded-Encrypted: i=1; AL+hErFjRZJAbe0od2ZOB8gBsfqdNPyybbeTzi4wf3IYmBsd4oqGKtIu/6vfTqVR6wfCopt3V4e0N44=@vger.kernel.org
X-Gm-Message-State: AB4q+uHINFk3Tbr/f5rR6LthLjM3gg4tjs74sSPsfKW5BrQ9Ng0QAYe1
	c4Up7AHUT24ftz4Ura8Bm0RRr+XUdK+SDH2afPXQLUAvMcHowKsWE/sRMn6DVv3N9Os=
X-Gm-Gg: AZFdTZe4Aid0fXNIzTUf8H4ylVlG0paH9qtpaUfdjM+Bz+SQ12YDRKjB6WbpmvC/wAi
	8jIeni/N2OWkoE55XV7L6ZhzOwyLX7fF3ZIhTM3ms/+BDLuevt8cD7ULJGbDJDwcshrkzPK9Bl8
	SzvA0OeKG9gpK8C5UQYhEt1N7qUhnIAkp7+lX89YlnacEGIqL5kG9DcYg5XxUWy2Mae2Pt8sMWj
	TXTYw9X/3vAkXBF9ViM9xBvU8G+ZSF50HWnFfG7vE89DAketoPpkFBy0mxgZO83uNlwhuzeMSxT
	YX8Abcm+tDTIJcy5mMeRwFSKrxdwQ/SeaapKmZ/lHoCumOY9daSwaEjIjNIprVdxKmo0iPXbVI2
	EYYB0LcN4pvAdMKnpwTXWSVY/S1Z4XaJ9Y0S9rlkuu61yV3HdHUcbHQkuFBWF4v47eK6dovJcdn
	qkRmZNc6JKt54M8QQfGQIABMUrhFc0pB0QGfrXdorx66Lo8qb8AkGOlYf4jpx6dlMkTs0Sejaky
	Q6gsLaAP+D3Wp3pEe51dxz8x3pzKOHjhSUSwhj3bkRpcgCkfnGKcCs6IHUo/yy7MPpBVYZFXdf9
	1/3XP14pB5w3I0gNKLni+7J7eByOQBwi4m4FJyhWo6tEB58btwhkEsurqZIzJ9eaBENhxA/0r3o
	ebLfkm66h9KIHZNlLoqomf3Dbpnw=
X-Received: by 2002:ad4:5ce7:0:b0:924:51c9:dbee with SMTP id 6a1803df08f44-924535fe240mr55923776d6.47.1797533951347;
        Thu, 17 Dec 2026 10:59:11 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924357d3d17sm51488666d6.11.2026.12.17.10.59.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:59:10 -0800 (PST)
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
Subject: Re: [PATCH 2/6] mm/mempolicy: preserve the user mask when
 rebinding preferred policies
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: Joshua Hahn <joshua.hahnjy@gmail.com>
Cc: "Gregory Price (Meta)" <gourry@gourry.net>, 
 David Hildenbrand <david@kernel.org>, Zi Yan <ziy@nvidia.com>, 
 Rakie Kim <rakie.kim@sk.com>, Ying Huang <ying.huang@linux.alibaba.com>, 
 Andrew Morton <akpm@linux-foundation.org>, Arnd Bergmann <arnd@arndb.de>, 
 Feng Tang <feng.79.tang@gmail.com>, Michal Hocko <mhocko@suse.com>, 
 Wei Xu <weixugc@google.com>, 
 "Aneesh Kumar K.V" <aneesh.kumar@linux.ibm.com>, 
 Ingo Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>, 
 Juri Lelli <juri.lelli@redhat.com>, 
 Vincent Guittot <vincent.guittot@linaro.org>, 
 Dietmar Eggemann <dietmar.eggemann@arm.com>, 
 Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, 
 Mel Gorman <mgorman@suse.de>, Valentin Schneider <vschneid@redhat.com>, 
 K Prateek Nayak <kprateek.nayak@amd.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Shuah Khan <shuah@kernel.org>, 
 linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>, 
 stable@vger.kernel.org
In-Reply-To: <20261217124227.500509-11-joshua.hahnjy@gmail.com>
References: <20261211-mempolicy-fixes-v1-0-25d5529aa0d6@gourry.net>
 <20261211-mempolicy-fixes-v1-2-25d5529aa0d6@gourry.net>
 <20261217124227.500509-11-joshua.hahnjy@gmail.com>
Date: Thu, 17 Dec 2026 13:59:09 -0500
Message-Id: <179753394975.2329398.4308574667562335915.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-17 04:43 -0800, Joshua Hahn wrote:
> On Fri, Dec 11, 2026 at 11:38:38AM -0500, Gregory Price (Meta) wrote:
> > After cpuset.mems changes, get_mempolicy() returns the cpuset mask
> > instead of the application's saved mask for MPOL_PREFERRED and
> > MPOL_PREFERRED_MANY with MPOL_F_STATIC_NODES or MPOL_F_RELATIVE_NODES.
> > Rebinding overwrites the union containing that saved mask.
> 
> Wow, compared to the other fixes this ones seems to be pretty easy to
> reproduce and also dangerous.
>

eh, i wouldn't say particularly dangerous.

annoying enough for stable, but it's a pretty narrow bug that just
causes some unintended imbalances / data outside the assigned set.

But this already happens with pagecache, so it's kind of just an
inaccuracy more than anything.

-- 
Gregory Price (Meta) <gourry@gourry.net>
