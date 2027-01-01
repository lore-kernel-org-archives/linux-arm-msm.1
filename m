Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798828972;
	b=EnVZyJXgB8LiB1LOra93JziQzv1oNGtBjJLUBBts9FmEw6T2ixSUmpTSrWOHxqkno5xn
	 ZQiQUzr6GX8/5jUIOjs1QOmo+bWa6A5nE0D3Cfm0JEwDhJWaPLGCjncAFSE+Hk9WHMbnT
	 OSxr2G+ycOcTlAMtZ/MuswMSSAI8zp+HwWmrRzRTu0d4199NwMy7U2kvCmex24sPhLwb/
	 xpAoxWfrj/3TC06P/GEe3jlYOBOyBuxqlgpkvoIsLXHAsrDcOG9upvz+kDDBBGbfFe76U
	 qTPKi+RIcoSlpzePDkBSPsGtBTnbNMsZQAr4O1OU5iWNJNOM6auPyQ6rEFB1A63oEaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798828972;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=C6zA2QjcsVWn9eMYhz4jPyaI78OcVPboci4g3jn8Wvw=;
	b=vd6/+GvqJfFD5Mp/np9XW7jcf/vwKX9hNpvcO1hsn0Wbfv/s54KGoEBeHdn/AbEM+ICv
	 Hzs2hKCA/daZru3NkWFqYgunuChMyKXJ0maKIh0Jrhr79c/sv3b+fZkaz9zz7WjhPFvhW
	 o3RTrE6EIkAL47e5w2j7EU4d13kepllrFy3qiQXl6Ark+KFoUjzcC90jw5lbzjy9oygzH
	 2Yig+0Nt7RiPINlqiMl4qddV7qX6HUfDC8OvyRMKKoOYvBLVhW+GG0uLD7gQ+AuCrsQ61
	 XDibFICHc9kRwKUxq3Sqg6NHerc5SLS3ahFn5RrVKMrfYKHgShaf+RcVoRhO1TCEKug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VcnJMQwx;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB05B606A683
	for <linux-arm-msm@vger.kernel.org>; Fri,  1 Jan 2027 18:42:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB05B606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VcnJMQwx
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so45553545e9.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 01 Jan 2027 10:42:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798828970; x=1799433770; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=C6zA2QjcsVWn9eMYhz4jPyaI78OcVPboci4g3jn8Wvw=;
        b=VcnJMQwxQ45nnt7rnWIi6dDQeS5949cU4PDeq8ijN21ZAvPyqKVsBJ3tCSb0OGtE9H
         mPeQLoltBJcY2lLkIREqKK1kwhFucZ2+J+MxlEWs5E2lj0d8rwYSitTX5bm2g4r/Qys6
         KmXT1w+Z+xqOslZx/r5m4NLj8g5jJvntL28kgrPd8BN1RRVcXV3uQQenxitbNLS2KC0w
         3NfIrOE0YY8mnDd3+ojZMv/vQS5G3V3+H/3RVh9rpEEtzWXT6OOw2tyAy9aBZukOyx60
         /V0fXPVEDivRVIgb+fhDoGJwAQr0b6Y3DSk1e9miOzRW8lJ6NkBKuZIGPuBxaC8HBiN7
         lA5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798828970; x=1799433770;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C6zA2QjcsVWn9eMYhz4jPyaI78OcVPboci4g3jn8Wvw=;
        b=uMJrt2h7D5W9pbNXo/cWlVGVZwpVvqQwQzktM3IG2Qej69a8YIapZEsuslJ8XRhIYL
         8UwAsV8pzxS2HMF2clrOa8E/ghRxQzR/6VEaL8dtUnP1O2wsp6r/yCS0U9bLOdwCCnEc
         +V/hIpszlhcUnv4sk3fMHwlClSI77NS40R4wNZCw4xf9O9v0q5hDdWyuwc2IKNLzbXN2
         ekO5VRfk0EbYyK2liwhQYtzlEooj5wjzKSO5h5d+EXFYGv4od/jGNXRTtJtDJWiAIGf8
         173BxQSVSzsJ58DFSdIM7rYjx+VHqJuKKOSpbDGAckjvUmPfOq9XkpV6W3DSxi3PD8sO
         8Tvw==
X-Forwarded-Encrypted: i=1; AL+hErFJ5Rv6JalmyeakSSPSLwHWB/e3uKYI2zclKoSzWYMP4jYaiu6iioxloChRbKnq/XY7ld7EjPOoOFZ8O+73@vger.kernel.org
X-Gm-Message-State: AB4q+uGR0kVV3ZpOuUbtBu+Wj3iMiXkR5h5kMYdtGial1OoTZKQrhWQS
	YKrwe+KCgrwGta5QI8VR8XxJTJ/wHecuzw4Qnc6PyonH521zlWUDByc=
