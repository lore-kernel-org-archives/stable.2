Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=50.187.222.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796341069;
	b=XESaU7bZAuAoBe85nqxK8NaZBmLrQQIbEnicc2g1VzUlX4A0lC6UQtTCaHa1C/i3Rf/x
	 9kZVrHtCDAuafMEZ5AWJqadlEAj/86ZfGxcLtueDxuS8toIoP9Tmn/TLxNij/rAHlpPbt
	 3wxXg6PrDhjsbIuyX/q/JXATaU34pAbDGWsVwhgNFau7cJmJpWwCqkIDDxe2iAiN5FceN
	 we7fbMv8dTkgSL/ktgMrdvlzZvtcnNFHc0Gkrp5/FReRsyiiEh1CwYnCs3W0BuNIRmV2j
	 MySQ2bSm/cNR4YYprZPDNDTwXabAchwIswhjTuQzE3KJsLLWQFa/FC9PQeQZW7mI9Aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796341069;
	h=DMARC-Filter:Received:From:To:Cc:Subject:In-Reply-To:References:Date:
	 Message-ID:MIME-Version:Content-Type;
	bh=PSXYRFH0EIvvXbizcA3oct5hSG9kiWvUhXl64XpSuVM=;
	b=xPsVMEBX/ingIaVe5ZipxwUHBJydYJgJ/BQyajYbHM5Rq0zOebiHAHR5tOalYMdH2CuI
	 PPs6MeqNAqNKG4jAqyd6nSzVj1ov/TNjGNWTzIhbLO6wum9rRj7TzxSIL7MoauwW57WAy
	 y5ChCvd+LX9W3/SyO9p8kMi+G5V8hSnBlDyXRRvBbNNqJPMHSwsiKmj31TJGENX/YxfhU
	 mFU/YVTv1dN3GyhhcB+FrHd1CCmEtwcsHY90FY1AkF/quQqSnb0OQ0ezp4XOchQKTQS9R
	 KqFJy3fu/6PuL2Njuk3bq+9GoHgfG5GsVHyaWeSme7DT+/227UsLoDg11bWQ7CWrYug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=netris.org;
	spf=pass smtp.mailfrom=netris.org;
	arc=none smtp.remote-ip=50.187.222.44
Received: from world.peace.net (world.peace.net [50.187.222.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68E43606A337;
	Thu,  3 Dec 2026 23:37:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68E43606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=netris.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=netris.org
Received: from mhw by world.peace.net with esmtpsa (TLS1.3:ECDHE_SECP256R1__ECDSA_SECP256R1_SHA256__AES_256_GCM:256)
	(Exim 4.98.2)
	(envelope-from <mhw@netris.org>)
	id 1xZGMu-00000000dfS-3mD9;
	Thu, 03 Dec 2026 18:37:40 -0500
From: Mark H Weaver <mhw@netris.org>
To: Sasha Levin <sashal@kernel.org>, stable@vger.kernel.org
Cc: regressions@lists.linux.dev, "Rafael J. Wysocki"
 <rafael.j.wysocki@intel.com>
Subject: Re: [REGRESSION] 6.12.y: broken USB since "ACPI: scan: Stop calling
 acpi_bus_init_power() early"
In-Reply-To: <2026-12-03-1-daily-reply-0008@kernel.org>
References: <874icvjqzl.fsf@netris.org>
 <2026-12-03-1-daily-reply-0008@kernel.org>
Date: Thu, 03 Dec 2026 18:40:20 -0500
Message-ID: <871p7yj5kw.fsf@netris.org>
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

Sasha Levin <sashal@kernel.org> writes:

>> Git bisect between v6.12.118 and v6.12.119 indicates commit 4c20b872f666
>> "ACPI: scan: Stop calling acpi_bus_init_power() early" as the first bad
>> commit.  Reverting that commit on top of v6.12.119 or v6.12.120 fixes
>> the problem.
>
> b91ad39f29ce ("ACPI: PM: Avoid initializing power management for absent
> devices") fixes that commit and is queued for the next 6.12.y release.
> Could you test v6.12.120 with that fix applied, and current mainline as
> well?

Alas, applying that fix to v6.12.120 did not actually fix the problem on
my Thinkpad X230.  USB devices are still not recognized.  I'll try
mainline soon and report back.

     Thanks,
       Mark
