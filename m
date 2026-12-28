Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798447405;
	b=xnB7fpHKrmeOM7kgsW+C5gbsH73Yiubym8BKe2kgbwosVldZsmLe+mJSivjqgIygj0pO
	 ab49lZ06WYptnMUG36MzX1TTKTdcbOgLoYB6ZkLPBhTg/ADcUV3peHA3iWoR4WyWM+8bH
	 i0pEhPgZ7VSkQFaAGt1sPlQqZLAC4uG9o2jN8hTNrlQaYiFE25D4+77YTD+l+waejjE0r
	 bJ67eK9OWYwPS7Av6kclf/05l1OpcpkVqQ4K95576N/IIeje5eKaA9sx4YVQEYTf3J3AP
	 9+fvrW5PRv1+Z0pIDg6yjDrxilZlzlYAQRxsoDsGxnIR9hE9UNUVd0+jv+nqm5sk9tQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798447405;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qI3cGJihGGAYyn0+dyGo2hSUqaTWR7hkQMIZ2gcEcUg=;
	b=0Q3wZHtGHR7uEJL6EafzXhOEAdguxY09L/RhEq+m2q3JtNiAPnNDhFlaeSmn39vzto6f
	 HELE2mkbfH68Kv7kutAuPaOc/WXBlzDScKOOwPuL082oeuRgt85X2lhEaPNLtDDL1J0cO
	 BqV/vfnU0adwC25D9merNrWIm8/SrPz/sadHmCRFvdmbK9twFVUU/P8MKMhz7OW+X5Y17
	 cU7G0zlSbYsPmEAzFZzyU7LYjy8je6eq6sMopnibtApSGPEmo63jkcdiiWtizG8EHH4S3
	 Kd1grDWJaztiC+9reDitAQi2Axp1qjVB69v/dahvxjrtXsMdAxuGiYFL1brT+yIMMkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EXgNYZy7;
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01BBF606A682
	for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 08:43:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01BBF606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EXgNYZy7
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c598f0c533fso708448766b.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 00:43:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798447403; x=1799052203; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qI3cGJihGGAYyn0+dyGo2hSUqaTWR7hkQMIZ2gcEcUg=;
        b=EXgNYZy7DAQZqDXyYmhn9k1xTCZLwAiOSzTs/rScg6L1FQmj+GuXldFQwLHUDqyMKO
         j9g0AL7CDf25yDEMzjWTYwDE2GhhdZUK7KHjlJMgKnM9fEs0Z9XYacRN2vOiQkQU/zFh
         YIa0nBKbQwuqkqAhzJul5O/Cfste/75sXkb+TmG1PdIwS+ZVr9fo5TgLBVKAKhUrirue
         T3uyZzjYYiN4zyAXMn0mEbcu5Py4hz8XvhKr0xwv78pmDeaX3f37Rz/xPEDu8mdbBhT9
         Kfs7HNAZ5EwhxyeB4iA+A20ejLSL7zC8yaHm81B8kqC6enrzOGC4UyAOr/CFlG8npj/P
         ssow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798447403; x=1799052203;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qI3cGJihGGAYyn0+dyGo2hSUqaTWR7hkQMIZ2gcEcUg=;
        b=a48sUxet+5ETpZ8EpuK+HVj7N5/hImytXm8lRX1vO2tC6RenCEh6OkWdK6NADR1fd+
         utEOE6MAwrtBFJKbpV+rByzvK3m5gzDssURNY3dgyIB1pphjhi9HKVEDhF+v2awBX3hD
         2t5KcDoHk3eKMqNkeU3zAla3WLN0oJ7SNzbJi6PAvS7UFZQqymIVC3aWG+p9Z0pDjiBw
         HyGsOxDYuuBNEEbg0FOD9drZCguvfv7C3FI4oy9tGT4P2bm3JLTHnhcCHj3adW9cT/5p
         sT9TMfHTJYejsljrKpXdmIoFO86k7fBbJ+EinlygukzbIU7PQjSzf6uydhJeBiPVBuiA
         HIOg==