X-Gm-Gg: AZFdTZc15F+TZ7D6Age+CWGYM4yyckRM4Cvx2/N/OrNCaoLmAxNUKgthHdK+wU1loij
	BwJOhSGx2A9pJqQ1Zpvtpga3XgeYahkb40h4jem6sOTING+byw6wVuc174qa7SG/6MS0ORilbZV
	sCuvaAAjJJkVcMHL0t1WMNEIqCYEHsRX9sr65D4/7qaAx0A+QcwHKMv7iZC9VdUb1Jxm8uuUHzk
	KR9WlbhUjMQf+HH9J1fNGsH3w2PJCXECmPirBWmeIYfE4o+qL2Hpc5GX5WEqIUCDETwG3OOst+q
	R8pXD318H+9esmxschY15b07cjDEQO9KK6BGw6dJQMCb5KCsmHonyEpq+x1blZc2F/QYkTCzxhN
	i2wv4fHr80JYLnU5z9U+gmlQl5Zyr96FA2SW5r0OWhfUP0SQdU4gG6nvJEM9/nEiUzEFa3L73d4
	BQTVwzx+3EZHQA4pTozdDS+UKsw7pOWdSqeE56DYVQWUNqnXrVduwnQaPIF/etAHxH3s+CGFQa6
	yn+ubmEV33AJW8mlDYIUwxbgnO6ZCCphIFbtHqpSnw1NzjgfyEuHkOOHFfYB52c4hKIIBwJqddJ
	pCsdavGSeZ1O7zccmzZxjlCG6Ky3wlnlNqi57R+NPQy0kJnKlTd/OO1K3/kVcUpnbs3i4YKXYgx
	BtC3xxIwt5TvvESyI2g==
X-Received: by 2002:a05:600c:3042:b0:4bd:9cbc:bd0 with SMTP id 5b1f17b1804b1-4bdcf8b0c09mr328779085e9.19.1798828969846;
        Fri, 01 Jan 2027 10:42:49 -0800 (PST)
Received: from book4-edge.fritz.box ([185.217.229.208])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f96d9sm1331873765e9.8.2027.01.01.10.42.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 10:42:49 -0800 (PST)
From: Nicola Nicodemo <nicola084@gmail.com>
To: Srinivas Kandagatla <srini@kernel.org>,
	Vinod Koul <vkoul@kernel.org>,
	Bard Liao <yung-chuan.liao@linux.intel.com>
Cc: Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
	linux-sound@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	Nicola Nicodemo <nicola084@gmail.com>
Subject: [PATCH 0/2] soundwire: qcom: quiesce IRQs on remove and defer slave status handling
Date: Fri,  1 Jan 2027 19:42:37 +0100
Message-ID: <20270101184239.41819-1-nicola084@gmail.com>
X-Mailer: git-send-email 2.56.1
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

This two-patch series fixes two remaining races in drivers/soundwire/qcom.c
observed on a Samsung Galaxy Book4 Edge 14" (X1E80100, four WSA8835 speaker
amplifiers and a WCD9380 headset codec):

1) Quiesce controller IRQs before sdw_bus_master_delete() in
   qcom_swrm_remove() and qcom_swrm_probe()'s err_master_add path, so
   qcom_swrm_irq_handler() cannot re-enumerate and call sdw_slave_add()
   (-EEXIST) while the bus is being torn down.

2) Defer sdw_handle_slave_status() to a dedicated status_work work_struct
   (as cadence_master and amd_manager do) to avoid runtime-PM
   self-deadlocks when a peripheral raises SDW_SLAVE_ALERT from either
   swrm_runtime_resume() or the threaded IRQ handler concurrently with
   swrm_runtime_suspend().  This series reuses mainline's ctrl->intr_lock
   introduced in commit 145d6af78660.

Intentionally omitted to avoid duplicating merged or already-posted work:
- IRQF_TRIGGER_RISING -> DT trigger fix (already posted by Marek Szyprowski
  and Birk Skyum on linux-sound).
- Runtime PM / hclk balance in qcom_swrm_remove(), clk_prepare_enable()
  check, intr_lock serialization, and offset2 guard (already merged in
  mainline 7.5-rc1: 666034b20ec2, 3a872d6a6e6c, 145d6af78660, 03f82dc5f175).

Thanks,
Nicola Nicodemo


base-commit: 4282ca8931bb8199f569bb2bb46752b22b6b31f4
