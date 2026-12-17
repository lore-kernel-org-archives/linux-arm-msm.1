Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797477159;
	b=kWr4AWPt4wASJMOhZNCW/S8WE0tAWQ8tjRWueGn3HsUzN2otK69nkHPhscaDeOdbhW9k
	 6MhZJ/xXdTRdsM2nao66V/uOjARGi6aAQCThpqg2Rpba2AL4VzSUAdw6mvWkagQkti+T+
	 s4tdnrshXNe9Fo/9n2oYdw7B/lk9Hhg9fE0I9Ai1NxpM2ms72fBgCbNs0Pf6lAE1oB9G4
	 8eTA4U98AKr8RSPZ1gZUiO7HbZItEQ/dpk4bggYaSi40taWcAwcXwt1QHuqUjrTgKkX4s
	 Pi5/E8KFyeslhbsBnYvL1I7YBDwagy5RIqZk8DpHQv2ZVMpHICbU0s6jJ73JMSSzq7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797477159;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=4/Z4pm+Zj9ZJ15hYM1DGQKnterneF1uT4QrTcQjJuto=;
	b=gmmJZgFGHYVqa6ZbOf9W7ZJCLs0vO2hoq2zCvI2WPyCaA9KxOCW+Fus2vKVQLkj/0VeE
	 UAONNjQ/nau+folTw+CR4AwwuM5K/tY+NR6gJHQK6EZOXgAHVeL1z+xbAVqavuoYxOkdQ
	 S+7+GqXy8b/+HpGJiaupimc4Nxq3P5Li1IarpCMkRJfiOUn+r82GGCOWq8q546dO1xFq4
	 ONlp9tdTPByb2VfnFtUVMDGr+FFu8IPYPMwJqBHmHnOPUbOhjFqvxCgTew3cwG8rG7Y3M
	 FJObgxBlN8Ed1hip5AXG165zKqr2fstMWmaVc3XcY9OlQeLI3bCpvrCBa0SNOX5bfZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eMWmunvT;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TjjFm29X;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAE4C606A31D
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 03:12:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EAE4C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eMWmunvT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TjjFm29X
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGNuCWL3045055
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 03:12:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=4/Z4pm+Zj9ZJ15hYM1DGQK
	nterneF1uT4QrTcQjJuto=; b=eMWmunvTWDCbT6+Or1ycfLdq9QABEkrSvxU0xV
	oLv8/Zzfj+FAfwAbCZW8KhyM2q/mGoHzQoh4kQYx8aVY4IL1iV1rS3Tz82PJqEaV
	f6BYY5JZ4mmyjuRUMS77NsMxuIp0s/dKlBYkgNV5C+sAWWNZU18tklSUJjus54Qt
	Kt+xgoWcgdVqbr5u04mCH/zqC3DZr/9KXXznjvxISXvhL+dqwlpzOsqJaxnN/sry
	qxuahxi0FXaHnbdZzU15wja5xsOx7WJCbn0YHE4ibufkru4OwxCgzv5B6y+smkjO
	t0H1TOgB97t3BfBoPXFlIISdXkJeY82V2TEn726vSxdMNZyw==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkv9h2xa3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 03:12:38 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94a37bdbae0so73021985a.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 19:12:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797477157; x=1798081957; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=4/Z4pm+Zj9ZJ15hYM1DGQKnterneF1uT4QrTcQjJuto=;
        b=TjjFm29XOa4aMTGSH56B4KH9QeqBsFRS+S17HUsohBdl5vVIHm7kRwjNaShRj5ihN5
         eXVZ5l6XhtEvAEdc2liux4EgMi7Ot186Yfbjf8QKyf9EeSJtrR25nk+Vk46puF1Uv1WH
         B30C9jiQV3zG8NOxtiT3oAgUdT4K+B5Gn3uT6dUDJxrj7KjkxNUl+UMLk5gODcXj+xjK
         sCfS468ZEPe3Tj9ninXdpCCMy6kA2WJ2HqlSFZNlPVbAYRHBnfpmGmflitNxugXPD5XR
         TGcFXPKEI9Cw5VfvX6QmBYzbLc1PDKugMYoe+vGkQiQP3lYio4lx/R58j7ZCpflVX+4x
         jqsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797477157; x=1798081957;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=4/Z4pm+Zj9ZJ15hYM1DGQKnterneF1uT4QrTcQjJuto=;
        b=ukvj3qRk2hDR7AUvka9aJHMFpRtT2G0+XPdYbBTxpZ4YrTn+HvmaAp4wo3HIKqh8pc
         tp2heNqE7BN+/LMOGAklIqL0ebXfcRwuJZCzAIPfcLSyhiEPu7fepuCmM1EZpoWfDUcz
         pyKoVTMNC4rjLm/1hkGQTAUDnIYr+mTIhgILDUTEoDj69lmQTbB9x+Nt/pY2/LrhxZfH
         oga0UjqFos9vwTBIL4bbGT5AlUl5ww9O3IAA6881Szu7+AjSJrr0Ugzj9ij8USxV+Yy3
         tXSsh6poE1/xkLEKwzhwdZcHVL0L/CmMThAoqGsvvjGGWskufiUIx1Dya2LgNI+x5SXp
         4ltg==
