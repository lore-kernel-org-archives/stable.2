Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796297736;
	b=nvIG/D+0CrVH/+zDV/BrR4/Vi8650TWzGshrgJ1kUR2hFjtp3hCqdwOmQTgnVdwm9Ryp
	 ULc1Vlfn5yxfKwLusuMQuxVbifglBN9No8QtiiFKyuO5nL4jNNERHsrp01cJ/ChWuPwMx
	 PRWykCiOzjcYVmtsWWB438KAJmD3Fu0B8jHjHOSmwNyGZNOSW/UMdqVDJ3SFdtgH7Gszs
	 k9Nnx/MuqYYceP4XwNbtgQQkPquQedNVaCu5TcEP7IuRDxmMb/ksL78b2F6jrpiAnfFk0
	 qBUlzNrvJHfz6m7QlhhUKXbzNxTfKVS0glk2lL+QEv4dDvw3EQ7ni41VirH7QVxaRfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796297736;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=FwTOH/1icgOly+Z7dizkxs1PpE49nlTDOXayGW08KL8=;
	b=u0MEfHmHPkNzPIUUWHgp7JmL3D9Pbj9NrKzkeTrjAErPm6nQZVUfJEiZc0mXugMdPJkc
	 Ebv2eJj6Eo879As3enzjWSv6fgQaa/LV9cI8vOI/O+gcR0gGoPlrTZ+viays52DzoZpoq
	 tdKRWde9OB+h/Rhv8Soyzl5bPpsEC7067EhgrL3RyvPutk74911UlJS0bWk+3Guj91I6t
	 aAz3mTDR58GLC3bPGIzZ6t1xKWYoAOUZA+xY7ev2l4md5e3yt/oWvAPEdTpC6mxEnlGxA
	 QNxqz/i8MAMBDTppKFmh7JcV0YymoyGyPQLgR2Bjc1ZM/xlnYmycM9BiQcln75WlTOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=NpbqJszc;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b="LR/ioE/3";
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF7F2606A32C
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 11:35:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF7F2606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=NpbqJszc;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=LR/ioE/3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796297734;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=FwTOH/1icgOly+Z7dizkxs1PpE49nlTDOXayGW08KL8=;
	b=NpbqJszcp+tQCY8uDZXV8co7feJo9+NeJp0IlBDpmfpa1v7K2595L1ajRJZk3D//tW2pTv
	xwfJ40YqUVhy7MahPvZ8uYVHaZBqbfZYVxEFOE/FkrVj1Z0jUzT0sI9QIkz/CLusOQUM/2
	+07WWP1Ab1xyOMFpWtzsE9xnpRJbhhs=
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-564-0gPieMQUOZ-6ya_tAOvXHg-1; Thu, 3 Dec 2026 11:35:33 +0000
X-MC-Unique: 0gPieMQUOZ-6ya_tAOvXHg-1
X-Mimecast-MFC-AGG-ID: 0gPieMQUOZ-6ya_tAOvXHg_1796297732
Received: by mail-wr1-f69.google.com with SMTP id ffacd0b85a97d-4aa0500c979so8813537f8f.2
        for <stable@vger.kernel.org>; Thu, 03 Dec 2026 03:35:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796297732; x=1796902532; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FwTOH/1icgOly+Z7dizkxs1PpE49nlTDOXayGW08KL8=;
        b=LR/ioE/3QNrSVbOSomgwfMTWsFn6k9FOo+svtgRlDlnXl3CRpBOfBFFpVbFoJP9i8C
         YwXqHEr1PKxCGOQVe9uComDmKUcXHCYYUJmIGL5bmgiCau1gOy1Dd0dRV5Jao+2940zu
         dS+2yKANXlCsXIONt+utgYVPYLm88WDPzncH4MIm5gjpCxUrjSQ0EVOjgPCpDn9/vaAG
         VqUfW0344AWdAodInM+ZZtx9Gj72qNygWD8jNVadgABTO2fb5wEUdboScdgVOjL3e+2k
         Gu6rI/0abqDo6OH4jTKhz7ut14LdpmjPyvgmLLj5/x928GBXi2CaHRK9wsfAYp/NAqn9
         n2Lg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796297732; x=1796902532;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FwTOH/1icgOly+Z7dizkxs1PpE49nlTDOXayGW08KL8=;
        b=dkUN6cW8QhFhakN7/Fm9WVflfuDIYrUb+5pZckUZAvZgeC+ONgimP+GqUDjFi3iyPu
         uGeB3Tss8vHos5StW3zJQ5WDIkTML9gic8+7E1kUbNaZ8voreWsYqXWzFwqaTTHwiY56
         K+hU3hz/sJvBA5r8YgYCQ0BDtcxlzAXttOUzHLLafQq8tgqKkbVNlRqAM+sjL01YmPe8
         Lyqvkgop0xoWMfl8CTolvb2rbbIm7XREM4RSzECPoDGxKO050REeXa5sCvO5/YpO+zVW
         2gkQGdWODi6neMJ3lr3TL3LkV3Z0QsH5IXVsEWcFfIt/Stq84EMPD5KAiL9LmVqaiSd/
         6IEQ==
