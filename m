Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796854066;
	b=O6htToc9rMFB1dLxv5MtswE687BlWGp7P4+BO4M4aT/yAnQrKh+blVowT0TOT3ncz03i
	 zpD1KgR8PUwlbUVkWdAJIF83bmhs9Es1c35aHE/l5JXonZpExGcz+oKpoUWYa+zYh41S/
	 ABEl99Osldta1xyeJ2M1NFpKqiM7hVkWhDPc2wVdZUYK0USbM3ZnUbUBdBXuo50yUbOUf
	 yLUr+mIsddSH3tpWRXzVYQ/DXu5sp3VV2Gw4Lfk6CDUrggHfp7sI/wrr8VQE6y22ObOkm
	 kMke1OqMw00AJzaFjdeQDUso5UKGuuJiisKEv/G2d7GxBXnvyVAw+d4fH8wWRcx19JA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796854066;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=KHrBWgeu99MvuuEeN2NI28G+Ht21TMZDzSti36SaPFg=;
	b=hJ5EPRm5Le7uKZhj7e0AkGi9Eq9pW3m8xmHaDRN8fPRHL+e7ReOy4aZIkUFhYNfXJ2zW
	 00vRbqrKy4pavT/NIfUV0ZLhFRR+Gme8VSfSyeKrMXj+5kxMk3VzLQtKJb9flPIDOynhj
	 JsQtETpgj+y5zNCaeZoTuGm+dDExcmKEEohLWNAK94btPkToswFTK6g1C996CXJZtGgJw
	 gwKFZY4hsMd4aTaZ3r4iIbpZ/0EZPHXjsEbSARh25Pqz5k7eqtlQAds5oNP2yacL7/3nt
	 TK5VjNKsEr19zxnMsJPDBO5zOHpv/UtRB0RgG1fKEEvoj82BKML3N5d4mbqzBWhFFpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vZj6f4TR;
	arc=none smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B84E606A325
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 22:07:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B84E606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vZj6f4TR
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c55995a9ca3so2633466b.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 14:07:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796854064; x=1797458864; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=KHrBWgeu99MvuuEeN2NI28G+Ht21TMZDzSti36SaPFg=;
        b=vZj6f4TRmFDh0mULJbCuMaCBchEl2ESahLmjyWXgwfbdjWx1wBsZ+v9KaIf/tn3FQo
         FynxYCw4zQhW0Wh89S/GUtFhkEJ+QS3Ug4kjS6Lh+kkH/mV5+MpBPQci/BxImxnkb7gJ
         a3z3n9RECk2btg63m5B/11AuOSNm8HclwzIpUwl9pkS+hUQ3alVAh432pq0aMk8GuxHt
         7P3crlMdQLzXQ5BsGkL3Co4qORW8AJRYX1hV5z9f1smu+vAhfEEArd8SG3ye0auuaagI
         EMYAE5PjZVDOK3oFKkbhyH0BOq80Z9/Yt9+1s5rLI860HCIJoHdTXkaSt31XiW2wGk3t
         mEhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796854064; x=1797458864;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=KHrBWgeu99MvuuEeN2NI28G+Ht21TMZDzSti36SaPFg=;
        b=DARL0MKRAHZbzreDOtTXpr78l5kdmsUJfuYd6MqjHeFd1DdkpKbkXnidDmy5lJitgu
         QUUNBbunh5a9KFR3LvT/Z0LIZWF7/B26xBUcc0wm9iRCRbl6VpCTilOQMR4u2VshhXjC
         JgMYMGiyVAyiD4FI5rDmS2mDXxw7Wb9oOQxg3GQ2+3aVZOq8HodGzOlNNoArOB6wnsVp
         z7yHchTHavy5bIvu7z0jl/F8IxwSnK9Cfeuwh6sk1XQH9Epw/YvHPAqec/H3+xgr7MQf
         i2iO4r5DaxE6vbpBjH51IW205yQhWPPgStcYpC6Hetn5x8wlZFjNbs21Vyr3UWk7rc33
         qfuQ==
X-Gm-Message-State: AB4q+uHlHE2b//akkSqO9BBYgtMTgWZ+fWPgz3x5QJam8+Pe3xUm5OPo
	gE7T2j2EGT0faW02wHAFb23gWoFYKwL/VXTj5cfb1KKd1UPulO0Pg7Xr
X-Gm-Gg: AZFdTZfxLBvmrLK2W8FkFm8pH7GJXwJg5gRWKKSNN1MkZdKMdqTlsrutLM+TjlzTWLo
	tInqsEOOvqpDHLxhbl8Rm2HAeQSvQrKsn/iRsFfBe5bYCfqoMkPTt/TEf2aaLW6WKdQeIOCUkmK
	G4cM9wiGQmf+pXex2/mjNgoevR768ppdjBFdTeQuWwv8p4RXYRVccIs/lLH/ePXi9JgUI6eeXQB
	WTmcTCKK3vSlCcDfxdwCfTnHqlCFz4zis5jXOiRiUsa7iDIxEfNn6NM3RKHHZE2/O8MKXOTrNpl
	AdkGMb/OJiE3NNLu1OX9HBdJdPRTmfEkMklleJT+QaFhtbIBNftxkqicp1UFJhHIwk1tPYPElkt
	NWQSkos9WrYs0X4Ahr98H9j5PeoOMmb8HWJt83y0mFzGjUUJr+Zd1AqsIS3Jh9v4KykuEZ+961o
	av0VTOIhlRbbIEhMlKAuTzEby4tFuEg4Nfj8kSp5NPWi64FcrBg6ieZ8ttDSUVx56PpiXMldjJw
	adjTdbQLJOW9dI9VjBmBfpnFYCMU2Q8dQ6Ut2TTt9rA2sdKttlfcGDKfiZnWjg7YuJV1m7So+c2
	W0poQ/dBQfXDpUTdjbItXUAKBJlCNLwO9ecDG2hnvBs=
