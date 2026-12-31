Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798746317;
	b=qOHHYY2pSWcJzpPqlG4kg8zwB3SRIlBOyJ95iCg6ePKnZ5kc4+17E005bEm7cFvxWFwr
	 muXB5zk5Wc+sWmoiHH3LSFcIPforuTzJaR7cNKklLcLa2oQlk9MwDiRwxay/o2dklSeZF
	 JkhW2G7KpI3PZ4Yv/SXIykyNtPJ+gUESSM30pq8Iy0qAmX+p4VKMeaSm9FVA37wV+WUjx
	 tHue5papWyNdQSrKRBh8Drad2DSqYjD7YAk6xhr8jMFJrtROFqWc0450GQdcToXyeta6I
	 gP0Y2VEGBiZiX9EQUj7TDs5/6DEqujTY4Hrd1S0uWxX+JwYSzTArS5RSbc3CWds2POw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798746317;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XeMfsfX8Tyf4A94LYUjJjn33WmwbQjwG9BKv3594q7M=;
	b=QKas2ruM3aYNBqAJOHSkL5gEmRNts1ckgo+6kMSQIhr6VH/YWZ8Tl9PsYEaC8kTo/0ze
	 Yo0IUxBQ4mgzcuJaNiGpktHAMi0wIaHTL4yKfY67tmfHHqP+tcwRaNNdkWk744mHT0xrq
	 m10o1l6VAa6XJTPC/wOjxvYj+iqpeRkKPqALwRIVz0TUwBnw+ENRsc5uHfbYD7cznPcGL
	 g187VRpNoPCNoDZaT7ik2+llaq37f3aW18WWt6XBD3LWASXQvVswu8veBz2+SXqZCGoz4
	 bqRYWFtw+yg25mymfTtc42rYv826FbV1hc/8Xj8LnkrfH4+5g/aZK1chM2wE9qLxuhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sPjfFT75;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64B0B606A686
	for <stable@vger.kernel.org>; Thu, 31 Dec 2026 19:45:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64B0B606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sPjfFT75
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38ab8092b33so12545363eec.1
        for <stable@vger.kernel.org>; Thu, 31 Dec 2026 11:45:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798746316; x=1799351116; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XeMfsfX8Tyf4A94LYUjJjn33WmwbQjwG9BKv3594q7M=;
        b=sPjfFT75CPa1mvGy2XU0PWzrayx1m8JJTLXN7JRU3H39gqtlxs/v4WnSI8t5I+RwPe
         X2UbrQ26fsRKDLiRTJc5j6UMMDZfJ/pvIMV71vfzGrg8aLU5RTZA3ByRaVaKvFjJ2HNL
         tXE4vz3IDT4iuhEzPqT0EMNAP9kSNydqDr6d+87w90QOsm6pBRyMThzptEpOtYSeJ+5T
         G0peiXsCa2Moz0lZcwmpaD+C0ECG8qDBbAkzTkAg4ak3aBqL7mebANHSafTM4E+IaVQ0
         Fo6d96CAFmeUl/Ylen2IzVhqLKRl7A1iL+MR10SMTXW950FWeishG70C0kj14S+jPZFq
         ai9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798746316; x=1799351116;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XeMfsfX8Tyf4A94LYUjJjn33WmwbQjwG9BKv3594q7M=;
        b=GbtAL9PGUGPRbfZr0CwADcpyoNhhgskjEzMCyfNnYesPVHCCR0j9k1vdFnpb8tAalw
         I6s/N1DsZ0Q/ncJkq78vMi3SpouWv9zB7zT4bVPXzuaVXfUo++ff58f8I9ybs28j7zi2
         zmXR0512CGDz0JaDbtPO+Hx7ALnX+XXU64dBSIioLRJQk695QsI+1QgWzZWHEMHK00Xe
         JbvdkRoem5jb7nJNZbZ0UsfHzY21FehuFmRY9eX+RrOAkn3LBTV9NP2iP8A4l/f9A0nU
         13/FxiJGoyiikHB2D/5iJY2zcDzbM5Wt2M3dWYcNgL2eYnqlSL/LdV1U8k4hHoaFi2zH
         r/1g==
