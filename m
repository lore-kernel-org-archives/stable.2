Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=104.30.16.84
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798196584;
	b=PULoHxg6RmONkTAdu4voVpS9Uej/rlZT44oxJ8ZLyPBjUlZs/H2v0gx9jlb+rwf+JbXR
	 rT8yNen99zVHWmjSYMUNg7wQOTV5p8u1eEzZVd3TyeqAI0498217CqDBu76gFaut9+X4z
	 ScMb4hbD4EH+BHMas7Xq8bK/sxXfC+NQlJHwB7yYLb5RQVqaGJ7/L6nkULruUEyrbX6kf
	 gjb3lDBTKuyRwz6GtdGoMXCQbm12h9mogpwawMKaL3ofVWOjT2/tE6R+iIzip/wt7r8ni
	 7wlj6qnrQb9pTMIUTNvb57UzZE078Qe/RDgC6nZgfTgbT7q9jPF8bZSpL7D4Wyzne4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798196584;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 DKIM-Signature:Feedback-ID:From:Message-ID:Date:Subject:To:Cc:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=bTsPvJ7Bt1yp6bAEeO570tGEgCh+uuIGmuMoT/2UNik=;
	b=v0KwGe1t3n5DwkfXzIbRUYl/8IRsAtaHi4Xw5VzoqmeGjEIjgocdgX/46bnKp8IN5lUm
	 7SDH0ReVfxAOJuC3BvpwXIXCnPW8NtML0vaVNVZdyeV0TS2+Rkbxajq+N5vnn3zQciOT1
	 jU3Ek/40xU2vae3PNjZVrhonPlRe/qWORdANTt5W7USOeqdC7MN5gH95J5EqtR1LJjkk5
	 o0aXU6ugk5g2YOZc4TRvlnCJK0otI8CIDgi/UJrRsv9sq85nofJaaqn0Wcfi1+TJ0QRR4
	 m//Rx5Qr100IeA0YNCE57w2wXyaeqbMmiacqN8wDOZKgDOd7ND5137y8R8urJ5w4RSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=exposition.systems;
	spf=pass smtp.mailfrom=cf-bounce.exposition.systems;
	dkim=pass header.d=exposition.systems header.i=@exposition.systems header.a=rsa-sha256 header.s=cf-bounce header.b=IIGwWj4s;
	dkim=pass header.d=cloudflare-smtp.net header.i=@cloudflare-smtp.net header.a=rsa-sha256 header.s=cf2024-1 header.b=fdhN5v6z;
	arc=none smtp.remote-ip=104.30.16.84
Received: from bg-ie.cloudflare-smtp.net (bg-ie.cloudflare-smtp.net [104.30.16.84])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A278606A329
	for <stable@vger.kernel.org>; Fri, 25 Dec 2026 11:03:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A278606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=exposition.systems
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cf-bounce.exposition.systems
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=exposition.systems header.i=@exposition.systems header.a=rsa-sha256 header.s=cf-bounce header.b=IIGwWj4s;
	dkim=pass (2048-bit key) header.d=cloudflare-smtp.net header.i=@cloudflare-smtp.net header.a=rsa-sha256 header.s=cf2024-1 header.b=fdhN5v6z
DKIM2-Signature: i=1; m=1; t=1798196583; d=exposition.systems; mf=PGIxYXVr
	bW50N3l3ZHZscDNwazZoendqZGM1dXV5a3FlM2ptdDV0Yzd0M21hbTVoampoZ2FAY2YtYm91
	bmNlLmV4cG9zaXRpb24uc3lzdGVtcz4=; rt=PHN0YWJsZUB2Z2VyLmtlcm5lbC5vcmc+; s=
	cf-bounce:rsa-sha256:WY1VeukVpxIaz0lJ/adNJcRkBS2XYliYC3A3Il1TsGE6SZERFxe1
	5U65XEtvD3LDVLaXQlRhznK3DBmjBJ+2mY7n/63gqu+y6eFY3PvVtpLqNoxN5jsM7lZBioK9
	EJ1uRBPeJvwXDlpFZ/mov+NNsJbffYYGHS9wbAjhgFVEm9M8s/I9ovYHvMlwWyaWRWCH+xtd
	JCkt6HOdW7s1SxUPv91wyPZeN7JqFMQ0XFkRp2BnYjeo81/CyG7hA8/VL4NYbaihNLuic0Z/
	sdjjkFSKXnrIBxc6aCdZAzBkQ3KhKdlRoZ7QmUMCMEJFICsX4jK7uunlGnFBStz2sFqX21Vh
	uA==;
Message-Instance: m=1; h=sha256:lb29guK58xKxmChVos+u45UpPIOfDq75FG1H3OTO
	6IM=:AoAyLf19bEshKAsSizj6l13xeAB58vBgTaWwgMlxtQs=;
DKIM-Signature: v=1; a=rsa-sha256; s=cf-bounce; d=exposition.systems; c=relaxed/relaxed;
	h=References:In-Reply-To:Cc:To:Subject:Date:From:Feedback-ID:from:reply-to
	:resent-date:resent-from:resent-to:resent-cc:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1798196583; x=1798801383; bh=
	bTsPvJ7Bt1yp6bAEeO570tGEgCh+uuIGmuMoT/2UNik=; b=IIGwWj4sR3U5RhgtKDDBU0ba4uM
	Xe3Km2uD070myX+INxKyN49semYjKLiYPG38rwqanBj0wKhpwi7wKfnRdaE9cNShTW68e845TR6
	2/BIU4gZ01aomRI2T+WDkMakTB42ha/hIwaDFNySOoeiV1FFIufcYJ4PtFG7NCFqED/VerTVVJm
	PzMuV50Auvg+KVpFKEN/1iaWHm9eH7rgntjdnC9jvWXzuP8+qwaZ/243Ndl1MdYN1wPfkNObc7G
	R95Aw9B077UMlNeEbftlf5SEWiIrrI12c1a9xOFXPP/GSdXIMCxWINtk4eIJEwrvPoXqEVv05/X
	pfUcznibVyXCL0w==;
