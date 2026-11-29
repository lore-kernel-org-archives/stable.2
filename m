Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795974044;
	b=zKbylHC+31tWk+tzlbPQo60z8RTJFaH/3oK5LBupfnN735Yj+WZsTrZ6E37rfFI6WySK
	 qvIkquLB7MO57i0cjl/jjNc4Bdb/OqiDtVsR446D+mVD5Bkq0b1pPCfXVpyFY/Je0QUu4
	 RdgFLBd/lLmZRKrfapkNtHZa+2wrAhjUBS5n7Beof8+qbRGDuxCYg8uFJXXkO7TR4StYd
	 GvOrUvy7OGAIrZTStmQFnfkhEUB+EJZe36wW4q/25rh6jkrohoimJIyqLPLlexMZA9hlZ
	 wlodMiizbe7ekTxZp6b+oEXEGrr9n/SRh2aYMo3VmWQBYyjrdN69JaCPnY0WXi3u08g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795974044;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=tHtViJJsVpO7ochSSDMwQjvEK9IB3st1eAn9hl774cE=;
	b=S4PlCdCGr7KufnOSdGNobX22VUji+vVz8mMwefP3/kkCST/WbaeQ7ItWNMvQ7c3pg5GR
	 WibNqA1ZnNWcG4Qaq8nZZPClgXpvAFB8jKL6ebqUhz/8ieX0V3llbQELjQgkOGFD5Bd6E
	 01MEKGdhYM18ioV97gb2HoCIgVe9sf4Dg+/G3XGh+y96TuvpSqEOIIUTDIvrtb9jAeZ1B
	 XTtFeGojxG/U/WoEaHGsX/7GZJWQNqE8Y7he1MOZBYIlsO7oqVYH28LsgOIQEoOH8doAv
	 wYKWhtWxIMuPqnzEwyB0KftgpQORVwVjpO0VKU1mCeMN7LKR3SGJjPoCsJjQga1Siug==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=hTt1uvnj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2633B606A325
	for <stable@vger.kernel.org>; Sun, 29 Nov 2026 17:40:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2633B606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=hTt1uvnj
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6b894a5ce3dso4462932a12.2
        for <stable@vger.kernel.org>; Sun, 29 Nov 2026 09:40:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795974042; cv=none;
        d=google.com; s=arc-20260327;
        b=YQwIt7h7khAKX+40c8i9AIQsie2WSGkLWyfAgTfYL7Ra21zw/tKhxZt2/xxxvMxbO2
         hdgoMc6bgxZLRNfWL+fR5+ZYfKxExsEWadrHOk+rj7S4Gu+zJ7iHNXBcH2p+4z/zDzgd
         1Ki6Oftj7rCZAY/bYAxraAdhquU16cUpsSFEkY/QM9LHbQJoEI6B4TQTbGxtp6hbqy6T
         Hopj1ELb0YXGV4Wn+Gfdnp0/FDj5S12+bg3tScA3ZF5BnsSuSHh0GselqwuP4qjY2PQN
         lkpLfoCMiTAAZoyBOG7Vv9nCsIE6vnAUiaD7souV2wRs62ZoAEh7g5sD8wK2HLCJz8Zv
         HWMw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=tHtViJJsVpO7ochSSDMwQjvEK9IB3st1eAn9hl774cE=;
        fh=AQcXy/Lcqi/KvRx/8HVF4LsF2C0yYZKWpB5bb/1Ybr0=;
        b=HO5iM+Qa8g8M1HrW2/9n4W7JfL3ZCNgBYl+27CbLYFIiDrdWmu2NOZ4wcjZUHoRHyo
         /gVS/tZecizfzWqKiwnBe6PjyilKTqe5IWJf2BGEFDbzH/e+ZcN3+SyaJb1gG0FkHxBt
         MupRwP3mNusx+3UWx2UxbyMWqdeIkidl4YkrmWB0N5RvXoOMNoSsNrsxZSRoLLwKRNj6
         +XluGhYjsy/L2FSUfWnkEkvkSSKhUhMeZZaYidn7zi/0TzkWqlbFL/u/ojAWfwYJCo5W
         VZDqbeeOfuBSCndegXCDchEk33umwvwjUFEH3IYFmzq3igE/e89bf6MzmHeuj9jIMgRX
         5tUA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1795974042; x=1796578842; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tHtViJJsVpO7ochSSDMwQjvEK9IB3st1eAn9hl774cE=;
        b=hTt1uvnjRnJ1pZLFfc+gL5lvRp4Ab1quikjbLWGVt97LE+w8c/luwjh+YSuTbwfBZH
         LhOCXo6k3coiv9iv1Jpee4ojeHLgGBFSvpzK3g/jIlTtyPzxb3KILDOd8jhcL0bTEyCS
         wo4SeVAHQFF0Q+dbQaOOZryV6ljC4TegPNEdI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795974042; x=1796578842;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tHtViJJsVpO7ochSSDMwQjvEK9IB3st1eAn9hl774cE=;
        b=e5WiUg6LLkBmKWIskRw9pAI1q/lsoCrrSvkcSAGsRy/wBmynI9dcIUPI/SU+7mCuX0
         Zf/FEWo1f7TfsyZQHpFyGNbfCoaz3uF8d6K8cnc7Rtp5hZ9ICMQI5Qw6NbfMePUJq71u
         N8GC7w/HvJylpeQ2/N8oEEu9UmodCl82ar6UcS033Qk/rexpkqNq5IlaRO55epFLkaq1
         3FcAtAVaCd489oUdfoF9uYN1gaWIng94Azmoylhxs0/GZGbmcgl+9KgAfSW+keZyG9hr
         gqNSYe60XUA2xf3CXuEp1eGdYoVEoFSjWdqTOgqQg5o6S8aWw8jgIx74wTaZWpZ+aMx/
         pLnQ==
