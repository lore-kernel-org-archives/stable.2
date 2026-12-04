Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796388292;
	b=X7fGV7+tB2X0CefxOh7wXKsF38/fMmJmC8mcZLYnWC4lbUQq7zA1g06HiAXxUq2HTiAb
	 ejJfQvTvGplFHfTAr6YRKn3sKLUQyf0czlZx6E0Cz4mHja529ytw3xX4KfyPVtfhBLf11
	 05Skk+G550MrH9wVKZ4fhP6xgChZAeYZepoeGsV602hpL51cgbEkrLOzchJeXMWF+TBJ6
	 56vePGFA97gyTRY6hW5bTMeEge86hcvHZn7hGKx+WKShTVOKbvHQ02FZhQKU/Lolm+0Sy
	 W+/nq6mjV0rOjJHy6lGZ5jHMKDMx22hzkwgeh+ZUHBxrGVIgRKe9jrQYSe0CgrUlRcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388292;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=x7WqydxF4e5GRlKvuvAWQa+jWEluqOtkDYNFVVV2Cxc=;
	b=KeQMUVs5Bm6q10eBdJNsIreSkTYV+mIrnM4W7qfKrXFjbxGg1Dt5ewq9kowOOf7qrNak
	 8bMZpKIJMUziPynEk9DXhbRRIQDfiFzvjKt/W6RiCAzyZqkaS9JDYAysHrtoGnmn1VR4n
	 VCw+6RqRFMEkaIJLX9N32iqOaNpt5LO0GglNxaUnj6/YCRDLF4O+3TfeL6HTQoUAAzENU
	 1k8D+O+wkDlOEd6SH7TmNlfprT9ANW31kcKwr9sAsrcdnSZj17C2m5Ip0/jw26zjx97Si
	 MDP++5iJe0la5xLKFDETm06QdBk/gMuQpEXwdur2oXqTWZX2Tgp3ssE8zJYi5+MqrJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=okSkzVv1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 592FF606A32F
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 12:44:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=okSkzVv1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 22BB01F00936;
	Fri,  4 Dec 2026 12:44:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796388291;
	bh=x7WqydxF4e5GRlKvuvAWQa+jWEluqOtkDYNFVVV2Cxc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=okSkzVv1jWF9womCkOx4QS3sbF9gf0S4Yk++SddaXgaFSnqws91EF+EVITqUqR++F
	 l2vOcZTeRrh52kreYwl1NnZ0tQ7/nJVxHtxtZYlYAOdTrPVnBQeAhI96cm2TU+gSpV
	 r34ccE3T90VzqhqEhz5fLa7LG3NjCVxfmJzIXv+M8lBM1TE1mtKIvQmJ72Jbn+iPsR
	 n4F65WrvSoSM3EYTZ6GaCRPNJyFeGD9JCmy/iWPiV0+DrWMfxgnvusTCMnxN8jvRqx
	 Lbtn79zw5zdChdTRPPeStKt7DvV8b4StS41kcFeF+x52E1Tx3cAsG3gcDH4Cc8vEKd
	 I2slit53QT08w==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Jan Glauber <jglauber@digitalocean.com>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	"Huang, Ying" <ying.huang@intel.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y 1/2] mm: fix shmem THP counters on migration
Date: Fri,  4 Dec 2026 07:44:48 -0500
Message-ID: <20261204124355.3064748-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120240-antibody-librarian-f579@gregkh>
References: <2026120240-antibody-librarian-f579@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Jan Glauber <jglauber@digitalocean.com>

[ Upstream commit 0b52c420350e8f9873ba62768cd8246827184408 ]

The per node numa_stat values for shmem don't change on page migration for
THP:

  grep shmem /sys/fs/cgroup/machine.slice/.../memory.numa_stat:

    shmem N0=1092616192 N1=10485760
    shmem_thp N0=1092616192 N1=10485760

  migratepages 9181 0 1:

    shmem N0=0 N1=1103101952
    shmem_thp N0=1092616192 N1=10485760

Fix that by updating shmem_thp counters likewise to shmem counters on page
migration.

[jglauber@digitalocean.com: use folio_test_pmd_mappable instead of folio_test_transhuge]
  Link: https://lkml.kernel.org/r/20230622094720.510540-1-jglauber@digitalocean.com
Link: https://lkml.kernel.org/r/20230619103351.234837-1-jglauber@digitalocean.com
Signed-off-by: Jan Glauber <jglauber@digitalocean.com>
Reviewed-by: Baolin Wang <baolin.wang@linux.alibaba.com>
Cc: "Huang, Ying" <ying.huang@intel.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Stable-dep-of: a2108a958143 ("mm/migrate: move NR_FILE_THPS on cross-node migration")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 mm/migrate.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/mm/migrate.c b/mm/migrate.c
index 0f3af8eb6356c..2ba17adb14134 100644
--- a/mm/migrate.c
+++ b/mm/migrate.c
@@ -480,6 +480,11 @@ int folio_migrate_mapping(struct address_space *mapping,
 		if (folio_test_swapbacked(folio) && !folio_test_swapcache(folio)) {
 			__mod_lruvec_state(old_lruvec, NR_SHMEM, -nr);
 			__mod_lruvec_state(new_lruvec, NR_SHMEM, nr);
+
+			if (folio_test_pmd_mappable(folio)) {
+				__mod_lruvec_state(old_lruvec, NR_SHMEM_THPS, -nr);
+				__mod_lruvec_state(new_lruvec, NR_SHMEM_THPS, nr);
+			}
 		}
 #ifdef CONFIG_SWAP
 		if (folio_test_swapcache(folio)) {
-- 
2.53.0

