Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796053493;
	b=HCjekW1CEcpqHu0cxkXeIW3giKe7H4q51gAQVcY1VcJFTGd29vCawnPUJQYCXUMXL1jk
	 AVJuyMjq3pAMRrMvKGkUI2uPl0Wi0ZNMc/Ap873vxdt3pXXaWzX8CIZ8hnhGCQEQVT52Y
	 RcWmdlnkjY+6n9DJjTSTxy/KcOO/Mr1OkEj0gSwFjLlTLJbRRIpNfXWgvyvvUjgZu7nO4
	 aj8f7jVa7v3hFqSwgfQll+ieN0bGzIOsKjzH744EgclMImIcInBVaP9qVr8P0XczRQFvt
	 27aZVnLE2jSdbLzXTrGTYp3vuO/V4Izh3Y75mYzvnDcZ6i8EAp6gLr13mAyJgTHbHHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796053493;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=JoJncn7RqoqngmwQ6WEWvntiruqwbD7Aqb5xsCfI0sQ=;
	b=BqM4J+la30kQukXEecXmoivzu+uK5rtafnVMJAfMCm3cRImS+t3aapVNn2SwMJkrxOGu
	 EvzQv/RQ5wTsaDWApfm3WtkxwT2j3CaQgqGI+LtpLjmBBJj+liCflvZ+8zRJ+YVyOZZ7p
	 3BAv8OkYHWoszpxKZTlyWm3/tVHGxbE2mzyOkTfY5OnCMFnwq2qH38x5UxX5s0oS40j4P
	 usrAB+ec3aGXSAX/R4tfgiOY61nTU8MTvVQVmpRVyw4hu48mL7dNn2Hz/yWmmmwi73x4O
	 paHBVrQbi9U+wQq2d5Id1VfA49p5YTYim33/uYEpWXPg6RG1RRXcFkobWHH56dohOGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=HjbJihrt;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b="g3/34fEM";
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 470D6606A32C
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 15:44:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 470D6606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=HjbJihrt;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=g3/34fEM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796053492;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=JoJncn7RqoqngmwQ6WEWvntiruqwbD7Aqb5xsCfI0sQ=;
	b=HjbJihrt7wfZht4eTTd8fba734OeX78Pr83bBDQqh3XrHu1ScRGpH+N94+x6T9xMmEqpPk
	pv6/KOeh8JaduWrKgftLu99qAmUSCfGefW3+zs12yzSKvI9rIcW7qrWIrKtxY0/cD8wCZI
	X+eY1EdaeBGQr+Dd6wBshnvL4j7nEMQ=