X-Forwarded-Encrypted: i=1; AL+hErHvrkuZr0GjGcovD03GPPEFckaOhIqfkZOwF0cihG3D39MLvvtIiQU1lHfJuJjN4Aqm45snyik=@vger.kernel.org
X-Gm-Message-State: AB4q+uFsb6twoHNIIQCGuuBw+pMboOfgLI8T1+ZvifQ29xIGpwmYXVwu
	XGwHEpMI/RuJy50OMymX5Nk7gMzUOJKnXxc6l/HwdXWdFT0a4kLoIapE
X-Gm-Gg: AZFdTZd82KmhOHHmRMo6ZhVntceT12mGt2QFHqlWt4kPyYjgOXptwZBt/nZhQmwTzSP
	LGlvK5DwbMiZvDnei7mLeQR3U0DvAkt3S5jVAftH+i0mR22lg4qfAO58v5zU9ZtkUmNtZKf58I4
	7TXTg8e9datAg0dbZM6N6ZOJDUqqlfCryrK+4ArSGxuspkkO+3DouTm8iQBD8fnmcL0vo4dmzhY
	QTj2zwAK8xgpvicEbWiQDPrmYrp094nLTO1P0xbeXqxUFblBPI8gBBgsF8HOHnCyYjkglwiGqcV
	QGi4ObOc447nEW8s0TAxfGSECwAJQaFNKjcuEr6nQv2kOp+I8CmaxyTKBYPxIX3AE2kljis1wyK
	8Ba6+52CjD9W/gH+rHaiPWV3FDPXmpy2fYvTeakgVpxXUc+hDLAwfJ5dHOtPh4VsW8OJwEK9P9U
	20o+8n0bhTQpfWE5jZP4BJ/LpTG0BqpZj2AC8jpuE7CiUG6BU3DsaSjL05rfwM+ySDA0UI3B2VS
	+Z4UZdEtq2LfM9ai2bgrabkQRMU3PJ0gFeG0kxl9EV+/hWKrzVVMPfxWwYywE/lVNwHQ46k/Xag
	euscLBG90o17MjMSRxBdcd1HGsJt89HvshTaj+iPsilvYOBLJ6CuNurtgwKXg6B5lofB8YW+u/S
	XaHjU82uCANzvJrp48wpn3MtiigYMrhhXFhJmELsog7x+FHmDO48uYkcGpwN0Yqgf36jSpjfLEu
	AezgUJxtxp0EmM4rObwZkr
X-Received: by 2002:a05:7300:fe0b:b0:38a:a795:b881 with SMTP id 5a478bee46e88-38b278b2660mr42501322eec.14.1798746316379;
        Thu, 31 Dec 2026 11:45:16 -0800 (PST)
Received: from mini.taild15e12.ts.net ([2804:14c:55:497e:348e:c8de:1152:4d17])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d297552bdsm86102398eec.11.2026.12.31.11.45.13
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 31 Dec 2026 11:45:15 -0800 (PST)
From: Gabriel Rondon <grondon@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Maxwell Doose <m32285159@gmail.com>,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH 1/3] iio: imu: kmx61: fix deadlock between runtime suspend and resume
Date: Thu, 31 Dec 2026 16:45:11 -0300
Message-ID: <20261231194511.41994-1-grondon@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261231160655.52ae9b40@jic23-hlaptop>
References: <20261231160655.52ae9b40@jic23-hlaptop>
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

On Thu, 31 Dec 2026 16:06:55 +0000
Jonathan Cameron <jic23@kernel.org> wrote:

> > What condition actually requires the locking that is in here?
>
> If there is a condition that needs it can we resolve the problem by flipping order
> of runtime pm and the lock acquisition?

The lock is needed because some paths change the operating mode without
holding a runtime PM reference:

- kmx61_set_power_state() sets the mode before taking the reference
- on disable, kmx61_write_event_config() and
  kmx61_data_rdy_trigger_set_state() drop the reference before
  reprogramming the interrupt
- kmx61_write_raw() takes no reference when changing the ODR or the scale

They all read, modify and write KMX61_REG_STBY, so a runtime suspend in
the middle can be undone.

If they hold a reference while doing that, runtime_suspend() no longer
needs the lock. runtime_resume() already runs without taking it. I'll do
that in v2 and drop the trylock.

Gabriel
