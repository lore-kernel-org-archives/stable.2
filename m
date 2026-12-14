Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797225183;
	b=j1+d020HQ31fv/ZiuThhJbQXTYp7uVZ6w+DK62MZDN9QIHKkhlRu+13iklH1n6LAvtgx
	 snhQ803G6MPCSVkULaUpt/O7O44ukpe4nauJh+wdrdSM3QpRie3utPYS3hXbubCSVKjne
	 He8fdBKQDKmEMOHn/6Uxg/cvaSo6UvxyiGSj89AqVYQ0drypwlxDWnOyC8GqO5zEC1DLy
	 AR0Z4mu+MCd1Obi41cMM1yt0/7RnfJQwwG25Uh4TtFL9g2uN+tQOAd2kZ4kpCDFJZU7LC
	 Tgc/sSuLkTwscE9wC40APb7iMZ/pAW2IjKMkCqkoaUzFqxuouadT/oC8oF6wcX9h9jA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797225183;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=l4mnRIJ1KeqR9zHJ2/FJ/bwqZypvs+kSROm7p+PaBJc=;
	b=dzK0d8hWFv4OqSk7QH/2ZrpCJMRLxbJNe0C0BGIGla5b1AmYbHIB+PbpTGZ2B2JFa0ME
	 FEEKu85V1i6VLy9YEJExGjc5j9Cw4lwRSz1u57zo+WGCCwQE8cliV6SZyikWz0An4EZoj
	 vjTZY2WxugIKM57J5NeSbYPsVopaK73FiNEpsIjyjgP9ICQ+2cyrJKZvAFfSl26MVAhDA
	 fEhuVgh0JdMsd3XuNT/IMXTvkTiseblTwMK89I9dve3i3x0yQKFalmx698OH/OzdHjz9O
	 StYRuiwbpDmHBdjozPbM866gcldDmKSE+2+ne23Na+FwWAvrqGj/MN6d2Oo6OI+EcVg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=qYKnU6al;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01B48606A329
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 05:13:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01B48606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=qYKnU6al
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c55ceef2408so406393266b.3
        for <stable@vger.kernel.org>; Sun, 13 Dec 2026 21:13:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797225181; cv=none;
        d=google.com; s=arc-20260327;
        b=Gl2PkJ2Z4jY5LjkiiJXiMduo8+JJx+wRBCuozReyg+guGZYIapSvoBVJtQIxHCl2Ku
         W6+1Vj/NZAP/xYWB8g5oqXJ7x0ZkwuGik7p38wkfR4YAxQwLTGLx0qHLz/DGAB8vpmOi
         LtlCL+LPObSS2bXyxht6G7vXT3RyQQl9gOyk+Ohq8Kh8XxQS3xJP6cT8Nksobce9SEzT
         NFTAMnzMgnSRuMfXBCxedWs2hjL4U5EaL2L3vQYCyE8Ib2H48JB6K58mDB+6KpHoDv2L
         s03DDB6JQ49YK/pVMk/IDHomh8TRsw064eBRG43T4t/oPOnrPts2/P+zPk+6GPRF9wFl
         iejA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=l4mnRIJ1KeqR9zHJ2/FJ/bwqZypvs+kSROm7p+PaBJc=;
        fh=O9+HMtIlZoNx5DsMqbOF3kCg6GwAXcmfSYtLTpIZ+x8=;
        b=DtvetI1hrunH+Jxgdl/rh9PJMarFDtrJOqUMi9ipuSfolZYoVyNJbcpgmBDD7YjaIf
         f+mdIA+eOfWEUDCOik6WWN2MfGn6pJ+sdE0aPcwF6trb++z2DIlOygCNV8qtqfm6bNEZ
         JlqG4vznXYSh8Z6OecnsVwMtbh9cveuwX4lFz6im84qprFI23ysenSFeMcf4BySehCjt
         OW/OIGRelZiK5AhMaFjrPmuAL/PGJ6dgkngyX/fZ+z9aZIWI3VIpZLG/4GkszGDckgcc
         vLJbDZfan4GJBrvK99tnpRLquK9X3z0LAOxzwuMk37YS7OIcUeliGrO5XnivsdvkHhyV
         8CXA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1797225181; x=1797829981; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=l4mnRIJ1KeqR9zHJ2/FJ/bwqZypvs+kSROm7p+PaBJc=;
        b=qYKnU6alnArBjQRRds7gxYZhn6tVeO8I0AtsEDNJnYpAb0P4jh5IdZeap+RPUttutY
         gvBcdjf67totVMP5JzB0zWc6Oz8IXaODafWfiLllEyLmyS45F9cAXuWvVW62YSdf56wh
         4sg9+yFcJSkCyt13Q4SsV1BmG1Fk8Gh0BftaCZww1Ao6lB+tmF2tOtpT3hfyBVkMtgnp
         mhbHpICY3akjCZKGKRdd6c+zwvb+uhQ+7RHiu83EluaF/rp7S7TaIQPjeCiRsEqw24L3
         /joeHfxiH/7JPmhlndxcJIq/579mDR9xL/FlZ3uNLSySjGZFbItsOs4KJbag8YyEWZ3g
         cYlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797225181; x=1797829981;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=l4mnRIJ1KeqR9zHJ2/FJ/bwqZypvs+kSROm7p+PaBJc=;
        b=SaZPbKMNU0qXE325+4Wl2aVjUZ11W4Fek4VzcESzORo3hh+e7llsd4KtMMG0xRnYtN
         WF274jJAZoK0xQoqioGT7jwu2GnZ2BStDU6LUiqfacVVQt1Lxtywq4l2HcBfzGaNnYmH
         htkAvMkGMyFCI3NailM5vFiXs445sZz4vOkQMCEjwIWTNLKVEqwWPZF9qRAxScpZAoht
         XTExw7ivN47wdCA4e5bt9tyYIyl6fDwueTcxVM44MY7Jut5YoL7JcPAr47Xs9/rOA3/I
         P7LF+h8v+m2uqTalSnhnRl3p8ccqdrCR5ffmi8oItA8Vd1AqBYql+PLp8H3MjF0O9T+S
         Zo3A==
