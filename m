Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797899134;
	b=ROu8SwV507z8mS3tlNA+58gAFfX/XFyIEMxW00EtLq0CQUZ4xESj8XrU4K9dW4FmetCK
	 gqi8U80SRJReu9wytl/alnbNWV+MAQGk1MB3Hvp6jtTrO8b/16PGuLGjmt4dLFk02FmmM
	 vXmewF6RSGi0PcNCZiZT9/je0Fhk4YhEDpOm33CzPyrHGN5oJGYLE4WdN4XAtJMN2wx2Q
	 UQ31UP0LdWv2cihOovm16y9mU+S4L5pV1GUwmrir5bpYHyL9OT7zRVHGoTAEFoZVX4iuC
	 TgZZ4Una6s4LJayHzfajKr47GwfuU9jKy6ZA3/2YYxUi1jYZP7dJLisaY3wg3Ss7btQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797899134;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=bZd82/g5hCA4t4P+gzOGfLdG3IJvImGVcFJbRKjVLGc=;
	b=xotCYKMoH0yVlr3iHTCLPwvFHCsq46/kRAhfd06Pm+el3/HrBdsXZuql8DFbz3MR3bcn
	 Gp1PoocpHnkYZlrxpIye3iMlolRlti7m+bjdwqLj9m3CHCIwCgiRmjKcGIYb6Wv+3gpR/
	 /tXYwaum4gtoMk/7DOC9TrpndHgDbIzHbgznHfTrVjY7slnIsS3Ul/jVRZbOEdV8skTaT
	 +BjV9PFVAFsVHptTnGs/yAvDLtYjmXzdIsPtgNj2nqs5vXUQcRoe3k1Zxqi6zYFzDTjgu
	 VSERmM0h1DaclGXqC930Bgv/+UuID9Z5tySpCFF2UqwOGGijCxVYhAmCR0hRvULzFkA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ofzX+woQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24875606A31A;
	Tue, 22 Dec 2026 00:25:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ofzX+woQ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797899133;
	b=tPiHSEIyPmtAan8OJOgc3N/yrUWQh+XzTgvIGic3Xv42cPsZ2coRRjm1e0XrTQLDgQkt
	 47AaHQp+m0MBrdtSTsKSrSycf+Zwo1cK/HOM1VFD+ygTk/knvAe9H1j0fwBs77JXV2Vi6
	 kkEt+H9ko7RyM/3pZO2qBQvVBqYDGQGpyrHOR6pm3ABnjo7IZ3caUrJdxQhunkmLvlQVA
	 SrzFUP95p2EuN0CAAbp2tox7D46+jvx4nsIrU2R6Em/lM/2nw3gwrdUBTIkQuO+gZAqCB
	 M6P+4kwSE0tqoZK1mPaQSYeUHSbXJOYlKL57v8uLWTXe/V99VIuG7Nqdy/Oa8zBdXzA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797899133;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=bZd82/g5hCA4t4P+gzOGfLdG3IJvImGVcFJbRKjVLGc=;
	b=hac7VdGjYKpzFeGoIr8bht5yGmmJpgeNYbGIZF/+jRtYQOymPCp6OZXgX0sxRWuVE4dL
	 GmEaLfeMF0ciX6MLqPcxPkcuK6ySYG5PRu8x3Lb1NHIUf4f/rUZ/T4N4r4EOg+fztNiVT
	 lHVN67xrHOiQuZyM7xBLV8WloHlnR2M+vvtp/owtMLo307FFyeHqMqxipejvepQ0vGd9r
	 XxuwSHUvfRs6jje9F/Q26DoPRs0ChCjEy6tZgDI2+WtobSJHWjB9ZsNFuo3WGy4yrSoZY
	 PGgumpKGuDULLzMxmIJM1ZKiWeoqmfgTFXLK/hEMaI7L9UIrKQduGQNCL3eV2FPXQjA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3E5A11F000DA;
	Tue, 22 Dec 2026 00:25:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797899133;
	bh=bZd82/g5hCA4t4P+gzOGfLdG3IJvImGVcFJbRKjVLGc=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=ofzX+woQG+0U1e53dCFMD/MFqxNxXRprL5+r3KpZ+tKAdRAcP9ARVjP3O2su+Qn1I
	 yTS3IZ9Ydt2XlCAEheunQPDIB+uQzikw07tBNhjSdA4ffeuEWVA4jCMZsVCp8R800R
	 +OImsANHlAc2L61xe9B/uA5BiNpQEF6cD9UcA304yINY1tbEoudzF9zRbk72G8sDXm
	 QbFI6SdtFIPYl295qSG6qSJ6xH8erDclRQ/dY+bPKTrKr3xyeTX7sJnfpXKsvASJHK
	 V8NiKJwjXE3FxwNbq5zNFm2Zf/qTEVInUAu7Lkw8V9SjemArGjcYtotTqvgNA4w/EH
	 cE1xhsOU434zQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9155A56521;
	Tue, 22 Dec 2026 00:25:32 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Subject: [PATCH v6 00/11] ntfs: compressed write fixes
