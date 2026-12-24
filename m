Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798139047;
	b=hbB0rb9CvDSIGh5SLGqkVe2RI9IZJ6H4xkhXCd7WeAiC3E16nyVVjIQg3sO/aKj8wGGj
	 FLgmbY2t9kU2cwjMJzL4s1tmquxSXvkP+m7zw8Yr3rXLbD6JmC2ZBK1MFx7cBLMDyywsg
	 dBzEcJAK3c6xBhMGlasFaTgW9W+1vBn4OtNDKo3FABgaK9rnf69uq3ct5nBj7M2eUo9yR
	 FPNXqrd1MN+dChUDEHKgvG2himxwfjGB9UeyOHAuK03nAcPazRg49HmC1UfoLw4sZXdEv
	 pxZs9d1MwWS8/lfZONoPaZpjkKDxdhb/KKLeL2Nrz5JoEZj/tz0nr5lyEBUioyr1sHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798139047;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LAzmH8eBSnRUcKTwEcCpf+/jCn89kgw1iK4+g3HTklU=;
	b=LOFAab0567ZesteMXmzISic0attBUslLqL1y0CFkuVIxWunN6JO0eaU65W5pHxCYrb8u
	 i7ljYIqljrYwDBRxN9WkDzyIS4BV+JFT+++HPCXVLKC46I75jQDfCRxMkvNxvzW+LbKme
	 q16UQ9L8C1Axghx58UiLlvc0XUF2Ut60e+3utZ+OskhPFttyhovS6Xt15yBGP18UML7gc
	 MLGZL3AufR1SxPyI1REZqTsKPUwW18h3gspzGnPU1w69+nTo86m84mEX7uNhENZWMxhHq
	 VXxDnIkyGr8SRqBRfyCVdwwV5P4OfvZ3mjeZbdyuRSRWHgCAzU1ZegsjXhoFJMwO/Ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=suab0PpM;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3ADE5606A31A
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 19:04:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3ADE5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=suab0PpM
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso4024975eec.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 11:04:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798139046; x=1798743846; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=LAzmH8eBSnRUcKTwEcCpf+/jCn89kgw1iK4+g3HTklU=;
        b=suab0PpMF0yhnfLUelnTjWqdokV++nb3yRvLz1HFU1JbGtlJ0IeBh8rtd34AwzgebB
         rgdy2DzC+D2bS31NdrEc7vn9PKnmDS4kBTu0Jw0KKzZs0dMz7KDCgRE377BV77oFaqIh
         A/RsgSWCHP9F1veSzWBLZUidVe1AxEr34atR8ZI9VI3FI8Sb8l/YZcYV0fIkfVNxjvRv
         XOfuSD+5aoLR7RQq/VGP+0QAybk1FbBwtxK5Qr+mcYGx0a0d5Q4qOwFmzMSC1iPohPNN
         wqsit1iMavC/wjqOL36GJfeI6qAaWLPrM4pk765D3qaGKiWUajQSHPF7e+Ktw+nt2A4V
         tZSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798139046; x=1798743846;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LAzmH8eBSnRUcKTwEcCpf+/jCn89kgw1iK4+g3HTklU=;
        b=w8SNrEqi34MXRjSksx5u/dYV7cB93NtDbCelSwe9+AxtjHzKD6WFpgCxed+uLKBudp
         V1aRzGNG010oYFs1tvZwZpgnf7Zc6jlK7idHErAHL1pfctkcyA+LrBJyOvgIyiGVbgmq
         GHlXTYAH3W3TzSVm2DywW3YUZsxrhceE6ts/vFXC4e4saNk/ZTY3ubzfxlsIOMw1p2Ym
         xEYgvTv4Y28lN+s37YEkrBmPYWYqIFrKc44qSrG19kRTW5nWobTBluMmVYHFwDpEvaEW
         izMLE/4ncLabu4eMbOWTVzy7tGCNakXlzwINn2oWQpYtpQr0K3BmfjcSPzfrVuQv0UdT
         auUg==
X-Forwarded-Encrypted: i=1; AL+hErEJJmuqEXrLFWVSnj7qANoiGL5yBfSrlvqorS/ZpupdWuUtbn7X1HGvhDFZj9OggQuU+8VwXkCTKh4MsXBw@vger.kernel.org
X-Gm-Message-State: AB4q+uEHcFo9Dr15YCoZaXQOQEnltfp3fXRoAzL7xDEDEuB4FVlNwqxB
	lT1R0wfAR+FbtfVWDZTtvYtYXtgqvRovK2L/3ZZRL4Luruhb09iFzyxm