X-Forwarded-Encrypted: i=1; AL+hErE8ETBEwJJxHJYcfBfTKJrR+hC1gmlIY8r6CVAhjBlwvV8AleSAOybmKi+0ug2JbnO+hvcgueE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEWlF3B8SBTBm23uUJULIL5JFTnaG06Bf8+b2AubSMZWDY5JxCe
	CjB6GwFZdDUkbCvTNL22Gqk0joVKE9ZGN8KmTps3QvW5GOCclOoBG7qMwTgMMiwmNAAx73Jb3Xz
	9KTVqKjmw7jq8HOi9gcvCL7aN5ssvInkvo2/jsKkjXw==
X-Gm-Gg: AZFdTZfr5wO7F0eDiqgRkDi3TX0JKZ6g+sH/XH4YH2f6WZ5/5jbWNGddF1p/UpGJuDV
	qU2otO93FmIk2c+Lp8qmGi+BumHzNhanCte1Il6DsdYZ51Rl8KoQnLMFPA9woEyevhS2Box9Znu
	8qzc2fG6U38T6er4Bykx4s7LLEnDndkf2yBwE9evIyhLxTRqTRc/K+QXkmho5cJpv/p72z1e6bn
	iHoUMoP0l8h55xFDOcmfFD/MRQc/QGOEXEy0mWmID4sSqp/3O2s0qFaXoeuY/t4oEyhMmxI+IOH
	GRX7fRMvG2bS5figTCOdctaDmZ6SzI/rQr+0vIiYC+HB4Ap0mKwF4R2UgDrsRd0lN/LAJmZl3Mi
	wxFk2pGsuxzgCj5NuR/b9bMGfehrZHHFubgarYf5WQ3vGsvkmPoMeVgnLDSUdZ76+eApA/Kv6E2
	ULHHGb31vqHa5fXy1jzLMN33Bnue4=
X-Received: by 2002:a17:907:3d4b:b0:c52:55ed:709f with SMTP id
 a640c23a62f3a-c55f3841e98mr352456866b.5.1797225181257; Sun, 13 Dec 2026
 21:13:01 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210-ceph-snap-split-bound-v3-1-369459ed2abf@jamessawyer.co.uk>
