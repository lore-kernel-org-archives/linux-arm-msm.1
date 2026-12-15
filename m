Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797335913;
	b=je+5T6o39G1UMDvUchrxhiGqIJOkH+cD5QalG4RcSmk2QeuquFEiRsRT+zons1bSYwja
	 mmUee0+T/gXATInC1QciLuqx9dwFMgkBGhGTrRJH6YbDurjN/wothuSwLwdINtiF3phnr
	 052N2lggfn3z1O7hSQgciHt+leqOiPGb6njqiRDlPzv0W3TKk1wG/Jsm2IaINd1wqALYW
	 P2z12+VwcwonXWY7AoqQTlmXmnL9OoUp1FUgMS5snZ0rPjXqQ3GcCvPR8xQR6XqCSfSht
	 zu4O2jF87ldZcxmx6yxAEAzSH7J+Kpd4G3+Aa0CdvCzfefK/K/STAac5a7uw4Liemtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797335913;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6cwMN4J9p7Mxf1kNolODb/NP5/r5F7Vm09KHp6stJtI=;
	b=DEf5qXhZnCyAbEI31oAk0QIkhceNKi20OLr21AbvEk4N7A0I7ubf0oGzGqLYeAqLmfNC
	 kbxS3lq+M0ZN4E+GLl6NZo116aOHaN0zHtBtDkDDiJmQTsY1+oKUYVDf51Ma085B6Y8xz
	 yBVjRWZ6gBtYmHkPHrUt6vJBe8Td5SfDL2p15yqD1Qitg/XqWmDwaNKB9/c6HrOdvdw/8
	 NcMpO1Hy90KOdAPVykCfQCZXJTjaQmNFVvCG3yIFgGzYIG1mB5NDt+A+VFdRxH0wJkEHt
	 PHtWm8+aie2HHo9QDp4V1lSbUCRzJu3taFzSMtcESaizy7bVd7soPlgpePOfv6oiVJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=mswin.me;
	spf=none smtp.mailfrom=mswin.me;
	dkim=pass header.d=mswin-me.20260707.gappssmtp.com header.i=@mswin-me.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=G75h4ICf;
	arc=none smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 577E5606A33C
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 11:58:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 577E5606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=mswin.me
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mswin.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mswin-me.20260707.gappssmtp.com header.i=@mswin-me.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=G75h4ICf
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c52748f6330so103063966b.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 03:58:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mswin-me.20260707.gappssmtp.com; s=20260707; t=1797335912; x=1797940712; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6cwMN4J9p7Mxf1kNolODb/NP5/r5F7Vm09KHp6stJtI=;
        b=G75h4ICfJCkn5aYTyYiyiNsKclL1wH0F8b7nlxDse7pliYNP33KxyCC155sEd9Emk8
         sb5uF3pEfFJ94xi891aocaQp2KiRqXwOnkHcJ9jna/jrZXQRAiYQdk8YtCt5YvPTnLct
         2TJZeY+04gjG69VLITIVUha8SOTA2xy6bPnmlC6Vp9JrgwDx0am3hp4rYWFg6jvIK94n
         c3N4Pt7qdBOcdnIpa/F30w/nk4kw2d3dUrfqcXvuPMYrnCwvuRxxKZ0Efpj01RpS4ng2
         B/u5cyJYh+ZbPnw+vm/vO5xqsB41RVQKq7Ie9qYX1XBWXaEQWI9p/EWxe9KXar/TJ44E
         mlog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797335912; x=1797940712;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6cwMN4J9p7Mxf1kNolODb/NP5/r5F7Vm09KHp6stJtI=;
        b=rE2VvubnVhAQP92j960ELiK68bvHcNBLSBTjeQ2FxPTsvDLCTBMRwjU87++deaBn0z
         GcpQIihw8s0PE7VqmIbAB2yvMcbGL2G9F6Y7xA1SvwsD/k1KpJ1yt/D+TK1IN2S9jL7V
         x5deGXHzXbzm2oNNWBM7gE0XVop+KQCZDGv7wvC7btsEX1cD4rfCnFo+5f88Mmv2YXee
         RpVTGCryf5fEiYBa67rFKF0eMJpPqB9dAhBe2+QAcKNzbC4c5d/Gg+AyqqLXIVUHwpB2
         X/NzXRhjj231b0JDYgYlv6kIIFbmQ2zx8jcyjHz0a6MZ/B7jepkZIqLsNXpOw/Hn802L
         8hPg==
X-Forwarded-Encrypted: i=1; AL+hErHWIm5hgPyThLSf6ZZPTUN3+8XPbAVbpSKuKrjMUQGC4i6s5R7Y6TuwGrtycitBhmYW61JGbD7IvpBUFz5y@vger.kernel.org
X-Gm-Message-State: APuU4Z8WUy4ppKsy/SRDPhH2ASWjaravV9wKg5+75Gw0+dBYpZHZigle
	0qRxUCqZTBtEMJbDDTesMqvWeqW1NvZ6OA0MGbOVFHJCJhwj6dnmSpWUeOYNWJbMwyQ=
