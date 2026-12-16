Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797423950;
	b=mLqQcvVMG18lgwGZavVG9ZH4pUrxqRFs/Q85l0iDPQTXFsfDmyT/2FepfAarjCEYGEZF
	 huSAaf3Q6MdQSmmng3O8pY8ARpVIvTNwsdwaT3CCk7mn9IB/18lE2iy8bX84WF+TLXEiD
	 T03jF9pYAg15hJ/Jp1BiKlMGBzstQsg7FdWO3I1QzYGi9q7Jl6D9+opJ/b2r5GJnhB1+4
	 rFAtcagNt0Y8rRrRDG/X0uQfP7x+rvG3g7FRRYfThD/uQ+N57zZoNhXQOBGzwdWx95KJC
	 cCGYz1fVdO8kTftjKy0tDRdSeUzPtJd3TUhamxUh3GpxwHiDuzxwdmfVrFbhy7uw7CQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797423950;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=HbUTNGkwrl8Kq9EgIH2/KVKnKSsXYUt5Jb1ZRj25D3Y=;
	b=W5Shjqc46FOR09YSpNCP8He4UUkFshAaGuycOpQkCm75bPT6rN/cy+CP+1CFST4XmZbQ
	 mXVggtE216YT1NiW1X3y2CnTirf60FeB9hBZ3T/S2pdxlHKl8wNoCO+TsDmpIRkGoCnX/
	 lOda/V2IUkgXuVPDU5hSZ1OcjK+ZRwDzGds5XaDG4AYYOJJOxh7Gcqkcytl53iAjcgkY4
	 mnfB0kp4LHMTZJB1pv4HJnsU5FBAIODxi/cC2MkOyI7ATcVOcHM0D7eGZSS+gXD19yK6c
	 UhY/z6TUa2gtR8n4l26cpEpm1GZRRYMJXYgTKMEKuPlqEEJZU8LwOol+kAB+hdKEfqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mYLiJMpk;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N2NK40dW;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 503B0606A322
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 12:25:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 503B0606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mYLiJMpk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N2NK40dW
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbfH0900152
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 12:25:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=HbUTNGkwrl8Kq9EgIH2/KV
	KnKSsXYUt5Jb1ZRj25D3Y=; b=mYLiJMpkpef10XAf/cCWxyB6csRIx0HJWTwzrN
	WsMSBe25SQjv0CHhjXu3gN1TGZyNfZOL/k6WrLCj9QZkTE0ocuyZfAMc5/yHVf6u
	eCRJrnvc9p5R0YiHkWgmFWeLK0RFnHtEGRIqHSm15XZOwBlYbd0fwACktO/JyZ/R
	Bj1jPDDzEViN/PRUC4ClZdc1TanpBm5ov4f8aOVLv6TmmZYucApPNO1Wz+bMB5yI
	5TX4LoUNh1+snjhBoiy5cOPxK83z4ltz1QET7JQYgAYh8lsb39CFD6g9n6a/RnDT
	5iDVjTtEVPZE5YqnABA2hvYCBd1TtT/ZUmImgO0lHIwAot9w==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkmw1ssk9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 12:25:49 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b40e7f4fa2so2468713a91.2
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 04:25:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797423948; x=1798028748; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=HbUTNGkwrl8Kq9EgIH2/KVKnKSsXYUt5Jb1ZRj25D3Y=;
        b=N2NK40dWgxpevesgW1fvMhgF+vrhfWsWudJNQkrz0PdUNsJO3/nyJapHzO04g5zC5p
         xz8oZURCAL2bA8TY4k4V4IFT66UqJqnY4krWqFPKdmYMyrZ9GH/cDYI+3kJAvYFsKwh7
         4G4CAVBDO6dNh9WX8kcPlLF9/nEelvxy/ZC1ctIGQz4UCZcSwL5mFbYu8K2AOob+DLVG
         XKvc+6Ehsyv0RQpZPDFOehpwal0uNAl4RQkjSO/T9CTUFGVInON4IsuuuzE/wDmubdel
         Yr98pacGxdoONH7JqcqH1Un4pYSzpxVn76k5vlFtsXh+iX+oOuTcsoOOe+CCmrKQyDAE
         XqnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797423948; x=1798028748;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=HbUTNGkwrl8Kq9EgIH2/KVKnKSsXYUt5Jb1ZRj25D3Y=;
        b=DPZ3gDMYrBkHJBgU1tHIrL3CRAobSNbPCLm/PW/fmgrHId3qs6wWrGnzpURZpagCAG
         nmwuWkQkpH3qmLiQyhzdUkG0RimAfIaiAuewr9Elz55wLdUJXIVbFHQjbzx5yYkBbE+Z
         uj6k2FJVeuT+8wg1CesZb0xGb6CyT28kLJ1KY7UMnTNHNaRGwkSsySfyRJ8EDNRXV3Tm
         ajrUo0t5/SWfy0aCWFc+4/lq4HyVGlMnqKNPD1xYLOyXKxZbbKP01osnvG6SOR5GcD5s
         H6Y1xuY9nU8eHPbtWGFfrQs4y5OrQVSRpG4mxLYz7lHaYWPDBADkX2Ya1cF7eFQJp+UX
         vIsw==
