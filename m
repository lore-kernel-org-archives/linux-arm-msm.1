Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798649569;
	b=v37ztFK67gt/VZWgQGUP//+aGN/0GJrJzcAMGtCghjh+B2/la+TAxLFgtnHR8RDiGedT
	 0tap7q3rmzPVdhTj68uJH9MMLuyhvFgtrphCdnctOYWwW10i319XIaZ5GMaat8Aj27lu6
	 dvxv0wfe2yupH24gRgl2eUpboMIr27WkzQz8lbrBOdAJWYOTKFua9GH6RLYNmCeu7mfan
	 Nf1jETbcfhQcF8ftMASAh6p/1yjIfR6mKl86cXOGgZ1/rx0nRw8dx4V95Rc+McPYoLrdG
	 AyiW/wttbt5QWFrgXrBBX5sMT4RZIlOny0ByOEsnocsmtgApB0iWim1gkZu0ETL5Kaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798649569;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=UXX/Bc/bJGuBx9VWYXiyhM0a+e4+OCliYBEUGFx5joE=;
	b=C+VjY2Ihi6kj5Rz92RvcUqSAcSccQiUm5qScEnwM0xn0PYOfEG6ZSJY6LiAnXmF0LNOw
	 GRO0F+h5TLlMxa+nKYCLQLNbMJT5RK0RrW+sjEyKQWPlMOwZX7V9v2FR4tFSmUB5ni6n5
	 4HP8ON6328ECQaytgKLY8FCc4ADChlmI3HLC/H7YT/dtz3/zQ9Fzigg/MKelzIe4vDWtU
	 dISn7TVnP3zm7V1NtjHiCIwqxWlCfoFBBbylAxNmxfLZfEyNa0FqX6Wgvwl2R8NeQCrYH
	 MnMHrfx81D07rs9BScSxfP1CiAXGmLXF4u5NNWzQSXZN14+bScQKX2rbT8SY7qXqdNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Qkr048uc;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Es18W+ke;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B561B606A31F
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 16:52:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B561B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Qkr048uc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Es18W+ke
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BUGqFSo2332546
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 16:52:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=UXX/Bc/bJGuBx9VWYXiyhM0a+e4+OCliYBE
	UGFx5joE=; b=Qkr048uczpDYbD5WA/fp9QeVQvrXaAoejTccWgQcyycoQnuJAP/
	PEUYTCXN109H81zm5wB0gg+hzWdnA09iO3LUSvdnwJGIkeM5GJI8wP3kWDZps33/
	kMBwlHN2tow/OhlAGIFl2m5PKcsuuH9B6KGTBr8meu/cvusgkT9r9cCCz2Io938s
	Vj8OQfLCZG8sHXFPSgQVvGCCgs0Fj8fg/u2z7GWjzjIlA8T0H7kVkjHwm56C0zpO
	iUWLwsNCalvhRpu0p9iouKxlyV3OWsZa078omnbKFB5oInjTCfaJLJSQfwCYkgOE
	bHW4rwWpamxRLpVusNTewRWUvlF2AHiU0Dg==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvuaysywj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 16:52:47 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8eab13d75efso4225201b3a.3
        for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 08:52:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798649567; x=1799254367; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=UXX/Bc/bJGuBx9VWYXiyhM0a+e4+OCliYBEUGFx5joE=;
        b=Es18W+keZwZ9TR/AN+MIswM7Eha+5EES+5+mHB7VaV9pD7Wpeo9U3SHjkkMfNZ2/BY
         Es7ia6tBe/yapkXOt3Kc7HnQ7MTiALDN4pkLBPGEAQhbCPuJWbJEk0OaTvwrPWloO3qP
         3viIBUjoWi04X+IpTbjZMPfFjv/ZiWF+TkhksI1iX3nTLZmmuUzc8K3D1YpMnB5tj546
         Cq3lg+sDlO5UzD6B63cpbRoWy6x5r2BqyIzJ2dB/GMmbUVHZ6ZIOm6+vbspigAYHBrdz
         LWFWUdZk2/kM053yiIEOrUcqzCOoOrjWrqqzHjGix9JHB/hzAukmBNO6UX2UIwZPwPEE
         WeSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798649567; x=1799254367;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UXX/Bc/bJGuBx9VWYXiyhM0a+e4+OCliYBEUGFx5joE=;
        b=HGnsbIAVn9jZ2XxinmbjF1ZukFoayFO9MBCWJeKDHy1qeioAyGElSySSSUlmSsF7hN
         p12Um20nGQGguF9eLhjHys1ZptpAqmj3My6kvss/SUGpfaTj+mFlcTPE9PxJbZJ1+mGI
         W+npUXKsb23NFVyNirdWbYU4KX4Wt98kIPMESGd6el71CrCEeZMYkl99wY5ukel5L4jf
         Xb3bmsO8gbHlw3viG7IsPV2HGRTHp23BXpWisfEXDXCG4iYe2mPx4LyzIt2p5VPpoUgs
         rFTiLzLzqQcf9u6CHUSU4RUyZ7xgiMtQbt16TEc177b+E8bSlahzQCdATW/Rud+oASsh
         XQIw==
