Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797348486;
	b=jIySPYYzq2+/VKL0aNTqK/GmlUxXEUVhm5d5Zw9WEtGQYg84QRTO0AmR2wsFIVFClqWD
	 pAZLUUZ6rDrZqjsBBevg/LizcFe2QIRTEkaS9L71F6ovm8oJMVDLzqKorPyTUlIxlG/9S
	 MVkTWDP08ASqw70K/NBNlsua2gCvs5P6gFtt0xj9fIzNkZ9DjVKg+BYjU+kFosXK2xw0m
	 2q+AKDvvyCtr6xZcw7yY6qQSiQPz5+kSnPwIL89kJH4iJECtrKIqVPWqBD7C54rVv560L
	 gb1DvcB35O2fxRcU7oNM4w00zrGEJpIxy8jocPl7H6vPdJzn1c0s7GzIqrKjGlYwupw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797348486;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=23tR9KOOnOK7l/0zyx2O3PWUlmDceeDGnMMIFmGkP4M=;
	b=ZunNPCpktYTCxz3A/pCm8AUThDz0tHjRohOwSZavvPwNtldmI4LE5f4xgDafMVGIixrP
	 KC22OGM91LEUnOj8qe78PStxAb9QO0o1Co+pr6ATHoI0wqFni+uatUPBp8oi0D1cHhS4G
	 HzJOFCK0PJ0UBI9PAiybCW/liV9gL4IHeN/FTikJraFR1MKTGvB+y5oAfy7dGhaUnXKGn
	 nFNTXlq6lEqNlXlj3DlHDv5Cxkim5sujC15Rsh0PPPFKB38tOfMn0MjcmuD2kKX3Lm8Yw
	 96E8nSaNeNL2qkSnhWB2YIqZbjtU8kGcncgyA7uF+ONVy4+6uqVUsAJt8bg2Q5bIz7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KRlCywTb;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=L6YQJX8L;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C42A8606A31D
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 15:28:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C42A8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KRlCywTb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=L6YQJX8L
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1HGh2603122
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 15:28:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=23tR9KOOnOK7l/0zyx2O3P
	WUlmDceeDGnMMIFmGkP4M=; b=KRlCywTbs/z/s41STvFXwvux1P1OiTxzCkFgft
	IhHnN1dv1//931ZbrPwTpj0AXhyMIg5Iabu1CGnflA/ibQoYxoB6rKKTGcU7MR/4
	B7Nu6rrGUl6VMXzUgjVV2wJMtVu9ZKEzAOI02ElA9OeeUV0kCfNA9SAKZH59HckC
	Gy5gvW5SRHvBXZq8siAq4ijuk1x2t/NTSEFhleBsxhO75ymNKpTJ1MpQk8JXDWZc
	ah9aQaBjhS+btZoo1vPgi1GyVznDKKZri12xz/3sHhrWB7jJdEa2DlcVlOnG3P11
	ZTC0xaWg8DkARnl6lZX4v+YOK/yb+wxhzWLB6AJ4/4V9vpQw==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk0ma29h3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 15:28:04 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7db11133c3aso659631137.3
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 07:28:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797348484; x=1797953284; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=23tR9KOOnOK7l/0zyx2O3PWUlmDceeDGnMMIFmGkP4M=;
        b=L6YQJX8LUMf9WcoXpxOsQ9c7lZQhAYKxf8kAJkFDNbB7nnxe4i6i+Eww2sVWCSDiGi
         0W+qMs15yZcoI+Fb2z+6VrXCLVWHfyj4gH9TbeIxKO2KfoLdl/lsop1EHgBRIbsqhxAm
         9nZw6FdHVQBWLa+3gK6xrV9cpnpi3TwRa6rmQabBXEAUmX9UO7NCZ6HKOMBxY63/cng0
         gzJZsN5yIC2U3r3U7AKi4bmi4uPKzu0hENsO5WbWrsHWCuQYsLRt78srRKFJrECMt4fg
         5vsUO2rltLBclB6GVq/hE/LuVUWGXQfPxR14rGGdFvK0SdEretcHDOkcC1pjuQJ7y0Sp
         ESmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797348484; x=1797953284;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=23tR9KOOnOK7l/0zyx2O3PWUlmDceeDGnMMIFmGkP4M=;
        b=1rvC6sKBN+29UVCCyS/xD4v5HVpu6Cp3/lIyFzUAfq56yuJJbEFB6iPgEuJuXDeB4d
         6UB23F28l873q8WeQV+xlSe9VE04eGekcOMi0qwWHjHGDKnk7lwWF0YsfwW0U6zIWr2O
         gxpt4QpINcmOT09AzAABnDNIeomiOI/mQhSGFlGPPKaYQbQcvJfNjcunXucY2/QK9yRf
         CF7nf1sCJNp1IP59hti4xmKf02H48Cj5aq1hmB/qiCRXBL9Z7BOl8uUDMBAATyC3JY7J
         Ys7LZUwjuQ2ciEPNtlQ2CA2t4hp9hxP2rVf77oR2WJNET5zrtYWhtYs+nDu2HwAKaApB
         dgpw==