DKIM-Signature: v=1; a=rsa-sha256; s=cf2024-1; d=cloudflare-smtp.net; c=relaxed/relaxed;
	h=References:In-Reply-To:Cc:To:Subject:Date:From:Feedback-ID:from:reply-to
	:resent-date:resent-from:resent-to:resent-cc:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1798196583; x=1798801383; bh=
	bTsPvJ7Bt1yp6bAEeO570tGEgCh+uuIGmuMoT/2UNik=; b=fdhN5v6zHxDgMdQRzm5flkVbTJq
	mfe8+YT/hVsFsS4Uk2uB2HgSRdsa6CRuo6Bpce7Stk/v/17a7SX7KI4Ig+47/MYLKTwtYbMtKrV
	62m48IPF0dR61si7LmQFNN4I2zBt70zd3FFnM4F8m5FTk2Xw7S7E+DHwGxYvXeZs6MlYzqSj2mH
	yFAT4qCFDctICPjc7YbpqMOWZSwetwFI4OmQNercL5tGsHbPiuBl5zaemrINtl9//o/T1/MCVYm
	pElOQBiB3sEti/y6AgDkaA01BevQsfDkiLcJtWjTNUPe968FP6DdzJqP51XwikAI+PWEWIAfU3X
	0g5WeZlIsJgkrCw==;
Feedback-ID: exposition.systems:5:5:Cloudflare
From: "Scott Moeller" <disclosure@exposition.systems>
Message-ID: <rs66bZZiSnI8eDphDKIYiPFFG1SRNmDaKx7F@exposition.systems>
Date: Fri, 25 Dec 2026 11:02:53 +0000
Subject: [PATCH v2 1/2] md/raid5-ppl: fix recovery when the newest PPL is at
 the end of the log
To: song@kernel.org, yukuai@fygo.io
Cc: magiclinan@didiglobal.com, nixiao@fygo.io, linux-raid@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
In-Reply-To: <AjjwrVDW3Sfj49PDiv1mHsCSsYidu1rIwwJO@exposition.systems>
References: <AjjwrVDW3Sfj49PDiv1mHsCSsYidu1rIwwJO@exposition.systems>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

ppl_load_distributed() gets the end of the log wrong in two ways.

If the newest PPL is the last one that fits, the loop ends through its
while condition and pplhdr_offset already points past that PPL.
ppl_recover() then reads the partial parity from the wrong place, the
checksum does not match and the entry is skipped. If a data disk is also
missing, its data is then reconstructed from stale parity, and reads
return wrong data for blocks that were not being written at the time of
the crash.

The loop also never reads a header in the last 4 KiB of the log. The PPL
of a full stripe write has no partial parity, so it fits there. It is
missed and the PPL before it is taken as the newest. If that is also a
full stripe PPL, the array is marked clean although the parity of the
newest stripe is stale. If not, its partial parity is read from the wrong
place, which normally ends in a resync. Fixing only the offset would lose
that resync, so both need to be fixed together.

Restore the offset after the loop and check the last header as well.

Fixes: 675dc2ccc27c ("raid5-ppl: Recovery support for multiple partial pari=
ty logs")
Cc: stable@vger.kernel.org
Signed-off-by: Scott Moeller <disclosure@exposition.systems>
---
Changes since v1:
- Also check the last header in the log. With v1, a full stripe PPL there
  was missed and the older PPL before it was replayed (Sashiko).

Tested on md-7.5 in QEMU with a 3-disk array and the default 1 MiB PPL,
filled up to its end. The last parity write is dropped with dm-flakey
before a reset.
- Newest PPL has partial parity, array started without one data disk: a
  block on the missing disk reads back wrong before, correct after.
- Last two PPLs are full stripe ones: no resync and mismatch_cnt 8
  before, recovered after.
- Only the last PPL is a full stripe one: resync before, no resync and
  mismatch_cnt 8 with v1, recovered with v2.

Prepared with help from an LLM.

 drivers/md/raid5-ppl.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/md/raid5-ppl.c b/drivers/md/raid5-ppl.c
index 2e459d4c6..83ebabd88 100644
--- a/drivers/md/raid5-ppl.c
+++ b/drivers/md/raid5-ppl.c
@@ -1082,7 +1082,7 @@ static int ppl_load_distributed(struct ppl_log *log)
 	}
=20
 	/* searching ppl area for latest ppl */
-	while (pplhdr_offset < rdev->ppl.size - (PPL_HEADER_SIZE >> 9)) {
+	while (pplhdr_offset <=3D rdev->ppl.size - (PPL_HEADER_SIZE >> 9)) {
 		if (!sync_page_io(rdev,
 				  rdev->ppl.sector - rdev->data_offset +
 				  pplhdr_offset, PAGE_SIZE, page, REQ_OP_READ,
@@ -1146,6 +1146,9 @@ static int ppl_load_distributed(struct ppl_log *log)
 		pplhdr_offset +=3D PPL_HEADER_SIZE >> 9;
 	}
=20
+	if (pplhdr && pplhdr =3D=3D prev_pplhdr)
+		pplhdr_offset =3D prev_pplhdr_offset;
+
 	/* no valid ppl found */
 	if (!pplhdr)
 		ppl_conf->mismatch_count++;

