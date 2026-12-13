Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797197667;
	b=Cut4bDcwLHPzGrHEshbJVh/peC+m9jozaIiInFeHMpg7EVjU2KpibsSvuwAlr3FWgg3y
	 lM9C0t82OxUtNhBORIU8maqRNlRZcKPZl0HVzKKYucq3kp3L7TjjSB3ouKg3pEyNgrjoq
	 JWG6kg6R23I9kmRvrpLrfpbdPyaWcUGpXqg3CTodxss1zz7zO4t6XE8pg7U+UN2VH6moY
	 s3mwbiWU0k2k1SQ9EKTNZoUHvQ3dGBE0rR/ZxjYQFIIsXlRCE4O/DjKnDdCxjzoIfxHnU
	 HCQuqxzgm6ih+Usl5CKLexyFJpU5snQ0IjWb7m8aUYKtXlxoMQ5bUWcBszESxpyfVsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797197667;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=3ROW33TH/PUuQADX2Fq0JV3Rc+qX7aLxVPmUJy1waWs=;
	b=xZu03+Kk6o+MVrnvLlPLHSayUgLX1Z9eovPYTaEWdOdXH7u2j45bxk+OTLHYFajS4Uwg
	 GohWukgH/ExU4irWqsqqETLMZHpUxpM2d4D/G51mz3StzzxF/xz62E3Fl9dR+jG/2f8xs
	 li/pY4xSroGW8niT8fJ4CWa4WJdRM4GmCmWig8XaXTOyyp/+ire0rFgw2FB1HBrypeZcR
	 imXJ/cm378LUdHXnwUlPs57DcTS9w+bo4qI4k4BP/VQYNaMk1Q8+3AMhF1AP0rVXOGl4E
	 INqHY5luXtmmkVT/TwLyvgqG8tp5widjcQjxYoyWpWaN/vtXJ6inG3d2/+1Kjd3e4MA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OSwq4WF7;
	arc=none smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DF0B606A327
	for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 21:34:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DF0B606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OSwq4WF7
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c525b413cceso400579266b.1
        for <linux-arm-msm@vger.kernel.org>; Sun, 13 Dec 2026 13:34:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797197665; x=1797802465; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3ROW33TH/PUuQADX2Fq0JV3Rc+qX7aLxVPmUJy1waWs=;
        b=OSwq4WF7T8KbD4cAraf0IZTw7yYD8BOcAICsbflPdQjZQbb0ZeSdEep/G4fbvIv3C/
         /7fYvxLgKb68vqBNmSuQs514AFrEWK/dwynbpbaGlwLKdQArhi1Fl0XmAIcl6fqvctI2
         GyCJN6LD73cvdOeu5vWXG54+VjsQgj71rEwf5uPsfc9JeG88xbGDwtHd2SiumOfmnils
         hS2OV2q7Yt1mWVquaIJAuMhHHz4q/J62QJvTZf7FtwrW+BI3/LwZNmrwTzxszl2Vwtwm
         SIGkd0l1ZvK/3Cr8BiqnzaGciBPzNQlqFZ5mNkfQYa4xfCK8+TcPnGrtYV3u6pe1Epg3
         0Zww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797197665; x=1797802465;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3ROW33TH/PUuQADX2Fq0JV3Rc+qX7aLxVPmUJy1waWs=;
        b=UNG7V19aw2X92w9rEPItfFp25A8yLHdaRMNhfiajBmkpkPQnxeGgvsyrQusMhTc8wx
         mfMY5KbWq41UbN1d19e2Ez7NcDInZL8MwOWZ9ha6L+Sd0R6XSBS3HCDL9jZCppK6SR21
         AxNBHFgzzEw8CH8zj2yU0nmciDw4sq7VtmRfuQdObFvQoLTj2f0IiHCVg7dNEoEOhIJN
         ddpJBNmu345znLQM5CRddRflowjST/iAeVd9LGewAuhNso6nxl91J9q3b5OZm6tzgFCH
         JQFrQsvMA6s+XCC5z19JHZPxrEqFdIizCeaGuirMOMm17Rdu7bf0f9wSmITWIY8FeJyw
         RZqw==
X-Forwarded-Encrypted: i=1; AL+hErHrIcr8jsZ3Ym9ZKfNLjyW7AQxGqCOTCcZ0vFUqCs313j8StIXrp/NQ253uzTo72fLDskBO+GaUQ27+rWNl@vger.kernel.org
X-Gm-Message-State: AB4q+uHR0ofx1/u6V4GZwEgg3jyxjyVL/QLz9FRtbAMgm6c3CRi/P5bw
	fpfqJjL1zWXvcQFfQHIstbkVjvL8zgCrCrJI2F765Aa8WgK5FBYyM2o=
