Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796496724;
	b=0NasS4i5YsBa2ctufIjMHw2BMde4e2lLIyUeYefYsugr394ZgOg4e96a94EBk5o0Y4Je
	 mTPn9TZvgrWFFOefVKS9xrjWlzhcyG/MZv5YpagZbjaI7tugh88Ks1Ap83fCZXNuB6+Fy
	 9T70YrtiRmDJ5yYNiSAWc4yChi7yJFnLqilu1Gb6tQm2tkOwYJEyyK2skoxT5lpAihoPU
	 hnWGmcgRoAnZwp+vu56pKrNYqca9QXbLRH8sKRwxKuwxwiiQE+uzpv6e4eRpVu6OBQ73x
	 4GyJs4ICIUCz6cJuQPAS3kh+GaWX5pQT30az0SbOS3FdgzydPKJeMEUJ5RFKXEuomUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796496724;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:Mime-Version:X-Mailer:Message-ID:
	 Subject:From:To:Cc:Content-Type;
	bh=uF5WXYq6trjiqp1TO78m+66qsI6z0lahr5324zT/jik=;
	b=x5Esms+AwLpZQvUtE/DkigVcGIpNuJkL5cQsdWQprEeqAAYbd+GfcoGFECi7HNcOr28L
	 QkCS1nHx94IY942RveX4rb/+RY29sR8M05QD3sVev+wY3S+MFNqpFO2Z5qoQFYJlYsjWx
	 pEdhjSJgdY/yMiam3mKD5IxStjxX2M5sVqWGE6BUU/lRS3PKWRgJJR2GDQ71gfL+kDccj
	 NDR7yH9m3Jmisu4RelLVJ8TB+MZj1yfxjpo6cVwiSQd7bzKLTlwBCmMSGs98j5LTXb+rR
	 4dhLcTsaXAv/zjJkYQYU9OKCP1Q5Nh/pG/pxu2trajPjkVCe6zJt7CivpF8Noqw0tNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--zhenwenliang.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=REEWDI96;
	arc=none smtp.remote-ip=209.85.161.72
Received: from mail-oo1-f72.google.com (mail-oo1-f72.google.com [209.85.161.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB08B606A686
	for <stable@vger.kernel.org>; Sat,  5 Dec 2026 18:52:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB08B606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--zhenwenliang.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=REEWDI96
Received: by mail-oo1-f72.google.com with SMTP id 006d021491bc7-71ae9b6983eso2499845eaf.1
        for <stable@vger.kernel.org>; Sat, 05 Dec 2026 10:52:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796496723; x=1797101523; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uF5WXYq6trjiqp1TO78m+66qsI6z0lahr5324zT/jik=;
        b=REEWDI96kxjJ55DXhs1TxeUxQQTptEXaA8VIDR3xsTNfCKjiVxEREZgzwzl2JkkGGO
         XAfbS6CaaFU246aPufn1Xu0QCZwCLeu+tua+fUIqv9fVp16i1/oWxZLVi40BIygYPay2
         84lP4Q9fxsx+K6h1EbUXn1AAcrEl/LqSGVyCZ3c5NDt0FCS66yf0FtvB/8c+ZaMX2/SE
         mdkOi723tZsvwC8dV/bzAnWgKUBSReKnpfJVaM08gXex9WCtA13Qj6irKqcEt+gET9OO
         qtE84yIEvS7vBIKDgnabHPa7HEsYi+x23uBVd2pkeAriTK6AVcTjdnaAv62F0We+W44O
         x6nA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796496723; x=1797101523;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uF5WXYq6trjiqp1TO78m+66qsI6z0lahr5324zT/jik=;
        b=PTQWGjaqlewV/piwKLvMQR89n11EkTK2WV4icH105ny0Q57EsPs1OqfH6qG1TCTfiL
         RL64zDj5vTvXVjzqnImy4D5KLTpVx9yZy75P0d0jVNJ+pXCOLele45EtG27iHeyQMmPa
         vPov5FAkzzrvWBALU6TYxxEviKRwGRAh0EpdQ5VwdyFYKuQJpf1hQuvH0sbRlGsGWhkT
         PYFm7A7HQ9XKwOLmaV86g5z12qyoMx7dHeGvvUgqGzbboKXmcfFmisebIn922KPq4Ys8
         74w9PFmvJInMU0gNJqv3XO/E0lg6XWfrCcm8pUgcJf1IF2gM+qYvxNxITesMi0JqTav0
         WYtw==
X-Gm-Message-State: APuU4Z/P6gYEsQ0dNfyhBzkN6LoxkTcW/GuQWsYdPDYQ3Gh10axp3tr5
	MseJc9omH83lonFWREn6NGwChlf4q6XF2MZQo85M539l2fzrrjdS82RKVi7ihOol+BmIM0XDg1e
	TNefCztx7VbDgEOR48fhmaTbLNO1KWnyCRWx6VBqfvYPWv6qYjZi1uO7hGeEK94zRwJ9xmb9PfN
	ckWzneTObbKDbFm8H9hFAGFhHmXUZjMYLXxabQqi21EuP6pxe7VGIRZUIo2dzznaRu1fjx
X-Received: from jagv8.prod.google.com ([2002:a05:6638:88c8:b0:622:aa5b:328d])
 (user=zhenwenliang job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:a70b:10b0:703:4766:16c with SMTP id 006d021491bc7-71bf1ad7213mr3645335eaf.1.1796496722562;
 Sat, 05 Dec 2026 10:52:02 -0800 (PST)
Date: Sat,  5 Dec 2026 18:52:01 +0000
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261205185201.683134-1-zhenwenliang@google.com>
Subject: Request to backport 1b934cad5c0e ("btrfs: fix barrier usage in
 btrfs_record_root_in_trans()") to 6.18.y
From: Zhenwen Liang <zhenwenliang@google.com>
To: stable@vger.kernel.org
Cc: Filipe Manana <fdmanana@suse.com>, David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>, 
	linux-btrfs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

Please consider backporting this upstream commit to 6.18.y:

  1b934cad5c0e ("btrfs: fix barrier usage in btrfs_record_root_in_trans()")

It fixes the order of the reader's checks in
btrfs_record_root_in_trans(): the reader can see
BTRFS_ROOT_IN_TRANS_SETUP clear before it reads the root's last_trans,
and then return without waiting for the writer to finish the root
setup (btrfs_init_reloc_root()). 6.18.66 does not have the commit, and
it applies cleanly.

The issue was found in 6.18.y with the help of a formal analysis tool we
are developing that uses AI assistance; I have reviewed the analysis.

Thanks,
Zhenwen
