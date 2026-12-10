Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796878478;
	b=hBJgYd/h3n0fKOJ9EI+DdymVuGUqce8ktuz38TxEHUHUCkTscTj4h3UcucNItFkrp8Nm
	 LDG3VesdOD5IuSgLAF4chZA2b6dtXp+ELp5l8t5Nre/54SkHM/x2kOR6iH8FwGkr5y6Ec
	 OKUYo/eeeTxGZT47XN42fvXut2GemtBsv8iFzUj/AO8ZIabuzygy65WIVBMRK1H6J9gxI
	 ADqDTL3hXdrTtSLwIMJgIolimm+uuRXlM7UsMwkwH0lR4X32B+5l/Sfbpa1CNkj2XA+FR
	 3O1S53PJszwSqB3s1T4pzWiRoI9n8F/o+en6iqxdR3dNqMwPnmwzfn+6Vnfq15xch4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796878478;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=n1ShGN30i15lC0LiHkg/0+x5G7uewunVTb/dRzvaNes=;
	b=zSNBpATwqBy6f4QFXVoAXurOXLDIusHqvQ/Ezyc8J8J9pNZ992P4t52qFuR9oJCoPQnW
	 xMAvW12TwtGikiHiUgh8NEfDRMZyA15rTxyXEiVRhnq9O3pM0VqRb/a2oFRNJ8tK3I/rn
	 fT/LtK6LosA5PMPfNV25dHVurdxa8QzQg96gd0vPUisVpPMgaHXzTmd8BlAqTB6LNyS9Y
	 8/ClVVj+fCBx5uACf34GkXn0gwWfsTQsResAtZDn0sI2H5731AeehqOCip0rlObiS4/Zm
	 0oM6Q04cf/8cXs/1qi2mmxhSjGP6oKd66IzdBGnyUyX+xPbUPWr0HhJ6a/TB2hfDQRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=BACj53A0;
	arc=none smtp.remote-ip=209.85.222.179