Received: from mail-vk1-f198.google.com (mail-vk1-f198.google.com
 [209.85.221.198]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-368-U66JqloiPyCswZ8Z9TiDkQ-1; Mon, 30 Nov 2026 15:44:50 +0000
X-MC-Unique: U66JqloiPyCswZ8Z9TiDkQ-1
X-Mimecast-MFC-AGG-ID: U66JqloiPyCswZ8Z9TiDkQ_1796053489
Received: by mail-vk1-f198.google.com with SMTP id 71dfb90a1353d-5e93fab204bso8142661e0c.3
        for <stable@vger.kernel.org>; Mon, 30 Nov 2026 07:44:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796053489; x=1796658289; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JoJncn7RqoqngmwQ6WEWvntiruqwbD7Aqb5xsCfI0sQ=;
        b=g3/34fEMOhEoSpi+6kzvED9jh3k3ysjg9PweJbN/6Nv/uwc39uUo3AYF4MBkW6IH1S
         r2CkkR42uinP06aPtYi3VMwtP0kynyxyUPjKXm6z9HWbxq/VV3UQ5UTOUfRoF8tr88ZI
         LNeLpQGmpBIKmfkLopi00BR0fe128aZ9o06ggvaMUS6Ut4A19qr5CAdXBntVPqVN9asJ
         OsUykDMOI2xEnViEZvB+Qf0IqifhN143s2fZ8f3WLIf0FOCitT7nAhOe0Sui6KPGqCOQ
         4nH1M9WvbIEQQdHSd215pfcLZJjKjMBP2mns6kvDRh72iRbTE75rmrfSaEvhZ2gekxkZ
         13jw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796053489; x=1796658289;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JoJncn7RqoqngmwQ6WEWvntiruqwbD7Aqb5xsCfI0sQ=;
        b=dh5oKQVD5FJXjU8HIsWsRWANQOLviocfQM/i6sJ0ApvXptKlmqaZ0wDvjBNBtbRUx7
         7XHGwADXJsgnJBbhMavpMCuxISBLJfsb4pZURICy1j6mFf/m1DvxNh6s9z2LNyPMVp0g
         kjRUHq5QMPq5Z2EF2Qz8vbnhahPboynXKj1jQT9SPCmLscrkEQKUPBKBsuO28VWz7jtC
         Pc2fJnkrcYPRwmcvO9gmgBly6CsUnU4nlRHXRRAAiXcWsBJ7EIU60D9Asd6IrhrMt7rv
         nNQmE8dWXZN8n08vdj9HCK9Pn6FXXTdA1NYODR9WF6rInIhGQ1yq0b6+N1vz3TUMB7SE
         vtzw==
X-Forwarded-Encrypted: i=1; AL+hErH4ifJXdxQP5I8FUOL0gvsmsf472wBCSOxNNFwjjawBOgWkZJe/tJiGNwXbZGHaGnSgr8fTDcQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z+t7YrDyU/Cx2RkmM0oFx5vFqdJQ6wJX678TN+QUzndgUY87ZHQ
	2ENuN5L4Y9aAATRPg6TIggNSG/qZ8ExQBkFjCsR597LyHMpAyx40Z3iIUmO8bGFILA/wjQOcA73
	nWKH7wgY0QUAGkAWE4nL1KnTd1qblP7Bu9L3+sa4ct/ApR20jyJrybhQlsw==
X-Gm-Gg: AZFdTZddNnlBQRFPcyel1whDIftKAU89GfKcHvHuNA7UlekiBEa2inc46mjNg0fOA1x
	w95ZI1YTq47jPnxJ7C7V1STjrCgw0l+BQ9M4MIboYLRYJDdzhAAOd4NFMKtXDz2hukVHvgW15wu
	zb0pfmxd5eYs9SpyDKYPA87yVjDsq4Z5Z9URHqNW4Vy3Il3EsvrUyHqv0iBCUBx4wR4WAlr2t3N
	IESe8i/eS9r9i5eAWgxbId+5z5zFWUM7PlUQuUTUo+fqkvXLFjU8ptag/bzVpSdrW/u8bXFTgdH
	JRtRG8PhjEHKK6nGOSWCAiTs4N6c7JDLqf49/rfslo5LpZA6SAhTUOFZN1ZEiJbzrNHoHJTp/eo
	yKTI4HapzV46ibbd/DxYao9K/lJEDj32QXFScQzz85Dsp0G42+juKighRYqe0tCkSf65CybDx9K
	2xB7XnotazIo+y9k2MLrBP5gUt8bQQXNm584J0Fvl5AZW3yUzT86jb7l3OYBsTsHkV/xZQ3q77C
	eLMJ2Q7iLoo
X-Received: by 2002:a05:6122:1354:b0:5ee:3f2e:714c with SMTP id 71dfb90a1353d-5ee8ae8eb51mr22397168e0c.4.1796053489438;
        Mon, 30 Nov 2026 07:44:49 -0800 (PST)
X-Received: by 2002:a05:6122:1354:b0:5ee:3f2e:714c with SMTP id 71dfb90a1353d-5ee8ae8eb51mr22397112e0c.4.1796053488975;
        Mon, 30 Nov 2026 07:44:48 -0800 (PST)
Received: from cluster.. ([13.121.85.79])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921349b0b10sm301079356d6.10.2026.11.30.07.44.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 07:44:48 -0800 (PST)
From: Alex Markuze <amarkuze@redhat.com>
To: Kaho Jiang <kj2864@nyu.edu>
Cc: Ilya Dryomov <idryomov@gmail.com>,
	Xiubo Li <xiubo.li@clyso.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	co+408fcc361565713f@bugs.sh
Subject: Re: [PATCH v4] ceph: Use unsigned types for snapshot split counts
Date: Mon, 30 Nov 2026 15:44:41 +0000
Message-Id: <20261130154441.33052-1-amarkuze@redhat.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261126032756.265377-2-kj2864@nyu.edu>
References: <20261126032756.265377-2-kj2864@nyu.edu>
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

Hi Kaho,

Please send the unsigned split counts and array bounds checks as a
standalone fix for stable. Check both the SPLIT and non-SPLIT paths
without changing the existing snapshot error handling.

Please keep the fencing changes separate. As Xiubo noted, when snap trace
decoding fails during a cap IMPORT, v4 drops the blocklist attempt but
still closes sessions from the messenger worker. The new fence worker
also runs unmount cleanup that can free snapid mappings still held by
live snapshot inodes.

Thanks,
Alex
