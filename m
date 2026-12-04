Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796358060;
	b=LMftbdhpEYDJnouPkBK0Vt7r0JN+8+WL8UiFqR5f7KAoQVbMi4+Um7Gp5aY4ssQ0RLJx
	 zBDCV8lmgaIwsGzaV7GbwsFa+Ha6JcA2Lm42bOftIZQ2SBun0ouZREw45Pwidnqb6tC+F
	 smMQAgoinNuzj9SIoYKBrCL0iJQH+vXg4mHycaISMskSU/5SAxazerYH9RNwfidN6TCk7
	 rO9ZI0vPnjCWKwVMPuwyRIuZCDNpaI8th1YZrRh7J3v51QRMlzD49jYElkkyBOIKL2D2H
	 zmrEPjRzoeNZfMQEe+l6lAmVCnWLJ5zOZ6ajTJtq42UibdVtekqPdPEqfFKpyxU+6nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796358060;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=GbR+BydeClVn3CzVisKklgpbuglB8Wp10kr9CPB/noE=;
	b=Wj0Jf9pDx4S9XEdvq+/g/415jqTEOhT8VEi+RFEYVhSs0Y0fiq1dJZ9iHvD449eVoUOz
	 QsQ21f/H4W8XZivctg5SPr+au2aD4kZyLSbXwsFOPGgdPWL1GRJ+Kirxy31SRhBBonTmj
	 B3Em37SKWWSi+jZpQe5eNs/kaISEABQ6rKfS4p+t7HuBOHoH9pi+hrXOehGMs9HeOzR5S
	 ACQUYMKHIPeh8uzUhrA+HWeQu+UTnFnQ1PsF5lGJ3nYZ2nguV1VrTuHIBH2yh5ojRBbgp
	 jQ0N95fTVjM7T5skget6l9Qc18SA1VQiKBT/cGbcqGl2IkPxxoNfiuaNwYZomZokAaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PSNSbKsA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EBF7606A322
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 04:21:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PSNSbKsA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 015231F000C2;
	Fri,  4 Dec 2026 04:20:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796358060;
	bh=GbR+BydeClVn3CzVisKklgpbuglB8Wp10kr9CPB/noE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PSNSbKsAxevn+c1MUwZ6ERCkV5TzPY4lyOeU43qSLjYrrwTuFEfyf0b8B+Bj3al18
	 7qamkYt0ukNIZhbMseAoLLaujB93m2RMz4H/MOnzKNkoMEGOLIKp5t/EThiGq8HpIh
	 PjLZSZsCZ8YA9J8qQho1Cg66CsAQEmedGDjfNro7Rle14K99/NLZCY3R+KX4uaCsw3
	 SHiEXECOxW89yKWBWiXgO1wQEo20yUaT+/PFC/Sp7uQFBbtDwY9T9gQwjUdPMMVAj7
	 0lwVRDVLTyeIvmO3p2qymQSjdrsgRh07adXvzuosGBS5cgi9ARNqi17tIKMjWpAgUS
	 x1uBcmQIlWLJQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Shivank Garg <shivankg@amd.com>,
	David Hildenbrand <david@redhat.com>,
	Oscar Salvador <osalvador@suse.de>,
	Adrian Hunter <adrian.hunter@intel.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Alistair Popple <apopple@nvidia.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Ingo Molnar <mingo@redhat.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Kan Liang <kan.liang@linux.intel.com>,
	Marc Rutland <mark.rutland@arm.com>,
	"Masami Hiramatsu (Google)" <mhiramat@kernel.org>,
	"Matthew Wilcox (Oracle)" <willy@infradead.org>,
	Namhyung kim <namhyung@kernel.org>,
	Oleg Nesterov <oleg@redhat.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y 4/5] mm: use folio_expected_ref_count() helper for reference counting
Date: Thu,  3 Dec 2026 23:20:48 -0500
Message-ID: <20261204041943.2537281-4-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204041943.2537281-1-sashal@kernel.org>
References: <2026120239-shank-trekker-0b72@gregkh>
 <20261204041943.2537281-1-sashal@kernel.org>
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

From: Shivank Garg <shivankg@amd.com>

[ Upstream commit a984f16fba2cbadfd8f3310cf506a484dc5bdeb6 ]

Replace open-coded folio reference count calculations with the
folio_expected_ref_count().

No functional changes intended.

Link: https://lkml.kernel.org/r/20250611052706.515408-2-shivankg@amd.com
Signed-off-by: Shivank Garg <shivankg@amd.com>
Acked-by: David Hildenbrand <david@redhat.com>
Reviewed-by: Oscar Salvador <osalvador@suse.de>
Cc: Adrian Hunter <adrian.hunter@intel.com>
Cc: Alexander Shishkin <alexander.shishkin@linux.intel.com>
Cc: Alistair Popple <apopple@nvidia.com>
Cc: Arnaldo Carvalho de Melo <acme@kernel.org>
Cc: Ian Rogers <irogers@google.com>
Cc: Ingo Molnar <mingo@redhat.com>
Cc: Jiri Olsa <jolsa@kernel.org>
Cc: Kan Liang <kan.liang@linux.intel.com>
Cc: Marc Rutland <mark.rutland@arm.com>
Cc: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
Cc: Matthew Wilcox (Oracle) <willy@infradead.org>
Cc: Namhyung kim <namhyung@kernel.org>
Cc: Oleg Nesterov <oleg@redhat.com>
Cc: Peter Zijlstra <peterz@infradead.org>
Cc: Steven Rostedt <rostedt@goodmis.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Stable-dep-of: d369ba5a46c6 ("mm/memfd: handle GUP pins more reliably when write-sealing")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/events/uprobes.c | 3 +--
 mm/memfd.c              | 3 +--
 2 files changed, 2 insertions(+), 4 deletions(-)

diff --git a/kernel/events/uprobes.c b/kernel/events/uprobes.c
index 126be12dc9b0f..80aa6c9150d34 100644
--- a/kernel/events/uprobes.c
+++ b/kernel/events/uprobes.c
@@ -430,8 +430,7 @@ static int __uprobe_write_opcode(struct vm_area_struct *vma,
 	 * there are no unexpected folio references ...
 	 */
 	if (is_register || userfaultfd_missing(vma) ||
-	    (folio_ref_count(folio) != folio_mapcount(folio) + 1 +
-	     folio_test_swapcache(folio) * folio_nr_pages(folio)))
+	    (folio_ref_count(folio) != folio_expected_ref_count(folio) + 1))
 		goto remap;
 
 	/*
diff --git a/mm/memfd.c b/mm/memfd.c
index e41dd806ac502..5ca501e505ea7 100644
--- a/mm/memfd.c
+++ b/mm/memfd.c
@@ -31,8 +31,7 @@
 
 static bool memfd_folio_has_extra_refs(struct folio *folio)
 {
-	return folio_ref_count(folio) - folio_mapcount(folio) !=
-	       folio_nr_pages(folio);
+	return folio_ref_count(folio) != folio_expected_ref_count(folio);
 }
 
 static void memfd_tag_pins(struct xa_state *xas)
-- 
2.53.0