Date: Tue, 22 Dec 2026 01:25:29 +0100
Message-Id: <20261222-b4-ntfs-compress-fix-v6-0-3390e58438d8@proton.me>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/43RzW7DIAwH8FepOI8NEz6SnfYe1Q5AnIVJJRWkq
 FOVdx+klyhapB1tzE9/yw+SMHpM5P30IBGzT34KpVAvJ+JGE76Q+r7UhDOuADhQK2iYh0TddLl
 GTIkO/k45qgG0bgTjmpSv5aW0V/b8+azTzX6jm6tVJ6xJSG00wY21Vcm31Q14n+vA6NM8xZ81W
 IYKPTNwYH9nyEAZRaGdsh0zXdN/XOM0T+H1gqRmyHyLHCySeUFkazrVMiGN0Xuk+Q/SFMRaZhq
 pjFHI94jYIvIAEXUdMG3b9UyDhD0iN8jRXbKs64Duh05LLcBtkWVZfgEoslAP/wEAAA==
X-Change-ID: 20261121-b4-ntfs-compress-fix-2e6f17734027
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: ntfs@lists.linux.dev, stable@vger.kernel.org, 
 Ernest Borowski <ernest.borowski.git@proton.me>, 
 Baolin Liu <liubaolin@kylinos.cn>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2833;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=UMTTpKpUbU36NQUER95sOQTt5/l9J/DS/iCE4GBshII=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmzNw5VV90p+9WTYzsuMncb9bH/o3/aXKsJmumrqWduL7
 M9GT8jsKGVhEONikBVTZOn4fyPEJ+Tbp2VxWn0wc1iZQIYwcHEKwETatRh+swj+/vDy0yctr3i9
 8rnlpqw2fm0pwTeufZ9l83zisXthGxgZtuw5ZHQ0nt9Juu/x47o+lyMlkeuOMsuG92xheazE2i3
 OAgA=
X-Developer-Key: i=ernest.borowski.git@proton.me; a=openpgp;
 fpr=88FFD8544C54F6F2A65E2A8E730769A37A6214FF
X-Endpoint-Received: by B4 Relay for ernest.borowski.git@proton.me/default
 with auth_id=1589
X-Original-From: Ernest Borowski <ernest.borowski.git@proton.me>
Reply-To: ernest.borowski.git@proton.me

Writing to a compressed file on a volume whose free space is fragmented
overwrites other files, directory index blocks and MFT records.
ntfs_write_cb() asks for one contiguous run, gets a shorter one, and
still writes the whole compression block there. Patch 1 fixes that,
and the other patches fix bugs found while testing it. Patches 1 to 9
are unchanged since v5. Patches 10 and 11 are new.

Each patch has a reproducer in https://github.com/xerrni/linux-ntfs
(tests/ntfs_compressed_*.sh and tests/ntfs_punch_hole_errors.sh), run
with KASAN, lockdep, UBSAN and fail-nth at every allocation site. All
fail on ntfs-next and pass with this series, except for a double unlock
in ntfs3, which one of them mounts to compare the data. It is fixed
by [1].

This series conflicts with the delalloc series in
ntfs_non_resident_attr_punch_hole(). I will rebase whichever lands
second.

[1] https://lore.kernel.org/all/tencent_DEBEA5691557400C67C2D73D54FA91054305@qq.com/

---
Changes in v6:
- New patch 10: the runlist of a damaged file can end after one cluster
  without anyone noticing. A compressed write to it then left a run
  of negative length. New reproducer:
  tests/ntfs_compressed_short_runlist.sh.
- New patch 11: writers that compete for the last clusters no longer all
  fail with -ENOSPC when there is room for some. New reproducer:
  tests/ntfs_compressed_enospc_race.sh.
- Link to v5: https://patch.msgid.link/20261221-b4-ntfs-compress-fix-v5-0-517df975741c@proton.me

---
Ernest Borowski (11):
      ntfs: allocate and write a compression block run by run
      ntfs: allow index root resizes in compressed directories
      ntfs: read pages past the initialized size of a compressed file as zeroes
      ntfs: do not consume delalloc reservations for compressed writes
      ntfs: fix compressed writes past 2 GiB
      ntfs: hold mrec_lock while a compressed write updates the mapping pairs
      ntfs: do not compress a file that has clusters allocated
      ntfs: keep the old compression block until the new one is in place
      ntfs: restore the runlist when a hole punch cannot be written
      ntfs: check that a one-cluster extent covers its attribute
      ntfs: reserve the clusters of a compression block before allocating

 fs/ntfs/attrib.c   | 151 +++++++++++++++++++++---------
 fs/ntfs/attrib.h   |   2 +
 fs/ntfs/compress.c | 262 ++++++++++++++++++++++++++++++++++++++---------------
 fs/ntfs/ea.c       |   9 ++
 fs/ntfs/file.c     |   9 ++
 fs/ntfs/runlist.c  |  57 +++++++-----
 fs/ntfs/runlist.h  |   6 +-
 7 files changed, 357 insertions(+), 139 deletions(-)
---
base-commit: 2b1076d090983d56320f6054f2b6c2141997429a
change-id: 20261121-b4-ntfs-compress-fix-2e6f17734027

Best regards,
--  
Ernest Borowski <ernest.borowski.git@proton.me>


