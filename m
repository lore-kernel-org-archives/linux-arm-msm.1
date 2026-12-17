Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797500866;
	b=J0Tw3RyluzXLJSdkRhAE8Dqgmrh/xZi5cJZ4sn88F7Wx6axjUJ/vtg+BKncQFSvZCX58
	 D9AR9i6df/SOHKrB2DQt2Kmk3ssFV3BPv4Rx4kD97jY+2lgKuI5JmNNKFKV1xUDeV2Qb5
	 WcGrqh4vLyf0HcFHh9lJ3ahJ3HCci6k1bQxG9ggt0dqS3Tr+aSFCx1U4sYxS6tBOiJIV6
	 H5EDXx4AOHNqB0nSegQHoA5i0AsASvW3ohKl/eBvAlxvjTx0g+WwEH5ekIR8UfvLr2wo+
	 IIVWUD6m6dBGX6rqoPOMxT361SdvNRTTV4AUpWA4kNDg5ZS2KiKUqRn6NalpX4AEDkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797500866;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=u6t5h/2IZ1+IXNOpCBuiEyAg5tzmTyvZv4xgs19gDzw=;
	b=3Rn24pLkm3DLzDiVQ6wb4lW7VNhWes4Zkjea+6uE8FsYtpH5mWScgJpnxBbhVQoRLOS1
	 8FhzHCEM0oShefGXMvUlKiBH9IlbBtgvkVt/nWxUXoYcLuEGlj29m/nnfOPwT9DrSJ56X
	 a7RZvlznfrMFKiS7yfxHNYv2UECOSyPgpA4aaoeWek4edBJoYPVaexeSR53qSoO1f2b7s
	 fxsHNnna8rWo84rjIR7HW6hgjF7W9RsUSZWd2SgKdkpnEC+OYb+HI3wP5NKpvPHeXzb3C
	 KGSPD2ponwFMEZ1/SDPkrGSymJu65T85554XRUAxLfRWO4LMLXPbmk8n2J+oSd8cI/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wgz+sUmf;
	arc=none smtp.remote-ip=209.85.167.49