X-Forwarded-Encrypted: i=1; AL+hErFu5BuS7e1kYnUBLwUsK78sFz9QGXLcJas43rUTJrnebSHGizCGIopQINXc8Ja+jY4MdLALtQsoLiEypDHm@vger.kernel.org
X-Gm-Message-State: AB4q+uF9Isf3x1uA2PdTwWprkPUw3PWGolGzgrw7RzwINMfR+nudscED
	bkA+4Wm+kXk9yoa23IyIMzUVkTUMzy/ZprE8liI8469MKoGELMzjar7GJ7QPvfg/sNvYnyUcSgs
	1cTpP0DbBkrzKtNpXripDX+NPqU86MYi89FL3boCFYT1LWZ4qiaCyZgBhWOiClloSoLv2
X-Gm-Gg: AZFdTZelpfpyu+cXAqsaZh2OygnjKmR5bgIKM8ClMpfvzzFRv/LactXoAJMDPWN7OAz
	D34eE8PapIizsObld8YmVz4+XfyYrPas6HrkL3wQTHfRB83es7mZb9tiNmwg9hNZ9CrPE0fz2Xy
	D5f41VpXL3rSkkrGqNqiBdwR6lt52dOt81g/bAfYodyMziee09SgYV3hQ+bbMh6O64c4w4xHWvU
	Nw9wPTKjP8Qu6gZGo8L6qRUYWY7ZAYwD2y5LtLkQ9ZEEXZfSksSCJKW2WwefHGsSzUvcsyLG0eA
	lR/VBo+YDKYu2WqS9EQF4TOUnAu7RbhbZapiT9Ota7cYm9LL9nzZdUZPZAHBJt0DtWkqWEO/TcF
	Gs6OVXcOP6vD0+IRgH2JhKc6G/kmpMa+ZLPeG36pQHj8ukwjlCrvA2R9ezdFkpLlD8Tp6NxGub4
	Zxg7rVoTdjHL60Ge4=
X-Received: by 2002:a17:90b:33c3:b0:3b4:9a2:9a2f with SMTP id 98e67ed59e1d1-3b94c973c7fmr1766290a91.14.1797423947907;
        Wed, 16 Dec 2026 04:25:47 -0800 (PST)
X-Received: by 2002:a17:90b:33c3:b0:3b4:9a2:9a2f with SMTP id 98e67ed59e1d1-3b94c973c7fmr1766254a91.14.1797423947418;
        Wed, 16 Dec 2026 04:25:47 -0800 (PST)
Received: from hu-imrashai-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b935319f81sm10253467a91.16.2026.12.16.04.25.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 04:25:47 -0800 (PST)
From: Imran Shaik <imran.shaik@oss.qualcomm.com>
Subject: [PATCH v3 00/10] Add support for Qualcomm TSCSS hardware
Date: Wed, 16 Dec 2026 17:55:35 +0530
Message-Id: <20261216-tscss-v3-0-28cc093b4321@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAD+DImsC/22PQQ6CMBBFr0K6tqRTW0tceQ/jAttBmghIBxoN4
 e4WRFduJvmTeS9/JkYYPBI7ZhMLGD35rk1hv8uYrcv2hty7lJkU8iCM0HwgS8SVAlcoZQHRsHT
 7CFj55+o5X1KuPQ1deK3aCMt2M0izGSJwwa+IDhQaqUGcOqK8H8u77ZomT4Mtoih/MIAovrBMs
 NOVNlqAUNL8gedPrYD9mL4atm7z/AaU1ST28wAAAA==
