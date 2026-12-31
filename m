Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798681101;
	b=UeiPqsZrZquAnaIEJpecmny+LgIN64MCRpheisq4ETjUC9UDMzRwxS4+OQ86BMI6/dbK
	 DPAB4Rt3XOknT6LNUy7K6Gn4yhrPh9lY1SnHceJPOE2/oppyfkXvT7gHTR1j79KK5Bie7
	 s9bqUi0bDO6y84a4CAKNYQSRB6P7ANIQWgYoYR+ECcd1qXEgMqL2rslq0JtzlHEpeQiQJ
	 PpxkyYSyatq8xQttmgsOT2JKm9cD71x64aQXdQuIc9HsALKnjkLXd6T0WjRQEllW603EB
	 FE5czb0iI17MTIg0MvMzr/QdAMgbeuy6Gg97kR2eEGEeqrUbKQ85OTkcvwOiJD/E/Iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798681101;
	h=Received:DKIM-Signature:Date:To:Cc:From:Message-Id:Subject;
	bh=PtHnH9ZbFSI2kmevGMlHc+n2RxIW9f5r/LjQdncaFfk=;
	b=vg3Vwp55rNFFcuXraU68ZAE2jbJ4S+4EiQVs/cv4s1J/ff9JJA+y+5/VKuZlNoasqOIB
	 M4nr8aoqtg5opz2g1sQ/xawo1SX6MKAihAkYU/6shI2+NG2FA3sc2vA/SzHt5ovKgtKAr
	 OCGvS13/he5e3im6vn/RdUmWRD9EkQuSca8diZzLFyIyy73FQ6g0YPSZ8OOWJnxhQ52tB
	 FTjrykVUhTTLuRw3L3C7qDWQQO/Y2ixPC4Qn0sqi89HeUB65rdb+oUFGjlV5S+T6OPh0N
	 3TnB+CBLklPjWe5X8ejRve4JiWivC0R3IIhisM1WvVjwrQw+fNKjXc9mzT8+z/G4CLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=g7+HEKJG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69514606A31F;
	Thu, 31 Dec 2026 01:38:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=g7+HEKJG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 019E81F000DB;
	Thu, 31 Dec 2026 01:38:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1798681101;
	bh=PtHnH9ZbFSI2kmevGMlHc+n2RxIW9f5r/LjQdncaFfk=;
	h=Date:To:Cc:From:Subject;
	b=g7+HEKJGBskMhUeu+++gDIAHIQs6HCoIS6S12g/wf1+v1XDZairJcGkm2JimajMj3
	 zkZR3xFjfVDk4vGElU3c1fhcGxnNWR96PxND6oN3nDQnAch5d0+bjExIu6W5edtupJ
	 8kba/mqH983NdiqS3kCYw0FrjsLwtQwTy7i+EY7M=
Date: Wed, 30 Dec 2026 17:38:20 -0800
To: Michal Hocko <mhocko@suse.com>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org,
 Andrew Morton <akpm@linux-foundation.org>,
 Robert Kolchmeyer <rkolchmeyer@google.com>,
 Johannes Weiner <hannes@cmpxchg.org>, Shakeel Butt <shakeel.butt@linux.dev>,
 Muchun Song <muchun.song@linux.dev>,
 Roman Gushchin <roman.gushchin@linux.dev>, Michal Hocko <mhocko@kernel.org>,
 Roman Gushchin <roman@kernel.org>, stable@vger.kernel.org
From: Andrew Morton <akpm@linux-foundation.org>
Message-Id: <e0a356c2f0bc4db08483e21f4409601e.0@linux-foundation.org>
Subject: [PATCH 0/4] memcg: reduce cached charges on 64K-page kernels
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list

Robert Kolchmeyer reported premature memcg OOM kills on a 72-CPU arm64
machine with 64K pages: per-CPU stocks could reserve up to four MiB
per CPU [1].  Michal Hocko proposed reducing the stock size, giving
the memcg drain workqueue a rescuer, and retrying a scan after mutex
contention [2].

Size the stock in bytes while keeping MEMCG_CHARGE_BATCH at 64 pages
for statistics, proactive BPF reclaim and memory.high.  Preserve the
workqueue and drain changes, then scale the maximum memory.high sleep
with the smaller charge size.

The smaller stock still changes memory.high handling frequency.
Small overages can receive too little throttling because the minimum
sleep threshold remains unchanged.  A successful stock scan does not
wait for remote drain workers to finish, and a scan can keep losing
the mutex under sustained contention.

Link: https://lore.kernel.org/20261228175443.1531068-1-rkolchmeyer@google.com [1]
Link: https://lore.kernel.org/20261230095927.237372-1-mhocko@kernel.org [2]

Michal Hocko (3):
  memcg: make the per-CPU charge stock page size aware
  memcg: make memcg_wq WQ_MEM_RECLAIM
  memcg: do not skip draining completely on contention

Andrew Morton (1):
  mm/memcontrol: scale the memory.high delay cap with the charge size

 mm/memcontrol.c | 49 ++++++++++++++++++++++++++++++-------------------
 mm/memcontrol-v1.c | 3 +--
 mm/memcontrol-v1.h | 2 +-
 3 files changed, 32 insertions(+), 22 deletions(-)
