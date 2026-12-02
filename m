Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=50.187.222.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796247790;
	b=nJ633LiTkgQS0MJwujPW91jjy5cRs6RcxQQdOW9WEReK1inS4Hai5UcvMsKJ4r8U4Bxz
	 p6mLSwMOAiWRebdzMcuKvSdBzT7NwyEmYJJ4wQ+RCusmJA/WXgfk9kAkTHhf84VY1uduM
	 7BlsvPeZxp9silAWg7Mhqebhod+DqvpOgMS70UEebERvjIFyoxshRSzzjw1qEToeN7+2Z
	 Adx2CI4tdt5aWNfUN8J6MnMurgAz30ZRfM/YZA1yyplrYaIcxTS5mly5O8zhrE5Z/vorx
	 gaBagu35lIjbTFtQHFiaYLeGumWl9cZiedjxGY99ECkYeT4tkEA9bPzLgbvgLo2YitA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796247790;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:
	 MIME-Version:Content-Type;
	bh=fKHsvuStmOHgNykCHbkvio9o48KSSKzMUX33qMbMZxQ=;
	b=ZpE4di0e23c3zvdPu9LLV5uF6NHF2jBOiYr2a9e+0L3vNPYo8tSUsLOf2+7OfuCGvqCI
	 jOhdawx+38WC1CMS9A1ccdJLqb4W28SR4JeaRbnICW3n4QT8N9hfAATZ83tO0e4pqdnRi
	 3UtHY3hcvCuLDmoBHszgvDBFjs2x0aJDvaYkXJO6+Dg+teh7nTY81qMugrKjhF5NHwuxg
	 WcPYOQpsihFUXDUy4RQAD9lUZgahd0Q/p+Yy6EiUEemVjrJskbKYd47vdmBSrmOfkLFAn
	 UlhSo4DU8oEmI69e1A+AapO6zNmmGxVHvSuOTqNCgqquDXO/y8rhzAwjH8q/7HEQ4Bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=netris.org;
	spf=pass smtp.mailfrom=netris.org;
	arc=none smtp.remote-ip=50.187.222.44
Received: from world.peace.net (world.peace.net [50.187.222.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEA01606A322;
	Wed,  2 Dec 2026 21:43:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BEA01606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=netris.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=netris.org
Received: from mhw by world.peace.net with esmtpsa (TLS1.3:ECDHE_SECP256R1__ECDSA_SECP256R1_SHA256__AES_256_GCM:256)
	(Exim 4.98.2)
	(envelope-from <mhw@netris.org>)
	id 1xYs6O-00000000OCN-45aR;
	Wed, 02 Dec 2026 16:43:01 -0500
From: Mark H Weaver <mhw@netris.org>
To: stable@vger.kernel.org, "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>
Cc: regressions@lists.linux.dev, Sacha Levin <sashal@kernel.org>
Subject: [REGRESSION] 6.12.y: broken USB since "ACPI: scan: Stop calling
 acpi_bus_init_power() early"
Date: Wed, 02 Dec 2026 16:45:39 -0500
Message-ID: <874icvjqzl.fsf@netris.org>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

Since 6.12.119, USB devices are no longer recognized on my Thinkpad X230
running stock Debian 13.8 on a vanilla 6.12.y kernel.  lsusb and dmesg
output shows the USB hubs, but no other USB devices.

Git bisect between v6.12.118 and v6.12.119 indicates commit 4c20b872f666
"ACPI: scan: Stop calling acpi_bus_init_power() early" as the first bad
commit.  Reverting that commit on top of v6.12.119 or v6.12.120 fixes
the problem.

The dmesg output, kernel config, and lsusb output on unpatched v6.12.120
are here: <https://www.netris.org/~mhw/linux-bug-info/2026-12-02/>

     Thanks,
       Mark
