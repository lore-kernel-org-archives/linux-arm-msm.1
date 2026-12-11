Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796997465;
	b=KCK9p+eJSosgrATWaGe+lF0oi45Qc4zz0Kje/fk+MjZ8VY5AbTGDPovvSkzFPEDV2Eow
	 tRDTdU+r7MSwWwwBLRJsuE0us5EcUlMG6bFb2cnu57ctO+d5H5nJpfw1Vh1yVQcahRVqH
	 TndOWanm5koTYD9YXE2Pr03QCIhMQDl43CtiWVJllEwf6z5Kx3E3RAbE9bx1IFO9rKtR8
	 NYEoofqbzG81qukG/jImisLxN4E9e9UiRGm/fuxrXX+s78Eu8kRmLhF7WkZd3dfZexQQv
	 UymaP6hYp/ON27gAWeuFQgNzGLCr5pknK7fTeI57DZjIKH+k2pgodttrOOtRivn1Ajg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997465;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=an6buILJQeglFSQ7ueor9kintTCjaYs71TFq2/W3ThA=;
	b=KOLLOjpHAZAAsfuHRdFBe/gDekPWnUyuFBXZ+mj629/ZcW8jTzYGV7rx/mzbBIxACD20
	 jMP6Y5ZalC5qiWYwosgqDFqVvab3+/cc7UKBd5om8CcUbMYj50i3L0VURzgKqVQeRffOn
	 F15Kw7m9Uy9rt/mRbC5cLxhl++oVW3cF611NC9F5nZQ3Ltg7lEeg0Ql8cYO4dPdxY4IDo
	 XUHM2Fa4zKzHN4asawkfZ5zRsHkhAzJW48UC8YfWRt2maF6Gcg/X/uEcg+A7bNQPw5BRN
	 M/a4Za5V422kR4C3XX5hQXwhLqvzSzlsc21jqq+h6jUCqe2JYi0/STy/8W2ISXlHuHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MZR7b1KO;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZNOeCVfY;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3962D606A32E
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 13:57:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3962D606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MZR7b1KO;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZNOeCVfY
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pRbT3882603
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 13:57:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=an6buILJQeglFSQ7ueor9k
	intTCjaYs71TFq2/W3ThA=; b=MZR7b1KOcraeHY2WahnpPNXwevqax4J1Fu4Wu2
	vbOm1WJgK3DnANNVjjTEVjIh3h3TYjE0QEHTdrWn6WYk2UhDvLPZkDIk/52divc1
	QiVPl9vj0VY7ZoSBE2qZLrBQNVufefiGbvwdfacB3vT0udtw/uswiymMCt1Mc5+E
	DZfuyabmxt0/Knlb3DVbnlkDnpglRcPIkbQVNVMfWCSzZS2wDQAQrtEDF8l44wIz
	eNXN3EYeVm9bfJIQoItZkywODMvnS9gthBTI6xGicmuMi6hYYwkQYEP6J4FYRU7Z
	J5KSF9v9Q82Y5FtdQ9o14RKDVMaQCkjx5zzRoaxZSH8yfeTQ==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbsv1j4u-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 13:57:44 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8e3cce972adso981973b3a.0
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 05:57:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796997464; x=1797602264; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=an6buILJQeglFSQ7ueor9kintTCjaYs71TFq2/W3ThA=;
        b=ZNOeCVfYvEt8nvLWUow/tURboT+OQDlGYf3XlrqPSm/z42po2KgI+LVU5tO4Q+cQae
         zyYDQvSr8gRETkC3wC3LpFg91Pyi8ZVB5wlEP3ciDEbfACDdnepaJqxQhJmtyjTYsB4d
         3Jj52f7ijbGaRxmb7uaHwxlhiwY8un1xK5HxWMbEA867dOqfeluo4eGvurJ3Vp5iMPsp
         t8h01CHoaPKVxUDjz5LXrojp4mvjgSk7mKFXBJBTanXZYvekIsLhRLmPdTgiPNE2Bn3T
         1X9yHwuJvo8YtvGsoWYVPMlLZEH6P9aCCvzWa/3X0827aWouL+juLbXe0xbuHp+EkouZ
         PDtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796997464; x=1797602264;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=an6buILJQeglFSQ7ueor9kintTCjaYs71TFq2/W3ThA=;
        b=uQChfEqbMs2kbRzH9i4tuoc0qoGFtsBaQO+NE+AuTNeke5smVPhg1D8IGWkSZi3Qhy
         LmuC4k+/TMiDmWkfoX71rqeaQV0ayMij8SMAAG6FmePWeym6t/hmUhRjBCX3DA6jjlQr
         pCnZm5teisyz2SGpKJ4wzybmhI5LW3Lis0zwKuHDC6fXKrtmMIpe8J2CTcKFtmFg6vc8
         IZQqu9RY3BT43a63Tgb24ZYID3zRixtr8CIKqOw+oqWbWdqSxgUQlA+HoI9+apNIWOw9
         V4lS1b/t4wU1xXTc+5u9wrYqhfZK+dkowacp7YQ3oJeL2Eiu0HJPw4fDq12aeLyT7TBH
         o6fQ==
