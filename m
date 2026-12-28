Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798460238;
	b=DCe+1oKHJ00hQMkr9X2MjVcxcTkH0sl3FtNRMIFntcBZmNE0YpjNVG6SmPbc8aBmotFF
	 XmN8PV6AprIusyAKdA245fTbs2PyHLc2CrM6rbnq09vl5u3lOUqVLtaBrZ7X6a5qtqseD
	 xx3yQ8ESW0H9S/zA1NnJ5KU8k4TdnP1Ft3YnQLzg+/r0JznjePDBDrpKxosRmZwWLn6dW
	 VoA19bG1BjU6IoNmTbLSbY7a2XQj+dWbQ6LIcSmGJeviiEbnzcfeqa71favjmgAOuN45W
	 pBcXi9xqQyxe1pPUWfmpp2tJnx9I18Y8A+/It0GsR1FY6n5Y2/UxJa0Biuj8oEU7hfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798460238;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1rVKD55MccG3QTiKPXX5UgqPyeaoP7shJN73NKWKsLQ=;
	b=x4TN0y2Kp769OQS8/M4xI3RfytNI2r0bHnJLu2VQAyfjVZfQGq+/vtjxnMJVZ8HfCslV
	 8pwElSX7TelQHvmKnDIfoZss7X4UXe5Ib3FpoKLJwW934RDHHYYE7vM8w387O9EFnxOHC
	 dpEY8n7P8ur2mxGOgT2iRf7G3XUFyyGQYxgc5iZ++kMUfXtiVmWIXM4qnpaYPeaZOnvZl
	 pnYbBVYGQCkRAd2K8bf2cdAFLxyfSj9zsRnfAhKNtH16pEMDkBP3jMldc2ZWBpIeJ3T/e
	 y8tYaqvlZrzuzdW+LfJuPWBBHevmPvYkgCWyhPKTjKqeIQyrff/sSTqzZj+VbK5TDvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FXeFkc2M;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BA40606A682
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 12:17:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BA40606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FXeFkc2M
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4f1506ad89cso1419292f8f.1
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 04:17:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798460237; x=1799065037; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1rVKD55MccG3QTiKPXX5UgqPyeaoP7shJN73NKWKsLQ=;
        b=FXeFkc2MJJpeYQN8kUUIjA073LwhX7mrtbUw4hwXO95vkSSptW+5TUNH9INpUnW1HN
         o83OzGEy6irM9CF6Dy3LyDpHiMjddzMbLjo6BrL94DugH+82iolzPWMsQgNnqXNjr/gB
         HTaY9fol2UQxX8GkB2sZj6ohZFlViyTcNqnNbH/94Q0LaoTONclF6SKHON5HuK/Ce4cO
         AnjIsNnuCdK0ErZEHYDUu5tfneodLUsAqE9QpGL8AYDcoE6TEZYWKLhlX/28gksZmTMM
         ji0NLxfQjdXnLwI70wIyY0fMkhBHsA6gewVzYrZCBcyVbG7XKvn2ZfVR60//vHhzg9ad
         N3xg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798460237; x=1799065037;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1rVKD55MccG3QTiKPXX5UgqPyeaoP7shJN73NKWKsLQ=;
        b=HXVc9QFow62PVIVBdJN86aOjN9CsS/9P+eNCLCuRIbcD3cVXIfHMTdXfEDEN3neBz9
         qSD2IDLY5vXytsJz+tVldbHMPXM3sANhv4CIJ6VkLMbyBAYGZ0F008QnSaH9r2Ya9Dce
         tVoX5Mb5j+nl2FK/+pTAbPraiQhwNoOTfxswOLh1N7EjlPUUH2Gtb92q3BbGoE1es7T5
         QHWF/0ySgQn0EWnvXZOKAompfw9Wdz7cFdI9A6i0paQwwNk6XmLwoUgGedmQL+Uq81m3
         WkU8mAThNd3pzxDvuyZnecSs6Gd6Wt5LQRovBlzh4kPzTwYuMl/0NXwkfdQy64J4+/9Y
         X/JQ==
