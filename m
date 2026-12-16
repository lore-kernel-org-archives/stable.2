Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797427632;
	b=do+y4DGn6Gvzo6W4isbG9krpqB2VX6lPyGQjlfb4XIpg90DGPV/1T/G3e3j40V9Kv/7f
	 YOld04L2gu2urGvNN90VTryFfOawIqwgy8hU35MJEZbkwKuDgbNGbf5vMviZwVU6/8bUh
	 zldWyG+/wSpUJwXxHvOTuePx09OHbthl7NxGN5Pz63cwSrfFP/+Rf5dvRcEPlxkNVbmLL
	 yRc6+F5CWYBVQQLpcIRm3mzb5EjrbMZtYZwHpUJ5EPzxJUEDToJ+BsMxajpEQfYlvtLV5
	 L0QkmFL3JQ4pcmoRnk4uLgfLXb2OsUA9qC7r/5E5pGALyX5UhEwIY9X4oVNJmW8OrKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797427632;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=0hMKo/2TTr0iM2gjO8W+jAhHJNTVu1t0o8RVtwoUpZg=;
	b=Jh1OPnfisuIyibHAU3xwsfyvoIqE4E9InxbF2nLuQKf2tmKCIjIYYalkE3ZcliBZj5EL
	 7wXNA+KF1PMsEpWf0JpbK8LYIj0rPF1jcGBueBxgSF7jV5p+FWm3l2YVulX+I9EWJ3sz4
	 kS/XXyyH48i9qgAQ5v1dGbJ2lkHo8EAfu2RCdG2CBh+5ioQ21mrM8N+78VpD+J5cHARCx
	 y98OovnenFVs3Po9OgMlQgIeWv9/P0TcBVkF0besqEOmoZn8yZFxjxTa2+P0uyl2+Tux/
	 GpeoRZSYLO9pujf5dtIoFCoryyFetVoc1bS83B2Nyklgbc/s1S0JDtu+5MEQ4GrA2aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=HFKz6jt3;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C0CB606A339
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 13:27:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C0CB606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=HFKz6jt3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797427630;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=0hMKo/2TTr0iM2gjO8W+jAhHJNTVu1t0o8RVtwoUpZg=;
	b=HFKz6jt3q2oDOrRvq3RMc7efzQxRjPMzR2N3I099sZQeUBhEAbKMy0Cqaw1BMif219vfxy
	GDKILePam+vrDiXvoIRJKUBagftO9KO8wxY/riCySyNTU1CGjJ/qhxqUtwQlsI5hSK3gTx
	petk5jj+fxGOBthflIW5QcGbpcmM1v4=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-226-yS8I-SlCOPCAJFYrFt8tOw-1; Wed,
 16 Dec 2026 13:27:06 +0000
X-MC-Unique: yS8I-SlCOPCAJFYrFt8tOw-1
X-Mimecast-MFC-AGG-ID: yS8I-SlCOPCAJFYrFt8tOw_1797427624
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 9219E19560A7;
	Wed, 16 Dec 2026 13:27:03 +0000 (UTC)
Received: from jbenc-thinkpadp1gen4i.rmtcz.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id CDCBC1956086;
	Wed, 16 Dec 2026 13:26:59 +0000 (UTC)
Date: Wed, 16 Dec 2026 14:26:57 +0100
From: Jiri Benc <jbenc@redhat.com>
To: Wentao Luo <luowentao077@gmail.com>
Cc: netdev@vger.kernel.org, Fernando Fernandez Mancera <fmancera@suse.de>,
 Wen Gu <guwen@linux.alibaba.com>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet
 <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni
 <pabeni@redhat.com>, Kuniyuki Iwashima <kuniyu@google.com>, Antonio
 Quartulli <antonio@openvpn.net>, ecree.xilinx@gmail.com,
 stable@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v2] vxlan: fix NULL deref when joining a group
 without a socket
Message-ID: <20261216142657.633b9f5d@jbenc-thinkpadp1gen4i.rmtcz.csb>
In-Reply-To: <57fbe990-2291-4680-8434-0aa6900062da@gmail.com>
References: <57fbe990-2291-4680-8434-0aa6900062da@gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.12

On Wed, 16 Dec 2026 21:23:21 +0900, Wentao Luo wrote:
> Fixes: d074bf960044 ("vxlan: correctly handle ipv6.disable module parameter")
> Cc: stable@vger.kernel.org
> Signed-off-by: Wentao Luo <luowentao077@gmail.com>

Acked-by: Jiri Benc <jbenc@redhat.com>

