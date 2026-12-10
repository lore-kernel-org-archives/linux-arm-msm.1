Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910043;
	b=zwU8lkTASeibWpPSs8zB+i10tjwHBQMmhtJsyb/lqcgqPWjkqkYnfK6WAkmw05j1ZSLO
	 rP2zFzyvWMRvISlVQuq5cc5uXBheSvMZDPlZOkfPAwgEkgKBrVgQ/J479/Dsb2AjRXeuf
	 apdAQBsAlh5AEt/mrmXyil+xM+edXeikQroqYmnS8iA1BQTAtHawEXC+/TR6vb+is+cUD
	 +L/co1v5Ptz8uocajmKLq3YiX2QH7e3tH+ZrJAZawcmVnrB+5Jped2S3bp0YSiKDIJS1r
	 uBvRQlVD0A8ooz1xooweRmbGLFUjclGno8pjozcm6QRdinSh4aKwhbfDHSvCanWQ5ZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910043;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=/wcvSzk4dIZ/Jz8tsoJw4Dz4D7G0YFwDAmxnVO5W7Zs=;
	b=MtMQ5EOkDY86knyEGUhah9Pr5OAWQXB/Fe4oEpv3QIGYDmUZa8G642QLrBuMLsrbgIvH
	 tiWGHQmLP3sQg83sUHXBoSwkhawgs4V8mdqzNaLXulDa0L0c/neG7XpqU179AuZAugZ5O
	 h9MciTMrWUceyhGlIK7D/0YyNC/cWOh1F78qCCGNz8nSyGf+KG1BTIT5Sr04mjeVaSgXK
	 04cwQ+OzlffuJJCiSUdKHY0diSBnoWas8i06/62mJAo7akxCRvdsRpN8lfazyDJtp+O7w
	 uDD/ojS59DgKHoKDi7lL7mlhbCzXasKT8tzLrpJEyam5OiytdkOnBxCoKZNypEZ6IRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=F4YCqc0p;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=go53Tl7X;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73BBD606A31A
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 13:40:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73BBD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=F4YCqc0p;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=go53Tl7X
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BABsQuW4012871
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 13:40:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=/wcvSzk4dIZ/Jz8tsoJw4D
	z4D7G0YFwDAmxnVO5W7Zs=; b=F4YCqc0prmkAqMs6sNKLC5VUxQyI6ERSTFyjwr
	GU88OYLh+SxDTTmaFXe3C06/TTyk5WM6+8JpGUAFxGgvbepO8s91yUghUJh+z5JE
	ZSwDGwycdPyhYnZGTkd5b1WjKaY7LBWcmo2BHrRQw08mLybp9PTjLYF8wjZV+mR7
	xh7N99mvRPduBXtDgqY503YRp5BCZw0NUPDcYzfFB6hz9D+iJR1wDvguCHC9iPyh
	8dzV/dAYju2sGbWwNrPwLRtjueYNHNp+uDLj8i0kfxkMYUY6EDubbwsUJwFUXozO
	agumc66bx1MBqvE/qpIXoUIxJU3eJ+vEYnr6qyHTF+XJD1iQ==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfpje9mg1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 13:40:42 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f20fbb4420so10006345ad.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 05:40:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796910042; x=1797514842; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=/wcvSzk4dIZ/Jz8tsoJw4Dz4D7G0YFwDAmxnVO5W7Zs=;
        b=go53Tl7XHRop/h62h3JQdzEMrwX11jIf2WCWsdtBpkVp8FjJ864LQPQkiZDXxpTWe7
         PV7FrNQd7N/DDrEkqBH9OFwAGY4n3l0oWkNq6U+HnUiTKPiT1Ck76Q4VKdva1n17EMkW
         rzIT78Y3Oa3E5uIihs1AZtA4mYMaxiu87kPnppFo09dLs8y7Gy3x9CDI85hz961dAkAC
         IXkdYOFntypKMun1Q/VaUZlEgjdfn2GNi7LrxVsm6cZZZt+JliQzhms8Nz8crH2/0WYr
         YBcGR2+FCGGtwhLQFpQRZLGOJiCrZskTImpOB6rAcAqWedy+6tDCq63b4CUV5PQU4It2
         JjqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796910042; x=1797514842;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=/wcvSzk4dIZ/Jz8tsoJw4Dz4D7G0YFwDAmxnVO5W7Zs=;
        b=AZ+jdHjrQ2yZaDCYVWWqK3PuO0QA0/vsZRqzygH8MFPANxenILuHkEZ1CF43N6QiUU
         mxqp/GgvjJJ63XQ3OT6t3p14ZX0cdpnHBnGxiUjd0MoSSGT7OHHGuaRvf/2Ru8RiVMRD
         6BDDt3N4AjuRg9ZZa5FptiMJhs7zpsWQmRf8XtpKXbXCftPnvVt4OzFqwM+xvGNfeTO0
         8bor3pIJ4zVCGbVPDWItPswQmLq45BJ2qkWi3Ef64Bx/nVWXLQP3W3RAqymCWNip0rUZ
         oXqNEWDJkpj4Cy7U0C5f8xSMDOMWSNbjD+aIjKmhpD+NbBwlikFpqXr0T9VFksS4IUo+
         RZWw==
