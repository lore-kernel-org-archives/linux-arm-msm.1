Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798896651;
	b=36OtxN5SJxS8nbkDMnKa2rC8NOLeb0VcR/H5mN2RV3yzW4Y1wdEeFpHU62TqK8+mfIlo
	 dXreudC7NjSSavI88/I1P4hFB+sTeVheUX3OGHS1x+M/nOT/QBp6wGWOGdh3kBAPQwGF8
	 3VSJJPF1x2x84o3Ga9ZXfzTVT7mUPVOX+uC3dnEQE6QHIiE2OmtIdmXXJbTnl5jLIjPUZ
	 qs8qKIcOqJQuvpAlxFwp5KHvc9LPj225BTSizOfYX6ZG9RxtVWkV/Q9wrKlWRFXeyAdr9
	 Vu0ckLn33Ce6/+Ljwa/mMlcZVbNlit098n6q1duR4mDBdyeDU8ZvgoTyx7GYYNgni8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798896651;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dOwRxwxkcj2+RDDNWZaNEC2dSWF/lmUHWFIJneVxIDk=;
	b=dsJMmhqjy3M6e5j6u9wgvMAf8BWF+x/ioWsPUs3K/lOvHJvux5/PyARPFCgNt2snT5b3
	 cSYZsEtpg5SR78uCqAWj4DVRQa7P5sL4fvnRKGyah6JMdtjEiWiNtrJDLE4mOzi0ODRwy
	 v5Y0Jw91iZ0rYAmhEdH4Rr7t1FDcNchsL4aPlh/NM/PfbYC7Q+vw97l/a5Cu1/dwZCIWl
	 NZy1/wABWtIM95ysYGHoNUiXrdz8QllC7nsAFjfpVCe4WH4UWBtbhqMgni5HEGct+QLI9
	 x7KDNP5Zd2rXeH9BFNTYZkIDOFqqQWpyKWrhE8SfddXJIUKEFRgE0MUHRGzaGxIyC+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X+32lfcV;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92134606A684
	for <linux-arm-msm@vger.kernel.org>; Sat,  2 Jan 2027 13:30:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92134606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X+32lfcV
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bf4c07bef1so9005285e9.3
        for <linux-arm-msm@vger.kernel.org>; Sat, 02 Jan 2027 05:30:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798896650; x=1799501450; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=dOwRxwxkcj2+RDDNWZaNEC2dSWF/lmUHWFIJneVxIDk=;
        b=X+32lfcVKCloGFmY08Wu99Sb1OaZXGlOm5bUi8hwufv+r3DeGIoL0n/rtpow+R1gs2
         iVHGvsZCLdEptwl6JSBHVAr+w61G+3jML7jqGSQPv0RhzV9WubXY50f5p8LDW6GZ04ro
         fwy+dEnts/PBIh9GqVmjCtfhfvtY44KUR9KG92JiDHJWcazhx4wbgDuQuab0zKJjChvu
         DRAxcHivN2NFx4PwQxcD5xVwe2ZPo80IZVeNsbycU1kcJnAtLKeegYukadjdveeaj4Nb
         UqLB2v8A8+d9DNcsosNNIhU/EGm/ldA5AqZ0EXwefbF9uzNV9xiZO2iezSuWNi8YQJDS
         Aq7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798896650; x=1799501450;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dOwRxwxkcj2+RDDNWZaNEC2dSWF/lmUHWFIJneVxIDk=;
        b=c2JdcxfFD7AULhCNukwEONBlDB2+j2O5YFrYblmS0YHfuhCsFYgr6G/Pl9jGIq8LX3
         1xcHu5ng522aYM+f1zaDAJ8dE1Pz8+WyqXHcaQ9a6VZhl1rSmGpQ/JdzqGlx4nOtPmgM
         Ow+gBqGMHvRv/1Ap80Xwylc8xEuC48St71kqDrl5L+ImFRhahPKzcsYhpXWiAlMAjGxd
         d+AgRyWmlSHqLEd+U7xOHL0nhw0/1cS9eY1Ah6KCsB5c7gvv1bBatBsMbIeeDP0+onJP
         Cy16YDwSU3buUd1F+H6DVjERDdBq8cVJPoQ3tcPGL7Fl/ixN4fOullB3svjrHOYnDGm6
         aFqw==
X-Forwarded-Encrypted: i=1; AL+hErHXxj9h26rDx9Bkv3fayjkskux913Q9jOU5MIXFrgO34UYpsRkm/SK8W27qTdpEuACMN1xHnZiy680w4E3h@vger.kernel.org
X-Gm-Message-State: AB4q+uHkuVeCfNAwt1xIZjr+NyhQYSGus5tq2WOwuwtXmaxaCQXliIVZ
	E5gKvKrIIv5jPkFH/8IvomWpXRihYrCG984XRFOL/ee31UhT90MZolI5
