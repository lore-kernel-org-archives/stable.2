Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796719331;
	b=jMy5cXhb8ogsmNsE+yR3KuqPWcA5mE6jOeKNGPIamw+5t0PsaClbIn+g7OP1hROMWU0C
	 5O4oMxILtJZKwFpbYUSFmlJJFjduoaPTayDezP8pDFq6i3SwWKK1v/ABSytRH9eHBiIU5
	 yG03aN3hNQW64q8j1x+Dg4t231/bpQVb3ded6o6grZefBB9LnHVcTNm5romT0yiZ36Iio
	 gdEOOZOzevpV3Bu6w/Trby06YeuJe5Np7k/LcHa+pgzJDd2hf6ciJ7Luuh/g+n/9P6pL/
	 zEXd4NkxQP2Bo/M/CGxiuEypXue9Q7pmLfj24AYK7knptkRwOvTMT5ENXm7FDsxTl9w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796719331;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=GOEZCCPr2Ij33RN3PsXd0NyuNnipC2XdLt5AvRV+hBM=;
	b=r6+3WIl9Yn0/k8pFcdFArU/rDCSOcO/SmoYGH/Pi3WUnJgww7ze5tOMqmEl/85MAcqki
	 1E5ckLM8ycLEGNFzlDdf7xCROdwsHSAaevuF3XAMfOV7sXS1bflhg/72J+6IhMcy9hwZp
	 i6foOUOrQuvgqJRSDzGQkXhzaB/+mY5IdBt+nnM43sOCYyiZvgWRAroi6jQBPocVmidt8
	 HuiGcwXpTKNrHNAa56/aRrzQ2wphCKWVpy4PIURQZ84Xtoxdhh9ZG7XCBwMHORQZ/7ZF+
	 QfMa5SVU7WozRDd47tMxCPRPFKdsVVZ225HIa4/4fO1E/dRLYjiykDBfvHPaW0bu1iQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="K1q/k/mf";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36AF0606A31D;
	Tue,  8 Dec 2026 08:42:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K1q/k/mf
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796719331;
	b=W8RWYw5UiojZBKfWP9OsrM04/v7SP5LFmpk+Ug8vUfvy7zFGQZdQ7D9IZrb74SkglRU5
	 SpP0cC5hbJdkr786EuT/uJTZCQsaXA8DDPxcbRLCsBlFN8Zfh33+xu9kMC5BLhE6r02e1
	 xq+mnlAf17uJlzFz/BOvDo986sXkRtFZbI56YJobcbQreqvayxhgxrqexZ7hf9yl+4hpP
	 /Qp/EbvRJOM7yEWgkLWrNdtAW5LWoCYgyiVF7M2+0ES/XBqY3ouedB/fttC7+M2Xqmo15
	 5WHrll1MhWuLpJBDBohs3D8RzlklttX60gc2glul7WWabOwWsj7+1EAgZXskXeB7wIg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796719331;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=GOEZCCPr2Ij33RN3PsXd0NyuNnipC2XdLt5AvRV+hBM=;
	b=seJsTPG3yI3lGJPnimRj/NJloiF5C7o61puNnEnCQMpnCZqPWLdZINaXYFigDegnhx9R
	 R4yW7rxee7Bf5NXxfhTWXWbgUMacmujU1W9Wgqona80Kp1PE/jS9VylrS3hBmFYe0uxMW
	 +gdBCoYYDoeG8aBtJjl/G4FsEYx6SFDkgp0Xnv9M40YjuZ0BTxY5wL87geDDYTpJZQg/n
	 eUQ5egkGt9n5umV9XQbxPdmYMouqStmuKszZNEv/0wRTl6NrnBYrHk/UTS6zVTl1oBCFJ
	 xQsfr0Y5e/ws4Km3vDp1870K1jF1QsfGQ+JdY58uUn21A3RjvJB4CMEDKIAuuP1yVHg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8100B1F00A04;
	Tue,  8 Dec 2026 08:42:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796719331;
	bh=GOEZCCPr2Ij33RN3PsXd0NyuNnipC2XdLt5AvRV+hBM=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=K1q/k/mfNYcehvpoaWQrYe1y+jZTS68bsw4Gq/+9SBd9jFXJQT1+yXZIrJV4l5z/R
	 1Rp+GBXhQQWrkQUyaff5edsjEgIPwh58n4U7ye9BvOfIIhDcJNpPJhll/eVE947F2z
	 tlUIYQIloLp2ObkojSKe1ENpIpLQtBmzqIkxum/OMC0V+aifGbT7X/REafHqnqj0Ht
	 juX1VXGSdVE5FCndlWUftWJxtuGDirD3zpLhqn5bie0QrBQiLwtQLWBYxbxvohRG/J
	 sRJoCIKgQVnsCIAfIn97z5tE1IYYszpIAO226OFYAF0EezaZh6K9FO13iQceh5zTCs
	 sZFI3AfW6SErQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0E7F851201;
	Tue,  8 Dec 2026 08:42:10 +0000 (UTC)
