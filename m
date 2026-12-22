Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797934718;
	b=SJ3xIvk/V+bPDCm5QJTKCDj18ck7H/074sYdWMLWxJuiBK/HkTB4vvfEUsSjHNunINA3
	 rObxadxFY+vaeQhK0RTI1qA2wS16K2+5Rf4dnYCoBKAmOauDz8yVJeWWQrqnvuKIblB5L
	 Ix4K7yDVGmq4abyMfR655hCppp0gn4WbqYPCFc+Vw6pjJlADtnj9WYQAAJyCYvEQUsXI7
	 DjkVsiuLv6wBduZvT0OpZQQmOVVmpHZPHg0E20qHBIasQfHZFjGIWIJnUsddSrfmPL9ao
	 MBqYTQEvCpuDYQkfWEEpcIizLiO0xf6xeHkSCaRwywKLVhFp1PzkijBwOO8OjTMKPMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797934718;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=RYGdhteVNkpy/OPkmJ+negu335EaPaPSjxitKJFNtuE=;
	b=1lB6J88LfznJviE9pBDCZaYyDZ8+c6ucRrL/ojBk+1PtdgKnKDk4LKR8aQcNjzLXbJTM
	 S4ua9px0/CxPYZdBuGjwYYog+xBim7F7C5SPlqMsnPmJldIMcmkreRhG5W+vtbTPujAel
	 ZsV4FxsAWoqB//mUYdvGwbWnGb2fyIgwcTDYb049XXiQJW9R0B20EVv13NLE7X8C8B+1s
	 7++2uzT3aWPmwjV9ovZ+wuzxYpxQ6wNrpEw85qFPW6ZfHacAZWjxhY1UYy1+oemBeFMAS
	 lySVJ7dCAH8e68ajVXPyGOIMG6pOzBPK4gaTNKUsRRrHmafAASk65UBfpnjQC+hiBvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1DE9606A681
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 10:18:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1DE9606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso5048065e9.1
        for <stable@vger.kernel.org>; Tue, 22 Dec 2026 02:18:37 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797934716; x=1798539516;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RYGdhteVNkpy/OPkmJ+negu335EaPaPSjxitKJFNtuE=;
        b=d60AOZzngQhXGFkGEfQxpicSevbGVktWe6up7YcXmoreiBOIyRs3mgYVFskkmaWpUq
         Y64Ty1rLpp7dnKh0XaJBKUCYjD0mWqT7Jz+HKMbQav4z5el8u1gNWyW058KPfhyHUCIB
         SnB6o7KcRg9moC7CCGiv+vuPJ/wN6Rfuv04lLcXqWxq9cueqArryv4OyjrU4cEE3+5ra
         MCErmR8rAor3qCgtL5GRPqTkoZp0inu0wGMQMbUsfVAIknBmNkcTmfUtikQpLIf/QdTw
         JVs/dXeDFwppHx13TwUOvSrQuHo7sYc7xTHnN5Ji1IhUQ+LxomzZiPyUm9aLKqY27gJX
         jyjQ==
X-Forwarded-Encrypted: i=1; AL+hErGFSjNN6PA/kduMD7m4TXnncH6748tVbafdpYwcEmymdWDZSEl3SjZDcnjRdhiYJeIszo197RY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFAa5hqc7SxPPV2Eg4BgbeQjWgyGSAky7nc0yWUwv8HHLU15Nvb
	xyLQbAxBU7DE/XEclJDE3UxbiNbVn6+vjlvWQhAuxes2FjM7vFORPl68S10/Y34X