Received: from mail-lf1-f49.google.com (mail-lf1-f49.google.com [209.85.167.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B77EF606A329
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 09:47:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B77EF606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wgz+sUmf
Received: by mail-lf1-f49.google.com with SMTP id 2adb3069b0e04-5c37939f91fso422503e87.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 01:47:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797500864; x=1798105664; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=u6t5h/2IZ1+IXNOpCBuiEyAg5tzmTyvZv4xgs19gDzw=;
        b=Wgz+sUmfBtrXO0G9j3AC8aT3gZZpzO+sbhgFipAhTfnFe6EfPOTKZRDHUgZ4Y1Uo0t
         Gy87WEksiyOfYN4EvYwgj9jv1Y23e99wK5XU8eYkSrxAKA+Ucw1XXZfrpgiAl1BX2o/S
         Cg4QhrdTC3wRj2hFPyZz3JT3JavZkFb0QHkprs8XLE8haxwoBs8IosznO+nfe809uFYb
         s1OO2phCHGK59TrnSJrfMaNROtQURo8FFloFvqMBktpa2A9OH1ZNwsiq1achReAeIQxJ
         zioznFh/Vp2Tb2/ZmG3Df6aG82PoGI4fNd/g0ZRH1M72olR1rXAIHeT31YCJPXsTjxZb
         9N3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797500864; x=1798105664;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=u6t5h/2IZ1+IXNOpCBuiEyAg5tzmTyvZv4xgs19gDzw=;
        b=RX3iOMSl/oGTA/AOeLZ4cshSw3IkfbJZQwSxLx7IFHFdFNEfi9mFnpr+T5VuUis6h0
         UHCRJiIkifdSlLnszpcRvkISU5Uf2wdItjgiCZ3xIJibjtWT9ReCPzAgrLalXM/vYKop
         7J5CLbcXiPkiITswS3A3fVCTvBY41DppfS4e4QZL6aONPC1X1lip40echaO1rsrgLvY/
         DWbCdcqM7X/3iJV7LzlIFay36jxyL7/Sp21/C6wov5nyg+sYY25jzXlz5+7kX+Yy8tZA
         /nudMFBZuh6RoU/1KFzYAyRBFMPDR/cQdCU9mxFH1FhFc0QZigo07dIyCWWhLVEZ2vz2
         fLCg==
X-Forwarded-Encrypted: i=1; AL+hErGA6rCuMunTSB/puPqfqi1fRCpsURAUVjNh6FQ3q1tc9uFjrSUA4VHCZkwTfLqaQZl8AIUL7SHFsVo909g3@vger.kernel.org
X-Gm-Message-State: AB4q+uGg3A2Xx59TAx4+mTnF5GgoRzn5RF2fwvLeEzEp8VQPfHPCGG2J
	tl4oKgzMmlZ7ZEoZzAdpCMao5SJEXCHEnWDr/RHL5rWoK9Odz+2WDn8m
X-Gm-Gg: AZFdTZcNSq/jGVNNdVnh+/2d3LSepk/Vvvdt7eXZpSQjWs9rTdSxmEd8tK4iAVokoOq
	8KHhFK4fduTKo8s6EsP3Vt+DzNA+jIHc6vG0mG5VOhYmOoaZiTyeTk0EckuSilIqLAQnHHKDWkB
	bilxkilxlqp7WxGyYSbEwAi+I3r8qG5r4Ikd4wobOz1Tjw5eODzWeYRe+neUJA4zo6RGys6ZnaN
	18pYIhI3Gg5KyVyrXOeCy4KM8nE9rBLGV+AnDqHbR9AWwlOgDPgHzYMKzqaoxXZBqEsnF924q/L
	GLd9OejKCkOsy3H87c700n648wMuCgJnzux1UO6iH6B0xnb2HWp+QVrV50WrNAOPMC8rI3gvN6F
	TIKTyiy4GRdNqSFVIitQq5H4NPJ1N/xuhSIn/pgWWz6pJ4QhMPkzprni5lGxjIyhQ2wkZ8hCfpc
	IDaeVcX57BeNRyI89GhlGif+e66/PYKtkjf8p4NF2letc9tBA/OzzYrrKQFfY84yQGsSK1xiD8g
	bgaWs5FgN83zJQalUObEvvukv8bsKSlSycuhJF+UNkkhNb3zap3IMTJh0LeZIysU2TxhPw46TAB
	c/Gj8zM/1I6Sjf0S3PMUOqeXxr0qGoHoT4KO+8XfjB/gLcvgz1iNW1nydhlzK/JOPlarx42MEZH
	z7l2Gy3BBxdeJRfNwsGqhBFu6jb96rp9FNRW2ZDkDQ4Dm/XG/FIZ06S5Hfgmk5ssRGc33RKUjUM
	86+rD6lduY/+oIKhTzMAMyopd/VmQthMpddjE1SaUd1xTr6szUjPQM+2AMgIY9IrnTwah08Xn2+
	w==
X-Received: by 2002:a05:6512:b93:b0:5c3:a79a:5067 with SMTP id 2adb3069b0e04-5c55558ffc6mr570008e87.30.1797500863547;
        Thu, 17 Dec 2026 01:47:43 -0800 (PST)
Received: from kompukter-Systems ([193.25.177.41])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043d4e3sm1667068e87.75.2026.12.17.01.47.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 01:47:41 -0800 (PST)
From: Andrey Derkach <gabin278@gmail.com>
To: Srinivas Kandagatla <srini@kernel.org>
Cc: Richard Acayan <mailingradian@gmail.com>,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: nvmem: qfprom: reading the nvmem file resets SDM670
Date: Thu, 17 Dec 2026 11:47:32 +0200
Message-ID: <20261217094732.924772-1-gabin278@gmail.com>
X-Mailer: git-send-email 2.53.0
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

Hi Srini,

On SDM670, reading the whole qfprom nvmem file resets the device. The
file (/sys/bus/nvmem/devices/qfprom0/nvmem) is mode 0444, so any user
can do it. qfprom.c has no keepout regions for qcom,sdm670-qfprom, so
the read reaches protected fuse rows, the access aborts in
qfprom_reg_read(), and the SoC resets.

Seen on a Xiaomi Mi 9 SE (SDM712, which uses the SDM670 compatible) on
a 7.3.7-based kernel. nvmem for-next (63b268a54b72) has no SDM670
keepout data either.

  Internal error: synchronous external abort: 0000000096000010 [#1] SMP
  pc : qfprom_reg_read+0x3c/0x68
  lr : nvmem_reg_read+0xac/0x160
  Call trace:
   qfprom_reg_read+0x3c/0x68 (P)
   bin_attr_nvmem_read+0x70/0x94
   sysfs_kf_bin_read+0x88/0xb0
   kernfs_fop_read_iter+0xcc/0x188
   vfs_read+0x1f8/0x2b0

The protected ranges, measured on that device (offsets in the nvmem
file):

  0x000-0x11f  always
  0x180-0x187  early in boot only: reads 17 and 20 s after boot reset
               the SoC, reads after 150 s are fine
  0x328-0x5ff  always

The rest (0x120-0x17f, 0x188-0x327, 0x600-0xfff) reads fine, both after
boot and in a tight loop from 16 to 40 s after boot, which covers the
modem start. Each boundary was checked from both sides, and the
boundaries match the fuse region table in the device's TrustZone image.

With keepouts for those three ranges, as SC7180, SC7280 and SM8350
have, the whole file reads fine here: 4096 bytes, the keepouts read as
zeros, the gpu-speed-bin and hstx-trim cells are unchanged, and the
boot-time loop runs without a fault. I'm happy to test a patch.

Richard, could you check whether the Pixel 3a has the same map? SDM845
may have the same problem, but I have no device to check it on.

Thanks,
Andrey
