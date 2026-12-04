Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796399814;
	b=dfnAje6XAT/E9SLWbCywyXyqbXsWS0fEa1ubrPsrHjUg9VPOMLUZrJistDmW9OSnoG+L
	 7wbxhtt6bYlEehHHiGc7kJjwtDT7sgPNTxu+SLzFaS/jGWkZWSFvNDjdvwP8WszYC8xj4
	 h79eO3qpR3n7xAbtjz6wEyiQ7gG6yGrjzPftqAUx3NDTVdpTZjkaW28xgcjd7iEMBkDq7
	 SFSYTXvDRO1U74Wevk1yG1A+Ld0EUlozZ42rYSp0ql3m5lYxCwEfd3xlzzqkaIMQ0Vi5Z
	 hRNh+EA9QxE431HdGBkoNdxo5RXwt71e5VmQjdIfnZewf8b3STyRqWnai/mGVduMniw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796399814;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=Lb7KGKLERTTpMvxb6WYzGnvRRZGecJDwb6fS8JVyn2o=;
	b=YzmI8sCalHWRZmlmarkHZ6c1upn0Twcj8fi6crC25QunHEcIvoGODRgYKrWGDDMt3LZT
	 rHYHUJlc3vuGe19Y6bBP0aGdivOZ9bzSw+nf8PP6qO/njKU+7ju2LBkS0mCHiLDi4fnhp
	 g0qw55purAwo4/fJQndoxCbPcp83GLznmVbMwGSh8eFTDtq0uKMRUag4TWxwenP89qZMh
	 GQvm1+QhO85A/VF0QdzLcg/V22f3nQf6jG8LgLWXAbKP58aG76QtU2dU5ZfRYy9KilCMU
	 UM8nxJ9bavqc4013W+msv60QKczU7qVwDx9xJRmfK8PowVMObEnqo7On/TZNtOLaHYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jZKO8eEG;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13AB6606A322
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 15:56:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13AB6606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jZKO8eEG
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4a32576da88so669735f8f.3
        for <stable@vger.kernel.org>; Fri, 04 Dec 2026 07:56:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796399812; x=1797004612; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Lb7KGKLERTTpMvxb6WYzGnvRRZGecJDwb6fS8JVyn2o=;
        b=jZKO8eEGRJof/o0sltf7PvlYkyyoW42tzBcYxcNOUpV9ZENLT5tocMoa0EGfWl7SJ2
         v+/CqYhJ1HWq2EcoM/Xiobz8v26b9wcZvqOmoyrGTGrsbVxBX+uNY/enB8T8kbN9HV2i
         x6M/TGSaajtkLe6HtEozJiPsiv+q/GqyfE2ssW+tMm1fuWdLRCB0M/pt/bDXzgWH3/ZX
         gNso2x9A7YKyDMfYg4TxaBNqICrT1iD/vmdEGKUSHqAX0G6cr8Z/ABorqpU5b8+H7V+L
         NM5El6BWBNLmZrujC60suWJLqYek2azLYxsECnz4u4oIXOnR9Nl9h/uB40on5//jtY7z
         zaGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796399812; x=1797004612;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Lb7KGKLERTTpMvxb6WYzGnvRRZGecJDwb6fS8JVyn2o=;
        b=WL5caSSHLm4tBF6Yw03pyePvlDIDKEAThbTigHTb8RrfpJTzcagIw72uhwqdmGH8bm
         42JelngDrSQ+gmi2nHVY+FP0MvdKf8zOtwJhpjs4aKVogYZelaS0AqFUZlI3yO+HVr/e
         M8CDuCfNmyOUTBhW8oLMdGP+3IM4e+7T6cD/g2LOOrcY2BRqWFLSuNO6d2FX+TH3HvXW
         HV/umdFY1s6TbEll0doraS+C76Ew83qqtvABldMZihURtF1LyAZfDpFz54YPZhxP/bif
         P1N9zBol5FkTmsl/nVw8xCAPLWBnzTe5Im5Xtd/V5s96ZraJ1ZfxJ3AOetPv2N6h5pAq
         T1zQ==