X-Gm-Gg: AZFdTZeDKZpirh9nWOFmENyjQ7luvXTDzCvTIs6drpBqgpiT2aUzPJ2HHIc8YlvfEX+
	4kOPTF3veIr7QFOQ+soVO61qhdYokmnplQsviDaZqcjGF+9emKEFq+M17cTqzXFj3MAgLSxL3Ae
	9a4iOCltRuSbCGHB25VH5WKvrn03FkVE5OBE5KQvaGAKnRONZrAVr0bcLylGkoBE7tr1KOdfiHW
	+hRIBsTwZ4ivQQIEVum3ziNNudMxwvc62DsPvmVfp4diLH8LTtckVzN+fPEaUUJ3cgt5Q07SACw
	hL3GupxMq1QN8XAa3aWV5pJ32hXkP1WHBS5M7b8ebyxwufNXFnHgMkdM1KrNNQiNf1RAErMZOMi
	ICd046W2543bE3dsNCmWQZF+XIvJopviDJOuV932PLu5fPlG+TYk4BVuBtD41GXKXjJbobtg1ac
	/NckfJ1BZTf9WuHctnMuqbb2adWV7LeytwICrkMNtk4y+6+UhDJBTjBrN/1Bs9nWwi5xAV8rZfS
	5Vm7bfILnXFNrNwt2hRjyLQr6ObnavjKs0ByGCFnk5+ptogc3ndTgy0Is+dBtIGliQonBOGfVzU
	Tn/BDcBbIqU15KszxnbJpWq+ZJLvlybKyLFMPP72aZuqyXoGwg2foPfiq59O8UkTbaQ+5X928cz
	E0YMX78CyGhIjgyBC/D4dq0PIpDtRICvQs6ldxIXGAdUIfg==
X-Received: by 2002:a05:600c:c4ac:b0:4bd:97b3:51e6 with SMTP id 5b1f17b1804b1-4bdcf8f8c55mr29308755e9.35.1797934715910;
        Tue, 22 Dec 2026 02:18:35 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff8187493sm5663068f8f.33.2026.12.22.02.18.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 02:18:35 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Igor Velkov <iav@iav.lv>
Cc: Yue Wang <yue.wang@Amlogic.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Heiko Stuebner <heiko@sntech.de>,
	Hanjie Lin <hanjie.lin@amlogic.com>,
	Jingoo Han <jingoohan1@gmail.com>,
	Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
	Shawn Lin <shawn.lin@rock-chips.com>,
	linux-pci@vger.kernel.org,
	linux-amlogic@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v3 0/2] PCI: dwc: meson: Raise N_FTS and advertise the matching L0s exit latency
Date: Tue, 22 Dec 2026 10:18:33 +0000
Message-ID: <20261222101833.543058-1-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222-b4-pci-meson-n-fts-v3-0-5f84858b41d5@iav.lv>
References: <20261222-b4-pci-meson-n-fts-v3-0-5f84858b41d5@iav.lv>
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

Hi Igor,

On 22/12/26 05:04, Igor Velkov wrote:
> Tested on one board with one endpoint, at 5 GT/s only.  I have no G12A,
> G12B or AXG board to try it on.  If you have one and see a device drop
> off the link with ASPM on, please try this series.

I tested v3 on a Khadas VIM4 (Amlogic T7), with the T7 PCIe support I
am preparing and a Samsung PM951 NVMe at 5 GT/s x1. The PM951 supports
only ASPM L1, so this does not cover the L0s case, but I see no
regression:

- PORT_AFR reads 0x1b2cff00 and GEN2_CTRL 0x000001ff. As on your SM1,
  the common clock N_FTS field (bits 23:16) stays at 44.
- The Root Port advertises an L0s exit latency of more than 4 us.
- Link up at Gen2 x1 with ASPM L1. 427 random reads with pauses, a
  1 GiB sequential read, 10 NVMe rebinds and 3 suspend cycles
  (pm_test=platform) give no error, and the AER counters stay at 0.
  Read speed is the same as before the series.

The T7 support needs its own match data, so I will rebase it on your
series and give the T7 entry the same N_FTS and latency values.

Tested-by: Lucas Tanure <tanure@linux.com> # T7 (VIM4), NVMe, ASPM L1 only

Thanks,
Lucas
