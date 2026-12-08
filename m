Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796729773;
	b=tU9+WGvbi0+1xTqU0TXA11V4eSJQ3smUAfuYfrCthAL/rn/p+KI5ZYGm4MfZKiybzi26
	 /xazWFn7iauPV05S4HdRQO8TodLu7kEM7dU5+iJWek8LZPIIUZW5yTGMbR1RVuK/UxnxQ
	 FVohWQbl+uiTF7loMud2Fdq2Q2l5ifFtDRLeN77WRi6zMJWz+9j3yWOWg7pNV39JzFGIi
	 STwQ3RsMuePL6UwSZj7/8nlhnXX9qfk/qRjXOrQNqpEI9srhWU9+JazTg13QX6+IOZBnr
	 aOEwT+z3BC9rcO9A2aeYjK8Ei3u6EYVSmh6XgMYOYwXbslHrRMDAStDgE66NjwuqkKw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796729773;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Kfrl8ewCtxf+5M72ZUmZk/SWoyWDZ9kEOpEZRUEoqSg=;
	b=MJsQwFClll8ELOTkFMtLbHUcihhXPqNYOaa8aE1Oo+GO/JUUWreJCY+6w97scZZTkCaT
	 xIhgWZY9NBxfXyqcFdfB2CUZ1tQHHhgD0JUI+bO8TZ13vLtRMfb5p/g3lgxCU+TFlUI0U
	 96GstUkqsMYw/oiHasL6qkGt12eVwUAU2etwGElGTjv5V8I2eigMSjLOkcQnEcCm3OjLG
	 RONyriulNHDjh6h0VZY256JLItoOclEQ4gPLpliAEu4b9x9Myp3YgESpbqyLaDpOCbEEG
	 qvmTl7qGmxI1LvogOpVE/16CPj/SOG86y+yL/M7GfFa6/bswddk00iFxVDZFk1Dfoiw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=UKF9l3In;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E823D606A31D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 11:36:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E823D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=UKF9l3In
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6bb06dc1fffso5379097a12.3
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 03:36:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796729771; cv=none;
        d=google.com; s=arc-20260327;
        b=P9ceuZFPjUc2VW2wmwjSkZhrWQDAfn+3NkdVzWhlTa9bkfSm2f9smLBSilUDYt83/U
         9w978LqSvtr2QUD8Urh+282YZLXUKQrH98WZG5av9PZVDHPSEg+dmcXVG+9e3wRvcxpC
         U+CwCZ6Q5OQE51n9MSaKkHFx2Yh3HuCVqjpKRuw0tP+El+xc4G2/4hqsdXNWwOJEoQmc
         dWz6dan4XfFg8rqhk1Qhl7/o9BwWQfXY5SfiR+EYthanXF0f4lBOW63mq/N5K8kTrhHR
         1qMiRgWKivXlitafnrVtqvT+XM9lZOt3/PFKsEVBOgu1eM1BXCN1RTkjKQ0McvGkz+dV
         xfUA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Kfrl8ewCtxf+5M72ZUmZk/SWoyWDZ9kEOpEZRUEoqSg=;
        fh=r02zau96NGTUsMpTpQGUmlg7z5vMOAHzwJ3dupzqfA0=;
        b=StjS3uSshlQMCv0yBg4YVYjgYlYJt9lNUiQpRyw8wAGTSXnhb+7h6DE/ahe2SGUvwV
         6lS0E/m7uM86asLo4pNF3ueuETzFnM+2CFOkGxqRfDBn3bhy0CsMhUlyz17ZHzAR1AEm
         m9ZblRuhRyVsN7+1+WQeAkiEK/OzWHLzOWeS2oH455Fo/LnlkCfI/CAEIDw3xePknhOX
         kLnVGyBFLHbTteNnJWgFpdpJfZeF8BPPfm3x2VBrvfQWu00Ln1/ZhY7uIaIjQjW5/G/h
         RD3od84yBCqQ3SuZJiEXefOpmkMrfSM9gQD5EoLoN0wIKlVESMFtuLT1l0X/ksXGMLAU
         w9cg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1796729771; x=1797334571; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Kfrl8ewCtxf+5M72ZUmZk/SWoyWDZ9kEOpEZRUEoqSg=;
        b=UKF9l3In61neycl30OioquRDtCMDPgtkmpLtWLQvMGSE/xTkyPgF4UaoCTwtFjBhOy
         arCrjuOFIq9+ktiyR+9u8UiC9co71iB2tXdiZjrIkctbZGbiUiJ37L+EA+4GEmTysOdw
         eHeB1a28j0U+/o0iVpB5kMP7hseYekedi6bYY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796729771; x=1797334571;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Kfrl8ewCtxf+5M72ZUmZk/SWoyWDZ9kEOpEZRUEoqSg=;
        b=CM5lFyZHLA5QRglAUKO5KDlmVdGB1JnC0lGpDMrHrmojAyNjn7eNTsFgR9GYj+vEXY
         fnCYRreNtBfgVjEGGv0pntv3xQ4MCah5b7++5H6V2rH/JAn+UIatXlMzmbYJaSov++Tr
         wDwqCINg4QDpl5xYp6XWwFeTWJ6UkAf9FMW2BGNt69dS4kDkfQePyafSCHZJUAx7UV11
         zLaL8Xv43UsfWWECb4VMReH6wbE5ZfezsdXyKE2lSSL13TiVLLCD5t1PWZ2v+7+wa1vj
         Pc/at4Om2vkdAtXag0HgOhTNL42fngTRYlToRg/Jc8kbqZgNf8zlSJpD80a/V6y/Q8py
         tnMw==