X-Forwarded-Encrypted: i=1; AL+hErEIzfUy5rT7u3iBSSogiFh/u6N87gB1n7o4hdWcFTQoP+UE5+tohXUKLpv04lpCbUOyuowUpok=@vger.kernel.org
X-Gm-Message-State: APuU4Z/ROS2myBNIGqFUtaTOhykJZfKpl8T+Jorpk/RAe0T0N/IVnU8X
	1UKXP2uBx/xB5xHtmOyXfRaxGb+otxDaPml8RryIWK7EgnU901fk7OKMM6zWqtiUgYb/zKE2qJH
	FoxpDMMn7y/dUZ28rHeurtH4R2xFdnB1oaKn6tkvPgfzI/0DiDjuGknzWtw==
X-Gm-Gg: AZFdTZflOSyGZATCMFob/ZASZJ+KR9/+A3eWJ8xBQhq6NrJdaqP0A5wAML/ZH5YuvqG
	v7xTIcBxb5N/QYyT9o6jTcSkPcbcyAsAK3kKBKqMnzkk30jnTqeb+agDOhkaC3Mjj+C93B0w5NN
	56ty5UW7NFo+eCwRqiqv2cJcgucd/QjPFXJ4cRsOh7gg71vYLJuugXtFn7eQKJQAd1HF4G5Hssq
	bx7xR4xGYtRjWj2GrZF8eWhL5T6Jcpskrf0UzKxM+sSMKGq60VZyZtuANKl0V3KkG+J2j0eVe4l
	tTqEsB7xD+XUwMKZNAk5ozfyzxBVEMkTozwxuqkILuFsRNctcpV0Ums3vGol0yr9l6UWUjpxIE4
	fbJ73K5DiFps8SOkwkjHn3sY2LOjJRx0mkNlnMxTQtQ==
X-Received: by 2002:a05:6000:26ce:b0:4ac:2194:755a with SMTP id ffacd0b85a97d-4c934096675mr16735324f8f.41.1796297731765;
        Thu, 03 Dec 2026 03:35:31 -0800 (PST)
X-Received: by 2002:a05:6000:26ce:b0:4ac:2194:755a with SMTP id ffacd0b85a97d-4c934096675mr16735263f8f.41.1796297731174;
        Thu, 03 Dec 2026 03:35:31 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:153a:4c00:6468:7acf:febf:a046])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a67f204sm104975835f8f.21.2026.12.03.03.35.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 03:35:30 -0800 (PST)
Date: Thu, 3 Dec 2026 06:35:27 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Seonghyeon Lim <forfortuna@naver.com>
Cc: Harald Mommer <harald.mommer@oss.qualcomm.com>,
	Matias Ezequiel Vara Larsen <mvaralar@redhat.com>,
	Marc Kleine-Budde <mkl@pengutronix.de>,
	Vincent Mailhol <mailhol@kernel.org>,
	Mikhail Golubev-Ciuchea <mikhail.golubev-ciuchea@oss.qualcomm.com>,
	Francesco Valla <francesco@valla.it>,
	virtualization@lists.linux.dev, linux-can@vger.kernel.org,
	linux-kernel@vger.kernel.org, Jason Wang <jasowangio@gmail.com>,
	stable@vger.kernel.org
Subject: Re: [PATCH v2 2/2] can: virtio: fix virtqueue use before DRIVER_OK
Message-ID: <20261203063458-mutt-send-email-mst@kernel.org>
References: <20261120-virtio-can-ready-v2-0-0defda2af8cb@naver.com>
 <20261120-virtio-can-ready-v2-2-0defda2af8cb@naver.com>
 <20261203033538-mutt-send-email-mst@kernel.org>
 <b03b7612b0387b80fbf979683d8e62fe@cweb004.nm>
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
In-Reply-To: <b03b7612b0387b80fbf979683d8e62fe@cweb004.nm>

On Thu, Dec 03, 2026 at 08:19:27PM +0900, Seonghyeon Lim wrote:
> On Thu, Dec 03, 2026 at 03:35:38AM -0500, Michael S. Tsirkin wrote:
> > > +   virtio_device_ready(vdev);
> > > +
> > >     virtio_can_populate_rx_vq(vdev);
> > >
> > >     err = register_virtio_can_dev(dev);
> >
> > But this means device is now enabled on register failure.
> > You have to reset it on failure then.
> 
> The failure path already does that: when register_virtio_can_dev()
> fails, probe calls virtio_can_del_vq(), which starts with
> virtio_reset_device() before deleting the virtqueues. The same goes for
> restore when virtio_can_open() fails.
> 
> I can add a note about this to the commit message if you'd like.
> 
> Thanks,
> Seonghyeon


Ah, right. No, no need I think.

-- 
MST
