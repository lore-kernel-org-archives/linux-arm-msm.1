Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796160946;
	b=TKg7KkWWgyDFwQPB2+WpaeW/z8sfOKcT7Gb/ZtVkQCQ0WDbX0Qqd092wEB3XUIJv0Mvh
	 pwRV8BsCgPeS5yfjqam86U7Lmxi0Zqm8lt5No9seMeoE41waZH4dAo2ZbkUwMU/fcIBxR
	 +JxBqMVqAODbqDfPpPWn3b5JfISzQd+Fb5HECGV7eZa307Ot4nJmvp/ipZRlxume1hM88
	 2aBaJxlIx5KpdIdCG5T00VaFmAHWz7/EiZq1kGbA7mEfM80mHuEYb6WjfaQtg6b8SJu+k
	 Z766JKz7EE+gPPl5iKy95UdkuQhZ9rZWo2Gb2sS0298wKH/CWF2aKkHNeZiu7GfyTNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796160946;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9hCcfcCpxMg2OYEDlRI8MHCLXpKh7MW101JOt5yhOTg=;
	b=2uOGClYjxPNa6muGkrpNS+6dtJAv1rcScl3Km2BLV21RI317kZc1TSd78ideTk7WMAn7
	 Vx4bMsDokwPsn+zPbxdwVnBP4XuXt8hWzGWfu3HmEE3Go4WD4UNymtrb8yxWy213XL5Nw
	 qcT+zDRMLVehdp6SAZTZcd8a3rrx9SPWE7bjYssRJbUa+zMdMSwNa7HUVpWG06BLiHBsA
	 3GQ56C1CgeXOrISMPDm+nPrd8p63T/Imi0k3M01i5DP4QO7xBytVd4coHDoqT+S2sQV55
	 HvqyI1Z7E8snta88PNxTfAw+Xu25VYrvav0AERd0NgsuQSjRHEAfA9+EwBkS6FJNgHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mvfolFPN;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EDB9606A325
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 21:35:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8EDB9606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mvfolFPN
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-48dfc0421d9so11033799f8f.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 13:35:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796160945; x=1796765745; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9hCcfcCpxMg2OYEDlRI8MHCLXpKh7MW101JOt5yhOTg=;
        b=mvfolFPNAuCyR7HBfpFTnR1J6t84qi4JwnLtygoFz7dvNMM6ih86L8LFvPIHmeMO1V
         NEXFyieck2QEPGczo6+ywAGwHXNJUS5eMhXaM9UY8wh6MZ0AdwVoPG5ho2l1lml+AF5W
         p0s0/+y5bnnua/dAtO1uliNlB8VREAdhBzRqt3JaC+HEEN4RBq6+1aBnf5vlz202B9CN
         AJaYnTvp/keaCpBqFBX0NG1NoIj8lVg41NRnW7C10DAiP9xuDgmHSyFEiNzdSrkbQQwa
         BV91xrlIomYMiRRe0NH833Lp26+uAJOpu8ys8Z3gmfLUgZlhA3AVCZJH87UAjTH6YJuE
         RgOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796160945; x=1796765745;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9hCcfcCpxMg2OYEDlRI8MHCLXpKh7MW101JOt5yhOTg=;
        b=YmdqIkhF/BnrinfI/1g0vgm3isHkd5Tt98/yOfnGY7Dm5vvorh/4EG5P4ZLnQkBTBP
         cb70pQMcmpb1YsIB02PwpJCeG/fxi7nxnVH5Uu/ixjhesq5Oc9NJrqm/gnNgxoP0eoED
         eZ1eQNWM7GI5LDnFk28BQpPH4/F7XEO3EeKLM6iqM4GzH7d2wy63kTeBIkMQtBiXuWQs
         44NZ2/aJGzed2Amx3z44/g4MhFpGPHztj990BkQiasQQaC8xprgPBVaQS8urve6O5OlE
         uufBbUiNC8YBdFwGt1l6JN/uUgAw/Qm7VVlD3eiFlDfoGbLICg1lTViZfjF2AzFAAmyg
         +TKw==
X-Forwarded-Encrypted: i=1; AL+hErFiwJaxP6VTYtdoxKhoScFdyhssA+Z2ptN344AfutC+8Fdg1asN4HqPr4WfO4rafMyxC7iqtK0Pc+14fDc6@vger.kernel.org
X-Gm-Message-State: APuU4Z/s0gdgQLXqKrVttpf/YifqA1YCQahrHzzgwmOzuCLVoyFkqadi
	9US7S6hMCGAfNJWXDCpsJ7njHX440zp+/BSTHmS4ekpYW9WFlK05htjJ