X-Gm-Message-State: AB4q+uHUeAGIZ4aMs4/iOb4n7/omSU2ruH4bRIkRGEMY8y+mgHTwD0c+
	T8A91aW+r9ifQcTsruV/RXMm+s2+uK11B/Ipv8OELFBPnIjIFCd890HrDOqwQJaLrx2XXNYQU3s
	9bAuNBR/QVmhJxNbaYXxyazhJ75mHYbn1jNSYKDHB/RWW/mY/YEWHfVBuB0OoSXi4+Gki
X-Gm-Gg: AZFdTZctr//Ir2WW8mFRqN3LUY6TW2wbxYzDnHcGR5JqycgIu74N4bSJT5dRyRryQAr
	PYnKlU4mgECpMsM3n1YZ2StdCVk7Dl+8IY2aJ+8Zk4do1fteDu5Cjw9tUF5fWXsSq+nSf9/ZCHp
	yAtFnZxeAtqa+r7+D3tOopblKkalMYUWl3kIEhLNjZumNFlup1te3IR9b6P5YgGxq38ZbMgiouA
	jDp69KUqn4qzQPzhZXqZ13Mqb+PQVyENocxg58Xsg1NjRIGnqZLS5wCDdhkPO6Rc/+v3qBRmX6v
	jYBPSwHjEcI9AQjpwV1dw9/0k9Sl0w0c4diRF3ecvPi701OwSP9FO79BCG4i9Q7okFwjKzHsy+t
	Q9xobz/Ot0bimKkvpP9rOeGmzhLPLMmYmMXj/UIgN/p9TVmy3yrKlzl0J5j0qKzppE3w5bXCDuh
	JlPQ==
X-Received: by 2002:a17:903:26c5:b0:2f3:eff1:1e1b with SMTP id d9443c01a7336-2f457390ecdmr21943195ad.43.1796910041675;
        Thu, 10 Dec 2026 05:40:41 -0800 (PST)
X-Received: by 2002:a17:903:26c5:b0:2f3:eff1:1e1b with SMTP id d9443c01a7336-2f457390ecdmr21942945ad.43.1796910041142;
        Thu, 10 Dec 2026 05:40:41 -0800 (PST)