X-Forwarded-Encrypted: i=1; AL+hErEq1iciQKrj0/dhueo6XI5/4Q4Um3uMnfKJN/SnXxi6e73jENFw6v/z4w9a6kSzej/RDPrQJcM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFsGrJNij+VKpJXZjIjBPSbtc4XiysJRdPblJMVvAlukShInbYI
	xe7vf5rhJ1sq92McpWgHV8MTzN46vuvNDLGryc0VlQGK2TVUNJYyE7F+
X-Gm-Gg: AZFdTZc6kH7xxES3PT5YPoQ/J0kXimrx5cIhGDBcHQQdXjCSrYldNn1AFDVBvALCbRY
	vqWIB+84+zPjHMCDiuDVPHR4AM3/64OkXgMvqO8LfcIm3ntSZYyHg3yd9YH0723SvOE7MQUNIoK
	thx+F0qtdn7cutqE/mD6RyAsiumHl7cKPJ7a1KZeaw2E8x/9CftSryDsoBCp6cBNsdY/Hhvc3hD
	ZWXs1Hy2TQd9CVN5Ehr2ehVDtWxxVMBrhQj/CD4kZfv1PQrszh33/uZtBP9F+ttZ1qAAtGabNqc
	tvkHK1/IVhdspXtVH45wPpwPN8QTAGyFsncU7vAFcjMdmJNrjiirjBqoGgoFEQb2hMIKVEYesFz
	AtlhYDCM8mVhwFZWXkdMw6088ZPPM0/UCQf6VmpRLaBlP49Hznuj0L92fBzdg0l9C0D2VowyuNL
	61xc+EczvZpt7Ohr7G4cGxWweEZJZ3ksqYA86kCehDbnhjUohUXTjP1sChO9hiRpXxb9yXO/D7k
	Na52xYx1bDDA+1ML+InPgu4GpkH5nYfINgPvGvXFzblcm9TfVB/m7wEPwdETnWNF5q07nLv79If
	82fU5+y83zDPg/tKihkGtV7IjGvvCfA/yeyWv0gdwBu5/WR6N1s=
X-Received: by 2002:a5d:62d0:0:b0:4ec:5562:2022 with SMTP id ffacd0b85a97d-4f00e1e2ccdmr25310355f8f.52.1798460236414;
        Mon, 28 Dec 2026 04:17:16 -0800 (PST)
Received: from Omama.local ([87.70.5.141])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff6109d84sm42905431f8f.48.2026.12.28.04.17.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 04:17:15 -0800 (PST)
From: Jeremy Fareau <jeremy.fareau@gmail.com>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: linux-wireless@vger.kernel.org,
	Bitterblue Smith <rtl8821cerfe2@gmail.com>,
	Luka Gejak <luka.gejak@linux.dev>,
	stable@vger.kernel.org
Subject: Re: [PATCH rtw-next v3] wifi: rtw88: restore the control frame filter after restart in monitor mode
Date: Mon, 28 Dec 2026 14:17:11 +0200
Message-ID: <20261228121711.107472-1-jeremy.fareau@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <6b5947ac36454a88aded01816805f23f@realtek.com>
References: <6b5947ac36454a88aded01816805f23f@realtek.com>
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

On Thu, 24 Dec 2026 09:22, Ping-Ke Shih <pkshih@realtek.com> wrote:
> First line of block comment should be blank, but is this comment necessary?

No, the commit message already explains it. I will drop it in v4.

> The RTW_FLAG_POWERON is hard requirement?

No. config() can be called with the chip powered off: if a station is up
but idle, removing the last monitor makes the chip enter IPS, and
mac80211 calls config() with IEEE80211_CONF_CHANGE_MONITOR after that.

But configure_filter() is called just before, and it already writes
REG_RXFLTMAP1 and REG_RCR without any check. Losing this write is not a
problem either: it is the normal value, and the chip init writes it again
at the next power on. When a monitor is added, the chip leaves IPS before
this config() call.

I tested this case without the check on RTL8814AU and RTL8812AU: no
register access error, so I will drop the check in v4.

> I think no need comment.

I will drop this one too.

Best regards,
Jeremy
