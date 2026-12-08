Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796720718;
	b=mmm45LAHLIW3fgtzMCBzpgFGnAmWZ3ISSGSbjMIuzm3BGyCNgszUwNIkCzbpYu4Z3nYP
	 TFmHQcGN9UK1SsB+NWSd4M5Bt7zxBwqNiqOFPEKmOdPvL0jC9MSFkSQCdOMgP5HqyhM22
	 4/sxNV2mckbJ8mBhIlkYPRlxB/4HQKgxTIsPNdbfGiLdyY0+gNgwamRkZFJsyGHHy7C0s
	 W295rD/U35TkmLlD/wgqtpdSQzo88q3QWxR8gMUSSkdfxQgx0u9faYDlgTqnwKUyiQw74
	 9jC0Q76w8PC/SuDy1VydxEsQ8VMB3CWLYLWOSSHqKb+qVzQXDBp5+bPcaZoDLkxprDg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796720718;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=5ovQZpCsXKOXtCH4NBlb5/DolA9Rg42O02vmJwMPsfE=;
	b=Jf7vwVklDWtqbUAQKFBIqFmojrRHg/1Tl4I6Fl0FrfzlKu2xSiDABI8TJYEUYGFhQXd3
	 50d36mm0Agfy4pn26+g1qPdy535ErJtpB7cInRvF+EdHZhCYalyXqcFxtSCdlG8X+lLg2
	 X4I5f2VIWEv3x0PYbefNY0yunMeh1mi/7vYwpJTF3ETCpHJRbA8cnPtgTCNn1BuUG9Gpm
	 7bG1XyRI4BETukU6aVx81pIxHSrisYxGRbC2t/U3r7pCygjTul/TLlFmx3SL4yjhGBaIL
	 BCoeaCJ9sJGEzXJmkOYOtTGV+S4vbkMUS4v9a5/uQZkiu/qkJoo4A30e0z0x8dLO17w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bam3brNC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7228E606A31D;
	Tue,  8 Dec 2026 09:05:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bam3brNC
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796720718;
	b=mTE4F6q8z8TohitGt1NW+mZXqyRetA4qzoAKzH1LtGspTpGJmLOF87nbHW5iW0NwWVyA
	 MY53SJkobt+Xyl/+Ktb04eR2g0xOrn8fD+pTXXTQqvckZ94roUET8XdUhSj9RGP8ADiEG
	 ENfbwETC3Rcnh8gwJUcakhiyeiq4WgxiBCU5LfxC6Xp5EWKd8FTmtKddKy1rmW6dTtH+q
	 tpQQvJyN9pF3/kCis/OtLe005SiQwK3Azwbb3NkotuXBFFpYpKdDsmkTK8/pvWNXDfB0l
	 i3tn6HAOyZls/eKxNPcYNZ+G/j1jvcIYeECfOc92/B+HfnPs9yc8TejY6jJdZ9AIzmw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796720718;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=5ovQZpCsXKOXtCH4NBlb5/DolA9Rg42O02vmJwMPsfE=;
	b=OIHMlR69p69B3NgR5496I4a1UsQy9qzwluQSFNytRM4wetYz2FKbss7k13tE9e3XwtEI
	 /vfVh3QgxZlu24qy+yJ0LVWtgRqc/yE1X3C69KE6/cYMUWvSaCLcpHsiJlMG9GTN+ZIcF
	 s7P4bkc5QrkrD/D/lTCBXUHMwqINzVOCJEZJAbmt8URiMg1uNTXkgEDUf6L+Jqjw90e41
	 7KfCbmYuRW/z240mTV0VuAumlMwW3tO/p6XDdo3ThgVqhFUHk9IKQgSHBg/vbWcTGj/qm
	 zGRzWhwCvmzYXJvvVlpKkb3/MeKj8IOoeEKXRhxaVcGuaAapjLUi7yiStzU0B1fDjLQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 77F991F0092B;
	Tue,  8 Dec 2026 09:05:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796720718;
	bh=5ovQZpCsXKOXtCH4NBlb5/DolA9Rg42O02vmJwMPsfE=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=Bam3brNCsHOQ9IA7Wkj1CMmtEdreDJK8OfkbJnRc69a1UTHaLLSybYJLgguOtN/l2
	 /3jwDMkxrNEr2AQmKalLQeUeDF3o1ewGhv5Y6CZibj5vgPX2yuxl/CGBwjfAAKtD9x
	 Fw5BONoE3tzLfCYiGCZBacyerxReT20TCWem4cW6yVZ93ZrUVqh8oTnpvWpvkp4GG2
	 u76CcW80bpZTz4Mvxj52itZr3nCcTlmESTzYPuMloehF6SW2Pl2YULEWJWH97/jB/D
	 61uv+apkbtHzALZItO2NNpWswB5paiiBbNlSBZWzWu9CmV8mZa/J0rA0SMJ0A2Y6Kd
	 s4oBI3+benKvg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E933A51232;
	Tue,  8 Dec 2026 09:05:16 +0000 (UTC)
From: Miao Tianzhong via B4 Relay <devnull+3514767322.qq.com@kernel.org>
Subject: [PATCH v2 0/3] kunit: add attribute API tests and fix two
 filtering bugs