X-Forwarded-Encrypted: i=1; AL+hErHZctSmvhJZ0LRQ1+6K25yOKNWqzRxSlXKazslOAFLSM56eLidZJew4zWNGxpVSdNjvdw0gVv8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFylqWtauqf+Jh3ahsIGZIynI5vGWrz31jl8Vo42jWSta2uP1tm
	wlQQSioUmSMzxMIcd9ZexFQirdMHMrm7ret2EYHc4llGCo7ynCujh9w6XG6enx+ZSJ+tfyyZlL8
	pADRJbDW7s8vvDyjx7sfEQgWLoKu6nrrQqWjWgMRF1g==
X-Gm-Gg: AZFdTZeF/oQJjFiKQO+52Q1i+VflSZ12Q/EOCgJPiPxRcYpNDRWrca+qZPNq8JDfsfG
	P9GLxM780FpnhRgLsxM+17VlIGtW5eyTIVwOBFDwC6i52t9G42uJ+rZQ9zgftPfKwKSqwB/eWT3
	4hO7MZwsg2YP5nZAkNRrMshkqOCtkX8v3PqhNVrrFZOtQpu6p5UWeVfxl/wp9/REXjgidofLRWO
	xtr3OfWe5GnBEbBBdSd77zKwuvfhF7n/Zrld3JCE0vYdpAPmXWymwZtFgk6ddKt9xPEaBcHrI+P
	2DvBj3/ilgz4AVmgmprVyTD7GC0k17G2kbA43VmGkeE118ieeICYZ1j2m7oe55EIXMSV0gg2n8R
	PwjimR/+skfNgbvF9RiU1Rmwha3f7pFlcUTDARfJdehUzEmcxt8ibAuU5cuxAvUrde48NM8EV2m
	phJHxcO1UOrvol9qr3J40O1wjIG2q1Vv7rNd7SfHBmA82PSYU22Cvu2DI=
X-Received: by 2002:a05:6402:5106:b0:6b7:b872:27c0 with SMTP id
 4fb4d7f45d1cf-6bcc226318bmr8831263a12.44.1796729771349; Tue, 08 Dec 2026
 03:36:11 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261129171732.1877563-1-piyus@iiitd.ac.in> <179605927904.3146.1761227326662245564@kernel.org>
 <CADq=QSyGSevkyxVBEz39X1nf3JQc02V5DaqXMma6sshCSri2Zw@mail.gmail.com>
In-Reply-To: <CADq=QSyGSevkyxVBEz39X1nf3JQc02V5DaqXMma6sshCSri2Zw@mail.gmail.com>
From: Piyus Kedia <piyus@iiitd.ac.in>
Date: Tue, 8 Dec 2026 17:06:00 +0530
X-Gm-Features: Aa3M54onEWFL1x-JU2_5sD31KLA5abQZ3xF6ACqBuv3R1eT0_zjCWzyFwlqyjKE
Message-ID: <CADq=QSyiZxOzaDrwCSwCibvF7UgEov6ZQtXdBJrZd-md3dSb-w@mail.gmail.com>
Subject: Re: [PATCH wireless v3] wifi: mac80211: mesh: avoid duplicating RSN
 IE after vendor IEs
To: netdev-bot+sashiko@kernel.org
Cc: johannes@sipsolutions.net, linux-wireless@vger.kernel.org, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org, kapil@presceralabs.ai, 
	stable@vger.kernel.org, kuba@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Posted in a wrong thread. Extremely sorry about this.

