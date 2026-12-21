Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797816230;
	b=SUFA/+0WH8oZCZzpF8EjxEuGWDyoYU4u7wEnAWaR4EXXqghBf+CBs32DRiuszKN2Yk8j
	 PKvqURiNwb7orhqGOfdJw6/L0UIejN4HW0c1sm5/7LFSeElA9RV+Bb5R9GDw4MsRziTKx
	 r7CYt4KB2UbGgKLCSWXNWJ1rSDoRCTMyumPXhSsISDawHNNBlmmh9xAjVqO/j88E7JmnE
	 C0IvE0Bi5E5HgtfMpgLDn8KE39kUXwFhBySvpXgk8c8IJZp01mzXQQ/k9ZOfOB14ZBU1r
	 dBHaclC/oDSA3c032nw6Ut76rRiRoVOpBbcn68nFkMT1uyEufuxlMPoUMMO9hvk6dXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797816230;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=TBBdKvDa2uDmyRAxAXe5Hgjgl02642wGvVK2rfBRX/8=;
	b=fdASZEU9wpEo1lyDBFQrImvrPxptkYs9OAnvaDPU9sAyDUbFQUu7OOJAUb7+wuFYsuww
	 fjV7W0lKJDmPHNB46qAi9VW0ptwFdwzYqtYrIY9uRU+jLWbfDv2GaqEok9s3d1EryEkNi
	 fFLsJgO6LHrDiqiTvgOCFO1rF7eFj8v7nCyd5yEE6KXdcVFJNtngTlYKPgbeDRxnSCmmC
	 cIO1xDnj+A3XeQCEDOiwZtTTxbMHs/uQOP8IfA/NqHzyDklxEkp5ne0aNPMABJS4Z6YKF
	 EhloRXADSySX3YDcbdyDbNkjUJtbZu/KA8hXfyRqbP7Oxs1r0XQgHmM08ZaOly9V5pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eUYHxmg7;
	arc=none smtp.remote-ip=209.85.219.47
