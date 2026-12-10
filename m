Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796930469;
	b=Me2o16jcHbTjRgIMB9EYrbxWTB3GF0Qdk9PiLIWX5XQPoiuIfVF7L11KHUyOZMYThwFj
	 1GenSMnjhdcI2Q4UdyIfgo2fxfaMR2vZfht8SpdZLRpvFJv+ovkiB/j7iU04v88xeB4ZU
	 gW7x4nxRelKVcObWELmL7ttOaA/uZEg6ASOrBmI2f2Y5hJTjjYFaTmg9/JwqRL22D7a2N
	 DV40dPWiYWT1YGO2F5VGa8Ao9SkSQlqyKfm/FkP1L8iSIMY8fNpwS6BwNeGNrRVyQA11n
	 s2s1keXB24TQeSN5NtVd9WN6RKUh4uUJ5+XD+p90/QrtzU96WRLQMKZQSTYP0/OvMFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796930469;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=dWS8VS9d9g9cTapKhffM7A5ZP1a6TextOBZ0f4Aa9H8=;
	b=k7WAQs7VUHj2xbK0W/w9sPLUdk1SptDGYPKNR/7IXpMtVaVTpVJnTMNzKScTgihYAfhF
	 bHx5ncXUoROW4ZU4O/5wsyubVu+cKSYKDD8kcyjTEpRIjp4VxOJQeTMe8wWJOmP68Uwpx
	 frE3KPblgjPWPwWDHi91llybDHKdMXWTZg3zHW2WqDq4SEFaYhQA1bsdg1yzUvYYnzTu9
	 3Id1hmHXy/Bd7mCwPDmId6OWJ6EC4+a0eK2mPQ2V9xxrDERZZyE9QQckeTPmRKnNmYsFf
	 WCcf7PmJEHjzG5xdqNYG5Tfh8qJ2aV4E29FT2H8S5DgYYLMdBztqDh154z0O83DhD1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=C6uojApR;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=bFTew66z;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC017606A31D
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 19:21:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC017606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=C6uojApR;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=bFTew66z
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796930468;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=dWS8VS9d9g9cTapKhffM7A5ZP1a6TextOBZ0f4Aa9H8=;
	b=C6uojApR1UmjHJeiTtwEBIyW2XTp1bE+bQM0YvQIXvel3htnwv6ys/JtzcHSbkzjsod8R4
	HRERJXsSvOdiGknHusKgELnjpOAImeThU8gBAgulFAooZEXIaVL3vpjHdMIDX93klw2F1i
	xXPynLtR24nN6PauNu5T9hxab1h6jUc=
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com
 [209.85.160.198]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-696-S47qMHt-N0WmaihWj5XRBQ-1; Thu, 10 Dec 2026 19:21:05 +0000
X-MC-Unique: S47qMHt-N0WmaihWj5XRBQ-1
X-Mimecast-MFC-AGG-ID: S47qMHt-N0WmaihWj5XRBQ_1796930465
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55dbf67a45dso645931cf.2
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 11:21:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796930465; x=1797535265; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dWS8VS9d9g9cTapKhffM7A5ZP1a6TextOBZ0f4Aa9H8=;
        b=bFTew66zsFDvpIGDicFO3xYKltuIB2orRTNpbkLy8eYoDq1C4Epc/9G0Uf/NYoYiwq
         GEKuSxZkANALOyoRMwwk1Hmkf6ukcyV6B2lQ6SkU5co13YekM3vlCgOWq0Rm1z3TCgkq
         ivGYuJkvMissqutAJ6z1U2fxDLlZZeCjKRm6bY24gSrmT2xCfCOPxJ6Ux8IZSX09A/Pd
         iOuaggFWrWuTZW8wGbeXUjh06DlZi4XF6QOnEpfPbilmFpQtWBpTMSutA0CtiHgOfavO
         byge6Ycm4EjS7vTFTzVt4bXNFHtSO0vMINebrPgu0OodP8T4SbY7+YGLBkl6Qya9fQTf
         V1vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796930465; x=1797535265;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dWS8VS9d9g9cTapKhffM7A5ZP1a6TextOBZ0f4Aa9H8=;
        b=SIJr3oAX1O7gIuVO25yLHGYkzcQbSj19xi6qHT5wNmwzt5yksmVurKjcvjZ23gyTzV
         dVyPHjNcAMlo6Z2ga97yh+1VkQ/zHSprBLJp6XztJHYyLZITsYZwXDQj6F7rmryIZ3tB
         TzylVW52r/IpcWmqPQb3P5PIi8MBXUYy20ltf32iTgq+jWC5nUlu1IF+c0xSGcavazo9
         0SKJnLWmy5TWwuz/Gih5ORjLmK/QNc7ph5CRHtXpjl8paPYy/qYtDPPD0hmMXaAUVsW+
         YKqBl4r6QQxEs6su+VP6VeAmYagnjEIn7G2KjgAHjn3zAFf5g5sJ9NZzUb0FEMUsMKW8
         RQ5w==
