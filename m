Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798639470;
	b=qTCo8l7L9zJqqZmIynPdpYi3iBGd+WwDUXb+2HY+vhmtJvzQrY3Ejn0peba9iiy6d6fc
	 9xM5H6SqajuNctoJtAnlR5/WYxGa/Le8aQPj5MNjw9EXVnv94AvopDrU/SycRUk5LENOy
	 3VNpC8qICzqNp6RitXD0+G+7JbEVHPgMWB7H9wNb2GhXaPgmboR0nm4nlUH2QIxgNuRyk
	 KzX2gbV5dTjviptZzishUAylPgJD9iN3WLgiI5nEMkMPMBhp6YMqCnaeBk9RQ8ju0H1fQ
	 fdZbi4xUv+IUjq2Ee0eqr2TkDxgTvejKSvhmMLIHh5u0//rkI/ALA/R3b0VOtMKdlZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798639470;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vJJRBBtDoYz3TGtepudMyg2l9hMYEE0EAGZKt+w6Nko=;
	b=l89sjYFBLzCfmXyI9B/DIONlSOrJ3mkPLl9SEowiWFUna19iqK/KHiB4AWU/jf8nSDdA
	 A6PeMgXQZZ5oKRkoh3LZV3tR+WlQumSWNSHIZU1OpWqsSSaqx95PBXTA9pAC+76cODB0U
	 Wr5Jj5Gzl4x5stGOiajC7qME8zUW4hnQxerUQTTbyuul9/VquOs3SXMQWvfikWyugEMAt
	 3nAv6LpEnRWB7xeLoc18MuPvayqde9r406VD1OxOb6nPh8MUN05TkN2FCm1iiStlhBls6
	 QvY6rcA2AopnnXxbRH4v13yrum81oih4gspgVxrG4YnK/73X5/DIr4nuIP9sMPyU5cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Zjvag8Ku;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF81C606A689
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 14:04:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF81C606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Zjvag8Ku
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso44877695e9.2
        for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 06:04:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798639468; x=1799244268; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vJJRBBtDoYz3TGtepudMyg2l9hMYEE0EAGZKt+w6Nko=;
        b=Zjvag8KuczIo3NxdxpMlcNEFRsy/sFhPwT0bll8rLddTglpD1kSo452ZcKyjnAgZyt
         00le/dCaTDBkMZQrnQOfmuIYZvBr4OtgM0oAssCrtRaEa01wzgmsldrOP31AvbcMm34s
         O2GN0d7rfIXqj9AS9MmUYfGufvUzijjIh0m6tVVYVvieEyP2ZceHACYqq91fp9FZ0oAA
         rV7EzOZsMRtHBzSEtPwgravkTPYt1Izcd3CpEJTAaVVZsagrDgtlE6EOZsB5IbeFpGVJ
         CjPLu70Xp3SxRP6F4fUp3HPTcjY7PEJh0/oIsRZDl04kCWEf1gP2EYlWgQZExVpmwJTQ
         FaKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798639468; x=1799244268;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vJJRBBtDoYz3TGtepudMyg2l9hMYEE0EAGZKt+w6Nko=;
        b=P5ep7pf2Hmcsxj9HghOOXJKod3vLYuM+hTWA6k7EUBYZR54D2DJz404WC2IY5BvVq+
         /w9gWc2uxXRtMNUMZwqGZl1Sj1u3N71YrZ1oQB9JqNED9/uIb6TxRGcSrIdyecaec96/
         y+kYWTILxmgfumA6qapfmonk9RwW7vEKWVjUSgxgOBeisEKv+J/p/YOyHy02R+3choKo
         9TDbEjufHi2FtuOHCaGIo5B/u2GyV+1e2Cmr6TGIDT1kdPCk5upZfuEt7LpNVZsu0T9p
         l15x+Uemgso86wcUbUWvlwvf3I+lmkXY+GPON08MGbyEC6scCu+IGtnj16+JVRIOGMEb
         dMrQ==