X-Forwarded-Encrypted: i=1; AL+hErFeXQKJI4tD7y6CTsQSGsuq3G21fj1q/OwmzUZNPqyV2tvBaLq21BUTCbm9hxgd4nvGL3uCvpk=@vger.kernel.org
X-Gm-Message-State: APuU4Z+w61VDKJiFhYc+k6VlqjCf5t/M/gFBEoodAC80K2VjOycvEA2P
	NixMSd7ZSDqsMZucWfZ0kCO6Z7jk/K39dwQcI7u+o+yB9fIm/YyYygicHodvmNE0XjnTeef/GuL
	u0uZaP6DjOJ4tw4aMXjlYAp6b+xCC+bD37op6jRPBlA==
X-Gm-Gg: AZFdTZd70lGfdqHxNRYQEFqDIRJWsQemyDbQVNm7FwZKWVCRzv5pxSQq7xz+i9VLk6u
	XsAI5Au67PmKwscJ4mkpW4smkeBgx9HMaIp9obiN68abG0xc9VdcZ16xfr2vsXRIwZaLbTw1awx
	V1oxNhpUZyzjY9kGPZymrKV3TW+yNAfEI8Lhd4XMxL1elzxrmIpshFrB+mab4POfefEQ7O0d5/O
	2CNsIbI2Cj1k27yNeCg2WWOa68cyoXvcyIxX5ReMgchlgc9LAVE3mc996A7oYFdk/azRk87tOgI
	0Ks5xg+HMnMER1O8tGFjTfXUnItRZsA8HbnGaNoJFDZOdRgW6og2fqY5YEUQaFvxvDaey+fEBLQ
	E44HCLutceb4kmsXykBSA6W2JeOE+TtGoSf8AzwD46lL7bqLM3CXjmawLfIpM0pDsTS8c0LC6JE
	pS1Pt8f//2cZDczYMP2c/FkyuXU128saSC8+df+KjIXE47vwmLt3a+5E0=
X-Received: by 2002:aa7:d94a:0:b0:6b4:2960:d38e with SMTP id
 4fb4d7f45d1cf-6ba37e874dcmr17141505a12.26.1795974042422; Sun, 29 Nov 2026
 09:40:42 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261124003526.78471-1-piyus@iiitd.ac.in> <20261124003526.78471-2-piyus@iiitd.ac.in>
 <ac39fb1720fc03069317f8a74aa0f34d86db2e30.camel@sipsolutions.net>
