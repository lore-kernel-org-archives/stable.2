Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797175422;
	b=FLiMkloPgAmbp5LWL9rXPQ/X4kp7ZAcJAML3kd436CGYeHmZcSAhz3z9JZeHiuCaLdHc
	 EmJqanDE3si1PjYO4igBKDuDmVprmknt4z57/lpte6xEgvJif3JT5Bo9Z3o/VFS0jzT6b
	 CRPYO08E8i9Yd1kgrsrythgIv/7o31mllR1xfk4waj90LQEq0Cv5MPBPTUORaB8ZYetxn
	 dQLnLDEu3NHJVMjd8Xp5GIdThEXH9RiuYMxWF5WJRKZC7a+bmfN9TOOCI7KFSKWkpDHjm
	 xLRFjzRgMg2AMfr70VyPUn1EkIr/ynKg13lE9pt1PzapqNucaImz28W1od9sBUMaaQw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797175422;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:MIME-Version:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=fJ4dB/vH9gBka+dcnGONgLqnGk1oYJ3JFL/G2PtmYCc=;
	b=HoFNKDwIfDtWrwIx89fOB4t1LgwInRoZ4Z/juaHEr3feIYsqxCqYrbPn29ycBSx7SZrZ
	 PW6Q/AwwgKC6PZljUmWTwNAJv1FHVsh8sm/qSYBM67OY6wNuGZdhO0gb1y4e63mjCQt2U
	 UaWwiK+em5d08fOshRksb1arGWXqmrigo4Mp9JcK0TP5t/4mCgXqSKDf1/PrIiq7Evxab
	 l28TVPH9caqohdGxCw4MJQ6L3qsHqdDT1ksZruz807lJgxqtOjiaVjVs0AeZHAmK/Q42p
	 AoEUU4JWZyOppNOIsGWqGpg6canU15eWq7YusvmD3Wc+AsFN75JuFUPLW7/EFG/Z5Ug==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bdXVOrFj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F158606A31D
	for <stable@vger.kernel.org>; Sun, 13 Dec 2026 15:23:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F158606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bdXVOrFj
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so24797965e9.2
        for <stable@vger.kernel.org>; Sun, 13 Dec 2026 07:23:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797175420; cv=none;
        d=google.com; s=arc-20260327;
        b=sJp05cZaoQvDPA7c/k9kJjLghUHbeGw71eKu9fsPB2dNztB4hLi5P82Vs/ey8pztlP
         XhbwFiuFnb2Xp1rArJ5W2i9U7wnIXnNcjDiDeedXR1XRK1spZr86toh+PxUgmQqkeo6U
         rc13HPZDa926NT28GQKEZd2EpCPf0SSIfnsqWbI0cmFuZqC/SblI2DeyHQjmwhwNZ5vG
         dGJwmDnsbSQAn8E//Y44nmtnd9EmImt/Itmq7JbscWmJGopOJ9+F8DU8wsm+ylSBiyDQ
         Wrdw0Ed1nMVZPacwhnvBPAMqTXt8gq9D+VrE1ZoCx04s/A06srmPaHhmmBymjO3bPJUn
         S8Eg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:from:dkim-signature;
        bh=fJ4dB/vH9gBka+dcnGONgLqnGk1oYJ3JFL/G2PtmYCc=;
        fh=8hBMPg3R8TmkmUJFn/F8CAl98oluyKiLauwACtGuMyM=;
        b=YsRXsibLdHp2G+z1MSEUmK9qI9uRsR9XalBb9J3xFRG3912vojKmStgZe0afp7daj0
         R1AMcJPFze3Am2mypHXTk3aB1YuYxteTTfp11AaUTFDTMjv089oe03MJUOCTdeV9YUZJ
         3Po76TYT9DyMIAgeJhEGEKDLGj0MJhsRsIT7CSB2qHsvq0GparSc5PDTuEZVPJWah2ng
         qMq7Q1Z468HOboK2jQrwKNfLpujxLiWIDj+/oQBeF1DJIPrcnMkDkAY3CRye+EMPMCFb
         7522jQ1ywES8zCzpRlXZPrUPodVyK5nqP6sq6+rBxmfpB3JGyZztPXw7Gpz556c0qymX
         sm/Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797175420; x=1797780220; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:from:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fJ4dB/vH9gBka+dcnGONgLqnGk1oYJ3JFL/G2PtmYCc=;
        b=bdXVOrFjyVYn+qJ0SWS15DgJGr3W+ZKGKVFFY+XwhiwdX85wbuGOSSAQ0DYIhH6ILg
         fh5Beq4cazMbn56eMdBFTNYryueR5bM9GSJyWwMaC0oKvpApbxa+C1xsCM6cBh32G3vZ
         7ZRrpAqSZ7e3H5IoN3YPYcFLOowyKz17GcPW6Keg06OZVTLPH+vX0/afpImGAKTb6ORQ
         9vaLnVFilaNa/4ygfJkInizi8BJs4m+Ged53bcCGj02YtGT3/b0K1AseqYYwiPxYvrsP
         puuxe1lQVWuELFbe4CgaQoug6OtkxrYsBMTT3/f25z3oRyIv6LjnX3Tdm1GeXcXQvx7y
         pyoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797175420; x=1797780220;
        h=content-type:cc:to:subject:message-id:date:mime-version:from
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=fJ4dB/vH9gBka+dcnGONgLqnGk1oYJ3JFL/G2PtmYCc=;
        b=JplmbdsEyxfIzWTmn19Q3DffHyVueRVnTYE4AgXZZUbs/P1yxu3H8epJGHOM4EKtuH
         8SZ2bB7R/V+ocBHwzfqViBfRxyyVjVz56qoFc7j4aoWAyKoOhX9bxLzxY3Kd/N3FpwYz
         P5ef1d1gf0v+4uJtQ8ma4bhlGvuzZ0gFJJAS6H8WsiQN/bwYCUVRIgcB+oj+NStTr7Uf
         H2bfrlvy+Vi+KLDwg04npq7VmkdFjxLdCFuWK8Bt5C6rY1I7g1s+0DRJYasJf6NjrrME
         HtD9MQ9+7NSq2/S47gCMGKYKejEWp8iOiAR78bPOPmp0/h29kpgmbrAWX2sM4wLHMN1D
         nnEg==
