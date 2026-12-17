Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797520456;
	b=kPdoQTnBvQOCA44fiZ6wI9I4VyOdTKGNutu4z6jdi2vBovs7Y8utwci5pZkLjB5svplg
	 Wcud8kSitdjbzyBo3o5t7PXk6NxAEiaE6c8yBdTU97Afm83nQYzCcbxHMWm6PvIdiUMSR
	 5r/6v6b+r2VXX+4iTl3QGksIHqWW05ukFwaPv5Pl2wTwPAwv3EXjuryCMoM1LM7OPyKtD
	 SPkuiqkctvPNlsRMFrLcvlfxLvrkjQ9JnPWi3x/UTC4w2Jgk+hYaaZt+Bm0CeGd9vCae9
	 tr0jgTRth4bTFdujqtROR6yERr3vhkJrnNDnBoJ2SFI8mijb2IkO9FtzZVz5NCHVGpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797520456;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=W6c1j2wxwE1DHh/nwoQ3s1qn+Js3sOxIa746SsSe6j8=;
	b=K+cDLh8uCwOdTWWyEzTGvLZ7PG1P/MxtdvbzW7/8S6DPW9GG4aQlyNjQCOzheRhFwk/0
	 1lxjTMqyedavpC2QupDrF/kAAqtfFc9Sr/kfMl7c5qd8EWN2cPZvQulG8YPWPBhm+HgUB
	 k2qYuqQPTAttA4gMI+ZtJcTKUG1hpnr61w9aaEqbclKGDyzEYcWMeATdvafVviuIsrMiv
	 e/Z3HKi4bFJ/FhLZOlcQ823SZWKMD17DdQisLDYlD0tRW9iX8MGXz3O1zCjQ2Wl4cs3sk
	 W7rr+VtrFi4kW3P23E1NaHJzTSacFonQ2WR1N3nSoaeSqrGXjTO0kyscfFB/ZlrypRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q+xa1bd9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86EBA606A32F
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 15:14:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q+xa1bd9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CB43F1F000D9;
	Thu, 17 Dec 2026 15:14:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797520456;
	bh=W6c1j2wxwE1DHh/nwoQ3s1qn+Js3sOxIa746SsSe6j8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Q+xa1bd94HrZYa8Q5lvI4ScQyJqjQmPoBCvtdhMjvYQ9cSC4OTYqsfa9FQUp8w2gU
	 wyY+Rzd+1IbCy29PC4EZSblnS5SunFzUvsPfaAIPNkm5YjwynedP+ZQj7rUT3Sy/La
	 3gfBd2SgkvyLOqa6ZTQIPFaiUjXSGqg0DtIy9z+0dMUfQWNKRbrDvcCP1r+CJeyjik
	 hgQi+babxDoBi5lBUaLg0hYAUCzdZJoznTawZG5JLOSsVwO+3zUivNrJI0TY3qjyF5
	 MNQpYMdyCus98xTuqwpDxdZ72qbeKAEsQMMZEWkC/Ko5dkQIK3JKG3Z0g9H8voP8vv
	 x+MaCUn95Mcag==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: James Hilliard <james.hilliard1@gmail.com>,
	Srinivas Kandagatla <srini@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3.y 3/3] nvmem: retain the provider node until device release
Date: Thu, 17 Dec 2026 10:14:12 -0500
Message-ID: <20261217151357.3072117-3-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217151357.3072117-1-sashal@kernel.org>
References: <2026121656-parish-knee-39c6@gregkh>
 <20261217151357.3072117-1-sashal@kernel.org>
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

From: James Hilliard <james.hilliard1@gmail.com>

[ Upstream commit 9ac1ad9f9554c88ddfddb29f268387a4314575f9 ]

An NVMEM device can outlive its provider after unregister. Take a
reference to the configured OF node, or reuse the provider device's node
when none is specified. Drop the reference in the device release path
so the node remains valid for the lifetime of the NVMEM device.

Fixes: 1333a6779501 ("nvmem: core: allow specifying of_node")
Cc: stable@vger.kernel.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
Signed-off-by: Srinivas Kandagatla <srini@kernel.org>
Link: https://patch.msgid.link/20261201232657.537736-4-srini@kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/nvmem/core.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/nvmem/core.c b/drivers/nvmem/core.c
index 15e664aa2a43b..60bbb059c0413 100644
--- a/drivers/nvmem/core.c
+++ b/drivers/nvmem/core.c
@@ -570,6 +570,7 @@ static void nvmem_release(struct device *dev)
 	gpiod_put(nvmem->wp_gpio);
 	nvmem_device_remove_all_cells(nvmem);
 	ida_free(&nvmem_ida, nvmem->id);
+	of_node_put(nvmem->dev.of_node);
 	cleanup_srcu_struct(&nvmem->srcu);
 	kfree(nvmem);
 }
@@ -975,9 +976,9 @@ struct nvmem_device *nvmem_register(const struct nvmem_config *config)
 	nvmem->keepout = config->keepout;
 	nvmem->nkeepout = config->nkeepout;
 	if (config->of_node)
-		nvmem->dev.of_node = config->of_node;
+		nvmem->dev.of_node = of_node_get(config->of_node);
 	else
-		nvmem->dev.of_node = config->dev->of_node;
+		device_set_of_node_from_dev(&nvmem->dev, config->dev);
 
 	switch (config->id) {
 	case NVMEM_DEVID_NONE:
-- 
2.53.0

