Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797347907;
	b=ceBRpBeUdla8q+OmuFfoDkZfU11GDDoCuqiNJ0Xcce13ouqAoIiYLSNKsVDFQWB00jKX
	 T/EZAwyrRsjZ+mIPCFrH02yRCtd/0O6vV/s7acVGOGG5qP2TiSeueF/PFqkse3l/Ju+d4
	 kaSIEMMLFkH+Urwv91HtlsNlygUDDvKE0SbZl3Qmf16CUsAfEDD31iZ13gFDSVJQjwwVP
	 xcZZjWmAgmwBbGPasTIBnzZSOAeUQeS1QRUdXIZradmATurfhYuRW2zfvPVFeJHDNnT+f
	 DmVEDWHCof/8792TJo56vV3glvuYALuxAHrx8hEIFNkWsGfx7I30BRBfwFA0c6QWXsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347907;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=bRH0L+3oLOaqHTlv/kKkpiQ7tJ828FQmaEShp/5IwxA=;
	b=2KdrAcBZy2KMH+D1O8DRvyk1AYUTY9Ouq2ZbBWp+Mb/Rpvotp+ukUi5savprP7jWFCpi
	 /g8U9uhTNDVAy3DV4NMs4lgmRsUuXzARjqXHBbW4vDJJGfNz4uUzMUyne4H0mEvhQ99xZ
	 Qzn+17XND1koUSqLF5hHq1FjgtT3LASzVqSzjEShZlyNtm9zBioRp0VJXqpwp/Xbc06ne
	 8ABO96NEAr6FxctMWKpdACJoqswpx9yZXQD88AlZigZ4um6gXhUR7l4DYYxkv2qNNQ1ET
	 9pPDF+nzrWtOuLEkb2uThWZdhoopUXdkuttgByn6W+dfbPYbZM0AHfEYXmzY0SBDMyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pC2L6zo6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KnssbpcR;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0BA8606A69B
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 15:18:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0BA8606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pC2L6zo6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KnssbpcR
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1Dqc2602877
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 15:18:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=bRH0L+3oLOaqHTlv/kKkpi
	Q7tJ828FQmaEShp/5IwxA=; b=pC2L6zo6mBllckQAUmYpVxsQ0xBM/kL4ci9ZI1
	A4GCQHNuG9uYdar5tjNC1+KN9S+rAI0Qp7U/kKfnHKWcpO1r3egNDwfBoxnUMwWw
	bk6tkhfrXlih53vyFIiNG9sVOGt6GdPfMeIeBcZ7dt/PJoqE4Fbn36/AskVKe8hJ
	2pjLjJGlpLQOl81fK7zv7MO734qOY+3Ckp3IrZvvabR4+1x8si8LvnbY/UtxGBhD
	sl2EZtb6YpJCIoZSJl5cryJFKiQFn2FTVhI3dIT7QZ16Ub8EAStmqPenggC5dcKX
	GtOczR1pt8ZJXw7/pBN+eEpmrs8165ncZdA0/wKFMyJuC6ow==