Received: from mail-qv1-f47.google.com (mail-qv1-f47.google.com [209.85.219.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DF62606A32F
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 01:23:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DF62606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eUYHxmg7
Received: by mail-qv1-f47.google.com with SMTP id 6a1803df08f44-924848d319bso7627626d6.3
        for <linux-arm-msm@vger.kernel.org>; Sun, 20 Dec 2026 17:23:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797816229; x=1798421029; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=TBBdKvDa2uDmyRAxAXe5Hgjgl02642wGvVK2rfBRX/8=;
        b=eUYHxmg7UbctxGMkxVeuYQmV1LYpl0sFueTFyKoPCZWvX4tXIAW+VoYnFoAheSRR39
         9SkrkeyahIYcZDGQ6cfPXG+7SNoM8liaJEMqEt8POol2qTmnCWlg6S/X0Na7MrWgugdG
         yNv7iBXrifcBD+X3IbeAO81xmoVHAQliYA6rsUgxixD12mhIE/OLLVKaxPUOlQOo1BVz
         h1E1ag8cL9Kh17ybvoDoiSqagH3E8IZ+QJPvBIQA32dIePg+XWHYse14LuxAvsAylr7y
         ydLQd7bYy6N/1iWV0H5tST9alhtZ0eB6p3wYrNMCbLHxIeBVcE78NTCjqL8NG0kIoe4e
         pk/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797816229; x=1798421029;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TBBdKvDa2uDmyRAxAXe5Hgjgl02642wGvVK2rfBRX/8=;
        b=iAamIj9vbuA+9ceXViqNSL8TfT9TnxuecnYbt36h92kLXDj4q3EHbnQAumgRc+06ir
         a9GjDlKJFHDeix1Gu3A4jPcq+/YlfhCKJd1TRVPjFIW70qb7+twz6BuiDFPWMCm6LSQn
         mpb/yXlFIMe8asuv2dXnMabglFeM8uOVZVJs2CYooW0jhfpixc0gJN41tsw9MCjPxVs4
         MKrXFKJE7EAAC3FKh8ok0tNHp6LQu97SsJ5XM9q1tAZz1H463BwiHgeTu7XNEF+i5Zxn
         uhIidnb9FVzv4ZllSHmSTw3HOU01Okb2KC/hdjvGDPnLqTb6hJmLrAINJ8TyfTbJFk0V
         O+TA==
X-Gm-Message-State: AB4q+uEY3z3PHWr8n5Q/ftGi9xoiBN9PPUeNdTP7g8sunF/lofhGJduX
	wxuHqB87UY8UguCo3fjVj7sg3rvxqE7pKgT+lVFVofh4o72RGAjqII3FP3tJ/A==
X-Gm-Gg: AZFdTZdzKz4g7MHSo69dx/7TV14RK36/FoUPeOG7oT8q3q5xMbut2py63705BpGITiu
	s/2RpZCJbNaBuE9UkiTCH1LRXEi+0V7ot8VBizWk+WsRIMNm2IE3qBPqq5AlaEAERO9+kw/GtuF
	04PfQyzyge9JRFqYQBtBXzAiciHinH+J87QJQc8k6PMAqhEYlj4W4ovcSFOvq6Aae/4plVcAaF1
	rsrV4aHj5onT1eEVTm8vPTbkB1AGpM6EXedNLvWHGMNNElSD0uAfc2clzJP6Omkcd8oZYWp5AXt
	X7S/GWBas8qSsnc0VEobFrlP9ZgmFCQl0iu9RcoFoTYmi2QTCuBy3ToFB89qy2czDSWnKBBASJv
	eO2YLQCkRjN7txJmAwps4vgAvj7Yf2U3G6JwQ1CCIipxvmW/vfyQDnNwVMS+E0hZPC6XqQ9K7Ng
	pPjZxWKX5hX9bdvqQnEqQK7aFS23Pe1CLAoSWsRM0KSw60sCWt8kNw/4V2V4KW22dmcMutgJnNP
	bvRNfI+ElUMHhxhdrLD2dB2xkYI8vJQGGou7b737GL6tm4UGwv+L6JJr5+zQUwR/drplLg/Mz5/
	ld+XCgXXljwQ2+dFpKDoHewDQwTSEzuX8mFQvsUNieCDoMN71TufG4a3XxAv4sqD/CkFvtk7AL5
	0qURVF+T91GjJIEArukr3dZx68oxSEQ==
X-Received: by 2002:a05:6214:1c46:b0:924:83bd:8754 with SMTP id 6a1803df08f44-92483bd884amr61750066d6.57.1797816229451;
        Sun, 20 Dec 2026 17:23:49 -0800 (PST)
Received: from LAPTOP-DPAKMOI4.it.purdue.edu (pal-210-106-74.itap.purdue.edu. [128.210.106.74])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246edc5b2bsm42546856d6.3.2026.12.20.17.23.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 17:23:49 -0800 (PST)
From: Yifei Gao <gyf161023@gmail.com>
To: Srinivas Kandagatla <srini@kernel.org>
Cc: linux-arm-msm@vger.kernel.org,
	linux-sound@vger.kernel.org,
	Yifei Gao <gyf161023@gmail.com>
Subject: [PATCH 0/5] slimbus: qcom-ngd-ctrl: Fix teardown and SSR/PDR races
Date: Mon, 21 Dec 2026 01:23:32 +0000
Message-ID: <20261221012340.24138-1-gyf161023@gmail.com>
X-Mailer: git-send-email 2.43.0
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

Patches 1-3 fix use-after-free of the NGD device on unbind and
remove: manual unbind, ngd_up_work and the interrupt. Patches 4-5
serialize SSR/PDR handling with runtime PM and system sleep. Patch 3
depends on patch 1.

Based on linux-next.

Found by static analysis and checked against the source. All patches
are compile-tested only.

  slimbus: qcom-ngd-ctrl: Prevent manual unbind of the NGD device
  slimbus: qcom-ngd-ctrl: Cancel ngd_up_work before removing the NGD
  slimbus: qcom-ngd-ctrl: Disable the interrupt before removing the NGD
  slimbus: qcom-ngd-ctrl: Serialize SSR/PDR down with runtime PM
  slimbus: qcom-ngd-ctrl: Serialize system sleep with SSR/PDR handling
