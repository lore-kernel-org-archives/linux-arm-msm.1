Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796525323;
	b=Yzdd1SBEmMmf1iZSkMdT2yK3gyojbuVtSn9w/hDAqKUyIwmJxkmX1083KcEuYeUXfn+Q
	 3CA1Y4AYE4EyZQi3MkB55ZNqJGeC6bg6Zt47fRxvcdzRtZ7zgnJ486TI7kbOQsZQuH7o2
	 EvcLgdt6QkBp8PUNd15aGrTVGCokezbYZoaoMh0j4NJTw0PUBNkwYVo4+uBz5KouRDWIl
	 J3QNvnI+Rwb5Y6nP1gpl/9LdmsHFu3PKcckfHcixMXkiESdZdMTg43t/q7bMAjDk7Ta8y
	 vr+sUZP+4uzYVnlWBsaUf3x64tlCn9tmWS8A0fIFCAvlDfqvRny4VGglxR5A5+75low==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796525323;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=f2bQIS3QukFugw5jyRb81MoYHGwOtAbxqilKTx6ZK9s=;
	b=zs/sUzzvauNzFzl1nWscQ+Gy5XEonwBx6ifjD17rojCf62ZTllhm9M3bgg+P52D7WJLB
	 5cTuupXyWQRdX6XGxSFnQQzV1Vdy9NwIcqXDMIcHgFLzIjeerz1fB6EwtAldvmie1weNL
	 aXBSWchlNzn3LSpnuOPbPPzf4XxT+iw3ekIzJOIVAJpBuF50xhaKu8CPeP6/nSodwS2Ta
	 6NjL2FF5mOzlDTZVgr3C2p2Vwo84WQ2T10h+KdJAgtzVI5e5HWONmHXJXOVU538dTfvbd
	 VyRBUzeHkSKcacPWqpgVkjoE8AMJIER2o86KENfiUvAhU77m66+zRk3a3oPOoPt9c3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O8gAxMVi;
	arc=none smtp.remote-ip=209.85.215.176