X-Gm-Gg: AZFdTZc0v6U2zITe3TDckVv7H1kIWU2EBKVPwDLETBWSruYus5PHpSOBiTtDcbgC/2B
	D167n/Ho6LpyCwpnSmdgTpwZl+d5ZqB+DwX6aXnWllQXV07xFarbA8qlg5VU6YCy+goiUAtwnFS
	WkF2DDjE+V5mpPpy9+81v3rto6+n+Wj6xLfn79dt1YANkclMFj422cMG65M6r0jfWsw4hA6YXzE
	XiyiEHlBitGuAmLtJzN+3QC3k8FERA+me6RxOj58MreTs6BtPohg9ZkJ7ElGK2HsxVU3fU8Ymy8
	ig3wpQnXvGrcy0jG4imySh3sMb87G7vLbXKn/GZeMIgVfevHZPAE4eX5KNlwhW/pxb/vue0aUCW
	WPzr9fVeD7NE6ZLLuxf5YU0sf2Dbl/cNehYul0uyBcvq0/4x/epVkFXZI/4d7jR3+PGSFxY1i8E
	8sY6+h/yUkK512eCB9OZuI8jNVDeiMomzeeY+gAU5QxlKkgXkJfk/jCP9f7S2KlbY+QytQWNqqt
	rLD4J9/Xo9bmWgFvyae5J78YZ+VniaY6LFy4l7A0GXBdpvKl7MIUsLp1LtnHkAU2rc+Kf6jlrM9
	8PqJqdqkB77XoTedauCZ1tzdN7YrQmMcHcuQeWIY36zV6fKg/bmFUQD/ySfQCrWnlA==
X-Received: by 2002:a05:600c:3509:b0:4bf:3937:a99 with SMTP id 5b1f17b1804b1-4bf39370d84mr268754545e9.11.1798896649724;
        Sat, 02 Jan 2027 05:30:49 -0800 (PST)
Received: from pipa ([109.166.136.56])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb7f9889fsm900657255e9.1.2027.01.02.05.30.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 05:30:49 -0800 (PST)
From: Illia Novikov <illania22@gmail.com>
To: Junjie Cao <junjie.cao@linux.dev>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Abel Vesa <abelvesa@kernel.org>,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Illia Novikov <illania22@gmail.com>
Subject: [PATCH v2 0/3] Add Xiaomi Pad 6 display panel support
Date: Sat,  2 Jan 2027 13:30:34 +0000
Message-ID: <20270102133037.6712-1-illania22@gmail.com>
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

Enable the Xiaomi Pad 6 (sm8250-xiaomi-pipa) display panel.

Patch 1 adds the xiaomi,pipa-nt36532 panel binding. Patch 2 adds support
for the Xiaomi Pad 6 panel to the existing Novatek NT36532 driver,
including its 120 Hz, 90 Hz and 60 Hz display modes. Patch 3 enables the
Pipa display nodes and describes the panel supplies, pinctrl and DSI
links.

Pipa uses the existing SM8250 dual-DSI path, with DSI1 clocked from the
DSI0 PHY PLLs via assigned-clock-parents.

Changes in v2:
- Fix the Pipa panel reset GPIO polarity and drop forced output levels
  from the panel pinctrl states.
- Use generic regulator node names for the panel fixed regulators.
- Program the 90 Hz panel registers during initialization and remove
  the panel enable callback, avoiding LPM DCS/PPS traffic while video
  mode is active.
- Determine the current refresh rate from the panel bridge encoder's
  CRTC state instead of storing a DRM connector pointer.
- Use raw register addresses for vendor-page writes in the Pipa init
  sequence.
- Set connector display_info before allocating modes.
- Make the CSOT mode table initializer a constant expression.

Based on earlier downstream Pipa display work by Luka Panio and Armandas
Kvietkus (rmux).

Illia Novikov (3):
  dt-bindings: display: panel: novatek,nt36532: Add Xiaomi Pad 6 panel
  drm/panel: novatek-nt36532: Add support for Xiaomi Pad 6 panel
  arm64: dts: qcom: sm8250-xiaomi-pipa: enable display

 .../display/panel/novatek,nt36532.yaml        |  16 +
 .../boot/dts/qcom/sm8250-xiaomi-pipa.dts      | 120 +++++
 drivers/gpu/drm/panel/panel-novatek-nt36532.c | 459 ++++++++++++++++--
 3 files changed, 563 insertions(+), 32 deletions(-)


base-commit: 7fb701e686ca2395cb196a473617499557d0e56c
-- 
2.98.0