X-Forwarded-Encrypted: i=1; AL+hErGr5G1YgSaPR2VgfTYCskicoZPnu15GI2OA5gBDWLwQOuPuPp402Bsgx+U5WiEtkRAT1zE9pXY=@vger.kernel.org
X-Gm-Message-State: APuU4Z/bpImuj8r4BrmGJ1BisCOX9dh+/GtpbDLPUwzz8GSBQA5S5XjG
	PiQfmh5Ky5lik4wU9zzU58KcxOCi84B1h6/tiCR272hSyRZT19A6ee6z0mSNmdN3x7PnmZWfAqq
	+BaFVKJmI9zoFdHVh5Q7v+Oz6pxMqtaE4mT/nRyrVPA1PjbBzCJUQHS+GmA==
X-Gm-Gg: AZFdTZdLJg+R5I4qu7RazYEn5Y4GaMWTF58V3qeKQVwCJQBmFpMYQW6Kf8Ls/1ugjnM
	p6NkyU4WaKSYY/CWiFx0F4MMvRhcCvCMy3GIo0+fF6nhMdHIW6e4Zq6hdNI4qfDZAfuI2cGlf+5
	sCyeqqa3wSo5sHgIQsRlZb+KIbn3UdPoGFEvj8PFbeBzhGXd2psO+7LJFdR3G5lGfibLbcR9S6o
	CnHi/OpuUSRQDJpJwA4ximZYijGjpUbJDsqOsx6VfnPCz0LbXet9zY/YDSJ7W1om5pxoOGMUCGD
	AFpQBu+laHUbN21U7TWHR4/kSoj3bDuRWkvVrsMavYkUK7l5lFNR17RSFLvRIh+nExEBkW5T9x3
	tgDUBNS4f1b+lDf6AeSXMDFjPvBYoWCcLhCerqM2C2MfmbR/Xibbt5ykJS/4tiSoAa0/RwC/1i6
	Wa1Impon8hzCN4/kBRiN9Am74AXqEBTJwceid4Au7vqZNbTQOusQn6/vf/wCWWGMfteNWfpfvAz
	QlOFe6sRm82yOe/T0KMwmO3Y4AhRf5iwnLFz49+Bi/qXfO+SM94
X-Received: by 2002:ac8:5e0c:0:b0:55d:2e72:1a03 with SMTP id d75a77b69052e-55e990b4028mr11056601cf.27.1796930465137;
        Thu, 10 Dec 2026 11:21:05 -0800 (PST)
X-Received: by 2002:ac8:5e0c:0:b0:55d:2e72:1a03 with SMTP id d75a77b69052e-55e990b4028mr11056271cf.27.1796930464662;
        Thu, 10 Dec 2026 11:21:04 -0800 (PST)
Received: from cluster.. (4f.55.790d.ip4.static.sl-reverse.com. [13.121.85.79])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923e3ec37f9sm2042126d6.23.2026.12.10.11.21.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 11:21:04 -0800 (PST)
From: Alex Markuze <amarkuze@redhat.com>
To: Xiubo Li <xiubo.li@clyso.com>
Cc: Ilya Dryomov <idryomov@gmail.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	=?utf-8?q?PATRICK_B=C3=89GOU?= <patrick.begou@univ-grenoble-alpes.fr>
Subject: Re: [PATCH v2 0/4] ceph: tell the MDS when a closed file no longer wants Fr or Fw
Date: Thu, 10 Dec 2026 19:20:56 +0000
Message-Id: <20261210192056.3122524-1-amarkuze@redhat.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261208-ceph-drop-stale-wanted-v2-0-b18e1efea946@clyso.com>
References: <20261208-ceph-drop-stale-wanted-v2-0-b18e1efea946@clyso.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Xiubo,

In patch 2, if allocating the cap message fails, __cap_delay_requeue_front()
puts the inode back at the head of the delayed-cap list with CEPH_I_FLUSH
set. The current scan can pick that inode again, rather than retrying it
on the next pass as the commit message describes. If allocation keeps
failing, other inodes that are due for a cap check can be left waiting.

I'd keep the forced update pending but defer that inode's retry to the
next pass. That way this pass can continue with the other inodes.

Thanks,
Alex