X-Change-ID: 20260705-tscss-441d844c1ee7
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Richard Cochran <richardcochran@gmail.com>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Eric Dumazet <edumazet@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Eric Dumazet <edumazet@kernel.org>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, netdev@vger.kernel.org,
        Imran Shaik <imran.shaik@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0OSBTYWx0ZWRfX6fQZg+aNVgw9
 MP4cMVdvipIyW3o4k62HJtM/57yCzyJvNo3C0utMNfoeioKrQE8d97fjksF6TEPseZn4K52o6H7
 3JcNDNKHRZaN3tQI+ajAPYH5eCiGs8+jY4XSQ8Ifqnj+vwhshwypPLVE1eheQ6+ThTGw1ZXT7vC
 qB50irqh8CUXMVWDhi3lAMmjzbdjamUcj+/LgSyYwRf8gedzENyfZgYP3xxHv11aoGkvzczPjNq
 3L9rzvo3m2ue2+MKD/yTsCv2OLzup40U0/YO1mVxgN5yDAJMTd8R+gaIunyyRxiwkVHsJ24IHQu
 l4Q8XK/VgyaoC0oqE9X3B5czphHi0dk7VP7tkgzMXy2eQhzHNoN9AsTX+jgz+whpx+b5cH7OTQs
 zfF5VK4zPa5ATQF06G9JL93xekRhpoEX4IOZwO9t+jdZChR9JfG+p/h3iYdHXQWxUpgFbuqz+Ai
 Qovxa81lrWUAkUXfvVA==
X-Proofpoint-ORIG-GUID: SQe_F5LctDUJBpbz-_UK5A3zbDnpzE7E
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0OSBTYWx0ZWRfXypxzhB10YvcO
 ABTIp4Aw6wjsQ5AEUghPn7BtSNpbpWT6EEgAqNeDAwW45TL9+esGPYskgnMoaLqXChGvi9xgDFk
 y1+EgUmEfbVvvLX4VMpSmqm6hx8iDio=
X-Proofpoint-GUID: SQe_F5LctDUJBpbz-_UK5A3zbDnpzE7E
X-Authority-Analysis: v=2.4 cv=LpcHWXdc c=1 sm=1 tr=0 ts=6b22834d cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8
 a=J1Y8HTJGAAAA:8 a=20KFwNOVAAAA:8 a=CLs3rlwnB2RECI_rIAYA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22 a=FO4_E8m0qiDe52t0p3_H:22 a=y1Q9-5lHfBjTkpIzbSAN:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 lowpriorityscore=0 clxscore=1011 malwarescore=0
 phishscore=0 impostorscore=0 adultscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160049

This series introduces support for the Qualcomm Timestamp Counter Subsystem
(TSCSS) hardware, a time synchronization subsystem present on Qualcomm
Lemans, Monaco and QDU1000 SoCs.

TSCSS is composed of two main hardware blocks:
 - Timestamp Counter (TSC): a free-running hardware counter that provides
   continuous timekeeping for the SoC, and is functional with a GCC TSC AHB
   config clock and a global counter clock. The TSC counter resolution and
   supported functionalities vary across SoC variants.

 - Event Timestamp Unit (ETU): It captures TSC counter timestamps against
   external hardware events. Each ETU slice binds a slice identifier to
   an external event selector, and the ETU additionally requires its own
   clock, pinctrl along with either a per-slice interrupt (QDU1000) or
   a single summary interrupt across all ETU slices (Lemans and Monaco).

 +------------------------------------------------+  +------------------+
 | Global clock controller - TSC AHB/CNTR/ETU CLK |  |  EVENT_IN[0:15]  |
 +------------------------------------------------+  +------------------+
                          |                                  |
                          v                                  v
 +----------------------------------------------------------------------+
 |               Timestamp Counter Subsystem (TSCSS)                    |
 |                                                                      |
 |                   +----------------------------------------------+   |
 |  +------------+   |         Event Timestamp Unit (ETU)           |   |
 |  | Timestamp  |   |           0x01C90000-0x01C9FFFF              |   |
 |  |  Counter   |   | +------------------------------------------+ |   |
 |  |   (TSC)    |   | |               ETU Slices                 | |   |
 |  |            |   | | [Slice 0]  [Slice 1]   [...]  [Slice 15] | |   |
 |  | 0x1C80000  |   | | 0x1C90000  0x1C91000          0x1C9F000  | |   |
 |  +------------+   | |                                          | |   |
 |                   | +-----------+------------------------------+ |   |
 |                   +-------------|--------------------+-----------+   |
 |                                 |                    |               |
 +---------------------------------|--------------------|---------------+
                                   |                    |
                                   v                    v
                         +----------------------------------------+
                         |    per-slice IRQ  (OR)  summary IRQ    |
                         |      (QDU1000)            (Lemans)     |
                         +----------------------------------------+
                                             |
                                             v
                              +-----------------------------+
                              |   Interrupt Controller      |
                              +-----------------------------+

