Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797007138;
	b=kkEFwRnmX5kMljxCzF7L6DhBMBkihKNYKv7G4PZvc9gqpTlItIvxiq+Dw6dRFB/aYSjg
	 VKWzC5gJgf38Xja2Bv28zXxvn6KBCCPJP4hJ/TQusB19JgZr/LXKtj22RPqczFRcd8avJ
	 wNElVIHQQ5WziN6pf7Pzo0eSb5X9gz6bZTgIQwvcYCHvbEDVIA+vC3z6FgezD/RubeqNZ
	 SgVrYYLegxGhddvhpffjz0vz/v2CwCONC9vV6kUtHzLDkbMnTmUpaCuVvLNJvCfF6vFvV
	 /csuxuLRBpA3BxbFqYWwqms8x3LFq/vOxBSO+dpKsJQ53QGYmMHVXAARA0vT2rKN93Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007138;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=rCfDv247zolDm/+i9QmmJ8QoGCqniZ4i/9snvQFmrGY=;
	b=q14iA5gPztHIRoGvOeFvySe3phASoeSPWhlDT8GmILyNFuAykXxWkM8zhMJ7OUXVByjs
	 4N/FdCvS+KbvvR0bhh7GDeTQi0a+SzJwCn2gckjO10YAhnF1btux0+o/7useraj8iHQGe
	 /KAobsEFHb1TOY74ZJQNydS9nMWz/3N2ZNhhXMi/c1mQcfruG2w3fSz7DezdkplidKaEA
	 GNGXhz1JV0Ou7yXmR1oR2xhHmCyL3Xhcr0CI/a+SUIlFY/JAq6XxP2zM4Q3JfllWflz08
	 0sup1lhlcSz3HvagrAWTWJFiqSiTb6x3Bw2zX8XkRYh1czFF6vHPbSH3v0h0hHFb5CQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=mzEBGgbz;
	arc=none smtp.remote-ip=209.85.219.47