X-Forwarded-Encrypted: i=1; AL+hErGeUATJFfdZbN6Dwn3GbEs7CAqyOH/c6MOAOiFnYOtkW4H1qC9T9wzHqMYPjp94JkarZKh8M/cMRnPOF5+P@vger.kernel.org
X-Gm-Message-State: AB4q+uF66pqlOWwSGDjCfTONnpMxsktFL1fvqqalXd3ocEfkbVKWWyba
	Cqbiz43KGCxlXl1fXgSvQj/cU5T1Taao0VdQ2i9I/oXTkWwJYjs7x/QR
X-Gm-Gg: AZFdTZfHdsqfGIu6z+tc1KCY+tzyIi+hV8kPqqPdktHhSZZPrmeAvz6QH4pC2jD0+ff
	/70/KBUBUR7qNuLa7KUegINWCdqxe9Bz4BemGxTvv/aRu1IO3834ad/zfp2y69LTiWsq4syLANa
	NYJIvar/ZRcgwXXpdOmHIrLi/Wa0tw3tGpTUN4O5tHjIQkhAXJeQeSa44i7vaxdQkm87rboqJI/
	w/6k/d/CeBfSsnOmHnDGkPdJBK/inD/pMO7FfgsamdPl5Isp6H+EyByR2+uwlTWVFChmF8Xal2u
	JPZ0mGgmFy/8Ddau66qbjlHn2Ta33IMHDTet4iMNkVThiD0pOa/6rdN3StkxlxIXCBWGiCTe2E5
	f/5spy0LvEftnCBH2kPKhzLQNBNUxL6zs9K6nrP73RwiyDu8NjmuOzoa4sqRQoPtk9X3GPzgQOq
	gfKYCC1FX+8hNAsiRKp10aacCduINmd8xGiUbXrMXJeMxK9WQ5MC3jSWVjTUiX1J8VMA1QtnIlU
	yHPlafbTqf8oTAcLnHjp0dGTE1CKgMOxSAIcMuDGMvLW/4Y1XANHDDB3Alfdt4Z64Skt2t0AmOZ
	wVSiqRdrdRqCunnQgnyM9GCAK41UjjDcu3iS4mcMDg==
X-Received: by 2002:a05:600c:1d97:b0:4bd:ae52:3308 with SMTP id 5b1f17b1804b1-4bdcf8d69edmr408194755e9.20.1798639468070;
        Wed, 30 Dec 2026 06:04:28 -0800 (PST)
Received: from pipa ([109.166.136.56])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda4aee05fsm598063475e9.4.2026.12.30.06.04.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 06:04:27 -0800 (PST)
From: Illia Novikov <illania22@gmail.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Arec Kao <arec.kao@intel.com>,
	Sakari Ailus <sakari.ailus@linux.intel.com>
Cc: Abel Vesa <abelvesa@kernel.org>,
	linux-media@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Illia Novikov <illania22@gmail.com>
Subject: [PATCH 0/3] media: ov13b10: Add DT support and enable on Xiaomi Pad 6
Date: Wed, 30 Dec 2026 14:04:04 +0000
Message-ID: <20261230140407.72041-1-illania22@gmail.com>
X-Mailer: git-send-email 2.98.0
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

This series adds DT bindings and OF match support for the OmniVision
OV13B10 sensor and enables it on the Xiaomi Pad 6 (sm8250-xiaomi-pipa).

Based on earlier downstream pipa DTS work by Armandas Kvietkus (rmux).
Tested on Xiaomi Pad 6.

Illia Novikov (3):
  media: dt-bindings: Add OmniVision OV13B10 sensor
  media: i2c: ov13b10: add OF match support
  arm64: dts: qcom: sm8250-xiaomi-pipa: add ov13b10 camera node

 .../bindings/media/i2c/ovti,ov13b10.yaml      | 125 ++++++++++++++++++
 .../boot/dts/qcom/sm8250-xiaomi-pipa.dts      |  86 +++++++++++-
 drivers/media/i2c/ov13b10.c                   |   9 ++
 3 files changed, 219 insertions(+), 1 deletion(-)
 create mode 100644 Documentation/devicetree/bindings/media/i2c/ovti,ov13b10.yaml

-- 
2.98.0