The address offsets shown in the diagram above are specific to Qualcomm
Lemans SoC.

The Qualcomm Nord SoC additionally has a timer register region used to
generate a periodic pulse in sync with the TSC counter.

This series currently covers only the TSC block driver functionality; ETU
driver support will follow in a later series.

Signed-off-by: Imran Shaik <imran.shaik@oss.qualcomm.com>
---
Changes in v3:
- Introduced common qcom,tscss.yaml ($ref'd from each per-SoC schema) [Krzysztof]
- Updated reg handling to keep all the supported devices by default [Krzysztof]
- Dropped TSC specific example and kept only the full example.
- Moved ptp node to nord.dtsi and updated nord-embedded.dtsi with clock
  resources [Shawn]
- Rebased onto next-20261214
- Link to v2: https://patch.msgid.link/20261108-tscss-v2-0-d5f575010427@oss.qualcomm.com

Changes in v2:
- Fixed SoC names, and updated bindings as per review comments on v1 [Krzysztof]
- Added ARCH_QCOM in Kconfig, fixed the probe() and remove() order, and
  used dev_err_probe [Krzysztof]
- Dropped the unnecessary "inline" keyword [Jakub]
- Added support for Nord and Shikra SoCs, which support continuous dynamic
  dynamic drift correction.
- Updated the clocks handling.
- Link to v1: https://lore.kernel.org/r/20260727-tscss-v1-0-beed14e72510@oss.qualcomm.com

To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
To: Richard Cochran <richardcochran@gmail.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>
To: "David S. Miller" <davem@davemloft.net>
To: Eric Dumazet <edumazet@kernel.org>
To: Jakub Kicinski <kuba@kernel.org>
To: Paolo Abeni <pabeni@redhat.com>
To: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>
To: Abel Vesa <abelvesa@kernel.org>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>
Cc: Imran Shaik <imran.shaik@oss.qualcomm.com>
Cc: Taniya Das <taniya.das@oss.qualcomm.com>
Cc: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org
Cc: devicetree@vger.kernel.org
Cc: linux-kernel@vger.kernel.org
Cc: netdev@vger.kernel.org

---
Imran Shaik (10):
      dt-bindings: ptp: Document the TSCSS on Qualcomm SA8775P and QCS8300 SoCs
      dt-bindings: ptp: Document TSCSS hardware on Qualcomm QDU1000 SoC
      dt-bindings: ptp: Document TSCSS hardware on Qualcomm Nord and Shikra SoCs
      ptp: qcom: Add PTP driver for the Qualcomm TSC hardware
      arm64: defconfig: Enable Qualcomm TSC driver
      arm64: dts: qcom: lemans: Add support for TSCSS node
      arm64: dts: qcom: monaco: Add support for TSCSS node
      arm64: dts: qcom: qdu1000: Add support for TSCSS node
      arm64: dts: qcom: shikra: Add support for TSCSS node
      arm64: dts: qcom: nord: Add support for TSCSS node

 .../devicetree/bindings/ptp/qcom,nord-tscss.yaml   | 120 +++++
 .../bindings/ptp/qcom,qdu1000-tscss.yaml           |  99 ++++
 .../bindings/ptp/qcom,sa8775p-tscss.yaml           |  97 ++++
 .../devicetree/bindings/ptp/qcom,tscss.yaml        |  78 +++
 arch/arm64/boot/dts/qcom/lemans-embedded.dtsi      |   9 +
 arch/arm64/boot/dts/qcom/lemans.dtsi               |   9 +
 arch/arm64/boot/dts/qcom/monaco.dtsi               |  13 +
 arch/arm64/boot/dts/qcom/nord-embedded.dtsi        |   9 +
 arch/arm64/boot/dts/qcom/nord.dtsi                 |  10 +
 arch/arm64/boot/dts/qcom/qdu1000.dtsi              |  14 +
 arch/arm64/boot/dts/qcom/shikra.dtsi               |  13 +
 arch/arm64/configs/defconfig                       |   1 +
 drivers/ptp/Kconfig                                |  11 +
 drivers/ptp/Makefile                               |   1 +
 drivers/ptp/ptp_qcom_tsc.c                         | 598 +++++++++++++++++++++
 15 files changed, 1082 insertions(+)
---
base-commit: 18bc3012f24ca15c0650f707cbaf55e49d3d64f8
change-id: 20260705-tscss-441d844c1ee7

Best regards,
--  
Imran Shaik <imran.shaik@oss.qualcomm.com>