Received: from mail-vk1-f200.google.com (mail-vk1-f200.google.com [209.85.221.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk0ma288d-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 15:18:25 +0000 (GMT)
Received: by mail-vk1-f200.google.com with SMTP id 71dfb90a1353d-5f03d4c196aso886175e0c.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 07:18:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797347905; x=1797952705; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=bRH0L+3oLOaqHTlv/kKkpiQ7tJ828FQmaEShp/5IwxA=;
        b=KnssbpcRtjia2vjwzVxSS9jKWzi8liy2e6tz8LJBvt+sXImevdediINVImv17+m4Qk
         M5+JuJkD/dejMWSvTVvaLUnM4tQTNQktPCxv1TvdEFwo+e+CpnGntmp09Aawp3ffvB0e
         fCOmGeqncmEUa8iZkyGPHV0OM0F7wjJeRUAex8suBQFdLDB8fooQIX9ujncfaPK63FFA
         y5BVFpPTXqpjuJy9PV3UxvSpCCtV8VlcmtM2wAOD7b3/IR7VOoy7fAD7EroSTqkcPIF4
         g0Zcx6fov1nU3mA01nUYW671RHihN96dpceUROuyw8dEOjUN7mK0VxQVVeQO12qUGI75
         MHEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797347905; x=1797952705;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=bRH0L+3oLOaqHTlv/kKkpiQ7tJ828FQmaEShp/5IwxA=;
        b=YgX4SAN030JQmvNlJIb9QL++EoSg0oEsr60Pcsu8r2qN2LRhDkFrti7IfJsIwBCQuM
         9MpCC8KhRVayBEEJZ5oYHhM7xSUYgSo7aQZCsJAXH8mB07q1/hYvVDpaNYlVX2AnjWnI
         bXDQgWL28Dvqf1vsz9NAipmZPQ/czAOCiXbfrgf1w/qjAjH80AycbCmFoCAwEvzvb0HH
         vKHGkTgJ0Zlc3Wuxct1voGa5ovRvtMqhMYSuHATr+LnCH+ztO+rw6V9bHXXCo9ZvCAAa
         mKk/c621NYQi9eldbi4Djrl49XRz2KirxXrWvHKeNED6tIOVtN4PbDzG72kpcSj16udo
         MhiA==
X-Gm-Message-State: AB4q+uGSQrt5RTDHJs5Y4kJ2+vaRllH8n9YizpXe2CSKF01arf+mIcDP
	RnA9bFBXnDf4L6N2AJVRb3CZKaZynD8gCBf5l8imtesCLhm9REC5n5mkisCn+q3mZIfwBpsBGAJ
	SbdKngcLGwWVQJrOluB4VfoA6DD2neETiL+T8om5vFqFTg5UPWtTM4VYwIcjb1QDdArI6
X-Gm-Gg: AZFdTZd7dEMXwC7A0q+r/QCcweUgSIpMZWF9RvdYYu+QWxeh8StiFIRewIomeZY+y8i
	0x7ZxnyMv3SDeqVDFcZUuMg4NF7d20bsgzJnEuPiWYqcvfThZNSbaURmiIr3ItXayrqdfhOtUUp
	p8IW8YMw1PKeI+tbAGPBUJK/v++NWuNS60b4botaup1zaXfIb5MHf9BMOYmmsfcvzQTUf2PETeb
	nnSq9JODgzMajfUuJqaJUsxsK+EYIRVBRRM7eqApIB/v1ZukULfObh9dec74R6VhEUCS8M4UtoZ
	6lL6aLSEyUhOBFyd40ur2s0p3m/MfGrhTX2lOY98NHq/NALeTq1Nq9E30F3a2AXGyUXvPM8gIGF
	QFvNooPtAYv6X5chT4bCIgayt/ArB77iCESnZonchC+dOXIetCp5CcvfSt0vckYGWhT9F+cChFP
	3N1AI0JgfFeqv+LHbb+Ejunl6IAXSG3g89MPXx1WMBr4gpOXJ+Pa2FOfbbN1pxpfUIVqkrn4sFF
	w==
X-Received: by 2002:a05:6122:680d:20b0:5cf:dd67:cb32 with SMTP id 71dfb90a1353d-5f1a140c3fbmr524528e0c.6.1797347905160;
        Tue, 15 Dec 2026 07:18:25 -0800 (PST)
X-Received: by 2002:a05:6122:680d:20b0:5cf:dd67:cb32 with SMTP id 71dfb90a1353d-5f1a140c3fbmr524501e0c.6.1797347904664;
        Tue, 15 Dec 2026 07:18:24 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95ae5fe0esm4232707f8f.2.2026.12.15.07.18.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 07:18:23 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: [PATCH 0/4] clk: qcom: add the Main and South-East Global Clock
 controllers for Seca
Date: Tue, 15 Dec 2026 16:18:18 +0100
Message-Id: <20261215-seca-gcc-segcc-v1-0-005852d6ae90@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIADpaIWsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI0NT3eLU5ETd9ORkIANEpqSmpRpYmBkaW5ilKQE1FRSlpmVWgA2Mjq2
 tBQCwx2flYAAAAA==
X-Change-ID: 20261215-seca-gcc-segcc-defe0861386f
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Richard Cochran <richardcochran@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        netdev@vger.kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1494;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=up9XBwQ4Ukkb0efqtM17Qqr+9mMpVrBfNQBmvIExXWQ=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrIVo+ucVtL9qq5vJ1WNHxs6xd6O4UkabBrYu7M
 8q2awScCTWJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCayFaPgAKCRAFnS7L/zaE
 w5NlD/wJ4Jzn9CT6VVXCYUxrDQmeH5yjH/v+nBf/sgF1J9DSj/8QGHouwz7QJU9pcH2Ak8Y0N9r
 /M6sJ5UB6GXgYTjWmdKR1VfGa005wvTgYd63ePXAB4KjHS7xJACIyy7U6jhG987xTETb9AxekKz
 xkv6VlQzIGaVLwGnw0FJ8QYm4DPR3oSi9wAgXpIUbRhDYy8ygC1wj7J5xK9VxDf9sXlFz3icX+f
 lvqgRr6zBxa/3G7cTR2COd+kV7JYbHbFN3nguuveXfaQrXisCIx8mV7EuiIMjo7qLd4odkKqCaI
 C24uNH71fnLMIVBR+Xc8sIq/9lD9WzIyrPYDQPuPO8eytmbo/az7vd4Z+vK3zNHv5OOGRAr2iQN
 GU1gkW58RTxB9HUFGYuSI3zoKDisBELQC7Mib2kM+3S7/tIIYRMiLVi5TjEEXV3TbnaPzINjQgU
 sQqOZT7chwmnTmRdYdWXvGRBYdr4jLG/n8QKqTEqKLS9PQGzC7on+lIOdFG0qKPd/pY3Jl1Ys8C
 LiMsqygAUI2s9JFfQcPU85P1F4O4B9jSWbRk7bVJU9cPIAbZjbJV3J4HW+BUgBF+CNc1oL3e0F4
 w62YRqe2K15j8rZA/8Dppl8grbbZzgroisSukABDTkr1cLdn4w3uycXht5AQ++JkWG4l+G/4Yd3
 GOfr6ui7SaVhHwg==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2MCBTYWx0ZWRfX1ovjC5PEAq3w
 6nWUR4FP9vKfnNdchWj/TPdiebK5h47nbIvc9PjC2Q2cl+K54o+G+jLPkchzLsrLZNplfiDdVmJ
 kMhcaXHBPbxtDUmo7R0cX/f12ALM9Uc=
X-Proofpoint-GUID: J60xRGaXpr4XUZwnS4O7jSAXFBM5zSjK
X-Authority-Analysis: v=2.4 cv=Qu/LTlyd c=1 sm=1 tr=0 ts=6b215a41 cx=c_pps
 a=wuOIiItHwq1biOnFUQQHKA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=rCkIDCbRJlG8v-UPw7UA:9 a=QEXdDO2ut3YA:10 a=XD7yVLdPMpWraOa8Un9W:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2MCBTYWx0ZWRfX8F23yx3HmgpQ
 9p+M745h2NSDvOWYFGs6nXoVJ2qWKglTahsOHDpZjXAFTwSBlUyb/UI8FOEN53ChtepOSjlFEza
 YGBklA+gKpOiTgh6X1hMGYIrF1YluaXgaPVbxABlAo0RjVhQnC6dFXi9Cm3xxzj3u5kMfIxcZeP
 GGZ9DahX3LrxuUqCuIXUnkaXntVS3bxS5b8WCP6g5Fyhv/7Di/2RS5TkkDM0HPCGt8A9ohsMyKg
 2Uh3/qvFPw3jVPMeBxbh7VySVSjDejog2gKp5/Nt76QkUNJy5vVE7XTsn4I+dqv69MjEW/J4FUn
 eVfKdulXtOrks3HUO404rR2A/dhT1eh9xmGXJlF+0ym62e976DzRN+mVfWznx+V+AM9akoakkCB
 +hsiW0T02ndpCqdu8/T1fcfkYblhhE9cfZvqPAz6Zjq8G/g9g/kZDBmaE9YZzCDCPEUIYFU6EJ2
 z5aqNDYhWM/HKRMqdAQ==
X-Proofpoint-ORIG-GUID: J60xRGaXpr4XUZwnS4O7jSAXFBM5zSjK
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 suspectscore=0 malwarescore=0 priorityscore=1501
 adultscore=0 impostorscore=0 bulkscore=0 spamscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150060

Qualcomm Seca is an automotive SoC with 12 Oryon CPU cores that's a
slightly less powerful cousin of the Nord SoC.

Add DT bindings and drivers for two more modules of the GCC on Qualcomm
Seca. These were not needed for basic boot-to-shell functionality but
will be used by later features.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
Bartosz Golaszewski (4):
      dt-bindings: clock: qcom: document the Seca main Global Clock Controller
      clk: qcom: add the main Global Clock Controller driver for Seca
      dt-bindings: clock: qcom: document the Seca South-East Global Clock Controller
      clk: qcom: add the South-East Global Clock Controller driver for Seca

 .../devicetree/bindings/clock/qcom,seca-gcc.yaml   |   58 +
 .../devicetree/bindings/clock/qcom,seca-segcc.yaml |   57 +
 drivers/clk/qcom/Kconfig                           |    2 +-
 drivers/clk/qcom/Makefile                          |    2 +-
 drivers/clk/qcom/gcc-seca.c                        | 1716 ++++++++++++++++++++
 drivers/clk/qcom/segcc-seca.c                      | 1005 ++++++++++++
 include/dt-bindings/clock/qcom,seca-gcc.h          |  138 ++
 include/dt-bindings/clock/qcom,seca-segcc.h        |   68 +
 8 files changed, 3044 insertions(+), 2 deletions(-)
---
base-commit: 18bc3012f24ca15c0650f707cbaf55e49d3d64f8
change-id: 20261215-seca-gcc-segcc-defe0861386f

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