X-Gm-Gg: AZFdTZcSFYXrSXRiFSEKThHbT5gqt6biXMGXGaZFM2ObDJSRPM6osHfFlh3rZb015wg
	n67NPP1jgVVP+5Js6OALj5zn2odXXnIr+V//OMg29OcCVhTWw5U7b0RdT28uZJe470u2qO2Pbva
	wScN64KokuO1VfucDVM8f2evsBbchdT9e2t2c9s5HSecUR1bmxm4FV06WiSbIm5rZPcSXwDacu2
	ODiDKwqjyMipltiFgQNnIip7LwKJaicG2gm/3EcxcUdNWGt+PXWCmmgX4A6ELjgcjWYyqGoXHO+
	LMsIMPda95KfJZ6CFl4yLm3KdFnxLRXEioh7JiXWNYYpkycjcN4aJWH+aeq/1mD+09fsuF0w0We
	yU8MvS7GeELJ7pP1hsOoVe0FKldsvnj9pCpiJjB/m8O1jOWdgw/g1f22TZXo/RsZFoEE4pJh60l
	holx4W4BfVvVgA2ohw4l5lOSYwgjUzCd5Yt6zGsEjmsTp1Wlh1xg6rVGZ2Xh7w9xBPctMR4AvD2
	GNsdACjT72Jc0hjzxOIXNQ15EKsN+QdB8Kd/jwLa8lfr3pwBe5M7Nzcu4MUdFXOg8+mMUw/6qkR
	/JAvrKBV7B6SvzQS
X-Received: by 2002:a17:907:940a:b0:c55:92a2:9136 with SMTP id a640c23a62f3a-c55f398184dmr544526266b.37.1797335911103;
        Tue, 15 Dec 2026 03:58:31 -0800 (PST)
Received: from zephyr.guest.lc ([169.40.129.30])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56578932e8sm50511666b.64.2026.12.15.03.58.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 03:58:30 -0800 (PST)
From: Roman Linev <admin@mswin.me>
To: andersson@kernel.org,
	konradybcio@kernel.org
Cc: abelvesa@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	lumag@kernel.org,
	jonathan@marek.ca,
	freedreno@lists.freedesktop.org,
	robin.clark@oss.qualcomm.com,
	dri-devel@lists.freedesktop.org,
	abhinav.kumar@linux.dev,
	jesszhan0024@gmail.com,
	sean@poorly.run,
	marijn.suijten@somainline.org,
	maarten.lankhorst@linux.intel.com,
	mripard@kernel.org,
	tzimmermann@suse.de,
	airlied@gmail.com,
	simona@ffwll.ch
Subject: [PATCH v2 0/2] arm64: dts: qcom: sc8180x: Correct the DSI PHY revision
Date: Tue, 15 Dec 2026 14:58:25 +0300
Message-ID: <20261215115827.1302369-1-admin@mswin.me>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213102549.870390-1-admin@mswin.me>
References: <20261213102549.870390-1-admin@mswin.me>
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

On the Huawei MateBook E Go 2022 LTE, both DSI hosts bound but the
panel displayed noise. Selecting the v4.0 PHY configuration restored
readable 1600x2560 scanout at 60 Hz. A probe-time PLL warning remained.

The generic PHY binding already covers this configuration, but the
SC8180X MDSS binding restricts both PHYs to the v4.1 compatible.
Patch 1 updates that binding and its example while keeping the old
value as deprecated. Patch 2 switches both PHY nodes to v4.0 without
enabling them. Can both patches go through the Qualcomm tree after
DT and display review?

The visual comparison used local overlays on Ubuntu mainline v7.4-rc3.
A separate RAM boot on linux-qclaptops b46f2b89ca3d used patch 2
unchanged, with both board PHY overrides removed. The live DT showed
the v4.0 compatible on both PHYs. DRM reported DSI-1 connected and
enabled with an active 1600x2560 mode at 60 Hz. This second run had
no independent visual check.

Host checks covered the binding and the Primus and Flex 5G DTBs.
Neither board enables these DSI paths.

An OpenAI coding assistant compared the sources and hardware records,
prepared these changes and messages, and ran the host checks and
the automated RAM boot.

Changes in v2:
- Reword the DTS commit message to lead with the PHY revision.
- Move both AI disclosures below the commit message separators.
- No changes to either diff.

Link to v1: https://lore.kernel.org/r/20261213102549.870390-1-admin@mswin.me

base-commit: 457855803966543b2fa0d6407e87df50820ec572