X-Gm-Message-State: AB4q+uGq13caLRVnzhWp8x4iBBOi03Q5PyDdDdv7SEWnVLj0ntJog6+3
	6oqoOlqt7jWiUEwKPJHDIoXFeciXhDNaUqwZTJEgfpN7OkvAZ8be/5DvEOtCrqRywFN3WhrIryt
	0oy4kvSUPWCJpVlObPRIYQDJbKttj7pUaMPQWQaVaKJGCSpbGGJA2MUKWazii31GuGyWP
X-Gm-Gg: AZFdTZdv6HkzWsAGY66KL3I+pIeIQyeaTuRTpKH4+P+ZUiuWlFgOjZxFgbspx4Sx/hs
	oTYzdodi8xHwK1q55eL+oSC3TRJBXII42kB7oBGjslF/p96txLls0u86G9L2HBqcP3Hilla7xCN
	b0+v18SGKTDfohHLWhV31UiHWZPWbYlnRYgeaQR8zd4Eq/yUAbZIjY6as900fLPYeRJ6XnlJDDg
	2w1x4sBjbqebRlMHqXVIfFM0JKnIieWGhEBJM/wvEOzHDHEHPWirHrtCvuIB/mufv8FE/XSYvbV
	MfUlaxLIe2gwtDUTr2Xvj38+8tuieBH0GvMIVl4UgRnlwNZBRrD8laRB6uV48ZrtNTSciBNEla6
	KlTI6WFClVtJhl0d/rfcGltvlVV0UIOl9IlsZVH2MbBepDLy5rzWXEw76XOBdDh30meCrlPZdW2
	/lfscFWtz53W8UXKLmTxiLqIN7NFL/1iMAD6L+i+A3NKeXXTOitgMjXcmc/20y4WLa75ugjDt9
X-Received: by 2002:a05:620a:440d:b0:948:e2fb:8ffd with SMTP id af79cd13be357-94f13b33e1cmr57000185a.75.1797477157012;
        Wed, 16 Dec 2026 19:12:37 -0800 (PST)
X-Received: by 2002:a05:620a:440d:b0:948:e2fb:8ffd with SMTP id af79cd13be357-94f13b33e1cmr56995785a.75.1797477156317;
        Wed, 16 Dec 2026 19:12:36 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c555157c9bsm361482e87.68.2026.12.16.19.12.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 19:12:34 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Subject: [PATCH v2 0/6] interconnect: qcom: implement support for MSM8998
Date: Thu, 17 Dec 2026 05:12:27 +0200
Message-Id: <20261217-msm8998-icc-v2-0-a3d79cee7b14@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIABtTI2sC/22OQW7DIBBFr2KxLhFjDB6y6j2qLAAPDVUdJ4xtJ
 Ypy9+J4281IT/r//XkKppKJxbF5ikJr5jxdKrQfjYhnf/kmmYfKolWtBQVOjjyicyhzjBKVcoM
 3qEEZURvXQinf37av0868hB+K86bYEufM81Qe77kVttz/5hWkkrEdvHa6Czbi58R8uC3+N07je
 KhHnF77QqHbUt+e91kRPJPcQnk+Nr1FRyZ47IFcMmhjUmBT1xvAPmmvIdnOhKHKXn8YNO9ZCwE
 AAA==