X-Gm-Gg: AZFdTZfSmTfuEyEjMNC4G/Fv6/WEATxqV2/WzDFXsL5YlVhKLPWPKEDJs9EVmir4mYz
	SyyznP1Xzl8hePJ9pzbmFCHbNIxmPRKF6mYcKgyA2f5/mFp+A/EgFKH7BqkepqTLl2qI/NWnEIT
	6AGxn8LMHHLx8jk4PFD+aOo/hKG5gIq5SGAS16UidGIHSG7PX42mOnwyWIrdsDl5OtjOKkD5tZO
	ipJ89sZ9aF44vqF+KMFsq3/lpoQHiwZ3ZWhlu0JrzVOlNZPL5Ng+QXaQr+vQ3VrKElY41b2RPQU
	u75Osg+jK63Tz5+tpWTWm/aqwF7qEyPeMcKzxTx3Qi7yP1nl3ifWvkkfL5kUt9/dK9awRWohmND
	LVG+Y+Dm1AaNK2qT1a1YM93JpkbmOXQrUMCBKnPSNXQtLZTtOmMw8P+2zIXe0IM8gHhhbFq0DXP
	7LfeYhZ0Z+OD5o8mOHaEZuwVcBYyJg8qO8KcO+rPO3qga+XJZbUY1T9gHiDtjJgvw/C83a5YK84
	DSqnv38zbkqH1ZMLxT/Hp0RaM4k3k4bOdcBDsrwXla00TkoqxWxHvtFScl1Cj/hHkrbhoTEv2/+
	QO4g5i+XrhasCD01Pwq4t7Wm762jQit+g5+MxXsmgzkxAyZNPCgUawOqXqBOZtYsgm76uv/W
X-Received: by 2002:a05:7301:e81:b0:38a:b47a:1a2c with SMTP id 5a478bee46e88-38b2789b702mr14367390eec.17.1798139046114;
        Thu, 24 Dec 2026 11:04:06 -0800 (PST)
Received: from kablaze-pc.localdomain ([223.233.81.18])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3652besm55369228eec.19.2026.12.24.11.04.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 11:04:05 -0800 (PST)
From: Bhushan B <sinofsovereignty@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Bhushan B <sinofsovereignty@gmail.com>
Subject: [PATCH 0/2] arm64: dts: qcom: Add OnePlus Nord CE 5G (ebba)
Date: Thu, 24 Dec 2026 19:03:34 +0000
Message-ID: <20261224190336.1439-1-sinofsovereignty@gmail.com>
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

This series adds minimal Device Tree support for the OnePlus Nord CE 5G
(ebba / EB2101), based on the Qualcomm Snapdragon 750G (SM7225) SoC.

Working in this initial submission:
- RPMH regulators (PM6350 and PM6150L)
- UFS storage controller and PHY
- USB Type-C / DWC3 controller and PHYs (PM7250B)
- PMK8350 RTC and PM6350 volume-down key
- WCN3990 Wi-Fi (ath10k_snoc) and modem remoteproc (rmtfs 0x280000)

Intentionally omitted for future patches:
- Display panel (s6e3fc3 AMOLED command-mode driver not yet upstream)
- Battery charger and fuel gauge nodes (not yet in pm7250b.dtsi)

Testing note:
Hardware-tested on a OnePlus Nord CE 5G EB2101 (OxygenOS 13 F.64 firmware)
booting Linux 7.4.0 (569b416e5). For local boot-testing only, ABL
match IDs (qcom,msm-id, qcom,board-id, oplus,dtsi_no) and a
simple-framebuffer node were appended outside this patch series.

Tool-assisted-content disclosure (per generated-content.rst):
Drafted, audited, and validated with assistance from an AI coding
assistant across an interactive bring-up session. I have reviewed the
final patches and tested them on real hardware.

Bhushan B (2):
  dt-bindings: arm: qcom: Document OnePlus Nord CE 5G (ebba)
  arm64: dts: qcom: Add OnePlus Nord CE 5G (ebba)

 .../devicetree/bindings/arm/qcom.yaml         |   1 +
 arch/arm64/boot/dts/qcom/Makefile             |   1 +
 .../boot/dts/qcom/sm7225-oneplus-ebba.dts     | 312 ++++++++++++++++++
 3 files changed, 314 insertions(+)
 create mode 100644 arch/arm64/boot/dts/qcom/sm7225-oneplus-ebba.dts

-- 
2.53.0