From: Pavee Zheng via B4 Relay <devnull+pavee.zheng.gmail.com@kernel.org>
Date: Tue, 08 Dec 2026 16:42:06 +0800
Subject: [PATCH] get_maintainer: avoid double-encoding UTF-8 in --json
 output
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
Message-Id: <20261208-patch-get-maintainer-json-utf8-v1-1-5911b1310956@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWOQQ6DMAwEv4J8rlWIKEX9SsUhCYYElYDs0FZC/
 L0JPfgwq9WsdxBiTwKPYgemtxe/hATVpQDrdBgJfZ8YVKmaSpUtrjpahyNFnLUPMR0xTrIE3OL
 QYl2bm21VY+49QZKsTIP/ngPP7s+ymYlszNbcMFoIDetgXY7yE/Q55a/kvs5aIjEcxw9QBVAAq
 wAAAA==
X-Change-ID: 20261208-patch-get-maintainer-json-utf8-44b5c826b7de
To: Joe Perches <joe@perches.com>, 
 Andrew Morton <akpm@linux-foundation.org>
Cc: Sasha Levin <sashal@kernel.org>, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, Pavee Zheng <pavee.zheng@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796719329; l=2927;
 i=pavee.zheng@gmail.com; s=20261203; h=from:subject:message-id;
 bh=cD+UwdMNKiddt0uY+qeHZx2OSyY+O3N5fSodD9Vj/9g=;
 b=PpEaAyPEjv+EaCOi/+3NNOL7cMRyE66GmLHu1Z412VzaAGklDH/bA2ZiHgAUZUJJGK3zh5IZp
 az352/2Is9hAQRGVFu+zstBYGi/frhHnXwWxM23UjJmvslY6xW1L1Tj
X-Developer-Key: i=pavee.zheng@gmail.com; a=ed25519;
 pk=tKWX/JHvHgKJscWsVefc3+t39eSysVDI8/ZkQl1Rlyo=
X-Endpoint-Received: by B4 Relay for pavee.zheng@gmail.com/20261203 with
 auth_id=1729
X-Original-From: Pavee Zheng <pavee.zheng@gmail.com>
Reply-To: pavee.zheng@gmail.com
Content-Transfer-Encoding: 8bit

From: Pavee Zheng <pavee.zheng@gmail.com>

scripts/get_maintainer.pl enables the :encoding(UTF-8) PerlIO layer on
STDOUT via "use open qw(:std :encoding(UTF-8));". When --json is used,
JSON::PP->new->canonical->utf8 encodes Perl character strings into raw
UTF-8 byte sequences, and print() then encodes those bytes as UTF-8 a
second time.

As a result, non-ASCII names from MAINTAINERS and git history are
corrupted into mojibake in --json output; for example, the U+00DF ("ß")
in "Thomas Weißschuh" is encoded as U+00C3 U+009F (0xc3 0x83 0xc2 0x9f).

Drop ->utf8 from the JSON::PP encoder so encode() returns a Perl
character string and STDOUT performs UTF-8 encoding once.

Fixes: 09d8b39563e8 ("get_maintainer: add --json output mode")
Cc: stable@vger.kernel.org
Signed-off-by: Pavee Zheng <pavee.zheng@gmail.com>
---
Found and prepared with the assistance of an AI coding assistant.

Based on v7.4-rc5 (fe6ff8d5d675); also verified to apply cleanly to
linux-next (next-20261202).

Verification (Linux container: Debian 12 aarch64, Perl 5.36.0,
JSON::PP 4.07, LC_ALL=C.UTF-8; and local macOS Perl 5.34.1):
- perl -cw scripts/get_maintainer.pl: syntax OK, 0 warnings.
- --no-git --json -f tools/include/nolibc/nolibc.h: emits valid UTF-8
  JSON with "Thomas Weißschuh" (U+00DF, validated with python3 -m
  json.tool and json.loads(); previously double-encoded as U+00C3
  U+009F).
- Verified 39 diverse non-ASCII MAINTAINERS entries (27 unique
  non-ASCII characters across Latin-1 Supplement and Latin Extended):
  39/39 were corrupted before the fix and 39/39 match plain-text UTF-8
  output verbatim after the fix with 0 stderr warnings.
- --git --no-m --no-r --no-l --git-since=2-years-ago --json on
  tools/include/nolibc/nolibc.h ("Thomas Weißschuh") and
  drivers/hwmon/k10temp.c ("René Rebe"): valid UTF-8 JSON.
- Verified TTY (PTY) vs piped stdout (default and with --scm --status
  --subsystem --web --bug): byte-for-byte identical JSON output with
  unchanged keys.

Scope limitations:
- Tested with Perl 5.36.0 (Linux) and Perl 5.34.1 (macOS) under UTF-8
  locales; non-UTF-8 locales and older Perl versions were not tested.
---
 scripts/get_maintainer.pl | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/scripts/get_maintainer.pl b/scripts/get_maintainer.pl
index 265245e568c6..7ac70698aa05 100755
--- a/scripts/get_maintainer.pl
+++ b/scripts/get_maintainer.pl
@@ -685,7 +685,7 @@ if ($json) {
     $result{web} = \@web if ($web);
     $result{bug} = \@bug if ($bug);
 
-    my $json_encoder = JSON::PP->new->canonical->utf8;
+    my $json_encoder = JSON::PP->new->canonical;
     print($json_encoder->encode(\%result) . "\n");
 } else {
     output(@maintainers) if (@maintainers);

---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261208-patch-get-maintainer-json-utf8-44b5c826b7de

Best regards,
--  
Pavee Zheng <pavee.zheng@gmail.com>