X-Gm-Message-State: AB4q+uHYTcZGZSP/3ruLm1/4wKEtRYPvWbANm3pEVWUNgedmXWLlgifS
	bZAE3VYGNS2wwTJAzxBk6pkdYoM4h9+98GTABdkenILLGad5UKpmODB6ojJcCgbV3U+zg8IbUTC
	DtgkzzjNknnbXS3M2NSDZLvHQSOB4gfIsigjTHEPTPF76O7+LH3KydY5Wwv9PIY+OBAkZ
X-Gm-Gg: AZFdTZdUAq/XVg0T+oiLh/vNfnLzQXcDBKFJcw2Yr2hn1zEHu7zJuKqwfQ6dKyT+1tz
	D/ZQPmqxX3MhTFLo+KcHHitOIZ7eUHHI2M3UBjRgiZ6pHSLkVfuZg2pia6rB3iJCL31DiJxJcyL
	g539eKL2FMwX7Gq7gY5NB3XONg7UGdcvpZ2OYoytNqCQ5PFWzGjvDQwHlcB9l57Hwa9MX5umyLx
	vHHXa7TUGMQgYExh8oauebyOYb7HQ4JLdhDLxtS5sSLJvYfhQaelpaMMkROEfzyvNWAW/J4ndxA
	C1vXbXxmJAU1ZB0f2Q072r8oHvHU9MMeCOM7PIqKbJydzWs1/YlBDrPQb1xn+yqeTkAmtam3JMB
	pBxPz0VvY3GN/+v2R4FuWgdXbpv0DEjPubL+1ElkvNYD5ibgUH63rs+dpUj9Dq9TbisG964EoCu
	q8AkA=
X-Received: by 2002:a05:6a00:94ce:b0:8e2:75e1:4799 with SMTP id d2e1a72fcca58-8e7c942ffb8mr2869883b3a.47.1796997463675;
        Fri, 11 Dec 2026 05:57:43 -0800 (PST)
X-Received: by 2002:a05:6a00:94ce:b0:8e2:75e1:4799 with SMTP id d2e1a72fcca58-8e7c942ffb8mr2869851b3a.47.1796997463080;
        Fri, 11 Dec 2026 05:57:43 -0800 (PST)
Received: from hu-mohdayaa-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7f24576b2sm1913643b3a.37.2026.12.11.05.57.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:57:42 -0800 (PST)
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Subject: [PATCH v4 0/5] phy: qcom: sgmii-eth: add Nord USXGMII support
Date: Fri, 11 Dec 2026 19:27:34 +0530
Message-Id: <20261211-nord_ethernet_serdes-v4-0-b33a962f5daf@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAE4BHGsC/4XNQQ6CMBAF0KuYri2hLdDiynsYQ0oZpIm02iLRE
 O7uwMK4kLj5yZ/kv5lIhGAhksNuIgFGG613WLL9jphOuwtQ22AnPOVFWnJBnQ9NBUMHwcFQ4bq
 BSE2milayvBVKEJzeArT2ubKnM/bOxsGH1/plZMv1DzgymtJWacOQlkrxo48xuT/01fi+TzDI4
 o78YzGMDYujVeZ1nTEtWWnkhiW+LJZuWAIt0FLzHHitSv3Dmuf5DeSve3VXAQAA
X-Change-ID: 20260923-nord_ethernet_serdes-c486f715f383
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org,
        Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796997458; l=3467;
 i=mohd.anwar@oss.qualcomm.com; s=20250907; h=from:subject:message-id;
 bh=DEfRfD0cvIif/YHVn4TfpOO50ISepOP/gg7Jq7SIW5Y=;
 b=hM0hr2fCrpdsKM3Mav5Jx7KhuEj6PF9ur5sndpBzCtSv98e+ss9GwGtaSQM2+Sf0nzB1GPQZ5
 qllISP4sXEuA18E+7EGEH0AyRHXZcYhd5dpKbzZ2JINs+0DKPctxUrY
X-Developer-Key: i=mohd.anwar@oss.qualcomm.com; a=ed25519;
 pk=7JNY72mz7r6hQstsamPYlUbLhQ5+W64pY4LgfSh9DJU=
X-Proofpoint-GUID: DkDBHYiI1hniQ4oVIeOS7AWrQelpgmQW
X-Authority-Analysis: v=2.4 cv=EttHPicA c=1 sm=1 tr=0 ts=6b1c0158 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=ZKAgzfahkg70Vzmw0csA:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1NSBTYWx0ZWRfX+bs8+Gst+O8F
 I0mQfBVpSRbZcKcSznwCBqByO5bWaEu5T1KtGPUJvE0U/AEZBvE4MHxPIQXOUMl9ZQ03mMpPLTb
 daAWSnrOTfQq658iVqlZCkcpTrAaRKssRxH8jWzR2ZAzYjKEsY3AnMSMmFLUCVvNxvF+Zkr9V4m
 9x4cCCMqEuxQttjluejV57eVPqPPhH9VXrKt9F3dNu2g4tCwbIZQXdFW8DcVTNpnGLuHQQzxanv
 3w4xhMhujjnH9cjnNhAgwnxgnCCWPypsLqX9kBP5xxcVsD8pcepIMctF/UWik9SsBLes07/VgoX
 GM1Sj6FycfnkWcllFl6Ffon4JJxJdzntJqV1cYHOdhQ29UM64J0KMClgVi220iBoqeoxSIo6dju
 gzxue3vaK1OlhhjQldIG5Vasef6yGUPh+0cyJyR4fLZlZkds6Ujrs6FXAPehQNYgpTeVgvkp/8+
 YjRo60SwbK14kD9FLeg==
