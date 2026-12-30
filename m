Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798631495;
	b=ScgNBtJmA2acQAkfZJ0KE87aAbnzXcw2ao53zawgehwsAeQOE5HMZz3da8T7oqMBWhL+
	 Ek/p5Wc9EluncOa0K9SowIv5/Oc6SBSigaoGAtnN8PvV2KL1Y+BYEkD30ANiP+nLSPDSp
	 SmksiKLrzL2XlS5+EQ+yjta2Wprl7WnN2HrIakeYZq/5rSPxXCwW8ZBPWv/VlVfygRHhD
	 fGctwtt20GBc1Jn0tg45LGkfIh89E7HkQjxunFPozJrPPOdUHVlyQ/aIxPgIVCEmPbt8u
	 /Eq6Ls1T+CmpEPySFTCfUZVvQyz03WMKP3DZrK1k8mCAqG2IjvZ2F09BmYfZmhnNG7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798631495;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=esIk0oL1JXvfRdE121f6hBVFOU+cf8vTI0y/bculnfI=;
	b=17qTsYh2o7UjIfms9lnm539wOlWduKdwxOtyY/ac6cA2byhwsXqOZLeGOUY9/pE5f1dV
	 3A1cd78FZJudzUqO4n82yCFAx4HaBlCPbYCSTrpnH61O9njWcv0H6x6J7+8wT7lbc8qUc
	 ukFh6AePDQNlnfuh6gvYuWGC2GHEWovrBhxvyOSmA6DMhWH5Ffev/i2AolDJerpwmeygM
	 1oDXr0lveUGqskiiX4xEs+SfV/kaTnGjzBHJsvQU69ZhXpLVZbbrc0U1bIFd/vdu/TueQ
	 ItqXLROM1SqkmZh3V7btA8qr2fijMjdCSX18eNCWMTRefmTtST7W17GhBpAYUTs7aNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OAiS3ryK;
	arc=none smtp.remote-ip=74.125.229.9
Received: from mail-dy2-f9.google.com (mail-dy2-f9.google.com [74.125.229.9])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 569E6606A31F
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 11:51:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 569E6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OAiS3ryK
Received: by mail-dy2-f9.google.com with SMTP id 5a478bee46e88-38abd15807eso1644273eec.0
        for <stable@vger.kernel.org>; Wed, 30 Dec 2026 03:51:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798631494; x=1799236294; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=esIk0oL1JXvfRdE121f6hBVFOU+cf8vTI0y/bculnfI=;
        b=OAiS3ryKWup/I2RschtaD/sSae838OoJ8hIB/08IE4j4cVuvn1sAGeSvsHnMrTNBdn
         nJn9HKwx8HyC9FC8G68WEKbmDdWhiUEhrlDIur539Z7m1P+9qxghbPD1XZKZ3algOwcq
         Sp4AZUj6NPMGdBHRzFqb7hMHfPlsh7rKnLH9VPfGA72aRXvQOr0GTLnBtn8a31nwxHKl
         lhqFV7mYjv8jt8BwFT2pS3jZc4xSRxGWZOY9vLEV5722xb9tT2ppCeg4bgKz9bSjTK7l
         fDdgxzv8AiOKhED477Qt7hLAeuKzw2NspmjsrG0/fz6FMq3kWXq/lMA4+f6L5+kw4U7T
         PBkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798631494; x=1799236294;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=esIk0oL1JXvfRdE121f6hBVFOU+cf8vTI0y/bculnfI=;
        b=LeZxPwsh4AJPMu9jBL92mg2mC7tdK41xqh2WucqWi3zO2Azu4gHmrPE5ixYTN8mKs1
         zaM+Po3Kq9osp5imeD/ieH7ny2cj2itxBUHN5BzT+LHRQEDlFEay7YIKriPHELOPmysa
         ONCWnb1xTYubN72IYtHUREdd0wKNr5QlDBtvpkkwlnQqxwZyjH8knSWIgz9e3ESfjG9t
         d4iVJckB8GvsSqNHvlxW9ddL8xtHb7G+MrQResoVAZZcB4XxzAzgXAH1WNbbsGo3x0QW
         BhNE9xqBjLTfwCAr3umFMaaE+FKKzmNy2dkC3YG0F0V8DaMXf951Iq8VaSkT/B2FuA32
         EXbw==