X-Forwarded-Encrypted: i=1; AL+hErE4DZNkSopGspAtl9lT2PlgrEHOb6iQUKyrmXdOZw7ggj64Q7RFlqK9I/HClBJ8J72nGI8Tsl8=@vger.kernel.org
X-Gm-Message-State: APuU4Z/8HwxdrNdf+jnPyuvmmoxELX+5pFiLUO/w3KCHDm+NkLW+QN8m
	H5GKKh0uAIo7eDYii3gMOBdPiIoFfVrkTEKJHrLveElMkVQ6uabonb3pU5dpvbIOF1/W2awRf0O
	1l5y5v9G544rPbvYq/EmMhRTkVjduVhg=
X-Gm-Gg: AZFdTZcsZLylO/FWStGrPcVHCRKxNstI6y3/05vV3MAOrzy4kNyiKgId7p5e52j3b6X
	XLN87QHoqfXET0bThdJ9FsOB/KozheYAsGjVyCFRbMMxyXXC/T+qqaRJxqUZ1Gdotn4vngaMebM
	PKPAmKNsYg+E/lQvv5B7/1wItWpFt/XkF6bfymV69SXgkJYqD5mJZdJCo1JACkceD5hoyC73jjp
	rlynO6ElORQVpGYhT7Y83p03lTSWX6FQvmplvGCv9u6wh9yylAMSLzQSRMMFHMV4Fbcdvt9Anl7
	itrF8JqtMp8h+3/XGpzlSdRnnaLTt779GRxO7cKtGOaq2Bznr1MDVPnuHW9FJILCuzBFZar2jAE
	SWUog/PjwbCZsO9zKapsCHRk5eLGdbAwtQvGEznn2obxv3cMmGbgeT5x6QnmcErrsACk64Xi4NT
	reRbtq4246ERPQG7AwUpW0YP/5+dOL2zyQSxkXXQ1pHIXhchvCxSgtn8x2TAZ26ICnee/Bf3wuc
	MyqGdr7pwZGnNbcIbyArClg6yre4mI75RSz4+YepBwcMTdYRwrA
X-Received: by 2002:a05:600c:474a:b0:4bc:309e:7353 with SMTP id
 5b1f17b1804b1-4bc368754camr78259955e9.8.1797175419532; Sun, 13 Dec 2026
 07:23:39 -0800 (PST)
Received: from 138594053405 named unknown by gmailapi.google.com with
 HTTPREST; Sun, 13 Dec 2026 09:23:38 -0600
From: azaalijani06@gmail.com
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 09:23:38 -0600
X-Gm-Features: Aa3M54roKg1xcqwjG0rB2h7eBnEbyS0wDaq9EetSppOZ0BZFFaWwaU3mu6zT1OY
Message-ID: <CAMr8NgqzxwjCOwhphuW9D=4mn38oeYB6jmdLL-x=DaVuseuvCQ@mail.gmail.com>
Subject: [PATCH net v2] net/sched: em_meta: reject out-of-range INT shift values
To: jhs@mojatatu.com, jiri@resnulli.us
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org, 
	kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org, 
	stable@vger.kernel.org, syzbot+7721fa414292e0f5af61@syzkaller.appspotmail.com
Content-Type: text/plain; charset="UTF-8"

The meta ematch stores the shift values from the userspace-supplied
header without any validation. When a packet is classified,
meta_int_apply_extras() shifts an unsigned long by that value, so a
shift of 64 or more is undefined behaviour and triggers a UBSAN
shift-out-of-bounds splat.

Reject such configurations in em_meta_change(): if either value is
of INT type and its shift is >= BITS_PER_LONG, fail with -EINVAL so
the invalid filter is never created. Reproduced with the syzbot C
reproducer: UBSAN splat before this change, clean run after.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Reported-by: syzbot+7721fa414292e0f5af61@syzkaller.appspotmail.com
Cc: stable@vger.kernel.org
Signed-off-by: yealux <azaalijani06@gmail.com>
---
v2:
- Resend with [PATCH net v2] tag so CI runs. No code change.

 net/sched/em_meta.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/net/sched/em_meta.c b/net/sched/em_meta.c
index 48bdd77df..608b78c9a 100644
--- a/net/sched/em_meta.c
+++ b/net/sched/em_meta.c
@@ -936,6 +936,11 @@ static int em_meta_change(struct net *net, void
*data, int len,
 	memcpy(&meta->lvalue.hdr, &hdr->left, sizeof(hdr->left));
 	memcpy(&meta->rvalue.hdr, &hdr->right, sizeof(hdr->right));

+	if (meta_type(&meta->lvalue) == TCF_META_TYPE_INT &&
+	    (meta->lvalue.hdr.shift >= BITS_PER_LONG ||
+	     meta->rvalue.hdr.shift >= BITS_PER_LONG))
+		goto errout;
+
 	if (!meta_is_supported(&meta->lvalue) ||
 	    !meta_is_supported(&meta->rvalue)) {
 		err = -EOPNOTSUPP;
-- 
2.56.0