On Tue, Dec 8, 2026 at 5:02=E2=80=AFPM Piyus Kedia <piyus@iiitd.ac.in> wrot=
e:
>
> Sorry, we somehow missed this email.
>
> > Do the two helpers still use the same boundary when the split position
> > is 256 or more?
>
> No.  The u8 offset in mesh_add_vendor_ies() wraps and the RSN IE is
> copied twice even without a vendor element, as you describe.  With
> your 511-byte layout v2 still writes past the beacon here, and so does
> the reproducer from our original report, which takes the same route.
>
> > Could the u8 truncation itself be removed instead?
>
> Yes.  v3 makes ifmsh->ie_len and the lengths in both helpers size_t
> and drops the clamp, so it no longer depends on the separately posted
> "wifi: mac80211: store the mesh IE blob's length without truncating
> it":
>
> https://lore.kernel.org/all/20261208112510.4039322-1-piyus@iiitd.ac.in/
>
> Best,
> Piyus
>
> On Mon, Nov 30, 2026 at 10:51=E2=80=AFPM <netdev-bot+sashiko@kernel.org> =
wrote:
> >
> > Thank you for your contribution! Sashiko AI review found 2 potential
> > issue(s) to consider.
> >
> > Critical: 0 =C2=B7 High: 1 =C2=B7 Medium: 0 (1) =C2=B7 Low: 1
> >
> > If you believe none of the issues are legitimate, please reply to each
> > issue of Medium severity or higher and explain why the AI is wrong.
> > If any of them are legitimate and you plan to respin, please let patchw=
ork
> > know by including "pw-bot: cr" as a separate line at the end of your re=
ply
> > (one such reply per series is enough).
> >
> > - [High] The fix is incomplete.
> > - [Low] The Signed-off-by chain does not show what role Kapil Vaswani
> >   played.
> >
> > Pre-existing issues:
> > - [Medium] The uAPI policy and the internal field width disagree.
> >
> > --
> >
> > wifi: mac80211: mesh: avoid duplicating RSN IE after vendor IEs
> >
> > This patch limits the RSN element search in mesh_add_rsn_ie() to the pa=
rt
> > of the mesh IE blob before the first vendor IE. The goal is that
> > mesh_add_vendor_ies() and mesh_add_rsn_ie() no longer both emit the sam=
e
> > RSN IE. The split offset is also clamped to ifmsh->ie_len, because a
> > truncated u8 ie_len can end in the middle of an element.
> >
> > Link: https://lore.kernel.org/all/20261125043805.883952-1-piyus@iiitd.a=
c.in/
> >
> > > Signed-off-by: Kapil Vaswani <kapil@presceralabs.ai>
> > > Signed-off-by: Piyus Kedia <piyus@iiitd.ac.in>
> >
> > [Severity: Low]
> > This isn't a bug, but the From: author is Piyus Kedia, the first
> > Signed-off-by is Kapil Vaswani's, and there is no Co-developed-by: tag.
> >
> > Documentation/process/submitting-patches.rst says co-authors get a
> > Co-developed-by: tag, followed right away by their Signed-off-by:. It a=
lso
> > says the SOB order should follow the patch's history.
> >
> > Is a Co-developed-by: tag missing here, or should the SOB order change?
> >
> > > diff --git a/net/mac80211/mesh.c b/net/mac80211/mesh.c
> > > index 8f88141253758..3e1a3273801be 100644
> > > --- a/net/mac80211/mesh.c
> > > +++ b/net/mac80211/mesh.c
> > > @@ -377,14 +377,27 @@ int mesh_add_vendor_ies(struct ieee80211_sub_if=
_data *sdata,
> > >  int mesh_add_rsn_ie(struct ieee80211_sub_if_data *sdata, struct sk_b=
uff *skb)
> > >  {
> > >       struct ieee80211_if_mesh *ifmsh =3D &sdata->u.mesh;
> > > +     size_t prefix;
> > >       u8 len =3D 0;
> > >       const u8 *data;
> > >
> > >       if (!ifmsh->ie || !ifmsh->ie_len)
> > >               return 0;
> > >
> > > +     /*
> > > +      * Only search before the first vendor IE: mesh_add_vendor_ies(=
)
> > > +      * copies everything from that point onward verbatim, so an RSN=
 IE
> > > +      * after a vendor IE would otherwise be emitted twice and overr=
un
> > > +      * the beacon allocation.
> > > +      *
> > > +      * Clamp to ifmsh->ie_len because ieee80211_ie_split_vendor() c=
an
> > > +      * overshoot if a truncated ifmsh->ie_len ends mid-element.
> > > +      */
> >
> > [Severity: Medium]
> > This is a pre-existing issue, but the truncation this comment mentions
> > seems to come from a mismatch between the uAPI policy and the field wid=
th.
> >
> > mesh_setup_params_policy in net/wireless/nl80211.c accepts up to
> > IEEE80211_MAX_DATA_LEN (2304) bytes:
> >
> >         [NL80211_MESH_SETUP_IE] =3D
> >                 NLA_POLICY_VALIDATE_FN(NLA_BINARY, validate_ie_attr,
> >                                        IEEE80211_MAX_DATA_LEN),
> >
> > copy_mesh_setup() in net/mac80211/cfg.c kmemdup()s the whole buffer. It
> > then stores the size_t length in the u8 ifmsh->ie_len without a range
> > check:
> >
> >         ifmsh->ie_len =3D setup->ie_len;
> >         ifmsh->ie =3D new_ie;
> >
> > So any IE blob of 256 bytes or more is cut down modulo 256 without any
> > error, and the cut can land inside an element.
> >
> > Would beacons and peering frames then carry a partial or malformed
> > element? When the length is an exact multiple of 256, would they carry =
no
> > IEs at all?
> >
> > > +     prefix =3D ieee80211_ie_split_vendor(ifmsh->ie, ifmsh->ie_len, =
0);
> > > +     prefix =3D min_t(size_t, prefix, ifmsh->ie_len);
> > > +
> > >       /* find RSN IE */
> > > -     data =3D cfg80211_find_ie(WLAN_EID_RSN, ifmsh->ie, ifmsh->ie_le=
n);
> > > +     data =3D cfg80211_find_ie(WLAN_EID_RSN, ifmsh->ie, prefix);
> >
> > [Severity: High]
> > Is the clamp enough to keep the two helpers' ranges disjoint? The clamp
> > exists only here. mesh_add_vendor_ies() still stores the same split res=
ult
> > in a u8:
> >
> > net/mac80211/mesh.c:mesh_add_vendor_ies() {
> >         u8 offset, len;
> >         ...
> >         /* fast-forward to vendor IEs */
> >         offset =3D ieee80211_ie_split_vendor(ifmsh->ie, ifmsh->ie_len, =
0);
> >
> >         if (offset < ifmsh->ie_len) {
> >                 len =3D ifmsh->ie_len - offset;
> >                 data =3D ifmsh->ie + offset;
> >         ...
> > }
> >
> > Suppose ieee80211_ie_split_vendor() overshoots to 256 or more. Here,
> > prefix becomes ifmsh->ie_len. In mesh_add_vendor_ies(), offset wraps
> > modulo 256 instead, so it can pass the offset < ifmsh->ie_len check.
> >
> > As an example, take a well-formed 511-byte NL80211_MESH_SETUP_IE with
> > three elements:
> >
> > - an RSN element with 252 bytes of data at offset 0
> > - an element with 0 bytes of data at offset 254
> > - an element with 253 bytes of data at offset 256
> >
> > The call chain then goes like this:
> >
> > copy_mesh_setup()
> >     ifmsh->ie_len =3D 511 & 0xff =3D 255 (full 511-byte buffer kept)
> >
> > ieee80211_ie_split_vendor(ie, 255, 0)
> >     walks 0 -> 254 -> 256, returns 256
> >
> > mesh_add_rsn_ie()
> >     prefix =3D min(256, 255) =3D 255
> >     finds the 254-byte RSN at offset 0 and emits it
> >
> > mesh_add_vendor_ies()
> >     offset =3D (u8)256 =3D 0
> >     0 < 255, so all 255 bytes are copied again, RSN included
> >
> > That is 509 bytes of IEs. ieee80211_mesh_build_beacon() reserves only o=
ne
> > ifmsh->ie_len in tail_len to cover both helpers.
> >
> > The skb_tailroom() checks look at the scratch skb, not at the beacon_da=
ta
> > allocation. If unused optional IEs (HT/VHT/HE/EHT) leave slack there,
> > those checks pass, and the final copy writes past beacon_data:
> >
> > ieee80211_mesh_build_beacon()
> >         bcn->tail_len =3D skb->len;
> >         memcpy(bcn->tail, skb->data, bcn->tail_len);
> >
> > Can this still overflow beacon_data the same way as the KASAN report in
> > the commit message? mesh_plink_frame_tx() uses the same two helpers. Wo=
uld
> > it also still emit a duplicate RSN IE in peering frames?
> >
> > The commit message and the new comment both say the two helpers cover
> > disjoint ranges:
> >
> >   Restrict mesh_add_rsn_ie() to the prefix before the first vendor IE s=
o
> >   the two helpers cover disjoint ranges
> >
> > That doesn't seem to hold for this input. Any of these might close the
> > gap:
> >
> > - compute the offset in mesh_add_vendor_ies() the same way (size_t with
> >   the same clamp, or a shared helper)
> > - reject setup->ie_len above 255 in copy_mesh_setup()
> > - widen ifmsh->ie_len
> >
> > Would one of them make sense?
> >
> > --
> > Sashiko AI review =C2=B7 https://netdev-ai.bots.linux.dev/sashiko/#/pat=
chset/20261129171732.1877563-1-piyus%40iiitd.ac.in
