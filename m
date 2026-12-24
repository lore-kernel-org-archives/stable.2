Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798075872;
	b=tw8LYH7jE2NxuLbFrYfC9FOOUgmP1YQmOwksFy+d89bdRbvrjPeh7q38V8hLSlAi1Ibq
	 /gLT/gw5J0IQO/ulu3UbPXrz4hmcR4bOUuOcpiLcoAW7+yH6juTasELPW6zG7373POIGJ
	 Os+4GgClFKENjm1jZUR8peCnnagyDRnMwfQ8yWzyitaZ7LaVM/BT0e8eAqZay+k8l2A+s
	 RiwCj5im32OeLHpxay3vYTiKKE5ozKdAHmfI59d5qDLKjwY8o5DAyXIo16+m974pccAAF
	 2v7FbB01qhBOvNo47WzfMDooG5fkJHAAMGtfU3qgF9oYfJT1np0BQnYJGOzCU9+/BeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798075872;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=6J58X3I/9/NKMNcMa1I8/yJbwDN4fVGCvCB6P+OFqmw=;
	b=uXFsAMsnFUhBtcBrdc8X3ulunBVuIAkbQKrS9SokTCDv/1jGirMg9w3WWFLFvUdB9VGz
	 326w0YbXx9rDOqgGjuG0tpx2yAFZfBC5LiBf4FJnQZdgpFLZ8tUSXDPCQqhA0mXfrJg17
	 uhf4bc5q75i7y2GYYB4jmjBf173H/5jduaxZdekzOpWI/ooUc8lZ7mK0iQQjFyVlUuOrW
	 VpdtktdfWUlSKxdkN/zJ1sZeJZbi+yv352VxrWVl9C0yaFCxMg6JnrpbxYcp8kQf33JiR
	 JAshLXhQjs2yy1fTMf7xDMt3L2SoKYEczwHoZg4pybQypFtPTLvFiBmSu983NW62phg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q7+G5CQB;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35D56606A31F
	for <stable@vger.kernel.org>; Thu, 24 Dec 2026 01:31:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35D56606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q7+G5CQB
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bd97590eb2so19089115e9.2
        for <stable@vger.kernel.org>; Wed, 23 Dec 2026 17:31:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798075870; x=1798680670; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6J58X3I/9/NKMNcMa1I8/yJbwDN4fVGCvCB6P+OFqmw=;
        b=Q7+G5CQB+siar6S6ZaacFHYhmAIguHwpFY51HzPAfija53QVh98eG9Q607rU5XgTBp
         lqKy3163Kr4TJ/6QGkTU5xvF3tB6vhXu/a+Qza05kjD4bRXEXaXihsxblxliS6cmgvkQ
         SoNLtUoGQLdLG7+teGt1Y9lTFD9vHkD9wOOqTMI3aClsus5cE+6qx2ZwYCFsw7e+9xLS
         Z4P+TiwS3Vz5p/75vgZb+lpIcVt8H/geYZDEu3hTQMZzu/9YccgYWB5SgMnD4tBRXAQn
         Zoe3r/8RUnmWAtBv0q7lbn9kEFCGEJOH4ADAXsRyU03Y3XdXW60QOcWbaL9o9c6BS2aH
         uWIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798075870; x=1798680670;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6J58X3I/9/NKMNcMa1I8/yJbwDN4fVGCvCB6P+OFqmw=;
        b=g8Qxv1IBJDOXAV9FCwMCdWf21d8/4e+74XPwQUrTia+fPqNM2shJ59ZWO/6mC+w2f6
         3glgyvGE1FSVB/tTyTXLx2UatDBU8NIFnpPH5qvyQjXQJhBg3v9EyEh8k/KCnFh5nUSi
         4oDlV93AyRSJl57Sbye3wjnUQvd6lt3JZ/LBxFRUCUv7bzajiw0JTdrBZ4KiP5vhcBEU
         oa0t7IcJv3nyYvi4mW3C4NigpDSw7M+PttFTpBknnxbJrNfIDcauBPUXd4ZvtRhOwYld
         T3M0XksIfPGso7BUp7DcVmqH8XVhww9UA6K1At2gAmAqCWun4SUl/Cr28v+9ECsFi/IF
         oq3w==
X-Forwarded-Encrypted: i=1; AL+hErFrAPyNph29yeK50k4k/PlpJ3ST7UDwui87NHLZViOvd8+kMtil3eCDyBUiwmIGRVL7VaHT/2g=@vger.kernel.org
X-Gm-Message-State: AB4q+uF28R6kPGxkonQzg8Q+OnYODd+w3QOOscAtNucTlxprvUuCF3jR
	SEoQfelNJIAWLSVpJ0VLxvZMYgpTRiEMINCVhUfIghVJUFc8qJXKLFA=
X-Gm-Gg: AZFdTZdGo+docnXMoAarHW8UsFhq03CSxvxl3MqwRJQL76ZDjrjs/zhy/w+zkqQZijE
	C9PkqULQQcgFmnPmvV4IwvCM53QxKnSJOp4scHU+tIOIBi1OJhmF/Re5oliGbloCnC2WfE7/qGW
	gQlIsxmHDWm0zMIJDdO7ojH/ZA1TYercDwI8zZQEdXSihkVwKI9Ry5U2JbZmTfUNtKg3lm6nm7D
	C/NdmT8C425La2IitIntp1otQsRbIofK6avlyqGMnujHtwb7bWySpYKpJeG/Cc5vRTvc8GPRHib
	LzStdH0OJJaTlh3KkITYpiakijtornVZY9SYY14c0mCYsbKuDphEFMoo/ECMLlNNzjDsIbJUc25
	86EaGr3VwAApThuw+6AIfD76WHkd9aEnbuAKe/G+vld2o3/RjvUmgpRXMyxOpHkg9s7GTXhPhTA
	mTzC71hA2oTjK34KJMDLMOL/Uo3k7JQkSeGXoZkS4DPj4D1+UMFqB7fUYfvSPl070YpcvBIo52B
	ET0bF2e84ilMVzBX2tdOLmRELv8Zbu5Eso2WG+Jq0Rmav9MKNSyA8PXFG4RKRzwViC3EwJp2oKx
	dhTtQPOgZAyVP399S15Ph+k2jj6SG0R6rmRkYIrozHLV+PSV+CDJgIBmDw==
X-Received: by 2002:a05:600c:c167:b0:4bd:81fa:b086 with SMTP id 5b1f17b1804b1-4bdcf8d6318mr139846015e9.20.1798075870451;
        Wed, 23 Dec 2026 17:31:10 -0800 (PST)
Received: from localhost.localdomain ([2001:41d0:303:db6b::])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdc96c7b69sm88909035e9.3.2026.12.23.17.31.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 17:31:10 -0800 (PST)
From: Tristan Madani <tristmd@gmail.com>
To: James Bottomley <James.Bottomley@HansenPartnership.com>,
	Martin Petersen <martin.petersen@oracle.com>
Cc: linux-scsi@vger.kernel.org,
	stable@vger.kernel.org,
	Tristan Madani <tristan@talencesecurity.com>
Subject: Re: [PATCH v2] scsi: ppa: cancel delayed work before freeing on detach
Date: Thu, 24 Dec 2026 01:31:01 +0000
Message-ID: <20261224013101.2473215-1-tristmd@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261019193349.1176493-1-tristmd@gmail.com>
References: <20261019193349.1176493-1-tristmd@gmail.com>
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

From: Tristan Madani <tristan@talencesecurity.com>

Hi James, Martin,

Friendly ping on this v2 from October.  Any feedback or concerns?

Thanks,
Tristan
