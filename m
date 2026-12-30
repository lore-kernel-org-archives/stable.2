Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798653216;
	b=fdK6r+I3I2j/zk4UEWPPfEGlcSUaQdf7+YJhp7412gTrCmjmwwEywlhH9GXcYVBx04YA
	 y1BqRSUQA87uZaMWztXgye6jZACgeeMrVjADwuz+Wq8C7JL1yu+JrGqgWeEY7XB4Hg24A
	 QK6gGplaJlLbVLuiCOJeZc3+KmJFDaHiCG9Huz+EM/YEY16SbEJn6ZuFaWXttvm6c+LRF
	 H54VnWhVFFPE/FIVJw6z+k0A6pN4PyJLr7idYCKO5Ou4HPADDTorr31FV3ckIqCRtXCZg
	 T1+sRpJf4A1A4WltpBl93dHODi6KMXkc8u0YSBXNfVg1dbDoltYwqi/4v3BIOJr4B9A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798653216;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=pOGQ0f9YgjMDLJzwDG+1ooaqN6x3nXjcSiMUepYRZlE=;
	b=repCA2y8OdzF/XQsWs7k+LquHkjVekAj3Bz10+UESdWBlwiZEAiFpXoZLD5bIdk2Epa0
	 CSCcPa3w77UWdroruH+p0PaP/UklwjJRfk9912XGUdTIGbzx+mqSONgatLVua0JiwXhs9
	 fE7Ae4jevFQA3nA0sRM08OGa/qCtLXfsu4qMsT7wA0rKk8iPDRKSlTP1wr+DQgLGsu3Vp
	 veWyG0kfGR5CKTjGIScLhG0RfHAo1i6DBdl9Qm6lWjLyXxcSBUwohcHuWAKQFD5UWlDCo
	 8ztUkAW/cMI2m5PE9JsZBQbvTHYBhQEOmOEwEjh3Zv2h/oCejKfkNKGQwptwXk3+S5Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mpTAHNbP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.174