X-Forwarded-Encrypted: i=1; AL+hErHLrdgd6Bdo8CLvL4+EGhGl3luwjxj3vJFaSDjRgwX3tGur2Jaq0Ynk9IXknHYMkysXuJTJe+c=@vger.kernel.org
X-Gm-Message-State: AB4q+uG5gYAAA/wn3Jr4tqEbUDkRgUtqbN73/scTcIhDhSv6oFmaQhI+
	e8g36X1J+rPfsZ/qWd9FXjle01y33bouupH0mTR/ew5S/YStWRHapys=
X-Gm-Gg: AZFdTZcSXxkwS7Dzq+UAF/IwJcKJ3LusrYyV+qtxuCNu10srTVxOjE7WomBaw8pXyHE
	iOTzB2aSFHVipdYaLH8hBKZPprrHKoWeu2OnOtstbwFXsRSnyZejxgu+nFS/qcwzI3VG82ZuuRT
	nGYPlY1aG5k9z+KqVqXqUUWu/59P8uFh9SWrRtXFgCOMtk7gGRNk7XI5yQwMao0sXlUMIXVhwQg
	yjxNyeOJD5CUCzfV8mavVpX0yHWjE1ESqyJ657Vy+qIAqPWKHgnCt3wq4u5mjCdbZXtFaWWGFQY
	QeuXfCLG/QzCuHmhIb6t6+o/ZkiYPKuemeVDDPDnmEYHZUqG/d4bjRwM6Br5MoP8CnLfmC6Lmko
	U6Z4KQPFT5VCb3xgR5AnvmICIMzHL/as/PT2MD4xi1CJBmv1lWus3iQA1QOWy8ufnKau8Ndah1Y
	GV75dzF7TOxMQfRmEjx0DA4YkgAXsXixf0bOUaruYipsGMJeXMSduoIDePtzLLRkUUh3eYZH9EJ
	9g/B9C0D6apcZStOe8jDQof2PoTkBNiD+BOpyA7dRvbFKkBIu3qdFzCkt80YH/Qc469gfM5LHYE
	6E8kj4jIrtnSsHO97RY00XU2hjQikydZ6DKIYD0DXWjK0vE=
X-Received: by 2002:a05:7300:dc05:b0:38a:45de:f6d5 with SMTP id 5a478bee46e88-38b182d2085mr35000958eec.7.1798631494391;
        Wed, 30 Dec 2026 03:51:34 -0800 (PST)
Received: from localhost ([2a09:bac5:3faa:11c3::1c5:155])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38bfd67a38asm84036987eec.3.2026.12.30.03.51.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 03:51:33 -0800 (PST)
From: Murali Krishna <muralikrishna2444b@gmail.com>
To: Philipp Weber <kernel@phwe.de>
Cc: Murali Krishna <muralikrishna2444b@gmail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Courtney Cavin <courtney.cavin@sonymobile.com>,
	Loic Poulain <loic.poulain@oss.qualcomm.com>,
	linux-arm-msm@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH net] net: qrtr: Don't let remote nodes change local services
Date: Wed, 30 Dec 2026 17:20:37 +0530
Message-ID: <20261230115104.41816-1-muralikrishna2444b@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261229135304.454244-1-kernel@phwe.de>
References: <20261229135304.454244-1-kernel@phwe.de>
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

On Tue, Dec 29, 2026 at 02:53:01PM +0100, Philipp Weber wrote:
> Murali, if you have already started on this, please let me know.

Hi Philipp,

I haven't started on this, so please go ahead. Thanks for picking it up.

One thing: qrtr_endpoint_post() still passes the node from a NEW_SERVER
payload to qrtr_node_assign(), so a remote can still claim the local
node, and a BYE is sent for it when the endpoint goes away. With
955ca0b401da ("net: qrtr: ns: reject BYE from local sockets") that BYE
is ignored, but without it the local services are still removed. I
tested both with /dev/qrtr-tun. Ignoring the local node in
qrtr_node_assign() as well fixes it, which would help if this gets to a
stable tree without that commit.

With 955ca0b401da applied, the patch works as described here:

Tested-by: Murali Krishna <muralikrishna2444b@gmail.com>
