Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798102155;
	b=KCvYPFMvHDsRuYBKLxRfbVcBArD5XYCLhi42e2XACdLRuhQZBXtXRw8YzhFfyOHR7uIN
	 w4/FEBAQ9ELWqf6cySFUDXMuuoi/424G0XZ1LxmvNJyCYM/KUCo/ozUPTlfvL7ILATTdK
	 1xxv0DWnJiabr1pM5RjhRtuEpm78TwBSGVDt8oGCULKA4LkU175mhwHmMUIFjN0OCHHuc
	 IU1D0bU5tA+zfP8QYi7CdZ/+zxtnxPgMqMdCGuyux8qZVVQ4X38fYT8kiOoVbWTFGjVyc
	 nOAc8pNZOo/AEwuWYCv9+XQLpiAG/5KvorSwr3XCYbB5oVzag0VP4sTOEqC+ze7GQAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798102155;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=HNdKkmvtD5dlWOyMYK+56t0bVvJB50y1fwH0ETFSwKs=;
	b=m4n3GgKYiqi7M9aDxKt3FsSmR4II0AYpd1nF527UPxcSF8sJuzXvf/1t95qLD6l9gdx6
	 1QyiPtYdbNlibmsoBhqQTIewKcJCTyKTYKtzIwwGFbbD58dOBt8kC2E3nKnD2cPNo4iF6
	 vzMEkXLNWXwvjzhRQEZzKHk/F9TG0o/WLHTYh1QZ+0jjf+yKkdrsIpouAc8mrOI4aeGd+
	 +V6Y+4xziFhG2OxyJxcIFWgyjayrnY+EZ6HXZcg8nLCpe0YEm14WbI9wC5AaU5NPb7aSi
	 NAfnd+K4zBpMMMW1tw7Tt7v257FIaxtXyEQuvaibfJDunc9hNxm2REtGKrQi5MmSBzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=BqcfFn5T;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=XkNJoGvF;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 242B5606A321
	for <stable@vger.kernel.org>; Thu, 24 Dec 2026 08:49:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 242B5606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=BqcfFn5T;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=XkNJoGvF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798102154;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=HNdKkmvtD5dlWOyMYK+56t0bVvJB50y1fwH0ETFSwKs=;
	b=BqcfFn5T5ZNhhgy79tMZTm1+jv8Xa+94Mg58q76VzIF8tw/prrHw6o4HpeL++z4w0sLjop
	jGA7qJ/4N2PTvz0cjEqHzXs2lHSpp7kAcpUzmFegtT1ZGRuUhFQSPkd6VBEcoTcO++B7fM
	aQSCMAomr5KSI+rkc2KVhluarPAI9MI=
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-222-jYzK7s2CP8mG1PTJUZSLGg-1; Thu, 24 Dec 2026 08:49:11 +0000
X-MC-Unique: jYzK7s2CP8mG1PTJUZSLGg-1
X-Mimecast-MFC-AGG-ID: jYzK7s2CP8mG1PTJUZSLGg_1798102150
Received: by mail-wr1-f72.google.com with SMTP id ffacd0b85a97d-4f139500593so1726761f8f.2
        for <stable@vger.kernel.org>; Thu, 24 Dec 2026 00:49:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1798102150; x=1798706950; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HNdKkmvtD5dlWOyMYK+56t0bVvJB50y1fwH0ETFSwKs=;
        b=XkNJoGvFjeh5o/2PbiGKFPy/GQ2kz+QLX8tDAwtcU6KkkTvGsdgbF3tkILJ+UK3Hpg
         q6G8/9U9G1UPSlyUpKNHEBzwdvd1miqwC7WTmQppxe+YjSo4dP1ahTNuHXXVVQBrUDUc
         19O2n6k0BCoX+/w24SGSHUZCTqr2SmnUVPjJKQQSMf7TET2TKXnB9BeHRSG01CXYd8C8
         AgAiV9LpD8woZYe5y+6eixGiAjl4gbkrkVlGq7er32medDM7MKPGrE86ftfOkmDENinV
         kyd6um6aIYAAq/F5NhpUEov+Z2gNZyGS0uevTdyW//Yio3BawDp4wQnbIz15z4LqCGXu
         Jz4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798102150; x=1798706950;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HNdKkmvtD5dlWOyMYK+56t0bVvJB50y1fwH0ETFSwKs=;
        b=in00Bp1aEglM3hMG5zULbh3nPX7k0OfbRYakaqvN8XUslHsILql6IEKXHg7IlGwdSK
         f3qxfpiI7XVSr/oEbNObFk4kFyqZuldYXs2x9Wg7+A+WI84duKa0VFWjpS+EmDoQl4J7
         7+34CHomc4T/1fELeOGdgUIc1Bp2FaC0sBPV7xvAB7izjdXLTbRq7MZsJMd+Zzh5tUy1
         2eFd/Irommlj47Dw57MKT69pC/js7Hr/HthIG0u2idbUY3SoL3KNJ7RxknPT4JmNw5aV
         SZgL4d/4YF/QmJAW9GZWrsoSLWyVhlKfq1xsLJN1iSU60h/4F7O37czzgQOMcbCXQBWq
         xF+Q==
