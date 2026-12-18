Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797590932;
	b=vcxTibAEQ6Bx67TYml8kw15wVrYc2YG+91FT384ul7XSGFH/oJe07iFWLJoH3CtpSrIo
	 OtJUCHG6hbkW3oPEEZ3Up+UrDKSqPC5r4Eki08obrvXf/1YlyRreNQWgpvPoMsFBlT1Dj
	 lmdLxgb6YKyfe92ag8yMo0XfuCbxwEbblEbB5Okx/CG9wg8n4lcIDpwTJCnB/jOBV8ZSu
	 xvwT3HQitMQzm/gkXLjPscEu3/6V4VgJNaIJvjoDF+gBGWzA6DFEAwzRMt3PqF5mXLmHb
	 k9Jh5fVOl/RlcPgH/CzRc3cB372uQmJmMv4aUtoOJTdD1W5wbL6R8LIbUvXFPa9g4Ng==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797590932;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=AXCzvLRyuN9GCdDj/PboEPQyG1Qu59GmwFl5Wu7jw40=;
	b=srMdzNg1nEdY6/q01jT9fiyXf6KJpjag7W780DzZwkPUK6MB3s5pz75Az8ZhP8dL6SyZ
	 ozAeext5rVmmRgT2s3EoISooJ0QqRcFk53h0TjKV0Xp1ccMhKAFlO7gwnlWqL9pzbopm1
	 RITMgurwT+PGH1hPbEZMQHVA9OYGUaHoGIOUIDer2+BQQrsuaPBpKLdST33Ceq9aIfmOD
	 vYuue7iMz7whyn2qrVaQnvhEu2xaW8UPBIDDPASqHrC7YRqlpJU24EBLMFBTANtNfj3Pr
	 2r0YT/yL6BizY4BwEqWGrEg1/IsYswbdZUrkhTr5CX4WPNwagBzou08yKaI+BRg9s3Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=RO0UIi01;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=QQVYLJop;
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC662606A332
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 10:48:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC662606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=RO0UIi01;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=QQVYLJop
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797590931;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=AXCzvLRyuN9GCdDj/PboEPQyG1Qu59GmwFl5Wu7jw40=;
	b=RO0UIi01Jq4uad7/MoEEUQVh+7Gn5uR7iw4YPtX8ngTlMdEJTdxwBAIF90L9wl73ncXYWm
	y0RAUTn7H/WNUeNYgBeqveeWUErgPv2B8oUVw6QpisGrrdxRfCk4sK22888byuc4zXlQPn
	9JyXFNFw5ewXAXBCcELPxt2a+bzMCqg=