Received: from hu-mohdayaa-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3c58eesm40394045ad.34.2026.12.10.05.40.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 05:40:40 -0800 (PST)
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Subject: [PATCH v3 0/5] phy: qcom: sgmii-eth: add Nord USXGMII support
Date: Thu, 10 Dec 2026 19:10:22 +0530
Message-Id: <20261210-nord_ethernet_serdes-v3-0-ea7a25e2b89a@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAMarGmsC/4XNTQrCMBAF4KtI1qY0SX9SV95DpKTpxAZsokkNS
 undnXbhSnHz4A28b2YSIViI5LCbSYBko/UOi9jviB6UuwC1PXbCc17lDRfU+dC3MA0QHEwtrnu
 IVBeyMjUrjZCC4PQWwNjnxp7O2AcbJx9e25fE1usfMDGaUyOVZkjXUvKjjzG7P9RV+3HMMMjqJ
 v6xGMYPi6PVlF1XMFWzRtdfrGVZ3m7DrZ4LAQAA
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796910036; l=3150;
 i=mohd.anwar@oss.qualcomm.com; s=20250907; h=from:subject:message-id;
 bh=G5jBtSpYEDLe+DfAcXo/JE9MjKhEYbMh1k3/LWoAkCU=;
 b=9p8eqLywrXys/bPEwM6GdiBwoNfBNPv5z7eiAQXupgcJp5gdQgpXZHMR+olvUZtdKA9ttWE9O
 4lEbuXjJAp6B/u/w7rYMhpts3GW2qck0/6Rr2b1AoPJvkJSDnGgdrjw
X-Developer-Key: i=mohd.anwar@oss.qualcomm.com; a=ed25519;
 pk=7JNY72mz7r6hQstsamPYlUbLhQ5+W64pY4LgfSh9DJU=
X-Authority-Analysis: v=2.4 cv=EdJd0/mC c=1 sm=1 tr=0 ts=6b1aabda cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=ZKAgzfahkg70Vzmw0csA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-ORIG-GUID: 9oteM-omH9oBPdsAFqTUKikrLCnFIH7j
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA1NCBTYWx0ZWRfX7AtxB5tGOtSN
 JEvpr1ykLlW2W1aPxZiQznKbaMLhXORTHe3DNA8BJ2qMgMKLX0NCxTsXPhrAWUFqZjgiVtNe5C5
 1px81NoLpZldEXly2K++EXySayLofNUr+BDi1jNlwxS+jQ02l+JXqPBFNLxfkbWbvqNmYYY89df
 YEBmoofFI9WYdNo0neDchdNUW/dw6Eg3pix8OYw0RE0JgnWSjqP4/CR9EWZj7zqBHkwHYxPTg8G
 azx3/q9G3MQVlK1JY29MXWd5/MIUjn5W/+poQgB5LS60wb1GDB+TiqaebZYlC90nXE9zN+iYE00
 iAnks0zNkatW2hHeOqIWB5wocM8QcGpOfqr7S5Yc4LawL6CMkAupHXLiuo45s2b8QhN2zWnMR3k
 U8z7OiNtIxAuD8UdS2N/9PJ+d2o15rBN/qjOAwbiT7maCs+h55ErYeDFqU8VVkqeLsIylM+fyDF
 HOnWsS5FSC4M763cVuw==
X-Proofpoint-GUID: 9oteM-omH9oBPdsAFqTUKikrLCnFIH7j
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA1NCBTYWx0ZWRfX+NW2Y6LlVda7
 13jLrb2+q7dAQZiqPoubrrfJbNwetd5eKBBG9KP4haN7tVCd1XJ5RbFQ+6Cgo9ghK7Vmylzf856
 UR85niAZEpzd8QshERf2/SYcY+mOB3k=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 bulkscore=0 malwarescore=0 adultscore=0
 priorityscore=1501 suspectscore=0 phishscore=0 impostorscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100054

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
 drivers/phy/qualcomm/phy-qcom-sgmii-eth.c          | 304 +++++++++++++++++----
 5 files changed, 264 insertions(+), 60 deletions(-)
---
base-commit: d138596e9f822033490b2e577ec2ea64f2aa246c
change-id: 20260923-nord_ethernet_serdes-c486f715f383

Best regards,
--  
Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>

