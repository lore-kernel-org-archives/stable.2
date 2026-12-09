Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.125.188.123
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796804290;
	b=s7pjixnrEoZPgfzN9j329XtYNsthRIqkS2hHph67ak1jAaxdUknneQvQBowXw7p0T0kz
	 DTokztrmCPIuFZGJV3S7oIiw/cybs10RIMkBZn11++TMcDkAzDi0hLUhYqrqqpZNiCe1D
	 YQtkO5BKkJUs3aZP3WWkcu6cRqxxmNhiZR64nz1QkpzUihX8V0yH3Wu6SWYPL5E0ZX0eg
	 bzUpLBlyIoYJc6IZ97uINVfdTcqn3T505jrFrbFUvLKO6muFijO2mOOPmD6EMTCWhOqS+
	 totmLinXUQ0rPEeYF/ey8LbePRdyvEMFYpnqWTc8ER2FGEZZOolN9BaV8CjuwAKRmjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796804290;
	h=DMARC-Filter:Received:DKIM-Signature:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=+o818iwVzGw9bxNz2GkO8BEkBPg9sFQQt01u2bdqzr4=;
	b=lW/ADA9aE7a6f9wUjka1gj1HzQEBI9B6DaOwr6QgE33VTLOyC7cy5DVvWmf/MOTUBCzv
	 Ui58jLnRrHUlBwxsXreX2gOBQiKXmsReqTlmUkfz5UfsCNzgO5AKLdPBOUqzSZnBLfN0E
	 SgXKyRk0t+70RZHzMBhpAWQ9WTn1Lh/laz86WTszhsxo7ZmZ983IJIHXeVJd1fLBQDkWh
	 z5ia3kMQ6sv5unrC33G3NWnVz4riwpLHfkjafrIJLmUwSWfYJj5YiCOUwmxIjGst6RqHH
	 4IAIMJBVDXYyfPkYNsM2cLM0UJIatPUNTKV1se+UQVbXVR7us8ieWBBDjmd97IUePJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=canonical.com;
	spf=pass smtp.mailfrom=canonical.com;
	dkim=pass header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=QZE3iRzd;
	arc=none smtp.remote-ip=185.125.188.123
Received: from smtp-relay-internal-1.canonical.com (smtp-relay-internal-1.canonical.com [185.125.188.123])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A24F606A31D
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 08:18:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A24F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=canonical.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=canonical.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key, unprotected) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=QZE3iRzd
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-relay-internal-1.canonical.com (Postfix) with ESMTPS id B28813F846
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 08:18:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
	s=20251003; t=1796804287;
	bh=+o818iwVzGw9bxNz2GkO8BEkBPg9sFQQt01u2bdqzr4=;
	h=Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:In-Reply-To;
	b=QZE3iRzdPB3K8DI6KMSsT/nuviPMu8CMhqN17HrGvQKhPTZ4gvdJy8z+2qNJA8RIT
	 QXYCgzDBzHwuKq4gRSxvIgdzx199R6SX/rR4Ol2pgyZRtNmvIe8UaK83EELzkWhHyp
	 967ZU1vZDNyZ2FGEIySfgO4zXrnVj+kyHdwuUvp6xXgRcdilXbziu67AJUoX+OXIK/
	 XjtVUqk6IaN/13Q+tNaE38bECEYwnoBsyee6jFqUxECPm3Mp40Ll4ezXKLFvPqB/rB
	 5fe1febxPc72myoXrbPutHMGuxtFq7EOtu8wqFmVHpJ/wDtut8LEZJT24C43YwMHvM
	 ODccWGMmCqrd4hU/jHABEIu3el7skbKsjV/FWaPxuiXbI3g6e3LNYCgm9qSiWkcIlW
	 jR1omEk1NQu5gi0FBr2TgtGiKt4tkPAB5DD2mlmXZV4eIXTrB2PAkiWBgpdosHJUC1
	 6vj88h8A7fP9dkieOqQjbdM0lxiD5fISHGVt7TOMWgD4szqkLzJiomQtAaqR5Jjguf
	 +zyI4aZ4kt326tfSrU7mze5lMpXLNdFSbNJbjRcQNtSopnWRI3MczPcB2Tb9xt1cBV
	 BINUcHt1SgWwvCSXIUzmuEGG2qnkSinsm8SdeJmaHWXjnuZ/uWOdiIoHNm+zVahin7
	 DO4WgGOld9H4qPYdgauj7N2E=
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b494fe37e8so139757a91.1
        for <stable@vger.kernel.org>; Wed, 09 Dec 2026 00:18:07 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796804286; x=1797409086;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+o818iwVzGw9bxNz2GkO8BEkBPg9sFQQt01u2bdqzr4=;
        b=DvVA0DrYflnMkrKf67U2oIbsqkBnL7p8kVBIcMXseEPFapAL/mLlSeLRs2zWOmk9gC
         WqJH+S7xBGRXs9uHNzDwC8y+Sq8dQEQOo9GWxhbYkSeq2t8cEgn3LKPKvnTtDtDRf4k5
         lub2twBU3aoDITN8CaTyJB7pLJSHUsv5RwEZLgJyJE72JbV+QO35/uus1vsrUVjWFOyl
         xIg48jS57a/moA+8MlOaZmYrTS28c/wjYjEfvBHK/Tws6iV3ni7Q/Q4/cd0e1Kacz4M3
         4++7I8qW1sasB49YE71SDFFPZAbvQ5j+EcZqmOkVk7Yo4jwpR5ZZMwc6E+CEZuZqYOJN
         MB5Q==