X-Forwarded-Encrypted: i=1; AL+hErHGumKLPF3gYznwaMzbrrJ8gVsV60hfGbEMAyYXr0NFaqegAQ2HO8ko0OtI2yhA3D+Rd4Plw8k=@vger.kernel.org
X-Gm-Message-State: AB4q+uFZ1bGw0HYKyQzMGvZdkTMgKfb+ZgWYMjMHP1+ftIPYI3bohq+U
	kqHz5OkwrTWuT87VH8JeVRygSIcFneeKsXrslYawoQ1Zh4bU4aKkmczr18DXoFgkExaEHCJBqt/
	DQfrWntDWeQ74jbMY77k3W2CXJ1k4nlSe83FF5iJKthsY1TDsstXlhNYejw==
X-Gm-Gg: AZFdTZeaiqDcIuSutlm0ddGVtXqc7a/MYz3+gJcObeOGBXh33N5XNknjEJ9DMFFvG1l
	/H5ALLw4sUGcClKPBXS3sWL/CRalR+iYQIVja0rYSMLIUx4S/G6QrdaPKmITP6CqKuoyFKnxyiN
	u5qyzayYym0WEqb120eZkCO2JcVXaCvR3fEfaCvRnEyz5R8AC0pcclRUN4akzVPkUHYxqpha2gv
	Inl38QbHIwO/qmXWVFp+ncWS3knoH66JMDoBlN8PUCAilr7qGv4MehxY7EEr2Zqe5rperC3bzU1
	InuV/sSqlmGCaiA3chqAOtvLLq6xjAhpNgi7I3xgJMg3berMpZp/vp0QhAdp+1U4ZIJ3IX5zeWI
	eOUG/iOK3hAAc2QTOzgYg4AAhcLZAOMxXvlKSZB67sOk4NxLuwkXDug==
X-Received: by 2002:adf:e012:0:10b0:4ef:7165:3d52 with SMTP id ffacd0b85a97d-4effb7a703emr10152787f8f.2.1798102150170;
        Thu, 24 Dec 2026 00:49:10 -0800 (PST)
X-Received: by 2002:adf:e012:0:10b0:4ef:7165:3d52 with SMTP id ffacd0b85a97d-4effb7a703emr10152760f8f.2.1798102149623;
        Thu, 24 Dec 2026 00:49:09 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:1503:5600:8d78:c0aa:572c:214a])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1426d1134sm9937266f8f.35.2026.12.24.00.49.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 00:49:09 -0800 (PST)
Date: Thu, 24 Dec 2026 03:49:06 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Jiaming Fan <fan.jiaming@hotmail.com>
Cc: xmei5@asu.edu, jasowangio@gmail.com, eperezma@redhat.com,
	xuanzhuo@linux.alibaba.com, netdev@vger.kernel.org,
	virtualization@lists.linux.dev, linux-kernel@vger.kernel.org,
	co%2Bf9eeccae9ffdde11@bugs.sh, stable@vger.kernel.org
Subject: Re: [PATCH net] net: virtio: fix out-of-bounds read in
 virtio_net_hdr_tnl_to_skb()