Received: from mail-qk1-f179.google.com (mail-qk1-f179.google.com [209.85.222.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28F1F606A6B9
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 04:54:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28F1F606A6B9
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=BACj53A0
Received: by mail-qk1-f179.google.com with SMTP id af79cd13be357-949589c1495so20021685a.3
        for <stable@vger.kernel.org>; Wed, 09 Dec 2026 20:54:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1796878477; x=1797483277; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=n1ShGN30i15lC0LiHkg/0+x5G7uewunVTb/dRzvaNes=;
        b=BACj53A0FeyI42PNpd9YzR5Tz+tGfFutVPC2cQk8m2VvwxVvQu8bCAyFAp4paQyufg
         9k/OQDe6lEp32d80mQdvPdenli/FinAIPWYI7RW00dVPU8tcCTqW3Y5RRTl/+wY5PQLH
         OxI9kFMlR28rvBfGZlqjXTDz9YHaDsJmW3RVZcYL/yfB1BBWUFC0MnX1XqkThuozeRS0
         O0pwuOHr0Pan3spLG8t1H5IwvqS7zFu7jp0LdmL2OWaxA/svKfBbvUa+zjDjVEszznhE
         LPL5EMhnVRIWV9LeZMVAFSrImQ67X6DoHQZhnA8qn4VaYnsN5lmIcjS7dzT513AA/3JA
         sbag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796878477; x=1797483277;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=n1ShGN30i15lC0LiHkg/0+x5G7uewunVTb/dRzvaNes=;
        b=ZmHJ9tpuWmWe2sDS3cWL8IKj5ptYXaf3AectFq4ELQC1q2FIB59HIxz54UDX3iXsBE
         V9PiyGcOHN31e0uQ5RgtmfAJTYQYVoZBTulrRED7u77SymtpYZSfSfI3J/uE729QbCYl
         PJsxjVvmedFdbar/G8UrzDB9RowpyHDHugSCQApnw/Pw8TC/X1mHQprC0X9G8zlyTSUw
         6C6dwNIml/kPVy9PYl1/nWaN31DMumxB/SPlntnW7GWbtZTNJOXDiwSYS5rK7CMbKVmy
         6QNcomZUYRKNRl/OUOBc2yYA24P/8YPJFKkp/MNqlPXVsMJPtmEAwiDyOIPIJt0v8qWs
         SiXA==
X-Forwarded-Encrypted: i=1; AL+hErFUt6FpyDrRG3xqOSbqNaC3PRY9kaMA+5P4Vh9zIj/oUP5r08AqEtjrk+nUH6HI3CstEKhSCrY=@vger.kernel.org
X-Gm-Message-State: APuU4Z9Pshz3yKBBONYFezq9+UzBQBnNETE2tuCwAD1rDWvtnqq8KygL
	Y0od65UwoI4n6GmMSINUwmO7PhtbPk9FQXuEQRybvH299y34VNuQXkDxUBEeD+qo7oQ=
X-Gm-Gg: AZFdTZewqpoUEoZ42iLM2sjVti1cUjOF92/JqYFlN2+d1OOYxEs0lYY6SFsuIFtXDS0
	Vw99Mi9Kg/JYLxmCJA5RNGwX9UFhDUYN5no494PfmtnLEnM2wJjJweMUKQnjZVR/p5fgiVUdz5Q
	k3LJEKFgEGEUKkZwKh8Qrf9/AltlLhwKbsOOjsER1h+QBMJZoB3WfeateuZGMmhcf8VomFCFxX4
	ZMdq5PDGMyhLGPTRysR9kqO54ZnClVB/drZTDC5mVEFVX/XAttUemGIzY2g4A190iafo5SDgc7I
	G/cfLj6ioBv38RMcj81n7arIkvRKxSCs0XTJbgqrf9xuDGWyEi0cRH+VemGaN7X+jGZ6yAwtKiX
	rn4ljSeD8V+3mfra2t3O1sPLGNqoHGmv4+2G6x0Epov/E4hsb13dAJOl4G9/Yj0hN+wZWBlhR4X
	OlYZ8gmCZfA2oGK9mY6OJGoHfVC7v9mxVjGp2C/KSSkQxk9Lp8TBFvQeQs6XMkIbbjG231xcXG/
	ycI6aG7cX5AlFkk+mVSJdiIe1SuBxi3AlghTN8P52wtbW7FSY6hg6ZbtWQm+6iq09SgInQiMHYZ
	U4Kp831Gr4+L/9wjFn5Kwc0+xzNeCW/ytBHycBPBd3p+eMChqrb6ZNPZ0FCrwYyGPIlgpRwuuRS
	o4JFf52M=
X-Received: by 2002:a05:620a:4809:b0:93a:2e8:5aff with SMTP id af79cd13be357-94ac2ea62e6mr931085285a.21.1796878477116;
        Wed, 09 Dec 2026 20:54:37 -0800 (PST)
Received: from [192.168.50.231] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ac44289eesm351337585a.20.2026.12.09.20.54.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 20:54:36 -0800 (PST)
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
Subject: Re: [PATCH v6 6/8] sched/numa: scan PID-inactive VMAs for
 promotion
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: Chris Down <chris@chrisdown.name>
Cc: "Gregory Price (Meta)" <gourry@gourry.net>, linux-mm@kvack.org, 
 linux-kernel@vger.kernel.org, kernel-team@meta.com, david@kernel.org, 
 liam@infradead.org, vbabka@kernel.org, rppt@kernel.org, mhocko@suse.com, 
 mingo@redhat.com, peterz@infradead.org, juri.lelli@redhat.com, 
 vincent.guittot@linaro.org, dietmar.eggemann@arm.com, rostedt@goodmis.org, 
 bsegall@google.com, mgorman@suse.de, vschneid@redhat.com, 
 kprateek.nayak@amd.com, ziy@nvidia.com, baolin.wang@linux.alibaba.com, 
 nico.pache@linux.dev, ryan.roberts@arm.com, dev.jain@arm.com, 
 baohua@kernel.org, lance.yang@linux.dev, usama.arif@linux.dev, 
 kas@kernel.org, akpm@linux-foundation.org, joshua.hahnjy@gmail.com, 
 rakie.kim@sk.com, ying.huang@linux.alibaba.com, matthew.brost@intel.com, 
 byungchul@sk.com, apopple@nvidia.com, ljs@kernel.org, surenb@google.com, 
 shakeel.butt@linux.dev, pfalcato@suse.de, jannh@google.com, 
 shy828301@gmail.com, hannes@cmpxchg.org, yu.c.chen@intel.com, 
 yujie.liu@intel.com, raghavendra.kt@amd.com, stable@vger.kernel.org
In-Reply-To: <axovhvtE9jShNrCm@chrisdown.name>
References: <20261210022805.3519876-1-gourry@gourry.net>
 <20261210022805.3519876-7-gourry@gourry.net>
 <axovhvtE9jShNrCm@chrisdown.name>
Date: Wed, 09 Dec 2026 23:54:31 -0500
Message-Id: <179687847168.3270528.4918267433895287192.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-09 23:50 -0500, Chris Down wrote:
> Hi Gregory,
> 
> Gregory Price (Meta) writes:
> > 		placement_due = vma_needs_placement_scan(vma);
> > 		scan_started = mm->numa_scan_offset > vma->vm_start;
> >-		pid_scan_allowed = vma_pids_forced || placement_due;
> >+		pid_scan_allowed = tiering || vma_pids_forced || placement_due;
> 
> Hmm, I think combined mode still needs the force pass, otherwise for VMAs
> that are not placement_due a bunch of work that may be needed is missed
> (like placement hinting faults, PID history updates, the starvation
> fallback, etc).
> 
> I did a little test with 64 threads and a 100-200ms scan period, and in
> that case affected VMAs take 16 to 23 seconds to come back in mode 3
> against a couple of seconds without this (or in mode 1).
> 

Thanks for the testing, i'll give it a look.  I see some sashiko reports
in the queue as well so i'll wait for those to come in.

I think we're close on this though.

-- 
~Gregory

