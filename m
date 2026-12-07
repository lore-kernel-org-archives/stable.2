Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796651207;
	b=5hjbtxQyyNis5h7AvWVpzrveBXlu316Wq7Cqkjc0M6ABunPQwGRoxkDIy5JtLXJBv0xX
	 h7UuYXDrW/3ZCJuQYlByF/m+Rvr+I7d392dZSOfx8JCPA3/YGGVY3yICoZ21iRIBP0Nmc
	 W6wkFVox+KdwTa/HzN5gxao29UEvwgMcgp7qK0ihHVn2CcOHWtPeTimIZoSvUWWCtioPx
	 3xieVunu/mGrMx7LP6IPLbMTrt3SfET8+sCwQOiSqS1/O3z4zG/BJwm8YojxcEIr0bwqj
	 QcJMfr6g36V3v26UoB/H0vQSGZcGRAe41+7OUUxb2E8VxEKMbO7iSZKKmf2k9+l0CEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796651207;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:Date:From:To:Message-Id:Subject:Content-Type:
	 Content-Transfer-Encoding;
	bh=sU9iHZpI+Vg1keqnqUSE/Lfw1CT3igKMpdHu36gOSvs=;
	b=QpN0uSNP9y0JecEdwQkOWX6QvML2kMaagxf/lsuXvqYDB7lEFxzBZkvT7XpDIB1NGE+C
	 y4snG9N5js4NujXpumkpfN9gT94eZOFslfmfm8XdACBaTfJTmtrH4/7aChgymBY8eayLg
	 NxkwpMN4CCGuVTV3WgxVo/9OR4fbQy9sJGWKlky1ZHg4mW5GuF94A2I2SeQil8MT7IHSy
	 v8P/QfdqjdZCVkF9a3+pRf3LqIVaTA6K98pl3hs+XO1URC4MGV//aMIcHlxrwREtONM1m
	 fAOtlptIXve+15/SqHIqWdF/cN/KNnDDPN6uzVHPBa96Te8K1XGP2xyHcVvmLdDTHZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QQe+yEiK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 393FE606A31D
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 13:46:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QQe+yEiK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B89561F0093B
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 13:46:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796651207;
	bh=sU9iHZpI+Vg1keqnqUSE/Lfw1CT3igKMpdHu36gOSvs=;
	h=Date:From:To:Subject;
	b=QQe+yEiKTZvp1pMquPVFe3vdIyiG8JMrj+BfWdcXHrQ6p6UlvXQNBFHWs1Ipv1UGD
	 1fkk466G1IWHesv1HzV/DOHUGwXGDcun3R+BpUbKk3bhBknwBt4WXSGHWOa/iKyD0u
	 uFGNEY7Twuw/k2XnG7jHoM3LtU3nmmDI+SGNy87cHBHzTCrk+CUWLMJ75vEd5fFwx3
	 7POUSSL4a5lpleRW3v2AJf1aQ4skICeb4zERiDP2XDXJNvTXD/RRRzHtWApBuKu3cn
	 IOR4jqRYwyt0sD9xPsPnEErPRuFOPaotfATwyk7QUk5d/lAdRoZlHkFwFXRVbTlHvG
	 h4ELyAShrWltg==
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfauth.ams.internal (Postfix) with ESMTP id 269A91980047
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 08:46:45 -0500 (EST)
Received: from ams-imap-11 ([10.64.2.31])
  by ams-compute-02.internal (MEProxy); Mon, 07 Dec 2026 08:46:45 -0500
X-ME-Sender: <xms:xLgWaxLn5ACsYKk7hl7R3fV_SKzNkrIAU6Z5QT1P7GrI_GrUs4TLPQ>
    <xme:xLgWa39iN4WpNCLmvxeQoJljNlYt1QtwSx20qYn9ZFKmsKk-1s4yPxY5acnhdkpZC
    Sew6uSD287SppUgjjX2yHLuMMLc8qAx0QlvnVqm0tJm71nRMES3Zrdq>
X-ME-Proxy-Cause: dmFkZTGBRY03BsX/ZB6k07QIFFMDG0sE7mf6FFWPSPkywGbPJe71INI4F59tfwj0pgCB18
    x+c1E/q07VgIFmLWsf0TQ+R+6goHVtmNuDO+jIc+heLi0zPQo6eJSVmquyCvtZjDDzXxXi
    2jfZZb27WROs/n7V1TILigNmqJqAZ3kPCE56qViCrS4T5u6c+wlHkUh8hQ3tyMfQrRgiEA
    RoM6fDH9/nfALCxrQRHbqsyaUod4SZG09/teRHJU4HLYRpNCIK/paEWQhgOWJw7tB9NWeF
    HAKsRr+3ZiBXPWNNh1HO+uOrwK8Pw4vNjhd4xwP9okjJromfkxCSYN7fb6GidCerqy0Qh3
    HyStDgPvXLx6F6V8ElFRXWOKdjB+n4YGTZUQK/syV7FFXKSnFZfak1lrpTkt0ybJe2U734
    nU6BE/jen+LG5acmtyrxV3m7x0f88FWhFAxjjsFJSkQwmAMaO2yrEqAVERYDnxvIYLr4q8
    Ow5GUG2IbfG+30Jk99OxouRVq7+ADvvzhPSwt2pD1oSLpNg6vRisVuejQq7J+CJNkJa/An
    WATWlv9v26OaiTuIYLtr6Nbh02Oc8J5rDq/FhfkjKX02Fq2Sz8cmeCkGWiPde1ExNcHeBA
    N9XxNhebmSqV2NebuI689lBLYx5YS2l+xED91OHxqzdtNF2+ams5tGrXvgfw
X-ME-Proxy: <xmx:xbgWa3bFy6tiWHxiNZAzOz1inxnT-DlY5mGhdRxWCDuXPjz3vCMmYA>
    <xmx:xbgWa2WYaP5oczxntuonWG4Jg5Z3nhZ9-qRZ07LrjBHS4uHDp3LC2w>
    <xmx:xbgWa22WtP_WdphzNJjunq4XIzzUJGU_T5kwD59HLK3w_ELX65qK1Q>
    <xmx:xbgWa1bnMBNyKUTs-Dc_D4-P2YEsgVnAJ-vT-8bHDezo08nVHGn1CQ>
    <xmx:xbgWaxrN8AGi_LUldAAKJ5lL8c2cerEExlKJx287qwRF5juA-1CKkO6E>
Feedback-ID: ice86485a:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 1E961F80093; Mon,  7 Dec 2026 08:46:44 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Mon, 07 Dec 2026 14:46:23 +0100
From: "Ard Biesheuvel" <ardb@kernel.org>
To: stable@vger.kernel.org
Message-Id: <8d53eecb-7ca4-45e5-aa7b-9a9c5d4e3cd8@app.fastmail.com>
Subject: missing backports for 6.12.y
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

The following patches were backported all the way back to 5.10.y but were
omitted from 6.12.y inadvertently. Please add them there as well.

aaf3ed0f4629 efi/libstub: Don't replace an existing LINUX_EFI_MEMRESERVE table
4c86b5f3fa78 efi/libstub: arm64: Don't use the platform register x18

Thanks,
-- 
Ard.