X-Proofpoint-ORIG-GUID: DkDBHYiI1hniQ4oVIeOS7AWrQelpgmQW
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1NSBTYWx0ZWRfX5UIrLH9FOwkp
 CdkjksW6pGFfYIQ+Mompz9+cak5wSY+y5Huqh7MzO5x9Hd3nza0awbnuiIn3AcawWxcIjI8ycgr
 BnHQIilSCZJrD4HICIL+E/scRhYFQqU=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 adultscore=0 impostorscore=0 suspectscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 priorityscore=1501
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110055

This series adds support for the Ethernet SerDes found on the Qualcomm
Nord SoC.

Nord uses a QMP v7 SerDes block, which is an updated version of the
SGMII SerDes PHY IP already handled by phy-qcom-sgmii-eth. The driver
currently supports the 1.25 Gbaud and 3.125 Gbaud configurations used by
SGMII, 1000BASE-X and 2500BASE-X. Nord additionally requires the SerDes
to operate at 10.3125 Gbaud for its 10 Gigabit Ethernet interfaces.

The series can be broadly divided into three parts:

  1. Add the qcom,nord-dwmac-sgmii-phy compatible to the binding.
  2. Prepare the driver for PHY modes which require different SerDes
     programming and readiness checks. Existing SA8775P behaviour is
     unchanged.
  3. Add the QMP v7 register definitions, 10.3125 Gbaud programming
     sequence and readiness checks required for USXGMII and 10GBASE-R.

This series has been tested on:
  1. Nord Ride SX platform, which has a MV-Q6223 switch, running in
     fixed link USXGMII 10G mode. It has the QMP v7 SerDes block.
  2. IQ 9075 EVK, which has the QMP v5 IP, matched by the existing
     qcom,sa8775p-dwmac-sgmii-phy compatible.

Changes in v4:
- Update patches 3 and 5 to check and invoke the initializer directly
  in each switch case, removing the temporary function pointer
  (Lorenzo).
- Add Lorenzo's Reviewed-by tag to patch 3.
- Link to v3: https://patch.msgid.link/20261210-nord_ethernet_serdes-v3-0-ea7a25e2b89a@oss.qualcomm.com

Changes in v3:
- Patch 3: directly call the matched init function instead of returning
  a function pointer; and use the presence of matched init functions to
  validate the current submode.
- Patch 5: adjust the patch adding support for USXGMII/10GBASE-R to
  follow the same pattern as the updated Patch 3.
- Collect review and ack tags from Lorenzo, Rob and Bartosz.
- Link to v2: https://patch.msgid.link/20261202-nord_ethernet_serdes-v2-0-95bb41a719c7@oss.qualcomm.com

Changes in v2:
- Group standalone compatibles into a sorted enum; explain why Nord
  cannot use the SA8775P fallback: Krzysztof.
- Rename default_interface to interface and fix alignment: Lorenzo.
- Rework the series to separate out v5 and v7 support. v5 only supports
  line rates of upto 2.5G. v7, with its different register offsets and
  programming sequences, has support for upto 10G: Mani, Sashiko.
- Link to v1: https://patch.msgid.link/20260923-nord_ethernet_serdes-v1-0-f8ac1c487882@oss.qualcomm.com

Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
---
Mohd Ayaan Anwar (5):
      dt-bindings: phy: qcom,sa8775p-dwmac-sgmii-phy: add Nord compatible
      phy: qcom: sgmii-eth: rename QMP v5 initialization functions
      phy: qcom: sgmii-eth: select init functions through match data
      phy: qcom: sgmii-eth: parameterize readiness register offsets
      phy: qcom: sgmii-eth: add Nord USXGMII support

 .../bindings/phy/qcom,sa8775p-dwmac-sgmii-phy.yaml |   4 +-
 drivers/phy/qualcomm/phy-qcom-qmp-pcs-sgmii.h      |   5 +
 drivers/phy/qualcomm/phy-qcom-qmp-qserdes-com-v7.h |   2 +
 .../phy/qualcomm/phy-qcom-qmp-qserdes-txrx-v7.h    |   9 +
 drivers/phy/qualcomm/phy-qcom-sgmii-eth.c          | 307 +++++++++++++++++----
 5 files changed, 267 insertions(+), 60 deletions(-)
---
base-commit: d138596e9f822033490b2e577ec2ea64f2aa246c
change-id: 20260923-nord_ethernet_serdes-c486f715f383

Best regards,
--  
Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>