X-Forwarded-Encrypted: i=1; AL+hErG7CkG4W+xghcIhrGfablQ6Jrgnofgx2TH18ikhJ8KKr9CFC9Ur/ZZv/ZsVGh316r1Rg5iV7bwOQ6BN5VG2@vger.kernel.org
X-Gm-Message-State: AB4q+uE7Pi2KF/UQGWEJW+NpyyoPvgGszpb/drYa11iPOLvE1kk+FYq/
	2bqqEt8TDPp/MHwZar5hiISWB2OCqARyNPW49kIScADOz3o8t+CnLB5X
X-Gm-Gg: AZFdTZewPpSgJFII7HCvfaxNZA9R4RPbumrRCqgIP5F0Au76tqQJybpjSHtMJwgcRMP
	xNuR4Eba3r6Up8gXe9ensKa+EG2YVFSXFiqqtgkh/G7EySi78cja55hPrStdDEcPSNlfas2He1e
	tou/dNWPuyk1GSz6qG4aCJx1Nu50l0hycc0UmCV2bPg8l8UxaGgLnOSu1VpVYxr9RlGIGR5X6lY
	wbZ/iWYdQ7fEUvbuIeJnmO194rKlyDux0sXRcPmJvnyRuU0KQK+WWYJDdi6baHpJ9oA8SQTQr8n
	VrZqakcR3LlDlX+ZPT6NycKS80jQQ5WveWOlTLXmrGlw2T1XTT9C6vNiw8kzLyE8qYCfCwaZxjV
	8PNcixs8tQVjjrgmuFTIjYB9FHlsOYmJNJvDTK1pkrfyL7DRGhchgpgUGPKf+ziPPNTXa+M7783
	705C1BHhyEuQe7ZQPZabK889ZWgNYWoPXnML5A5WWHxemvjobIgwc3J7FqqynBXOa7tX7x6NnNk
	8Y3qkUREo0cPshFPskTW3VDqvYlX7ahBDe0SAskKB5qU8fYkjv8Lziuh4jOEkj6Z5sOqTrIFBwr
	rPCsgPE3v3vcOOsz/yZkLaLtGfcWRyqpwMDnbuHmkq5d5sCDb91DgWPAsmQlqVaqF9FXBGTB1BU
	OlDfDRQ==
X-Received: by 2002:a17:907:3e99:b0:c2e:6a4f:a88b with SMTP id a640c23a62f3a-c59ea4cd657mr1080141166b.0.1798447403086;
        Mon, 28 Dec 2026 00:43:23 -0800 (PST)
Received: from [127.0.0.1] ([188.0.140.52])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a637574sm731712066b.60.2026.12.28.00.43.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 00:43:22 -0800 (PST)
From: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
To: Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	linux-usb@vger.kernel.org,
	linux-arm-msm@vger.kernel.org
Subject: [PATCH v3 0/2] usb: typec: qcom-pmic-typec: rely on the hardware CC debounce
Date: Mon, 28 Dec 2026 13:43:16 +0500
Message-ID: <20261228084245.30213-1-vladislav.poplavskiy2004@gmail.com>
X-Mailer: git-send-email 2.50.1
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

After I unplug a charger from a USB-C hub, my Xiaomi Pad 6 sometimes
waits for VBUS instead of powering the hub. The driver uses a 2 ms
software timer to decide when CC is valid, but the PM8150B can still be
debouncing.

The first patch checks TYPEC_DEBOUNCE_DONE in get_cc(). The second
removes the timer and its flag, as Bryan suggested.

I tested both on 7.3.8 together with my Hard Reset and wakeup series.
The tablet powered the hub at boot and after replugs in both
orientations. It powered the hub again after I unplugged the charger
from it. I didn't hit the -EBUSY path. On linux-next I only built it.

Changes since v2:
- 1/2: No change.
- 2/2: New. Remove the software debounce (Bryan O'Donoghue).
- The series now applies before the Hard Reset and wakeup series.

v2: https://lore.kernel.org/r/20261217115826.66055-1-vladislav.poplavskiy2004@gmail.com