X-Received: by 2002:a17:906:1710:b0:c55:8bbc:fb with SMTP id a640c23a62f3a-c559642acc5mr259631166b.9.1796854063718;
        Wed, 09 Dec 2026 14:07:43 -0800 (PST)
Received: from crispy-cucumber.local ([79.133.247.80])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597bc7c13sm116321966b.20.2026.12.09.14.07.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 14:07:43 -0800 (PST)
From: Erikas Bitovtas <erikas99876@gmail.com>
Subject: [PATCH v3 0/7] arm64: dts: qcom: sm7125-samsung: enable
 remoteprocs
Date: Thu, 10 Dec 2026 00:07:35 +0200
Message-Id: <20261210-sm7125-samsung-remoteprocs-v3-0-1362e367ffa3@gmail.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/33N0Q6CIBTG8VdxXEcDVKCueo/WBeFJaSEOlNWc7
 x7Y2rzy6uzbzn7/GQXwBgI6FzPyEE0wrk+jPBRId6pvAZsmbcQI45SRGgcrKEtH2TD1LfZg3Qi
 Ddzpgqog4cV0T4BVKwODhYd4rfr39dpjuT9BjFvNHZ8Lo/GetR5r//iG+F4oUU0xKKaGuZAm6u
 bRWmddRO4tyKLItJXYpligALpKkqZRkSy3L8gVurKtFIQEAAA==
X-Change-ID: 20261205-sm7125-samsung-remoteprocs-1a0796c50e64
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, cros-qcom-dts-watchers@chromium.org, 
 Mathieu Poirier <mathieu.poirier@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org, 
 Erikas Bitovtas <erikas99876@gmail.com>, linux-remoteproc@vger.kernel.org, 
 Vitalii Skorkin <nikroksm@mail.ru>, 
 Vitalii Skorkin <nikroks@mainlining.org>
X-Mailer: b4 0.15.2

List firmware files needed for ADSP, CDSP, MPSS, IPA firmwares, as
well as reserved memory in the common tree, and enable remoteprocs and
Venus video decoder in Samsung Galaxy A52 and A72.

This version is bigger than the previous ones. Since I have to edit base
SC7180 files anyway, I took the liberty of including the other changes
mentioned in the previous versions - adding CDSP remoteproc and marking
ADSP as non-secure.

Signed-off-by: Erikas Bitovtas <erikas99876@gmail.com>
---
Changes in v3:
- Rebased against next-20261208.
- Moved IPA properties to the base SC7180 dtsi and deleted reserved
  memory region where applicable. (Konrad)
- Marked SC7180 ADSP as non-secure so it can be used by userspace
  applications like hexagonrpcd.
- Added SC7180 CDSP remoteproc support, as well as respective protection
  domain.
- Added protection domain mapper support for SM7125.
- Enabled CDSP remoteproc for SM7125 Samsung devices.
- Link to v2: https://patch.msgid.link/20261207-sm7125-samsung-remoteprocs-v2-1-ee67548c1880@gmail.com

Changes in v2:
- Mentioned enabling Venus in the commit message (sashiko)
- Added "qcom,gsi-loader" to IPA node (sashiko)
- Converted the vendor name in firmware paths to lowercase
- Link to v1: https://patch.msgid.link/20261206-sm7125-samsung-remoteprocs-v1-1-0388e5483ecd@gmail.com

To: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>
To: Abel Vesa <abelvesa@kernel.org>
To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
To: cros-qcom-dts-watchers@chromium.org
To: Mathieu Poirier <mathieu.poirier@linaro.org>
To: Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-arm-msm@vger.kernel.org
Cc: devicetree@vger.kernel.org
Cc: linux-remoteproc@vger.kernel.org

---
Erikas Bitovtas (3):
      arm64: dts: qcom: sc7180: set GSI loader explicitly
      dt-bindings: remoteproc: document SC7180 CDSP PAS
      arm64: dts: qcom: sm7125-samsung: enable remoteprocs

Vitalii Skorkin (4):
      arm64: dts: qcom: sc7180: Mark ADSP as non-secure
      soc: qcom: pd-mapper: Add CDSP domain to SC7180
      soc: qcom: pd-mapper: Add SM7125 support
      arm64: dts: qcom: sc7180: Add CDSP remoteproc

 .../bindings/remoteproc/qcom,sm6350-pas.yaml       |  19 ++--
 arch/arm64/boot/dts/qcom/sc7180-acer-aspire1.dts   |   4 +
 arch/arm64/boot/dts/qcom/sc7180-ecs-liva-qc710.dts |   4 +
 arch/arm64/boot/dts/qcom/sc7180-trogdor.dtsi       |   4 +
 arch/arm64/boot/dts/qcom/sc7180.dtsi               | 104 +++++++++++++++++++++
 arch/arm64/boot/dts/qcom/sm7125-samsung-a52q.dts   |  28 ++++++
 arch/arm64/boot/dts/qcom/sm7125-samsung-a72q.dts   |  28 ++++++
 .../arm64/boot/dts/qcom/sm7125-samsung-common.dtsi |   5 +
 arch/arm64/boot/dts/qcom/sm7125-xiaomi-common.dtsi |   1 +
 drivers/soc/qcom/qcom_pd_mapper.c                  |   2 +
 10 files changed, 192 insertions(+), 7 deletions(-)
---
base-commit: 9506959bd8b31926e29de94eb4edadf4ff2b1653
change-id: 20261205-sm7125-samsung-remoteprocs-1a0796c50e64

Best regards,
--  
Erikas Bitovtas <erikas99876@gmail.com>