X-Change-ID: 20261019-msm8998-icc-8009da583105
To: Georgi Djakov <djakov@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Vladimir Kanishchev <grenudi@gmail.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Konrad Dybcio <konradybcio@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2156;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=uehZJF5zljnYyxvFt8Yef4NZD3BewMO12S4zGeyh8kk=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrI1McYR9fDoztJZii10KKlOQyrVBIbRLuXAkZ2
 oo6P30FbBOJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayNTHAAKCRCLPIo+Aiko
 1XVZCACJ5Ywc//IR1EBpsgDfIqqcggze9MqxYofZmX8Wn8S5jC3W8R4oz0fXvNbXnGgcZAho6U8
 juJ0pc++RlFIRxQoOQP7LIeDb1B2re6/WgUjeH1rx239tLxwCua/acQ3QUiMAOBWMI4piW/Gv8T
 IxGFWUWlIt5Kqh99Ruuu6z9q4kX4/VDQuXA+BbkTUWDH6h4XeM79P+YzhMBUk0K/PQqtEl/ZHp4
 1Zk7QPhPZFw8I69YhU7ZaZxEgi22XeTmZtnQMf21PO6oDhOIdiS2m01zvnzU6naKwrkmIdHbfVR
 E9DR2gLa3cXJBVKormN9hCqX1Ycs9zridDvhZeFGjxmT+iHn
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAxMiBTYWx0ZWRfX6F94tmva7iGI
 bOpASUsD3EnL/OKd6rSoJ2Hqk1/Z7zM/LxqkjgF79lEHBP7mZcLXsQLgqQ6cCsG3VHDjJ2kLbxg
 1oeik33eX5yZ24JdxgdnEhoLhckYwiaMELqKawFUhzSvHMJhn0wUs4nX1YbtLkqHCSoULGb1Tng
 s9oIsKoRPkh6MDJU5HWcuBUSf8lSz4bhiZlnOpJ2/EGEimoyq9GiUwMbNYGbwjPJRHnE7whg8ea
 h8yV4Z15QeQYGFlToSmE/Ka8hm3DTOC//O3lqWrybgZlNgq8oGG+a6l1UArKBY96Xbq/W64qb5n
 YB0pJaXxOhCXdIeyHSk9zpDxQIfQ4UsuwIrX5qcO8kO3ZtDxFrq9od3QVlQem99CCdJCcShUJSX
 BgzOwIpe5T0z32pxPmLEC5fng8Sn9u0xdWXo61LaKTm36cmSIl/3VZ7JIAazp04AcKTsKCaNknL
 JTCfA7PO9iyp2zz+4JA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAxMiBTYWx0ZWRfX1xEcMG3YuM0b
 um2unnFUEJ3VK/I9IXgWwNk30rRrsFilWA5coDRvUOEGlhS97BL77SCzSVjPK7TzjJT/ywiZOQO
 2jpRRklqjKo3BdhboaII6+XcXxYEKIQ=
X-Authority-Analysis: v=2.4 cv=Xv5vqlF9 c=1 sm=1 tr=0 ts=6b235326 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=bC-a23v3AAAA:8
 a=EUspDBNiAAAA:8 a=09AD2woTbNLBlzpnuXIA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-ORIG-GUID: IUWikp_3_oNTFtl6LcSXgIKSdTzdnE4X
X-Proofpoint-GUID: IUWikp_3_oNTFtl6LcSXgIKSdTzdnE4X
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 clxscore=1015 impostorscore=0 malwarescore=0
 adultscore=0 suspectscore=0 bulkscore=0 lowpriorityscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170012

Add bindings, driver and DT bits necessary to enable bus scaling on
Qualcomm MSM8998.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
Changes in v2:
- Described the MMSS AHB NoC child at the top level, named it
  "interconnect", forbade reg on it (Krzysztof, Sashiko)
- Required clocks for the clocked NoCs (Sashiko)
- Used plain of_platform_populate() / of_platform_depopulate() (Sashiko)
- Made qos_offset signed in qcom_icc_desc too (Sashiko)
- Added GPU OPP bandwidth and an SDHC2 OPP table with CX levels,
  dropped the SDHC2 config path (Sashiko)
- Switched the paths to the RPM tags, made CPU config paths active-only
- Added the vendor BIMC/MNoC and MDP bandwidth coefficients
- Rebased on next-20261216, dropped the smd-rpm and duplicate vote
  patches, both superseded upstream
- Added the CPU route to PCIe through BIMC and the PCIe paths (Konrad)
- Link to v1: https://patch.msgid.link/20261019-msm8998-icc-v1-0-c2da3934b6c8@oss.qualcomm.com

---
Dmitry Baryshkov (3):
      dt-bindings: interconnect: add Qualcomm MSM8998 NoC
      arm64: dts: qcom: msm8998: add interconnect provider nodes
      arm64: dts: qcom: msm8998: wire up interconnect paths

Konrad Dybcio (3):
      interconnect: qcom: icc-rpm: depopulate SMD RPM child NoCs
      interconnect: qcom: icc-rpm: Allow negative QoS offset
      interconnect: qcom: add MSM8998 interconnect provider

 .../bindings/interconnect/qcom,msm8998.yaml        |  197 ++
 arch/arm64/boot/dts/qcom/msm8998.dtsi              |  179 ++
 drivers/interconnect/qcom/Kconfig                  |   13 +
 drivers/interconnect/qcom/Makefile                 |    2 +
 drivers/interconnect/qcom/icc-rpm.c                |    6 +-
 drivers/interconnect/qcom/icc-rpm.h                |    4 +-
 drivers/interconnect/qcom/msm8998.c                | 1984 ++++++++++++++++++++
 include/dt-bindings/interconnect/qcom,msm8998.h    |  133 ++
 8 files changed, 2514 insertions(+), 4 deletions(-)
---
base-commit: 7689e5ba871e9f586cf016f475187f3a31f645bd
change-id: 20261019-msm8998-icc-8009da583105

Best regards,
--  
With best wishes
Dmitry

