Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797491925;
	b=ROtAA4DMNCDfd/vhLO91lYX8iehly6gATSi/i4Q4Q+loTsRPlyZG2MIgMCG+b41PeTY/
	 MS5+7ydJhEKt16in50Ic2nWJA2WcwxCwryGtES/pQRzPZuKI4W/x3naJ4vcfEJadXE8jT
	 mhGEdYbjVCknRqHHv70go564Wa0P6/msL1wAprVhxRy29ZuL/0scHa7A/VyXPrs+/+Ac2
	 rygwQvBNHh3YLDfP5CAda9vOsdtf3BjZ7h80wrnvEKhv90AYyHT4b3F1+E8k/0etNK9DC
	 oDc3nJq32Rfri5moJ9Gy1+AOE3tG1YteLYYgcRgdY22ZwZNhELPFhmr6whY9oVTSqxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797491925;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7bKaP8623olGT9kMHTD+lZjxC+QlHP7d0NVBTPumi3A=;
	b=erJWaeiWEZfPf9OhtLl6I+nMp08UB80dCnp9TDDohMIex8LUiUE84GK+bTb180YmjzjQ
	 sF4GitmJQRaxLOgjZS/kzHP15uc0w9nVV5b+mvv8uNVynklJGAfM6WjUJKdlNyeexlzDU
	 o5J4OFNaUnaffNTsoS7fs4MoFdZvxqrPt9lMeZGN84SH19FtMV37MaminTgQlH0vGJpze
	 UYqTyQwA+0UMzNKdhP0l3GZjH82+HVaOd5cIeEHyqkZISL+FV0ZxxCaNhO7AG6mP8NNB0
	 xb+SY2R0ItAUPI3MsCrSsOQKh8m/kLnyn96oPaXi3XyZ+frjsWTe6+zbIUYqFuVoLFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dH6nv5gB;
	arc=none smtp.remote-ip=209.85.219.49
