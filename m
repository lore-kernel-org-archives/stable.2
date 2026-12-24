Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798086847;
	b=d876gMFZqvCCqoJTwhVifbRgNGlL9mH91fMnP06hf2dCe3yxfFZGfwCYrimvOOqAM5c/
	 8gRk4+RsZbE5RAwIRE1RheA3yHDJIABvtymK7oJ90aoWQVJdNFnp/6WBbdchZizaIx4Ci
	 aM55UyU/PAZJoFhS1ZdG0tef+tWF4cNw7cCInbqAMeY2ZvS+sAEYMNMtvAIH2aQjpL4L7
	 FcTDOzdS60QRnp5QPPsm9pl8N+qI5fDd569olxil9j10sI8Gmf7PCifMVuAoaMKUlDp8v
	 r/2AZNEDkjGjWoOpwjtWsW/e4d/vTxrgwAnZTI03t/4cp1QrnshpwRoTW0oB8flFAKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798086847;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=i27iQAr0bhMweMGNHJ2KDonoDj8b1EVb9vN/FDVHyPM=;
	b=vj0D1Hy6q6j+qZMH+7vLmqamb/ZkzmUEy/crH4DB6y5kjF6yYNyBNH+BZb77V2TeoX5e
	 Vn/qRFhboj678HzDGAx+9uxLWXogyRJwADgtjW4KBONlJ3Rq1fqsbPDHdalNbFeS45p6O
	 AmQNr9DhjwDd/lXUjtGWa2Ez278d7EJFGIvaJXesuvL//DiRUbul5qNiz7mqs+Hg3gkn7
	 +eMAYLu4FZlll+RMrVYV9phF4XvmN9UwXLTxuxK0U4eRueN5xpr0H7BNf8mioVLdSn72y
	 cMST76QJlgRKIxo/0Lr5CW9ybcS0WC74H2pzQc2hpNjJPPCRz+HDJJdLQoQD5pMwk+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nFqpzabo;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6717606A333
	for <stable@vger.kernel.org>; Thu, 24 Dec 2026 04:34:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6717606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nFqpzabo
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38abd922fc3so3929327eec.0
        for <stable@vger.kernel.org>; Wed, 23 Dec 2026 20:34:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798086846; x=1798691646; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i27iQAr0bhMweMGNHJ2KDonoDj8b1EVb9vN/FDVHyPM=;
        b=nFqpzaboHEw/vvvuQtFoRHFseCHsIw4KSjWmTF/BLbe7A6jEnR6XwenPBaBpl3RD3u
         dWu7UN38RW0GZhs5mWzQR/0YvL23dcAfABOnvAvq8o3PSpPL8ITw9H+s5a2nZU6tsEBg
         Ms3McXfE1wbSNV6qHI4LvgvJjBzwYFfsc42o2EBQfCQM+5S0VHnPHaopOl5GWwOiUf9E
         FqzZdBk4n4T4qjpBjW9rpmP+2PnZ9Naqw92F7+x3t8cLXURIVkebq4PcXJ3G5VWUcxVL
         lQQ5/D3hIAAEl8KlRVDgr19yvdUiso2jE7qjXegU9E8Be2pkDgYC9ArVWfn6eBN/Py/V
         QHNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798086846; x=1798691646;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=i27iQAr0bhMweMGNHJ2KDonoDj8b1EVb9vN/FDVHyPM=;
        b=ac9mkY65R6o1+67gskOq+FxKtvhGlINyXfYMwZ0wWEc/FCulJzc69+MSrZQ9GaIuNl
         sSwjk0YYj70a+u+MAhyBhL9M1PqFZOg0tz8bldpuyJSvZKFnDv27xzPvIABxJYK8JadF
         MbDuYbfm6mjvk4qkinEbvJR0sM1kauhv/MW16wJMlt5A3eEIuog20PflJQq1zgVaPBCA
         iZgRgl7uJJEVl2UE4JB92/e+J0dfUymQ5ra19YTrpGZc+R9CdlbVz1/GUo8GzemwbHqz
         Uw/l2jaY8zORTlHrUwEmfRFKIowpYY2jhsuWMC3ipSfuWOGemOeF0eQX/DZEATAF3BQX
         OiIg==