X-Gm-Message-State: AB4q+uEdoM6z8ha+CGUzVVRStJFzoZcMwaNXZbisCBRPMPQMKj5MHRLk
	KH3F6q6tngkeZQeeYVVBokNLlVSX57BqR1iwSWRwHQHYWRBXETT5xm3GsDgBknSUxaxyLlqoxxG
	Zr98zgH42ig+KwaB4eXw61VvJQhKD09cVWuIajvYE4E5788KWQ2Heaexk5464VGtZQcSx
X-Gm-Gg: AZFdTZcDT7Se0Rpl7wpy51bjKhnUMlUev9p/5bMG62TGjxesY2ENaPx1qXId+uNNtd7
	xPvAA8KY4FuJIqjn/R9GimQ8H9fciO6E8hlRXRcU9ZVD9srRDgSjLd3wxm9cNKB1VixeN//uCKL
	4yNPydosXRvitHMySmgcCL/hgiGHY0DWm7s3I7T8U051hm4vhHbCTlgINa1Vun+Gyb+muJFYzQS
	fYphz6iphnCHBrMISEDaIRQrdPABcciK2fAPqy8aQnoWUaCfcOWRExkFex46TpTiNxE44go2vgZ
	840B/UdryWhTq/lnlYsOiSut2hpUmvquPe4YS9VA57cWtDHQd6sKaXysFpPNWa8TO/BoFuM3ApD
	iHTPQcyxjdjOPtCUCztba+ljajg4fLlRUWQy/CMdZZaSFDWmsLMlJOHUEvae8iE9sJieJ9CaRU4
	DhGtE/dVBE7BtUJlpApg94OzSTIqrYkhDFk5JKePLbQviMKPK62aHYgJY8A//0egH4fDpYtve8
X-Received: by 2002:a05:6102:291e:b0:7db:276f:bfe1 with SMTP id ada2fe7eead31-7dbbf36d89fmr1164219137.26.1797348483867;
        Tue, 15 Dec 2026 07:28:03 -0800 (PST)
X-Received: by 2002:a05:6102:291e:b0:7db:276f:bfe1 with SMTP id ada2fe7eead31-7dbbf36d89fmr1164178137.26.1797348483413;
        Tue, 15 Dec 2026 07:28:03 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54040022fsm540778e87.38.2026.12.15.07.28.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 07:28:02 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Subject: [PATCH 0/2] soc: qcom: pmic_glink_altmode: two fixes for SC8180X
Date: Tue, 15 Dec 2026 17:27:55 +0200
Message-Id: <20261215-sc8180-pmic-glink-v1-0-09b35217f99d@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAHtcIWsC/yXMQQ6CQAxA0auQrm1CRwfBqxgXWAtUdCBTISaEu
 zvI8i3+X8AkqhhcsgWizGo6hAQ6ZMBdHVpBfSSDy11Bjjwal1TmOL6VsX1p6LEm9s5XZzlWJ0j
 dGKXR7/95ve226f4U/mwjWNcfvCUOtXUAAAA=