Received: from mail-yw1-f174.google.com (mail-yw1-f174.google.com [209.85.128.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03209606A683
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 17:53:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03209606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mpTAHNbP
Received: by mail-yw1-f174.google.com with SMTP id 00721157ae682-8b8f73b7093so70302187b3.1
        for <stable@vger.kernel.org>; Wed, 30 Dec 2026 09:53:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798653215; cv=none;
        d=google.com; s=arc-20260327;
        b=XVbfaEN0yN7fIAfVEcpaaBanwlxzC3TC7qPyV99cf/mK7nRtC0pomIAJoA1r7LQftL
         Gf8o4Wx+XwBuU4nINJzU+cQFD9NYA1Z7EebCK/aLZg48lzyGvbmzpB2VGvHn0dy11BYr
         aMqDFJ+RRqlBimgyjNJv9SpzBf58eMxNOwYpJBDbvucsVeP+Siv4Os6Zg3A9Do+5Szsk
         KVXz6vE2XlNEcURNFn8TuZFCvweWDy6PXVYs6V2/n7u4zHUPBJEANUHEGjYx8ooRcW6d
         +T58SEMe6LPdP9NhmV0LFudOJaTRNeGjg4RrzA6ZI+8ZixO8AcAva+gg8A/YnjnFqJPu
         8uNQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=pOGQ0f9YgjMDLJzwDG+1ooaqN6x3nXjcSiMUepYRZlE=;
        fh=r+4khc+lvLi9MpvGOGSjPwCPDpi30vtcO0PtCaBqrX4=;
        b=f9RwfNRQXcBNmZxz9UTnxIkXD/9x0jlJ7U2utNJqE0AEC3S3fmhxVrcYEo2jiJ1Yt+
         Rn8kZ5xyu5AU4NmcQRS7kBPCYWqAOKh9yjg1wpOHiEphHjeaHKS5zFXm3v+Owyyd7Clf
         4UHV0xRTe+g30DTkNY7sbHc8DmTmapb1yImWbesSfHguj04Bxd/XdVmcQdMmKjv+ZYl0
         Iq0FTlN7N5TREFCYzkdTsBlerc9FLXl5b6pE1w2fRhrsKajnNkoThTmmX+HgS0VqPLrS
         sUAwTOC+xqr70pI1aaLNUaput1e9G86LmV2ftd6p6k+JYLX2OwxnjxXcHxKDnKTz3JeM
         YfTw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798653215; x=1799258015; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pOGQ0f9YgjMDLJzwDG+1ooaqN6x3nXjcSiMUepYRZlE=;
        b=mpTAHNbPwsdeYfk2aG/suSvTFC0H/uSgHvr8DxRSpmP1Aj+41N7de+dndPeHCxTtwA
         WNcFsnCLGvMw00Ff1MFM+lAGH/bulKglMzFYA+6evJQWAgNVDlRLIhOfP2vCVI3JNuib
         ri8DmahdLBpgVnl2jQGVhwsJyJa6AjOAxccyGi/08GJ5VZHwKbrbLuY7/XUi2BBFBFJ5
         Zo0Amr5nkM72eXrqM+c6PJzSeQNGyop2+dE5nEDC9pdMcBpZfLIeu0x/iF/AhgshgHP3
         c/nChUfz7EDpKnA1ggr0vVKZSQkpUiSX58goWvh8JDWS/bD7dpVnUzz+NSZVtKQ1RLIz
         fHVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798653215; x=1799258015;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pOGQ0f9YgjMDLJzwDG+1ooaqN6x3nXjcSiMUepYRZlE=;
        b=J0cspqNd3w/VcESmG+P3YbYoLG4EJ/S6Nyp4o4FL9KaJ75qTYr490u4LLhBwkRT7mo
         9wTaejlVG5tpb6m/OK5cl0yo138809ZnVAPe562yMnKQKhjkW00OU9P1rXXZfqFrAWOX
         3EuvUux7X+a1WRpcI0/wMXloCFs3LBWtn9WSrYCwzD5uuHxZ3zj4X2yENbD+07apOAJp
         bDQ05bwbxW2mEASq0GicIJuC2XZdM/ws9iW2iBVgatc/hcfNvcBwKn9LoVExqQpKkhVr
         4/AsBxoFgHBQy9h45h+/s2cF0luAvIujy+Aiiukp5d3jgTX2DWu7FFHppsEm2U9Kdd3f
         LzqQ==
X-Forwarded-Encrypted: i=1; AL+hErGSCGmNJy/nQ93qLXZNyBIGXQGUJZkzIFvddSG50SzEAcTRBlnrNO6xkX7K4ljKYSvIb35mzps=@vger.kernel.org
X-Gm-Message-State: AB4q+uFtSHiVGjxTw3DZo9pOFNqGzP3SS1v/L4emeveM6C1nRiN7QIeQ
	wP419RwKP75AgJUwjU0vBYnoCTEdPCAzzXAXqSMMKnmf+SgZtTlYtvFGvr+Gl10qRciNcMOmeb2
	g1ZQi09P5m0ghPu5jWm9sMGUTdUtG4rE=
X-Gm-Gg: AZFdTZc5drokqc+Cae+UBXvbSv/0+LGUTSV6Q0oCqdMTk4UpyMk3LpRHKH7ae7F3ZqR
	Pco+r/Wp9dIoqOHou/XLCX4vP4LyXEESSiz4cs/WEeIE0UvQk3etldmLSYagcXL1UAM0McIgIKx
	xBobexuMSHZEiPjQ6uOD2r5fdKSFLAY+OyFC+zqODqbTJRG72zF8QLvraKQzkeAdzvq4danEQBz
	f+EMpJ2ea/TCbYcNIB9KmtfDQ2DIXjijVz+Agw22ARDEaCOxhrxljm0zKbUauMXyjP1a2uw1OqG
	r/bADy7AO9AVzUOTCBrsvDb0eKz9htFKjUWPjnItHN4LzhojiMY29pmDxF1GyDSQ1anvHsQ7VmS
	WqjZ2nw84U7F5euIT3E15b87jBctTnfD0bssmFADHBJQa5VSal8nYx9YudrLn00kFew2wgUj16K
	Wz5dSizEurN6YCPIc=
X-Received: by 2002:a05:690c:e691:20b0:8b4:deb1:4aee with SMTP id
 00721157ae682-8b919097566mr44496297b3.14.1798653214797; Wed, 30 Dec 2026
 09:53:34 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261226114037.492521-4-bestswngs@gmail.com> <179860216436.2435140.10124923097756660623@kernel.org>
In-Reply-To: <179860216436.2435140.10124923097756660623@kernel.org>
From: Weiming Shi <bestswngs@gmail.com>
Date: Thu, 31 Dec 2026 01:52:58 +0800
X-Gm-Features: Aa3M54o0ZrkAC26Zjl4vO_1KzLcUEk44vkogi65P3PT97s5976qlUpdAEg6sdrY
Message-ID: <CANgPUi15sNSxz3PDRMJCYYdaFUV=2PLSsjaboHYhm_B13UTbbw@mail.gmail.com>
Subject: Re: [PATCH net] vlan: require skb->data at mac_header in __vlan_insert_inner_tag()
To: netdev-bot+sashiko@kernel.org
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org, 
	kuba@kernel.org, pabeni@redhat.com, netdev@vger.kernel.org, xmei5@asu.edu, 
	stable@vger.kernel.org, co+48333d2905a05204@bugs.sh
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 30, 2026 at 11:42=E2=80=AFAM <netdev-bot+sashiko@kernel.org> wr=
ote:
>
> Thank you for your contribution! Sashiko AI review found 3 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 1 (1) =C2=B7 Medium: 0 (1) =C2=B7 Low: 2
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>
> - [High] The patch does not fix the caller that the commit message
>   blames.
> - [Low] The Signed-off-by trailer in the commit message has a stray full-
>   width parenthesis after the email address: 'Signed-off-by: Weiming Shi=
=E2=80=A6
> - [Low] The kernel-doc for __vlan_insert_inner_tag() and its wrapper
>   __vlan_insert_tag() in include/linux/if_vlan.h was not updated for the=
=E2=80=A6
>
> Pre-existing issues:
> - [High] This problem wasn't introduced by this patch, but skbs with
>   mac_len > ETH_HLEN still pass through the bridge whenever=E2=80=A6
> - [Medium] This problem wasn't introduced by this patch, but bonding IPv6
>   neighbor solicitation probes over stacked VLANs still get the inner=E2=
=80=A6
>
> --
>
> vlan: require skb->data at mac_header in __vlan_insert_inner_tag()
>
> This commit makes __vlan_insert_inner_tag() return -EINVAL when mac_heade=
r is
> set but skb->data does not point at it. The aim is to prevent MAC header
> corruption and a 16-bit mac_header wrap that led to an out-of-bounds read=
 in
> the bridge receive path. Callers with an unset mac_header are unaffected.
>
> > Signed-off-by: Weiming Shi <bestswngs@gmail.com>=EF=BC=88
>
> [Severity: Low]
> This isn't a code bug, but there's a stray full-width parenthesis after t=
he
> closing angle bracket in the Signed-off-by trailer. Could it be removed?
>
> > diff --git a/include/linux/if_vlan.h b/include/linux/if_vlan.h
> > index c0cfb87d66825..5433c151ca132 100644
> > --- a/include/linux/if_vlan.h
> > +++ b/include/linux/if_vlan.h
> > @@ -367,6 +367,10 @@ static inline int __vlan_insert_inner_tag(struct s=
k_buff *skb,
> >       const u8 meta_len =3D mac_len > ETH_TLEN ? skb_metadata_len(skb) =
: 0;
> >       struct vlan_ethhdr *veth;
> >
> > +     if (unlikely(skb_mac_header_was_set(skb) &&
> > +                  skb_mac_header(skb) !=3D skb->data))
> > +             return -EINVAL;
> > +
>
> [Severity: High]
> Does this check cause every well-formed frame on the reported bridge path=
 to
> be dropped, rather than tagged and bridged?
>
> The commit message points at the VLAN protocol-mismatch branch of
> __allowed_ingress(), but that caller is unchanged and still pushes a fixe=
d
> ETH_HLEN:
>
> net/bridge/br_vlan.c:__allowed_ingress() {
>     ...
>         skb_push(skb, ETH_HLEN);
>         skb =3D vlan_insert_tag_set_proto(skb, skb->vlan_proto,
>                                         skb_vlan_tag_get(skb));
>         if (unlikely(!skb))
>                 return false;
>
>         skb_pull(skb, ETH_HLEN);
>     ...
> }
>
> After a VLAN_FLAG_REORDER_HDR=3D0 receive and an act_mirred ingress redir=
ect,
> skb->data is 18 bytes past the MAC header. If the frame carries a hwaccel=
 tag
> whose protocol differs from br->vlan_proto, pushing 14 bytes leaves skb->=
data
> at skb_mac_header(skb) + 4.
>
> The new condition is then always true, regardless of headroom:
>
> __allowed_ingress()
>   vlan_insert_tag_set_proto()
>     vlan_insert_inner_tag()
>       __vlan_insert_inner_tag()    returns -EINVAL
>       dev_kfree_skb_any(skb)
>
> The out-of-bounds read and the header corruption in this branch are gone,=
 but
> the changelog only says "Return -EINVAL" and doesn't mention that this
> traffic is lost.
>
> Could __allowed_ingress() push the real MAC offset, insert at the real
> mac_len and pull back by the matching amount instead? vlan_do_receive()
> already does this:
>
> net/8021q/vlan_core.c:vlan_do_receive() {
>     ...
>         unsigned int offset =3D skb->data - skb_mac_header(skb);
>     ...
>         skb_push(skb, offset);
>         skb =3D *skbp =3D vlan_insert_inner_tag(skb, skb->vlan_proto,
>                                             skb->vlan_tci, skb->mac_len);
>         if (!skb)
>                 return false;
>         skb_pull(skb, offset + VLAN_HLEN);
>         skb_reset_mac_len(skb);
>     ...
> }
>
> [Severity: Low]
> Should the kernel-doc in include/linux/if_vlan.h be updated for this new
> precondition? The comments above both __vlan_insert_inner_tag() and its
> wrapper __vlan_insert_tag() still say:
>
>  * Does not change skb->protocol so this function can be used during rece=
ive.
>  *
>  * Returns: error if skb_cow_head fails.
>
> Neither comment says that skb->data must point at the MAC header when
> mac_header is set, or that -EINVAL is returned otherwise.
>
> On receive, skb->data is normally past the MAC header, so a caller follow=
ing
> the "can be used during receive" text without first pushing back to the M=
AC
> header would now get -EINVAL.
>
> [Severity: Medium]
> This is a pre-existing issue and was not introduced by this patch, but ca=
n
> bonding IPv6 neighbor solicitation probes over stacked VLANs still get th=
e
> inner tag written into the ICMPv6 message?
>
> In drivers/net/bonding/bond_main.c, bond_ns_send() inserts the VLAN tags
> before any IPv6 or Ethernet header exists:
>
> drivers/net/bonding/bond_main.c:bond_ns_send() {
>     ...
>         skb =3D ndisc_ns_create(slave_dev, daddr, saddr, 0);
>     ...
>         if (bond_handle_vlan(slave, tags, skb)) {
>                 slave_update_last_tx(slave);
>                 ndisc_send_skb(skb, &mcaddr, saddr);
>         }
> }
>
> At that point skb->data points at struct nd_msg. ndisc_alloc_skb() only s=
ets
> the transport header, so mac_header is unset and the new check is skipped=
.
>
> For a nonzero inner VLAN ID, bond_handle_vlan() then calls:
>
>         skb =3D vlan_insert_tag_set_proto(skb, tags->vlan_proto,
>                                         tags->vlan_id);
>
> This moves the first 12 bytes of struct nd_msg as if they were Ethernet
> addresses, and writes the TPID and TCI inside the target address.
>
> ndisc_send_skb() also still finds icmp6_hdr(skb) at the old start of the
> message, which is now skb->data + 4, so the checksum is stored at the wro=
ng
> offset too.
>
> Would these malformed probes go unanswered and lead bonding to mark the
> slaves down when ns_ip6_target is reached through two stacked VLAN device=
s?
>
> [Severity: High]
> This isn't a bug introduced by this patch, but can skbs with
> mac_len > ETH_HLEN still be forwarded by the bridge with a corrupted Ethe=
rnet
> header when __allowed_ingress() doesn't need to insert a tag?
>
> That is the case when VLAN filtering is off, when there is no hwaccel tag=
, or
> when the hwaccel tag protocol matches the bridge. __vlan_insert_inner_tag=
()
> is never called there, so the new check doesn't run.
>
> With VLAN_FLAG_REORDER_HDR=3D0, vlan_do_receive() leaves skb->data 18 byt=
es past
> the MAC header. If tc then redirects the skb to the ingress of a bridge p=
ort,
> tcf_mirred_to_dev() in net/sched/act_mirred.c finds skb->data at the netw=
ork
> header and makes no adjustment:
>
>         expects_nh =3D want_ingress || !m_mac_header_xmit;
>         at_nh =3D skb->data =3D=3D skb_network_header(skb);
>         if (at_nh !=3D expects_nh) {
>
> br_handle_frame_finish() in net/bridge/br_input.c uses eth_hdr(skb), the =
real
> header, for the locked-port check, FDB learning and destination lookup.
>
> On transmit, a fixed ETH_HLEN is pushed:
>
> net/bridge/br_forward.c:br_dev_queue_push_xmit() {
>         skb_push(skb, ETH_HLEN);
>         if (!is_skb_forwardable(skb->dev, skb))
>                 goto drop;
>     ...
> }
>
> Doesn't this start the transmitted frame 4 bytes into the original MAC
> header? With original destination D and source S, the wire addresses woul=
d be:
>
>   destination: D[4..5] S[0..3]
>   source:      S[4..5] TPID TCI
>
> These differ from the addresses used for the FDB, locked-port and ebtable=
s
> decisions. Once this topology is configured, any sender on the VLAN could
> trigger it and would control most of the emitted address bytes.
>
> The commit message says broader mac_len normalization across act_mirred a=
nd
> bridge ingress is left to separate changes. Is this path intended to be
> covered by those?
>
> >       if (unlikely(!pskb_may_pull(skb, mac_len)))
> >               return -EINVAL;
> >
>
> --
> Sashiko AI review =C2=B7 https://netdev-ai.bots.linux.dev/sashiko/#/patch=
set/20261226114037.492521-4-bestswngs%40gmail.com


Hi,

the [High] item: frames with mac_len > ETH_HLEN were already
corrupted here before (and bridge egress also assumes ETH_HLEN), while
normal

REORDER_HDR=3D1 QinQ frames have mac_len =3D=3D ETH_HLEN and are
unaffected.

Dropping misaligned skbs in __vlan_insert_inner_tag() is intentional.

I will fix the Signed-off-by typo, update the kernel-doc comments, and
note the drop in v2.

pw-bot: cr