X-Forwarded-Encrypted: i=1; AL+hErHRoGwq/KprFXy/LB07pQI4qFr2v8KFBWE+Hh4GIY4vK3PT+z4/pykXZAEk9mIraNcbdC1XY8c=@vger.kernel.org
X-Gm-Message-State: AB4q+uHlQBoKex/PQO9OSdQsEBo/VCrPVzYj3cCSp3vccCVlpo4niZWN
	SimKx91CYiG1LEr52ubFuUonjEASDPJccGV899tqpXrTm1U8ydnvLBT6d62Ca/ZCk8WYCqfWCEZ
	L0eK9hIDuiKefAnxoaJaq+TXA7VoEFcWUYlkfurCYCYE2s4nevS3nXyI5P41o2RWBs2z3TnLw2A
	==
X-Gm-Gg: AZFdTZeBJ7ws5Jt4hFK4Wmwj0k9FDHYM2g2x4I2gtEXo+4j6Wa1rwDNxLaZ0a6/C8aW
	lupmETf03k+o0+7P+LOTG1QEweW4bn7iAAVdaxwB0X75C/KZEBn0cpxrCAZ4fkv/8GHYyLpfQyl
	+Q8KTmXaqCddULzRSssm9P8aFJPn9Ngq07Qzr5Rz+RoqEOf1CJQ4laA+KYi3+sKLSXQ+AXkVF5K
	Sjr8uuIURxdbmrkWlbzMSmoipB08nIjIya4PDX0MMawpmrgg0bz2beXWe5zxDjPLnW37DMPQiWL
	Fr/IRqzwPO/j10pRLO+U8shMAWOHSpgC4yNt7qzK3obEzXUzRNVZo3QsXKtblZGfUYj0gHAgsQL
	JkX/nkRXhvqdciI/nNwDPh9AHgCBmwzrdI2Jqk1SOYAPiaf2rlkBGSfXp4/4YxLaFybi8QHoypV
	PKq0p53fLnzamggE3axe0DT5NA0nALlsY5zOynMXgGqnIOaxGZu3ESqy7R01Mm/osrBkDL0yoO6
	Ah2sLFRabtqkaQ2qDeIqSHejjuNK/fvrf3BF7aV+fCh+vohHsFjW5djhGym3qGHSTNVyM8KvPY=
X-Received: by 2002:a17:90b:1dcf:b0:3b3:bcc2:490 with SMTP id 98e67ed59e1d1-3b87f8e4a55mr1236706a91.1.1796804286247;
        Wed, 09 Dec 2026 00:18:06 -0800 (PST)
X-Received: by 2002:a17:90b:1dcf:b0:3b3:bcc2:490 with SMTP id 98e67ed59e1d1-3b87f8e4a55mr1236680a91.1.1796804285952;
        Wed, 09 Dec 2026 00:18:05 -0800 (PST)
Received: from localhost (2001-b011-2008-63d2-a828-5e5d-46ef-345b.dynamic-ip6.hinet.net. [2001:b011:2008:63d2:a828:5e5d:46ef:345b])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b87167ffc9sm1136614a91.1.2026.12.09.00.18.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 00:18:05 -0800 (PST)
Date: Wed, 9 Dec 2026 16:18:03 +0800
From: ChunAn Wu <an.wu@canonical.com>
To: "Ruinskiy, Dima" <dima.ruinskiy@intel.com>
Cc: pmenzel@molgen.mpg.de, anthony.l.nguyen@intel.com,
	przemyslaw.kitszel@intel.com, andrew+netdev@lunn.ch,
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
	pabeni@redhat.com, intel-wired-lan@lists.osuosl.org,
	netdev@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH iwl-net v2] e1000e: add Dell Pro 14 systems to disable K1
 list
Message-ID: <axkOu5fb0pSnve7K@an-XPS-15-9520>
References: <20261209011831.445883-1-an.wu@canonical.com>
 <772a18fb-ba5f-4929-bf30-29f1d15218bb@intel.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <772a18fb-ba5f-4929-bf30-29f1d15218bb@intel.com>

On Wed, Dec 09, 2026 at 09:50:32AM +0200, Ruinskiy, Dima wrote:
> On 09/12/2026 3:18, ChunAn Wu wrote:
> > On the Dell Pro 5 14 P514270 (Nova Lake, I219-LM [8086:57b9], BIOS
> > 0.1.23, kernel 7.3.0-9004-oem), the onboard Ethernet port does not get
> > an IPv4 address by DHCP when the cable is plugged in after the system
> > has booted. With the cable connected before boot, the port works. The
> > vendor reports this on every attempt.
> 
> Nova Lake issue was traced to wrong settings and should be taken care of
> through this 2-patch series (without needing to disable K1 completely):
> https://patchwork.ozlabs.org/project/intel-wired-lan/list/?series=535519
> 
> Could you verify whether the patch series resolves the issue on your system?
> 
> Thanks!
> --Dima
Hi Dima
    I will give it a try and get back to you ASAP.
Really appreciate.

BR
    An