Received: from mail-qv1-f49.google.com (mail-qv1-f49.google.com [209.85.219.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCBA7606A329
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 07:18:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCBA7606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dH6nv5gB
Received: by mail-qv1-f49.google.com with SMTP id 6a1803df08f44-921d59aa5d2so2296716d6.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 23:18:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797491923; x=1798096723; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7bKaP8623olGT9kMHTD+lZjxC+QlHP7d0NVBTPumi3A=;
        b=dH6nv5gBYN00fssmYJKhu+TevV4ZJ9MQiJhDrNFJI0Wgo8aN3c2W95OVba+t/UtVFa
         ElCUa5lCjsx34Qa4UnYDhVlvFdVkAXd6czWiWRzqZmrQ1pJNnjBWDJmu9+wbucB4KeTq
         a7/XJs06/e9L5O1zJzyd8BX8Zt1kVk7Wcl4/tkBH5Qan11piDDtZ5Qac61TpOCZcFmaT
         DEAESUzbTx+hTjvBL70UmH+dZpq0mpL/Gtt/aVTsr4MjWoT6vPxKqdA+2PHQ20MmUPZh
         +gK1C5ujj9SJil5JB5LyiV2zofmwTwyLjvKZGd/GAmfgfT7bW+j1bwXjyBhQqH2MyG8q
         veYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797491923; x=1798096723;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7bKaP8623olGT9kMHTD+lZjxC+QlHP7d0NVBTPumi3A=;
        b=frhfyq8UpkVEVuMTFCBBa1q/lh17yz8qK+SisFcyc/H3GxsR8H4XXBoU3zX0XB9Cps
         41qNzEbteNBmPDJjbwu/hBnpC4M9b+D8hS38Bfz2qh3ebPk+cyGdkPMHiR1l3nyg3W9e
         d0BMcvz1fh/NnkI7zxZJJ3AKU82AdaVX8uZM7AIfJaKHJ1RsAVLZ1RruirwkKoVbHP3z
         63RigC8LChB9rod47XjfTVMbE2VSG9oeG8e8ylo1RCVrPX985Ai9DSvSIPfIManUmyLk
         5GcprSmWBw+OHrxRQWdTBXiAVdveOer4xqULVlSRzXopcJiiu7dy04P3/o+YpD47pkNU
         DJgQ==
X-Forwarded-Encrypted: i=1; AL+hErHxglEgAuX9trSwJH3Mq5bpb+kFeAxWjxRtWE+i7u0KaTn/vJoXi4FKr4xAM8UBV4utXZ+UGL3ZfJGPn4ir@vger.kernel.org
X-Gm-Message-State: AB4q+uFFn0HiQTl1SoAselRtXW6qu5vkJ/GfsDf5SSIGk/4uRYlinBHT
	FMQ2HP59axOIZky0l1hXXBfo7GgtUasxcbayba0VP8I8pGWw5FimIO7s
X-Gm-Gg: AZFdTZd4bcWOKU9rilXnjsW0juMlQgwsay5HACs6r75zBkAZrNuUXRYzQnpGosEc8q7
	LQvkpy3CfOT3LXeBtoxsNbnelsbLWH56HmOqfgzvOLJfASCXqH/iVANwykVWFNlkHiJqnlsE8hh
	jlH8A/6Vd6o8E6hy6FjonZ3N9UEPYnc1fMxVkOBKpKrjBwZvyoxEqErW/qT+Z0RE3jF0OUXEzEI
	mO2+V0xcP3Ibq7vPBFGFCpW00bU+Se5qa0yv03NQUbwVlaTmNOl8zeTuR0PY64/CeFzJ/ucACeJ
	q7u8Kfz8aLpfHNdPngdiGJ6BlJR17tXD44P21KRU0hrjwnXGVL2MMvahhDaki7vVSoS5KWs7zvE
	Sz4ckiyn36R+OjqU3uOpGg4nG0v9z/2nhDKJ2+sGbMJ1eZFq1lk5hCrDSXzBtOFlvPQT/kkiyMl
	mCl+QBeplLJ/w2+2TJwd9W8sxxEVhdfhi83uimTheYVsyszvBWT9ndoGBMow77raJd0lQDTG6SU
	OhrskObQZGVkA0SCMmLbRZWo7809LlitMbkZe6NYBrHalUv2ThZ1crAH0EXmxp+V3+p7MWI6K3d
	1HPlgBn+aO99h3RWYXRLEfm7hNeO69uGdwgWCxtG6UdWtJiQYCHDO/BINT0ieyfLAhx15UBfSOd
	GWXFLx6E=
X-Received: by 2002:a05:6214:434a:b0:921:1e1e:6b35 with SMTP id 6a1803df08f44-924532ceeebmr17717216d6.4.1797491923496;
        Wed, 16 Dec 2026 23:18:43 -0800 (PST)
Received: from [127.0.0.1] ([135.136.37.44])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924357d38e0sm38094386d6.15.2026.12.16.23.18.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 23:18:43 -0800 (PST)
From: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Rob Clark <robin.clark@oss.qualcomm.com>,
	Abhinav Kumar <abhinav.kumar@linux.dev>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Yongxing Mou <yongxing.mou@oss.qualcomm.com>,
	dri-devel@lists.freedesktop.org,
	linux-usb@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	freedreno@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v8 0/9] drm: handle IRQ_HPD events correctly
Date: Thu, 17 Dec 2026 12:18:32 +0500
Message-ID: <20261217071832.28308-1-vladislav.poplavskiy2004@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261024-hpd-irq-events-v8-0-6ee949e7a384@oss.qualcomm.com>
References: <20261024-hpd-irq-events-v8-0-6ee949e7a384@oss.qualcomm.com>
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

I tested patches 1-7 on a Xiaomi Pad 6 (SM8250) running Linux 7.3.8,
together with Yongxing Mou's "drm/msm/dp: skip sink requests while
the mainlink clocks are off". DisplayPort goes through a USB-C hub.
The port is driven by TCPM and the typec DisplayPort altmode driver,
not pmic_glink.

The test was to pull the charger out of the hub. The hub dropped VBUS
and the tablet took over as source. Shortly after, the hub sent
Attention with IRQ_HPD, and msm_dp read a link status with clock
recovery and channel EQ lost.

Without the series, msm_dp only ran the plug path for a sink it
already had, and the monitor stayed black until a modeset. With
patches 1-7, msm_dp_irq_hpd_handle() retrained the link about two
seconds after VBUS dropped and the picture came back by itself,
3 of 3 times. Hotplugging the hub with the charger in it also worked.

Booting with the monitor attached also showed a picture (1 of 1).

Tested-by: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com> # 1-7, SM8250, TCPM DP altmode