Message-ID: <20261224034811-mutt-send-email-mst@kernel.org>
References: <20261223190548.3010183-1-xmei5@asu.edu>
 <OS3PR01MB1025154CE6F384FC861BF6C30E726A@OS3PR01MB10251.jpnprd01.prod.outlook.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <OS3PR01MB1025154CE6F384FC861BF6C30E726A@OS3PR01MB10251.jpnprd01.prod.outlook.com>

On Thu, Dec 24, 2026 at 07:05:49AM +0000, Jiaming Fan wrote:
> dup MST's patch:
> 
> https://lore.kernel.org/all/dfcede18b8d54519bf586b8e5099e89ec63bf014%2E1792668082%2Egit%2Emst%40redhat%2Ecom/


Hmm good point. Patches 4 / 5 in that series got stuck but I think I should
just repost this one separately.



> > inner_nh is never bounded against the frame directly.  It is bounded
> > through inner_th, which it must not exceed, and inner_th is csum_start,
> > which __virtio_net_hdr_to_skb() -> skb_partial_csum_set() checks against
> > skb_headlen().
> >
> > That chain breaks because the two ends read csum_start in different byte
> > orders: here with the caller's @little_endian, but the parsing below is
> > called with a hard-coded little_endian = true.  On a big-endian tun
> > device the two differ, nothing constrains inner_nh, and
> >
> > 	iphdr = (struct iphdr *)(skb->data + inner_nh);
> >
> > reads up to ~64K past skb->data.
> >
> > The tunnel offsets beside csum_start in the same header are __le16, and
> > the UDP tunnel GSO features are above bit 63, so a legacy mixed-endian
> > virtio device cannot negotiate them in the first place.  Little endian is
> > the only consistent reading here.
> >
> >   BUG: KASAN: slab-out-of-bounds in virtio_net_hdr_tnl_to_skb (include/linux/virtio_net.h:518)
> >   Read of size 1 at addr ffff8880218a3ec0 by task exploit/198
> >   CPU: 1 UID: 1000 PID: 198 Comm: exploit Not tainted 7.4.0-rc5 #32
> >   Call Trace:
> >    dump_stack_lvl (lib/dump_stack.c:94)
> >    print_report (mm/kasan/report.c:378)
> >    kasan_report (mm/kasan/report.c:595)
> >    virtio_net_hdr_tnl_to_skb (include/linux/virtio_net.h:518)
> >    tun_get_user (drivers/net/tun_vnet.h:203 drivers/net/tun.c:1972)
> >    tun_chr_write_iter (drivers/net/tun.c:2143)
> >    vfs_write (fs/read_write.c:667)
> >    ksys_write (fs/read_write.c:719)
> >    do_syscall_64 (arch/x86/entry/syscall_64.c:89)
> >    entry_SYSCALL_64_after_hwframe (arch/x86/entry/entry_64.S:121)
> >   The buggy address is located 7872 bytes to the right of
> >    allocated 8192-byte region [ffff8880218a0000, ffff8880218a2000)
> >
> > Cc: stable@vger.kernel.org
> > Fixes: a2fb4bc4e2a6 ("net: implement virtio helpers to handle UDP GSO tunneling.")
> > Reported-by: co+f9eeccae9ffdde11@bugs.sh
> > Signed-off-by: Xiang Mei <xmei5@asu.edu>
> > ---
> >  include/linux/virtio_net.h | 2 +-
> >  1 file changed, 1 insertion(+), 1 deletion(-)
> >
> > diff --git a/include/linux/virtio_net.h b/include/linux/virtio_net.h
> > index fc9667176f23..3135dae031a4 100644
> > --- a/include/linux/virtio_net.h
> > +++ b/include/linux/virtio_net.h
> > @@ -490,7 +490,7 @@ virtio_net_hdr_tnl_to_skb(struct sk_buff *skb,
> >  	inner_l3min = virtio_l3min(inner_isv6);
> >  	outer_l3min = ETH_HLEN + virtio_l3min(outer_isv6);
> > 
> > -	inner_th = __virtio16_to_cpu(little_endian, hdr->csum_start);
> > +	inner_th = __virtio16_to_cpu(true, hdr->csum_start);
> >  	inner_nh = le16_to_cpu(vhdr->inner_nh_offset);
> >  	outer_th = le16_to_cpu(vhdr->outer_th_offset);
> >  	if (outer_th < outer_l3min ||
> > --
> > 2.43.0
> >
> >