X-Forwarded-Encrypted: i=1; AL+hErEJSY/cTFFdakEjIGtYzB4JTzUB9A1/ew7ZkZb5Z/sIdKcN1+tPd+zmd142i1nRDCDhVuF9qzg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHGFS39I8ZrH5Gu04prDH7NcoPbMw2Bam65C7GIzulVncCSJZ4t
	bMVxwBQRUNZ0W3maeXWbmv99/g6Hugo8UnRnY8G5+NGeJfLOq1mTkEEA
X-Gm-Gg: AZFdTZfsOwLfXj4TSZnbKBLHCGBcQ/4yuIZJEOn8/53oCQ4m3/7QiFEShZ3UHbjv6UP
	2XNeqShD/finIxubx9gcpaqiC9utIFCcXHwGkyKwoPr+WhK0oEUGW2itZqLQr8cCu67KhwI7qTS
	KM9zcYj/Sr2S670BcbWpzneH/IUp+OFfKb5N28pAKHFB3PSkUihppdR+wkqYjjEBUJDBckkmxTn
	0zQd/v5zMOOG1mtiRkGLV0Bua0/khJErEEPy234a56zCVpk9FKHnTB/yjPmepNbE2q9q8ajb7c5
	zIBBJbubMgIy9VGQkbtbww2esyKg6JQfk08YHmTyCpK3f9bYLc0XwEdEvGL9Mwp5TwQQ6gXh9rD
	sZ42uvdYwr33vvPiFqwe2dXJrm1sm512naUxULUERS2mnzIEKOgAW2xSE+/n0x7YfWP5b5KLhNi
	sqk+ZQYUXPMhD7eCAZErSRrIdKCW7wNnK2uIdWSEEhPx6Tre5Vy6eqU2xP+meWvY+ooVFLa2xkq
	oSVrpUzGQk/ezagHAGW3rfa4VsFXqcF8q2fOpFmgIwYlVROoA7YAP7yG/xhhGMipFmCTkpzNQDf
	V28+kvBtpESK58KC4z7gCXzHia7hC3PrO2PdYP5qI1M=
X-Received: by 2002:a05:7300:5b83:b0:38a:43f3:f05a with SMTP id 5a478bee46e88-38b278826acmr10676190eec.13.1798086845796;
        Wed, 23 Dec 2026 20:34:05 -0800 (PST)
Received: from jm-X870 ([2001:e60:112c:7e44:b0fd:d9d2:629:7d9e])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d075e9350sm12649890eec.23.2026.12.23.20.34.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 20:34:05 -0800 (PST)
From: Jaemyung Lee <ldc.jml@gmail.com>
X-Google-Original-From: Jaemyung Lee <jaemyung.lee@samsung.com>
To: Eric Chan <ericchancf@google.com>
Cc: Jaemyung Lee <jaemyung.lee@samsung.com>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Pavel Machek <pavel@kernel.org>,
	Len Brown <len.brown@intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Pin-yen Lin <treapking@chromium.org>,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] PM: sleep: core: Skip inactive links when clearing direct_complete
Date: Thu, 24 Dec 2026 13:34:00 +0900
Message-ID: <20261224043400.437432-1-jaemyung.lee@samsung.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211152825.652122-1-ericchancf@google.com>
References: <20261211152825.652122-1-ericchancf@google.com>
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

I reproduced this on a Samsung Galaxy Book4 Edge (X1E80100) with a
v7.3-based kernel. Three unbound CoreSight devices were affected:
10048000.tmc, 1004f000.tmc and 10b06000.replicator.

Before the patch, I traced 10001000.ctcu and dummy-sink clearing
direct_complete after the suppliers had already disabled runtime PM.
The links were both dormant and marked SYNC_STATE_ONLY. Even with
pm_test=devices, disable_depth increased by one per cycle.

With this patch, I ran eight consecutive pm_test cycles (devices,
platform and processors). On all three devices, direct_complete
stayed set and disable_depth went from 1 to 2 and back to 1 every
time. The unbalanced pm_runtime_enable warnings are gone.

With pm_test=platform, I used kprobes to sample disable_depth at
function entry. All three devices showed the same values:

                         Before    After
  device_suspend            1        1
  device_suspend_late       2        2
  device_resume_early       3        2
  device_resume             2        2
  pm_runtime_unblock        2        1

These were suspend tests, not full suspend-to-RAM cycles.

Tested-by: Jaemyung Lee <jaemyung.lee@samsung.com>