X-Gm-Gg: AZFdTZfNYzrKquaTQEAb9Lz8WZSQqXZ2y0K34vwMARkMBP6tkRwG1AMO+m/Un6ZkXFx
	clSq/JMNqCwerm0WCAakZtSiMzNr2Q0lB75sPDs3Vi0L0VwkchM7X95l+mfSmGdZD/v0TLwguSM
	QpHindAbJp0kH7o1zWfS6cu7PKlszR3Ji+zKsZBEuU2Lck6HCKpuJyVXQMNeScQC79+rQq/KIPi
	3V8X28ipxBBYG1ZrjPhmQ6TVRVFxPcviwOJG7Pe8WPuHfWbTKyhHjNYxO79Vus/nfCQ7qAlqOLi
	RNFm+BWcR0Wypggx9pJLLHcls4sXu1yiXe+aFDQaVyhT/PEx0CgQv57LCtONRbilnULEXlkj/Ec
	dVBDHriPIjWOgC+3/KNARmh7Y3BbwfIDRwU/tAbtTOb9L8RGK+S0PZ1n3vRZlo1seRiuFbW2RA2
	ZrNvdHgDTXzBH8RM4gGLO8AKbiRaXskLhX0ynjJ+/ccTHEPFPHDxQ5KFm51zjAPsSOueqny8Hz9
	RPWeougwwcOf+5xOvaOEkkyiGZldPSu/XiAqIOLC0cP+XN/N1V4B1/lly85uEx3wPkQozhHH8MC
	K0vik43f+WFcsW1EkJ+7LWHKddC6sG/VFYQCwGS0usRxdRuLBuvTF9jmYPi9BgY23siUEtiPJkT
	KvhxhMlfVlN/AXZfnuRPzCkB+fCJJWLL9UYohTHCsUIg2WxbI6bvcLARgB7yZc13nnbpiJis/wP
	ICwEmvAaSfSjVkHtNDTeaswUlX/tZXP38PXkfA9R8KNDoDvsadLO6hiw==
X-Received: by 2002:a05:600c:4e0e:b0:4a1:da58:1ee with SMTP id 5b1f17b1804b1-4bb88938dc9mr802113795e9.31.1796160944658;
        Tue, 01 Dec 2026 13:35:44 -0800 (PST)
Received: from threadripper-fedora-workstation (cpe-109-60-83-214.zg3.cable.xnet.hr. [109.60.83.214])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884911e3sm1283651735e9.6.2026.12.01.13.35.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 13:35:44 -0800 (PST)
From: Robert Marko <robimarko@gmail.com>
To: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	andersson@kernel.org,
	konradybcio@kernel.org,
	abelvesa@kernel.org,
	ilia.lin@kernel.org,
	rafael@kernel.org,
	viresh.kumar@linaro.org,
	ulfh@kernel.org,
	lgirdwood@gmail.com,
	broonie@kernel.org,
	angelogioacchino.delregno@somainline.org,
	devicetree@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org
Cc: Robert Marko <robimarko@gmail.com>
Subject: [PATCH 0/7] Add APSS CPRv4 support for IPQ8074
Date: Tue,  1 Dec 2026 22:34:13 +0100
Message-ID: <20261201213534.343361-1-robimarko@gmail.com>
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

Add Core Power Reduction v4 (CPRv4) support for the IPQ8074 APSS and
connect CPU frequency scaling to CPR voltage corners.

The first patches document the controller binding and add a CPRv4 power
domain driver based on the CPR3+ work by AngeloGioacchino Del Regno and
Konrad Dybcio. IPQ8074 support adds the calibration data, AC and HK
speed grade selection, and array power mux control.

The remaining patches attach the CPR domain to qcom-cpufreq-nvmem and
describe the fuse cells, CPU and CPR operating points, and controller
in the IPQ8074 device tree. The HK10 boards include the PMP8074 PMIC
that provides the CPR supply.

Signed-off-by: Robert Marko <robimarko@gmail.com>

AngeloGioacchino Del Regno (1):
  pmdomain: qcom: add CPRv4 power domain driver

Robert Marko (6):
  dt-bindings: power: document Qualcomm CPRv4
  pmdomain: qcom: cpr4: add IPQ8074 APSS support
  cpufreq: qcom: attach IPQ8074 CPUs to CPRv4 domain
  arm64: dts: qcom: ipq8074: describe APSS CPRv4 fuses
  arm64: dts: qcom: ipq8074: add APSS CPRv4 and OPPs
  arm64: dts: qcom: ipq8074-hk10: include PMP8074 PMIC

 .../bindings/power/avs/qcom,cpr4.yaml         |  127 +
 arch/arm64/boot/dts/qcom/ipq8074-hk10.dtsi    |    1 +
 arch/arm64/boot/dts/qcom/ipq8074.dtsi         |  219 ++
 drivers/cpufreq/qcom-cpufreq-nvmem.c          |    2 +
 drivers/pmdomain/qcom/Kconfig                 |   22 +
 drivers/pmdomain/qcom/Makefile                |    1 +
 drivers/pmdomain/qcom/cpr4.c                  | 2314 +++++++++++++++++
 7 files changed, 2686 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/power/avs/qcom,cpr4.yaml
 create mode 100644 drivers/pmdomain/qcom/cpr4.c

-- 
2.56.1

