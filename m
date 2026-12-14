Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797242563;
	b=Gtr2XzG5HlnJGiDrMIw4Mf4V5gEUeO39Orks4Af6KKFp0bwBWOiT3FQS9/wzGMO58VWd
	 wsZPq/xDt0ygN7Feo6uiv1MP/8pGkb7xHjlkW8K7PtOpOaus9sNis0TXAWeKkcXpuU0p5
	 3OGpLAHoOpplhP6KQAl0lupoMgeSF5KgeqfT5zLWGTla48tvsB9UXitVHdxFxrVmjUf3m
	 KoFGKDIRMZa8aihhwC3IRKosaJV4bhYYm57iM8HxvNWS6MOuA5PKAl4yYC7AXOzdqzmp4
	 G+5scZz6Wek7mRwj6FgMF4GFqNM5iOYDn7LhaJfQdQ6Zs9XGMlBDhyPCexVZ3FwQmig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797242563;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QkGJO+kgqaCulrnXtUJH9iL49QSQWCoACVPD9LkI2pI=;
	b=QNfRFbM71ZCtORd9hFFSQN+PKB1Ihjk8ajXQKYsHZM8FRzf8x8LZ5lFhfyFLM0pWfVQU
	 XZuhH/peeWLNnncNGKDguHz2BbX/AWB5O0gz9si5W3idzTRH/II9UWLLLPgQs+jYEOBDu
	 qMfJcR3UsdBqpWGX1GPiCMja6mqUGpNS170oZ9drVD3jFfkUKE+7Ld2lg+15g/NNFeKwz
	 6bLpPUcDNJjxSJWGDtTruSy7uE+FWGPZuSVTV8PXjNkNLXvhAEddtT0vhtohGmLQT3t9b
	 1/NedYjFgo4Kstl+YSd8/q6w1hF8YJBFb0cuKJ43y7h+oCALDW+sODO/cuV5d8AqBug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BG9yskXO;
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66CB2606A327
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 10:02:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66CB2606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BG9yskXO
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1a2af4c8d00so50912c88.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 02:02:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797242561; x=1797847361; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=QkGJO+kgqaCulrnXtUJH9iL49QSQWCoACVPD9LkI2pI=;
        b=BG9yskXOYNCNwJAcWt/HT9lKvo3egEalz3GbWlYSmXL5HW6o90sy+B97yd1qXWfLaT
         /4X2WCKvjNeKiyc2WNdJEs1zhYGU47SfdHMMB16AL0T3TPhW+EO8uCMgmUBL0VkK3VWd
         OsKf/XC4Vr/e0LUTZSghthoWHn2ZiT78cQve27qZZGAoDRVW4amwj7M7OHqDlSxw4Ndp
         QaGtUMwDkYYEbiTiTquVGke7G8ok3sQrh6/ggopt8AHAMgKS6xsAtU2UYwTbIhMZRAQ0
         Z+yHtgeOgGIxbkVACypSNvU4OEVGFkQ4kPVVHgmIqNIbwTgTewHA78lA0Amo+rgHcB5q
         35Hw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797242561; x=1797847361;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QkGJO+kgqaCulrnXtUJH9iL49QSQWCoACVPD9LkI2pI=;
        b=iGXC0eBG2icDUPpAW8XYs16WeOF6cC+MDeWEHsuUyRG7jmh3iBvyVRLub2DcGEaxQU
         vE3O6d0qMiw6Ppn6BZyRAULpOiS0tiTIkpYAZjhKzNbiAHXivj4WM9aF6cayu+OQuDX7
         hofE5OvxAKd6hq8WgG9MXlWgkZeaBktvsI2JCNR11ImQT2+19QWZUHK0V9gNH7NMSn7S
         pXAmalsO28y/laiqP1WtlwCX/QNLlelcPsOSFIsxZ6XxBi2Zkk1gClmkATikyBhblI4x
         h3z9YkrwKQr8QncRk1DkwXhEmvYlovh6IvislJhHiPTqssQB1R8QOZlGf3NHzAa8pDtk
         NPzg==
X-Gm-Message-State: AB4q+uFad1UeOWOLnV8K7Bq3J2C140fa5+lztbFIGoQWPTSPG/4zEdUR
	Mi94woEq3PDi53apwXa9882oXbKT0nCmiUJIbSEmDeUgOewnZrqfA3FAtS8omw==
