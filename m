Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796846367;
	b=VNA7fhvOOHFr3MMIU4cJUzMluyAX4bNVerJeG7VAHz9IE1+8iYuWbEViBx4OHHxp440U
	 H70jR8kBun5jp4sQ7nUL/jY2rryBf9n2zIZ441W9T2IO/jWTXDNUuSQYfJX61XSlN0J0E
	 N8ROkO/4i9DJ/2MzlvEYWeBq1UhtabEkS/C1hzB1BU57Hq32VKdih4UxVRryUEKjUy13L
	 cBsHnwWf1BfQPHLumMpp1YgOkfbz/ZPXdt33EOaCo2x94CjrnleuOGAnlVTcvcgCilRVP
	 n2L/czo2fKGXxPxHFZOoiMqh/UTa6E81J8GObZ+hweHCElv1amphd/LpeX9COlv8pLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796846367;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=LuIIS1nicCR408tXX2JtKsEtHv4DEKXJjV3/w+j1Bro=;
	b=QryJPZ1QUHj7fxptLA/52YlYXSKxBIvRJLjWCRNCze8ld9So0IYZ4SA65Ihkado1PUZT
	 upGlCoA++Lq+KswBznR/gc1h/wfO6eErE9DUQ2GmiKfBBMohF0hZ/n8JASo1sO7WxebJF
	 1Ky0ELvMEXqa+j167EtQzQ0IUbkRNSxeMzWzAviyWxJODhaiJv5PBeGRnbUrfRi9fPEbj
	 hAjUjCNLMXNavqzTVQbV+y8VsjBTOvCqfbZyjDY8TfofVmxX8z4TxlXDLLSfUSIkCffPz
	 nS4W1qjVhP1HX20oCH/vHC9f3X1Na0KT5MRwHUqZ5rb+Xjb5YhfqIIl+NZrzaUhx3AQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=MziqiGGP;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=YyTGiONw;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFBF2606A31D
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 19:59:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFBF2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=MziqiGGP;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=YyTGiONw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796846366;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=LuIIS1nicCR408tXX2JtKsEtHv4DEKXJjV3/w+j1Bro=;
	b=MziqiGGP9gWOVZcFlChCiy4yq8sYutG1h3Lw+Yh6n5LX6CZBwVK/0aboIyxKarqbMwmYjU
	KmwlCloy6WBRx/cBDtr1nZBzXCQXFR2SrAONFysRVhBxyo3zN8ZdrvFkufevLio5u2dpuW
	UACWVOhJPq298KFNU4kSCoO+o0qUXbA=