Received: from mail-pg1-f176.google.com (mail-pg1-f176.google.com [209.85.215.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 974EF606A32F
	for <linux-arm-msm@vger.kernel.org>; Sun,  6 Dec 2026 02:48:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 974EF606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O8gAxMVi
Received: by mail-pg1-f176.google.com with SMTP id 41be03b00d2f7-cdb2dfcca94so1038798a12.1
        for <linux-arm-msm@vger.kernel.org>; Sat, 05 Dec 2026 18:48:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796525323; x=1797130123; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=f2bQIS3QukFugw5jyRb81MoYHGwOtAbxqilKTx6ZK9s=;
        b=O8gAxMViVEWply6xdrzkN0VCzWevxMyAZNZXo4R1g+sme/g0wIYZtV/uUn+D/uVgmr
         dElCyzEvJoCSepJjwWagqDu9tHouWga/mNIPw3/8Dz4RsXw31LXEbAtccj+/LjJk06QR
         guleQHH6MSLJNfjCorbp4gu/+btnws7FsCk31KykngRToj9PH6liDQRYn+EqsuyvHn4e
         wY73m8MtZJrSSq8i2h8Q7y1GdK15RRiWzGSvfoGx/CWbPzLZRQlZZ8+QOoGWSUPhTfjq
         moZdzGuFh62s0dgM2ZcvKgl0H6yWuNj84aFy/oeTmNduR5End4xr+HvM64rQqChPUUsc
         gDYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796525323; x=1797130123;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=f2bQIS3QukFugw5jyRb81MoYHGwOtAbxqilKTx6ZK9s=;
        b=nOAjhFdmmPmB4hrOP070sHrpicJ27HXzmi6HGqChtjFgDo4j44va34FpSiT49cslxA
         eAzohVMw3MNxWZ9Z79Fzz+/KNzUEOtoUhBsqXnB8ctJ6rGkqVyuYaRAGGSzuPHu5DxZW
         logwq0shkH+7O0XaWmXdmQ4zMi9qdLhNDwvLTB9pUYEibYuWlV1C62jJOmC+V9uHxYVY
         oMyvzzpVpGEwRYZNFll0/cssf0cD1hSqBD8b7H8LQCccNN7mhKy3y31eUZ4XWnvdAo3j
         Z9UNM8aoCvOSfkkOaqAN/KGfWGgRnZHbiv1FidEPobKegCxe1vpt5Gl1hHO4Lp3CvxtG
         pwAw==
X-Forwarded-Encrypted: i=1; AL+hErFcaK+QmqhuMfbx8UiEB6iNdLrdNO9XwhsLahxN6eP27N0RBs6WnJ2VJh2ZWeTLNEHgmfKIfVR712IKRSJa@vger.kernel.org
X-Gm-Message-State: APuU4Z/P+Rld/dTN+YE7v5XESAVzSh0rMPrcsg1/jVIWYT0VaEkNlzlh
	yHL28e3FUQCprZglYPncUTFDWX6XjtM2KKxWZptYFA3jqf01DKBdj3IX
X-Gm-Gg: AZFdTZeQ8L7kTTobawHal+8v/RzHJfpvfBvMixLDAhRuIiMdECSiH1pZe17Bb7hcTjQ
	50SVAqBArex9dR6MNfH8EMs5cZ/8h7rEtaSMxBUUAwf5EZLdOskXn1//YZXl3o7KiHM5fdKbDgr
	qRGecRSoFku88bkXA/JDhuAYvSB8l5C0BSm3EhxQ8IljF1UmzzsnCk3LiTwq10ow6gqVFpXVSRc
	wSpO7qg3JQKxlnUIpWXAVEzOsCYttekS+Ry9pnH5iYytooS5zudZnFxZiQljrPQIAKRYD9TLhgX
	uwQLEIYDzbQmgbTMXrjY1N+OeNTC0nYXUH3utojpIF1+URz0Fhkgg6GORtr4sk1J0dKt0a0F25x
	NtElyWXSmcCk/0QplIvXEf0Iae+EVrNLo3MozJRjDsSd6I4epi2650xEWHT7JgMRfTxXJVXGtIF
	VLdQ/GNukR0XkJ6iXykCwnh4eJwAkstWH/wnxKM2VFkpZ2EuBssQXfsZ987skaq2BsalNdKDUIY
	uYTHJRSk7kNGp91Uk2w3M5E4OfLkLwrZpWutrol8l8TsYxpyBSJCRr7JRYqNAJsFI8CZLPls1pr
	Lptez/WK/jUZXoJhYhehq+tmKTqA/zD6g1yINhEii2LENaTuqjJSXvnpuncfij2ndO9heTqPCyq
	vMA==
X-Received: by 2002:a05:6a21:687:b0:3f8:87a0:9267 with SMTP id adf61e73a8af0-41562323f9amr6720550637.62.1796525322825;
        Sat, 05 Dec 2026 18:48:42 -0800 (PST)
Received: from LDYT9Q2G2M ([2a09:bac5:cad4:154b::21f:db])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce14ac081c7sm37523a12.29.2026.12.05.18.48.37
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 05 Dec 2026 18:48:41 -0800 (PST)
From: Zhiqi Zhang <zhiqizhangg@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	rafael@kernel.org,
	Mark Brown <broonie@kernel.org>,
	Srinivas Kandagatla <srini@kernel.org>
Cc: Danilo Krummrich <dakr@kernel.org>,
	Johan Hovold <johan@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	dri-devel@lists.freedesktop.org,
	driver-core@lists.linux.dev,
	linux-sound@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	Zhiqi Zhang <zhiqizhangg@gmail.com>
Subject: [PATCH v3 0/2] component: fix match add failure handling
Date: Sun,  6 Dec 2026 10:48:31 +0800
Message-ID: <20261206024833.37825-1-zhiqizhangg@gmail.com>
X-Mailer: git-send-email 2.54.0
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi,

v2 fixed component_match_add_release() allocation failures in individual
ASoC codec helpers. Review pointed out that the underlying problem is in
the component helper: component_match_add_release() has a void interface,
so callers that pass owned data through wrappers such as
drm_of_component_match_add() cannot reliably drop it on failure. The same
error state can later be passed to component_master_add_with_match(),
which dereferences match->num.

This v3 moves the match-data cleanup and ERR_PTR handling into the
component core. The wcd938x us/euro mux cleanup that was previously
bundled with the match allocation fix is kept as a separate patch with
its own Fixes tag.

Changes since v2:
- Replace the per-codec match allocation checks with one component core
  fix.
- Split the wcd938x mux cleanup into a separate patch.
- Route wcd938x_populate_dt_data() failures through mux deselect as well.

v2: https://lore.kernel.org/r/20261204125837.81419-1-zhiqizhangg@gmail.com

Zhiqi Zhang (2):
  component: release match data on add failure
  ASoC: codecs: wcd938x: deselect mux on probe failures

 drivers/base/component.c   | 17 ++++++++++++++++-
 sound/soc/codecs/wcd938x.c | 24 +++++++++++++++++-------
 2 files changed, 33 insertions(+), 8 deletions(-)

-- 
2.54.0 (Apple Git-157)