X-Gm-Message-State: APuU4Z9mgzQDckpVfftokk8FIsr+HEE96kqp7u0SxdPzWpBaZ1neORX5
	mGX7rJSuTqvRsQBZ+pn1dqZ6JBlSKqe5clh62kZpg3OSLryFYL+ApWjQjhI3hPuH
X-Gm-Gg: AZFdTZdXSXbU0ovnkM+gW5St7PZ/Tf8fFQf4+eXW7hoqRCSrP0MiEMeeLbDJGiZEx2C
	AvUSWDxJgAy2L7kr8oQFrSVIQf+LmZrjKww4NxuQjHRqa9qbhNB8k7nwrT838La2kn53aqftsA2
	4LLbJT78RbjLrnECL3zOx5vjqeqGttxg+jyJtzgJIRMBPvJDHFtlWnpVPWTK+MgAUlxe1TT0s6I
	kUrsQf/SEGNlvsnESI7JtPtoYZicL7ekAOWpOS8S2BE4FEVElZmthZs3kglYpOYolLULomuIub1
	nWP6B5RrJTR78K+GTsH9gxXiSl1VgZUZ0yiSrYPkTfAvKq9nflFgE84pT6KvHHiQ1DWlnvtVF6r
	fmvgDtWSgRyCCFwfCN74Arv8Gz2eRScBx/0tpZt6EAr1qltVw3KoaW2+EcFK+a2B5yJftY4PNTe
	J3sCR1LkDcY1QPWeEGo0IE28sGAyZNJThu2awEkBd5ZFN51EfFJP7i422bBpVBHkt9PybOA1HGi
	RMoPLOt3UBkq0Z2P4H90DkDEXxtvaetQOvhNE/Q2D7dp6pVrNj1aaHrF270Iwv7O4dFOWoIILwr
	Kfe+YgzCjqbRRhzQXNjSR3emw1JS5Uk=
X-Received: by 2002:a05:600c:628b:b0:4bb:6651:9eda with SMTP id 5b1f17b1804b1-4bbeb8dc311mr45267355e9.14.1796399812410;
        Fri, 04 Dec 2026 07:56:52 -0800 (PST)
Received: from CachyOS ([176.88.127.1])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbeb6fb7casm39621055e9.4.2026.12.04.07.56.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 07:56:52 -0800 (PST)
From: =?UTF-8?q?Asaf=20Nuri=20Bertizlio=C4=9Flu?= <asafbertizlioglu@gmail.com>
To: stable@vger.kernel.org
Cc: gregkh@linuxfoundation.org,
	patches@lists.linux.dev,
	linux@roeck-us.net,
	ricardo.neri-calderon@linux.intel.com,
	sashal@kernel.org
Subject: Re: [PATCH 6.6 0287/1167] hwmon: (coretemp) Return -ENODATA for invalid temperature readings
Date: Fri,  4 Dec 2026 18:56:33 +0300
Message-ID: <20261204155635.67418-1-asafbertizlioglu@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100709.518512509@linuxfoundation.org>
References: <20261204100709.518512509@linuxfoundation.org>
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

On Fri, Dec 04, 2026 at 06:55:14PM +0900, Greg Kroah-Hartman wrote:
> [ sashal: Kept this tree's existing msr/jiffies code (rdmsr_on_cpu with eax, get_jiffies_64, 0x7f mask, core_data lookup) and applied the valid-bit and -ENODATA changes on top, plus a doc context adjustment. ]

I compared this with upstream f63aaa529cbc and with coretemp.c in
linux-6.6.y. The valid-bit check and the -ENODATA return match upstream.
init_temp_data() sets last_updated so that the first read always reads
the MSR, so the zeroed temp_valid is never returned. show_temp() is the
only reader of tdata->temp.

Reviewed-by: Asaf Nuri Bertizlioğlu <asafbertizlioglu@gmail.com>