Received: from mail-yw1-f197.google.com (mail-yw1-f197.google.com
 [209.85.128.197]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-441-JNBvyxprPvqVuX7UiGZ3CA-1; Fri, 18 Dec 2026 10:48:49 +0000
X-MC-Unique: JNBvyxprPvqVuX7UiGZ3CA-1
X-Mimecast-MFC-AGG-ID: JNBvyxprPvqVuX7UiGZ3CA_1797590929
Received: by mail-yw1-f197.google.com with SMTP id 00721157ae682-8b74d3a1521so31377337b3.2
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 02:48:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797590928; cv=none;
        d=google.com; s=arc-20260327;
        b=oVUIOCY/6v2SLkZnD8mhPwOCVouUjtNvR+io8P7YnHsJhmY0nF940ThP/OP/wpoOwF
         PFPdQ1kuFAQ9OtABxqyHNOpmK32ELcaEFpXP9l9sEJaoT33ybXa2v+QwWEeWJSyVaYt1
         pb2/fmwEdfmRoDYzhOAMNeqAnHakMeMwxhBCqjCJ/nJS90/7qDCoFrwJmozaB6kAdfk6
         aWbDacGsiUGrs0xsta4R8etD/TSys8Wxhzhw2ugZa/TeNE3yhUPnsp5uFWx2tXX10FZ9
         vKK3AEBDnjKRjdIPvxonH/e2xWhWhkdrZr2o3ESMiuiJnjiV0ui78aKT87npEl4+ZJJX
         96dg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=AXCzvLRyuN9GCdDj/PboEPQyG1Qu59GmwFl5Wu7jw40=;
        fh=ZvZPrT3zlNF2z5czf+/0zk9vueb6ll+kRNkGhQLaACI=;
        b=jc8HfENxOOcWJLOu3nwrT8jKnEYeGLs4QuJE2FZj7m/xTP/Z2D7DpcAx1VXsbAEQTX
         aMV0qfIa6pIN2CpY/07dylJfikgh9+oIxnnlO+ILo/cWe9Cg/N3OBqUWuvX9RH70tjFO
         0sofg4rwFKog1JY7Ma41x3vdLskRN7ID/4mqHlgQb/7Tf5sTkwsZnZAHy3CP6TwomBU6
         Rg+lamAfE897nLJ3RhvQ0DaUufzMmiBuWS0qZBeNUrK/fxt2BM1HzTzi5IrKOoh/fIcC
         pq/xx9eUz0peL2RnBUhgqDDGyrDtqa1tdDKedo2hXmN7n1acrBHdSHHKMgofFRYz+4LK
         r+jg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797590928; x=1798195728; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=AXCzvLRyuN9GCdDj/PboEPQyG1Qu59GmwFl5Wu7jw40=;
        b=QQVYLJopVYX224b4JEO3VHFa7w2Oji0TME5npMrc/sYASnI28CWf7mrpJyDvzSMG87
         z8kP188Eqf12u4ji6Nb08xehVAVOIF5VdVEXW3CIfDDsTfZFD7bPIvXv+rtA9S9UI7AD
         ydUrhBazxnIvtRhRgNQwQ5jt8YUVWpCAU44ndi4lKN5EX9cPyZ9s9xZLMNDfSd4Qe0aD
         C/Vshz9jL0iL+k2Kn91OyJIIvBF4mTsoBXqCWQldbPDeAG6usrG5rXUIVWiBHExvoDeo
         50PI5PytA+4k4N4V5z0CpFBv3MPuoozXOoj15pc4WQo4DuEHfPz75B/y1dC5rnjWwvXT
         HKZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797590928; x=1798195728;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AXCzvLRyuN9GCdDj/PboEPQyG1Qu59GmwFl5Wu7jw40=;
        b=kYfx4uIpCLJlmuWDQ4u4qKpHiQ1KLn4uSmxpGmdzKIekDXe3Vyz1YYsmUAul9t+Yjt
         xOSHSpN4WH5FeE1oCR8/46xKBQXSyBsbwu8dbcczUAT/BdV2pEWvidYafxHDB+wuAfsN
         aQh4/ORgHyNCvOCyPk75Q97UD0QwgVGWe9NuhF1gjt4NcrtnrZ53V/tUvsfBrKvaOdyl
         nRwIu6KxVzkByuaSm4fHopoiyyJMQYNdP2+PjKD0yDC3XPrI9p9pbOyOiFEb9e9I5SXH
         0YB3ij8nEPr1a46nRk/JrcvGSXFlU90ePLVlPL07qqF/x+HUxrFgQ33iD/QmNP9yHblv
         xcIQ==
X-Forwarded-Encrypted: i=1; AL+hErHCbMHMEXSDm3+vh2nPYeaiCxM4I/cr/yJkrGmBsPNuzgtsvhW274GaRG2g92oEqDK5b1RgqJ4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFLt0j13twE8GRnRqmPU/WC+wsmM1eJLoSSGkzrqjnIrGPo8lMf
	QOmp4CzGnzWucFVqImt2yQWENeOPZFNzd3Z6cvqvZx2CL9hkC4qFGBAo6mlGrnincvfMOa2DQfZ
	NPMMrUwV9GtJjZU/aztHpVFkJiva1S8nHnMwOyoRLLxjdNC4col78flENJ+aedCDCMM4ziBJcjD
	o4zORUBc9pSdbMnAyw4kbkZgnOr/c/0qGN
X-Gm-Gg: AZFdTZcEZvkwBCfxcv2+9DoDEdgk7d4T+DQEnEs5qpTyK+y4i1EJHVbkE4/pPn56Xh7
	aDyI1/h78m+IgUsdb3ZS7SS0Sgm9OL8D3yR8BSM0/ZGVzoSqxp4DFEbZvDZr0r0MGbjzUzbuGxv
	223PvjeS7wdVtBnEIc/Pl1NOACUEB5vNszEsUg7aI7YK//zG9rqp4p71xouI/1w1xJ+F1deqhpP
	pQPGElte/WyXEjPj5b/08mJRLN9ooD8ZSilBpgBJqgOH6uktJlEdYXufBkRCXKAxsGxtg==
X-Received: by 2002:a05:690e:1441:b0:680:168a:99dc with SMTP id 956f58d0204a3-680bd47bf95mr2360907d50.23.1797590928204;
        Fri, 18 Dec 2026 02:48:48 -0800 (PST)
X-Received: by 2002:a05:690e:1441:b0:680:168a:99dc with SMTP id
 956f58d0204a3-680bd47bf95mr2360884d50.23.1797590927572; Fri, 18 Dec 2026
 02:48:47 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214082314.15115-3-yanhaishuang@cmss.chinamobile.com> <179750676688.3147.18135254320365580969@kernel.org>
In-Reply-To: <179750676688.3147.18135254320365580969@kernel.org>
From: Eugenio Perez Martin <eperezma@redhat.com>
Date: Fri, 18 Dec 2026 11:48:11 +0100
X-Gm-Features: Aa3M54pta_176hnVXz5YtAMK4JyJgsQZgdfgz3e2hVZsT743AKhW_bCDQkCvc6A
Message-ID: <CAJaqyWdHE_eeu997Xz-t0mV9tj2Lwo-MkrDW7RJCdRiLtjBkLg@mail.gmail.com>
Subject: Re: [PATCH net v3 2/3] virtio_net: restore the VLAN filter table on resume
To: netdev-bot+sashiko@kernel.org
Cc: yanhaishuang@cmss.chinamobile.com, netdev@vger.kernel.org, mst@redhat.com, 
	jasowangio@gmail.com, xuanzhuo@linux.alibaba.com, andrew+netdev@lunn.ch, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	ast@kernel.org, daniel@iogearbox.net, hawk@kernel.org, 
	john.fastabend@gmail.com, sdf@fomichev.me, virtualization@lists.linux.dev, 
	bpf@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 12:26=E2=80=AFPM <netdev-bot+sashiko@kernel.org> wr=
ote:
>
> Thank you for your contribution! Sashiko AI review found more severe
> issue(s) in other patches of this series. This mail is only an FYI, in ca=
se
> you want to address the nit picks below when you respin.
>
> Low priority / nit picks for your consideration:
>
> - [Low] The restore loop's error handling does not match what
>   virtnet_vlan_rx_add_vid() returns, and the new field comment says=E2=80=
=A6
> - [Low] A VLAN ID removed while the virtio-net device is detached for
>   suspend stays set in vi->active_vlans and is written back into the=E2=
=80=A6
>
> --
>
> virtio_net: restore the VLAN filter table on resume
>
> This adds an active_vlans bitmap to struct virtnet_info. The bitmap is
> updated from virtnet_vlan_rx_add_vid() and virtnet_vlan_rx_kill_vid().
> The reset during suspend empties the device VLAN filter table, so on
> resume virtnet_restore_up() writes the bitmap back to the device through
> the new virtnet_restore_vlans().
>
> > diff --git a/drivers/net/virtio_net.c b/drivers/net/virtio_net.c
> > index cb336f9cc5b39..2e854fd7f8b74 100644
> > --- a/drivers/net/virtio_net.c
> > +++ b/drivers/net/virtio_net.c
>
> [ ... ]
>
> > @@ -4006,6 +4010,8 @@ static int virtnet_vlan_rx_kill_vid(struct net_de=
vice *dev,
> >       __virtio16 *_vid __free(kfree) =3D NULL;
> >       struct scatterlist sg;
> >
> > +     clear_bit(vid, vi->active_vlans);
> > +
>
> [Severity: Low]
> Can a VLAN ID that is removed while the device is detached for suspend
> stay set in active_vlans?
>
> virtnet_freeze_down() calls netif_device_detach(). The device is only
> attached again at the end of virtnet_restore_up(). During that window the
> core never calls this callback:
>
> net/8021q/vlan_core.c:vlan_kill_rx_filter_info() {
>     ...
>         if (netif_device_present(dev))
>                 return dev->netdev_ops->ndo_vlan_rx_kill_vid(dev, proto, =
vid);
>         else
>                 return -ENODEV;
> }
>
> __vlan_vid_del() still drops the VID from its list:
>
> net/8021q/vlan_core.c:__vlan_vid_del() {
>     ...
>         err =3D vlan_kill_rx_filter_info(dev, proto, vid);
>         if (err && dev->reg_state !=3D NETREG_UNREGISTERING)
>                 netdev_warn(dev, "failed to kill vid %04x/%d\n", proto, v=
id);
>
>         list_del(&vid_info->list);
>         kfree(vid_info);
>     ...
> }
>
> A context that is not frozen could reach vlan_vid_del() during that
> window. One example is cleanup_net() on netns_wq unregistering a VLAN
> upper of the virtio NIC.
>
> If that happens, the clear_bit() in virtnet_vlan_rx_kill_vid() never
> runs. Would virtnet_restore_vlans() then send VIRTIO_NET_CTRL_VLAN_ADD fo=
r
> a VID that the stack no longer has configured? The bit would also stay
> set through later freeze/restore cycles until that VID is added and
> removed again.
>
> >       _vid =3D kzalloc_obj(*_vid);
> >       if (!_vid)
> >               return -ENOMEM;
> > @@ -5807,6 +5813,18 @@ static void virtnet_freeze_down(struct virtio_de=
vice *vdev)
> >
> >  static int init_vqs(struct virtnet_info *vi);
> >
> > +static void virtnet_restore_vlans(struct virtnet_info *vi)
> > +{
> > +     unsigned int vid;
> > +
> > +     for_each_set_bit(vid, vi->active_vlans, VLAN_N_VID) {
> > +             if (virtnet_vlan_rx_add_vid(vi->dev, htons(ETH_P_8021Q), =
vid)) {
> > +                     netdev_warn(vi->dev, "Failed to restore VLAN filt=
ers\n");
> > +                     return;
> > +             }
> > +     }
> > +}
>
> [Severity: Low]
> Does the error check in virtnet_restore_vlans() match what
> virtnet_vlan_rx_add_vid() returns?
>
> virtnet_vlan_rx_add_vid() only returns non-zero when kzalloc_obj() fails.
> virtnet_send_command() can fail because of a device NAK, a
> virtqueue_add_sgs() failure or a broken cvq. In those cases the function
> only warns, then sets the bit and returns 0:
>
>         if (!virtnet_send_command(vi, VIRTIO_NET_CTRL_VLAN,
>                                   VIRTIO_NET_CTRL_VLAN_ADD, &sg))
>                 dev_warn(&dev->dev, "Failed to add VLAN ID %d.\n", vid);
>         set_bit(vid, vi->active_vlans);
>         return 0;
>
> So "Failed to restore VLAN filters" is never printed for a device error.
>
> The new field comment also says "VLAN IDs in the device filter table".
> In practice the bitmap holds every VID the core asked for, including
> VIDs the device rejected.
>
> On -ENOMEM, the loop returns at the first failure. Would every VID after
> that one be left out of the table the reset just emptied, with nothing
> to retry it? Tagged frames for those VIDs would still be dropped after
> resume, which is the symptom this patch fixes.
>
> Should the loop continue past a failed VID? Or should the comment and
> the warning be changed to match what the code does?
>

I think the cacheline issue and printing a warning in this case worth
a new version. It would be great not needing to save the vlan in a
private virtio-net array but I think that's the best we can do.

With that,

Acked-by: Eugenio P=C3=A9rez <eperezma@redhat.com>

Thanks!