X-Change-ID: 20261215-sc8180-pmic-glink-a1c52597e394
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Jack Pham <jack.pham@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=658;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=vQ1QE/fuSqL070ks35Tqc2ZfB/oXDj7Iyn22DpKvqL0=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIVx+UUeezni/khy8C3RzST1ROBurTxlixsPY5
 RgrfuNDb6uJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayFcfgAKCRCLPIo+Aiko
 1VRiB/9LzPImmE1MEXN6rriYbYZ0uCXTESFvTmjMwUL1ztvPZbRYijgAYc4QxDQa5ASwjXNrKuJ
 xsyPDxgPCp9DoZFkTPEk7XXSawvLmqVsQwAW2lerwtJmYcL9Xzwmap3ZMqnoSGSTaGBMh5ZbPw/
 R8v1jzCi8NkDq02BNQfn/lYnqHTnVA0PwpTSUprGSSBj/yWBtz1CZEkpIuYnC3egEXmrK3eCNwR
 PPYYt2FS4Em0nC1QqJ1EkJc4zdx12ttq7DFVbt89210ES+5wHCNMywtN1eXQrjkl7Q/cN9oEI5V
 qGc1Ruighn+bxVvWWJ73rm2cdihHm2Gy43MjPNFpZpinKzTU
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2MSBTYWx0ZWRfXxR9SmNSwKGl3
 p/EaGLhegbPtj8pOoeAP4vk31RyQOeOqtv/rG2IKoDRK/Lll/7qVxuQ1cb3DiaSZeABEv8Rr+L2
 JLm9TXepUp2KlVgLEW86JcBo7O8JhXE=
X-Proofpoint-GUID: wB5d533Ewo1j8uIQxSYFDRXkcH_w7ySK
X-Authority-Analysis: v=2.4 cv=Qu/LTlyd c=1 sm=1 tr=0 ts=6b215c84 cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=7WO_IaOyU8-nvArR28kA:9 a=QEXdDO2ut3YA:10 a=ODZdjJIeia2B_SHc_B0f:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2MSBTYWx0ZWRfX50ocx9VwFT8W
 46kCvAxY0cEZlnp5J7cRIV6z3+6ZA0L0Twid9NVgK+eaA1BcQ7GRRMMbvwgqUetZBvdkANwKLcc
 WxIKcqAC4crLIaKxyu3qUeJIDSYSBxQLLv+1HvNPkLUzLY+gUw69m5b2sWcVIsnV3rakDRKvhHq
 wYay9tpPJC4ku1gNxurmIxwNe/rS5LI6Hm6BZix3h6uI73HqvDXZ/nAYLhqrSLplMQiLJqSAC56
 o1SaCKYHY495YXfnX8J5s31Q2tDqrpWrvlgbch6kqBiVrOq5JVSlMiTw0615OGdW3kCcoGQ+86N
 j+Sbb27Fhz2M03J5X4ZRsZ67uPO0qUHF4zh15WHQVcnNWo9OhMTdf4NgHJvgx97YIK7mDI/1sS2
 b2KdHZwwQn1MyPnd1iNnS3swyv+Ulavl6DyUpT/Vo1b4k3GNIliLxZObNEGt9JqJB6gpBRuhyxP
 rf1iR9Ej5winmZISjNA==
X-Proofpoint-ORIG-GUID: wB5d533Ewo1j8uIQxSYFDRXkcH_w7ySK
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 suspectscore=0 malwarescore=0 priorityscore=1501
 adultscore=0 impostorscore=0 bulkscore=0 spamscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150061

While reworking Qualcomm PMIC GLINK AtlMode driver, I stumbled upon two
issues affecting DisplayPort support on SC8180X laptops. Fix those.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
Dmitry Baryshkov (2):
      soc: qcom: pmic_glink_altmode: fix SC8180X pin assignment decoding
      soc: qcom: pmic_glink_altmode: set mux_ctrl for SC8180X notifications

 drivers/soc/qcom/pmic_glink_altmode.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)
---
base-commit: 18bc3012f24ca15c0650f707cbaf55e49d3d64f8
change-id: 20261215-sc8180-pmic-glink-a1c52597e394

Best regards,
--  
With best wishes
Dmitry