X-Gm-Gg: AZFdTZeYjt4NcctH+oDFmyaz9WVuRhF6EeZIZisV866MkuD1IbRr2F3tkY5AZhlGXD8
	LTLNUztyg9Ck0WjZhmCso6WSa3f1vYGSO0YEMDTUNpctxHJo9Xu7ntoP57/D9lNzPR9bmJBs5L3
	8Ec2jesW1tq66UrPnnig4ItA/bTGAgUu8P8yUMIA7HK/PNYo4iwE1dLbeKXc9OzPrk3792Djp6E
	oR+RoIQvmDxC25QozbW3TY3dgzIhieZ7hpJpcGZYjs5+sa/kE7rkJTIjYoZwO+2mZ9WCiqw0FZ7
	EbH8iOlbLn7OkAckYKneB6W+aXWOPg1WNWnH8goBO1FIloruZ1tfw+lsu7YetQV6kD83g+XUUtE
	NACqSB/NDUUkBGU+56zQxQOYEkVXL0icPfSDHh2YmYsb2dc6585WgZLg4DsNT1dT5w8NvLWfuEW
	ocKs5Kh25ljMskK+MmpWCib4SoPS3Y5BtxgbtFdGniUmfV+02adxa0jhR/SJFqz76kclUU2NNZC
	KmNWqptmTUejTqqAQMDOgpF1+YpkeDHL+LbqdZEjxOTC9Y0/Bcrin9ZAq//HB3sj7asq+4lisY6
	6z7rURx4lH0Eo/AOyUPlf+8pDeNvdQrtj1NdKR2+2RZxezt0Kp7fW7ZUFbUi3NgJVRuFjOxRbEb
	mAMHBGo0nL88pvHOnVtkZswjLZ4j1O04m7qPcFtOv9/3gugwsA4MdxXEPLg==
X-Received: by 2002:a17:906:f51e:b0:c55:e655:2b4 with SMTP id a640c23a62f3a-c55edb11f90mr275720466b.21.1797197664736;
        Sun, 13 Dec 2026 13:34:24 -0800 (PST)
Received: from sohrab-omarchy.taila18b31.ts.net (2a02-a44e-4ae7-1-c0e-6d5a-8ae2-915.fixed6.kpn.net. [2a02:a44e:4ae7:1:c0e:6d5a:8ae2:915])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56011595a2sm102867766b.0.2026.12.13.13.34.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 13:34:23 -0800 (PST)
From: Majid Hajiheidari <majidhhdri@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	=?UTF-8?q?Barnab=C3=A1s=20Cz=C3=A9m=C3=A1n?= <barnabas.czeman@mainlining.org>,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/2] arm64: dts: qcom: sm6125: Enable Bluetooth on Xiaomi Mi A3
Date: Sun, 13 Dec 2026 22:34:20 +0100
Message-ID: <20261213213422.81366-1-majidhhdri@gmail.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add the QUPv3 UART9 node (0x4c90000) to sm6125.dtsi and enable the
WCN3950 Bluetooth controller on the Xiaomi Mi A3 (laurel_sprout).

Checked with CHECK_DTBS=y W=1 on all four SM6125 boards (no new warnings)
and tested on a Mi A3 running a 7.3.3-based kernel: hci0 probes, loads
qca/cmbtfw12.tlv + cmnv12.bin, powers on, and scans nearby devices.

Testing notes (outside DT):
- WCN3950 firmware download intermittently fails with "QCA TLV response
  size mismatch" (5/33 setups unpatched; 0/100 with Timo Könnecke's fix
  [1]).
- No Bluetooth address is provided by the board, so hci0 starts
  unconfigured until userspace sets one.
- Wakeup from suspend via GPIO 13 was not verified.

Supplies are placed directly on the bluetooth node since WiFi is not
enabled yet; happy to switch to qcom,wcn3950-pmu in v2 if preferred.

Prepared with AI assistance (Claude, Gemini) from the downstream DT and
QRB4210 RB2 / QRB2210 RB1 references, and verified on hardware.

[1] https://lore.kernel.org/all/20261212220803.571116-1-mo@mowerk.net/

Majid Hajiheidari (2):
  arm64: dts: qcom: sm6125: Add UART9 node
  arm64: dts: qcom: sm6125-xiaomi-laurel-sprout: Enable Bluetooth

 .../dts/qcom/sm6125-xiaomi-laurel-sprout.dts  | 23 ++++++
 arch/arm64/boot/dts/qcom/sm6125.dtsi          | 72 +++++++++++++++++++
 2 files changed, 95 insertions(+)


base-commit: 1f50819aee742e41d88a5fe7e4e3f87108e0eb40
-- 
2.56.1