Received: from mail-ej1-f72.google.com (mail-ej1-f72.google.com
 [209.85.218.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-52-uFwHvYDyPSOup1I1PsyY8Q-1; Wed, 9 Dec 2026 19:59:23 +0000
X-MC-Unique: uFwHvYDyPSOup1I1PsyY8Q-1
X-Mimecast-MFC-AGG-ID: uFwHvYDyPSOup1I1PsyY8Q_1796846362
Received: by mail-ej1-f72.google.com with SMTP id a640c23a62f3a-c514c051a65so136679866b.2
        for <stable@vger.kernel.org>; Wed, 09 Dec 2026 11:59:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796846362; x=1797451162; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LuIIS1nicCR408tXX2JtKsEtHv4DEKXJjV3/w+j1Bro=;
        b=YyTGiONwNj8ZqOawbx6bu/UGXb1hTae1SzsQMnSmPt1ctw0fopXtPWcR7et8wqn6m8
         gc5L55yuRVNZmLXNvQLwDQyfFE7rMjtqOHdJlRTJR1FOaNMj+WvXZWb9PE9HtouK2RkS
         6V9iQUMspnXSD7h7iSpbquzeNRtzWcG4VovW5s6ZNp4bjOfYbt73NBXMqH82xQKSbYrp
         wgM51feGBHR5clcPdgRlU3Xu/k6HXzcDhy2IzsQXX1BPlx2c04GDLSeeackaOKvFgPPj
         KaUcFUTEeUh59pBOihzNDz19M92dL8/Bf5XLWuYtjRsgcEKpYJDPg19y7vaUO987XUcN
         PuWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796846362; x=1797451162;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LuIIS1nicCR408tXX2JtKsEtHv4DEKXJjV3/w+j1Bro=;
        b=aSdmvXTTTq+Uc+XhEskboYJDZFqPg8E6YVqUKLkcRckQF6BBcsAJCODhUgchW9pv92
         4yzd07ktBcmtrOf9p13y4naTgXlgoV8kMb6mAVq4iGHB0hOSKOsI13dcelgzNmM2PiYx
         MBoO4RzNBlbuqEsv6aO3ja9As/mIhX70YviLGyi1+eTKZayYrCDu77WSmCI1e6fdmI8F
         Cj0pjJgOcudOZmkrJPyc5PvESEdWNFl5Q/X94WZ9ogDnDtQaLIVFzSuPIMRswjJ01EkH
         rO250ZQkewYBsNI3C8B6tv3JVQPIKpXCyCSoUx2QG1sg0oi3YRlwIyRyrIT4k2cOycAm
         I3BQ==
X-Forwarded-Encrypted: i=1; AL+hErFSTh1OVdt0veaFeK7rMTQdFknxbtpNV19/3OfpZ9zAe6JPBxV5/9WQT0YqN/Hkt3LW21fdWso=@vger.kernel.org
X-Gm-Message-State: AB4q+uEEVmdzvSBjG3DBAArPFQLP/uOVUYXzBFNPd9PdL92OX/h1ZzY8
	huBn0JvB5XGUsyQqW3cASHMiXQNOZLE6VK174LQV0E/ZQCo7FoD0XIGPbYlXBoJDg+zF/1oBo0d
	4G4mvP5PbrDp9RXcMSFFFe4b/M6ybyptvZ9QjYhibmd7RDSugjSgNLtVvAw==
X-Gm-Gg: AZFdTZfMgLLSpYsepcABi9PiwweSXoRkCUHVsRGE83cHVBlDlQdNiFccypUhEhsq8Fw
	azuKiszTyEBTDI07kwYwPVq/aaEr1j+uBWUSvwNx+F7O2ZkpTADNZXoLMgu8b4UbVNPvGBfnDqb
	lLiew9kpEOJNPFDqDSVS9ApVqqMsXoJvho55c/EStyMjpUvUvde9F1Zv/1jbmKskACUlIAnJdhF
	oVH6gj0x3JRNKt+v1q+TrAIabiKO3lOmfhJVBZhzVwNn9tNe5mFA40Ij7IZxQ75CTlio3pXnIjK
	RPWJv2YuYzQxPHTaAIjlQP+CiHDfGO+jpvoTkUus68+Q8blRoogpdEyM1xyfNdLl8GN1lQHR6jI
	l/zMljsK/tNBeRSFE1JfjGq7e7zC+W20Sbkh/sknxauaoIW/4cc6cDKyr+TDBBEqKmjtVG7RlYQ
	0S51rENKv3vgVhO5MiyTdOCCSx6QIPeP3CUhBgyacZIkVEK8blf6RiC2c+zgG3XkCHtbhRWzehw
	yeLJ5KWOInO9krd1ywQ71s3CZpXJF8pKIqniVcvr9V4bcAtXIY3
X-Received: by 2002:a17:906:d288:b0:c40:9839:c892 with SMTP id a640c23a62f3a-c55960b65a8mr217916066b.19.1796846362601;
        Wed, 09 Dec 2026 11:59:22 -0800 (PST)
X-Received: by 2002:a17:906:d288:b0:c40:9839:c892 with SMTP id a640c23a62f3a-c55960b65a8mr217915366b.19.1796846362291;
        Wed, 09 Dec 2026 11:59:22 -0800 (PST)
Received: from cluster.. (4f.55.790d.ip4.static.sl-reverse.com. [13.121.85.79])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55a8af8383sm19618366b.3.2026.12.09.11.59.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:59:21 -0800 (PST)
From: Alex Markuze <amarkuze@redhat.com>
To: Anh Nguyen Hoang <anhnh.4work@gmail.com>
Cc: Ilya Dryomov <idryomov@gmail.com>,
	Xiubo Li <xiubo.li@clyso.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	"Yan, Zheng" <zyan@redhat.com>,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] ceph: do not copy unset bytes into snapshot file handles
Date: Wed,  9 Dec 2026 19:59:20 +0000
Message-Id: <20261209195920.2815958-1-amarkuze@redhat.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261206-kbug-l033-v1-1-017eb6b6fdd5@gmail.com>
References: <20261206-kbug-l033-v1-1-017eb6b6fdd5@gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Anh,

Setting parent_ino to zero fixes the leak, but fixing one field in one
branch is too narrow. The snapshot handle should start out fully
initialized, regardless of who supplied the buffer.

NFSv4 is an example of how changing one field can affect a caller. As
you noted, nfsd can reuse the parent's handle buffer for a .snap lookup.
Changing parent_ino from the parent's inode number to zero can make a
Linux client see a different handle for the same directory after a
server upgrade and detach a bind mount there on revalidation.

Please zero-initialize the whole struct ceph_nfs_snapfh after the length
check in ceph_encode_snapfh(), then populate the fields that apply.
That still encodes zero in the no-parent case, so please account for
the NFSv4 upgrade behavior in v2.

Thanks,
Alex