X-Forwarded-Encrypted: i=1; AL+hErFocpINryMHpvLylhT4Cm6QQ+Z1wEXV7wgYeC3iuJMIL/Qi/QjHk6YuAxFrI3LEM/2PoYFGYjstNkY5Abmw@vger.kernel.org
X-Gm-Message-State: AB4q+uEq70Xm8ExCWKJxNPALQUlLAIiiEDb+Cb+dUn+KYpJ6Qpe/Bw31
	rT2nEe9qBKPtn2H3kYaa07J1/c7Esw/po0J6avXbKeovEL8hw5k/eHeHcWs3XPiyR3nmNYUNQSi
	WPZJyriLNGK8WXxBY1AkCjAe5327fpQ0aRTqplaQyA9xYzSCypjUsPcDZ4rZSsBUaOa+g
X-Gm-Gg: AZFdTZeWUZYQUcPCDQqqhzabwjhAsCK4mD52haZQtBFju4YwCs3hgDOnpT0g1pSWIkF
	+Ex9e5oX2VNum7kWkBBoSbYB9rejxCv1/ckfrQU0RRjJ8m2VY/Zd/3SocCbXKF8AU2oCmCCPg1w
	3b6ctO42N7Q7zjgP5X+QoEr4ufA+StEYt7oxKR6pAoI6pwJo7nHTGF5ri0vp0WsTh85IjV/yZ4P
	gOFuWxUqMauB1ZZThYjtv2CuXgSVvOBlLJ3w3D/DKTQhKFYx8gQQIPs5exqIriIf/PQc9BBpH2r
	MgMBPfYGNs7/jAORLdd96GjPhrMnLiLkdGkEj8MExfB4YHPSySctHJtcnIXuSKANduNNWTleTQ5
	G1YMipbFksVxCQ4CD0XNJa9tqGyUBAMZAlfDnwBzQXKeJD29hRIDFld9EvvXw0cL63PV2mY/Ms/
	59IwZzRJYPKr1EsjFqDuO3XBCvHo1pv4TfDYH5C68IkzhZzAcByzjzatspnVO7R1VIm+JDfVEQS
	cE=
X-Received: by 2002:a05:6a00:600b:b0:8f2:39ff:820f with SMTP id d2e1a72fcca58-8f274d806e0mr19891860b3a.15.1798649567146;
        Wed, 30 Dec 2026 08:52:47 -0800 (PST)
X-Received: by 2002:a05:6a00:600b:b0:8f2:39ff:820f with SMTP id d2e1a72fcca58-8f274d806e0mr19891851b3a.15.1798649566682;
        Wed, 30 Dec 2026 08:52:46 -0800 (PST)
Received: from hu-rsargar-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623aa64sm24854615b3a.10.2026.12.30.08.52.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 08:52:46 -0800 (PST)
From: Ram Sargar <ram.sargar@oss.qualcomm.com>
To: devicetree@vger.kernel.org, Bjorn Andersson <andersson@kernel.org>,
        linux-arm-msm@vger.kernel.org
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Jassi Brar <jassisinghbrar@gmail.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Ricardo Salveti <ricardo.salveti@oss.qualcomm.com>,
        Komal Bajaj <komal.bajaj@oss.qualcomm.com>, mfd@lists.linux.dev,
        linux-kernel@vger.kernel.org
Subject: [PATCH 0/8] Add RTSS IPC Device Tree groundwork for Lemans and Monaco Qualcomm SoCs
Date: Wed, 30 Dec 2026 22:22:31 +0530
Message-Id: <20261230165239.3626774-1-ram.sargar@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDA2NSBTYWx0ZWRfXz4K9upWuB4nX
 lDv1MdSBZ2c3TVGzeUOq0EXDFZ8KVxA1enJewnkdNTrYwmgNU9Zh5Ohd+dx++1XZqOQ1otez+bZ
 4Da1g6faiCzL/QnGC0RdZqtpRbvCpAY=