In-Reply-To: <20261210-ceph-snap-split-bound-v3-1-369459ed2abf@jamessawyer.co.uk>
From: Xiubo Li <xiubo.li@clyso.com>
Date: Mon, 14 Dec 2026 06:12:49 +0100
X-Gm-Features: Aa3M54obGLgv9Ff8Xj2xeKe82zO6HFpBzD2K3qJvhDHA3mhLdN6MWBWhvP7mQCo
Message-ID: <CAOJNxRKUXXnb0a1r7QWscP82G8r7pEnQr9QofqE-gOcnUf6MPA@mail.gmail.com>
Subject: Re: [PATCH v3] ceph: bound the split lists in a snap message before
 skipping them
To: james@jamessawyer.co.uk
Cc: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
	Viacheslav Dubeyko <slava@dubeyko.com>, Michael Bommarito <michael.bommarito@gmail.com>, 
	ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi James,

On Thu, Dec 10, 2026 at 12:02:12PM +0000, James Sawyer wrote:
> A count with the top bit set is negative, so the size_t multiply moves
> p backwards, up to 16 GiB below the message. ceph_decode_need() cannot
> catch that: ceph_has_room() checks "end >= *p && n <= end - *p", which
> holds for any p below end. ceph_update_snap_trace() then reads realm
> info through the wild pointer.
>
> Opposite-signed counts can also cancel out, leaving p back inside the
> message. The sizeof(*ri) check then passes, and the split loop reads
> split_inos[0..num_split_inos-1] past the end of the front buffer.

I could reproduce all of these on the unpatched kernel:

  UPDATE, num_split_inos = 0xfffffff0:
    BUG: KASAN: slab-out-of-bounds in ceph_update_snap_trace+0xdf0/0x12a0 [ceph]
  SPLIT, num_split_inos = 16, num_split_realms = 0xfffffff0:
    BUG: KASAN: slab-out-of-bounds in ceph_handle_snap.cold+0xbda/0x110f [ceph]
  UPDATE, num_split_inos = 0x80000000:
    BUG: unable to handle page fault for address: ffff887d016b4844
    RIP: 0010:ceph_update_snap_trace+0x24a/0x12a0 [ceph]
  SPLIT, num_split_inos = 0x80000000:
    BUG: unable to handle page fault for address: ffff887d044b9444
    ceph_handle_snap.cold+0xd09/0x110f [ceph]

and an UPDATE with num_split_inos = 0xffffffff, num_split_realms = 1
was accepted silently (p ends up where it started).

With v3 there is no KASAN report, oops or WARNING in any of them.
Every UPDATE case (0xfffffff0, 0x80000000, 1000, 0xffffffff/1,
num_split_realms = 0x10000000) gets

  ceph: [...]: error -5
  ceph: [...]: ceph_update_snap_trace (3)...:0 was blocklisted, do
remount to continue after corrupted snaptrace is fixed
  ceph: [...]: corrupt snap message from mds0

as an UPDATE with num_split_inos = 1000 already gets without the patch,
and every SPLIT case (16/0xfffffff0, 0xffffffff, 1000, 0x80000000) is
rejected with only "corrupt snap message from mds0", the same as a SPLIT
with num_split_inos = 1000 without the patch.  Normal snapshots (nested
realm, SPLIT with split_inos and split_realms while files are open,
UPDATE, DESTROY) still work, with the right data in the snapshots.

> The non-split message, and one with num_split_inos = 1000 in an
> 88-byte message, now get the same handling as a corrupt trace without
> this patch: "error -5", "was blocklisted, do remount to continue"
> and the WARN in ceph_update_snap_trace().

Nit: on the ceph-client testing branch there is no WARN any more;
commit ac2fad61bbbf ("ceph: fix denial of service issue in
ceph_update_snap_trace()") removed it.  Neither the unpatched nor the
patched kernel prints a WARNING there for these messages.  Maybe drop
that part, or say it is the WARN on v7.0.

Also, Max Kellermann posted "[PATCH 1/2] ceph: validate the split lists
in ceph_handle_snap()" for the same bug a few hours later:

  https://lore.kernel.org/ceph-devel/20261210134637.2780469-1-max.kellermann@ionos.com/

The two do not apply on top of each other.  They also differ for a
non-split message: with Max's patch an UPDATE with bad counts is only
rejected ("corrupt snap message from mds0"), while v3 keeps the fencing
and session close that Alex asked for on v2.  So one of them has to be
picked.

Tested-by: Xiubo Li <xiubo.li@clyso.com>
Reviewed-by: Xiubo Li <xiubo.li@clyso.com>

Thanks,
- Xiubo