Received: from mail-qv1-f47.google.com (mail-qv1-f47.google.com [209.85.219.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A1F8606A31D
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 16:38:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A1F8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=mzEBGgbz
Received: by mail-qv1-f47.google.com with SMTP id 6a1803df08f44-92110499585so7500636d6.0
        for <stable@vger.kernel.org>; Fri, 11 Dec 2026 08:38:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797007136; x=1797611936; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=rCfDv247zolDm/+i9QmmJ8QoGCqniZ4i/9snvQFmrGY=;
        b=mzEBGgbzYK8XgW8q98PA+hofoZYkqi3ZxRxwZpWkTcRKNh5eD2PpVBtCOnzMyxH1dc
         0+Q0IjJh4L7odvVCJPFcAT2OL8IYYhCA7NEyuZtGv1uwTlhJEoacEYffCiN9Q9IepWIv
         oI2oFZE3UpxDzJbHQV0XPg/xjjflPboQ+PHA5MHjpkTtzCg+YnpKG3OrK2EN5E01F55l
         cRHj0oH2iTZ+9xzcjxpc+RPUTNMOMAGth3FCEktVOmGmenwaXloiPJbzEYwv2CuvaU2z
         ZroOup+ZkXSHODiQJy2w1vM+JcEP6tXDOUmfGn3pfMkOnwHYvsNFObmP2K0YjvU8v2oK
         5vOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797007136; x=1797611936;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=rCfDv247zolDm/+i9QmmJ8QoGCqniZ4i/9snvQFmrGY=;
        b=b7uo09brmnZ9eX1LqrsiN0XG5GYLOCcdrfaLd3/L60yYactrad9wP6siAeqh2AMn2y
         XPRZf2QjEuhjtIXFQhu549h9lmfI8hJvfgA/MnKg7FgST6ObLONEl7dWWhFVMi5cEljh
         E6gGCH6QWRm9exJPdnuVwfdm184lzkkdRDhck4Dskp0EQq+uf4zeqzE7DJNNsGkXF6Jf
         F+h+NgZM8sFqEAt2ruY3XR9dZOWcIrkntOHfQ8HMZGTsWJf05z2odKUehcKHp4zTqT6K
         ue7Q+hzalAvER86j1u/Y59XA5Mji4UD4xsPYHra8z+ytznAyLuI7jUE2/zvUDdASCe7G
         a+Eg==
X-Forwarded-Encrypted: i=1; AL+hErGX8rnDSlE4GPQT3rq/OF3n/LZU6yOrLDmWkttaJuayUFfornhLfCdR2/S0I/mMh/FVPW+iAiY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHvPnHSBF4Oc18Y7qsyauXpIhOroPkX4aSIVVErY+vzoVur3WrI
	GLCscqazwpkx+KMHtSrmdHXtzO/ri5x9eFMrb8JL3zV87ftRyPOWpw9bOBdj7S2GjDA=
X-Gm-Gg: AZFdTZfEBv2yXnEx07enzXT0GMTmUUGxJZT5YonH48rAmc044f63ix2igq4QKj1sLX2
	dtIayD2BSN+85mhU2A2hLCVBO5lnU3gE6h8txYIGkPcRjpETM6xY52dn0kOpDMSGKb40ppEMid2
	8zMJxue6vg8CbwOCMfCo/H3wnMxsxaP+7EXf/wkEjK9FST4l2rEqQZHIOGmyIdi034pjRHZkFBa
	nMbqp+S/uYh/5+JX0weapw/vS0hUFH9o/p3ZTgKvMKFWdZzzTdGi4OAsfK2PsvYB5qtbee0Qf8z
	Zl8j3KqLQXv1by1Ry3Mk46umkY5+oEcqtFlMnLAMtt8m3cXHdJi/VK2Cv0F12z9q2m3gvq5Hd1d
	Q5y4Mz9kKrWlQiU009tnuIpw2rWb27ZRyAVKsvWCCnkAk7r3fRjQhqy46xut9iOnGBVvHNXrTwa
	bHYj94vf0wJ+3sLjj0IctzCfSPMbcdVirzxmzn0nHPrJY0jWpFcSJmI1t63TSv2J5QT/yw1bZUa
	1D/5AfxlpK+9wl3/AK1yVCJ8xLJJ3iszJcxUnT7PgOfZ+uNDWSoVom2aq8d/lsoTs6UuRR8jZzj
	CAc+lbAF4i79CcCb58Ux+twj0dGRpzEH5m4eaEejKYHdBzev4mq2EjJssq+ahI0eYRFR4OgWp1h
	ztSIgKog=
X-Received: by 2002:a05:6214:20c7:b0:919:557c:f0a1 with SMTP id 6a1803df08f44-923e53d9292mr46606676d6.24.1797007136244;
        Fri, 11 Dec 2026 08:38:56 -0800 (PST)
Received: from [192.168.50.180] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923e3f1819dsm25179756d6.42.2026.12.11.08.38.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:38:55 -0800 (PST)
From: "Gregory Price (Meta)" <gourry@gourry.net>
Subject: [PATCH 0/6] mm: fix mempolicy bitmap and memory-tier state
 handling
Date: Fri, 11 Dec 2026 11:38:36 -0500
Message-Id: <20261211-mempolicy-fixes-v1-0-25d5529aa0d6@gourry.net>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMywqDMBSE4VeRszaQBCmmr1JcmDitR7yRo6KI7
 27aLj+Gf04SRIbQMzspYmPhaUwweUahrccPFDfJZLV9GGuMGjDMU8/hUG/eIUr72pWFK5zToFT
 NEb8hRa/qb1l9h7B8b+i6blj/PclzAAAA
X-Change-ID: 20261211-mempolicy-fixes-0ba98494990e
To: David Hildenbrand <david@kernel.org>, Gregory Price <gourry@gourry.net>, 
 Zi Yan <ziy@nvidia.com>, Joshua Hahn <joshua.hahnjy@gmail.com>, 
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
 Mike Rapoport <rppt@kernel.org>, Shuah Khan <shuah@kernel.org>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>, 
 stable@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797007135; l=1136;
 i=gourry@gourry.net; s=20261120; h=from:subject:message-id;
 bh=xVvGk1D8Upck0DnQ830LJTmxAlz5UStIPxuPXBYXqj4=;
 b=n7eGU6Z96QfFxzbQTKdfkmMYYyJjSHGTLz0qd0kxy/HlPzxJ5263ew3vHnCth+IOgUNAcH5nU
 lRzwG1RRMa3BhRpd14V1sGOIJRfp5jT24ow8KYhyKufFyWqjROeDeOU
X-Developer-Key: i=gourry@gourry.net; a=ed25519;
 pk=BZWDlx4htkR5KcvGjGtSDfx1tM0E5dlyBR43FEhjWVc=

Fixes for 5 sashiko-identified bugs in mempolicy and memory-tiers.

New selftest for mempolicy bitmap bounds checking.

All fairly low priority, nothing major here.

---
Gregory Price (Meta) (6):
      mm/mempolicy: respect the size of the last input bitmap word
      mm/mempolicy: preserve the user mask when rebinding preferred policies
      mm/memory-tiers: set the node bit after creating its tier
      mm/mempolicy: check the output bitmap size before rounding
      mm/memory-tiers: mark the access-time mode read
      selftests/mm: cover mempolicy nodemask bounds

 kernel/sched/core.c                       |   2 +-
 mm/memory-tiers.c                         |  10 +--
 mm/mempolicy.c                            |  13 ++--
 tools/testing/selftests/mm/Makefile       |   7 ++
 tools/testing/selftests/mm/mempolicy.c    | 113 ++++++++++++++++++++++++++++++
 tools/testing/selftests/mm/run_vmtests.sh |   4 ++
 6 files changed, 139 insertions(+), 10 deletions(-)
---
base-commit: 4c0a6ba4032362f1949e83fdf882d2d288379080
change-id: 20261211-mempolicy-fixes-0ba98494990e

Best regards,
-- 
~Gregory