In-Reply-To: <ac39fb1720fc03069317f8a74aa0f34d86db2e30.camel@sipsolutions.net>
From: Piyus Kedia <piyus@iiitd.ac.in>
Date: Sun, 29 Nov 2026 23:10:32 +0530
X-Gm-Features: Aa3M54qxn3bBLYEHAMHXf21pSJAt-pwUYdMenrkhNTAbF94rdNp7QwVCcPeHZas
Message-ID: <CADq=QSwzYDiqmrnVtFAT791p0EfsYXaFv4CvcDNyudbMR7f2Og@mail.gmail.com>
Subject: Re: [PATCH wireless 1/2] wifi: mac80211: do not copy the mesh RSN IE
 twice into the beacon
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Kapil Vaswani <kapil@presceralabs.ai>, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Johannes,

Sorry for the delay. We have submitted another patch by condensing the
commit message and the comments. The link to the patch is as follows:
https://lore.kernel.org/all/20261129171732.1877563-1-piyus@iiitd.ac.in/

Please let us know if this is OK.

Thanks and regards,
Piyus Kedia
Kapil Vaswani


On Tue, Nov 24, 2026 at 7:32=E2=80=AFPM Johannes Berg <johannes@sipsolution=
s.net> wrote:
>
> On Tue, 2026-11-24 at 06:05 +0530, Piyus Kedia wrote:
> > ieee80211_mesh_build_beacon() budgets the user's extra IE blob once:
> >
> >       tail_len =3D ... +
> >                  ifmsh->ie_len;
> >
> >       bcn =3D kzalloc(sizeof(*bcn) + head_len + tail_len, GFP_KERNEL);
> >
> > but two of the builders that fill the tail draw from that blob.
> > mesh_add_vendor_ies() emits everything from the first vendor IE to the
> > end of it:
> >
> >       offset =3D ieee80211_ie_split_vendor(ifmsh->ie, ifmsh->ie_len, 0)=
;
> >
> >       if (offset < ifmsh->ie_len) {
> >               len =3D ifmsh->ie_len - offset;
> >               data =3D ifmsh->ie + offset;
> >               ...
> >               skb_put_data(skb, data, len);
> >
> > while mesh_add_rsn_ie() searches the whole blob:
> >
> >       data =3D cfg80211_find_ie(WLAN_EID_RSN, ifmsh->ie, ifmsh->ie_len)=
;
> >
> > A blob that begins with a vendor IE therefore has its RSN IE emitted
> > twice - once inside the verbatim vendor range, once on its own - and th=
e
> > tail copy runs past the allocation:
> >
> >   BUG: KASAN: slab-out-of-bounds in ieee80211_mesh_build_beacon+0xe3f
> >   Write of size 479 at addr ffff88805ca1887b by task syz-executor
> >    __asan_memcpy
> >    ieee80211_mesh_build_beacon          net/mac80211/mesh.c:1110
> >    ieee80211_start_mesh                 net/mac80211/mesh.c:1187
> >    ieee80211_join_mesh                  net/mac80211/cfg.c:3330
> >    rdev_join_mesh
> >    __cfg80211_join_mesh                 net/wireless/mesh.c:214
> >    nl80211_join_mesh                    net/wireless/nl80211.c:15399
> >
> > One NL80211_CMD_JOIN_MESH carrying such an NL80211_ATTR_IE is enough.
> >
> > Confine the RSN search to the non-vendor part of the blob, so the two
> > builders cover disjoint ranges and their total cannot exceed the single
> > ifmsh->ie_len the beacon was sized with.  The blob reaches us having pa=
ssed
> > validate_ie_attr(), which walks the element chain and requires it to en=
d
> > exactly at the end of the attribute, so the split returns an element
> > boundary that is not past ifmsh->ie_len.
> >
> > An RSN IE placed behind a vendor IE is still emitted, as part of that
> > verbatim vendor range; nothing that a well-formed configuration sends i=
s
> > dropped.
> >
> > How this was found: by AI-driven fuzzing built on top of syzkaller.  It=
s
> > analysis was checked by hand against the code, the fault was reproduced=
 on
> > net.git main under KASAN, and the patched kernel is clean on the same
> > reproducer with ordinary secure-mesh beacons unaffected.
> >
>
> Please write a better commit message. This is *mostly* just stating the
> obvious, as LLMs always do.
>
> johannes