Date: Tue, 08 Dec 2026 17:06:00 +0800
Message-Id: <20261208-kunit-attr-v2-v2-0-f40884465e4c@qq.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMTQqEMAxA4atI1gZqwN+rDC5qTTUKnaGtIoh3t
 6PLb/HeCYG9cIAuO8HzLkG+LoHyDMys3cQoYzKQoqog1eC6OYmoY/S4E7ZFZcu61taoFlLz82z
 leH6f/nXYhoVN/E/gum7DSulTcQAAAA==
X-Change-ID: 20261208-kunit-attr-v2-916f577afc09
To: David Gow <david@davidgow.net>, 
 Brendan Higgins <brendan.higgins@linux.dev>
Cc: linux-kselftest@vger.kernel.org, Shuah Khan <skhan@linuxfoundation.org>, 
 kunit-dev@googlegroups.com, Aveline Noir <jm5905938@gmail.com>, 
 Rae Moar <raemoar63@gmail.com>, linux-kernel@vger.kernel.org, 
 Miao Tianzhong <3514767322@qq.com>, stable@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796720760; l=3484;
 i=3514767322@qq.com; s=default; h=from:subject:message-id;
 bh=3q2rKKkJQuHf6OGXiOFQaVQdjQn95F9Ui0LmGmcrVJo=;
 b=/NQpqgOOMSZOD/zjKqLQp+SlSYgSYl9ELqo9uwoulmbCP9muZfv3vnu5Fbxg3g9qXlJXxL5Im
 iBt4QpPFZwlCZjiMr6KakOvyOIz2dQnjzCmzZYLzgrWsF3CzS7gCvan
X-Developer-Key: i=3514767322@qq.com; a=ed25519;
 pk=VaXiL+9MRiErF9XrJB+1t1IDrfFIVne11twJP7ImNgY=
X-Endpoint-Received: by B4 Relay for 3514767322@qq.com/default with
 auth_id=1791
X-Original-From: Miao Tianzhong <3514767322@qq.com>
Reply-To: 3514767322@qq.com

This series fixes two bugs in the test attribute API and adds unit tests
for it.

Patch 1 fixes parsing of the kunit.filter= list when it ends with a
comma, e.g. "kunit.filter=speed=slow,".  kunit_get_filter_count()
counted the empty last segment as an extra filter, and
kunit_next_attr_filter() then left the cursor at the start of the string
instead of ending the list, so the same filter got parsed and applied
twice.  Empty segments are skipped now, and the executor stops parsing
on the first error.  It also rejects a list that the parser did not
fully consume, like "kunit.filter=speed=slow,,", and a non-empty list
that has no filter in it.

Patch 2 fixes a NULL dereference when filtering on the module attribute.
kunit_filter_attr_tests() looks at the attribute of the test, the suite
and the default value.  A test case without a module_name gives a NULL
value, and attr_string_filter() passed it to strcmp().  The handshake
tests and the Rust KUnit tests in the tree leave module_name unset, so a
kernel with those tests built in panics when it is booted with
kunit.filter=module=<name>.

Patch 3 adds lib/kunit/attributes_test.c.  It tests filter parsing,
including the error paths and the trailing comma case, and the speed,
module and is_init attributes, including the fallback from the test case
to the suite to the default value.  It also adds a regression test for a
malformed filter list to executor_test.c.  The executor tests already
cover the integration path through kunit_filter_suites(), so this adds
the missing unit level coverage.

Tested with:

  $ ./tools/testing/kunit/kunit.py run --kunitconfig=lib/kunit
  ...
  Testing complete. Ran 134 tests: passed: 127, skipped: 7

Both patches and the tests are clean with checkpatch --strict.  Without
patch 1 the four regression tests fail, and without patch 2 the module
name tests panic.

Thanks to Aveline Noir for the review and for testing patch 2.

This is my first series for KUnit, so please tell me if anything here
does not follow the usual conventions. :)

v2:
 - Fix the parameter name: it is kunit.filter=, not kunit.filter_attr=.
 - Stop parsing the filter list on the first error, so that a list like
   "kunit.filter=speed,=" cannot pass a NULL cursor to
   kunit_next_attr_filter().
 - Reject a list that the parser did not fully consume, e.g.
   "kunit.filter=speed=slow,,".
 - Drop Cc: stable from patch 1; applying the same filter twice is
   harmless.
 - Mention the handshake and Rust KUnit tests in patch 2 and add the
   Reviewed-by and Tested-by tags.
 - Use hweight32() instead of a private helper, give the parameterized
   tests unique descriptions, and drop the print smoke test.
 - Add a regression test for a malformed filter list to executor_test.c.

---
Miao Tianzhong (3):
      kunit: fix filter list parsing with a trailing comma
      kunit: fix NULL pointer dereference when filtering on module
      kunit: add tests for the test attribute API

 lib/kunit/Makefile          |   1 +
 lib/kunit/attributes.c      |  27 ++-
 lib/kunit/attributes_test.c | 449 ++++++++++++++++++++++++++++++++++++++++++++
 lib/kunit/executor.c        |  20 +-
 lib/kunit/executor_test.c   |  55 ++++++
 5 files changed, 544 insertions(+), 8 deletions(-)
---
base-commit: 36727e33dc6a7655d52370afb22696a0b418d70c
change-id: 20261208-kunit-attr-v2-916f577afc09

Best regards,
--  
Miao Tianzhong <3514767322@qq.com>