X-Gm-Gg: AZFdTZcPaY3gfP03eeVWR4T6i74MICM/5x6OxtpSnNJQvB28nVkgC1XBu0uZC6wfL7a
	VlVFLw30Nmw9wR+8ToX6xIIKlPQvTjjRQbfc0vWYMmn3V0p3Q6TciLTlhuxir/oE92DlRWbct5n
	tCLmeaUJgzOI+KWw/xtBV9MHiH4Qbrk1g4TAcqZe406qQImxSwnKxpcB9e9Yawp3+71FRehd3A1
	OVBKZvAX274xOuY8o2MwCtG+uNgQMAMYetLzwPJsSj95Z/YYbu/D06XNkVWcj+32Kpu77DhHBmA
	cQzOJoB8PJ3PWDb33QSEgWAXKhy42RHBJ29ujuuTkTzCEBUgEV8OKbITI9biHtD5JNwiTNEYjZR
	2EFsMlZffRTligIc9gYZHsxlNWb4/EfT+iIw7y7J04tXHNARQuaOUzlZNaABvxiRJk8+1/dE1MX
	uC1NgjA6qqsBieDHuDdOg/34cbFOVBZ4/e6jTgA6+qvvSHYCam77KBZhk5Y+ha/t4iiBe3lGwj6
	6tvK9pS4SgiftcWh0Tp0RR1EjwXIbhm6n7SFL3oMjhGTBUYxjKBxTIvMCYgJzJ2rXt+l7TArcp6
	aI1dWy77e6ZP/rpk4f2g/FFqMJF2xPT/FJ1yK00VhJ10LfAAIFYFdneiTr0FqGflRqeYwI2Klll
	GSu4a
X-Received: by 2002:a05:7300:bc1a:b0:385:ce95:2e14 with SMTP id 5a478bee46e88-389fc97ad57mr6391481eec.30.1797242561213;
        Mon, 14 Dec 2026 02:02:41 -0800 (PST)
Received: from localhost.localdomain (SODfx-101p7-110.ppp11.odn.ad.jp. [210.237.238.110])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f6b3385bsm26871997eec.0.2026.12.14.02.02.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 02:02:40 -0800 (PST)
From: ShiTou Hong <redstone.dcity@gmail.com>
X-Google-Original-From: ShiTou Hong <dc_redstone@outlook.com>
To: andersson@kernel.org,
	konradybcio@kernel.org,
	conor+dt@kernel.org
Cc: linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	ShiTou Hong <dc_redstone@outlook.com>
Subject: [PATCH RESEND v3 0/6] arm64: dts: qcom: sm8250-hdk: Enable additional peripherals
Date: Mon, 14 Dec 2026 18:02:19 +0800
Message-ID: <20261214100225.2115624-1-dc_redstone@outlook.com>
X-Mailer: git-send-email 2.47.3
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

This series enables additional peripherals on the Qualcomm SM8250 HDK.

It wires up the SDHC2 controller, the LT9611UXC HDMI bridge, the FSA4480
USB-C protocol chip, the PCIe ports, QCA6390 Wi-Fi/BT support, and the
PM8150B LEDs in the SM8250 HDK device tree.

Signed-off-by: ShiTou Hong <dc_redstone@outlook.com>
---
Changes in v3:
- Move the omitted `status` properties to the end of the nodes
- Reordered the root nodes alphabetically which were also omitted in v2.

Link to v2: https://lore.kernel.org/all/20261027080758.3990418-7-dc_redstone@outlook.com/

Changes in v2:
- Add a cover letter to the patch series.
- Reordered nodes alphabetically
- Drop `output-low` and `output-high` properties of the LT9611UXC pinctrl node.
- Move the `status` properties to the end of the nodes.

Link to v1: https://lore.kernel.org/all/20261023072832.2642647-6-dc_redstone@outlook.com/
---

ShiTou Hong (6):
  arm64: dts: qcom: sm8250-hdk: Enable the sdhc_2 port
  arm64: dts: qcom: sm8250-hdk: Add LT9611UXC HDMI bridge
  arm64: dts: qcom: sm8250-hdk: Add FSA4480 USB-C protocol chip
  arm64: dts: qcom: sm8250-hdk: Enable the PCIe ports
  arm64: dts: qcom: sm8250-hdk: Add support of QCA6390
  arm64: dts: qcom: sm8250-hdk: Add PM8150b LEDs

 arch/arm64/boot/dts/qcom/sm8250-hdk.dts | 460 +++++++++++++++++++++++-
 1 file changed, 444 insertions(+), 16 deletions(-)

-- 
2.47.3