X-Authority-Analysis: v=2.4 cv=cMx1IVeN c=1 sm=1 tr=0 ts=6b3536df cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=SY4-wZqyWy8tLEPKpYEA:9
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-GUID: SWINMyBQpKFgAgaZb-dUqcKV_akVRfO1
X-Proofpoint-ORIG-GUID: SWINMyBQpKFgAgaZb-dUqcKV_akVRfO1
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDA2NSBTYWx0ZWRfX+vNoRlSv8LhR
 TFVkiXNLBp67na5fwAoJ77rHn2iXGs/76Bzk6uhuegh1t9hAgVg/mp447yPmiTXjNImb+Etegym
 phsKs8OLnuuqe679AWm1BCKjqpNX9UUNw3yX0xonAwdIfcsp4VCtXAQeDWI0To/vcf3TEHAI5Tp
 0/mDbm0QgI44NpFh7fooIM8/h3ETrnMrhB3kC6eBuXQrZSvXXbvy5jTbiBbQGJRxrYX3aHdZyRC
 Y78PRkknGTVeTQR/0+6OVKFpuHA8lqIs1Tq7xWZU35w223HlTpk/VDVcfd0xaxTN+sHwT4F/KrK
 +/ZEN0zv/LsQdczGP3UNKllm6+OgRRfb0cfUHSOEiD5aSsUHtzyqYSoZAVIzufJ/oTVlFtDjcn7
 xEUv376A6vTfL3SjjK5n58sGn0vcnoTUD7WCSKyRNWgVKZlLrsPoaXmqtNja+kHNCWVrzeCupiZ
 ml3CKZxnkciJ4GIN/+w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_04,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 priorityscore=1501 clxscore=1011 adultscore=0
 malwarescore=0 phishscore=0 lowpriorityscore=0 suspectscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300065

This series adds the foundational Device Tree hardware
descriptions for RTSS IPC support on Qualcomm Lemans and
Monaco platforms.

Both platforms provide dedicated inter-processor communication
hardware resources, including subsystem-specific IPCC instances,
APSS Shared Memory Interrupt Notification Unit registers, and
TCSR request/response registers used for milestone communication
between the HLOS and RTSS subsystems.

The series introduces:

  - A Device Tree binding for the Qualcomm APSS Shared
    Memory Interrupt Notification Unit.

  - RTSS Cores related IPCC client IDs used to identify
    communication endpoints within the SoC.

  - The RTSS IPCC Compute L1 protocol hardware instances
    (ipcc1-ipcc4) on each platform.

  - An extended TCSR syscon register range to describe
    the additional request/response registers.

  - Device Tree nodes describing the APSS Shared Memory
    Interrupt Notification Unit on both platforms.

These changes extend the SoC-level hardware descriptions
for inter-processor communication between RTSS and HLOS.

Boot-tested on lemans and monaco hardware with all the
patches applied, no regressions observed.

The series is limited to Device Tree bindings, hardware
definitions, and SoC-level descriptions, establishing the
hardware description for RTSS support in upstream Linux.

Ram Sargar (8):
  dt-bindings: mfd: Add qcom,apsshm-shared-intu binding
  dt-bindings: mailbox: qcom-ipcc: Add RTSS client IDs
  arm64: dts: qcom: lemans: Add ipcc1-ipcc4 mailbox instances
  arm64: dts: qcom: lemans: Extend TCSR register range
  arm64: dts: qcom: lemans: Add APSS shared interrupt unit
  arm64: dts: qcom: monaco: Add ipcc1-ipcc4 mailbox instances
  arm64: dts: qcom: monaco: Extend TCSR register range
  arm64: dts: qcom: monaco: Add APSS shared interrupt unit

 .../bindings/mfd/qcom,apsshm-shared-intu.yaml | 38 ++++++++++++++++
 arch/arm64/boot/dts/qcom/lemans.dtsi          | 43 ++++++++++++++++++-
 arch/arm64/boot/dts/qcom/monaco.dtsi          | 43 ++++++++++++++++++-
 include/dt-bindings/mailbox/qcom-ipcc.h       |  4 ++
 4 files changed, 126 insertions(+), 2 deletions(-)
 create mode 100644 Documentation/devicetree/bindings/mfd/qcom,apsshm-shared-intu.yaml

-- 
2.34.1

